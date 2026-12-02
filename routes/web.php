<?php

use App\Http\Controllers\Admin\FinanceReportController;
use App\Http\Controllers\Admin\PortalController;
use Illuminate\Support\Facades\Route;

Route::get('/', [FinanceReportController::class, 'index'])->name('admin.finance');
Route::get('/laporan-keuangan', [FinanceReportController::class, 'index'])->name('admin.finance.report');
Route::get('/laporan-keuangan/export', [FinanceReportController::class, 'export'])->name('admin.finance.export');

Route::get('/ringkasan', [PortalController::class, 'overview'])->name('admin.overview');
Route::get('/produk', [PortalController::class, 'products'])->name('admin.products');
Route::post('/produk', [PortalController::class, 'storeProduct'])->name('admin.products.store');
Route::get('/pesanan', [PortalController::class, 'orders'])->name('admin.orders');
Route::post('/pesanan', [PortalController::class, 'storeOrder'])->name('admin.orders.store');
Route::get('/pembayaran', [PortalController::class, 'payments'])->name('admin.payments');
Route::get('/pengembalian', [PortalController::class, 'returns'])->name('admin.returns');
Route::post('/pengembalian/{rental}', [PortalController::class, 'processReturn'])->name('admin.returns.process');
Route::get('/pelanggan', [PortalController::class, 'customers'])->name('admin.customers');
Route::get('/pengaturan', [PortalController::class, 'settings'])->name('admin.settings');
