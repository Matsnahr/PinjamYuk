<?php

namespace Tests\Feature;

use App\Models\Category;
use App\Models\Customer;
use App\Models\Product;
use App\Models\Rental;
use Database\Seeders\RentalSeeder;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

class AdminDashboardTest extends TestCase
{
    use RefreshDatabase;

    protected function setUp(): void
    {
        parent::setUp();
        $this->seed(RentalSeeder::class);
    }

    public function test_finance_dashboard_displays_exact_seeded_metrics_and_transactions(): void
    {
        $response = $this->get('/');

        $response->assertOk()
            ->assertSee('PinjamYuk Admin Portal')
            ->assertSee('Laporan Pendapatan &amp; Keuangan', false)
            ->assertSee('Rp 48.750.000')
            ->assertSee('Rp 19.400.000')
            ->assertSee('Rp 32.150.000')
            ->assertSee('Rp 1.850.000')
            ->assertSee('78 Unit Sedang Disewa')
            ->assertSee('264 Transaksi Selesai')
            ->assertSee('6 Kasus Penalti')
            ->assertSee('Arya Nugraha')
            ->assertSee('Fajar Wicaksono')
            ->assertSee('Fotografi &amp; Kamera', false);
    }

    public function test_finance_dashboard_filters_and_search_work(): void
    {
        $this->get('/?category=fotografi-kamera')
            ->assertOk()
            ->assertSee('Rp 22.425.000')
            ->assertSee('Arya Nugraha');

        $this->get('/?search=Fajar')
            ->assertOk()
            ->assertSee('Fajar Wicaksono')
            ->assertDontSee('Canon EOS R50 + Lens 18-45mm');

        $this->get('/?period=2024-09')
            ->assertOk()
            ->assertSee('Rp 41.175.000');
    }

    public function test_finance_report_csv_export_downloads_successfully(): void
    {
        $response = $this->get('/laporan-keuangan/export?search=Arya');

        $response->assertOk();
        $this->assertStringContainsString('text/csv', (string) $response->headers->get('content-type'));

        $content = $response->streamedContent();
        $this->assertStringContainsString('Arya Nugraha', $content);
        $this->assertStringContainsString('INV-PY-2410-0342', $content);
    }

    public function test_all_sidebar_pages_render_successfully(): void
    {
        foreach ([
            '/ringkasan',
            '/produk',
            '/pesanan',
            '/pembayaran',
            '/pengembalian',
            '/laporan-keuangan',
            '/pelanggan',
            '/pengaturan',
        ] as $uri) {
            $this->get($uri)->assertOk();
        }
    }

    public function test_admin_can_create_product_create_order_and_process_return(): void
    {
        $category = Category::firstOrFail();
        $customer = Customer::firstOrFail();

        $this->post('/produk', [
            'category_id' => $category->id,
            'name' => 'Sony A7 IV Body',
            'sku' => 'CAM-A74-99',
            'daily_rate' => 250000,
            'deposit_amount' => 500000,
            'stock_total' => 4,
        ])->assertRedirect('/produk');

        $product = Product::where('sku', 'CAM-A74-99')->firstOrFail();
        $this->assertSame(4, $product->stock_total);

        $this->post('/pesanan', [
            'customer_id' => $customer->id,
            'product_id' => $product->id,
            'start_date' => '2024-10-25',
            'duration_days' => 2,
            'payment_method' => 'QRIS BCA',
        ])->assertRedirect('/pesanan');

        $rental = Rental::where('product_id', $product->id)->firstOrFail();
        $this->assertSame(Rental::STATUS_ESCROW_HELD, $rental->financial_status);
        $this->assertSame(500000, $rental->rental_fee);

        $this->post("/pengembalian/{$rental->id}", [
            'penalty_fee' => 50000,
            'notes' => 'Terlambat 2 jam',
        ])->assertRedirect('/pengembalian');

        $rental->refresh();
        $this->assertSame(Rental::STATUS_PENALTY_DEDUCTED, $rental->financial_status);
        $this->assertSame(50000, $rental->penalty_fee);
        $this->assertSame('completed', $rental->order_status);
    }
}
