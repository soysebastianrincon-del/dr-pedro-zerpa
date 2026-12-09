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
        ["Lifting de tercio medio", "Reposiciona las mejillas y suaviza el surco nasogeniano cuando el descenso está concentrado en esa zona."],
      ] },
      "En la valoración el doctor revisa tu rostro, te explica qué tipo de lifting conviene y por qué, y qué resultado es realista esperar.",
      { pend: "PENDIENTE: confirmar con el doctor la técnica que usa (plano profundo / deep plane, SMAS u otra) y cuáles de estas variantes realiza, para nombrarlas tal cual." },
    ]],
    ["candidatos", "¿Eres candidata o candidato?", [
      "Suelen ser buenos candidatos quienes notan que su rostro se ve cansado aunque descansen, tienen flacidez real en mejillas, mandíbula o cuello, y buscan un cambio que se note sin que se vea \"operado\".",
      { checks: ["Flacidez visible en mejillas, mandíbula o cuello", "Buena salud general, o enfermedades crónicas bien controladas", "No fumar, o estar dispuesto a dejarlo antes y después de la cirugía", "Expectativas realistas: verse descansado y natural, no cambiar de rostro"] },
      "No hay una edad exacta para un lifting: depende de la calidad de tu piel y del grado de flacidez, no del número en tu documento. Si la cirugía todavía no es lo que necesitas, en la valoración te lo dicen con honestidad.",
    ]],
    ["combinar", "Procedimientos que se pueden combinar", [
      "Para un rejuvenecimiento completo, el lifting a veces se acompaña de otros procedimientos en la misma cirugía o en un plan por etapas:",
      { checks: ["Cirugía de párpados (blefaroplastia), para la mirada cansada o las bolsas", "Injerto de grasa en el rostro (lipotransferencia), para devolver volumen perdido", "Rinoplastia, cuando también quieres armonizar la nariz", "Tratamientos de piel después de la cirugía, para mejorar textura y manchas"] },
      "Combinar procedimientos puede reducir el número de cirugías y de recuperaciones, pero no siempre es lo indicado. El doctor te dice qué tiene sentido hacer junto y qué conviene separar.",
      { pend: "PENDIENTE: confirmar cuáles de estos procedimientos realiza el doctor (blefaroplastia, lipotransferencia facial, tratamientos de piel)." },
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

# ============================================================== RINOPLASTIA
SERVICES["rinoplastia"] = {
  name: "Rinoplastia",
  sections: [
    ["que-es", "Qué es la rinoplastia", [
      "La rinoplastia es la cirugía que cambia la forma de la nariz para que quede en armonía con el resto del rostro. Puede reducir o aumentar su tamaño, quitar la giba del dorso, afinar o levantar la punta, estrechar las fosas nasales o corregir una desviación.",
      "Cuando además hay problemas para respirar por la nariz, por ejemplo por un tabique desviado, se corrigen en la misma cirugía. A eso se le llama rinoplastia funcional o rinoseptoplastia.",
      "El objetivo no es una \"nariz de catálogo\", sino una nariz que se vea como si siempre hubiera sido tuya.",
    ]],
    ["que-cambia", "Qué se puede cambiar", [
      { checks: ["La giba o \"joroba\" del dorso nasal", "Una punta caída, ancha o poco definida", "El ancho de la nariz o de las fosas nasales", "El ángulo entre la nariz y el labio", "Una nariz desviada o asimétrica, por nacimiento o por un golpe", "La respiración, cuando el tabique o los cornetes la obstruyen"] },
    ]],
    ["tipos", "Tipos de rinoplastia", [
      { defs: [
        ["Rinoplastia estética", "Cambia la forma y el tamaño de la nariz para mejorar su proporción con el rostro."],
        ["Rinoplastia funcional (rinoseptoplastia)", "Corrige la forma y, en la misma cirugía, el tabique u otras causas de obstrucción para respirar mejor."],
        ["Rinoplastia abierta o cerrada", "Son dos formas de acceder a la estructura de la nariz. En la cerrada todas las incisiones van por dentro; en la abierta se añade una pequeña incisión en la columela (entre las fosas nasales) que casi no se nota. El doctor elige según lo que haya que corregir."],
        ["Rinoplastia secundaria", "Es la que se hace para corregir el resultado de una rinoplastia anterior. Suele ser más compleja y requiere una valoración cuidadosa."],
      ] },
      { pend: "PENDIENTE: confirmar con el doctor qué abordaje usa con más frecuencia y si realiza rinoplastias secundarias." },
    ]],
    ["candidatos", "¿Eres candidata o candidato?", [
      { checks: ["Quieres cambiar la forma o el tamaño de tu nariz", "Tienes dificultad para respirar por la nariz", "Tu rostro ya terminó de crecer (por lo general, después de la adolescencia)", "Buena salud general y expectativas realistas"] },
      "En la valoración el doctor analiza tu nariz en relación con todo tu rostro: frente, ojos, labios y mentón. A veces un pequeño ajuste en otra zona equilibra mejor el perfil que un cambio grande en la nariz.",
    ]],
    ["valoracion", "Cómo es la valoración", [
      { steps: [
        ["Lo que te molesta y lo que esperas", "Qué te gustaría cambiar y cómo respiras hoy."],
        ["Examen de la nariz por fuera y por dentro", "Forma, piel, cartílagos, tabique y vía aérea."],
        ["Análisis de tu perfil", "Proporción con el resto del rostro, de frente y de perfil."],
        ["Plan por escrito", "Qué se hará, en qué ciudad, fechas, exámenes previos y costos."],
      ] },
    ]],
    ["cirugia", "El día de la cirugía", [
      "La rinoplastia se hace en clínica y con anestesiólogo. Al terminar, la nariz queda protegida con una férula externa, que suele llevarse alrededor de una semana. Según el caso, puede colocarse algún soporte interno los primeros días.",
      "En la mayoría de los casos te vas a casa el mismo día, con indicaciones por escrito.",
    ]],
    ["recuperacion", "Recuperación", [
      { steps: [
        ["Primeros días", "Inflamación y algunos morados alrededor de los ojos, congestión nasal. Reposo con la cabeza elevada. Control a las 24 horas."],
        ["Días 7 a 10", "Reposo activo de 7 a 10 días. Se retira la férula y puedes volver a actividades tranquilas y, en muchos casos, al trabajo."],
        ["Semanas 2 a 6", "Los morados desaparecen. Se evita el ejercicio fuerte, los golpes y usar gafas pesadas hasta que el doctor lo autorice."],
        ["Meses 6 a 12", "La inflamación de la punta baja poco a poco. El resultado se considera estable entre los 6 y 12 meses."],
      ] },
      CONTROLES,
    ]],
    ["riesgos", "Riesgos posibles", [
      RIESGOS_INTRO,
      "En la rinoplastia, los más conocidos son: sangrado, inflamación prolongada de la punta, pequeñas asimetrías, cambios temporales de sensibilidad, dificultad para respirar mientras baja la inflamación y, en algunos casos, la necesidad de un retoque.",
    ]],
  ],
  faq: [
    ["¿La rinoplastia mejora la respiración?", "Si hay una causa de obstrucción como el tabique desviado, se puede corregir en la misma cirugía (rinoseptoplastia). En la valoración se revisa cómo respiras."],
    ["¿Cuánto dura la recuperación de la rinoplastia?", "Reposo activo de 7 a 10 días. La mayor parte de la inflamación baja en las primeras semanas, y el resultado se considera estable entre los 6 y 12 meses."],
    ["¿Me van a quedar cicatrices?", "En la rinoplastia cerrada las incisiones van por dentro de la nariz. En la abierta queda una pequeña cicatriz en la columela que, con el tiempo, casi no se nota."],
    ["¿Desde qué edad se puede hacer?", "Cuando el rostro terminó de crecer, por lo general después de la adolescencia. En menores de edad se valora cada caso con sus padres o acudientes."],
    ["¿Se ve natural?", "Ese es el objetivo: una nariz en armonía con tu rostro, que respete tus rasgos y tu origen. Los resultados varían en cada paciente."],
    ["¿Cuánto cuesta una rinoplastia?", "El valor depende de lo que haya que corregir y se entrega por escrito después de la valoración."],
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
