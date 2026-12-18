/* Dr. Pedro Zerpa — menú, entradas, cookies + Analytics, formulario a WhatsApp */
(function () {
  "use strict";
  var doc = document.documentElement;
  var body = document.body;

  /* ---------- menú */
  var burger = document.querySelector(".burger");
  var menu = document.getElementById("menu");
  if (burger && menu) {
    burger.addEventListener("click", function () {
      var open = burger.getAttribute("aria-expanded") === "true";
      burger.setAttribute("aria-expanded", String(!open));
      burger.setAttribute("aria-label", open ? "Abrir menú" : "Cerrar menú");
      menu.classList.toggle("is-open", !open);
      body.classList.toggle("menu-open", !open);
    });
    document.addEventListener("keydown", function (e) {
      if (e.key === "Escape" && menu.classList.contains("is-open")) burger.click();
    });
  }
  document.querySelectorAll(".nav__toggle").forEach(function (btn) {
    btn.addEventListener("click", function () {
      var sub = document.getElementById(btn.getAttribute("aria-controls"));
      var open = btn.getAttribute("aria-expanded") === "true";
      btn.setAttribute("aria-expanded", String(!open));
      if (sub) sub.classList.toggle("is-open", !open);
    });
  });

  /* ---------- entradas al hacer scroll */
  var reduce = window.matchMedia("(prefers-reduced-motion: reduce)").matches;
  var hasGsap = window.gsap && window.ScrollTrigger && !reduce;

  /* ---------- índice "En esta página": marca la sección activa (funciona sin GSAP) */
  var tocLinks = document.querySelectorAll(".aside .toc a");
  if (tocLinks.length && "IntersectionObserver" in window) {
    var byId = {};
    tocLinks.forEach(function (a) { byId[a.getAttribute("href").slice(1)] = a; });
    var tocIo = new IntersectionObserver(function (entries) {
      entries.forEach(function (en) {
        if (en.isIntersecting && byId[en.target.id]) {
          tocLinks.forEach(function (a) { a.classList.remove("is-active"); });
          byId[en.target.id].classList.add("is-active");
        }
      });
    }, { rootMargin: "-30% 0px -60% 0px" });
    Object.keys(byId).forEach(function (id) { var el = document.getElementById(id); if (el) tocIo.observe(el); });
  }

  if (hasGsap) {
    gsap.registerPlugin(ScrollTrigger);

    /* Momento principal: entrada del inicio. Palabras del título en cascada y la foto
       que se descubre de abajo hacia arriba. Todo parte visible si no hay JS. */
    var words = document.querySelectorAll(".hero h1 .w");
    // En celular el título sale de una vez: es lo primero que el paciente lee y lo que Google mide como carga.
    var small = window.matchMedia("(max-width: 760px)").matches;
    if (words.length && small) {
      gsap.from(".hero__media img", { clipPath: "inset(100% 0 0 0)", duration: 1.2, ease: "expo.inOut", delay: 0.1 });
    } else if (words.length) {
      var tl = gsap.timeline({ defaults: { ease: "expo.out" } });
      tl.from(words, { yPercent: 40, opacity: 0, filter: "blur(6px)", duration: 1.1, stagger: 0.06 })
        .from(".hero__lead, .hero__actions, .hero__proof", { y: 14, opacity: 0, duration: 0.9, stagger: 0.08 }, "-=0.8")
        .from(".hero__media img", { clipPath: "inset(100% 0 0 0)", duration: 1.4, ease: "expo.inOut" }, 0.1);
      // Seguro: si el navegador frena la animación, el contenido igual queda visible.
      setTimeout(function () { if (tl.progress() < 1) tl.progress(1); }, 2500);
    }
    var pheadImg = document.querySelector(".phead__media img");
    if (pheadImg) {
      var ph = gsap.from(pheadImg, { clipPath: "inset(0 0 100% 0)", duration: 1.2, ease: "expo.inOut", delay: 0.1 });
      setTimeout(function () { if (ph.progress() < 1) ph.progress(1); }, 2500);
    }

    /* Líneas de tiempo: la línea dorada avanza con el scroll. */
    document.querySelectorAll(".tl").forEach(function (list) {
      list.style.setProperty("--p", 0);
      ScrollTrigger.create({
        trigger: list, start: "top 70%", end: "bottom 60%", scrub: 0.6,
        onUpdate: function (self) { list.style.setProperty("--p", self.progress.toFixed(3)); },
      });
    });

    /* Listas (procedimientos, pasos, sedes): entran en grupo, una vez. */
    var revealEls = document.querySelectorAll(".reveal");
    gsap.set(revealEls, { opacity: 0, y: 18 });
    revealEls.forEach(function (el) { el.classList.add("is-in"); el.style.transition = "none"; });
    ScrollTrigger.batch(revealEls, {
      start: "top 92%", once: true,
      onEnter: function (batch) {
        gsap.to(batch, { opacity: 1, y: 0, duration: 0.8, ease: "expo.out", stagger: 0.07, overwrite: true });
        setTimeout(function () { gsap.set(batch, { opacity: 1, y: 0, overwrite: true }); }, 1800);
      },
    });
    window.addEventListener("load", function () { ScrollTrigger.refresh(); });
  }

  // Sin GSAP: revela lo que ya entró en pantalla o quedó arriba (también si se salta con un ancla).
  var pending = hasGsap ? [] : Array.prototype.slice.call(document.querySelectorAll(".reveal"));
  if (reduce) {
    pending.forEach(function (el) { el.classList.add("is-in"); });
    pending = [];
  }
  var ticking = false;
  function check() {
    ticking = false;
    var limit = window.innerHeight * 0.92;
    pending = pending.filter(function (el) {
      if (el.getBoundingClientRect().top < limit) {
        var i = Array.prototype.indexOf.call(el.parentNode.children, el);
        el.style.transitionDelay = Math.min(i, 5) * 70 + "ms";
        el.classList.add("is-in");
        return false;
      }
      return true;
    });
    if (!pending.length) window.removeEventListener("scroll", onScroll);
  }
  function onScroll() { if (!ticking) { ticking = true; requestAnimationFrame(check); } }
  if (pending.length) {
    window.addEventListener("scroll", onScroll, { passive: true });
    window.addEventListener("resize", onScroll);
    check();
  }

  /* ---------- cookies y Google Analytics (solo se carga al aceptar) */
  var KEY = "zerpa_consent";
  var GA_ID = body.getAttribute("data-ga") || "";
  var banner = document.getElementById("cookies");
  function getConsent() { try { return localStorage.getItem(KEY); } catch (e) { return null; } }
  function setConsent(v) { try { localStorage.setItem(KEY, v); } catch (e) {} }
  var gaLoaded = false;
  function loadGA() {
    if (gaLoaded || !GA_ID) return;
    gaLoaded = true;
    window.dataLayer = window.dataLayer || [];
    window.gtag = function () { window.dataLayer.push(arguments); };
    window.gtag("js", new Date());
    window.gtag("config", GA_ID, { anonymize_ip: true });
    var s = document.createElement("script");
    s.async = true;
    s.src = "https://www.googletagmanager.com/gtag/js?id=" + encodeURIComponent(GA_ID);
    document.head.appendChild(s);
  }
  function track(name, params) {
    if (getConsent() === "granted" && window.gtag) window.gtag("event", name, params || {});
  }
  function showBanner() { if (banner) banner.hidden = false; }
  if (getConsent() === "granted") loadGA();
  else if (!getConsent()) showBanner();
  document.querySelectorAll("[data-consent]").forEach(function (b) {
    b.addEventListener("click", function () {
      var v = b.getAttribute("data-consent");
      setConsent(v);
      banner.hidden = true;
      if (v === "granted") loadGA();
      else if (gaLoaded) { location.reload(); }
    });
  });
  document.querySelectorAll("[data-cookies-open]").forEach(function (b) {
    b.addEventListener("click", showBanner);
  });

  /* ---------- eventos de conversión */
  document.addEventListener("click", function (e) {
    var a = e.target.closest && e.target.closest("[data-wa]");
    if (a) track("click_whatsapp", { ubicacion: a.getAttribute("data-wa") || "", pagina: location.pathname });
  });

  /* ---------- formulario de valoración → WhatsApp */
  var form = document.getElementById("form-valoracion");
  if (form) {
    var WA = "573138800741";
    var lastSend = 0;
    function err(field, show) {
      var wrap = field.closest(".field");
      if (!wrap) return;
      wrap.classList.toggle("is-error", show);
      var p = wrap.querySelector(".field__err");
      if (p) p.hidden = !show;
      field.setAttribute("aria-invalid", show ? "true" : "false");
    }
    form.addEventListener("submit", function (e) {
      e.preventDefault();
      if (form.empresa && form.empresa.value) return; // trampa para bots
      if (Date.now() - lastSend < 4000) return;       // evita envíos seguidos
      var ok = true;
      var first = null;
      ["nombre", "pais"].forEach(function (n) {
        var f = form[n];
        var bad = !f.value.trim();
        err(f, bad);
        if (bad) { ok = false; first = first || f; }
      });
      var consentErr = form.querySelector(".consent__err");
      var consent = form.autorizo.checked;
      consentErr.hidden = consent;
      if (!consent) { ok = false; first = first || form.autorizo; }
      if (!ok) { first.focus(); return; }
      var sede = (form.querySelector("input[name=sede]:checked") || {}).value || "";
      var msg = "Hola Dr. Zerpa, soy " + form.nombre.value.trim() + " y escribo desde " + form.pais.value.trim() +
        ". Me interesa: " + form.procedimiento.value + ". Prefiero operarme en: " + sede +
        ". Me gustaría operarme: " + (form.plazo ? form.plazo.value.toLowerCase() : "") +
        ". Me gustaría agendar una valoración.";
      lastSend = Date.now();
      track("generate_lead", { metodo: "formulario_whatsapp", sede: sede, procedimiento: form.procedimiento.value, plazo: form.plazo ? form.plazo.value : "" });
      window.open("https://wa.me/" + WA + "?text=" + encodeURIComponent(msg), "_blank", "noopener");
    });
    ["nombre", "pais"].forEach(function (n) {
      form[n].addEventListener("input", function () { if (form[n].value.trim()) err(form[n], false); });
    });
    form.autorizo.addEventListener("change", function () {
      if (form.autorizo.checked) form.querySelector(".consent__err").hidden = true;
    });
  }
})();
