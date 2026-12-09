# encoding: utf-8
#
# Generador del sitio del Dr. Pedro Zerpa.
# Uso:  ruby build.rb   → escribe las páginas en ./sitio (la carpeta que se publica)
# Enlaces internos relativos: funciona igual en un dominio temporal y en el definitivo.
# Compatible con el Ruby 2.6 que trae el Mac (nada de sintaxis Ruby 3).

require "json"
require "fileutils"
require_relative "contenido"

SITE = "https://drpedrozerpa.com"
OUT = File.join(__dir__, "sitio")
SRC = File.join(__dir__, "src")
# Ruta base donde vive la web: "/" en el dominio propio, "/dr-pedro-zerpa/" en GitHub Pages (solo la usa la 404).
BASE = ENV["BASE"] || "/"
VERSION = Time.now.strftime("%Y%m%d%H%M")

# Mientras la web esté en un dominio temporal: true (noindex). Al conectar el dominio definitivo: false.
NOINDEX = true
# Marcas visibles de datos pendientes. Antes de publicar en el dominio definitivo deben quedar en cero.
SHOW_PENDING = ENV["PUBLICO"] != "1"   # PUBLICO=1 ruby build.rb → versión para pacientes, sin marcas
# ID de Google Analytics 4 (pendiente: lo crea Sergio con el Gmail del doctor). Vacío = no se carga nada.
GA_ID = ENV["GA_ID"] || ""

# Fotos en src/assets/img/ (descargadas de su web anterior el 2026-12-08; originales en _fuentes-web/).
PHOTO = SITE + "/assets/img/"   # URL absoluta (datos estructurados y Open Graph)
LOGO = SITE + "/assets/img/logo-ivory-gold.avif"

WA = "573138800741"
WA_TXT = "+57 313 880 0741"
EMAIL = "hola@drzerpa.com"
SEDE_BOG = "Country Medical Center, Bogotá"
TIKTOK = "https://www.tiktok.com/@drzerpa"
IG = "https://www.instagram.com/doctorzerpa/"
X_URL = "https://x.com/zerpadoctor"
LEGAL_NAME = "Pedro Zerpa"           # PENDIENTE: nombre legal completo
LEGAL_ID = "C.C. / NIT PENDIENTE"    # PENDIENTE: cédula o NIT
LEGAL_ADDR = "Country Medical Center, Bogotá, Colombia" # PENDIENTE: dirección exacta y consultorio

def enc(s)
  s.each_char.map { |ch| ch =~ /[A-Za-z0-9\-_.~]/ ? ch : ch.bytes.map { |b| "%%%02X" % b }.join }.join
end

MSG = {
  general: "Hola Dr. Zerpa, vi su página web y me gustaría agendar una valoración.",
  bogota: "Hola Dr. Zerpa, me gustaría agendar una valoración para operarme en Bogotá.",
  sd: "Hola Dr. Zerpa, me gustaría agendar una valoración para operarme en Santo Domingo, República Dominicana.",
  lifting: "Hola Dr. Zerpa, me interesa el lifting facial y me gustaría agendar una valoración.",
  intl: "Hola Dr. Zerpa, soy paciente internacional y me gustaría una valoración por videollamada.",
}

def wa_url(msg = MSG[:general])
  "https://wa.me/#{WA}?text=#{enc(msg)}"
end

def h(s)
  s.to_s.gsub("&", "&amp;").gsub("<", "&lt;").gsub(">", "&gt;").gsub('"', "&quot;")
end

ARROW = '<svg class="ic" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" aria-hidden="true"><path d="M4 12h16M14 6l6 6-6 6"/></svg>'
WA_ICON = '<svg class="ic" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true"><path d="M12 2a10 10 0 0 0-8.6 15.1L2 22l5-1.3A10 10 0 1 0 12 2Zm0 18.2a8.2 8.2 0 0 1-4.2-1.2l-.3-.2-3 .8.8-2.9-.2-.3A8.2 8.2 0 1 1 12 20.2Zm4.5-6.1c-.2-.1-1.5-.7-1.7-.8-.2-.1-.4-.1-.6.1l-.8 1c-.1.2-.3.2-.5.1a6.7 6.7 0 0 1-3.3-2.9c-.3-.4.3-.4.7-1.3.1-.2 0-.3 0-.4l-.8-1.8c-.2-.5-.4-.4-.6-.4h-.5a1 1 0 0 0-.7.3 3 3 0 0 0-.9 2.2 5.2 5.2 0 0 0 1.1 2.7 11.8 11.8 0 0 0 4.5 4c1.7.7 2.3.8 3.2.6.5-.1 1.5-.6 1.7-1.2.2-.6.2-1.1.2-1.2-.1-.1-.3-.2-.5-.3Z"/></svg>'
PIN = '<svg class="ic" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" aria-hidden="true"><path d="M12 21s-7-6.2-7-12a7 7 0 0 1 14 0c0 5.8-7 12-7 12Z"/><circle cx="12" cy="9" r="2.5"/></svg>'

def wa_btn(label = "Agendar valoración", cls = "btn btn--dark", msg = MSG[:general], place = "")
  %(<a class="#{cls}" href="#{h(wa_url(msg))}" target="_blank" rel="noopener" data-wa="#{h(place)}">#{WA_ICON}<span>#{label}</span></a>)
end

# Mientras falte la cédula/NIT, la versión para pacientes no muestra el texto "PENDIENTE".
def legal_id(prefix)
  return "" if LEGAL_ID.include?("PENDIENTE") && !SHOW_PENDING
  prefix + h(LEGAL_ID)
end

def pend(txt)
  return "" unless SHOW_PENDING
  %(<p class="pend" role="note">#{h(txt)}</p>)
end

def faq_html(items)
  items.map { |q, a| %(<details class="faq__item"><summary><span>#{h(q)}</span><span class="faq__icon" aria-hidden="true"></span></summary><p>#{h(a)}</p></details>) }.join("\n")
end

def checks(list)
  %(<ul class="checks">#{list.map { |t| "<li>#{h(t)}</li>" }.join}</ul>)
end

STEPS = [
  ["Primer contacto", "Nos escribes por WhatsApp y te respondemos en menos de 24 horas."],
  ["Valoración médica", "Presencial en Bogotá o Santo Domingo, o por videollamada si vives fuera."],
  ["Plan a tu medida", "Procedimiento, fechas, ciudad y costos, todo por escrito."],
  ["Cirugía segura", "Cirugía segura y responsable, con el equipo del doctor."],
  ["Recuperación", "Controles a las 24 h, 7 días, 21 días, 3 meses, 6 meses y 1 año."],
  ["Resultados naturales", "Te ves como tú, descansada o descansado. Sin parecer operado."],
]

def steps_html
  %(<ol class="steps">#{STEPS.map { |t, d| %(<li class="reveal"><h3>#{t}</h3><p>#{d}</p></li>) }.join}</ol>)
end

def sedes_html(rel)
  <<~HTML
    <div class="sedes">
      <article class="sede reveal">
        <h3>Bogotá</h3>
        <p class="sede__flag">Colombia</p>
        <p>Consultorio en #{SEDE_BOG}. Valoración presencial o por videollamada, cirugía y controles.</p>
        <div class="sede__actions">
          #{wa_btn("Valoración en Bogotá", "btn btn--gold", MSG[:bogota], "bogota")}
          <a class="link" href="#{rel}cirugia-plastica-bogota/">Ver sede Bogotá #{ARROW}</a>
        </div>
      </article>
      <article class="sede reveal">
        <h3>Santo Domingo</h3>
        <p class="sede__flag">República Dominicana</p>
        <p>El Dr. Zerpa también opera en Santo Domingo. Pregunta por las próximas fechas de cirugía y valoración.</p>
        <div class="sede__actions">
          #{wa_btn("Valoración en Santo Domingo", "btn btn--gold", MSG[:sd], "santo-domingo")}
          <a class="link" href="#{rel}cirugia-plastica-santo-domingo/">Ver sede Santo Domingo #{ARROW}</a>
        </div>
      </article>
    </div>
  HTML
end

def proc_rows(rel)
  rows = [["lifting-facial/", "Lifting facial", "Rostro y cuello descansados, sin parecer operado"]] +
         PROCEDURES.map { |p| ["procedimientos/#{p[:slug]}/", p[:name], p[:lead]] }
  %(<ul class="rows">#{rows.map { |u, n, d| %(<li class="reveal"><a href="#{rel}#{u}"><span class="rows__name">#{n}</span><span class="rows__desc">#{h(d)}</span>#{ARROW}</a></li>) }.join}</ul>)
end

def cta_band(title = "Agenda tu valoración con el Dr. Zerpa", text = "Escríbenos por WhatsApp, cuéntanos qué te gustaría mejorar y en qué ciudad prefieres operarte. Te respondemos en menos de 24 horas.")
  <<~HTML
    <section class="cta">
      <div class="wrap cta__inner">
        <div>
          <h2>#{title}</h2>
          <p>#{text}</p>
        </div>
        <div class="cta__side">
          #{wa_btn("Bogotá", "btn btn--gold", MSG[:bogota], "bogota")}
          #{wa_btn("Santo Domingo", "btn btn--ghost-light", MSG[:sd], "santo-domingo")}
        </div>
      </div>
    </section>
  HTML
end

def page_head(rel, title, lead, crumbs, img = nil, alt = "")
  parts = crumbs.map { |href, l| href ? %(<span aria-hidden="true">/</span><a href="#{rel}#{href}">#{l}</a>) : %(<span aria-hidden="true">/</span><span aria-current="page">#{l}</span>) }.join
  media = img ? %(<div class="phead__media"><img src="#{img}" alt="#{h(alt)}" width="440" height="440" fetchpriority="high"></div>) : ""
  <<~HTML
    <section class="phead#{img ? ' phead--media' : ''}">
      <div class="wrap phead__inner">
        <div>
          <nav class="crumbs" aria-label="Ruta"><a href="#{rel}">Inicio</a>#{parts}</nav>
          <h1>#{title}</h1>
          <p class="lead">#{lead}</p>
        </div>
        #{media}
      </div>
    </section>
  HTML
end

# ---------------------------------------------------------------- datos estructurados
PAGE_LD = Hash.new { |hh, k| hh[k] = [] }

def faq_ld(items)
  { "@context" => "https://schema.org", "@type" => "FAQPage",
    "mainEntity" => items.map { |q, a| { "@type" => "Question", "name" => q, "acceptedAnswer" => { "@type" => "Answer", "text" => a } } } }
end

def procedure_ld(name, desc, path)
  { "@context" => "https://schema.org", "@type" => "MedicalProcedure", "name" => name, "description" => desc,
    "url" => "#{SITE}/#{path}", "procedureType" => "https://schema.org/SurgicalProcedure",
    "performer" => { "@id" => "#{SITE}/#medico" } }
end

CRUMB = {
  "lifting-facial" => "Lifting facial", "procedimientos" => "Procedimientos",
  "cirugia-plastica-bogota" => "Bogotá", "cirugia-plastica-santo-domingo" => "Santo Domingo",
  "pacientes-internacionales" => "Pacientes internacionales", "dr-pedro-zerpa" => "El doctor",
  "preguntas-frecuentes" => "Preguntas frecuentes", "contacto" => "Contacto", "politica-de-datos" => "Política de datos",
}
PROCEDURES.each { |p| CRUMB[p[:slug]] = p[:name] }

def breadcrumb_ld(path)
  parts = path.split("/").reject(&:empty?)
  items = [{ "@type" => "ListItem", "position" => 1, "name" => "Inicio", "item" => "#{SITE}/" }]
  parts.each_with_index do |p, i|
    items << { "@type" => "ListItem", "position" => i + 2, "name" => CRUMB[p] || p, "item" => "#{SITE}/#{parts[0..i].join('/')}/" }
  end
  { "@context" => "https://schema.org", "@type" => "BreadcrumbList", "itemListElement" => items }
end

def physician_ld
  {
    "@context" => "https://schema.org", "@type" => ["Physician", "MedicalBusiness"], "@id" => "#{SITE}/#medico",
    "name" => "Dr. Pedro Zerpa", "alternateName" => "El Cirujano De America",
    "description" => "Cirujano plástico especialista en lifting facial. Opera en Bogotá, Colombia, y en Santo Domingo, República Dominicana.",
    "url" => SITE + "/", "image" => PHOTO + "dr-editorial.jpg", "logo" => LOGO,
    "medicalSpecialty" => "PlasticSurgery", "telephone" => "+#{WA}", "email" => EMAIL,
    "memberOf" => { "@type" => "Organization", "name" => "Sociedad Venezolana de Cirugía Plástica" },
    "address" => { "@type" => "PostalAddress", "streetAddress" => "Country Medical Center", "addressLocality" => "Bogotá", "addressRegion" => "Bogotá D.C.", "addressCountry" => "CO" },
    "areaServed" => [
      { "@type" => "City", "name" => "Bogotá", "containedInPlace" => { "@type" => "Country", "name" => "Colombia" } },
      { "@type" => "City", "name" => "Santo Domingo", "containedInPlace" => { "@type" => "Country", "name" => "República Dominicana" } },
    ],
    "availableService" => [{ "@type" => "MedicalProcedure", "name" => "Lifting facial" }] + PROCEDURES.map { |p| { "@type" => "MedicalProcedure", "name" => p[:name] } },
    "knowsLanguage" => "es",
    "sameAs" => [IG, TIKTOK, X_URL],
  }
end

def jsonld(path)
  out = [physician_ld]
  out << breadcrumb_ld(path) unless path.empty?
  out.concat(PAGE_LD[path])
  out.map { |o| %(<script type="application/ld+json">#{JSON.generate(o)}</script>) }.join("\n")
end

# ---------------------------------------------------------------- plantilla
NAV = [
  ["lifting-facial/", "Lifting facial"],
  ["procedimientos/", "Procedimientos"],
  ["pacientes-internacionales/", "Pacientes internacionales"],
  ["dr-pedro-zerpa/", "El doctor"],
  ["contacto/", "Contacto"],
]

def layout(path, title, desc, body, opts = {})
  rel = opts[:abs] ? BASE : "../" * path.count("/")
  home = rel.empty? ? "./" : rel
  chev = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6" aria-hidden="true"><path d="M6 9l6 6 6-6"/></svg>'
  nav = NAV.map { |href, label|
    cur = path.start_with?(href) ? ' aria-current="page"' : ""
    if href == "procedimientos/"
      items = [["lifting-facial/", "Lifting facial", "Especialidad del doctor"]] + PROCEDURES.map { |x| ["procedimientos/#{x[:slug]}/", x[:name], x[:menu]] }
      sub = items.map { |u, n, d| %(<a href="#{rel}#{u}"#{path == u ? ' aria-current="page"' : ""}><strong>#{n}</strong><span>#{h(d)}</span></a>) }.join
      %(<div class="nav__group"><a class="nav__top" href="#{rel}#{href}"#{cur}>#{label}</a><button class="nav__toggle" type="button" aria-expanded="false" aria-controls="sub-proc" aria-label="Ver procedimientos">#{chev}</button><div class="nav__sub" id="sub-proc">#{sub}</div></div>)
    else
      %(<a href="#{rel}#{href}"#{cur}>#{label}</a>)
    end
  }.join
  sedes_nav = %(<span class="nav__sedes"><a href="#{rel}cirugia-plastica-bogota/"#{path.start_with?('cirugia-plastica-bogota') ? ' aria-current="page"' : ''}>Bogotá</a><a href="#{rel}cirugia-plastica-santo-domingo/"#{path.start_with?('cirugia-plastica-santo-domingo') ? ' aria-current="page"' : ''}>Santo Domingo</a></span>)
  html_body = body.call(rel)
  robots = (NOINDEX || opts[:noindex]) ? "noindex, nofollow" : "index, follow, max-image-preview:large"
  og_img = opts[:og] || (PHOTO + "dr-editorial.jpg")
  <<~HTML
    <!doctype html>
    <html lang="es">
    <head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
    <title>#{h(title)}</title>
    <meta name="description" content="#{h(desc)}">
    <link rel="canonical" href="#{SITE}/#{path}">
    <meta name="robots" content="#{robots}">
    <meta name="author" content="Dr. Pedro Zerpa">
    <meta name="theme-color" content="#010C1C">
    <meta property="og:type" content="website">
    <meta property="og:locale" content="es_CO">
    <meta property="og:locale:alternate" content="es_DO">
    <meta property="og:site_name" content="Dr. Pedro Zerpa · Cirujano plástico">
    <meta property="og:title" content="#{h(title)}">
    <meta property="og:description" content="#{h(desc)}">
    <meta property="og:url" content="#{SITE}/#{path}">
    <meta property="og:image" content="#{og_img}">
    <meta property="og:image:alt" content="Dr. Pedro Zerpa, cirujano plástico especialista en lifting facial">
    <meta name="twitter:card" content="summary_large_image">
    <meta name="twitter:site" content="@zerpadoctor">
    <link rel="icon" href="#{rel}assets/img/favicon.svg" type="image/svg+xml">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Bodoni+Moda:opsz,wght@6..96,400;6..96,500&family=Nunito+Sans:opsz,wght@6..12,400;6..12,600;6..12,700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="#{rel}assets/css/styles.css?v=#{VERSION}">
    #{jsonld(path)}
    </head>
    <body data-ga="#{GA_ID}">
    <a class="skip" href="#contenido">Saltar al contenido</a>
    <header class="top">
      <div class="wrap top__inner">
        <a class="brand" href="#{home}" aria-label="Dr. Pedro Zerpa, inicio">
          <span class="brand__txt"><strong>Dr. Pedro Zerpa</strong><small>Cirujano plástico</small></span>
        </a>
        <nav class="nav" id="menu" aria-label="Principal">#{nav}#{sedes_nav}</nav>
        #{wa_btn("Agendar", "btn btn--gold btn--sm top__cta", MSG[:general], "header")}
        <button class="burger" type="button" aria-expanded="false" aria-controls="menu" aria-label="Abrir menú"><span></span><span></span></button>
      </div>
    </header>
    <main id="contenido">
    #{html_body}
    </main>
    <footer class="foot">
      <div class="wrap foot__grid">
        <div>
          <p class="foot__brand">Dr. Pedro Zerpa</p>
          <p>Cirujano plástico especialista en lifting facial. Opera en Bogotá, Colombia, y en Santo Domingo, República Dominicana.</p>
        </div>
        <div>
          <p class="foot__title">Procedimientos</p>
          <ul class="foot__list">
            <li><a href="#{rel}lifting-facial/">Lifting facial</a></li>
            #{PROCEDURES.map { |p| %(<li><a href="#{rel}procedimientos/#{p[:slug]}/">#{p[:name]}</a></li>) }.join}
          </ul>
        </div>
        <div>
          <p class="foot__title">Sedes</p>
          <ul class="foot__list">
            <li><a href="#{rel}cirugia-plastica-bogota/">Cirugía plástica en Bogotá</a></li>
            <li><a href="#{rel}cirugia-plastica-santo-domingo/">Cirugía plástica en Santo Domingo</a></li>
            <li><a href="#{rel}pacientes-internacionales/">Pacientes internacionales</a></li>
            <li><a href="#{rel}preguntas-frecuentes/">Preguntas frecuentes</a></li>
          </ul>
        </div>
        <div>
          <p class="foot__title">Contacto</p>
          <ul class="foot__list">
            <li><a href="#{h(wa_url)}" target="_blank" rel="noopener" data-wa="footer">WhatsApp #{WA_TXT}</a></li>
            <li><a href="mailto:#{EMAIL}">#{EMAIL}</a></li>
            <li><a href="#{IG}" target="_blank" rel="noopener">Instagram @doctorzerpa</a></li>
            <li><a href="#{TIKTOK}" target="_blank" rel="noopener">TikTok @drzerpa</a></li>
          </ul>
        </div>
      </div>
      <div class="wrap foot__legal">
        <p>© #{Time.now.year} #{h(LEGAL_NAME)}#{legal_id(" · ")} · #{h(LEGAL_ADDR)} · #{WA_TXT} · #{EMAIL}</p>
        <p><a href="#{rel}politica-de-datos/">Política de tratamiento de datos</a> · <button type="button" class="linkbtn" data-cookies-open>Configurar cookies</button></p>
        <p class="foot__note">Los resultados varían en cada paciente. La información de este sitio no reemplaza una valoración médica.</p>
      </div>
    </footer>
    <a class="wa-float" href="#{h(wa_url)}" target="_blank" rel="noopener" data-wa="flotante" aria-label="Escribir por WhatsApp">#{WA_ICON}</a>
    <div class="wa-bar">
      <a href="#{h(wa_url(MSG[:bogota]))}" target="_blank" rel="noopener" data-wa="barra-bogota">#{WA_ICON}<span>Bogotá</span></a>
      <a href="#{h(wa_url(MSG[:sd]))}" target="_blank" rel="noopener" data-wa="barra-santo-domingo">#{WA_ICON}<span>Santo Domingo</span></a>
    </div>
    <div class="cookies" id="cookies" role="dialog" aria-labelledby="cookies-t" hidden>
      <div class="cookies__inner">
        <p id="cookies-t">Usamos cookies para que el sitio funcione y, si aceptas, para medir las visitas con Google Analytics. Más información en nuestra <a href="#{rel}politica-de-datos/">Política de tratamiento de datos</a>.</p>
        <div class="cookies__btns">
          <button type="button" class="btn btn--cookie" data-consent="granted">Aceptar</button>
          <button type="button" class="btn btn--cookie" data-consent="denied">Rechazar</button>
        </div>
      </div>
    </div>
    <script src="#{rel}assets/js/main.js?v=#{VERSION}" defer></script>
    </body>
    </html>
  HTML
end

RESULTADOS_INICIO = <<~HTML
<section class="section">
  <div class="wrap">
    <div class="head reveal">
      <h2>Resultados</h2>
      <p>Casos reales de pacientes del doctor, publicados con su autorización.</p>
    </div>
    <div class="results">
      <div class="ph reveal">FOTO-01 · Lifting facial · antes y después</div>
      <div class="ph reveal">FOTO-02 · Lifting facial · antes y después</div>
      <div class="ph reveal">FOTO-03 · Lifting facial y cuello · antes y después</div>
    </div>
    #{pend("PENDIENTE: el doctor debe enviar fotos de antes y después con consentimiento escrito de cada paciente (las de su destacada \"Resultados\" sirven si tienen ese consentimiento).")}
  </div>
</section>
HTML
RESULTADOS_LIFTING = <<~HTML
<section class="section section--paper">
  <div class="wrap">
    <div class="head reveal"><h2>Resultados de lifting facial</h2><p>Casos de pacientes del doctor, con su autorización.</p></div>
    <div class="results">
      <div class="ph reveal">FOTO-01 · Lifting facial · frente</div>
      <div class="ph reveal">FOTO-02 · Lifting facial · perfil</div>
      <div class="ph reveal">FOTO-03 · Lifting de cuello · perfil</div>
    </div>
  </div>
</section>
HTML

PAGES = {}

# ================================================================ INICIO
PAGE_LD[""] << faq_ld(LIFTING_FAQ.first(3) + FAQ_GENERAL.values_at(2, 3))
PAGES[""] = {
  title: "Dr. Pedro Zerpa | Lifting facial en Bogotá y Santo Domingo",
  desc: "Cirujano plástico especialista en lifting facial. Opera en Bogotá, Colombia, y Santo Domingo, República Dominicana. Rinoplastia, cirugía mamaria y contorno corporal.",
  body: lambda { |rel| <<~HTML },
    <section class="hero">
      <div class="wrap hero__inner">
        <div class="hero__copy">
          <h1>Lifting facial que te devuelve tu rostro, no uno nuevo</h1>
          <p class="hero__lead">El Dr. Pedro Zerpa es cirujano plástico especialista en lifting facial. Opera en Bogotá, Colombia, y en Santo Domingo, República Dominicana. Rostro y cuello descansados, con resultados naturales y acompañamiento en cada paso.</p>
          <div class="hero__actions">
            #{wa_btn("Agendar valoración", "btn btn--gold", MSG[:lifting], "hero")}
            <a class="btn btn--ghost-light" href="#{rel}lifting-facial/">Conocer el lifting facial #{ARROW}</a>
          </div>
          <p class="hero__proof">Más de 2.000 pacientes y una comunidad de 370 mil personas en Instagram que siguen su trabajo.</p>
        </div>
        <figure class="hero__media">
          <img src="#{rel}assets/img/doctor-zerpa-bogota-2.avif" alt="Dr. Pedro Zerpa, cirujano plástico especialista en lifting facial" width="440" height="660" fetchpriority="high">
        </figure>
      </div>
    </section>

    <section class="section">
      <div class="wrap">
        <div class="head reveal">
          <h2>¿Dónde quieres operarte?</h2>
          <p>Elige la ciudad y te escribimos con las fechas disponibles de valoración y cirugía.</p>
        </div>
        #{sedes_html(rel)}
      </div>
    </section>

    <section class="section section--paper">
      <div class="wrap split">
        <figure class="split__media reveal">
          <img src="#{rel}assets/img/facial_service.avif" alt="Rostro descansado y natural, el objetivo del lifting facial" width="440" height="440" loading="lazy">
        </figure>
        <div class="split__text reveal">
          <h2>Su especialidad: el lifting facial</h2>
          <p>Con los años, las mejillas bajan, la línea de la mandíbula se borra y el cuello pierde definición. Las cremas y los rellenos ayudan hasta cierto punto; cuando la flacidez es real, el lifting facial reposiciona los tejidos y retira el exceso de piel.</p>
          <p>El criterio del Dr. Zerpa es sencillo: que te veas descansada o descansado, como tú hace unos años. Nada tenso, nada de "cara de operado".</p>
          #{checks(["Valoración presencial o por videollamada", "Vida social en 2 a 3 semanas", "Controles durante un año, con WhatsApp directo"])}
          <a class="link" href="#{rel}lifting-facial/">Todo sobre el lifting facial #{ARROW}</a>
        </div>
      </div>
    </section>

    <section class="section">
      <div class="wrap">
        <div class="head reveal">
          <h2>Otros procedimientos</h2>
          <p>Además del rostro, el Dr. Zerpa realiza cirugía de nariz, mamaria y corporal, sola o combinada en un plan de transformación completa.</p>
        </div>
        #{proc_rows(rel)}
      </div>
    </section>

    <section class="section section--night">
      <div class="wrap split split--rev">
        <div class="split__text reveal">
          <h2>"Mi propósito es que te sientas bien contigo, por dentro y por fuera."</h2>
          <p>El Dr. Pedro Zerpa es cirujano plástico, miembro de la Sociedad Venezolana de Cirugía Plástica, y conocido en redes como "El Cirujano De America". Trabaja con un criterio honesto: si la cirugía no es lo que necesitas, te lo dice.</p>
          #{pend("PENDIENTE: confirmar años de experiencia (la web actual dice 15+ y el Instagram +22), universidad, especialización y registro médico.")}
          <a class="link link--light" href="#{rel}dr-pedro-zerpa/">Conocer al doctor #{ARROW}</a>
        </div>
        <figure class="split__media reveal">
          <img src="#{rel}assets/img/dr-quote.jpg" alt="Retrato del Dr. Pedro Zerpa" width="1200" height="1800" loading="lazy">
        </figure>
      </div>
    </section>

    #{SHOW_PENDING ? RESULTADOS_INICIO : ""}

    <section class="section section--paper">
      <div class="wrap">
        <div class="head reveal">
          <h2>Cómo es el proceso</h2>
          <p>Desde el primer mensaje hasta el control del primer año, sabes en qué paso estás.</p>
        </div>
        #{steps_html}
      </div>
    </section>

    <section class="section">
      <div class="wrap split">
        <figure class="split__media reveal">
          <img src="#{rel}assets/img/dr-editorial.jpg" alt="Dr. Pedro Zerpa, cirujano plástico" width="1200" height="1800" loading="lazy">
        </figure>
        <div class="split__text reveal">
          <h2>¿Vives en otro país?</h2>
          <p>Si vives fuera de Colombia o de República Dominicana, empezamos con una valoración por videollamada, te ayudamos con la estancia y seguimos tu recuperación a distancia cuando vuelves a casa.</p>
          <p>Puedes elegir operarte en Bogotá o en Santo Domingo, según lo que te quede más cerca.</p>
          #{wa_btn("Valoración por videollamada", "btn btn--dark", MSG[:intl], "inicio-internacional")}
          <a class="link" href="#{rel}pacientes-internacionales/">Guía para pacientes internacionales #{ARROW}</a>
        </div>
      </div>
    </section>

    <section class="section section--paper">
      <div class="wrap faq-wrap">
        <div class="head reveal">
          <h2>Preguntas frecuentes</h2>
          <p><a class="link" href="#{rel}preguntas-frecuentes/">Ver todas las preguntas #{ARROW}</a></p>
        </div>
        <div class="faq">#{faq_html(LIFTING_FAQ.first(3) + FAQ_GENERAL.values_at(2, 3))}</div>
      </div>
    </section>
    #{cta_band}
  HTML
}

# ================================================================ LIFTING FACIAL (página pilar)
PAGE_LD["lifting-facial/"] << procedure_ld("Lifting facial", "Cirugía de lifting facial y de cuello con el Dr. Pedro Zerpa en Bogotá y Santo Domingo.", "lifting-facial/")
PAGE_LD["lifting-facial/"] << faq_ld(LIFTING_FAQ)
PAGES["lifting-facial/"] = {
  title: "Lifting facial en Bogotá y Santo Domingo | Dr. Pedro Zerpa",
  desc: "Lifting facial con el Dr. Pedro Zerpa, cirujano plástico especialista. Rostro y cuello descansados, con resultado natural. Opera en Bogotá y Santo Domingo.",
  body: lambda { |rel| <<~HTML },
    #{page_head(rel, "Lifting facial en Bogotá y Santo Domingo", "Rostro y cuello descansados, con un resultado que se ve natural. Es la especialidad del Dr. Pedro Zerpa.", [[nil, "Lifting facial"]], rel + "assets/img/facial_service.avif", "Rostro descansado y natural, el objetivo del lifting facial")}
    <section class="section">
      <div class="wrap prose-grid">
        <div class="prose reveal">
          <h2>Qué es el lifting facial</h2>
          <p>El lifting facial, también llamado ritidectomía o estiramiento facial, es la cirugía que corrige la flacidez del rostro y del cuello. No se trata de "estirar la piel": se reposicionan los tejidos que han descendido con el tiempo y se retira solo el exceso de piel. Así el resultado se ve natural y dura más.</p>
          <p>Corrige sobre todo el descenso de las mejillas, los surcos marcados, la pérdida de definición de la mandíbula (el "descolgamiento" o papada lateral) y la flacidez del cuello.</p>
          #{pend("PENDIENTE: confirmar con el doctor la técnica que usa (por ejemplo plano profundo / deep plane o SMAS) y si combina con lifting de cuello, blefaroplastia o lipotransferencia facial, para nombrarlo aquí. Son búsquedas con mucho volumen en Google.")}
          <h2>¿Eres candidata o candidato?</h2>
          <p>Suelen ser buenos candidatos quienes notan que su rostro se ve cansado aunque descansen, y que ya no logran el efecto que buscan con rellenos o tratamientos no quirúrgicos.</p>
          #{checks(["Mejillas caídas y surcos nasogenianos marcados", "Mandíbula sin definición o papada lateral", "Flacidez o bandas en el cuello", "Buena salud general y expectativas realistas"])}
          <p>La valoración define si el lifting es lo que necesitas o si otro procedimiento da mejor resultado.</p>
          <h2>Cómo es la recuperación</h2>
          <p>La mayoría de pacientes retoma su vida social entre 2 y 3 semanas después de la cirugía. Los primeros días hay inflamación y algunos morados que van cediendo. Recibes indicaciones por escrito y tienes línea directa de WhatsApp con el equipo.</p>
          <p>Los controles son a las 24 horas, 7 días, 21 días, 3 meses, 6 meses y 1 año.</p>
          <h2>Lifting facial en Bogotá o en Santo Domingo</h2>
          <p>El Dr. Zerpa opera en Bogotá, Colombia, y en Santo Domingo, República Dominicana. Si viajas para operarte, recomendamos una estancia de 10 a 14 días para hacer los primeros controles antes de volver a casa.</p>
          <p><a class="link" href="#{rel}cirugia-plastica-bogota/">Lifting facial en Bogotá #{ARROW}</a></p>
          <p><a class="link" href="#{rel}cirugia-plastica-santo-domingo/">Lifting facial en Santo Domingo #{ARROW}</a></p>
        </div>
        <aside class="aside reveal">
          <div class="aside__box">
            <h3>Agenda tu valoración de lifting facial</h3>
            <p>Cuéntanos qué te gustaría mejorar y en qué ciudad prefieres operarte.</p>
            #{wa_btn("Bogotá", "btn btn--dark btn--block", "Hola Dr. Zerpa, me interesa el lifting facial en Bogotá y me gustaría agendar una valoración.", "lifting-bogota")}
            #{wa_btn("Santo Domingo", "btn btn--line btn--block", "Hola Dr. Zerpa, me interesa el lifting facial en Santo Domingo y me gustaría agendar una valoración.", "lifting-santo-domingo")}
            <p class="aside__meta">Respuesta en menos de 24 horas.</p>
          </div>
        </aside>
      </div>
    </section>
    #{SHOW_PENDING ? RESULTADOS_LIFTING : ""}
    <section class="section#{SHOW_PENDING ? "" : " section--paper"}">
      <div class="wrap faq-wrap">
        <div class="head reveal"><h2>Preguntas sobre el lifting facial</h2></div>
        <div class="faq">#{faq_html(LIFTING_FAQ)}</div>
      </div>
    </section>
    #{cta_band("Recupera tu rostro descansado", "Agenda tu valoración de lifting facial en Bogotá o en Santo Domingo. Te respondemos en menos de 24 horas.")}
  HTML
}

# ================================================================ SEDES
def sede_page(city, country, path, msg, place, intro, extra, pending_txt)
  PAGE_LD[path] << procedure_ld("Lifting facial en #{city}", "Lifting facial con el Dr. Pedro Zerpa en #{city}, #{country}.", path)
  {
    title: "Cirujano plástico en #{city} | Lifting facial · Dr. Pedro Zerpa",
    desc: "Dr. Pedro Zerpa, cirujano plástico especialista en lifting facial en #{city}, #{country}. También rinoplastia, cirugía mamaria y contorno corporal.",
    body: lambda { |rel| <<~HTML },
      #{page_head(rel, "Cirujano plástico en #{city}, especialista en lifting facial", intro, [[nil, city]])}
      <section class="section">
        <div class="wrap split">
          <div class="split__text reveal">
            <h2>Lifting facial en #{city}</h2>
            <p>El lifting facial es la especialidad del Dr. Pedro Zerpa: rostro y cuello descansados, con un resultado que se ve natural. En #{city} puedes hacer tu valoración, tu cirugía y tus controles con él.</p>
            #{extra}
            #{pend(pending_txt)}
            <div class="btn-row">
              #{wa_btn("Agendar valoración en #{city}", "btn btn--dark", msg, place)}
              <a class="link" href="#{rel}lifting-facial/">Qué es el lifting facial #{ARROW}</a>
            </div>
          </div>
          <figure class="split__media reveal">
            <img src="#{rel}assets/img/doctor-zerpa-bogota-2.avif" alt="Dr. Pedro Zerpa, cirujano plástico en #{city}" width="440" height="660" loading="lazy">
          </figure>
        </div>
      </section>
      <section class="section section--paper">
        <div class="wrap">
          <div class="head reveal"><h2>Procedimientos en #{city}</h2></div>
          #{proc_rows(rel)}
        </div>
      </section>
      <section class="section">
        <div class="wrap">
          <div class="head reveal"><h2>Cómo es el proceso</h2></div>
          #{steps_html}
        </div>
      </section>
      #{cta_band("Agenda tu valoración en #{city}", "Escríbenos por WhatsApp y te damos las próximas fechas de valoración y cirugía en #{city}.")}
    HTML
  }
end

PAGES["cirugia-plastica-bogota/"] = sede_page(
  "Bogotá", "Colombia", "cirugia-plastica-bogota/", MSG[:bogota], "sede-bogota",
  "El Dr. Pedro Zerpa atiende en #{SEDE_BOG}. Valoración presencial o por videollamada, cirugía y controles en la misma ciudad.",
  %(<p>Su consultorio está en el #{SEDE_BOG}. Bogotá es además un destino frecuente de pacientes que viajan desde otros países para operarse: te ayudamos a organizar la estancia.</p>),
  "PENDIENTE: dirección exacta del consultorio, horario de atención y clínica donde opera en Bogotá (para la ficha de Google Maps y el mapa)."
)
PAGES["cirugia-plastica-santo-domingo/"] = sede_page(
  "Santo Domingo", "República Dominicana", "cirugia-plastica-santo-domingo/", MSG[:sd], "sede-santo-domingo",
  "El Dr. Pedro Zerpa opera también en Santo Domingo, República Dominicana. Pregunta por las próximas fechas de valoración y cirugía.",
  %(<p>Si vives en República Dominicana, en Puerto Rico o en la costa este de Estados Unidos, Santo Domingo puede ser la opción más cercana para operarte con el doctor. La primera valoración puede ser por videollamada.</p>),
  "PENDIENTE: nombre y dirección de la clínica en Santo Domingo, cada cuánto viaja el doctor (fechas o temporadas) y si hay un número de WhatsApp o teléfono dominicano."
)

# ================================================================ PROCEDIMIENTOS
PAGES["procedimientos/"] = {
  title: "Procedimientos de cirugía plástica | Dr. Pedro Zerpa",
  desc: "Lifting facial, rinoplastia, cirugía mamaria, contorno corporal y ginecomastia con el Dr. Pedro Zerpa en Bogotá y Santo Domingo.",
  body: lambda { |rel| <<~HTML },
    #{page_head(rel, "Procedimientos de cirugía plástica", "El lifting facial es la especialidad del doctor. Estos son todos los procedimientos que puedes hacer con él en Bogotá y en Santo Domingo.", [[nil, "Procedimientos"]])}
    <section class="section">
      <div class="wrap">
        #{proc_rows(rel)}
        #{pend("PENDIENTE: el Instagram menciona \"Make Over\" (transformación combinada). Confirmar si se crea una página propia y qué otros procedimientos hace (blefaroplastia, lifting de cuello, bichectomía, etc.).")}
      </div>
    </section>
    #{cta_band}
  HTML
}

PROCEDURES.each do |p|
  path = "procedimientos/#{p[:slug]}/"
  PAGE_LD[path] << procedure_ld(p[:name], p[:desc], path)
  PAGES[path] = {
    title: p[:title], desc: p[:desc],
    body: lambda { |rel| <<~HTML },
      #{page_head(rel, p[:h1], p[:lead], [["procedimientos/", "Procedimientos"], [nil, p[:name]]], rel + "assets/img/" + p[:img], p[:name])}
      <section class="section">
        <div class="wrap prose-grid">
          <div class="prose reveal">
            <h2>En qué consiste</h2>
            #{p[:intro].map { |t| "<p>#{h(t)}</p>" }.join}
            #{p[:pendiente] ? pend(p[:pendiente]) : ""}
            <h2>Para quién es</h2>
            #{checks(p[:for_whom])}
            <h2>Recuperación</h2>
            <p>#{h(p[:recovery])}</p>
            <h2>Dónde puedes operarte</h2>
            <p>Con el Dr. Pedro Zerpa en <a href="#{rel}cirugia-plastica-bogota/">Bogotá, Colombia</a>, o en <a href="#{rel}cirugia-plastica-santo-domingo/">Santo Domingo, República Dominicana</a>.</p>
          </div>
          <aside class="aside reveal">
            <div class="aside__box">
              <h3>Agenda tu valoración</h3>
              <p>#{h(p[:name])} con el Dr. Zerpa.</p>
              #{wa_btn("Bogotá", "btn btn--dark btn--block", "Hola Dr. Zerpa, me interesa #{p[:name].downcase} en Bogotá y me gustaría agendar una valoración.", "#{p[:slug]}-bogota")}
              #{wa_btn("Santo Domingo", "btn btn--line btn--block", "Hola Dr. Zerpa, me interesa #{p[:name].downcase} en Santo Domingo y me gustaría agendar una valoración.", "#{p[:slug]}-santo-domingo")}
              <p class="aside__meta">Respuesta en menos de 24 horas.</p>
            </div>
            <div class="aside__more">
              <p>La especialidad del doctor</p>
              <a class="link" href="#{rel}lifting-facial/">Lifting facial #{ARROW}</a>
            </div>
          </aside>
        </div>
      </section>
      #{cta_band}
    HTML
  }
end

# ================================================================ INTERNACIONALES
INTL_FAQ = FAQ_GENERAL.values_at(2, 3, 5, 7)
PAGE_LD["pacientes-internacionales/"] << faq_ld(INTL_FAQ)
PAGES["pacientes-internacionales/"] = {
  title: "Cirugía plástica para pacientes internacionales | Dr. Pedro Zerpa",
  desc: "Opérate con el Dr. Pedro Zerpa en Bogotá o Santo Domingo viniendo desde otro país. Valoración por videollamada, apoyo con la estancia y seguimiento a distancia.",
  body: lambda { |rel| <<~HTML },
    #{page_head(rel, "Pacientes internacionales", "Opérate en Bogotá o en Santo Domingo con un plan claro desde tu país: valoración por videollamada, estancia organizada y seguimiento cuando vuelves a casa.", [[nil, "Pacientes internacionales"]])}
    <section class="section">
      <div class="wrap">
        <ol class="steps steps--intl">
          <li class="reveal"><h3>Valoración por videollamada</h3><p>Antes de viajar, el doctor revisa tu caso, tus fotos y tu historia clínica y te explica qué se puede lograr.</p></li>
          <li class="reveal"><h3>Plan y fechas por escrito</h3><p>Procedimiento, ciudad (Bogotá o Santo Domingo), fecha de cirugía, exámenes previos y costos.</p></li>
          <li class="reveal"><h3>Estancia de 10 a 14 días</h3><p>Te orientamos con hospedaje y transporte para que tu recuperación inicial sea tranquila.</p></li>
          <li class="reveal"><h3>Seguimiento a distancia</h3><p>Controles por videollamada y línea directa de WhatsApp durante el primer año.</p></li>
        </ol>
        #{pend("PENDIENTE: confirmar con el doctor qué incluye exactamente el apoyo con hospedaje y transporte (convenios, nombres) para no prometer de más.")}
      </div>
    </section>
    <section class="section section--paper">
      <div class="wrap split">
        <div class="split__text reveal">
          <h2>¿Bogotá o Santo Domingo?</h2>
          <p>Elige la ciudad que te quede más cómoda por vuelos, fechas o familia. En las dos el doctor hace tu valoración, tu cirugía y tus controles.</p>
          #{checks(["Desde el Caribe, Puerto Rico y la costa este de EE. UU., Santo Domingo suele quedar más cerca", "Desde Centro y Sudamérica, Europa y el resto de EE. UU., Bogotá tiene muchas conexiones", "La primera valoración siempre puede ser por videollamada"])}
        </div>
        <div class="split__text reveal">
          #{sedes_html(rel)}
        </div>
      </div>
    </section>
    <section class="section">
      <div class="wrap faq-wrap">
        <div class="head reveal"><h2>Preguntas de pacientes internacionales</h2></div>
        <div class="faq">#{faq_html(INTL_FAQ)}</div>
      </div>
    </section>
    #{cta_band("Empieza con una videollamada", "Escríbenos desde tu país y agendamos tu valoración virtual con el Dr. Zerpa.")}
  HTML
}

# ================================================================ EL DOCTOR
PAGES["dr-pedro-zerpa/"] = {
  title: "Dr. Pedro Zerpa | Cirujano plástico especialista en lifting facial",
  desc: "Conoce al Dr. Pedro Zerpa, \"El Cirujano De America\": cirujano plástico especialista en lifting facial con más de 2.000 pacientes. Bogotá y Santo Domingo.",
  body: lambda { |rel| <<~HTML },
    #{page_head(rel, "Dr. Pedro Zerpa", "Cirujano plástico especialista en lifting facial. Más de 2.000 pacientes en Bogotá y Santo Domingo.", [[nil, "El doctor"]])}
    <section class="section">
      <div class="wrap split">
        <figure class="split__media reveal">
          <img src="#{rel}assets/img/dr-editorial.jpg" alt="Dr. Pedro Zerpa, cirujano plástico" width="1200" height="1800" loading="lazy">
        </figure>
        <div class="split__text reveal">
          <h2>No se trata de cambiarte. Se trata de recuperar tu esencia.</h2>
          <p>El Dr. Pedro Zerpa es cirujano plástico y miembro de la Sociedad Venezolana de Cirugía Plástica. Su especialidad es el lifting facial y el rejuvenecimiento del rostro, y también realiza rinoplastia, cirugía mamaria, contorno corporal y ginecomastia.</p>
          <p>Más de 2.000 pacientes han pasado por su consulta, y cerca de 370 mil personas siguen su trabajo en Instagram, donde lo conocen como "El Cirujano De America". Opera en Bogotá, Colombia, y en Santo Domingo, República Dominicana.</p>
          <p>Trabaja con un criterio honesto: cirugía segura y responsable, resultados naturales y confidencialidad total. Si la cirugía no es lo que necesitas, te lo dice.</p>
          #{pend("PENDIENTE: universidad de medicina, especialización en cirugía plástica, fellowships, registro médico en Colombia (ReTHUS) y exequátur o registro en República Dominicana, años de experiencia (15+ o 22+) y apariciones en prensa (destacada \"Prensa\").")}
          #{wa_btn("Agendar valoración", "btn btn--dark", MSG[:general], "doctor")}
        </div>
      </div>
    </section>
    #{cta_band}
  HTML
}

# ================================================================ PREGUNTAS
ALL_FAQ = LIFTING_FAQ + FAQ_GENERAL.reject { |q, _| q.start_with?("¿En qué ciudades") }
PAGE_LD["preguntas-frecuentes/"] << faq_ld(ALL_FAQ)
PAGES["preguntas-frecuentes/"] = {
  title: "Preguntas frecuentes sobre lifting facial y cirugía plástica | Dr. Zerpa",
  desc: "Respuestas sobre lifting facial, recuperación, costos, resultados y cirugía en Bogotá y Santo Domingo con el Dr. Pedro Zerpa.",
  body: lambda { |rel| <<~HTML },
    #{page_head(rel, "Preguntas frecuentes", "Lo que más nos preguntan antes de una valoración. Si tu duda no está aquí, escríbenos por WhatsApp.", [[nil, "Preguntas frecuentes"]])}
    <section class="section">
      <div class="wrap faq-wrap faq-wrap--solo">
        <h2 class="faq__group">Lifting facial</h2>
        <div class="faq">#{faq_html(LIFTING_FAQ)}</div>
        <h2 class="faq__group">Cirugía, viaje y recuperación</h2>
        <div class="faq">#{faq_html(FAQ_GENERAL.reject { |q, _| q.start_with?("¿En qué ciudades") })}</div>
      </div>
    </section>
    #{cta_band}
  HTML
}

# ================================================================ CONTACTO
PAGES["contacto/"] = {
  title: "Contacto y valoración | Dr. Pedro Zerpa · Bogotá y Santo Domingo",
  desc: "Agenda tu valoración con el Dr. Pedro Zerpa en Bogotá o Santo Domingo. WhatsApp #{WA_TXT}. Respuesta en menos de 24 horas.",
  body: lambda { |rel| <<~HTML },
    #{page_head(rel, "Agenda tu valoración", "Llena estos datos y se abre WhatsApp con tu mensaje listo. Te respondemos en menos de 24 horas.", [[nil, "Contacto"]])}
    <section class="section">
      <div class="wrap split split--form">
        <form class="form reveal" id="form-valoracion" novalidate data-politica="#{rel}politica-de-datos/">
          <div class="hp" aria-hidden="true"><label>No llenar <input type="text" name="empresa" tabindex="-1" autocomplete="off"></label></div>
          <div class="field">
            <label for="f-nombre">Nombre</label>
            <input id="f-nombre" name="nombre" type="text" autocomplete="name" required maxlength="80">
            <p class="field__err" hidden>Escribe tu nombre.</p>
          </div>
          <div class="field">
            <label for="f-pais">País o ciudad donde vives</label>
            <input id="f-pais" name="pais" type="text" autocomplete="country-name" required maxlength="80">
            <p class="field__err" hidden>Cuéntanos desde dónde nos escribes.</p>
          </div>
          <fieldset class="field">
            <legend>¿Dónde prefieres operarte?</legend>
            <div class="choice">
              <label><input type="radio" name="sede" value="Bogotá" checked> Bogotá</label>
              <label><input type="radio" name="sede" value="Santo Domingo"> Santo Domingo</label>
              <label><input type="radio" name="sede" value="Aún no lo sé"> Aún no lo sé</label>
            </div>
          </fieldset>
          <div class="field">
            <label for="f-proc">Procedimiento de interés</label>
            <select id="f-proc" name="procedimiento">
              <option>Lifting facial</option>
              #{PROCEDURES.map { |p| "<option>#{p[:name]}</option>" }.join}
              <option>Aún no lo sé, quiero orientación</option>
            </select>
          </div>
          <label class="consent">
            <input type="checkbox" name="autorizo" required>
            <span>Autorizo al Dr. Pedro Zerpa a tratar mis datos personales para responder mi solicitud y gestionar mi valoración, según su <a href="#{rel}politica-de-datos/">Política de tratamiento de datos</a>.</span>
          </label>
          <p class="field__err consent__err" hidden>Para enviar, acepta el tratamiento de tus datos.</p>
          <button class="btn btn--dark btn--block" type="submit">#{WA_ICON}<span>Continuar en WhatsApp</span></button>
          <p class="form__note">No guardamos estos datos en la web: solo arman tu mensaje de WhatsApp. No escribas aquí información sobre tu salud; la hablamos en la valoración.</p>
        </form>
        <div class="split__text reveal">
          <h2>Otros canales</h2>
          <ul class="contact-list">
            <li><span>WhatsApp y teléfono</span><a href="#{h(wa_url)}" target="_blank" rel="noopener" data-wa="contacto">#{WA_TXT}</a></li>
            <li><span>Correo</span><a href="mailto:#{EMAIL}">#{EMAIL}</a></li>
            <li><span>Bogotá, Colombia</span>#{PIN} #{SEDE_BOG}</li>
            <li><span>Santo Domingo, República Dominicana</span>#{PIN} Pregunta por la clínica y las próximas fechas</li>
            <li><span>Instagram</span><a href="#{IG}" target="_blank" rel="noopener">@doctorzerpa</a></li>
          </ul>
          #{pend("PENDIENTE: horario de atención, dirección exacta en Bogotá y clínica en Santo Domingo.")}
        </div>
      </div>
    </section>
  HTML
}

# ================================================================ POLÍTICA DE DATOS
PAGES["politica-de-datos/"] = {
  title: "Política de tratamiento de datos personales | Dr. Pedro Zerpa",
  desc: "Política de tratamiento de datos personales del sitio del Dr. Pedro Zerpa, cirujano plástico en Bogotá y Santo Domingo.",
  body: lambda { |rel| <<~HTML },
    #{page_head(rel, "Política de tratamiento de datos personales", "Cómo usamos los datos que nos das en este sitio y cómo puedes ejercer tus derechos.", [[nil, "Política de datos"]])}
    <section class="section">
      <div class="wrap prose prose--legal">
        #{pend("PENDIENTE: nombre legal completo, cédula o NIT y dirección exacta del responsable, y fecha de publicación. Texto base para revisión de un abogado; si se recogen datos de pacientes en República Dominicana, revisar también la Ley 172-13.")}
        <h2>1. Responsable</h2>
        <p>#{h(LEGAL_NAME)}#{legal_id(", identificado con ")}, con domicilio en #{h(LEGAL_ADDR)}. Correo: #{EMAIL}. Teléfono: #{WA_TXT}.</p>
        <h2>2. Qué datos recogemos</h2>
        <p>A través de este sitio web recogemos los datos que tú nos das en el formulario de valoración: nombre, país o ciudad, sede preferida y procedimiento de interés. Ese formulario no guarda los datos en la web: arma un mensaje que tú mismo envías por WhatsApp. Lo que nos escribas por WhatsApp o correo se trata según esta política. Si aceptas las cookies de analítica, también recogemos datos de navegación seudónimos (páginas visitadas, tipo de dispositivo, ciudad aproximada) mediante Google Analytics.</p>
        <p>Si en la conversación decides contarnos información sobre tu salud, ese es un dato sensible: darlo es opcional y solo lo usamos para preparar tu valoración, con tu autorización expresa.</p>
        <h2>3. Para qué los usamos</h2>
        <ul>
          <li>Responder tus mensajes y solicitudes.</li>
          <li>Gestionar tu valoración y tus citas: confirmarlas, recordártelas o reprogramarlas.</li>
          <li>Medir cómo se usa el sitio para mejorarlo (solo si aceptas las cookies de analítica).</li>
        </ul>
        <p>No vendemos ni cedemos tus datos a terceros. Los compartimos solo con los proveedores que nos ayudan a operar el sitio (hosting, WhatsApp y Google Analytics), y solo para esos fines.</p>
        <h2>4. Tus derechos</h2>
        <p>Como titular de los datos puedes: conocer, actualizar y corregir tus datos; pedir prueba de la autorización que nos diste; ser informado sobre el uso que les damos; revocar la autorización o pedir que borremos tus datos cuando no exista un deber legal o contractual de conservarlos; y presentar quejas ante la Superintendencia de Industria y Comercio (SIC).</p>
        <h2>5. Cómo ejercerlos</h2>
        <p>Escríbenos a #{EMAIL} indicando tu nombre, tu solicitud y un dato de contacto. Las consultas se responden en máximo diez (10) días hábiles y los reclamos en máximo quince (15) días hábiles, según la Ley 1581 de 2012.</p>
        <h2>6. Cookies</h2>
        <p>Usamos cookies técnicas, necesarias para que el sitio funcione, y, solo si las aceptas, cookies de analítica de Google Analytics. Puedes aceptarlas, rechazarlas o cambiar tu elección en cualquier momento desde "Configurar cookies", al final de cada página.</p>
        <h2>7. Cuánto tiempo los guardamos</h2>
        <p>Los datos de contacto y citas se conservan hasta 12 meses después de la última atención, salvo que la ley exija guardarlos más tiempo (por ejemplo, la historia clínica). Luego se borran.</p>
        <h2>8. Vigencia</h2>
        <p>Esta política rige desde la fecha de publicación del sitio.</p>
      </div>
    </section>
  HTML
}

# ================================================================ ESCRIBIR
FileUtils.rm_rf(OUT)
FileUtils.mkdir_p(OUT)
FileUtils.cp_r(File.join(SRC, "assets"), OUT)

PAGES.each do |path, pg|
  dir = File.join(OUT, path)
  FileUtils.mkdir_p(dir)
  File.write(File.join(dir, "index.html"), layout(path, pg[:title], pg[:desc], pg[:body]))
end

# 404
not_found = lambda { |rel| <<~HTML }
  <section class="phead phead--404">
    <div class="wrap">
      <h1>Esta página no existe</h1>
      <p class="lead">Puede que el enlace haya cambiado. Vuelve al inicio o escríbenos por WhatsApp.</p>
      <div class="btn-row">
        <a class="btn btn--gold" href="#{BASE}">Volver al inicio</a>
        #{wa_btn("Escribir por WhatsApp", "btn btn--ghost-light", MSG[:general], "404")}
      </div>
    </div>
  </section>
HTML
File.write(File.join(OUT, "404.html"), layout("", "Página no encontrada | Dr. Pedro Zerpa", "La página que buscas no existe.", not_found, noindex: true, abs: true).sub(%(<link rel="canonical" href="#{SITE}/">), ""))

# robots y sitemap
File.write(File.join(OUT, "robots.txt"), "User-agent: *\nAllow: /\n\nSitemap: #{SITE}/sitemap.xml\n")
today = Time.now.strftime("%Y-%m-%d")
urls = PAGES.keys.map do |p|
  pri = p.empty? ? "1.0" : (p == "lifting-facial/" ? "0.9" : (p.start_with?("politica") ? "0.2" : "0.7"))
  "  <url><loc>#{SITE}/#{p}</loc><lastmod>#{today}</lastmod><priority>#{pri}</priority></url>"
end
File.write(File.join(OUT, "sitemap.xml"), %(<?xml version="1.0" encoding="UTF-8"?>\n<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">\n#{urls.join("\n")}\n</urlset>\n))

puts "Listo: #{PAGES.size} páginas + 404, robots.txt y sitemap.xml en #{OUT}"
