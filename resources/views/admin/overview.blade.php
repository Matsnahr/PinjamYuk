@extends('layouts.admin')

@section('title', 'Ringkasan & Dashboard — PinjamYuk Admin Portal')

@section('content')
<div class="max-w-[1440px] mx-auto space-y-6">
    <div class="flex flex-wrap items-center justify-between gap-4">
        <div>
            <h1 class="text-[26px] font-bold text-slate-900">Ringkasan &amp; Dashboard</h1>
            <p class="text-[13px] text-slate-500 mt-0.5">Ikhtisar operasional inventaris, penyewaan aktif, dan pelanggan PinjamYuk.</p>
        </div>
        <a href="{{ route('admin.finance') }}" class="px-4 py-2 rounded-xl bg-[#2563EB] hover:bg-blue-700 text-white text-[13px] font-semibold">
            Buka Laporan Keuangan &rarr;
        </a>
    </div>

    <div class="grid grid-cols-1 sm:grid-cols-2 xl:grid-cols-4 gap-5">
        <div class="bg-white rounded-2xl border border-slate-200/80 p-5 shadow-2xs">
            <div class="text-[11px] font-semibold uppercase tracking-wider text-slate-500">UNIT SEDANG DISEWA</div>
            <div class="mt-2 text-[28px] font-bold text-[#2563EB]">{{ $rentedUnits }} / {{ $totalProducts }}</div>
            <div class="mt-1 text-[12px] text-slate-500">{{ $activeRentalsCount }} kontrak sewa aktif</div>
        </div>
        <div class="bg-white rounded-2xl border border-slate-200/80 p-5 shadow-2xs">
            <div class="text-[11px] font-semibold uppercase tracking-wider text-slate-500">PENDAPATAN OKTOBER</div>
            <div class="mt-2 text-[28px] font-bold text-slate-900">Rp {{ \App\Models\Rental::formatRupiah($octRevenue) }}</div>
            <div class="mt-1 text-[12px] text-slate-500">Sewa murni di luar deposit escrow</div>
        </div>
        <div class="bg-white rounded-2xl border border-slate-200/80 p-5 shadow-2xs">
            <div class="text-[11px] font-semibold uppercase tracking-wider text-slate-500">PELANGGAN TERDAFTAR</div>
            <div class="mt-2 text-[28px] font-bold text-slate-900">{{ $totalCustomers }}</div>
            <div class="mt-1 text-[12px] text-slate-500">Semua identitas terverifikasi</div>
        </div>
        <div class="bg-white rounded-2xl border border-slate-200/80 p-5 shadow-2xs">
            <div class="text-[11px] font-semibold uppercase tracking-wider text-slate-500">STATUS OUTLET</div>
            <div class="mt-2 text-[22px] font-bold text-emerald-600">Buka • Operasional</div>
            <div class="mt-1 text-[12px] text-slate-500">Utama Jakarta Pusat (08:00 - 21:00)</div>
        </div>
    </div>

    <div class="grid grid-cols-1 lg:grid-cols-12 gap-5">
        <div class="lg:col-span-7 bg-white rounded-2xl border border-slate-200/80 p-6 shadow-2xs">
            <h2 class="text-[17px] font-bold text-slate-900 mb-4">Pesanan Terbaru</h2>
            <div class="divide-y divide-slate-100">
                @foreach ($recentOrders as $order)
                    <div class="py-3 flex items-center justify-between gap-4 text-[13px]">
                        <div>
                            <div class="font-bold text-slate-900">{{ $order->customer->name }} <span class="text-slate-400 font-normal">({{ $order->invoice_number }})</span></div>
                            <div class="text-[12px] text-slate-500">{{ $order->product->name }} • {{ $order->duration_days }} Hari</div>
                        </div>
                        <div class="text-right">
                            <div class="font-bold text-[#2563EB]">Rp {{ \App\Models\Rental::formatRupiah($order->rental_fee) }}</div>
                            <div class="text-[11px] text-slate-500">{{ $order->financial_status_label }}</div>
                        </div>
                    </div>
                @endforeach
            </div>
        </div>

        <div class="lg:col-span-5 bg-white rounded-2xl border border-slate-200/80 p-6 shadow-2xs">
            <h2 class="text-[17px] font-bold text-slate-900 mb-4">Unit Paling Laris Disewa</h2>
            <div class="space-y-4">
                @foreach ($topProducts as $product)
                    <div>
                        <div class="flex items-center justify-between text-[13px]">
                            <span class="font-semibold text-slate-800">{{ $product->name }}</span>
                            <span class="font-bold text-[#2563EB]">{{ $product->stock_rented }}/{{ $product->stock_total }} unit</span>
                        </div>
                        <div class="mt-1.5 h-2 bg-slate-100 rounded-full overflow-hidden">
                            @php $pct = $product->stock_total > 0 ? round(($product->stock_rented / $product->stock_total) * 100) : 0; @endphp
                            <div class="h-full bg-[#2563EB] rounded-full" style="width: {{ $pct }}%"></div>
                        </div>
                    </div>
                @endforeach
            </div>
        </div>
    </div>
</div>
@endsection
