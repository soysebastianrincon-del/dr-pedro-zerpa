# encoding: utf-8
#
# Contenido ampliado de las páginas de servicio.
# Regla: información médica general y prudente ("suele", "según tu caso"), y datos del
# doctor solo cuando salen de sus canales (recuperación facial 2–3 semanas, rinoplastia
# 7–10 días y 6–12 meses, controles 24 h / 7 d / 21 d / 3 m / 6 m / 1 año, estancia 10–14 días).
# Lo que depende de su forma de trabajar va con pend: y aparece solo en el borrador.
#
# Formato de cada sección: [id, título, [bloques]]
#   "texto"                     → párrafo
#   { checks: [...] }           → lista con chulos
#   { defs: [[título, texto]] } → lista de definiciones (tipos, etapas)
#   { steps: [[título, texto]] }→ línea de tiempo numerada
#   { pend: "..." }             → nota interna (solo borrador)

CONTROLES = "Controles a las 24 horas, 7 días, 21 días, 3 meses, 6 meses y 1 año, con línea directa de WhatsApp durante toda la recuperación."

RIESGOS_INTRO = "Toda cirugía tiene riesgos, y conocerlos es parte de decidir bien. Se reducen con una valoración completa, una clínica habilitada, un equipo con experiencia y siguiendo las indicaciones del postoperatorio. En la valoración el doctor te explica los que aplican a tu caso y firmas un consentimiento informado."

SERVICES = {}

# ============================================================== LIFTING FACIAL
SERVICES["lifting-facial"] = {
  name: "Lifting facial",
  sections: [
    ["que-es", "Qué es el lifting facial", [
      "El lifting facial, también llamado ritidectomía o estiramiento facial, es la cirugía que corrige la flacidez del rostro y del cuello. Con los años, los tejidos que dan soporte a la cara se debilitan y descienden: las mejillas bajan, aparecen los surcos entre la nariz y la boca, la línea de la mandíbula se desdibuja y el cuello pierde definición.",
      "Un buen lifting no se limita a \"estirar la piel\". Trabaja las capas profundas que sostienen el rostro, las devuelve a su posición y retira solo la piel que sobra. Por eso el resultado se ve natural, la expresión se conserva y el efecto dura más que cuando solo se tensa la piel.",
      "Es la especialidad del Dr. Pedro Zerpa. Su criterio es que te veas descansada o descansado, como tú hace unos años, y no como otra persona.",
    ]],
    ["que-corrige", "Qué corrige y qué no", [
      "El lifting actúa sobre la flacidez y el descenso de los tejidos. Es la herramienta indicada para:",
      { checks: ["Mejillas caídas y pérdida de volumen en el tercio medio", "Surcos nasogenianos (de la nariz a la boca) y líneas de marioneta marcadas", "Papada lateral o \"descolgamiento\" en la línea de la mandíbula", "Flacidez de la piel del cuello y bandas verticales en el cuello", "Aspecto cansado que no mejora con descanso, rellenos ni tratamientos de piel"] },
      "Hay cosas que el lifting por sí solo no cambia: las arrugas finas y las manchas de la piel, las patas de gallo, los párpados caídos o con bolsas, y la textura de la piel. Esas se tratan con procedimientos complementarios (de piel o de párpados) que el doctor puede proponerte en el mismo plan si los necesitas.",
    ]],
    ["tipos", "Tipos de lifting facial", [
      "No todos los rostros necesitan la misma cirugía. Según el grado de flacidez y la zona que más te preocupa, el plan puede ser:",
      { defs: [
        ["Lifting facial completo", "Trabaja mejillas, línea de la mandíbula y cuello en una misma cirugía. Es el indicado cuando la flacidez compromete todo el tercio medio e inferior del rostro."],
        ["Mini lifting", "Una versión más limitada, con incisiones más cortas, para flacidez leve o inicial, sobre todo en la mandíbula. Su efecto es más discreto y su recuperación, más corta."],
        ["Lifting de cuello", "Se enfoca en la piel sobrante, la grasa y las bandas del cuello. Muchas veces se hace junto con el lifting facial para que rostro y cuello queden en armonía."],
        ["Rejuvenecimiento de tercio medio", "Reposiciona las mejillas y suaviza el surco nasogeniano y la ojera cuando el descenso está concentrado en esa zona."],
        ["Lifting de tercio superior", "Sube las cejas y suaviza la frente cuando lo que envejece es la mirada desde arriba."],
      ] },
      "En la valoración el doctor revisa tu rostro, te explica qué tipo de lifting conviene y por qué, y qué resultado es realista esperar.",
      { pend: "PENDIENTE: confirmar con el doctor la técnica que usa (plano profundo / deep plane, SMAS, ponytail lift u otra) y si hace mini lifting." },
    ]],
    ["tecnica", "La técnica se elige por tu anatomía, no por moda", [
      "En redes se habla del lifting de plano profundo (deep plane) como si fuera lo último, y de técnicas nuevas cada pocos meses. El Dr. Zerpa lo explica así: el plano profundo tiene décadas de historia, y ninguna técnica es la mejor para todos los rostros.",
      "Por eso no te ofrece \"la técnica de moda\". Primero evalúa tu anatomía: grosor y calidad de la piel, cuánto han descendido mejillas y cuello, tu estructura ósea. Después escucha lo que quieres lograr. Con eso elige el abordaje y te explica por qué.",
    ]],
    ["candidatos", "¿Eres candidata o candidato?", [
      "Suelen ser buenos candidatos quienes notan que su rostro se ve cansado aunque descansen, tienen flacidez real en mejillas, mandíbula o cuello, y buscan un cambio que se note sin que se vea \"operado\".",
      { checks: ["Flacidez visible en mejillas, mandíbula o cuello", "Bajaste mucho de peso (por dieta, cirugía bariátrica o medicamentos como Ozempic) y tu rostro perdió volumen y firmeza", "Buena salud general, o enfermedades crónicas bien controladas", "No fumar, o estar dispuesto a dejarlo antes y después de la cirugía", "Expectativas realistas: verse descansado y natural, no cambiar de rostro"] },
      "No hay una edad exacta para un lifting: depende de la calidad de tu piel y del grado de flacidez, no del número en tu documento. Y no es solo para mujeres: cada vez más hombres lo buscan para verse descansados sin que se note la cirugía. Si la cirugía todavía no es lo que necesitas, en la valoración te lo dicen con honestidad.",
    ]],
    ["combinar", "Rejuvenecimiento facial completo", [
      "Un rostro no envejece por partes. Cuando además de la flacidez hay mirada cansada o pérdida de volumen, el doctor puede proponerte un plan de rostro completo, en la misma cirugía o por etapas:",
      { checks: ["Lifting facial y de cuello, para mejillas, mandíbula y cuello", "Rejuvenecimiento ocular (blefaroplastia), para la mirada cansada o las bolsas", "Lifting de tercio superior, para cejas caídas y frente marcada", "Injerto de tu propia grasa en el rostro (lipotransferencia), para devolver volumen perdido"] },
      "Combinar procedimientos puede reducir el número de cirugías y de recuperaciones, pero no siempre es lo indicado. El doctor te dice qué tiene sentido hacer junto y qué conviene separar.",
      { pend: "PENDIENTE: confirmar si el doctor ofrece tratamientos de piel después de la cirugía (láser, peeling) para nombrarlos." },
    ]],
    ["valoracion", "Cómo es la valoración", [
      "La valoración es una consulta a fondo, presencial en Bogotá o en Santo Domingo, o por videollamada si vives en otro país. En ella:",
      { steps: [
        ["Escuchamos lo que quieres cambiar", "Qué te molesta al mirarte al espejo y qué esperas lograr."],
        ["Revisamos tu historia clínica", "Enfermedades, medicamentos, cirugías previas, hábitos como el cigarrillo."],
        ["El doctor examina tu rostro", "Calidad de piel, grado de flacidez, estructura ósea y simetría."],
        ["Recibes un plan por escrito", "Tipo de cirugía, si conviene combinarla con algo, fechas, ciudad, exámenes previos y costos."],
      ] },
    ]],
    ["preparacion", "Antes de la cirugía", [
      "Una buena preparación hace la recuperación más tranquila. Según tu caso, te pediremos:",
      { checks: ["Exámenes de laboratorio y, si aplica, valoración por otras especialidades", "Dejar de fumar varias semanas antes y después: el cigarrillo afecta la cicatrización de la piel", "Suspender medicamentos o suplementos que aumentan el sangrado, solo según la indicación del doctor", "Tener un acompañante el día de la cirugía y los primeros días", "Organizar tu agenda: unas 2 a 3 semanas antes de volver a eventos sociales"] },
    ]],
    ["cirugia", "El día de la cirugía", [
      "La cirugía se hace en una clínica, con anestesiólogo. El tipo de anestesia lo definen el doctor y el anestesiólogo según tu caso y los procedimientos que se hagan.",
      "Las incisiones se planean para que queden escondidas: por lo general siguen el contorno de la oreja y se pierden en el cuero cabelludo, y cuando se trabaja el cuello puede añadirse una pequeña incisión debajo del mentón. A través de ellas se reposicionan los tejidos profundos, se retira la piel sobrante y se cierra sin tensión.",
      "Al terminar se coloca un vendaje suave. Según el caso, puedes irte a casa el mismo día o pasar la noche en la clínica.",
    ]],
    ["recuperacion", "Recuperación, semana a semana", [
      { steps: [
        ["Primeros días", "Reposo con la cabeza elevada, inflamación y algunos morados normales. Molestia controlable con los medicamentos indicados. Control a las 24 horas."],
        ["Primera semana", "La inflamación empieza a bajar. Control a los 7 días, revisión de heridas y, según el caso, retiro de puntos."],
        ["Semanas 2 y 3", "La mayoría de pacientes retoma su vida social entre la segunda y la tercera semana. Control a los 21 días."],
        ["Meses 1 a 3", "Queda una inflamación leve que solo tú notas. El ejercicio se retoma de forma gradual cuando el doctor lo autoriza."],
        ["Meses 6 a 12", "El resultado se asienta y las cicatrices maduran hasta volverse muy discretas. Controles a los 6 meses y al año."],
      ] },
      CONTROLES,
    ]],
    ["resultados", "Resultados y cuánto duran", [
      "El cambio se empieza a ver cuando baja la inflamación, y se aprecia por completo entre los 6 y 12 meses. El objetivo es un rostro descansado y armónico, en el que se reconozca tu expresión.",
      "El lifting no detiene el envejecimiento: tu rostro seguirá cambiando con los años. Pero partirás de un punto más joven, y verte bien dura varios años, sobre todo si cuidas tu piel, te proteges del sol y no fumas. Los resultados varían en cada paciente.",
    ]],
    ["riesgos", "Riesgos posibles", [
      RIESGOS_INTRO,
      "En el lifting facial, los más conocidos son: hematoma (acumulación de sangre), inflamación prolongada, cambios temporales de sensibilidad en mejillas y orejas, cicatrices más visibles de lo esperado, asimetrías y, con poca frecuencia, lesión de ramas del nervio facial, que en la mayoría de los casos es temporal.",
    ]],
    ["ciudades", "Lifting facial en Bogotá o en Santo Domingo", [
      "El Dr. Zerpa opera en Bogotá, Colombia, y en Santo Domingo, República Dominicana. Puedes elegir la ciudad que te quede más cómoda por vuelos, fechas o familia.",
      "Si viajas para operarte, recomendamos una estancia de 10 a 14 días para hacer los primeros controles antes de volver a casa. El seguimiento continúa por videollamada.",
    ]],
  ],
  faq: [
    ["¿Qué es un lifting facial?", "Es una cirugía que reposiciona los tejidos del rostro y del cuello que han descendido con los años y retira el exceso de piel. El objetivo es un rostro descansado y natural, no tenso ni de \"operado\"."],
    ["¿Cómo sé si soy candidato o candidata?", "Se define en la valoración: el doctor revisa la calidad de tu piel, la flacidez de mejillas, mandíbula y cuello, tu salud general y lo que esperas. No todos los casos necesitan cirugía."],
    ["¿Desde qué edad se puede hacer un lifting?", "No hay una edad fija. Depende del grado de flacidez y de la calidad de la piel, no solo de los años. Hay personas de 45 con indicación de lifting y personas de 60 que todavía no lo necesitan."],
    ["¿Se notan las cicatrices?", "Las incisiones se planean para quedar escondidas alrededor de la oreja y en el cuero cabelludo. Con el tiempo maduran y se vuelven muy discretas, sobre todo si sigues las indicaciones de cuidado."],
    ["¿Duele la recuperación?", "Lo habitual es sentir tirantez, inflamación y molestia moderada los primeros días, que se controla con los medicamentos indicados. El dolor intenso no es lo esperado y debes avisarlo."],
    ["¿Cuánto dura la recuperación del lifting facial?", "La mayoría de pacientes retoma su vida social entre 2 y 3 semanas después de la cirugía. Los controles siguen a las 24 horas, 7 días, 21 días, 3 meses, 6 meses y 1 año."],
    ["¿Cuánto dura el resultado?", "Varios años. El envejecimiento continúa, pero partes de un punto más joven. Proteger la piel del sol, no fumar y mantener un peso estable ayudan a que dure más."],
    ["¿Mini lifting o lifting completo?", "El mini lifting sirve para flacidez leve, sobre todo en la mandíbula. Si la flacidez compromete mejillas y cuello, el lifting completo da un resultado más armónico y duradero. Se decide en la valoración."],
    ["¿Puedo hacerme el lifting en Santo Domingo o en Bogotá?", "Sí. El Dr. Zerpa opera en las dos ciudades. Al escribir por WhatsApp dinos en cuál prefieres operarte y te damos las fechas disponibles."],
    ["¿Cuánto cuesta un lifting facial?", "Depende de tu caso y de si se combina con otros procedimientos. El valor se entrega por escrito después de la valoración; por eso no damos rangos por WhatsApp."],
  ],
}

# ============================================================== REJUVENECIMIENTO OCULAR
# Fuente: publicación del doctor en Instagram (30 nov 2026) y su perfil de Doctoralia.
SERVICES["rejuvenecimiento-ocular"] = {
  name: "Rejuvenecimiento ocular",
  sections: [
    ["que-es-ocular", "Qué es el rejuvenecimiento ocular", [
      "La mirada es lo primero que se ve en un rostro y, muchas veces, lo primero que envejece. El rejuvenecimiento ocular no es una sola cirugía: es un plan para toda la zona de los ojos, que puede incluir los párpados de arriba, los de abajo, las bolsas, la ojera hundida y la transición entre el párpado y la mejilla.",
      "La cirugía central es la blefaroplastia. Según tu caso, se acompaña de otros gestos, como reposicionar o injertar grasa en la ojera, o de un lifting de cejas cuando lo que pesa sobre el párpado es la ceja caída.",
      { pend: "PENDIENTE: confirmar con el doctor qué incluye su rejuvenecimiento ocular además de la blefaroplastia (cantopexia, reposición de grasa, lipotransferencia en la ojera, otros)." },
    ]],
    ["que-es", "La blefaroplastia", [
      "La blefaroplastia es la cirugía de los párpados. Retira el exceso de piel del párpado superior y, cuando hace falta, corrige las bolsas del párpado inferior. Son dos de las razones más comunes por las que una mirada se ve cansada, triste o mayor de lo que eres.",
      "El criterio del Dr. Zerpa es el mismo que en el lifting: que tu mirada se vea más descansada y conserve su expresión natural. Nada de ojos \"redondos\" ni de mirada de sorpresa.",
    ]],
    ["que-corrige", "Qué corrige", [
      { checks: ["Piel sobrante en el párpado superior, que pesa o incluso tapa parte de la visión", "Bolsas debajo de los ojos", "Aspecto de cansancio que no mejora con descanso ni maquillaje"] },
      "La blefaroplastia no sube las cejas ni borra las patas de gallo o las ojeras por color de la piel. Si tu caso lo necesita, el doctor te dice qué otro procedimiento complementa mejor.",
    ]],
    ["tipos", "Tipos de blefaroplastia", [
      { defs: [
        ["Blefaroplastia superior", "Retira la piel sobrante del párpado de arriba. La cicatriz queda escondida en el pliegue natural del párpado."],
        ["Blefaroplastia inferior", "Corrige las bolsas del párpado de abajo. Según el caso, se hace por dentro del párpado o con una incisión justo debajo de las pestañas."],
        ["Superior e inferior", "Se trabajan los cuatro párpados en la misma cirugía."],
      ] },
      { pend: "PENDIENTE: confirmar con el doctor qué abordajes usa en la blefaroplastia inferior y si la hace con anestesia local o general." },
    ]],
    ["combinar", "Sola o junto a otros procedimientos", [
      "La blefaroplastia se puede hacer sola. Cuando la ceja está caída, se combina con el lifting de tercio superior; cuando la ojera se une a una mejilla descendida, con el rejuvenecimiento de tercio medio; y cuando además hay flacidez en mejillas y cuello, con el lifting facial. Una mirada fresca en un rostro todavía caído, o al revés, se nota.",
    ]],
    ["candidatos", "¿Eres candidata o candidato?", [
      { checks: ["Te dicen que te ves cansada o cansado aunque hayas dormido bien", "Tienes piel sobrante o bolsas en los párpados", "Buena salud general y sin enfermedades de los ojos sin controlar", "Expectativas realistas: una mirada descansada, no otra mirada"] },
      "Si tienes ojo seco, usas lentes de contacto o tuviste cirugía de ojos, coméntalo en la valoración.",
    ]],
    ["recuperacion", "Recuperación", [
      { steps: [
        ["Primeros días", "Inflamación y algunos morados alrededor de los ojos. Compresas frías y reposo con la cabeza elevada. Control a las 24 horas."],
        ["Primera semana", "Retiro de puntos según el caso. La mayoría vuelve a actividades tranquilas."],
        ["Semanas 2 y 3", "Los morados desaparecen y puedes retomar tu vida social. Gafas de sol para proteger la cicatriz."],
        ["Meses 3 a 6", "La cicatriz madura y queda muy discreta en el pliegue del párpado."],
      ] },
      CONTROLES,
    ]],
    ["riesgos", "Riesgos posibles", [
      RIESGOS_INTRO,
      "En la blefaroplastia, los más conocidos son: ojo seco o irritación temporal, dificultad temporal para cerrar los ojos por completo, asimetrías, cicatrices más visibles de lo esperado y, con poca frecuencia, cambios en la forma del párpado inferior.",
    ]],
  ],
  faq: [
    ["¿Se nota la cicatriz de la blefaroplastia?", "En el párpado superior queda escondida en el pliegue natural. En el inferior, según la técnica, va por dentro del párpado o justo debajo de las pestañas, donde se disimula."],
    ["¿Cuánto dura la recuperación?", "Los morados e inflamación suelen bajar en 2 a 3 semanas. El resultado final se aprecia cuando la cicatriz madura, entre los 3 y 6 meses."],
    ["¿Puedo hacerla junto con el lifting facial?", "Sí, y es frecuente. Se define en la valoración según tu rostro y tu salud."],
    ["¿Me la puedo hacer en Santo Domingo o en Bogotá?", "Sí. El Dr. Zerpa opera en las dos ciudades. Escríbenos por WhatsApp y te damos las fechas disponibles."],
    ["¿Cuánto cuesta una blefaroplastia?", "Depende de si se operan los párpados superiores, los inferiores o los cuatro, y de si se combina con otro procedimiento. El valor se entrega por escrito después de la valoración."],
  ],
}

# ============================================================== LIFTING DE CUELLO
# Contenido médico general. Lo específico del doctor (técnica, anestesia) queda como pendiente.
SERVICES["lifting-de-cuello"] = {
  name: "Lifting de cuello",
  sections: [
    ["que-es", "Qué es el lifting de cuello", [
      "El lifting de cuello, o cervicoplastia, es la cirugía que devuelve la definición al cuello y a la línea de la mandíbula. Corrige la piel sobrante, la grasa acumulada debajo del mentón y las bandas verticales que aparecen cuando el músculo del cuello (el platisma) se separa con los años.",
      "Es una de las zonas que más delata la edad, y una de las que menos mejora con cremas, rellenos o tratamientos de piel. Cuando la flacidez es real, la solución es quirúrgica.",
    ]],
    ["que-corrige", "Qué corrige", [
      { checks: ["Papada que no baja con dieta ni ejercicio", "Piel suelta en el cuello, el llamado \"cuello de pavo\"", "Bandas verticales marcadas en el cuello", "Ángulo entre el cuello y la mandíbula poco definido", "Descolgamiento en la línea de la mandíbula"] },
    ]],
    ["como-se-hace", "Cómo se hace", [
      { defs: [
        ["Retiro de grasa", "Se elimina la grasa que sobra debajo del mentón, con liposucción o de forma directa, según el caso."],
        ["Reparación del músculo (platismaplastia)", "Se unen y tensan los bordes del músculo del cuello para borrar las bandas y marcar el ángulo."],
        ["Retiro de piel", "La piel que sobra se redistribuye y se retira por incisiones escondidas detrás de las orejas y, a veces, una pequeña debajo del mentón."],
      ] },
      "No todos los cuellos necesitan los tres pasos. El doctor decide en la valoración qué necesita el tuyo.",
      { pend: "PENDIENTE: confirmar con el doctor la técnica que usa en el cuello y si lo hace con anestesia general o sedación." },
    ]],
    ["combinar", "Solo o junto al lifting facial", [
      "El cuello se puede operar solo cuando el rostro todavía está firme. Si las mejillas y la mandíbula también han descendido, lo habitual es hacerlo en la misma cirugía que el lifting facial, para que cara y cuello queden en armonía.",
    ]],
    ["candidatos", "¿Eres candidata o candidato?", [
      { checks: ["Te molesta la papada o la flacidez del cuello en fotos y de perfil", "Tu peso está estable", "Buena salud general, o enfermedades crónicas bien controladas", "No fumas, o puedes dejar de fumar antes y después de la cirugía"] },
    ]],
    ["recuperacion", "Recuperación", [
      { steps: [
        ["Primeros días", "Inflamación y sensación de tirantez. Prenda de compresión en el cuello y cabeza elevada al dormir. Control a las 24 horas."],
        ["Primera y segunda semana", "Retiro de puntos según el caso. La mayoría vuelve a actividades tranquilas."],
        ["Semanas 2 y 3", "Baja la mayor parte de la inflamación y puedes retomar tu vida social."],
        ["Meses 3 a 6", "El cuello termina de asentarse y las cicatrices maduran."],
      ] },
      CONTROLES,
    ]],
    ["riesgos", "Riesgos posibles", [
      RIESGOS_INTRO,
      "En el lifting de cuello, los más conocidos son: hematoma, inflamación prolongada, adormecimiento temporal de la piel, irregularidades del contorno, cicatrices más visibles de lo esperado y, con poca frecuencia, lesión temporal de un nervio que mueve el labio inferior.",
    ]],
  ],
  faq: [
    ["¿Se notan las cicatrices del lifting de cuello?", "Van escondidas detrás de las orejas y, cuando hace falta, en un pliegue debajo del mentón. Con el tiempo quedan muy discretas."],
    ["¿Puedo hacer solo el cuello, sin la cara?", "Sí, cuando el rostro todavía está firme. Si las mejillas y la mandíbula también bajaron, el doctor te recomendará hacerlo junto con el lifting facial para que el resultado sea armónico."],
    ["¿La liposucción de papada es lo mismo?", "No. La liposucción solo retira grasa. Si además hay piel suelta o bandas en el cuello, la liposucción sola no las corrige y puede incluso dejar la piel más floja."],
    ["¿Cuánto dura la recuperación?", "Para la vida social, entre 2 y 3 semanas. El resultado final se aprecia entre los 3 y 6 meses."],
    ["¿Cuánto cuesta un lifting de cuello?", "Depende de lo que necesite tu cuello y de si se combina con el lifting facial. El valor se entrega por escrito después de la valoración."],
  ],
}

# ============================================================== LIFTING DE TERCIO SUPERIOR
SERVICES["lifting-tercio-superior"] = {
  name: "Lifting de tercio superior",
  sections: [
    ["que-es", "Qué es el lifting de tercio superior", [
      "El tercio superior del rostro va de la línea del cabello hasta las cejas. Con los años, las cejas bajan, sobre todo en la cola, y la frente se llena de arrugas por el esfuerzo de levantarlas. El resultado es una mirada cansada, seria o triste, aunque no lo estés.",
      "El lifting de tercio superior, también llamado lifting frontal o de cejas, reposiciona las cejas y suaviza la frente para abrir la mirada.",
    ]],
    ["que-corrige", "Qué corrige", [
      { checks: ["Cejas caídas, sobre todo en la parte de afuera", "Piel que cae sobre el párpado de arriba por la ceja descendida", "Arrugas horizontales en la frente", "Ceño marcado entre las cejas", "Mirada cansada o seria que no mejora con toxina botulínica"] },
      "Muchas personas creen que necesitan una cirugía de párpados cuando en realidad lo que cae es la ceja. Distinguirlo es parte de la valoración.",
    ]],
    ["como-se-hace", "Cómo se hace", [
      { defs: [
        ["Endoscópico", "Con incisiones pequeñas escondidas dentro del cabello y una cámara, se liberan y elevan los tejidos de la frente y las cejas."],
        ["Temporal", "Se trabaja solo la cola de la ceja, con incisiones en la zona de la sien, cuando el descenso está concentrado ahí."],
        ["En la línea del cabello", "Se hace en el borde del cabello. Permite elevar las cejas sin alargar la frente, y en algunos casos combinarlo con una frontoreducción."],
      ] },
      "El objetivo es una ceja en su lugar, no una cara de sorpresa permanente.",
      { pend: "PENDIENTE: confirmar con el doctor qué técnicas de lifting de tercio superior realiza y con qué tipo de anestesia." },
    ]],
    ["combinar", "Junto a otros procedimientos", [
      "Se combina con frecuencia con la blefaroplastia superior, dentro de un rejuvenecimiento ocular, y con el lifting facial cuando se busca un rejuvenecimiento completo.",
    ]],
    ["candidatos", "¿Eres candidata o candidato?", [
      { checks: ["Tus cejas están más bajas que antes", "Te dicen que te ves cansada, cansado o bravo sin estarlo", "Buena salud general", "Expectativas realistas: una mirada descansada, no otra cara"] },
    ]],
    ["recuperacion", "Recuperación", [
      { steps: [
        ["Primeros días", "Inflamación en frente y párpados, a veces con morados que bajan hacia los ojos. Cabeza elevada al dormir. Control a las 24 horas."],
        ["Primera semana", "Retiro de puntos o grapas según la técnica. Puede haber adormecimiento en la frente y el cuero cabelludo."],
        ["Semanas 2 y 3", "Vuelves a tu vida social. El adormecimiento mejora poco a poco."],
        ["Meses 3 a 6", "Las cejas se asientan en su posición final."],
      ] },
      CONTROLES,
    ]],
    ["riesgos", "Riesgos posibles", [
      RIESGOS_INTRO,
      "En el lifting de tercio superior, los más conocidos son: adormecimiento o picazón temporal del cuero cabelludo, asimetría de cejas, caída temporal de cabello cerca de las incisiones, elevación mayor o menor a la esperada y, con poca frecuencia, debilidad temporal para levantar la ceja.",
    ]],
  ],
  faq: [
    ["¿Se notan las cicatrices?", "Según la técnica, van escondidas dentro del cabello, en la sien o en el borde del cabello, donde se disimulan."],
    ["¿Es lo mismo que la toxina botulínica?", "No. La toxina relaja el músculo y suaviza arrugas por unos meses. La cirugía reposiciona la ceja y el efecto dura años."],
    ["¿Necesito párpados o cejas?", "Depende de qué está cayendo. El doctor lo revisa en la valoración; a veces hace falta lo uno, lo otro o ambos."],
    ["¿Cuánto cuesta?", "Depende de la técnica y de si se combina con otros procedimientos. El valor se entrega por escrito después de la valoración."],
  ],
}

# ============================================================== REJUVENECIMIENTO DE TERCIO MEDIO
SERVICES["rejuvenecimiento-tercio-medio"] = {
  name: "Rejuvenecimiento de tercio medio",
  sections: [
    ["que-es", "Qué es el tercio medio", [
      "El tercio medio del rostro va de los párpados de abajo hasta la comisura de la boca: mejillas, pómulos, ojeras y surcos que bajan de la nariz a la boca. Es la zona que más volumen y soporte pierde con los años.",
      "Cuando las mejillas descienden, la ojera se marca, aparece un surco entre el párpado y la mejilla y el surco nasogeniano se hace más profundo. El rostro se ve cansado y \"aplanado\".",
    ]],
    ["que-corrige", "Qué corrige", [
      { checks: ["Mejillas y pómulos caídos o aplanados", "Surco nasogeniano profundo", "Ojera hundida y la línea que separa el párpado de la mejilla", "Pérdida de volumen después de bajar mucho de peso", "Aspecto cansado que los rellenos ya no corrigen bien"] },
    ]],
    ["como-se-hace", "Cómo se hace", [
      "El rejuvenecimiento de tercio medio combina dos cosas, según lo que necesite tu rostro:",
      { defs: [
        ["Reposicionar", "Volver a subir las mejillas a su lugar. Puede hacerse como un lifting de tercio medio o dentro de un lifting facial."],
        ["Devolver volumen", "Injertar tu propia grasa (lipotransferencia) en pómulos, ojeras y surcos, en lugar de llenar con rellenos."],
      ] },
      "Coherente con su criterio de \"más criterio, menos relleno\", el doctor prefiere reposicionar y usar tu propia grasa antes que sumar ácido hialurónico.",
      { pend: "PENDIENTE: confirmar con el doctor por qué vía hace el lifting de tercio medio (párpado inferior, sien, dentro del lifting facial) y cómo combina la lipotransferencia." },
    ]],
    ["combinar", "Junto a otros procedimientos", [
      "El tercio medio se une con la mirada y con la mandíbula, así que muchas veces se trabaja junto con el rejuvenecimiento ocular o el lifting facial. El plan se define en la valoración.",
    ]],
    ["candidatos", "¿Eres candidata o candidato?", [
      { checks: ["Tus mejillas han bajado o perdido volumen", "Te marcan la ojera y el surco aunque descanses", "Bajaste mucho de peso y tu rostro se ve más delgado y caído", "Buena salud general y peso estable"] },
    ]],
    ["recuperacion", "Recuperación", [
      { steps: [
        ["Primeros días", "Inflamación en mejillas y párpados de abajo, con algunos morados. Cabeza elevada al dormir. Control a las 24 horas."],
        ["Primera semana", "Retiro de puntos según el caso. Actividades tranquilas."],
        ["Semanas 2 y 3", "Baja la mayor parte de la inflamación. Si hubo injerto de grasa, parte del volumen inicial se reabsorbe; es normal."],
        ["Meses 3 a 6", "El volumen y la posición de las mejillas se estabilizan."],
      ] },
      CONTROLES,
    ]],
    ["riesgos", "Riesgos posibles", [
      RIESGOS_INTRO,
      "En el tercio medio, los más conocidos son: inflamación prolongada, asimetrías, irregularidades o pequeños bultos si se injerta grasa, reabsorción de parte de la grasa injertada y, cuando se trabaja por el párpado inferior, cambios temporales en la forma del párpado.",
    ]],
  ],
  faq: [
    ["¿Por qué no me ponen relleno y ya?", "Porque cuando la mejilla ha descendido, el relleno suma peso donde no hay soporte. El resultado puede verse inflado. Reposicionar y usar tu propia grasa da un resultado más natural y duradero."],
    ["¿La grasa injertada dura?", "La parte de la grasa que sobrevive a los primeros meses se queda. Por eso el volumen se evalúa a los 3 a 6 meses."],
    ["¿Se hace solo o con el lifting facial?", "Las dos cosas son posibles. Depende de si el descenso está concentrado en las mejillas o compromete también mandíbula y cuello."],
    ["¿Cuánto cuesta?", "Depende de la técnica y de si se combina con otros procedimientos. El valor se entrega por escrito después de la valoración."],
  ],
}

# ============================================================== FRONTORREDUCCIÓN
SERVICES["frontoreduccion"] = {
  name: "Frontoreducción",
  sections: [
    ["que-es", "Qué es la frontoreducción", [
      "La frontoreducción, también llamada reducción de frente o descenso de la línea del cabello, es la cirugía que acorta una frente alta. Se retira una franja de piel de la frente en el borde del cabello y se adelanta el cuero cabelludo, de modo que la línea del cabello queda más abajo.",
      "Una frente muy alta desequilibra las proporciones del rostro y hace que la cara se vea más larga. Bajarla, aunque sea uno o dos centímetros, cambia mucho la armonía.",
    ]],
    ["candidatos", "¿Eres candidata o candidato?", [
      { checks: ["Tu frente es alta por herencia, desde siempre", "Te peinas o usas fleco para disimularla", "Tu cabello es abundante y no tienes una caída progresiva", "Tu cuero cabelludo tiene buena elasticidad, algo que el doctor revisa en la valoración"] },
      "Si la frente se ha hecho más alta porque se te está cayendo el pelo, la opción no suele ser esta cirugía sino un tratamiento o un injerto capilar. Distinguirlo es parte de la valoración.",
    ]],
    ["como-se-hace", "Cómo se hace", [
      "La incisión se hace siguiendo el borde natural del cabello, de forma irregular, para que el pelo crezca a través de la cicatriz y la disimule. Luego se avanza el cuero cabelludo y se retira la piel sobrante de la frente.",
      "Cuánto se puede bajar depende de la elasticidad de tu cuero cabelludo. Por lo general, el descenso está entre uno y dos centímetros y medio en una sola cirugía.",
      "Cuando además las cejas están caídas, se puede combinar con un lifting de tercio superior por la misma incisión.",
      { pend: "PENDIENTE: confirmar con el doctor cuánto suele bajar la frente en sus pacientes, el tipo de anestesia y si combina con injerto capilar en las entradas." },
    ]],
    ["recuperacion", "Recuperación", [
      { steps: [
        ["Primeros días", "Inflamación en la frente que puede bajar hacia los ojos. Cabeza elevada al dormir. Control a las 24 horas."],
        ["Primera y segunda semana", "Retiro de puntos. Puedes lavarte el cabello según las indicaciones."],
        ["Semanas 2 y 3", "Vuelves a tu vida social. El cabello de alrededor puede peinarse para cubrir la cicatriz."],
        ["Meses 6 a 12", "La cicatriz madura y el pelo crece a través de ella, lo que la hace aún más discreta."],
      ] },
      CONTROLES,
    ]],
    ["riesgos", "Riesgos posibles", [
      RIESGOS_INTRO,
      "En la frontoreducción, los más conocidos son: cicatriz más visible de lo esperado, adormecimiento temporal del cuero cabelludo, caída temporal del cabello cerca de la incisión y, con poca frecuencia, un descenso menor al planeado.",
    ]],
  ],
  faq: [
    ["¿Se nota la cicatriz?", "Va en el borde del cabello y, con la técnica adecuada, el pelo crece a través de ella. Con los meses queda muy discreta."],
    ["¿Cuánto se puede bajar la frente?", "Depende de la elasticidad de tu cuero cabelludo. Por lo general, entre uno y dos centímetros y medio en una sola cirugía. El doctor lo mide en la valoración."],
    ["¿Sirve si se me está cayendo el pelo?", "Por lo general no. Si la caída es progresiva, la opción suele ser un tratamiento o un injerto capilar. El doctor te dice qué te conviene."],
    ["¿Cuánto cuesta?", "El valor se entrega por escrito después de la valoración."],
  ],
}

# ============================================================== CONTORNO CORPORAL
SERVICES["contorno-corporal"] = {
  name: "Contorno corporal",
  sections: [
    ["que-es", "Qué es la cirugía de contorno corporal", [
      "Es el conjunto de procedimientos que mejoran la forma y la proporción de tu figura: retirar grasa localizada que no cede con dieta ni ejercicio, tensar la piel y el abdomen después de embarazos o cambios de peso, y redistribuir el volumen para una silueta más armónica.",
      "No es un tratamiento para bajar de peso. Funciona mejor cuando estás cerca de tu peso ideal y lo mantienes estable.",
    ]],
    ["procedimientos", "Procedimientos que puede incluir", [
      "Según tu cuerpo y lo que quieres lograr, el plan puede incluir uno o varios de estos procedimientos:",
      { defs: [
        ["Lipoescultura o liposucción", "Retira grasa localizada de abdomen, cintura, espalda, brazos o muslos para definir el contorno."],
        ["Abdominoplastia", "Retira el exceso de piel y grasa del abdomen y, cuando hace falta, repara la separación de los músculos abdominales que dejan los embarazos."],
        ["Transferencia de grasa", "Usa la grasa retirada en una zona para dar volumen en otra, por ejemplo en los glúteos o las caderas."],
        ["Plan combinado (make over)", "Une varios procedimientos corporales, y a veces faciales o mamarios, en un plan de transformación completa."],
      ] },
      { pend: "PENDIENTE: confirmar con el doctor qué procedimientos exactos de contorno realiza (lipoescultura, abdominoplastia, transferencia glútea, braquioplastia, otros)." },
    ]],
    ["candidatos", "¿Eres candidata o candidato?", [
      { checks: ["Tienes grasa localizada que no cede con ejercicio ni alimentación", "Tienes piel o abdomen flácido después de embarazos o pérdida de peso", "Tu peso está estable y cerca de tu peso ideal", "Buena salud general y no fumas, o estás dispuesto a dejarlo", "Si piensas tener más embarazos, lo hablas antes con el doctor"] },
    ]],
    ["valoracion", "Cómo es la valoración", [
      { steps: [
        ["Tus objetivos", "Qué zonas te preocupan y qué figura buscas."],
        ["Historia clínica", "Enfermedades, medicamentos, embarazos, cirugías previas y antecedentes de trombosis."],
        ["Examen físico", "Distribución de la grasa, calidad de la piel, músculos abdominales y proporciones."],
        ["Plan por escrito", "Procedimientos, ciudad, fechas, exámenes previos, prendas de compresión y costos."],
      ] },
    ]],
    ["preparacion", "Antes de la cirugía", [
      { checks: ["Exámenes de laboratorio y valoraciones que el doctor indique", "Mantener tu peso estable las semanas previas", "Dejar de fumar antes y después de la cirugía", "Tener lista la prenda de compresión indicada", "Organizar quién te acompaña los primeros días"] },
    ]],
    ["recuperacion", "Recuperación", [
      { steps: [
        ["Primeros días", "Inflamación, morados y molestia controlable. Caminar pronto y con frecuencia ayuda a prevenir complicaciones. Control a las 24 horas."],
        ["Semanas 1 a 3", "Uso continuo de la prenda de compresión. Según el caso, drenajes linfáticos indicados por el doctor. Retorno gradual a actividades suaves."],
        ["Semanas 4 a 8", "La inflamación baja y la figura empieza a definirse. El ejercicio se retoma de forma progresiva con autorización."],
        ["Meses 3 a 6", "Se ve el contorno definitivo y las cicatrices siguen madurando."],
      ] },
      CONTROLES,
    ]],
    ["resultados", "Resultados", [
      "La grasa retirada no vuelve a aparecer en el mismo lugar, pero el cuerpo puede acumular grasa en otras zonas si el peso sube. Mantener una alimentación equilibrada y actividad física es lo que hace que el resultado dure. Los resultados varían en cada paciente.",
    ]],
    ["riesgos", "Riesgos posibles", [
      RIESGOS_INTRO,
      "En la cirugía de contorno, los más conocidos son: acumulación de líquido (seroma), irregularidades en la superficie de la piel, cambios de sensibilidad, problemas de cicatrización y trombosis, que se previene con caminar pronto, medias o medicamentos según la indicación del doctor.",
    ]],
  ],
  faq: [
    ["¿La lipoescultura sirve para bajar de peso?", "No. Sirve para definir el contorno retirando grasa localizada. Los mejores resultados se dan en personas cerca de su peso ideal."],
    ["¿Cuánto tiempo uso la faja o prenda de compresión?", "Depende del procedimiento; el doctor te indica el tiempo exacto. Suele usarse varias semanas de forma continua."],
    ["¿Puedo combinar varios procedimientos?", "Sí, cuando es seguro para ti. El doctor define qué se puede hacer en la misma cirugía y qué conviene hacer por etapas."],
    ["¿Cuándo puedo volver a hacer ejercicio?", "De forma progresiva, por lo general a partir de las semanas 4 a 6 y siempre con autorización del doctor."],
    ["¿Cuánto cuesta?", "Depende de los procedimientos que incluya tu plan. El valor se entrega por escrito después de la valoración."],
  ],
}

# ============================================================== CIRUGÍA MAMARIA
SERVICES["cirugia-mamaria"] = {
  name: "Cirugía mamaria",
  sections: [
    ["que-es", "Qué es la cirugía mamaria", [
      "La cirugía mamaria cambia el tamaño, la forma o la posición del busto para que quede en proporción con tu cuerpo. Puede dar volumen, levantar un busto caído, reducir uno que genera molestias o cambiar implantes antiguos.",
      "La decisión de tamaño y técnica se toma contigo, pensando en tu figura, tu estilo de vida y cómo quieres verte con y sin ropa.",
    ]],
    ["tipos", "Tipos de cirugía mamaria", [
      { defs: [
        ["Aumento mamario", "Da volumen y mejora la forma con implantes. Se elige el tamaño, el perfil y la ubicación del implante según tu cuerpo."],
        ["Levantamiento de busto (mastopexia)", "Sube el busto y la areola a su posición y retira la piel sobrante después de embarazos, lactancia o pérdida de peso. Puede combinarse con implantes."],
        ["Reducción mamaria", "Disminuye el tamaño de un busto grande que causa dolor de espalda, cuello u hombros, o dificulta hacer ejercicio."],
        ["Cambio o retiro de implantes", "Para reemplazar implantes antiguos, cambiar de tamaño o retirarlos."],
      ] },
      { pend: "PENDIENTE: confirmar con el doctor cuáles de estas cirugías realiza y qué tipo de implantes usa." },
    ]],
    ["candidatos", "¿Eres candidata?", [
      { checks: ["Quieres más volumen o una mejor forma del busto", "Notas caída del busto después de embarazos, lactancia o cambios de peso", "Tu busto grande te genera molestias físicas", "Tienes implantes antiguos que quieres cambiar o retirar", "Buena salud general, y no estás embarazada ni lactando"] },
    ]],
    ["valoracion", "Cómo es la valoración", [
      { steps: [
        ["Lo que quieres lograr", "Tamaño, forma y cómo quieres verte."],
        ["Historia clínica", "Antecedentes personales y familiares, embarazos, lactancia y estudios de mama recientes."],
        ["Examen y medidas", "Medidas del tórax y del busto, calidad de la piel y del tejido mamario."],
        ["Plan por escrito", "Técnica, tamaño sugerido, ciudad, fechas, exámenes previos y costos."],
      ] },
      "Según tu edad y antecedentes, el doctor puede pedirte una ecografía o mamografía antes de la cirugía.",
    ]],
    ["recuperacion", "Recuperación", [
      { steps: [
        ["Primeros días", "Tirantez e inflamación en el pecho, molestia controlable. Uso del brasier postquirúrgico. Control a las 24 horas."],
        ["Semanas 1 y 2", "Regreso a actividades tranquilas y, en muchos casos, al trabajo de oficina. No cargar peso ni levantar los brazos con esfuerzo."],
        ["Semanas 3 a 6", "Retorno gradual al ejercicio con autorización. Se mantiene el brasier indicado."],
        ["Meses 3 a 6", "Los implantes, si los hay, se acomodan y la forma se ve más natural. Las cicatrices siguen madurando."],
      ] },
      CONTROLES,
    ]],
    ["riesgos", "Riesgos posibles", [
      RIESGOS_INTRO,
      "En la cirugía mamaria, los más conocidos son: hematoma, infección, cambios de sensibilidad del pezón, asimetrías, cicatrices visibles y, cuando hay implantes, la contractura capsular (endurecimiento alrededor del implante) o la necesidad de cambiarlos con los años.",
    ]],
  ],
  faq: [
    ["¿Cómo se elige el tamaño del implante?", "Con medidas de tu tórax, la calidad de tu piel y lo que quieres lograr. En la valoración el doctor te orienta para que el resultado quede en proporción con tu cuerpo."],
    ["¿Podré lactar después de la cirugía?", "En muchos casos sí, pero depende de la técnica. Si piensas tener hijos, coméntalo en la valoración para elegir la mejor opción."],
    ["¿Los implantes duran toda la vida?", "No necesariamente. Pueden necesitar cambio con los años. Se recomienda hacer controles periódicos."],
    ["¿Puedo hacerme mamografías con implantes?", "Sí. Debes avisar al radiólogo que tienes implantes para que use la técnica adecuada."],
    ["¿Cuánto cuesta?", "Depende de la técnica y de si incluye implantes. El valor se entrega por escrito después de la valoración."],
  ],
}

# ============================================================== GINECOMASTIA
SERVICES["ginecomastia"] = {
  name: "Ginecomastia",
  sections: [
    ["que-es", "Qué es la ginecomastia", [
      "La ginecomastia es el aumento del tejido mamario en el hombre. Puede afectar uno o los dos lados y suele generar incomodidad con ciertas prendas, en la playa o en el gimnasio.",
      "Puede deberse a cambios hormonales, a algunos medicamentos o sustancias, o a una combinación de glándula y grasa. Cuando el volumen es solo grasa se habla de pseudoginecomastia, y se trata distinto.",
    ]],
    ["causas", "Por qué no baja con ejercicio", [
      "Si el volumen es por tejido glandular, el ejercicio y la dieta no lo eliminan: la glándula no se \"quema\" como la grasa. Por eso muchos hombres con buena forma física siguen notando volumen en el pecho.",
      "En la valoración el doctor revisa la causa. Si hay sospecha de un origen médico (hormonal o por medicamentos), puede pedir exámenes o una valoración por otra especialidad antes de operar.",
    ]],
    ["tecnica", "Cómo se corrige", [
      "Según el caso, la cirugía combina liposucción para retirar la grasa y resección de la glándula a través de una pequeña incisión, por lo general en el borde inferior de la areola, donde la cicatriz queda muy discreta. En los casos con mucha piel sobrante puede ser necesario retirar piel.",
      "El objetivo es un pecho más plano, definido y masculino.",
    ]],
    ["candidatos", "¿Eres candidato?", [
      { checks: ["Tienes volumen en el pecho que no baja con ejercicio ni dieta", "Evitas ciertas prendas o quitarte la camiseta", "Tu peso está estable", "Se descartaron causas médicas que deban tratarse primero", "En adolescentes, suele esperarse a que termine el desarrollo, porque a veces desaparece solo"] },
    ]],
    ["recuperacion", "Recuperación", [
      { steps: [
        ["Primeros días", "Inflamación y molestia leve a moderada. Uso continuo del chaleco de compresión. Control a las 24 horas."],
        ["Semana 1 y 2", "Regreso a actividades tranquilas y al trabajo de oficina en pocos días, según el caso."],
        ["Semanas 3 a 6", "Retorno gradual al ejercicio; el de pecho y brazos, al final y con autorización."],
        ["Meses 3 a 6", "El pecho termina de definirse y la cicatriz madura."],
      ] },
      CONTROLES,
    ]],
    ["riesgos", "Riesgos posibles", [
      RIESGOS_INTRO,
      "En la cirugía de ginecomastia, los más conocidos son: acumulación de líquido (seroma), hematoma, irregularidades del contorno, cambios de sensibilidad del pezón y asimetrías.",
    ]],
  ],
  faq: [
    ["¿La ginecomastia vuelve a aparecer?", "La glándula retirada no vuelve a crecer, pero si la causa (hormonal, medicamentos o sustancias) sigue presente, el tejido restante podría aumentar. Por eso se revisa la causa antes de operar."],
    ["¿Se nota la cicatriz?", "Por lo general se hace en el borde de la areola, donde el cambio de color la disimula y queda muy discreta."],
    ["¿Cuándo puedo volver al gimnasio?", "De forma gradual desde la tercera semana, dejando para el final los ejercicios de pecho y brazos, siempre con autorización del doctor."],
    ["¿Cuánto cuesta?", "Depende del grado de ginecomastia y de la técnica. El valor se entrega por escrito después de la valoración."],
  ],
}
