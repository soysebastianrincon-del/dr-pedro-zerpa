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
  // Revela todo lo que ya entró en pantalla o quedó arriba (también si se salta con un ancla).
  var pending = Array.prototype.slice.call(document.querySelectorAll(".reveal"));
  if (window.matchMedia("(prefers-reduced-motion: reduce)").matches) {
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
        ". Me gustaría agendar una valoración.";
      lastSend = Date.now();
      track("generate_lead", { metodo: "formulario_whatsapp", sede: sede, procedimiento: form.procedimiento.value });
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
