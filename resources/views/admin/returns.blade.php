@extends('layouts.admin')

@section('title', 'Manajemen Pengembalian — PinjamYuk Admin Portal')

@section('content')
<div class="max-w-[1440px] mx-auto space-y-6">
    <div>
        <h1 class="text-[26px] font-bold text-slate-900">Manajemen Pengembalian &amp; Pelepasan Escrow</h1>
        <p class="text-[13px] text-slate-500 mt-0.5">Verifikasi kondisi unit kembali untuk melakukan refund deposit penuh atau pemotongan denda.</p>
    </div>

    <div class="bg-white rounded-2xl border border-slate-200/80 shadow-2xs overflow-hidden">
        <div class="overflow-x-auto">
            <table class="w-full text-left border-collapse">
                <thead>
                    <tr class="bg-[#F1F5FB] border-b border-slate-200/70 text-[11px] font-bold uppercase tracking-wider text-slate-500">
                        <th class="py-3.5 px-6">INVOICE &amp; PENYEWA</th>
                        <th class="py-3.5 px-4">UNIT BARANG</th>
                        <th class="py-3.5 px-4">BATAS KEMBALI</th>
                        <th class="py-3.5 px-4">DEPOSIT DITAHAN</th>
                        <th class="py-3.5 px-6 text-right">AKSI PENGEMBALIAN</th>
                    </tr>
                </thead>
                <tbody class="divide-y divide-slate-100 text-[13px]">
                    @forelse ($activeEscrows as $rental)
                        <tr class="hover:bg-slate-50/70">
                            <td class="py-4 px-6">
                                <div class="font-bold text-slate-900">{{ $rental->customer->name }}</div>
                                <div class="text-[12px] text-slate-400">{{ $rental->invoice_number }}</div>
                            </td>
                            <td class="py-4 px-4">{{ $rental->product->name }}</td>
                            <td class="py-4 px-4 text-slate-600">{{ $rental->end_date->format('d M Y') }}</td>
                            <td class="py-4 px-4 font-bold text-[#B45309]">Rp {{ \App\Models\Rental::formatRupiah($rental->deposit_amount) }}</td>
                            <td class="py-4 px-6">
                                <form method="POST" action="{{ route('admin.returns.process', $rental) }}" class="flex items-center justify-end gap-2">
                                    @csrf
                                    <input type="number" name="penalty_fee" min="0" placeholder="Denda (Rp)" class="w-28 px-2.5 py-1.5 rounded-lg border border-slate-200 text-[12px]">
                                    <button type="submit" class="px-3.5 py-1.5 rounded-lg bg-[#2563EB] hover:bg-blue-700 text-white text-[12px] font-semibold cursor-pointer">
                                        Proses Kembali
                                    </button>
                                </form>
                            </td>
                        </tr>
                    @empty
                        <tr>
                            <td colspan="5" class="py-10 text-center text-slate-500">Semua unit sudah dikembalikan dan deposit escrow sudah direkonsiliasi.</td>
                        </tr>
                    @endforelse
                </tbody>
            </table>
        </div>
        <div class="p-4 border-t border-slate-100">
            {{ $activeEscrows->links() }}
        </div>
    </div>
</div>
@endsection
