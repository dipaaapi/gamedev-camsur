@props([
    'href' => null,
    'type' => 'button',
    'variant' => 'cancel',
])

@php
    $variantClass = $variant === 'clear' ? 'cancel-button--clear' : 'cancel-button--cancel';
    $buttonClasses = 'cancel-button inline-flex items-center justify-center px-6 py-2.5 -skew-x-12 text-sm font-semibold transition-all duration-200 cursor-pointer border shadow-[3px_3px_0px_rgba(0,0,0,0.3)] hover:-translate-y-0.5 ' . $variantClass;
@endphp

@if ($href)
    <a href="{{ $href }}" {{ $attributes->merge(['class' => $buttonClasses]) }}>
        <div class="skew-x-12">{{ $slot }}</div>
    </a>
@else
    <button type="{{ $type }}" {{ $attributes->merge(['class' => $buttonClasses]) }}>
        <div class="skew-x-12">{{ $slot }}</div>
    </button>
@endif
