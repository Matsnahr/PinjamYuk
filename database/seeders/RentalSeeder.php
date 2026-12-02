<?php

namespace Database\Seeders;

use App\Models\Category;
use App\Models\Customer;
use App\Models\Product;
use App\Models\Rental;
use Illuminate\Database\Seeder;
use Illuminate\Support\Carbon;
use Illuminate\Support\Facades\DB;

class RentalSeeder extends Seeder
{
    /**
     * Seed the rental categories, products, customers, and transactions.
     */
    public function run(): void
    {
        DB::table('rentals')->delete();
        DB::table('products')->delete();
        DB::table('customers')->delete();
        DB::table('categories')->delete();

        $categories = [
            [
                'name' => 'Fotografi & Kamera',
                'slug' => 'fotografi-kamera',
                'icon' => 'camera',
                'color' => 'blue',
                'description' => 'Canon EOS R50, Sony FX30 Cinema, Lensa G-Master',
                'created_at' => now(),
                'updated_at' => now(),
            ],
            [
                'name' => 'Drone & Audio Visual',
                'slug' => 'drone-audio-visual',
                'icon' => 'drone',
                'color' => 'amber',
                'description' => 'DJI Mini 2 SE, DJI Mic 2 Wireless, Proyektor Epson',
                'created_at' => now(),
                'updated_at' => now(),
            ],
            [
                'name' => 'Camping & Outdoor',
                'slug' => 'camping-outdoor',
                'icon' => 'tent',
                'color' => 'slate',
                'description' => 'Tenda Eiger 4P, Matras Angin, Kompor Portable',
                'created_at' => now(),
                'updated_at' => now(),
            ],
            [
                'name' => 'Peralatan Event & Sound',
                'slug' => 'peralatan-event-sound',
                'icon' => 'speaker',
                'color' => 'indigo',
                'description' => 'JBL PartyBox 310, Lighting Godox SL-60W',
                'created_at' => now(),
                'updated_at' => now(),
            ],
        ];

        Category::insert($categories);
        $categoryMap = Category::pluck('id', 'slug');

        $productsData = [
            ['fotografi-kamera', 'Canon EOS R50 + Lens 18-45mm', 'CAM-R50-01', 125000, 300000, 12, 11],
            ['fotografi-kamera', 'Sony FX30 Cinema Package', 'CAM-FX30-02', 260000, 600000, 8, 7],
            ['fotografi-kamera', 'Lensa Sony FE 24-70mm f/2.8 GM II', 'LNS-GM-03', 180000, 450000, 10, 9],
            ['drone-audio-visual', 'DJI Mini 2 Fly More Combo', 'DRN-MN2-01', 175000, 400000, 10, 9],
            ['drone-audio-visual', 'DJI Mic 2 Wireless Dual Kit', 'AUD-MIC-02', 95000, 200000, 12, 10],
            ['drone-audio-visual', 'Proyektor Epson EB-FH06 Full HD', 'PRJ-EPS-03', 165000, 350000, 8, 7],
            ['camping-outdoor', 'Tenda Eiger Guardian 4P', 'CMP-TND-01', 85000, 150000, 12, 10],
            ['camping-outdoor', 'Matras Angin Naturehike + Pompa', 'CMP-MTR-02', 45000, 100000, 6, 5],
            ['camping-outdoor', 'Kompor Portable Windproof Set', 'CMP-KMP-03', 35000, 75000, 4, 4],
            ['peralatan-event-sound', 'JBL PartyBox 310 Wireless Speaker', 'EVT-JBL-01', 190000, 350000, 4, 4],
            ['peralatan-event-sound', 'Lighting Godox SL-60W Studio Kit', 'EVT-GDX-02', 110000, 200000, 3, 2],
        ];

        $products = [];
        foreach ($productsData as [$slug, $name, $sku, $rate, $deposit, $total, $rented]) {
            $products[] = [
                'category_id' => $categoryMap[$slug],
                'name' => $name,
                'sku' => $sku,
                'daily_rate' => $rate,
                'deposit_amount' => $deposit,
                'stock_total' => $total,
                'stock_rented' => $rented,
                'condition' => 'baik',
                'is_active' => true,
                'created_at' => now(),
                'updated_at' => now(),
            ];
        }
        Product::insert($products);

        $productsBySlug = [];
        foreach (Product::with('category')->get() as $product) {
            $productsBySlug[$product->category->slug][] = $product;
        }

        $customersData = [
            ['Arya Nugraha', 'AN', 'arya.nugraha@gmail.com', '0812-8841-2011', 'Jakarta Selatan'],
            ['Fajar Wicaksono', 'FW', 'fajar.wicaksono@gmail.com', '0813-7721-9043', 'Jakarta Pusat'],
            ['Nadia Kusuma', 'NK', 'nadia.kusuma@yahoo.com', '0811-9023-4410', 'Jakarta Barat'],
            ['Rizky Ramadhan', 'RR', 'rizky.ramadhan@gmail.com', '0856-9122-3318', 'Tangerang Selatan'],
            ['Siti Aisyah', 'SA', 'siti.aisyah@gmail.com', '0812-3345-7761', 'Depok'],
            ['Dimas Saputra', 'DS', 'dimas.saputra@gmail.com', '0878-5510-2214', 'Jakarta Timur'],
            ['Putri Maharani', 'PM', 'putri.maharani@gmail.com', '0813-4402-8871', 'Bekasi'],
            ['Budi Santoso', 'BS', 'budi.santoso@gmail.com', '0819-3321-6650', 'Jakarta Utara'],
            ['Raka Pratama', 'RP', 'raka.pratama@gmail.com', '0857-7765-1102', 'Jakarta Pusat'],
            ['Indah Permata', 'IP', 'indah.permata@gmail.com', '0812-6612-9901', 'Bogor'],
            ['Kevin Hartono', 'KH', 'kevin.hartono@gmail.com', '0811-2233-4455', 'Jakarta Selatan'],
            ['Maya Lestari', 'ML', 'maya.lestari@gmail.com', '0815-8890-1234', 'Jakarta Barat'],
        ];

        $customers = [];
        foreach ($customersData as $index => [$name, $initials, $email, $phone, $city]) {
            $customers[] = [
                'name' => $name,
                'initials' => $initials,
                'email' => $email,
                'phone' => $phone,
                'identity_number' => '31710' . str_pad((string) ($index + 1024), 11, '0', STR_PAD_LEFT),
                'is_verified' => true,
                'city' => $city,
                'created_at' => now(),
                'updated_at' => now(),
            ];
        }
        Customer::insert($customers);
        $customerList = Customer::orderBy('id')->get();

        // Build exact October 2024 dataset: 342 transactions matching dashboard KPIs
        // Category distribution: 140 Fotografi (22.425.000), 92 Drone (14.625.000), 66 Camping (7.310.000), 44 Event (4.390.000)
        $rentalFeesByCategory = [
            'fotografi-kamera' => $this->buildExactAmounts(140, 22425000, 375000, 155000, 5000),
            'drone-audio-visual' => $this->buildExactAmounts(92, 14625000, 350000, 155000, 5000),
            'camping-outdoor' => $this->buildExactAmounts(66, 7310000, null, 110000, 5000),
            'peralatan-event-sound' => $this->buildExactAmounts(44, 4390000, null, 95000, 5000),
        ];

        // 78 escrow_held deposits totaling 19.400.000, 264 refunded/completed deposits totaling 32.150.000
        $activeDeposits = $this->buildExactAmounts(78, 19400000, 300000, 245000, 5000);
        $completedDeposits = $this->buildExactAmounts(264, 32150000, 400000, 120000, 5000);
        $penaltyAmounts = [350000, 300000, 250000, 400000, 250000, 300000]; // Sum = 1.850.000

        // Distribute October days with realistic weekend peaks (Oct 18-20 & Oct 26-27)
        $octoberDays = $this->buildOctoberDaySchedule(342);

        $rows = [];
        $categorySlots = [];
        foreach ($rentalFeesByCategory as $slug => $fees) {
            foreach ($fees as $idx => $fee) {
                if ($slug === 'fotografi-kamera' && $idx === 0) {
                    continue;
                }
                if ($slug === 'drone-audio-visual' && $idx === 0) {
                    continue;
                }
                $categorySlots[] = ['slug' => $slug, 'fee' => $fee];
            }
        }
        // Interleave categories evenly
        usort($categorySlots, function (array $a, array $b): int {
            return crc32($a['slug'] . $a['fee']) <=> crc32($b['slug'] . $b['fee']);
        });

        // Row 1: Arya Nugraha (exact match with screenshot top row)
        $rows[] = [
            'invoice_number' => 'INV-PY-2410-0342',
            'customer_id' => $customerList[0]->id,
            'product_id' => $productsBySlug['fotografi-kamera'][0]->id,
            'start_date' => '2024-10-24',
            'end_date' => '2024-10-27',
            'duration_days' => 3,
            'payment_method' => 'QRIS BCA',
            'rental_fee' => 375000,
            'deposit_amount' => 300000,
            'penalty_fee' => 0,
            'total_received' => 675000,
            'financial_status' => Rental::STATUS_ESCROW_HELD,
            'order_status' => 'active',
            'notes' => 'Sewa paket kamera mirrorless + baterai cadangan',
            'paid_at' => '2024-10-24 14:30:00',
            'returned_at' => null,
            'created_at' => '2024-10-24 14:30:00',
            'updated_at' => '2024-10-24 14:30:00',
        ];

        // Row 2: Fajar Wicaksono (exact match with screenshot second row)
        $rows[] = [
            'invoice_number' => 'INV-PY-2410-0341',
            'customer_id' => $customerList[1]->id,
            'product_id' => $productsBySlug['drone-audio-visual'][0]->id,
            'start_date' => '2024-10-22',
            'end_date' => '2024-10-24',
            'duration_days' => 2,
            'payment_method' => 'Mandiri VA',
            'rental_fee' => 350000,
            'deposit_amount' => 400000,
            'penalty_fee' => 0,
            'total_received' => 750000,
            'financial_status' => Rental::STATUS_REFUNDED,
            'order_status' => 'completed',
            'notes' => 'Unit kembali lengkap & propeller mulus',
            'paid_at' => '2024-10-24 11:15:00',
            'returned_at' => '2024-10-24 17:00:00',
            'created_at' => '2024-10-22 09:00:00',
            'updated_at' => '2024-10-24 17:00:00',
        ];

        $paymentMethods = ['QRIS BCA', 'Mandiri VA', 'BCA VA', 'GoPay', 'Transfer Bank'];
        $activeIdx = 1; // index 0 already used by Arya
        $completedIdx = 1; // index 0 already used by Fajar
        $penaltyCount = 0;

        for ($i = 0; $i < 340; $i++) {
            $slot = $categorySlots[$i];
            $slug = $slot['slug'];
            $fee = $slot['fee'];

            $productPool = $productsBySlug[$slug];
            $product = $productPool[$i % count($productPool)];
            $customer = $customerList[($i + 2) % $customerList->count()];
            $day = $octoberDays[$i + 2];

            $duration = ($i % 3) + 1;
            $startDate = Carbon::create(2024, 10, $day);
            $endDate = $startDate->copy()->addDays($duration);
            $paidDay = min(24, $day);
            $paidAt = Carbon::create(2024, 10, $paidDay, 8 + ($i % 6), ($i * 7) % 60, 0);

            // Spread 77 remaining active rows evenly, prioritizing recent/later days too
            $isEscrowActive = ($activeIdx < 78) && ($i < 77);
            if ($isEscrowActive) {
                $deposit = $activeDeposits[$activeIdx++];
                $penalty = 0;
                $financialStatus = Rental::STATUS_ESCROW_HELD;
                $orderStatus = 'active';
                $returnedAt = null;
                $notes = 'Unit sedang disewa oleh pelanggan';
            } else {
                $deposit = $completedDeposits[$completedIdx++];
                $hasPenalty = ($penaltyCount < count($penaltyAmounts)) && ($i % 40 === 10);
                if ($hasPenalty) {
                    $penalty = $penaltyAmounts[$penaltyCount++];
                    $financialStatus = Rental::STATUS_PENALTY_DEDUCTED;
                    $notes = 'Overtime pengembalian & biaya pembersihan alat';
                } else {
                    $penalty = 0;
                    $financialStatus = Rental::STATUS_REFUNDED;
                    $notes = 'Pemeriksaan alat lulus, deposit direfund penuh';
                }
                $orderStatus = 'completed';
                $returnedAt = $endDate->copy()->setTime(16, 30, 0);
            }

            // Ensure top rows on page 1 (after Arya & Fajar) are paid on Oct 24 or earlier so Arya & Fajar stay #1 & #2
            if ($i < 5) {
                $paidAt = Carbon::create(2024, 10, 23 - intdiv($i, 2), 16 - $i, 20, 0);
                $startDate = Carbon::create(2024, 10, 21 - intdiv($i, 2));
                $endDate = $startDate->copy()->addDays($duration);
            }

            $invoiceSeq = 340 - $i;
            $rows[] = [
                'invoice_number' => 'INV-PY-2410-' . str_pad((string) $invoiceSeq, 4, '0', STR_PAD_LEFT),
                'customer_id' => $customer->id,
                'product_id' => $product->id,
                'start_date' => $startDate->toDateString(),
                'end_date' => $endDate->toDateString(),
                'duration_days' => $duration,
                'payment_method' => $paymentMethods[$i % count($paymentMethods)],
                'rental_fee' => $fee,
                'deposit_amount' => $deposit,
                'penalty_fee' => $penalty,
                'total_received' => $fee + $deposit + $penalty,
                'financial_status' => $financialStatus,
                'order_status' => $orderStatus,
                'notes' => $notes,
                'paid_at' => $paidAt->toDateTimeString(),
                'returned_at' => $returnedAt?->toDateTimeString(),
                'created_at' => $paidAt->toDateTimeString(),
                'updated_at' => ($returnedAt ?? $paidAt)->toDateTimeString(),
            ];
        }

        // Add September 2024 historical transactions (~288 transactions totaling Rp 41.175.000 -> +18.4% growth in Oct!)
        $septFees = $this->buildExactAmounts(288, 41175000, null, 140000, 5000);
        $allProducts = Product::all();
        for ($s = 0; $s < 288; $s++) {
            $product = $allProducts[$s % $allProducts->count()];
            $customer = $customerList[$s % $customerList->count()];
            $day = ($s % 30) + 1;
            $startDate = Carbon::create(2024, 9, $day);
            $duration = ($s % 3) + 1;
            $endDate = $startDate->copy()->addDays($duration);
            $fee = $septFees[$s];
            $deposit = 120000;
            $penalty = $s < 4 ? 150000 : 0;

            $rows[] = [
                'invoice_number' => 'INV-PY-2409-' . str_pad((string) ($s + 1), 4, '0', STR_PAD_LEFT),
                'customer_id' => $customer->id,
                'product_id' => $product->id,
                'start_date' => $startDate->toDateString(),
                'end_date' => $endDate->toDateString(),
                'duration_days' => $duration,
                'payment_method' => $paymentMethods[$s % count($paymentMethods)],
                'rental_fee' => $fee,
                'deposit_amount' => $deposit,
                'penalty_fee' => $penalty,
                'total_received' => $fee + $deposit + $penalty,
                'financial_status' => $penalty > 0 ? Rental::STATUS_PENALTY_DEDUCTED : Rental::STATUS_REFUNDED,
                'order_status' => 'completed',
                'notes' => 'Transaksi sewa bulan September 2024',
                'paid_at' => $startDate->copy()->setTime(10 + ($s % 8), 15, 0)->toDateTimeString(),
                'returned_at' => $endDate->copy()->setTime(17, 0, 0)->toDateTimeString(),
                'created_at' => $startDate->toDateTimeString(),
                'updated_at' => $endDate->toDateTimeString(),
            ];
        }

        foreach (array_chunk($rows, 100) as $chunk) {
            DB::table('rentals')->insert($chunk);
        }
    }

    /**
     * Build an array of $count amounts summing exactly to $targetTotal.
     *
     * @return list<int>
     */
    private function buildExactAmounts(
        int $count,
        int $targetTotal,
        ?int $firstAmount,
        int $baseAmount,
        int $step
    ): array {
        $amounts = [];
        $remainingCount = $count;
        $remainingTotal = $targetTotal;

        if ($firstAmount !== null) {
            $amounts[] = $firstAmount;
            $remainingCount--;
            $remainingTotal -= $firstAmount;
        }

        $diff = $remainingTotal - ($remainingCount * $baseAmount);
        $extraSteps = intdiv($diff, $step);
        $remainder = $diff % $step;

        for ($i = 0; $i < $remainingCount; $i++) {
            $value = $baseAmount;
            if ($extraSteps > 0) {
                $add = intdiv($extraSteps, $remainingCount - $i);
                if ($add === 0) {
                    $add = 1;
                }
                $value += $add * $step;
                $extraSteps -= $add;
            }
            if ($i === $remainingCount - 1) {
                $value += $remainder;
            }
            $amounts[] = $value;
        }

        return $amounts;
    }

    /**
     * Build October 2024 day indices with weekend peaks around Oct 18-20 and Oct 26-27.
     *
     * @return list<int>
     */
    private function buildOctoberDaySchedule(int $count): array
    {
        $weights = [
            1 => 6, 2 => 7, 3 => 7, 4 => 10, 5 => 11, 6 => 10,
            7 => 7, 8 => 7, 9 => 8, 10 => 8, 11 => 11, 12 => 12, 13 => 11,
            14 => 8, 15 => 8, 16 => 9, 17 => 10, 18 => 19, 19 => 21, 20 => 18,
            21 => 9, 22 => 9, 23 => 10, 24 => 10, 25 => 12, 26 => 22, 27 => 20,
            28 => 9, 29 => 9, 30 => 10, 31 => 11,
        ];

        $pool = [];
        foreach ($weights as $day => $weight) {
            for ($w = 0; $w < $weight; $w++) {
                $pool[] = $day;
            }
        }

        $days = [24, 22]; // Arya & Fajar
        $poolCount = count($pool);
        for ($i = 2; $i < $count; $i++) {
            $days[] = $pool[($i * 13) % $poolCount];
        }

        return $days;
    }
}
