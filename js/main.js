// Madhav Public School - Lightweight Site Scripts
(function () {
    'use strict';

    // Reusable carousel helper (Hero, Why Choose Us, Testimonials)
    function initCarousel(itemSelector, dotSelector, intervalMs, useClassToggle) {
        var items = document.querySelectorAll(itemSelector);
        var dots = document.querySelectorAll(dotSelector);
        if (!items.length) return;

        var index = 0;
        function show(nextIndex) {
            index = (nextIndex + items.length) % items.length;
            items.forEach(function (el, i) {
                if (useClassToggle) {
                    el.classList.toggle('active', i === index);
                } else {
                    el.style.display = (i === index) ? '' : 'none';
                }
            });
            dots.forEach(function (dot, i) {
                dot.classList.toggle('active', i === index);
            });
        }

        dots.forEach(function (dot, i) {
            dot.addEventListener('click', function () { show(i); });
        });

        if (items.length > 1 && intervalMs > 0) {
            setInterval(function () { show(index + 1); }, intervalMs);
        }
    }

    // Tabs switcher (Life @ School Gallery / Videos)
    function initTabs() {
        var btns = document.querySelectorAll('.mps-tab-btn');
        var panels = document.querySelectorAll('.mps-tab-panel');
        if (!btns.length) return;

        btns.forEach(function (btn) {
            btn.addEventListener('click', function () {
                var target = btn.getAttribute('data-tab');
                btns.forEach(function (b) { b.classList.toggle('active', b === btn); });
                panels.forEach(function (p) { p.style.display = (p.id === target) ? '' : 'none'; });
            });
        });
    }

    // Scroll reveal animations
    function initScrollReveal() {
        var els = document.querySelectorAll('.mps-animate');
        if (!els.length) return;

        if (!('IntersectionObserver' in window)) {
            els.forEach(function (el) { el.classList.add('mps-visible'); });
            return;
        }

        var observer = new IntersectionObserver(function (entries) {
            entries.forEach(function (entry) {
                if (entry.isIntersecting) {
                    entry.target.classList.add('mps-visible');
                    observer.unobserve(entry.target);
                }
            });
        }, { threshold: 0.12 });

        els.forEach(function (el) { observer.observe(el); });
    }

    // Animated stat counters
    function initCounters() {
        var counters = document.querySelectorAll('.mps-counter');
        if (!counters.length || !('IntersectionObserver' in window)) return;

        var observer = new IntersectionObserver(function (entries) {
            entries.forEach(function (entry) {
                if (!entry.isIntersecting) return;
                var el = entry.target;
                var target = parseInt(el.getAttribute('data-target'), 10) || 0;
                var suffix = el.getAttribute('data-suffix') || '';
                var current = 0;
                var step = Math.max(1, Math.ceil(target / 35));

                var timer = setInterval(function () {
                    current += step;
                    if (current >= target) {
                        el.textContent = target + suffix;
                        clearInterval(timer);
                    } else {
                        el.textContent = current + suffix;
                    }
                }, 28);

                observer.unobserve(el);
            });
        }, { threshold: 0.3 });

        counters.forEach(function (c) { observer.observe(c); });
    }

    // Highlight active nav link based on current page
    function initActiveNav() {
        var page = (window.location.pathname.split('/').pop() || 'index.aspx').toLowerCase();
        var links = document.querySelectorAll('.mps-navbar .nav-link, .mps-navbar .dropdown-item');
        links.forEach(function (link) {
            var href = (link.getAttribute('href') || '').toLowerCase();
            link.classList.toggle('active', href === page || (page === 'default.aspx' && href === 'index.aspx'));
        });
    }

    // Automatic Admission Popup Modal on Home page
    function initAdmissionModal() {
        var modal = document.getElementById('mpsAdmissionModal');
        var closeBtn = document.getElementById('mpsModalClose');
        if (!modal) return;

        setTimeout(function () {
            modal.classList.add('show');
        }, 400);

        if (closeBtn) {
            closeBtn.addEventListener('click', function () {
                modal.classList.remove('show');
            });
        }

        modal.addEventListener('click', function (e) {
            if (e.target === modal) {
                modal.classList.remove('show');
            }
        });
    }

    document.addEventListener('DOMContentLoaded', function () {
        initCarousel('.mps-hero-slide', '.mps-hero-dot', 5000, true);
        initCarousel('.mps-why-page', '.mps-why-dot', 5500, false);
        initCarousel('.mps-test-slide', '.mps-test-dot', 6000, false);
        initTabs();
        initScrollReveal();
        initCounters();
        initActiveNav();
        initAdmissionModal();
    });
})();
