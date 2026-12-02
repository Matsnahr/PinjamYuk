<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Category;
use App\Models\Customer;
use App\Models\Product;
use App\Models\Rental;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Carbon;
use Illuminate\Support\Facades\DB;
use Illuminate\View\View;

class PortalController extends Controller
{
    /**
     * Display Ringkasan & Dashboard page.
     */
    public function overview(): View
    {
        $activeRentalsCount = Rental::where('order_status', 'active')->count();
        $totalProducts = Product::sum('stock_total');
        $rentedUnits = Product::sum('stock_rented');
        $octRevenue = Rental::whereBetween('paid_at', ['2024-10-01 00:00:00', '2024-10-31 23:59:59'])->sum('rental_fee');
        $totalCustomers = Customer::count();

        $recentOrders = Rental::with(['customer', 'product.category'])
            ->orderByDesc('paid_at')
            ->limit(6)
            ->get();

        $topProducts = Product::with('category')
            ->orderByDesc('stock_rented')
            ->limit(5)
            ->get();

        return view('admin.overview', [
            'activeRentalsCount' => $activeRentalsCount,
            'totalProducts' => $totalProducts,
            'rentedUnits' => $rentedUnits,
            'octRevenue' => (int) $octRevenue,
            'totalCustomers' => $totalCustomers,
            'recentOrders' => $recentOrders,
            'topProducts' => $topProducts,
        ]);
    }

    /**
     * Display Manajemen Produk page.
     */
    public function products(Request $request): View
    {
        $categorySlug = $request->string('category', 'all')->toString();

        $products = Product::with('category')
            ->when($categorySlug !== 'all' && $categorySlug !== '', function ($query) use ($categorySlug): void {
                $query->whereHas('category', fn ($q) => $q->where('slug', $categorySlug));
            })
            ->orderBy('category_id')
            ->orderBy('name')
            ->get();

        return view('admin.products', [
            'products' => $products,
            'categories' => Category::orderBy('id')->get(),
            'categorySlug' => $categorySlug,
        ]);
    }

    /**
     * Store a newly created rental product.
     */
    public function storeProduct(Request $request): RedirectResponse
    {
        $validated = $request->validate([
            'category_id' => ['required', 'exists:categories,id'],
            'name' => ['required', 'string', 'max:150'],
            'sku' => ['required', 'string', 'max:40', 'unique:products,sku'],
            'daily_rate' => ['required', 'integer', 'min:1000'],
            'deposit_amount' => ['required', 'integer', 'min:0'],
            'stock_total' => ['required', 'integer', 'min:1'],
        ]);

        Product::create([
            ...$validated,
            'stock_rented' => 0,
            'condition' => 'baik',
            'is_active' => true,
        ]);

        return redirect()->route('admin.products')->with('success', 'Unit barang baru berhasil ditambahkan ke inventaris.');
    }

    /**
     * Display Manajemen Pesanan page.
     */
    public function orders(Request $request): View
    {
        $status = $request->string('status', 'all')->toString();

        $orders = Rental::with(['customer', 'product.category'])
            ->when($status !== 'all', function ($query) use ($status): void {
                $query->where('order_status', $status);
            })
            ->orderByDesc('paid_at')
            ->paginate(10)
            ->withQueryString();

        return view('admin.orders', [
            'orders' => $orders,
            'status' => $status,
            'customers' => Customer::orderBy('name')->get(),
            'products' => Product::where('is_active', true)->orderBy('name')->get(),
        ]);
    }

    /**
     * Create a new rental order and hold its escrow deposit.
     */
    public function storeOrder(Request $request): RedirectResponse
    {
        $validated = $request->validate([
            'customer_id' => ['required', 'exists:customers,id'],
            'product_id' => ['required', 'exists:products,id'],
            'start_date' => ['required', 'date'],
            'duration_days' => ['required', 'integer', 'min:1', 'max:30'],
            'payment_method' => ['required', 'string', 'max:50'],
        ]);

        $product = Product::findOrFail($validated['product_id']);
        $start = Carbon::parse($validated['start_date']);
        $duration = (int) $validated['duration_days'];
        $end = $start->copy()->addDays($duration);

        $rentalFee = $product->daily_rate * $duration;
        $depositAmount = $product->deposit_amount;
        $invoiceNumber = 'INV-PY-' . now()->format('ym') . '-' . str_pad((string) (Rental::max('id') + 1), 4, '0', STR_PAD_LEFT);

        DB::transaction(function () use ($validated, $product, $start, $end, $duration, $rentalFee, $depositAmount, $invoiceNumber): void {
            Rental::create([
                'invoice_number' => $invoiceNumber,
                'customer_id' => $validated['customer_id'],
                'product_id' => $product->id,
                'start_date' => $start->toDateString(),
                'end_date' => $end->toDateString(),
                'duration_days' => $duration,
                'payment_method' => $validated['payment_method'],
                'rental_fee' => $rentalFee,
                'deposit_amount' => $depositAmount,
                'penalty_fee' => 0,
                'total_received' => $rentalFee + $depositAmount,
                'financial_status' => Rental::STATUS_ESCROW_HELD,
                'order_status' => 'active',
                'notes' => 'Pesanan baru dibuat dari Admin Portal',
                'paid_at' => now(),
            ]);

            if ($product->stock_rented < $product->stock_total) {
                $product->increment('stock_rented');
            }
        });

        return redirect()->route('admin.orders')->with('success', "Pesanan {$invoiceNumber} berhasil dibuat dan deposit ditahan di escrow.");
    }

    /**
     * Display Manajemen Pembayaran page.
     */
    public function payments(): View
    {
        $methodBreakdown = Rental::select('payment_method', DB::raw('COUNT(*) as total_tx'), DB::raw('SUM(total_received) as total_amount'))
            ->groupBy('payment_method')
            ->orderByDesc('total_amount')
            ->get();

        $payments = Rental::with(['customer', 'product'])
            ->orderByDesc('paid_at')
            ->paginate(10);

        return view('admin.payments', [
            'methodBreakdown' => $methodBreakdown,
            'payments' => $payments,
        ]);
    }

    /**
     * Display Manajemen Pengembalian page.
     */
    public function returns(): View
    {
        $activeEscrows = Rental::with(['customer', 'product.category'])
            ->where('financial_status', Rental::STATUS_ESCROW_HELD)
            ->orderBy('end_date')
            ->paginate(10);

        return view('admin.returns', [
            'activeEscrows' => $activeEscrows,
        ]);
    }

    /**
     * Process an item return and either refund deposit fully or record penalty.
     */
    public function processReturn(Request $request, Rental $rental): RedirectResponse
    {
        $validated = $request->validate([
            'penalty_fee' => ['nullable', 'integer', 'min:0'],
            'notes' => ['nullable', 'string', 'max:255'],
        ]);

        $penalty = (int) ($validated['penalty_fee'] ?? 0);

        DB::transaction(function () use ($rental, $penalty, $validated): void {
            $rental->update([
                'penalty_fee' => $penalty,
                'total_received' => $rental->rental_fee + $rental->deposit_amount + $penalty,
                'financial_status' => $penalty > 0 ? Rental::STATUS_PENALTY_DEDUCTED : Rental::STATUS_REFUNDED,
                'order_status' => 'completed',
                'returned_at' => now(),
                'notes' => $validated['notes'] ?: ($penalty > 0 ? 'Dikembalikan dengan biaya tambahan/denda' : 'Unit kembali aman, deposit direfund penuh'),
            ]);

            if ($rental->product && $rental->product->stock_rented > 0) {
                $rental->product->decrement('stock_rented');
            }
        });

        return redirect()->route('admin.returns')->with('success', "Pengembalian {$rental->invoice_number} berhasil diproses.");
    }

    /**
     * Display Data Pelanggan page.
     */
    public function customers(): View
    {
        $customers = Customer::withCount('rentals')
            ->withSum('rentals', 'total_received')
            ->orderByDesc('rentals_sum_total_received')
            ->get();

        return view('admin.customers', [
            'customers' => $customers,
        ]);
    }

    /**
     * Display Pengaturan page.
     */
    public function settings(): View
    {
        return view('admin.settings');
    }
}
