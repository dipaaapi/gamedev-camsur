@props(['preview' => false])

<!-- Loading Screen Overlay
     Styled with plain CSS on purpose: it has to look right on the very first
     paint, before the Tailwind browser build has generated any utility classes. -->
<div id="loading-screen" class="ls-screen" role="status" aria-live="polite" data-preview="{{ $preview ? '1' : '0' }}">
    <span class="ls-sr">Loading page</span>

    <!-- Editor-style ground grid that scrolls toward the viewer -->
    <div class="ls-floor" aria-hidden="true">
        <div class="ls-floor-grid"></div>
    </div>
    <div class="ls-horizon" aria-hidden="true"></div>

    <div class="ls-stage">
        <!-- The cube: the one thing that moves on its own -->
        <div class="ls-cube" aria-hidden="true">
            <picture>
                <source srcset="{{ asset('cubes-loader.webp') }}" type="image/webp">
                <img src="{{ asset('cubes.gif') }}" alt="" width="220" height="220" decoding="async">
            </picture>
        </div>
        <div class="ls-shadow" aria-hidden="true"></div>

        <p class="ls-name" aria-hidden="true">
            CamSur Software Development
            <strong>Training Program</strong>
        </p>

        <div class="ls-bar" aria-hidden="true">
            <div class="ls-bar-fill" id="ls-bar-fill"></div>
        </div>
        <p class="ls-status" id="ls-status" aria-hidden="true">Loading assets</p>
    </div>
</div>

<!-- Interactive Background Glows (moved from background-glows component) -->
<div class="background-glow-container absolute inset-0 pointer-events-none overflow-hidden -z-10">
    <div class="background-image-parallax absolute inset-0 bg-cover bg-center opacity-[0.06] transition-transform duration-300 ease-out" style="background-image: url('/bgcapitol.png'); filter: grayscale(100%) brightness(0.5); transform: scale(1.05);"></div>
    <div class="background-glow-1 absolute top-0 left-1/2 -translate-x-1/2 w-[800px] h-[400px] bg-brand/20 blur-[120px] rounded-full transition-transform duration-300 ease-out"></div>
    <div class="background-glow-2 absolute bottom-0 right-0 w-[600px] h-[600px] bg-purple-500/10 blur-[120px] rounded-full transition-transform duration-300 ease-out"></div>
</div>

<style>
    .ls-screen {
        /* Colours sampled from the cube itself, on the site's night-blue ground */
        --ls-ground: #070b19;
        --ls-crimson: #c2414b;
        --ls-ice: #a5b5c5;
        --ls-paper: #e6e9ee;
        --ls-seg: 10px;
        --ls-gap: 4px;

        position: fixed;
        inset: 0;
        z-index: 9999;
        display: flex;
        align-items: center;
        justify-content: center;
        overflow: hidden;
        background: var(--ls-ground);
        color: var(--ls-paper);
        font-family: 'Outfit', ui-sans-serif, system-ui, -apple-system, 'Segoe UI', sans-serif;
        opacity: 1;
        transition: opacity 0.45s ease;
    }
    .ls-screen.ls-hidden { opacity: 0; pointer-events: none; }

    .ls-sr {
        position: absolute;
        width: 1px;
        height: 1px;
        overflow: hidden;
        clip-path: inset(50%);
        white-space: nowrap;
    }

    /* Ground plane: bottom half of the screen, tilted away from the viewer */
    .ls-floor {
        position: absolute;
        left: 0;
        right: 0;
        top: 50%;
        bottom: 0;
        perspective: 420px;
        perspective-origin: 50% 0%;
        overflow: hidden;
        -webkit-mask-image: linear-gradient(to bottom, transparent 0%, #000 38%, #000 70%, transparent 100%);
        mask-image: linear-gradient(to bottom, transparent 0%, #000 38%, #000 70%, transparent 100%);
    }
    .ls-floor-grid {
        position: absolute;
        left: -60%;
        right: -60%;
        top: 0;
        height: 220%;
        transform-origin: 50% 0%;
        transform: rotateX(68deg);
        background-image:
            linear-gradient(to right, rgba(165, 181, 197, 0.20) 1px, transparent 1px),
            linear-gradient(to bottom, rgba(165, 181, 197, 0.20) 1px, transparent 1px);
        background-size: 56px 56px;
        animation: ls-floor-run 2.4s linear infinite;
    }
    @keyframes ls-floor-run {
        from { background-position: 0 0; }
        to   { background-position: 0 56px; }
    }
    .ls-horizon {
        position: absolute;
        left: 50%;
        top: 50%;
        width: min(900px, 120vw);
        height: 260px;
        transform: translate(-50%, -50%);
        background: radial-gradient(closest-side, rgba(194, 65, 75, 0.20), rgba(99, 102, 241, 0.10) 55%, transparent 100%);
        pointer-events: none;
    }

    .ls-stage {
        position: relative;
        display: flex;
        flex-direction: column;
        align-items: center;
        padding: 0 24px;
        text-align: center;
    }

    .ls-cube {
        width: clamp(160px, 26vmin, 220px);
        aspect-ratio: 1 / 1;
        animation: ls-hover 3.2s ease-in-out infinite;
    }
    .ls-cube img {
        display: block;
        width: 100%;
        height: 100%;
        object-fit: contain;
    }
    .ls-shadow {
        width: clamp(90px, 15vmin, 128px);
        height: 14px;
        margin-top: 6px;
        border-radius: 50%;
        background: radial-gradient(closest-side, rgba(0, 0, 0, 0.70), transparent);
        animation: ls-shadow 3.2s ease-in-out infinite;
    }
    @keyframes ls-hover {
        0%, 100% { transform: translateY(0); }
        50%      { transform: translateY(-12px); }
    }
    @keyframes ls-shadow {
        0%, 100% { transform: scale(1); opacity: 1; }
        50%      { transform: scale(0.82); opacity: 0.6; }
    }

    .ls-name {
        margin: 26px 0 0;
        font-size: 13px;
        font-weight: 500;
        line-height: 1.35;
        letter-spacing: 0.02em;
        color: var(--ls-ice);
        text-align: center;
    }
    .ls-name strong {
        display: block;
        font-size: 26px;
        font-weight: 800;
        letter-spacing: -0.01em;
        color: #fff;
    }

    /* Segmented bar: 16 blocks, filled one whole block at a time */
    .ls-bar {
        position: relative;
        width: calc(16 * var(--ls-seg) + 15 * var(--ls-gap));
        height: 10px;
        margin-top: 22px;
        background: rgba(165, 181, 197, 0.16);
        -webkit-mask-image: repeating-linear-gradient(to right, #000 0 var(--ls-seg), transparent var(--ls-seg) calc(var(--ls-seg) + var(--ls-gap)));
        mask-image: repeating-linear-gradient(to right, #000 0 var(--ls-seg), transparent var(--ls-seg) calc(var(--ls-seg) + var(--ls-gap)));
    }
    .ls-bar-fill {
        position: absolute;
        inset: 0 auto 0 0;
        width: 0;
        background: var(--ls-crimson);
    }

    .ls-status {
        min-height: 1.4em;
        margin: 12px 0 0;
        padding-left: 1.2em; /* balances the animated dots so the words stay centred */
        font-size: 14px;
        font-weight: 400;
        color: var(--ls-ice);
        text-align: center;
    }
    .ls-status::after {
        content: '';
        display: inline-block;
        width: 1.2em;
        text-align: left;
        animation: ls-dots 1.2s steps(1, end) infinite;
    }
    @keyframes ls-dots {
        0%   { content: ''; }
        25%  { content: '.'; }
        50%  { content: '..'; }
        75%  { content: '...'; }
    }

    @media (prefers-reduced-motion: reduce) {
        .ls-floor-grid,
        .ls-cube,
        .ls-shadow,
        .ls-status::after { animation: none; }
        .ls-screen { transition: none; }
    }
</style>

<script>
    (function() {
        // Background glows parallax on mouse move (unchanged; skipped in accessibility modes)
        document.addEventListener('mousemove', function(e) {
            const html = document.documentElement;
            if (!html.classList.contains('a11y-light-mode') && !html.classList.contains('a11y-high-contrast')) {
                const amountGlow = 30; // parallax sensitivity
                const xGlow = (e.clientX - window.innerWidth / 2) / amountGlow;
                const yGlow = (e.clientY - window.innerHeight / 2) / amountGlow;

                const glow1 = document.querySelector('.background-glow-1');
                const glow2 = document.querySelector('.background-glow-2');
                const bgImage = document.querySelector('.background-image-parallax');

                if (glow1) {
                    glow1.style.transform = `translate(calc(-50% + ${xGlow}px), ${yGlow}px)`;
                }
                if (glow2) {
                    glow2.style.transform = `translate(${xGlow * -0.7}px, ${yGlow * -0.7}px)`;
                }
                if (bgImage) {
                    bgImage.style.transform = `scale(1.05) translate(${xGlow * -0.15}px, ${yGlow * -0.15}px)`;
                }
            }
        });

        const loader = document.getElementById('loading-screen');
        if (!loader) return;

        const fill = document.getElementById('ls-bar-fill');
        const status = document.getElementById('ls-status');

        // Preview mode (the /loading sample page): never hides, the bar loops forever.
        const PREVIEW = loader.dataset.preview === '1';

        const SEGMENTS = 16;
        const MAX_WAIT_MS = 6000;   // never keep a ready page covered longer than this
        const MESSAGES = ['Loading assets', 'Compiling shaders', 'Baking lightmaps', 'Building the level', 'Spawning player'];

        let lit = 0;
        let messageIndex = 0;
        let ticker = null;
        let failsafe = null;

        function paint() {
            if (fill) fill.style.width = (lit / SEGMENTS * 100) + '%';
        }

        function startProgress() {
            stopProgress();
            lit = 0;
            messageIndex = 0;
            paint();
            if (status) status.textContent = MESSAGES[0];

            let tick = 0;
            let fullSince = 0;
            ticker = setInterval(function() {
                tick++;
                // Fill quickly at first, then slow down. On a real page the last two
                // blocks wait for the real finish; in preview the bar runs to the end.
                const limit = PREVIEW ? SEGMENTS : SEGMENTS - 2;
                if (lit < limit && (lit < 8 || tick % 3 === 0)) {
                    lit++;
                    paint();
                }
                if (tick % 8 === 0 && status) {
                    messageIndex = (messageIndex + 1) % MESSAGES.length;
                    status.textContent = MESSAGES[messageIndex];
                }
                if (PREVIEW && lit === SEGMENTS) {
                    // Hold the full bar for about a second, then start over.
                    if (!fullSince) fullSince = tick;
                    if (tick - fullSince >= 6) startProgress();
                }
            }, 180);

            if (!PREVIEW) failsafe = setTimeout(hideLoader, MAX_WAIT_MS);
        }

        function stopProgress() {
            clearInterval(ticker);
            clearTimeout(failsafe);
            ticker = null;
            failsafe = null;
        }

        function hideLoader() {
            if (loader.style.display === 'none') return;
            stopProgress();
            lit = SEGMENTS;
            paint();
            setTimeout(function() {
                loader.classList.add('ls-hidden');
                setTimeout(function() { loader.style.display = 'none'; }, 450);
            }, 180);
        }

        function showLoader() {
            loader.style.display = 'flex';
            loader.offsetHeight; // Force reflow
            loader.classList.remove('ls-hidden');
            startProgress();
        }

        startProgress();
        if (PREVIEW) return; // sample page: stay visible, no hide or navigation handlers

        // Hide when the page has finished loading
        if (document.readyState === 'complete') {
            hideLoader();
        } else {
            window.addEventListener('load', hideLoader);
        }

        // Coming back with the browser's Back button restores the page as it was
        // left, loader included, so clear it.
        window.addEventListener('pageshow', function(e) {
            if (e.persisted) {
                stopProgress();
                loader.classList.add('ls-hidden');
                loader.style.display = 'none';
            }
        });

        // Show loading screen on standard page transitions
        document.addEventListener('click', function(e) {
            const link = e.target.closest('a');
            if (link &&
                link.href &&
                !link.href.includes('#') &&
                link.target !== '_blank' &&
                !link.hasAttribute('download') &&
                !e.defaultPrevented &&
                e.button === 0 &&
                !e.ctrlKey &&
                !e.metaKey &&
                !e.shiftKey &&
                link.hostname === window.location.hostname &&
                !link.href.startsWith('mailto:') &&
                !link.href.startsWith('tel:') &&
                !link.href.startsWith('javascript:')
            ) {
                showLoader();
            }
        });

        // Show loading screen on form submissions
        document.addEventListener('submit', function(e) {
            const form = e.target;
            if (form && form.target !== '_blank' && !e.defaultPrevented) {
                showLoader();
            }
        });
    })();
</script>
