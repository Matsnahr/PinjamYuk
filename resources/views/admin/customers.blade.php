@extends('layouts.admin')

@section('title', 'Data Pelanggan — PinjamYuk Admin Portal')

@section('content')
<div class="max-w-[1440px] mx-auto space-y-6">
    <div>
        <h1 class="text-[26px] font-bold text-slate-900">Data Pelanggan</h1>
        <p class="text-[13px] text-slate-500 mt-0.5">Daftar penyewa terverifikasi beserta riwayat frekuensi sewa dan total transaksi.</p>
    </div>

    <div class="bg-white rounded-2xl border border-slate-200/80 shadow-2xs overflow-hidden">
        <div class="overflow-x-auto">
            <table class="w-full text-left border-collapse">
                <thead>
                    <tr class="bg-[#F1F5FB] border-b border-slate-200/70 text-[11px] font-bold uppercase tracking-wider text-slate-500">
                        <th class="py-3.5 px-6">PELANGGAN</th>
                        <th class="py-3.5 px-4">KONTAK</th>
                        <th class="py-3.5 px-4">KOTA</th>
                        <th class="py-3.5 px-4">TOTAL SEWA</th>
                        <th class="py-3.5 px-4">NILAI TRANSAKSI</th>
                        <th class="py-3.5 px-6">VERIFIKASI KTP/SIM</th>
                    </tr>
                </thead>
                <tbody class="divide-y divide-slate-100 text-[13px]">
                    @foreach ($customers as $customer)
                        <tr>
                            <td class="py-3.5 px-6">
                                <div class="flex items-center gap-3">
                                    <div class="w-9 h-9 rounded-full bg-[#EEF2F7] text-slate-700 font-bold text-[12px] flex items-center justify-center">{{ $customer->initials }}</div>
                                    <span class="font-bold text-slate-900">{{ $customer->name }}</span>
                                </div>
                            </td>
                            <td class="py-3.5 px-4">
                                <div class="text-slate-700">{{ $customer->phone }}</div>
                                <div class="text-[12px] text-slate-400">{{ $customer->email }}</div>
                            </td>
                            <td class="py-3.5 px-4 text-slate-600">{{ $customer->city }}</td>
                            <td class="py-3.5 px-4 font-semibold text-slate-800">{{ $customer->rentals_count }}x sewa</td>
                            <td class="py-3.5 px-4 font-bold text-[#2563EB]">Rp {{ \App\Models\Rental::formatRupiah((int) ($customer->rentals_sum_total_received ?? 0)) }}</td>
                            <td class="py-3.5 px-6">
                                <span class="inline-flex px-2.5 py-1 rounded-full bg-[#EAF1FF] text-[#2563EB] text-[11.5px] font-semibold">Terverifikasi</span>
                            </td>
                        </tr>
                    @endforeach
                </tbody>
            </table>
        </div>
    </div>
</div>
@endsection
