<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Category;
use App\Models\Product;
use App\Models\Rental;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Http\Request;
use Illuminate\Support\Carbon;
use Illuminate\Support\Collection;
use Illuminate\View\View;
use Symfony\Component\HttpFoundation\StreamedResponse;

class FinanceReportController extends Controller
{
    /**
     * Display the financial & revenue dashboard matching the PinjamYuk Admin Portal.
     */
    public function index(Request $request): View
    {
        $period = $request->string('period', '2024-10')->toString();
        $categorySlug = $request->string('category', 'all')->toString();
        $status = $request->string('status', 'all')->toString();
        $search = trim($request->string('search', '')->toString());
        $chartMode = $request->string('chart_mode', 'harian')->toString();

        if (! in_array($period, ['2024-10', '2024-09', 'all'], true)) {
            $period = '2024-10';
        }
        if (! in_array($chartMode, ['harian', 'mingguan', 'bulanan'], true)) {
            $chartMode = 'harian';
        }

        $kpiBaseQuery = $this->applyPeriodAndCategoryFilter(
            Rental::query(),
            $period,
            $categorySlug,
            $status
        );

        $netRevenue = (int) (clone $kpiBaseQuery)->sum('rental_fee');
        $transactionCount = (clone $kpiBaseQuery)->count();

        $activeEscrowQuery = (clone $kpiBaseQuery)->where('financial_status', Rental::STATUS_ESCROW_HELD);
        $activeEscrowAmount = (int) (clone $activeEscrowQuery)->sum('deposit_amount');
        $activeEscrowUnits = (clone $activeEscrowQuery)->count();

        $completedQuery = (clone $kpiBaseQuery)->whereIn('financial_status', [
            Rental::STATUS_REFUNDED,
            Rental::STATUS_PENALTY_DEDUCTED,
        ]);
        $refundedDepositAmount = (int) (clone $completedQuery)->sum('deposit_amount');
        $completedCount = (clone $completedQuery)->count();
        $fullRefundCount = (clone $kpiBaseQuery)->where('financial_status', Rental::STATUS_REFUNDED)->count();
        $fullRefundRate = $completedCount > 0
            ? round(($fullRefundCount / $completedCount) * 100, 1)
            : 0.0;

        $penaltyQuery = (clone $kpiBaseQuery)->where('penalty_fee', '>', 0);
        $penaltyAmount = (int) (clone $penaltyQuery)->sum('penalty_fee');
        $penaltyCaseCount = (clone $penaltyQuery)->count();

        $growthPercent = $this->computePeriodGrowth($period, $categorySlug, $status, $netRevenue);

        // Table query (also applies search filter)
        $tableQuery = (clone $kpiBaseQuery)
            ->with(['customer', 'product.category'])
            ->when($search !== '', function (Builder $query) use ($search): void {
                $query->where(function (Builder $sub) use ($search): void {
                    $sub->where('invoice_number', 'like', "%{$search}%")
                        ->orWhereHas('customer', function (Builder $q) use ($search): void {
                            $q->where('name', 'like', "%{$search}%");
                        })
                        ->orWhereHas('product', function (Builder $q) use ($search): void {
                            $q->where('name', 'like', "%{$search}%");
                        });
                });
            })
            ->orderByDesc('paid_at')
            ->orderBy('id');

        $rentals = $tableQuery->paginate(5)->withQueryString();

        $categoryStats = $this->buildCategoryBreakdown($period, $status, $netRevenue);

        $totalStock = (int) Product::sum('stock_total');
        $rentedStock = (int) Product::sum('stock_rented');
        $utilizationRate = $totalStock > 0 ? round(($rentedStock / $totalStock) * 100, 1) : 0.0;

        $chartSeries = [
            'harian' => $this->buildChartSeries($period, $categorySlug, $status, 'harian'),
            'mingguan' => $this->buildChartSeries($period, $categorySlug, $status, 'mingguan'),
            'bulanan' => $this->buildChartSeries($period, $categorySlug, $status, 'bulanan'),
        ];

        $categories = Category::orderBy('id')->get();

        return view('admin.finance', [
            'period' => $period,
            'periodLabel' => $this->getPeriodLabel($period),
            'categorySlug' => $categorySlug,
            'status' => $status,
            'search' => $search,
            'chartMode' => $chartMode,
            'categories' => $categories,
            'kpis' => [
                'net_revenue' => $netRevenue,
                'growth_percent' => $growthPercent,
                'transaction_count' => $transactionCount,
                'active_escrow_amount' => $activeEscrowAmount,
                'active_escrow_units' => $activeEscrowUnits,
                'refunded_deposit_amount' => $refundedDepositAmount,
                'completed_count' => $completedCount,
                'full_refund_rate' => $fullRefundRate,
                'penalty_amount' => $penaltyAmount,
                'penalty_case_count' => $penaltyCaseCount,
            ],
            'categoryStats' => $categoryStats,
            'utilizationRate' => $utilizationRate,
            'chartSeries' => $chartSeries,
            'rentals' => $rentals,
        ]);
    }

    /**
     * Stream a CSV export of the filtered financial transactions.
     */
    public function export(Request $request): StreamedResponse
    {
        $period = $request->string('period', '2024-10')->toString();
        $categorySlug = $request->string('category', 'all')->toString();
        $status = $request->string('status', 'all')->toString();
        $search = trim($request->string('search', '')->toString());

        $query = $this->applyPeriodAndCategoryFilter(Rental::query(), $period, $categorySlug, $status)
            ->with(['customer', 'product.category'])
            ->when($search !== '', function (Builder $q) use ($search): void {
                $q->where(function (Builder $sub) use ($search): void {
                    $sub->where('invoice_number', 'like', "%{$search}%")
                        ->orWhereHas('customer', function (Builder $c) use ($search): void {
                            $c->where('name', 'like', "%{$search}%");
                        });
                });
            })
            ->orderByDesc('paid_at');

        $filename = 'laporan-keuangan-pinjamyuk-' . $period . '.csv';

        return response()->streamDownload(function () use ($query): void {
            $handle = fopen('php://output', 'w');
            if ($handle === false) {
                return;
            }

            // UTF-8 BOM for Excel compatibility
            fwrite($handle, "\xEF\xBB\xBF");
            fputcsv($handle, [
                'Invoice',
                'Penyewa',
                'Unit Barang',
                'Kategori',
                'Tanggal Mulai',
                'Tanggal Selesai',
                'Durasi (Hari)',
                'Metode Bayar',
                'Biaya Sewa (Rp)',
                'Deposit Escrow (Rp)',
                'Denda (Rp)',
                'Total Diterima (Rp)',
                'Status Keuangan',
            ]);

            $query->chunk(200, function (Collection $chunk) use ($handle): void {
                foreach ($chunk as $rental) {
                    fputcsv($handle, [
                        $rental->invoice_number,
                        $rental->customer->name,
                        $rental->product->name,
                        $rental->product->category->name,
                        $rental->start_date->format('Y-m-d'),
                        $rental->end_date->format('Y-m-d'),
                        $rental->duration_days,
                        $rental->payment_method,
                        $rental->rental_fee,
                        $rental->deposit_amount,
                        $rental->penalty_fee,
                        $rental->total_received,
                        $rental->financial_status_label,
                    ]);
                }
            });

            fclose($handle);
        }, $filename, [
            'Content-Type' => 'text/csv; charset=UTF-8',
        ]);
    }

    /**
     * Apply period, category, and financial status filters to a Rental query.
     */
    private function applyPeriodAndCategoryFilter(
        Builder $query,
        string $period,
        string $categorySlug,
        string $status
    ): Builder {
        if ($period === '2024-10') {
            $query->whereBetween('paid_at', ['2024-10-01 00:00:00', '2024-10-31 23:59:59']);
        } elseif ($period === '2024-09') {
            $query->whereBetween('paid_at', ['2024-09-01 00:00:00', '2024-09-30 23:59:59']);
        }

        if ($categorySlug !== 'all' && $categorySlug !== '') {
            $query->whereHas('product.category', function (Builder $q) use ($categorySlug): void {
                $q->where('slug', $categorySlug);
            });
        }

        if (in_array($status, [
            Rental::STATUS_ESCROW_HELD,
            Rental::STATUS_REFUNDED,
            Rental::STATUS_PENALTY_DEDUCTED,
        ], true)) {
            $query->where('financial_status', $status);
        }

        return $query;
    }

    /**
     * Compute percentage growth compared to previous period.
     */
    private function computePeriodGrowth(
        string $period,
        string $categorySlug,
        string $status,
        int $currentRevenue
    ): float {
        if ($period !== '2024-10') {
            return 12.5;
        }

        $prevRevenue = (int) $this->applyPeriodAndCategoryFilter(
            Rental::query(),
            '2024-09',
            $categorySlug,
            $status
        )->sum('rental_fee');

        if ($prevRevenue <= 0) {
            return 0.0;
        }

        return round((($currentRevenue - $prevRevenue) / $prevRevenue) * 100, 1);
    }

    /**
     * Build category contribution metrics for the right-side breakdown card.
     *
     * @return list<array<string, mixed>>
     */
    private function buildCategoryBreakdown(string $period, string $status, int $totalRevenue): array
    {
        $categories = Category::orderBy('id')->get();
        $result = [];

        foreach ($categories as $category) {
            $revenue = (int) $this->applyPeriodAndCategoryFilter(
                Rental::query(),
                $period,
                $category->slug,
                $status
            )->sum('rental_fee');

            $percentage = $totalRevenue > 0 ? round(($revenue / $totalRevenue) * 100) : 0;

            $result[] = [
                'id' => $category->id,
                'name' => $category->name,
                'slug' => $category->slug,
                'icon' => $category->icon,
                'color' => $category->color,
                'description' => $category->description,
                'revenue' => $revenue,
                'percentage' => $percentage,
            ];
        }

        return $result;
    }

    /**
     * Build aggregated cashflow & revenue trend series for Harian, Mingguan, or Bulanan.
     *
     * @return list<array<string, mixed>>
     */
    private function buildChartSeries(
        string $period,
        string $categorySlug,
        string $status,
        string $mode
    ): array {
        $rows = $this->applyPeriodAndCategoryFilter(Rental::query(), $period, $categorySlug, $status)
            ->get(['start_date', 'paid_at', 'rental_fee', 'deposit_amount']);

        if ($mode === 'harian') {
            $buckets = [
                ['label' => '01 Okt', 'days' => [1, 2, 3], 'peak' => false],
                ['label' => '05 Okt', 'days' => [4, 5, 6], 'peak' => false],
                ['label' => '09 Okt', 'days' => [7, 8, 9], 'peak' => false],
                ['label' => '13 Okt', 'days' => [10, 11, 12], 'peak' => false],
                ['label' => '15 Okt', 'days' => [13, 14, 15], 'peak' => false],
                ['label' => '17 Okt', 'days' => [16, 17], 'peak' => false],
                ['label' => '18–20 Okt (Peak)', 'days' => [18, 19, 20], 'peak' => true],
                ['label' => '22 Okt', 'days' => [21, 22], 'peak' => false],
                ['label' => '24 Okt', 'days' => [23, 24, 25], 'peak' => false],
                ['label' => '26–27 Okt (Peak)', 'days' => [26, 27], 'peak' => true],
                ['label' => '29 Okt', 'days' => [28, 29], 'peak' => false],
                ['label' => '31 Okt', 'days' => [30, 31], 'peak' => false],
            ];

            if ($period === '2024-09') {
                $buckets = [
                    ['label' => '01 Sep', 'days' => [1, 2, 3], 'peak' => false],
                    ['label' => '05 Sep', 'days' => [4, 5, 6], 'peak' => false],
                    ['label' => '09 Sep', 'days' => [7, 8, 9], 'peak' => false],
                    ['label' => '13 Sep', 'days' => [10, 11, 12], 'peak' => false],
                    ['label' => '15 Sep', 'days' => [13, 14, 15], 'peak' => false],
                    ['label' => '18–20 Sep (Peak)', 'days' => [18, 19, 20], 'peak' => true],
                    ['label' => '23 Sep', 'days' => [21, 22, 23, 24], 'peak' => false],
                    ['label' => '26–27 Sep (Peak)', 'days' => [25, 26, 27], 'peak' => true],
                    ['label' => '30 Sep', 'days' => [28, 29, 30], 'peak' => false],
                ];
            }

            return array_map(function (array $bucket) use ($rows): array {
                $filtered = $rows->filter(function (Rental $r) use ($bucket): bool {
                    return $r->start_date !== null && in_array((int) $r->start_date->format('j'), $bucket['days'], true);
                });

                return [
                    'label' => $bucket['label'],
                    'net_revenue' => (int) $filtered->sum('rental_fee'),
                    'escrow_inflow' => (int) $filtered->sum('deposit_amount'),
                    'peak' => $bucket['peak'],
                ];
            }, $buckets);
        }

        if ($mode === 'mingguan') {
            $weeks = [
                ['label' => 'Minggu 1 (1–7)', 'start' => 1, 'end' => 7, 'peak' => false],
                ['label' => 'Minggu 2 (8–14)', 'start' => 8, 'end' => 14, 'peak' => false],
                ['label' => 'Minggu 3 (15–21)', 'start' => 15, 'end' => 21, 'peak' => true],
                ['label' => 'Minggu 4 (22–28)', 'start' => 22, 'end' => 28, 'peak' => true],
                ['label' => 'Akhir Bulan (29–31)', 'start' => 29, 'end' => 31, 'peak' => false],
            ];

            return array_map(function (array $week) use ($rows): array {
                $filtered = $rows->filter(function (Rental $r) use ($week): bool {
                    if ($r->start_date === null) {
                        return false;
                    }
                    $day = (int) $r->start_date->format('j');

                    return $day >= $week['start'] && $day <= $week['end'];
                });

                return [
                    'label' => $week['label'],
                    'net_revenue' => (int) $filtered->sum('rental_fee'),
                    'escrow_inflow' => (int) $filtered->sum('deposit_amount'),
                    'peak' => $week['peak'],
                ];
            }, $weeks);
        }

        // Bulanan comparison across all months in DB
        $allRows = Rental::query()
            ->when($categorySlug !== 'all' && $categorySlug !== '', function (Builder $q) use ($categorySlug): void {
                $q->whereHas('product.category', function (Builder $c) use ($categorySlug): void {
                    $c->where('slug', $categorySlug);
                });
            })
            ->get(['paid_at', 'rental_fee', 'deposit_amount']);

        $months = [
            ['label' => 'Sep 2024', 'ym' => '2024-09', 'peak' => false],
            ['label' => 'Okt 2024 (Aktif)', 'ym' => '2024-10', 'peak' => true],
        ];

        return array_map(function (array $m) use ($allRows): array {
            $filtered = $allRows->filter(function (Rental $r) use ($m): bool {
                return $r->paid_at instanceof Carbon && $r->paid_at->format('Y-m') === $m['ym'];
            });

            return [
                'label' => $m['label'],
                'net_revenue' => (int) $filtered->sum('rental_fee'),
                'escrow_inflow' => (int) $filtered->sum('deposit_amount'),
                'peak' => $m['peak'],
            ];
        }, $months);
    }

    /**
     * Get the Indonesian display label for the selected date range filter.
     */
    private function getPeriodLabel(string $period): string
    {
        return match ($period) {
            '2024-09' => '1 Sep 2024 - 30 Sep 2024 (Bulan Lalu)',
            'all' => 'Semua Periode (2024)',
            default => '1 Okt 2024 - 31 Okt 2024 (Bulan Ini)',
        };
    }
}
