@extends('layouts.admin')

@section('title', 'Laporan Pendapatan & Keuangan — PinjamYuk Admin Portal')

@section('content')
<div class="max-w-[1440px] mx-auto space-y-6">
    <!-- Page Title & Top Filter Bar -->
    <form id="finance-filter-form" method="GET" action="{{ route('admin.finance') }}" class="flex flex-col xl:flex-row xl:items-center justify-between gap-4">
        <input type="hidden" name="chart_mode" id="chart-mode-input" value="{{ $chartMode }}">
        <div class="flex items-center gap-3.5">
            <h1 class="text-[26px] sm:text-[28px] font-bold text-slate-900 leading-tight tracking-tight">
                Laporan Pendapatan &amp; Keuangan
            </h1>
            <span class="inline-flex items-center px-3 py-1 rounded-full bg-[#EAF1FF] border border-[#D4E3FF] text-[#2563EB] text-[11.5px] font-semibold whitespace-nowrap">
                Periode Aktif
            </span>
        </div>

        <div class="flex flex-wrap items-center gap-2.5 xl:justify-end">
            <!-- Date Range Filter -->
            <div class="relative inline-flex items-center bg-white border border-slate-200 rounded-xl px-3 py-2 shadow-2xs hover:border-slate-300 transition-colors">
                <svg class="w-4 h-4 text-slate-400 mr-2 shrink-0" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
                    <rect x="3" y="4" width="18" height="18" rx="2" />
                    <path d="M16 2v4M8 2v4M3 10h18" />
                </svg>
                <select name="period" onchange="this.form.submit()" class="text-[13px] font-medium text-slate-700 bg-transparent pr-5 focus:outline-none cursor-pointer">
                    <option value="2024-10" @selected($period === '2024-10')>1 Okt 2024 - 31 Okt 2024 (Bulan Ini)</option>
                    <option value="2024-09" @selected($period === '2024-09')>1 Sep 2024 - 30 Sep 2024 (Bulan Lalu)</option>
                    <option value="all" @selected($period === 'all')>Semua Periode (2024)</option>
                </select>
            </div>

            <!-- Category Filter -->
            <div class="relative inline-flex items-center bg-white border border-slate-200 rounded-xl px-3 py-2 shadow-2xs hover:border-slate-300 transition-colors">
                <svg class="w-4 h-4 text-slate-400 mr-2 shrink-0" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
                    <rect x="3" y="3" width="7" height="7" rx="1.5" />
                    <rect x="14" y="3" width="7" height="7" rx="1.5" />
                    <rect x="3" y="14" width="7" height="7" rx="1.5" />
                    <rect x="14" y="14" width="7" height="7" rx="1.5" />
                </svg>
                <select name="category" onchange="this.form.submit()" class="text-[13px] font-medium text-slate-700 bg-transparent pr-4 focus:outline-none cursor-pointer">
                    <option value="all" @selected($categorySlug === 'all')>Semua Kategori</option>
                    @foreach ($categories as $cat)
                        <option value="{{ $cat->slug }}" @selected($categorySlug === $cat->slug)>{{ $cat->name }}</option>
                    @endforeach
                </select>
            </div>

            <!-- Transaction Status Filter -->
            <div class="relative inline-flex items-center bg-white border border-slate-200 rounded-xl px-3 py-2 shadow-2xs hover:border-slate-300 transition-colors">
                <svg class="w-4 h-4 text-slate-400 mr-2 shrink-0" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
                    <path d="M4 6h16M7 12h10M10 18h4" />
                </svg>
                <select name="status" onchange="this.form.submit()" class="text-[13px] font-medium text-slate-700 bg-transparent pr-4 focus:outline-none cursor-pointer">
                    <option value="all" @selected($status === 'all')>Status Transaksi</option>
                    <option value="escrow_held" @selected($status === 'escrow_held')>Sewa Masuk • Deposit Ditahan</option>
                    <option value="refunded" @selected($status === 'refunded')>Selesai • Deposit Direfund</option>
                    <option value="penalty_deducted" @selected($status === 'penalty_deducted')>Selesai • Potong Denda</option>
                </select>
            </div>

            <!-- Download Report Button -->
            <a href="{{ route('admin.finance.export', request()->query()) }}"
               class="inline-flex items-center gap-2 px-4 py-2 rounded-xl bg-[#2563EB] hover:bg-blue-700 text-white text-[13px] font-semibold shadow-sm shadow-blue-600/20 transition-colors">
                <svg class="w-4 h-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                    <path d="M12 16V4m0 12l-4-4m4 4l4-4" />
                    <path d="M4 17v2a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2v-2" />
                </svg>
                <span>Unduh Laporan</span>
            </a>
        </div>
    </form>

    <!-- 4 KPI Summary Cards -->
    <section class="grid grid-cols-1 sm:grid-cols-2 xl:grid-cols-4 gap-5">
        <!-- KPI 1: Total Pendapatan Sewa Bersih -->
        <div class="bg-white rounded-2xl border border-slate-200/80 p-5 shadow-2xs hover:shadow-sm transition-shadow">
            <div class="flex items-start justify-between gap-2">
                <div class="w-10 h-10 rounded-xl bg-[#EEF4FF] text-[#2563EB] flex items-center justify-center shrink-0">
                    <svg class="w-5 h-5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
                        <rect x="2" y="6" width="20" height="12" rx="2" />
                        <circle cx="12" cy="12" r="2.5" />
                        <path d="M6 12h.01M18 12h.01" />
                    </svg>
                </div>
                <span class="inline-flex items-center gap-1 px-2.5 py-1 rounded-full bg-[#EAF1FF] text-[#2563EB] text-[11px] font-semibold">
                    <svg class="w-3 h-3" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2">
                        <path d="M3 17l6-6 4 4 8-8" />
                        <path d="M17 7h4v4" />
                    </svg>
                    {{ $kpis['growth_percent'] >= 0 ? '+' : '' }}{{ $kpis['growth_percent'] }}% vs bln lalu
                </span>
            </div>
            <div class="mt-4">
                <div class="text-[11px] font-semibold uppercase tracking-wider text-slate-500">TOTAL PENDAPATAN SEWA BERSIH</div>
                <div class="mt-1.5 text-[27px] font-bold text-[#2563EB] leading-tight tracking-tight">
                    Rp {{ \App\Models\Rental::formatRupiah($kpis['net_revenue']) }}
                </div>
                <div class="mt-1.5 text-[12px] text-slate-500">
                    Dari {{ number_format($kpis['transaction_count'], 0, ',', '.') }} transaksi sewa berhasil
                </div>
            </div>
        </div>

        <!-- KPI 2: Dana Deposit Aktif (Escrow) -->
        <div class="bg-white rounded-2xl border border-slate-200/80 p-5 shadow-2xs hover:shadow-sm transition-shadow">
            <div class="flex items-start justify-between gap-2">
                <div class="w-10 h-10 rounded-xl bg-[#FFF4E5] text-[#D97706] flex items-center justify-center shrink-0">
                    <svg class="w-5 h-5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
                        <rect x="4" y="11" width="16" height="10" rx="2" />
                        <path d="M8 11V7a4 4 0 0 1 8 0v4" />
                    </svg>
                </div>
                <span class="inline-flex items-center px-2.5 py-1 rounded-full bg-[#FDBA74]/70 text-[#7C2D12] text-[11px] font-semibold">
                    {{ $kpis['active_escrow_units'] }} Unit Sedang Disewa
                </span>
            </div>
            <div class="mt-4">
                <div class="text-[11px] font-semibold uppercase tracking-wider text-slate-500">DANA DEPOSIT AKTIF (ESCROW)</div>
                <div class="mt-1.5 text-[27px] font-bold text-slate-900 leading-tight tracking-tight">
                    Rp {{ \App\Models\Rental::formatRupiah($kpis['active_escrow_amount']) }}
                </div>
                <div class="mt-1.5 text-[12px] text-slate-500">
                    Akan direfund setelah barang kembali aman
                </div>
            </div>
        </div>

        <!-- KPI 3: Deposit Telah Dikembalikan -->
        <div class="bg-white rounded-2xl border border-slate-200/80 p-5 shadow-2xs hover:shadow-sm transition-shadow">
            <div class="flex items-start justify-between gap-2">
                <div class="w-10 h-10 rounded-xl bg-slate-100 text-slate-600 flex items-center justify-center shrink-0">
                    <svg class="w-5 h-5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
                        <circle cx="12" cy="12" r="9" />
                        <path d="M9 12l2 2 4-4" />
                    </svg>
                </div>
                <span class="inline-flex items-center px-2.5 py-1 rounded-full bg-slate-100 text-slate-600 text-[11px] font-semibold">
                    {{ $kpis['completed_count'] }} Transaksi Selesai
                </span>
            </div>
            <div class="mt-4">
                <div class="text-[11px] font-semibold uppercase tracking-wider text-slate-500">DEPOSIT TELAH DIKEMBALIKAN</div>
                <div class="mt-1.5 text-[27px] font-bold text-slate-900 leading-tight tracking-tight">
                    Rp {{ \App\Models\Rental::formatRupiah($kpis['refunded_deposit_amount']) }}
                </div>
                <div class="mt-1.5 text-[12px] text-slate-500">
                    Tingkat refund deposit penuh: {{ number_format($kpis['full_refund_rate'], 1) }}%
                </div>
            </div>
        </div>

        <!-- KPI 4: Biaya Tambahan / Denda -->
        <div class="bg-white rounded-2xl border border-slate-200/80 p-5 shadow-2xs hover:shadow-sm transition-shadow">
            <div class="flex items-start justify-between gap-2">
                <div class="w-10 h-10 rounded-xl bg-[#EEF4FF] text-[#2563EB] flex items-center justify-center shrink-0">
                    <svg class="w-5 h-5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
                        <path d="M12 3L2 20h20L12 3z" />
                        <path d="M12 10v4" />
                        <circle cx="12" cy="17" r="0.8" fill="currentColor" />
                    </svg>
                </div>
                <span class="inline-flex items-center px-2.5 py-1 rounded-full bg-[#EAF1FF] text-[#2563EB] text-[11px] font-semibold">
                    {{ $kpis['penalty_case_count'] }} Kasus Penalti
                </span>
            </div>
            <div class="mt-4">
                <div class="text-[11px] font-semibold uppercase tracking-wider text-slate-500">BIAYA TAMBAHAN / DENDA</div>
                <div class="mt-1.5 text-[27px] font-bold text-slate-900 leading-tight tracking-tight">
                    Rp {{ \App\Models\Rental::formatRupiah($kpis['penalty_amount']) }}
                </div>
                <div class="mt-1.5 text-[12px] text-slate-500">
                    Kompensasi overtime sewa &amp; cuci alat
                </div>
            </div>
        </div>
    </section>

    <!-- Middle Section: Cashflow Trend Chart + Category Revenue Breakdown -->
    <section class="grid grid-cols-1 xl:grid-cols-12 gap-5">
        <!-- Left Chart Card -->
        <div class="xl:col-span-7 bg-white rounded-2xl border border-slate-200/80 p-6 shadow-2xs flex flex-col justify-between">
            <div>
                <div class="flex flex-col sm:flex-row sm:items-start justify-between gap-4">
                    <div>
                        <h2 class="text-[18px] font-bold text-slate-900 leading-snug">Arus Kas &amp; Tren Pendapatan Sewa</h2>
                        <p class="text-[12.5px] text-slate-500 mt-1">
                            Data real-time {{ $period === '2024-09' ? 'bulan September 2024' : ($period === 'all' ? 'seluruh periode 2024' : 'bulan Oktober 2024') }}
                        </p>
                    </div>

                    <!-- Granularity Switcher -->
                    <div class="inline-flex items-center bg-[#F4F7FC] p-1 rounded-xl border border-slate-200/70 self-start">
                        @foreach (['harian' => 'Harian', 'mingguan' => 'Mingguan', 'bulanan' => 'Bulanan'] as $modeKey => $modeLabel)
                            <button type="button"
                                    data-chart-mode="{{ $modeKey }}"
                                    onclick="switchChartMode('{{ $modeKey }}')"
                                    class="chart-mode-btn px-3.5 py-1.5 rounded-lg text-[12px] font-semibold transition-all cursor-pointer {{ $chartMode === $modeKey ? 'bg-[#2563EB] text-white shadow-xs' : 'text-slate-600 hover:text-slate-900' }}">
                                {{ $modeLabel }}
                            </button>
                        @endforeach
                    </div>
                </div>

                <!-- Chart Legend -->
                <div class="flex flex-wrap items-center gap-6 mt-5 text-[12.5px] text-slate-600">
                    <div class="flex items-center gap-2">
                        <span class="w-3 h-3 rounded-xs bg-[#2563EB] inline-block"></span>
                        <span>Pendapatan Sewa Bersih (Net Revenue)</span>
                    </div>
                    <div class="flex items-center gap-2">
                        <span class="w-3 h-3 rounded-xs bg-[#F59E0B] inline-block"></span>
                        <span>Arus Masuk Deposit Escrow</span>
                    </div>
                </div>

                <!-- Interactive SVG Stacked Bar + Trend Line Chart -->
                <div class="relative mt-6">
                    <div id="cashflow-tooltip" class="hidden pointer-events-none absolute z-20 bg-slate-900 text-white text-[11.5px] rounded-xl px-3 py-2 shadow-lg whitespace-nowrap"></div>
                    <svg id="cashflow-chart" viewBox="0 0 680 230" class="w-full h-[220px] overflow-visible"></svg>
                </div>
            </div>

            <!-- Insight Footer Banner -->
            <div class="mt-5 bg-[#F4F7FC] border border-slate-200/60 rounded-xl px-4 py-3 flex flex-wrap items-center justify-between gap-3">
                <div class="flex items-center gap-2.5 text-[12.5px] text-slate-600">
                    <span class="text-[#2563EB] shrink-0">
                        <svg class="w-4 h-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                            <path d="M3 17l6-6 4 4 8-8" />
                            <path d="M17 7h4v4" />
                        </svg>
                    </span>
                    <span>Puncak perputaran sewa tercatat setiap hari Jumat - Minggu (Kamera Wedding &amp; Camping Gear).</span>
                </div>
                <span class="inline-flex items-center px-3 py-1 rounded-full bg-[#EAF1FF] text-[#2563EB] text-[11.5px] font-semibold whitespace-nowrap">
                    Konversi 84%
                </span>
            </div>
        </div>

        <!-- Right Category Revenue Breakdown Card -->
        <div class="xl:col-span-5 bg-white rounded-2xl border border-slate-200/80 p-6 shadow-2xs flex flex-col justify-between">
            <div>
                <div class="flex items-start justify-between gap-2">
                    <h2 class="text-[18px] font-bold text-slate-900 leading-snug">Penyumbang Omzet per Kategori</h2>
                    <span class="text-[12px] font-medium text-slate-400 whitespace-nowrap">{{ count($categoryStats) }} Kategori Utama</span>
                </div>
                <p class="text-[12.5px] text-slate-500 mt-1">
                    Kontribusi pendapatan kotor bersih berdasarkan portofolio rental yang paling diminati.
                </p>

                <div class="mt-5 space-y-5">
                    @foreach ($categoryStats as $cat)
                        @php
                            $barColor = match ($cat['color']) {
                                'amber' => 'bg-[#D97706]',
                                'slate' => 'bg-slate-600',
                                'indigo' => 'bg-[#2563EB]',
                                default => 'bg-[#2563EB]',
                            };
                            $percentColor = match ($cat['color']) {
                                'amber' => 'text-[#B45309]',
                                'slate' => 'text-slate-500',
                                default => 'text-[#2563EB]',
                            };
                            $iconColor = match ($cat['color']) {
                                'amber' => 'text-[#B45309] bg-[#FFF4E5]',
                                'slate' => 'text-slate-600 bg-slate-100',
                                default => 'text-[#2563EB] bg-[#EEF4FF]',
                            };
                        @endphp
                        <div>
                            <div class="flex items-center justify-between gap-3">
                                <div class="flex items-center gap-2.5 min-w-0">
                                    <span class="w-8 h-8 rounded-lg {{ $iconColor }} flex items-center justify-center shrink-0">
                                        @switch($cat['icon'])
                                            @case('camera')
                                                <svg class="w-4 h-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
                                                    <path d="M4 8a2 2 0 0 1 2-2h2l1.5-2h5L16 6h2a2 2 0 0 1 2 2v9a2 2 0 0 1-2 2H6a2 2 0 0 1-2-2V8z" />
                                                    <circle cx="12" cy="12.5" r="3" />
                                                </svg>
                                                @break
                                            @case('drone')
                                                <svg class="w-4 h-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
                                                    <path d="M12 3v18M3 12h18" />
                                                    <circle cx="6" cy="6" r="2" />
                                                    <circle cx="18" cy="6" r="2" />
                                                    <circle cx="6" cy="18" r="2" />
                                                    <circle cx="18" cy="18" r="2" />
                                                </svg>
                                                @break
                                            @case('tent')
                                                <svg class="w-4 h-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
                                                    <path d="M3 19L12 4l9 15H3z" />
                                                    <path d="M12 19v-6" />
                                                </svg>
                                                @break
                                            @default
                                                <svg class="w-4 h-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
                                                    <rect x="6" y="3" width="12" height="18" rx="2" />
                                                    <circle cx="12" cy="8" r="1.5" />
                                                    <circle cx="12" cy="14.5" r="3" />
                                                </svg>
                                        @endswitch
                                    </span>
                                    <span class="text-[13.5px] font-semibold text-slate-800 truncate">{{ $cat['name'] }}</span>
                                </div>
                                <div class="text-right shrink-0">
                                    <span class="text-[13.5px] font-bold text-slate-900">Rp {{ \App\Models\Rental::formatRupiah($cat['revenue']) }}</span>
                                    <span class="text-[12.5px] font-semibold {{ $percentColor }} ml-1">({{ $cat['percentage'] }}%)</span>
                                </div>
                            </div>

                            <div class="mt-2 h-2 w-full bg-slate-100 rounded-full overflow-hidden">
                                <div class="h-full rounded-full {{ $barColor }}" style="width: {{ max(4, min(100, $cat['percentage'] * 2)) }}%"></div>
                            </div>

                            <div class="mt-1.5 text-[11.5px] text-slate-400 truncate">
                                {{ $cat['description'] }}
                            </div>
                        </div>
                    @endforeach
                </div>
            </div>

            <!-- Utilization Rate Footer -->
            <div class="mt-6 bg-[#F4F7FC] border border-slate-200/60 rounded-xl px-4 py-3 flex items-center justify-between">
                <span class="text-[13px] font-medium text-slate-600">Rasio Utilisasi Aset Bulanan</span>
                <span class="text-[14px] font-bold text-[#2563EB]">{{ number_format($utilizationRate, 1) }}% Terisi</span>
            </div>
        </div>
    </section>

    <!-- Bottom Section: Transaction History & Escrow Reconciliation Table -->
    <section class="bg-white rounded-2xl border border-slate-200/80 shadow-2xs overflow-hidden">
        <div class="p-6 flex flex-col sm:flex-row sm:items-center justify-between gap-4">
            <div>
                <h2 class="text-[18px] font-bold text-slate-900">Riwayat Transaksi &amp; Arus Rekonsiliasi Escrow</h2>
                <p class="text-[12.5px] text-slate-500 mt-0.5">Pemisahan audit langsung antara Sewa Murni dan Deposit Pelanggan</p>
            </div>

            <form method="GET" action="{{ route('admin.finance') }}" class="flex items-center gap-2.5">
                <input type="hidden" name="period" value="{{ $period }}">
                <input type="hidden" name="category" value="{{ $categorySlug }}">
                <input type="hidden" name="status" value="{{ $status }}">
                <input type="hidden" name="chart_mode" value="{{ $chartMode }}">
                <div class="relative">
                    <svg class="w-4 h-4 text-slate-400 absolute left-3.5 top-1/2 -translate-y-1/2 pointer-events-none" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                        <circle cx="11" cy="11" r="7" />
                        <path d="M20 20l-3.5-3.5" />
                    </svg>
                    <input type="text"
                           name="search"
                           value="{{ $search }}"
                           placeholder="Cari invoice atau nama..."
                           class="w-full sm:w-64 pl-9 pr-4 py-2 rounded-xl bg-[#F8FAFD] border border-slate-200 text-[13px] text-slate-700 placeholder:text-slate-400 focus:outline-none focus:border-blue-400 focus:bg-white transition-colors">
                </div>
                <button type="submit" class="p-2.5 rounded-xl bg-[#F4F7FC] border border-slate-200 text-slate-600 hover:bg-slate-100 transition-colors cursor-pointer" title="Terapkan pencarian">
                    <svg class="w-4 h-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
                        <path d="M4 6h16M7 12h10M10 18h4" />
                    </svg>
                </button>
            </form>
        </div>

        <div class="overflow-x-auto">
            <table class="w-full text-left border-collapse">
                <thead>
                    <tr class="bg-[#F1F5FB] border-y border-slate-200/70 text-[11px] font-bold uppercase tracking-wider text-slate-500">
                        <th class="py-3.5 px-6">PENYEWA &amp; UNIT BARANG</th>
                        <th class="py-3.5 px-4">DURASI SEWA</th>
                        <th class="py-3.5 px-4">METODE BAYAR</th>
                        <th class="py-3.5 px-4">BIAYA SEWA</th>
                        <th class="py-3.5 px-4">DEPOSIT (ESCROW)</th>
                        <th class="py-3.5 px-4">TOTAL DITERIMA</th>
                        <th class="py-3.5 px-6">STATUS KEUANGAN</th>
                    </tr>
                </thead>
                <tbody class="divide-y divide-slate-100 text-[13px]">
                    @forelse ($rentals as $rental)
                        @php
                            $badgeClasses = match ($rental->financial_status) {
                                \App\Models\Rental::STATUS_ESCROW_HELD => 'bg-[#FDE68A]/70 text-[#92400E]',
                                \App\Models\Rental::STATUS_PENALTY_DEDUCTED => 'bg-rose-100 text-rose-700',
                                default => 'bg-[#EAF1FF] text-[#2563EB]',
                            };
                        @endphp
                        <tr class="hover:bg-slate-50/70 transition-colors">
                            <td class="py-4 px-6">
                                <div class="flex items-center gap-3.5">
                                    <div class="w-9 h-9 rounded-full bg-[#EEF2F7] text-slate-700 font-bold text-[12px] flex items-center justify-center shrink-0">
                                        {{ $rental->customer->initials }}
                                    </div>
                                    <div>
                                        <div class="font-bold text-slate-900">{{ $rental->customer->name }}</div>
                                        <div class="text-[12px] text-slate-500 mt-0.5">{{ $rental->product->name }}</div>
                                    </div>
                                </div>
                            </td>
                            <td class="py-4 px-4 whitespace-nowrap">
                                <div class="font-semibold text-slate-800">{{ $rental->duration_days }} Hari</div>
                                <div class="text-[12px] text-slate-500 mt-0.5">
                                    {{ $rental->start_date->locale('id')->translatedFormat('d M') }} – {{ $rental->end_date->locale('id')->translatedFormat('d M') }}
                                </div>
                            </td>
                            <td class="py-4 px-4 whitespace-nowrap">
                                <div class="inline-flex items-center gap-2 text-slate-700 font-medium">
                                    @if (str_contains($rental->payment_method, 'QRIS') || str_contains($rental->payment_method, 'GoPay'))
                                        <svg class="w-4 h-4 text-[#2563EB]" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
                                            <rect x="3" y="3" width="7" height="7" rx="1" />
                                            <rect x="14" y="3" width="7" height="7" rx="1" />
                                            <rect x="3" y="14" width="7" height="7" rx="1" />
                                            <path d="M14 14h3v3h-3zM18 18h3v3h-3z" />
                                        </svg>
                                    @else
                                        <svg class="w-4 h-4 text-slate-500" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
                                            <path d="M3 10h18M5 10v8M10 10v8M14 10v8M19 10v8M2 18h20M12 3l10 5H2l10-5z" />
                                        </svg>
                                    @endif
                                    <span>{{ $rental->payment_method }}</span>
                                </div>
                            </td>
                            <td class="py-4 px-4 whitespace-nowrap font-bold text-[#2563EB]">
                                Rp {{ \App\Models\Rental::formatRupiah($rental->rental_fee) }}
                            </td>
                            <td class="py-4 px-4 whitespace-nowrap font-medium text-slate-600">
                                Rp {{ \App\Models\Rental::formatRupiah($rental->deposit_amount) }}
                            </td>
                            <td class="py-4 px-4 whitespace-nowrap font-bold text-slate-900">
                                Rp {{ \App\Models\Rental::formatRupiah($rental->total_received) }}
                            </td>
                            <td class="py-4 px-6 whitespace-nowrap">
                                <span class="inline-flex items-center px-3 py-1 rounded-full text-[11.5px] font-semibold {{ $badgeClasses }}">
                                    {{ $rental->financial_status_label }}
                                </span>
                            </td>
                        </tr>
                    @empty
                        <tr>
                            <td colspan="7" class="py-10 text-center text-slate-500">
                                Tidak ada transaksi yang cocok dengan filter saat ini.
                            </td>
                        </tr>
                    @endforelse
                </tbody>
            </table>
        </div>

        <!-- Pagination Footer -->
        <div class="px-6 py-4 border-t border-slate-100 flex flex-col sm:flex-row sm:items-center justify-between gap-3 text-[12.5px] text-slate-500">
            <div>
                Menampilkan <span class="font-bold text-slate-800">{{ $rentals->firstItem() ?? 0 }} – {{ $rentals->lastItem() ?? 0 }}</span>
                dari <span class="font-bold text-slate-800">{{ $rentals->total() }}</span>
                transaksi sewa {{ $period === '2024-09' ? 'bulan September' : ($period === 'all' ? 'seluruh periode' : 'bulan Oktober') }}
            </div>

            @if ($rentals->hasPages())
                <div class="flex items-center gap-1.5">
                    @if ($rentals->onFirstPage())
                        <span class="px-3 py-1.5 rounded-lg border border-slate-200 text-slate-300 cursor-not-allowed">&lsaquo; Sebelumnya</span>
                    @else
                        <a href="{{ $rentals->previousPageUrl() }}" class="px-3 py-1.5 rounded-lg border border-slate-200 text-slate-600 hover:bg-slate-50">&lsaquo; Sebelumnya</a>
                    @endif

                    @php
                        $current = $rentals->currentPage();
                        $last = $rentals->lastPage();
                        $pages = array_unique(array_filter([1, 2, 3, $current - 1, $current, $current + 1, $last], fn ($p) => $p >= 1 && $p <= $last));
                        sort($pages);
                        $prevPage = 0;
                    @endphp

                    @foreach ($pages as $page)
                        @if ($page - $prevPage > 1)
                            <span class="px-2 text-slate-400">...</span>
                        @endif
                        @if ($page === $current)
                            <span class="w-8 h-8 rounded-lg bg-[#2563EB] text-white font-semibold flex items-center justify-center">{{ $page }}</span>
                        @else
                            <a href="{{ $rentals->url($page) }}" class="w-8 h-8 rounded-lg border border-slate-200 text-slate-600 hover:bg-slate-50 flex items-center justify-center">{{ $page }}</a>
                        @endif
                        @php $prevPage = $page; @endphp
                    @endforeach

                    @if ($rentals->hasMorePages())
                        <a href="{{ $rentals->nextPageUrl() }}" class="px-3 py-1.5 rounded-lg border border-slate-200 text-slate-700 font-medium hover:bg-slate-50">Berikutnya &rsaquo;</a>
                    @else
                        <span class="px-3 py-1.5 rounded-lg border border-slate-200 text-slate-300 cursor-not-allowed">Berikutnya &rsaquo;</span>
                    @endif
                </div>
            @endif
        </div>
    </section>
</div>
@endsection

@push('scripts')
<script>
    const chartDataByMode = @json($chartSeries);
    let activeChartMode = @json($chartMode);

    function formatIdr(value) {
        return 'Rp ' + Number(value).toLocaleString('id-ID');
    }

    function switchChartMode(mode) {
        activeChartMode = mode;
        const hiddenInput = document.getElementById('chart-mode-input');
        if (hiddenInput) {
            hiddenInput.value = mode;
        }

        document.querySelectorAll('.chart-mode-btn').forEach((btn) => {
            const isSelected = btn.getAttribute('data-chart-mode') === mode;
            btn.className = 'chart-mode-btn px-3.5 py-1.5 rounded-lg text-[12px] font-semibold transition-all cursor-pointer ' +
                (isSelected ? 'bg-[#2563EB] text-white shadow-xs' : 'text-slate-600 hover:text-slate-900');
        });

        renderCashflowChart(chartDataByMode[mode] || []);
    }

    function renderCashflowChart(series) {
        const svg = document.getElementById('cashflow-chart');
        const tooltip = document.getElementById('cashflow-tooltip');
        if (!svg) return;

        svg.innerHTML = '';
        if (!series.length) return;

        const width = 680;
        const height = 220;
        const padLeft = 18;
        const padRight = 18;
        const padTop = 18;
        const padBottom = 38;
        const plotWidth = width - padLeft - padRight;
        const plotHeight = height - padTop - padBottom;

        const totals = series.map(d => (d.net_revenue || 0) + (d.escrow_inflow || 0));
        const maxTotal = Math.max(...totals, 100000);

        const ns = 'http://www.w3.org/2000/svg';

        // Horizontal subtle baseline & grid lines
        [0, 0.33, 0.66, 1].forEach((ratio) => {
            const y = padTop + plotHeight * (1 - ratio);
            const line = document.createElementNS(ns, 'line');
            line.setAttribute('x1', padLeft);
            line.setAttribute('x2', width - padRight);
            line.setAttribute('y1', y);
            line.setAttribute('y2', y);
            line.setAttribute('stroke', ratio === 0 ? '#E2E8F0' : '#F1F5F9');
            line.setAttribute('stroke-width', '1');
            svg.appendChild(line);
        });

        const count = series.length;
        const step = plotWidth / count;
        const barWidth = Math.min(20, Math.max(11, step * 0.34));
        const trendPoints = [];

        series.forEach((item, idx) => {
            const cx = padLeft + step * idx + step / 2;
            const netVal = item.net_revenue || 0;
            const escrowVal = item.escrow_inflow || 0;

            const netH = Math.max(4, (netVal / maxTotal) * plotHeight);
            const escrowH = Math.max(4, (escrowVal / maxTotal) * plotHeight);
            const baseBottom = padTop + plotHeight;

            const netY = baseBottom - netH;
            const escrowY = netY - escrowH - 1.5;

            // Escrow amber top bar
            const escrowRect = document.createElementNS(ns, 'rect');
            escrowRect.setAttribute('x', cx - barWidth / 2);
            escrowRect.setAttribute('y', Math.max(padTop, escrowY));
            escrowRect.setAttribute('width', barWidth);
            escrowRect.setAttribute('height', escrowH);
            escrowRect.setAttribute('rx', '3');
            escrowRect.setAttribute('fill', item.peak ? '#F59E0B' : '#FBBF24');
            svg.appendChild(escrowRect);

            // Net revenue blue bottom bar
            const netRect = document.createElementNS(ns, 'rect');
            netRect.setAttribute('x', cx - barWidth / 2);
            netRect.setAttribute('y', netY);
            netRect.setAttribute('width', barWidth);
            netRect.setAttribute('height', netH);
            netRect.setAttribute('rx', '3');
            netRect.setAttribute('fill', item.peak ? '#1D4ED8' : '#3B82F6');
            svg.appendChild(netRect);

            trendPoints.push({ x: cx, y: netY + 4 });

            // X-axis label (keep readable density)
            const showLabel = count <= 8 || item.peak || idx === 0 || idx === count - 1 || idx % 2 === 1;
            if (showLabel) {
                const text = document.createElementNS(ns, 'text');
                text.setAttribute('x', cx);
                text.setAttribute('y', height - 10);
                text.setAttribute('text-anchor', 'middle');
                text.setAttribute('font-size', item.peak ? '10.5' : '10');
                text.setAttribute('font-weight', item.peak ? '700' : '500');
                text.setAttribute('fill', item.peak ? '#2563EB' : '#64748B');
                text.textContent = item.label;
                svg.appendChild(text);
            }

            // Hover hit target
            const hit = document.createElementNS(ns, 'rect');
            hit.setAttribute('x', cx - step / 2);
            hit.setAttribute('y', padTop);
            hit.setAttribute('width', step);
            hit.setAttribute('height', plotHeight);
            hit.setAttribute('fill', 'transparent');
            hit.style.cursor = 'pointer';

            hit.addEventListener('mouseenter', (evt) => {
                if (!tooltip) return;
                tooltip.innerHTML =
                    `<div class="font-bold text-white mb-1">${item.label}</div>` +
                    `<div class="text-blue-300">Sewa Bersih: ${formatIdr(netVal)}</div>` +
                    `<div class="text-amber-300">Deposit Escrow: ${formatIdr(escrowVal)}</div>`;
                tooltip.classList.remove('hidden');
                const rect = svg.getBoundingClientRect();
                const leftPct = ((cx / width) * rect.width);
                tooltip.style.left = Math.min(rect.width - 170, Math.max(8, leftPct - 70)) + 'px';
                tooltip.style.top = '8px';
            });
            hit.addEventListener('mouseleave', () => {
                tooltip?.classList.add('hidden');
            });

            svg.appendChild(hit);
        });

        // Smooth trend curve over Net Revenue
        if (trendPoints.length > 1) {
            let d = `M ${trendPoints[0].x} ${trendPoints[0].y}`;
            for (let i = 0; i < trendPoints.length - 1; i++) {
                const p0 = trendPoints[i];
                const p1 = trendPoints[i + 1];
                const midX = (p0.x + p1.x) / 2;
                d += ` C ${midX} ${p0.y}, ${midX} ${p1.y}, ${p1.x} ${p1.y}`;
            }

            const path = document.createElementNS(ns, 'path');
            path.setAttribute('d', d);
            path.setAttribute('fill', 'none');
            path.setAttribute('stroke', '#1D4ED8');
            path.setAttribute('stroke-width', '2.2');
            path.setAttribute('stroke-linecap', 'round');
            svg.appendChild(path);
        }
    }

    document.addEventListener('DOMContentLoaded', () => {
        switchChartMode(activeChartMode);
    });
</script>
@endpush
