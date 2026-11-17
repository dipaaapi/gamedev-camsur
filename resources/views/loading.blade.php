<!DOCTYPE html>
<html lang="{{ str_replace('_', '-', app()->getLocale()) }}" class="dark">
<head>
    <x-head title="Loading Screen Sample" />
</head>
<body class="antialiased min-h-screen bg-[#070b19] text-[#f8fafc]">
    {{-- Sample page for the loading screen. With :preview it stays on screen and the bar loops. --}}
    <x-loading-screen :preview="true" />
</body>
</html>
