# encoding: utf-8
# Textos de procedimientos y preguntas. Lo que no salió de los canales del doctor
# está marcado con pendiente: true o con provisional() en build.rb.

LIFTING_FAQ = [
  ["¿Qué es un lifting facial?",
   "Es una cirugía que reposiciona los tejidos del rostro y del cuello que han descendido con los años y retira el exceso de piel. El objetivo es un rostro descansado y natural, no tenso ni de 'operado'."],
  ["¿Cómo sé si soy candidato o candidata para un lifting facial?",
   "La candidatura se define en la valoración: el doctor revisa la calidad de tu piel, la flacidez de mejillas, mandíbula y cuello, tu salud general y lo que esperas. No todos los casos necesitan cirugía; a veces otro procedimiento da mejor resultado."],
  ["¿Cuánto dura la recuperación del lifting facial?",
   "La mayoría de pacientes retoma su vida social entre 2 y 3 semanas después de la cirugía. Los controles siguen a las 24 horas, 7 días, 21 días, 3 meses, 6 meses y 1 año."],
  ["¿El resultado se ve natural?",
   "Ese es el criterio de trabajo del Dr. Zerpa: que te veas descansada o descansado, sin parecer operado. Se respeta tu expresión y tus rasgos."],
  ["¿Puedo hacerme el lifting facial en Santo Domingo o en Bogotá?",
   "Sí. El Dr. Zerpa opera en Bogotá, Colombia, y en Santo Domingo, República Dominicana. Al escribir por WhatsApp dinos en qué ciudad prefieres operarte y te damos las fechas disponibles."],
  ["¿Cuánto cuesta un lifting facial?",
   "El valor depende de tu caso y de si se combina con otros procedimientos. Se entrega por escrito después de la valoración; por eso no damos rangos por WhatsApp."],
]

FAQ_GENERAL = [
  ["¿Cómo sé si soy candidato para una cirugía?",
   "Se define en la valoración médica: revisamos tu historia clínica, tu salud general y lo que esperas lograr. Si la cirugía no es la mejor opción para ti, te lo decimos."],
  ["¿Cuánto cuesta una valoración?",
   "El valor de la valoración se confirma al agendar. Los costos quirúrgicos se entregan por escrito después de la valoración; no damos rangos por WhatsApp."],
  ["¿Puedo operarme si vivo fuera del país?",
   "Sí. Hacemos una primera valoración por videollamada, te ayudamos a organizar la estancia y hacemos seguimiento a distancia cuando regresas a casa."],
  ["¿En qué ciudades opera el Dr. Zerpa?",
   "En Bogotá, Colombia, y en Santo Domingo, República Dominicana. Escríbenos por WhatsApp y te contamos las próximas fechas en cada ciudad."],
  ["¿Cuánto tiempo es la recuperación?",
   "Depende del procedimiento. En cirugía facial, entre 2 y 3 semanas para volver a la vida social. En rinoplastia, 7 a 10 días de reposo activo, con un resultado estable entre los 6 y 12 meses."],
  ["¿Cuánto tiempo debo quedarme si viajo para operarme?",
   "Para la mayoría de procedimientos recomendamos una estancia de 10 a 14 días, para hacer los controles iniciales antes de volver a casa."],
  ["¿Los resultados se ven naturales?",
   "Ese es el criterio de todo el trabajo: armonía y proporción con tus rasgos y tu cuerpo, sin exagerar. Los resultados varían en cada paciente."],
  ["¿Qué incluye el acompañamiento después de la cirugía?",
   "Controles a las 24 horas, 7 días, 21 días, 3 meses, 6 meses y 1 año, y una línea directa de WhatsApp para resolver dudas durante la recuperación."],
]

# Procedimientos secundarios (página por procedimiento)
PROCEDURES = [
  {
    slug: "rinoplastia", name: "Rinoplastia", menu: "Funcional y estética",
    title: "Rinoplastia en Bogotá y Santo Domingo | Dr. Pedro Zerpa",
    desc: "Rinoplastia funcional y estética con el Dr. Pedro Zerpa, cirujano plástico en Bogotá y Santo Domingo. Armonía con tu rostro y mejor respiración.",
    img: "rinoplastia_service.avif",
    h1: "Rinoplastia funcional y estética",
    lead: "Armonía que respeta tu esencia: una nariz en equilibrio con tu rostro y, cuando hace falta, una mejor respiración.",
    intro: [
      "La rinoplastia cambia la forma de la nariz para que quede en proporción con el resto del rostro. Cuando además hay problemas para respirar, se corrigen en la misma cirugía (rinoplastia funcional).",
      "El plan se diseña en la valoración: qué quieres cambiar, qué conviene a tus rasgos y qué es realista esperar.",
    ],
    recovery: "Reposo activo de 7 a 10 días. El resultado se va asentando y se considera estable entre los 6 y 12 meses.",
    for_whom: ["Quieres corregir la forma o el tamaño de la nariz", "Tienes dificultad para respirar por la nariz", "Buscas un cambio que se vea natural, no una nariz 'de catálogo'"],
  },
  {
    slug: "contorno-corporal", name: "Contorno corporal", menu: "Lipoescultura y abdomen",
    title: "Contorno corporal en Bogotá y Santo Domingo | Dr. Pedro Zerpa",
    desc: "Cirugía de contorno corporal con el Dr. Pedro Zerpa en Bogotá y Santo Domingo. Figura en armonía y proporción, con acompañamiento en toda la recuperación.",
    img: "contorno_service.avif",
    h1: "Contorno corporal",
    lead: "Moldea tu figura con armonía y proporción, con un plan hecho para tu cuerpo.",
    intro: [
      "La cirugía de contorno corporal busca una silueta más armónica. Según el caso puede incluir lipoescultura, abdominoplastia u otros procedimientos que el doctor define contigo en la valoración.",
      "Suele combinarse con otros procedimientos dentro de un plan de transformación completa (make over).",
    ],
    recovery: "Varía según los procedimientos que se hagan. Se explica por escrito en tu plan, con los controles a 24 horas, 7 días, 21 días, 3 meses, 6 meses y 1 año.",
    for_whom: ["Tienes grasa localizada que no cede con ejercicio", "Buscas mejorar la proporción de tu figura", "Quieres combinar varios procedimientos en un solo plan"],
    pendiente: "PENDIENTE: confirmar con el doctor qué procedimientos incluye (lipoescultura, abdominoplastia, otros) para nombrarlos uno por uno.",
  },
  {
    slug: "cirugia-mamaria", name: "Cirugía mamaria", menu: "Aumento, levantamiento, reducción",
    title: "Cirugía mamaria en Bogotá y Santo Domingo | Dr. Pedro Zerpa",
    desc: "Cirugía mamaria con el Dr. Pedro Zerpa, cirujano plástico en Bogotá y Santo Domingo. Resultados coherentes con tu cuerpo y acompañamiento cercano.",
    img: "mamaria_service.avif",
    h1: "Cirugía mamaria",
    lead: "Realza tu figura a tu medida, con resultados coherentes con tu cuerpo.",
    intro: [
      "La cirugía mamaria se adapta a lo que necesitas: dar volumen, levantar o reducir. La elección del tamaño y la técnica se hace contigo, pensando en tu proporción y en tu día a día.",
      "En la valoración resolvemos tus dudas sobre la técnica, la cicatriz y la recuperación.",
    ],
    recovery: "Se explica por escrito según la técnica elegida, con controles programados durante un año.",
    for_whom: ["Quieres más volumen o mejor forma", "Notas caída del busto después de embarazos o cambios de peso", "Buscas reducir un busto que te genera molestias"],
    pendiente: "PENDIENTE: confirmar con el doctor qué cirugías mamarias realiza (aumento, mastopexia, reducción, cambio de implantes).",
  },
  {
    slug: "ginecomastia", name: "Ginecomastia", menu: "Pecho masculino",
    title: "Cirugía de ginecomastia en Bogotá y Santo Domingo | Dr. Pedro Zerpa",
    desc: "Cirugía de ginecomastia con el Dr. Pedro Zerpa en Bogotá y Santo Domingo. Define tu pecho y recupera tu confianza.",
    img: "gineco_service.avif",
    h1: "Cirugía de ginecomastia",
    lead: "Define tu pecho y recupera tu confianza.",
    intro: [
      "La ginecomastia es el aumento del tejido mamario en el hombre. La cirugía retira ese exceso de tejido y grasa para lograr un pecho más plano y definido.",
      "En la valoración el doctor revisa la causa y el tipo de tejido para decidir la técnica.",
    ],
    recovery: "Se explica por escrito según tu caso, con controles programados durante un año.",
    for_whom: ["Notas volumen en el pecho que no baja con ejercicio", "Evitas ciertas prendas o quitarte la camiseta", "Quieres un pecho más definido"],
  },
]
