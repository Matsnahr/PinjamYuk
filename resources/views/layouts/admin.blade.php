<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>@yield('title', 'PinjamYuk Admin Portal')</title>
    @fonts
    @if (file_exists(public_path('build/manifest.json')) || file_exists(public_path('hot')))
        @vite(['resources/css/app.css', 'resources/js/app.js'])
    @endif
</head>
<body class="bg-[#F4F7FC] text-slate-800 min-h-screen flex">
    <!-- Mobile Sidebar Backdrop -->
    <div id="sidebar-backdrop" class="fixed inset-0 bg-slate-900/50 z-30 hidden lg:hidden" onclick="toggleSidebar(false)"></div>

    <!-- Left Dark Sidebar -->
    <aside id="admin-sidebar" class="fixed inset-y-0 left-0 z-40 w-[248px] bg-[#252D3A] text-slate-300 flex flex-col justify-between transition-transform duration-200 -translate-x-full lg:translate-x-0 lg:static lg:shrink-0">
        <div>
            <!-- Brand Header -->
            <a href="{{ route('admin.finance') }}" class="flex items-center gap-3 px-5 py-5 border-b border-white/10">
                <div class="w-10 h-10 rounded-xl bg-[#2563EB] flex items-center justify-center shadow-md shadow-blue-900/30 shrink-0">
                    <svg class="w-5 h-5 text-white" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                        <rect x="4" y="5" width="11" height="14" rx="2.5" />
                        <path d="M9 5V3.5A1.5 1.5 0 0 1 10.5 2h7A1.5 1.5 0 0 1 19 3.5v11a1.5 1.5 0 0 1-1.5 1.5H15" />
                        <circle cx="9.5" cy="11.5" r="2" />
                    </svg>
                </div>
                <div class="min-w-0">
                    <div class="text-white font-bold text-[17px] leading-tight tracking-tight">PinjamYuk</div>
                    <div class="text-[10px] font-semibold tracking-widest text-slate-400 uppercase mt-0.5">RENTAL CORE PORTAL</div>
                </div>
            </a>

            <!-- Navigation Links -->
            <nav class="px-3 py-4 space-y-1 text-[13.5px]">
                @php
                    $navItems = [
                        ['route' => 'admin.overview', 'label' => 'Ringkasan & Dashboard', 'icon' => 'grid'],
                        ['route' => 'admin.products', 'label' => 'Manajemen Produk', 'icon' => 'box'],
                        ['route' => 'admin.orders', 'label' => 'Manajemen Pesanan', 'icon' => 'bag'],
                        ['route' => 'admin.payments', 'label' => 'Manajemen Pembayaran', 'icon' => 'card'],
                        ['route' => 'admin.returns', 'label' => 'Manajemen Pengembalian', 'icon' => 'return'],
                        ['route' => 'admin.finance', 'label' => 'Laporan Pendapatan & Keuangan', 'icon' => 'trend', 'also' => ['admin.finance.report']],
                        ['route' => 'admin.customers', 'label' => 'Data Pelanggan', 'icon' => 'users'],
                        ['route' => 'admin.settings', 'label' => 'Pengaturan', 'icon' => 'settings'],
                    ];
                @endphp

                @foreach ($navItems as $item)
                    @php
                        $isActive = request()->routeIs($item['route']) || (isset($item['also']) && request()->routeIs(...$item['also']));
                    @endphp
                    <a href="{{ route($item['route']) }}"
                       class="flex items-start gap-3 px-3.5 py-2.5 rounded-xl font-medium transition-colors {{ $isActive ? 'bg-[#343D4D] text-white shadow-sm' : 'text-slate-300/90 hover:bg-white/5 hover:text-white' }}">
                        <span class="mt-0.5 shrink-0 {{ $isActive ? 'text-white' : 'text-slate-400' }}">
                            @switch($item['icon'])
                                @case('grid')
                                    <svg class="w-[18px] h-[18px]" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
                                        <rect x="3" y="3" width="7" height="7" rx="1.5" />
                                        <rect x="14" y="3" width="7" height="7" rx="1.5" />
                                        <rect x="3" y="14" width="7" height="7" rx="1.5" />
                                        <rect x="14" y="14" width="7" height="7" rx="1.5" />
                                    </svg>
                                    @break
                                @case('box')
                                    <svg class="w-[18px] h-[18px]" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
                                        <path d="M3 7l9-4 9 4-9 4-9-4z" />
                                        <path d="M3 7v10l9 4 9-4V7" />
                                        <path d="M12 11v10" />
                                    </svg>
                                    @break
                                @case('bag')
                                    <svg class="w-[18px] h-[18px]" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
                                        <path d="M6 7h12l1 13H5L6 7z" />
                                        <path d="M9 7a3 3 0 0 1 6 0" />
                                    </svg>
                                    @break
                                @case('card')
                                    <svg class="w-[18px] h-[18px]" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
                                        <rect x="2" y="5" width="20" height="14" rx="2.5" />
                                        <path d="M2 10h20" />
                                        <path d="M6 15h4" />
                                    </svg>
                                    @break
                                @case('return')
                                    <svg class="w-[18px] h-[18px]" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
                                        <rect x="3" y="4" width="18" height="4" rx="1" />
                                        <path d="M5 8v10a2 2 0 0 0 2 2h10a2 2 0 0 0 2-2V8" />
                                        <path d="M10 13h4" />
                                    </svg>
                                    @break
                                @case('trend')
                                    <svg class="w-[18px] h-[18px]" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
                                        <path d="M4 17l5-5 4 4 7-7" />
                                        <path d="M15 9h5v5" />
                                    </svg>
                                    @break
                                @case('users')
                                    <svg class="w-[18px] h-[18px]" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
                                        <circle cx="9" cy="8" r="3.5" />
                                        <path d="M3 19a6 6 0 0 1 12 0" />
                                        <circle cx="17" cy="9" r="2.5" />
                                        <path d="M16 19h5a4.5 4.5 0 0 0-3-4.2" />
                                    </svg>
                                    @break
                                @case('settings')
                                    <svg class="w-[18px] h-[18px]" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
                                        <circle cx="12" cy="12" r="3" />
                                        <path d="M19.4 15a1.65 1.65 0 0 0 .33 1.82l.06.06a2 2 0 1 1-2.83 2.83l-.06-.06a1.65 1.65 0 0 0-1.82-.33 1.65 1.65 0 0 0-1 1.51V21a2 2 0 1 1-4 0v-.09a1.65 1.65 0 0 0-1-1.51 1.65 1.65 0 0 0-1.82.33l-.06.06a2 2 0 1 1-2.83-2.83l.06-.06a1.65 1.65 0 0 0 .33-1.82 1.65 1.65 0 0 0-1.51-1H3a2 2 0 1 1 0-4h.09a1.65 1.65 0 0 0 1.51-1 1.65 1.65 0 0 0-.33-1.82l-.06-.06a2 2 0 1 1 2.83-2.83l.06.06a1.65 1.65 0 0 0 1.82.33H9a1.65 1.65 0 0 0 1-1.51V3a2 2 0 1 1 4 0v.09a1.65 1.65 0 0 0 1 1.51 1.65 1.65 0 0 0 1.82-.33l.06-.06a2 2 0 1 1 2.83 2.83l-.06.06a1.65 1.65 0 0 0-.33 1.82V9c.26.6.85 1 1.51 1H21a2 2 0 1 1 0 4h-.09a1.65 1.65 0 0 0-1.51 1z" />
                                    </svg>
                                    @break
                            @endswitch
                        </span>
                        <span class="leading-snug">{{ $item['label'] }}</span>
                    </a>
                @endforeach
            </nav>
        </div>

        <!-- Version Footer Card -->
        <div class="p-4">
            <div class="bg-[#2D3646] border border-white/10 rounded-xl px-4 py-3 flex items-center justify-between">
                <div>
                    <div class="text-[11px] text-slate-400">Versi Panel</div>
                    <div class="text-[13px] font-semibold text-white">v2.4.0-Production</div>
                </div>
                <div class="text-slate-400">
                    <svg class="w-5 h-5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
                        <path d="M12 3l7 3v6c0 5-3.5 8-7 9-3.5-1-7-4-7-9V6l7-3z" />
                        <path d="M9.5 12l2 2 3.5-3.5" />
                    </svg>
                </div>
            </div>
        </div>
    </aside>

    <!-- Main Right Workspace -->
    <div class="flex-1 flex flex-col min-w-0">
        <!-- Top Header Bar -->
        <header class="bg-white border-b border-slate-200/80 px-5 lg:px-7 py-3.5 flex flex-wrap items-center justify-between gap-4">
            <div class="flex items-center gap-4">
                <button type="button" class="lg:hidden p-2 rounded-lg border border-slate-200 text-slate-600 hover:bg-slate-50" onclick="toggleSidebar(true)" aria-label="Buka menu">
                    <svg class="w-5 h-5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                        <path d="M4 6h16M4 12h16M4 18h16" />
                    </svg>
                </button>
                <div>
                    <div class="text-[10.5px] font-semibold uppercase tracking-wider text-slate-400">MANAJEMEN SEWA &amp; INVENTARIS</div>
                    <div class="text-[18px] font-bold text-slate-900 leading-tight">PinjamYuk Admin Portal</div>
                </div>
                <div class="hidden sm:inline-flex items-center gap-2 px-3 py-1.5 rounded-full bg-[#F1F6FF] border border-[#DCE8FE] text-[12px] font-medium text-slate-700">
                    <span class="w-2 h-2 rounded-full bg-[#2563EB]"></span>
                    <span>Outlet: Utama Jakarta Pusat (Buka)</span>
                </div>
            </div>

            <div class="flex items-center gap-3.5">
                <!-- Current Portal Date Badge -->
                <div class="hidden md:inline-flex items-center gap-2 px-3.5 py-2 rounded-xl bg-white border border-slate-200 text-[12.5px] font-medium text-slate-600 shadow-2xs">
                    <svg class="w-4 h-4 text-slate-400" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
                        <rect x="3" y="4" width="18" height="18" rx="2" />
                        <path d="M16 2v4M8 2v4M3 10h18" />
                    </svg>
                    <span>24 Oktober 2024</span>
                </div>

                <!-- Notification Bell -->
                <div class="relative">
                    <button type="button" onclick="toggleNotif()" class="relative p-2 rounded-xl border border-transparent hover:border-slate-200 hover:bg-slate-50 text-slate-600 transition-colors" aria-label="Notifikasi">
                        <svg class="w-5 h-5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
                            <path d="M18 8a6 6 0 1 0-12 0c0 7-3 9-3 9h18s-3-2-3-9" />
                            <path d="M13.73 21a2 2 0 0 1-3.46 0" />
                        </svg>
                        <span class="absolute top-2 right-2 w-2 h-2 rounded-full bg-rose-500 ring-2 ring-white"></span>
                    </button>
                    <div id="notif-dropdown" class="hidden absolute right-0 mt-2 w-80 bg-white rounded-2xl border border-slate-200 shadow-xl z-50 p-4">
                        <div class="flex items-center justify-between pb-2.5 border-b border-slate-100">
                            <span class="text-xs font-bold text-slate-800 uppercase tracking-wider">Aktivitas Escrow Terbaru</span>
                            <span class="text-[11px] font-semibold text-blue-600 bg-blue-50 px-2 py-0.5 rounded-full">Live</span>
                        </div>
                        <div class="divide-y divide-slate-100 text-xs mt-1">
                            <div class="py-2.5">
                                <div class="font-semibold text-slate-800">Deposit ditahan: Arya Nugraha</div>
                                <div class="text-slate-500 mt-0.5">Canon EOS R50 • Rp 300.000 via QRIS BCA</div>
                            </div>
                            <div class="py-2.5">
                                <div class="font-semibold text-slate-800">Refund selesai: Fajar Wicaksono</div>
                                <div class="text-slate-500 mt-0.5">DJI Mini 2 • Rp 400.000 dikembalikan penuh</div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Admin Profile -->
                <div class="flex items-center gap-3 pl-2 border-l border-slate-200">
                    <div class="text-right hidden sm:block">
                        <div class="text-[13.5px] font-bold text-slate-900 leading-tight">Bagus Pratama</div>
                        <div class="text-[11px] text-slate-500">Super Administrator</div>
                    </div>
                    <div class="w-9 h-9 rounded-full bg-[#2563EB] text-white flex items-center justify-center shadow-sm">
                        <svg class="w-5 h-5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
                            <circle cx="12" cy="8" r="3.5" />
                            <path d="M5 20a7 7 0 0 1 14 0" />
                        </svg>
                    </div>
                </div>
            </div>
        </header>

        <!-- Flash Success Banner -->
        @if (session('success'))
            <div class="mx-5 lg:mx-7 mt-5 px-4 py-3 rounded-xl bg-emerald-50 border border-emerald-200 text-emerald-800 text-sm font-medium flex items-center justify-between">
                <span>{{ session('success') }}</span>
                <button type="button" onclick="this.parentElement.remove()" class="text-emerald-600 hover:text-emerald-900 font-bold">&times;</button>
            </div>
        @endif

        <!-- Main Page Content -->
        <main class="flex-1 p-5 lg:p-7">
            @yield('content')
        </main>
    </div>

    <script>
        function toggleSidebar(open) {
            const sidebar = document.getElementById('admin-sidebar');
            const backdrop = document.getElementById('sidebar-backdrop');
            if (open) {
                sidebar.classList.remove('-translate-x-full');
                backdrop.classList.remove('hidden');
            } else {
                sidebar.classList.add('-translate-x-full');
                backdrop.classList.add('hidden');
            }
        }

        function toggleNotif() {
            document.getElementById('notif-dropdown')?.classList.toggle('hidden');
        }

        document.addEventListener('click', function (e) {
            const dropdown = document.getElementById('notif-dropdown');
            if (dropdown && !dropdown.parentElement.contains(e.target)) {
                dropdown.classList.add('hidden');
            }
        });
    </script>
    @stack('scripts')
</body>
</html>
