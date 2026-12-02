@extends('layouts.admin')

@section('title', 'Pengaturan — PinjamYuk Admin Portal')

@section('content')
<div class="max-w-[960px] space-y-6">
    <div>
        <h1 class="text-[26px] font-bold text-slate-900">Pengaturan Portal &amp; Escrow</h1>
        <p class="text-[13px] text-slate-500 mt-0.5">Konfigurasi outlet aktif, kebijakan deposit escrow, dan otorisasi administrator.</p>
    </div>

    <div class="bg-white rounded-2xl border border-slate-200/80 p-6 shadow-2xs space-y-5">
        <div class="grid grid-cols-1 sm:grid-cols-2 gap-5 text-[13px]">
            <div>
                <div class="text-[11px] font-semibold uppercase text-slate-400">Nama Outlet Utama</div>
                <div class="mt-1 font-bold text-slate-900">Utama Jakarta Pusat</div>
            </div>
            <div>
                <div class="text-[11px] font-semibold uppercase text-slate-400">Status Operasional</div>
                <div class="mt-1 font-bold text-emerald-600">Buka (08:00 - 21:00 WIB)</div>
            </div>
            <div>
                <div class="text-[11px] font-semibold uppercase text-slate-400">Penahanan Deposit Escrow</div>
                <div class="mt-1 font-semibold text-slate-800">Otomatis dilepas maks. 1x24 jam setelah QC unit selesai</div>
            </div>
            <div>
                <div class="text-[11px] font-semibold uppercase text-slate-400">Super Administrator</div>
                <div class="mt-1 font-semibold text-slate-800">Bagus Pratama (bagus.pratama@pinjamyuk.id)</div>
            </div>
        </div>
    </div>
</div>
@endsection
