@extends('layouts.admin')

@section('title', 'Manajemen Pembayaran — PinjamYuk Admin Portal')

@section('content')
<div class="max-w-[1440px] mx-auto space-y-6">
    <div>
        <h1 class="text-[26px] font-bold text-slate-900">Manajemen Pembayaran</h1>
        <p class="text-[13px] text-slate-500 mt-0.5">Rekapitulasi kanal pembayaran QRIS, Virtual Account, dan e-wallet pelanggan.</p>
    </div>

    <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-5 gap-4">
        @foreach ($methodBreakdown as $channel)
            <div class="bg-white rounded-2xl border border-slate-200/80 p-4 shadow-2xs">
                <div class="text-[12px] font-bold text-slate-500 uppercase">{{ $channel->payment_method }}</div>
                <div class="mt-2 text-[19px] font-bold text-slate-900">Rp {{ \App\Models\Rental::formatRupiah((int) $channel->total_amount) }}</div>
                <div class="mt-1 text-[12px] text-[#2563EB] font-semibold">{{ $channel->total_tx }} transaksi</div>
            </div>
        @endforeach
    </div>

    <div class="bg-white rounded-2xl border border-slate-200/80 shadow-2xs overflow-hidden">
        <div class="overflow-x-auto">
            <table class="w-full text-left border-collapse">
                <thead>
                    <tr class="bg-[#F1F5FB] border-b border-slate-200/70 text-[11px] font-bold uppercase tracking-wider text-slate-500">
                        <th class="py-3.5 px-6">INVOICE</th>
                        <th class="py-3.5 px-4">PELANGGAN</th>
                        <th class="py-3.5 px-4">METODE</th>
                        <th class="py-3.5 px-4">SEWA MURNI</th>
                        <th class="py-3.5 px-4">ESCROW</th>
                        <th class="py-3.5 px-6">WAKTU BAYAR</th>
                    </tr>
                </thead>
                <tbody class="divide-y divide-slate-100 text-[13px]">
                    @foreach ($payments as $pay)
                        <tr>
                            <td class="py-3.5 px-6 font-bold text-slate-900">{{ $pay->invoice_number }}</td>
                            <td class="py-3.5 px-4">{{ $pay->customer->name }}</td>
                            <td class="py-3.5 px-4 font-medium">{{ $pay->payment_method }}</td>
                            <td class="py-3.5 px-4 font-bold text-[#2563EB]">Rp {{ \App\Models\Rental::formatRupiah($pay->rental_fee) }}</td>
                            <td class="py-3.5 px-4 text-slate-600">Rp {{ \App\Models\Rental::formatRupiah($pay->deposit_amount) }}</td>
                            <td class="py-3.5 px-6 text-slate-500">{{ $pay->paid_at?->format('d M Y, H:i') }}</td>
                        </tr>
                    @endforeach
                </tbody>
            </table>
        </div>
        <div class="p-4 border-t border-slate-100">
            {{ $payments->links() }}
        </div>
    </div>
</div>
@endsection
