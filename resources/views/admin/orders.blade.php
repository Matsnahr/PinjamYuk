@extends('layouts.admin')

@section('title', 'Manajemen Pesanan — PinjamYuk Admin Portal')

@section('content')
<div class="max-w-[1440px] mx-auto space-y-6">
    <div class="flex flex-wrap items-center justify-between gap-4">
        <div>
            <h1 class="text-[26px] font-bold text-slate-900">Manajemen Pesanan</h1>
            <p class="text-[13px] text-slate-500 mt-0.5">Buat pesanan sewa baru atau pantau status kontrak peminjaman barang.</p>
        </div>

        <div class="flex items-center gap-2">
            @foreach (['all' => 'Semua', 'active' => 'Sedang Disewa', 'completed' => 'Selesai'] as $key => $label)
                <a href="{{ route('admin.orders', ['status' => $key]) }}"
                   class="px-3.5 py-2 rounded-xl text-[12.5px] font-semibold {{ $status === $key ? 'bg-[#2563EB] text-white' : 'bg-white border border-slate-200 text-slate-600' }}">
                    {{ $label }}
                </a>
            @endforeach
        </div>
    </div>

    <!-- Create Rental Order Form -->
    <form method="POST" action="{{ route('admin.orders.store') }}" class="bg-white rounded-2xl border border-slate-200/80 p-5 shadow-2xs grid grid-cols-1 md:grid-cols-6 gap-3 items-end">
        @csrf
        <div>
            <label class="block text-[11px] font-semibold uppercase text-slate-500 mb-1">Pelanggan</label>
            <select name="customer_id" class="w-full px-3 py-2 rounded-xl border border-slate-200 text-[13px]">
                @foreach ($customers as $customer)
                    <option value="{{ $customer->id }}">{{ $customer->name }}</option>
                @endforeach
            </select>
        </div>
        <div class="md:col-span-2">
            <label class="block text-[11px] font-semibold uppercase text-slate-500 mb-1">Unit Barang</label>
            <select name="product_id" class="w-full px-3 py-2 rounded-xl border border-slate-200 text-[13px]">
                @foreach ($products as $product)
                    <option value="{{ $product->id }}">{{ $product->name }} (Rp {{ \App\Models\Rental::formatRupiah($product->daily_rate) }}/hr)</option>
                @endforeach
            </select>
        </div>
        <div>
            <label class="block text-[11px] font-semibold uppercase text-slate-500 mb-1">Mulai &amp; Durasi</label>
            <div class="flex gap-2">
                <input type="date" name="start_date" value="2024-10-24" required class="w-2/3 px-2.5 py-2 rounded-xl border border-slate-200 text-[12.5px]">
                <input type="number" name="duration_days" value="2" min="1" max="30" required class="w-1/3 px-2.5 py-2 rounded-xl border border-slate-200 text-[13px]">
            </div>
        </div>
        <div>
            <label class="block text-[11px] font-semibold uppercase text-slate-500 mb-1">Metode Bayar</label>
            <select name="payment_method" class="w-full px-3 py-2 rounded-xl border border-slate-200 text-[13px]">
                <option value="QRIS BCA">QRIS BCA</option>
                <option value="Mandiri VA">Mandiri VA</option>
                <option value="BCA VA">BCA VA</option>
                <option value="GoPay">GoPay</option>
            </select>
        </div>
        <button type="submit" class="px-4 py-2 rounded-xl bg-[#2563EB] hover:bg-blue-700 text-white text-[13px] font-semibold cursor-pointer">
            + Buat Pesanan
        </button>
    </form>

    <div class="bg-white rounded-2xl border border-slate-200/80 shadow-2xs overflow-hidden">
        <div class="overflow-x-auto">
            <table class="w-full text-left border-collapse">
                <thead>
                    <tr class="bg-[#F1F5FB] border-b border-slate-200/70 text-[11px] font-bold uppercase tracking-wider text-slate-500">
                        <th class="py-3.5 px-6">INVOICE &amp; PELANGGAN</th>
                        <th class="py-3.5 px-4">UNIT BARANG</th>
                        <th class="py-3.5 px-4">JADWAL SEWA</th>
                        <th class="py-3.5 px-4">TOTAL DITERIMA</th>
                        <th class="py-3.5 px-6">STATUS</th>
                    </tr>
                </thead>
                <tbody class="divide-y divide-slate-100 text-[13px]">
                    @foreach ($orders as $order)
                        <tr class="hover:bg-slate-50/70">
                            <td class="py-3.5 px-6">
                                <div class="font-bold text-slate-900">{{ $order->invoice_number }}</div>
                                <div class="text-[12px] text-slate-500">{{ $order->customer->name }}</div>
                            </td>
                            <td class="py-3.5 px-4 text-slate-700">{{ $order->product->name }}</td>
                            <td class="py-3.5 px-4 text-slate-600">{{ $order->start_date->format('d M') }} - {{ $order->end_date->format('d M Y') }} ({{ $order->duration_days }} hr)</td>
                            <td class="py-3.5 px-4 font-bold text-slate-900">Rp {{ \App\Models\Rental::formatRupiah($order->total_received) }}</td>
                            <td class="py-3.5 px-6">
                                <span class="inline-flex px-3 py-1 rounded-full text-[11.5px] font-semibold {{ $order->order_status === 'active' ? 'bg-[#FDE68A]/70 text-[#92400E]' : 'bg-[#EAF1FF] text-[#2563EB]' }}">
                                    {{ $order->financial_status_label }}
                                </span>
                            </td>
                        </tr>
                    @endforeach
                </tbody>
            </table>
        </div>
        <div class="p-4 border-t border-slate-100">
            {{ $orders->links() }}
        </div>
    </div>
</div>
@endsection
