@extends('layouts.admin')

@section('title', 'Manajemen Produk — PinjamYuk Admin Portal')

@section('content')
<div class="max-w-[1440px] mx-auto space-y-6">
    <div class="flex flex-wrap items-center justify-between gap-4">
        <div>
            <h1 class="text-[26px] font-bold text-slate-900">Manajemen Produk</h1>
            <p class="text-[13px] text-slate-500 mt-0.5">Kelola inventaris unit barang sewaan, tarif harian, dan nominal deposit escrow.</p>
        </div>

        <form method="GET" action="{{ route('admin.products') }}" class="flex items-center gap-2.5">
            <select name="category" onchange="this.form.submit()" class="px-3.5 py-2 rounded-xl bg-white border border-slate-200 text-[13px] font-medium text-slate-700">
                <option value="all" @selected($categorySlug === 'all')>Semua Kategori</option>
                @foreach ($categories as $cat)
                    <option value="{{ $cat->slug }}" @selected($categorySlug === $cat->slug)>{{ $cat->name }}</option>
                @endforeach
            </select>
        </form>
    </div>

    <!-- Quick Add Product Form -->
    <form method="POST" action="{{ route('admin.products.store') }}" class="bg-white rounded-2xl border border-slate-200/80 p-5 shadow-2xs grid grid-cols-1 md:grid-cols-6 gap-3 items-end">
        @csrf
        <div class="md:col-span-2">
            <label class="block text-[11px] font-semibold uppercase text-slate-500 mb-1">Nama Unit Barang</label>
            <input type="text" name="name" required placeholder="Contoh: Sony A7 IV Body Only" class="w-full px-3 py-2 rounded-xl border border-slate-200 text-[13px]">
        </div>
        <div>
            <label class="block text-[11px] font-semibold uppercase text-slate-500 mb-1">Kategori</label>
            <select name="category_id" class="w-full px-3 py-2 rounded-xl border border-slate-200 text-[13px]">
                @foreach ($categories as $cat)
                    <option value="{{ $cat->id }}">{{ $cat->name }}</option>
                @endforeach
            </select>
        </div>
        <div>
            <label class="block text-[11px] font-semibold uppercase text-slate-500 mb-1">SKU</label>
            <input type="text" name="sku" required placeholder="CAM-A74-09" class="w-full px-3 py-2 rounded-xl border border-slate-200 text-[13px]">
        </div>
        <div>
            <label class="block text-[11px] font-semibold uppercase text-slate-500 mb-1">Tarif/Hari &amp; Deposit</label>
            <div class="flex gap-2">
                <input type="number" name="daily_rate" required min="1000" placeholder="Tarif" class="w-1/2 px-2.5 py-2 rounded-xl border border-slate-200 text-[13px]">
                <input type="number" name="deposit_amount" required min="0" placeholder="Deposit" class="w-1/2 px-2.5 py-2 rounded-xl border border-slate-200 text-[13px]">
            </div>
        </div>
        <div class="flex gap-2">
            <div class="w-20">
                <label class="block text-[11px] font-semibold uppercase text-slate-500 mb-1">Stok</label>
                <input type="number" name="stock_total" required min="1" value="3" class="w-full px-2.5 py-2 rounded-xl border border-slate-200 text-[13px]">
            </div>
            <button type="submit" class="flex-1 px-4 py-2 rounded-xl bg-[#2563EB] hover:bg-blue-700 text-white text-[13px] font-semibold cursor-pointer">
                + Tambah
            </button>
        </div>
    </form>

    <!-- Inventory Table -->
    <div class="bg-white rounded-2xl border border-slate-200/80 shadow-2xs overflow-hidden">
        <div class="overflow-x-auto">
            <table class="w-full text-left border-collapse">
                <thead>
                    <tr class="bg-[#F1F5FB] border-b border-slate-200/70 text-[11px] font-bold uppercase tracking-wider text-slate-500">
                        <th class="py-3.5 px-6">UNIT BARANG &amp; SKU</th>
                        <th class="py-3.5 px-4">KATEGORI</th>
                        <th class="py-3.5 px-4">TARIF / HARI</th>
                        <th class="py-3.5 px-4">DEPOSIT (ESCROW)</th>
                        <th class="py-3.5 px-4">UTILISASI STOK</th>
                        <th class="py-3.5 px-6">KONDISI</th>
                    </tr>
                </thead>
                <tbody class="divide-y divide-slate-100 text-[13px]">
                    @foreach ($products as $product)
                        <tr class="hover:bg-slate-50/70">
                            <td class="py-4 px-6">
                                <div class="font-bold text-slate-900">{{ $product->name }}</div>
                                <div class="text-[12px] text-slate-400">{{ $product->sku }}</div>
                            </td>
                            <td class="py-4 px-4 text-slate-600">{{ $product->category->name }}</td>
                            <td class="py-4 px-4 font-bold text-[#2563EB]">Rp {{ \App\Models\Rental::formatRupiah($product->daily_rate) }}</td>
                            <td class="py-4 px-4 font-medium text-slate-700">Rp {{ \App\Models\Rental::formatRupiah($product->deposit_amount) }}</td>
                            <td class="py-4 px-4">
                                <span class="font-semibold text-slate-900">{{ $product->stock_rented }} disewa</span>
                                <span class="text-slate-400"> / {{ $product->stock_total }} total ({{ $product->available_stock }} tersedia)</span>
                            </td>
                            <td class="py-4 px-6">
                                <span class="inline-flex px-2.5 py-1 rounded-full bg-emerald-50 text-emerald-700 text-[11.5px] font-semibold">Baik &amp; Siap Sewa</span>
                            </td>
                        </tr>
                    @endforeach
                </tbody>
            </table>
        </div>
    </div>
</div>
@endsection
