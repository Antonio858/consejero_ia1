--
-- PostgreSQL database dump
--

-- Dumped from database version 17.5
-- Dumped by pg_dump version 17.5

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: conversaciones_entrenamiento; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.conversaciones_entrenamiento (
    id integer NOT NULL,
    entrada_usuario text NOT NULL,
    etiqueta_emocion character varying(50) NOT NULL,
    respuesta_ia text NOT NULL
);


ALTER TABLE public.conversaciones_entrenamiento OWNER TO postgres;

--
-- Name: conversaciones_entrenamiento_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.conversaciones_entrenamiento_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.conversaciones_entrenamiento_id_seq OWNER TO postgres;

--
-- Name: conversaciones_entrenamiento_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.conversaciones_entrenamiento_id_seq OWNED BY public.conversaciones_entrenamiento.id;


--
-- Name: datos_emocionales; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.datos_emocionales (
    id integer NOT NULL,
    texto text NOT NULL,
    etiqueta character varying(50) NOT NULL
);


ALTER TABLE public.datos_emocionales OWNER TO postgres;

--
-- Name: datos_emocionales_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.datos_emocionales_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.datos_emocionales_id_seq OWNER TO postgres;

--
-- Name: datos_emocionales_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.datos_emocionales_id_seq OWNED BY public.datos_emocionales.id;


--
-- Name: historial_conversaciones; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.historial_conversaciones (
    id integer NOT NULL,
    texto_usuario text NOT NULL,
    emocion_detectada character varying(100),
    respuesta text NOT NULL,
    fecha timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    conversation_id text,
    score double precision
);


ALTER TABLE public.historial_conversaciones OWNER TO postgres;

--
-- Name: historial_conversaciones_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.historial_conversaciones_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.historial_conversaciones_id_seq OWNER TO postgres;

--
-- Name: historial_conversaciones_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.historial_conversaciones_id_seq OWNED BY public.historial_conversaciones.id;


--
-- Name: poemas_motivadores; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.poemas_motivadores (
    id integer NOT NULL,
    texto text NOT NULL
);


ALTER TABLE public.poemas_motivadores OWNER TO postgres;

--
-- Name: poemas_motivadores_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.poemas_motivadores_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.poemas_motivadores_id_seq OWNER TO postgres;

--
-- Name: poemas_motivadores_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.poemas_motivadores_id_seq OWNED BY public.poemas_motivadores.id;


--
-- Name: respuestas_emocionales; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.respuestas_emocionales (
    id integer NOT NULL,
    emocion character varying(50) NOT NULL,
    respuesta text NOT NULL
);


ALTER TABLE public.respuestas_emocionales OWNER TO postgres;

--
-- Name: respuestas_emocionales_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.respuestas_emocionales_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.respuestas_emocionales_id_seq OWNER TO postgres;

--
-- Name: respuestas_emocionales_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.respuestas_emocionales_id_seq OWNED BY public.respuestas_emocionales.id;


--
-- Name: conversaciones_entrenamiento id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.conversaciones_entrenamiento ALTER COLUMN id SET DEFAULT nextval('public.conversaciones_entrenamiento_id_seq'::regclass);


--
-- Name: datos_emocionales id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.datos_emocionales ALTER COLUMN id SET DEFAULT nextval('public.datos_emocionales_id_seq'::regclass);


--
-- Name: historial_conversaciones id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.historial_conversaciones ALTER COLUMN id SET DEFAULT nextval('public.historial_conversaciones_id_seq'::regclass);


--
-- Name: poemas_motivadores id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.poemas_motivadores ALTER COLUMN id SET DEFAULT nextval('public.poemas_motivadores_id_seq'::regclass);


--
-- Name: respuestas_emocionales id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.respuestas_emocionales ALTER COLUMN id SET DEFAULT nextval('public.respuestas_emocionales_id_seq'::regclass);


--
-- Data for Name: conversaciones_entrenamiento; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.conversaciones_entrenamiento (id, entrada_usuario, etiqueta_emocion, respuesta_ia) FROM stdin;
\.


--
-- Data for Name: datos_emocionales; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.datos_emocionales (id, texto, etiqueta) FROM stdin;
1	Sufro de depresión severa desde los 13 años pero nadie de mis alrededores lo sabia.\n    La cosa es que un día tuve una crisis y solicite permiso inventando una escusa cuando la verdad salí con la intensión de quitarme la vida.\n    Por "x" o "y" razones no lo pude concretar, pero el caso aquí es que por alguna razón las autoridades se enteraron\n    y se comunicaron con mi trabajo y estos me citaron al día siguiente para mandarme con psicólogo y psiquiatra,\n    también me mandaron a internar a un psiquiátrico. La cosa es que a pesar de tener un diagnóstico positivo en el cual tanto psicólogo\n    dijo que estaba apto al igual que el psiquiatra particular y del seguro, la empresa decidió terminar la relación laboral por miedo a\n    que cometiera un atentado a mi vida dentro de la empresa (es una empresa de alto riesgo) y eso me convirtió en el primer caso de recesión\n    de contrato por suicidio en la empresa.	depresión
2	Perdí a mi esposa hace unos días y la extraño. Todo me recuerda a ella. La extraño y no sé qué hacer. La comida que comí y la cama me recordaron a ella. La vida es injusta.	tristeza
3	Solo tengo la duda de si alguien más tiene ganas de llorar cuando alguien los arropa, o les hace de comer\n     y les sirve la comida en la mesa o les arrima un vaso de agua, o esta al pendiente cuando te enfermas o les dan muestras de cariño.\n     No se si es normal tener ganas incontrolables de llorar cuando alguien hace algo tan simple como una de las acciones que mencione\n     o varias haciendo del estilo que mencione.	miedo
4	No tengo grandes pensamientos, ni texto elaborado, solo una pregunta: ¿por qué la depresión no me deja ir?\n    He tenido una carrera increíble, me he esforzado mucho en los últimos años, he recorrido un largo camino desde que apenas estoy viva hasta que,\n    para ser sincera, simplemente estoy viva, ¡pero en el buen sentido!, con energía, sin preocuparme por el ayer ni el mañana, solo por estar bien, hoy.\n    ¿Qué más se puede pedir, de verdad, no? Entonces, ¿por qué, sin ninguna razón y tal vez solo por el cambio de estación? ¿Por qué no se va?	depresión
5	 No puedo mirarme al espejo sin llorar. Odio estar emparentada con él. Ha empeorado mucho mi depresión.\n    Ya no puedo mirar a mi padre ni hablar con él. Toda esta situación ha consumido mi mente, todo lo que puedo pensar es en que morir\n    es mi único escape de todo esto. Estoy tratando de distraerme, todavía voy al gimnasio, hago ejercicio durante muchas horas, salgo a caminar,\n    escucho música. Estoy tratando de hacer todo lo que pueda para tratar de distraerme de esto, pero nada ayuda.\n    Estoy tratando de buscar terapia, pero en el fondo sé que no hay solución para esto. Nunca podré perdonarlo, mi vida nunca volverá a la normalidad.\n    Todo lo que puedo pensar es en la infidelidad de mi padre y en la muerte. Lo siento mucho si esto es demasiado prolijo,\n     mis emociones están por todos lados.	tristeza
6	 no se que hacer en estos momentos con mi vida y tampoco tengo con quien hablar de esto, creo que una de las principales\n    causas que me han causado tanta "depresión " podría deberse al miedo a perder a mis seres queridos, mis amistades y demás\n    y un dilema actual que tengo es que conocí a una chica, desde hace tiempo y esté último año e querido dar pasos con ella\n    pero ella está insegura aunque creo que son más excusas, el caso es que e sido muy cursi tierno y atento con ella pero no es mutuo\n    y aunque se que es fría siento que no le pone las mismas ganas que yo, eso me a causado dolor y estoy pensando en dejar mi lado emocional\n    y volver al lado frío, sin mostrar sentimientos de apego, pero siento que eso haría que se aleje me da miedo perder,\n    me da miedo perder otra persona en mi vida, me siento solo, y más con ella que tratar que ella esté bien y darle todo lo que merece\n    es una de mis motivaciones para salir adelante	miedo
7	Pasé mis 20 años deprimido, durante un año corto conocí a una persona que iluminó mi vida como una supernova\n    luego me dejaron ahora estoy solo, llevo 8 horas en el sofá, me he mutilado las uñas hasta el punto de que me duele escribir este mismo mensaje\n    odio estar viva, solo quiero que esto termine.	depresión
8	Intento que todos los que me rodean se sientan queridos en su cumpleaños.\n    Hago tarjetas personalizadas pintadas a mano, envío regalos o flores. Hago esto para casi 20 personas sin falta todos los años.\n    Este año me di cuenta de que nadie sabe cuándo es mi cumpleaños. Llegó y pasó. Nadie se arrepintió de no haberlo cumplido o de haber enviado un\n    mensaje tarde. ¿Debería tomarme un descanso el año que viene, dejar de hacer tarjetas y enviar regalos? Sé que no se debe dar esperando algo a cambio.\n    Pero este año me dolió mucho.	tristeza
9	Por fin estoy estable. Claro, tengo algunos episodios maníacos aquí y allá, pero se pueden controlar.\n    Tengo un buen amigo. Tengo una vida familiar estable. Estoy hablando con un hombre dulce, amable y apuesto.\n    Mi vida finalmente se está asentando pero últimamente estoy muy nerviosa. La ansiedad me está matando.\n    Estoy esperando a que todo esto explote, a que algo salga terriblemente mal. A veces estoy tan convencida de que está a punto de suceder\n    que no puedo respirar y lloro y lloro.	miedo
10	Sólo quiero no volver a despertar. Eso es todo. No me suicidaré por algunas razones\n    (la única forma en que podría hacerlo y que seguramente funcionaría es ahogándome y no quiero morir así, al menos no todavía;\n    y también hay demasiadas cosas que no he experimentado y que desearía haber experimentado en esos pocos minutos\n    antes de perder el conocimiento si lo hiciera), pero espero no volver a despertar después de haberme quedado dormida.	depresión
11	Estaba empezando a sentirme bastante desanimado	tristeza
12	Soy una chica de 23 años. Necesito ayuda. He estado viviendo en un hogar tóxico desde que tengo memoria. Un padre ausente que nos abandonó y\n    una madre con depresión crónica. Tengo una hermana gemela y un hermano menor. Mi hermana gemela es discapacitada. Mi hermano es abusivo y me odia.\n    Sufro de trastorno bipolar tipo 2. Actualmente estoy tomando medicamentos, necesito ayuda para escapar. Por favor, he intentado cualquier cosa.\n    Mi madre es autoritaria y controladora debido a mi condición no tengo a nadie, he intentado denunciar, pero nadie me cree.\n    Todos piensan que soy una nena estúpida. Estoy tratando de conseguir un trabajo, pero quieren una licencia y aún no tengo licencia de conducir.\n    ¡Perdón por cualquier error!	miedo
13	Tengo terapia cognitiva conductual una vez a la semana, los lunes.\n    Supongo que a veces ayuda, pero la mayor parte del tiempo es solo una confusión en mi cabeza en la que participo de alguna manera.\n    Aunque tengo terapia, me doy cuenta de que nadie me escribe ni quiere escuchar mis problemas y eso solo hace que la vida sea más difícil.\n    Todos dicen que están aquí, pero no es así. Solo me dicen "todo va a mejorar" y luego dejan mis problemas de lado, pero si todo va a mejorar,\n    ¿por qué mi vida está empeorando? Podría suicidarme, no tengo ningún objetivo en la vida y soy como todos, así que lo que diga no importa.\n    Pero no puedo suicidarme, tengo miedo, aunque he intentado hacerlo una vez porque la policía me detuvo.\n    Así que solo tengo que soportar el dolor hasta que realmente esté listo para suicidarme.	depresión
1079	Desde hace un mes no me siento yo, me invade una tristeza rara.	tristeza
14	¿Por qué me resulta tan difícil hacer algo cuando estoy deprimido? La mayoría de las personas van al gimnasio,\n    buscan un pasatiempo, hacen caminatas, se duchan... etc. Yo solo quiero pudrirme en la cama como un perdedor.\n    Todo es tan abrumador, estoy tan perdido.	tristeza
15	Hubo un momento en el que un hombre drogado me acosó en el autobús y tuve mucho miedo. Me enfrenté a la violencia muchas veces cuando era niña\n    y nunca me defendí, y por primera vez en mi vida decidí defenderme. Como resultado: el conductor simplemente se rió de mí cuando le dije que me estaban\n    acosando. Cuando me bajé del autobús estaba lista para llorar de ira. Después de volver a encontrarme con ese tipo, decidí resaltar el problema\n    en las redes sociales para que otras chicas estuvieran atentas y le tomé una foto. Y de alguna manera sucedió que mi video le llegó.\n    Y en ese momento comenzaron a enviarme insultos y amenazas de que me encontrarían. Tenía mucho miedo porque no estoy segura de la confidencialidad\n    de Tik Tok. Y decidí contárselo a mi familia y amigos, pero solo me dijeron que borrara mi video y fingiera que no había sucedido.\n    Es lógico que hagas como que no estás involucrada, pero es tan doloroso que no reciba lo que se merece\n    y no sea castigado y siga manoseando a otras chicas. Tal vez me vuelva a pasar esto porque vive en mi calle y puede seguirme y tocarme de nuevo.\n    Estoy histérica porque esta situación pasó hace poco y amenazó con encontrarme con sus amigos y golpearme. Tengo miedo de que toque a mi familia,\n    tengo miedo por mí. Pero por dentro estoy hirviendo de rabia, porque se sentirá impune y seguirá ganando dinero con esto.\n    Por favor, díganme cómo puedo vengarme de él, tengo sus redes sociales y su número, por favor ayúdenme.	miedo
16	Nunca pensé que estaría publicando en este hilo. Atrapé a mi prometida engañándome. Estuvimos juntos durante 10 años y planeábamos casarnos\n    el próximo año. Estoy completamente devastado. Intenté hablar con ella, entender las razones, pero se fue sin nada. Me dijo que era culpa de ella,\n    que ya no se reconoce y que necesita espacio. Le dije que podíamos superar esto, pero fue ella quien lo terminó todo, diciendo que se había acabado.\n    Ella era todo para mí. TODO. Mi ser querido y mi único mejor amigo. Todo lo que hice fue por nosotros. Para vivir una vida mejor, para hacerle las cosas\n    más fáciles. La apoyé en todo. Cuando tuvo depresión, estuve ahí para ella. Cuando no tenía dinero porque perdió un trabajo durante\n    la pandemia, estuve ahí. Asumí todas las cuentas. Porque sabía que valía la pena, que nuestra relación era lo más importante. Nunca pensé que algo\n    así podría pasar, no hubo señales, ni un solo pensamiento. Sin embargo, me dejó como si fuera un pedazo de basura.	depresión
17	No sé qué está pasando, simplemente no me siento digno de vivir esta vida, tengo una buena familia, pero aun así siento que vivir es solo\n    inútil a medida que pasa el tiempo. ¿Alguna vez te has sentido así?	tristeza
18	Mi esposo, con quien llevo casado tres meses (desde 2020), ha sido muy reservado con su teléfono últimamente y se fue a ayudar\n    a un amigo con una emergencia automovilística. Sentí un mal presentimiento, así que hice algo malo... Miré su teléfono y resulta que le ha\n    estado diciendo a todo el mundo que soy niñera y que él es padre soltero. No estoy muy segura de qué hacer... es el amor de mi vida y haría\n    cualquier cosa por él. ¡Diablos, lo defendí contra su familia! Estoy tan perdida, tenemos una hija de seis meses, así que no puedo levantarme e irme.\n    Quiero solucionar las cosas. Su mejor amigo sabe lo que encontré y está ideando un plan para ver si mi esposo confiesa.	miedo
19	Estoy extremadamente deprimida y tengo pensamientos suicidas. Fantaseo con la muerte a diario, pero me niego a morir por amor a mi madre.\n    No voy a matarme ni puedo, pero siento que ya he muerto. Hablar es difícil para mí nuevamente, siento que estoy forzando las palabras a salir y\n    si salen, son respuestas cortas o palabras débiles. No puedo ponerme de pie sin sentirme cansada o con dolor de cabeza. No estoy comiendo bien,\n    no estoy durmiendo, constantemente siento ganas de llorar o me derrumbo en lágrimas al azar, nada me trae alegría ya. No quiero ir a un hospital\n    psiquiátrico, no podría estar lejos de mi madre y ella no podría estar lejos de mí. Tenemos una relación cercana, pero últimamente ha estado muy\n    ocupada con el trabajo y no quiero ser una carga para ella. Tengo 17 años, no tengo amigos ni novio, no tengo trabajo ni escuela\n    (actualmente estoy en vacaciones de verano), con una adicción de siete años al autolesionismo. ¿Qué puedo hacer para al menos poder funcionar físicamente?\n     No puedo salir más, mi cuerpo no puede soportarlo.	depresión
20	Soy un hombre de 31 años. Me siento desesperanzado en la vida y cansado de ir a trabajar, volver a casa y no ver a nadie,\n    y repetir eso todos los días. El trabajo se siente como si la gente solo quisiera cosas de mí todos los días y el universo nunca me dará lo que quiero.	tristeza
21	Encontré su Reddit habla de mí, de nuestra relación y de nuestra vida sexual en esta aplicación. No me gustan las cosas que he leído sobre mí.\n    Es casi como si yo no le gustara. Estoy pensando si debería mencionarle algunas de las cosas que le he leído o simplemente llevármelas a la tumba.	miedo
22	Desde que tenía 13 años, he sentido una sensación de vacío que simplemente no se va. Ahora, se está volviendo abrumadora, y no puedo encontrar\n    ningún significado en estar aquí. Nada me hace feliz, nada me interesa, y siento que a nadie le importo. Así que me pregunto, ¿cuál es el sentido de\n    quedarme aquí? Lo único que me da algo de felicidad, aunque sea temporal, es el alcohol y tengo una relación extraña con la marihuana. La próxima semana\n    cumpliré 18 años, y no puedo dejar de pensar en el suicidio. ¿Alguien más está pasando por esto?	depresión
23	Simplemente ya no tengo fuerzas para levantarme de la cama. Me siento tan avergonzado de mí mismo. Solía trabajar tan duro para ingresar a la\n    universidad y ahora ni siquiera puedo levantarme para ir a clase. Mis padres están hartos de mí y de mi pereza. Desearía que hacer cualquier cosa\n    no fuera tan malditamente difícil ahora.	tristeza
24	CADA VEZ que le digo a alguien que no bebo, la gente se esfuerza muchísimo para hacerme beber, incluso si es un poco, y eso empieza a molestarme\n    porque me siento extremadamente incómodo y avergonzado cada vez que la gente insiste en que beba y sigue diciendo que no, no y no.	miedo
25	Destruyo todo. He arruinado mis relaciones, trabajos, amistades. Soy una decepción para todos. No puedo apoyar a nadie que me importe porque\n    estoy demasiado deprimido para salir de mi cabeza. Mi novio, muy claramente, está cansado de mí y, teniendo sus propios problemas y responsabilidades,\n    soy simplemente demasiado para él. Y no lo culpo. Lo amo tanto y me siento más conectado con él que con nadie. Desearía poder ser diferente. Desearía\n    poder ayudarlo en lugar de que siempre esté preocupado por mí, pero cada vez que lo intento, solo hago que todo sea peor. No siento que pertenezca a\n    ningún lugar cerca de nadie. Debería estar solo para dejar de arruinar todo para todos y no decepcionar a nadie.	depresión
255	Siempre que tengo que caminar solo por la noche, miro constantemente hacia atrás. Siento que alguien podría estar siguiéndome.	miedo
26	En realidad, odio la vida. Odio que tengamos que pasar la mayor parte de nuestro tiempo trabajando en empleos que no queremos para ganar dinero y\n    hacer cosas para las que no tenemos tiempo. Absolutamente odio cómo es la vida, no sé cómo sentirme feliz ya y pensar en la vida en el futuro me hace\n    sentir aún peor al saber que tendré que pasar la mayor parte de mi vida en este ciclo.	tristeza
27	No busco exactamente ningún tipo de consejo, esto es principalmente para desahogarme y me gustaría expresar mis pensamientos en algún lugar.\n    Actualmente soy un adulto, pero debido a muchos problemas personales (mentales y físicos), no he hecho nada que valga la pena en mi vida.\n    Tengo gente a mi alrededor que está trabajando y logrando sus objetivos, haciendo nuevas conexiones y amigos, y ni siquiera sé qué quiero hacer mañana.\n    Ha sido así durante años y años, siento resentimiento hacia las personas que me rodean, me siento muy vacío por dentro.	miedo
28	La mayoría de la gente piensa que estoy bien en mi trabajo de cara al público. Hago bromas. Me visto bien. Pero cada mañana pido un coche que no\n    puedo pagar para ir al trabajo, ya que es simplemente demasiado. Y aún así llego tarde. Muchos días no puedo ducharme cuando llego a casa. Simplemente\n    no puedo. Hay clientes habituales que vienen al trabajo, viviendo sus vidas normales, y para ellos es solo otra semana. Piensan que mi vida es como la\n    de ellos, con altibajos y actualizaciones. Solo estoy haciendo conversación, ocurren cosas, pero en realidad no tengo altibajos, solo estoy pasando el\n    tiempo de una manera excruciante. Cada día para mí es una lucha sin razón particular, estoy funcionando con el tanque vacío. Cada día es difícil y a\n    menudo quiero que termine. El tiempo es a la vez demasiado largo y demasiado corto. Cada día es interminable y luego comienza de nuevo. Solo estoy\n    pretendiendo e integrándome. Ni siquiera sé para quién. Los pequeños momentos de respiro se vuelven cada vez más pequeños a medida que pasan los años.\n    Todo toma tanta energía que no tengo y, de todos modos, ¿cuál es el punto?	depresión
29	Estoy exhausto con esta vida. Cada día, he estado tratando de empujarme a dar un paso a la vez y lidiar con todo lo que sucede en mi mente.\n    Pero nada parece ayudar. Se siente como si me estuviera ahogando en las consecuencias de mis propios errores, y ese pensamiento me consume constantemente.\n     No puedo encontrar paz, ni siquiera en el sueño, ya que mis malas decisiones me persiguen día y noche. No puedo dejar de compararme con los demás, y las\n     cosas que antes me traían alegría ahora parecen carecer de sentido. Es como si fuera solo una cáscara vacía, un alma sin vida atrapada en un cuerpo en\n     movimiento. Constantemente me siento irritado, frustrado o al borde de las lágrimas. He comenzado a odiarme a mí mismo y a mi vida, y todo se siente\n     como una carga insoportable. Aunque no quiero rendirme ante la vida, estoy luchando por encontrar algo por lo que esperar o aferrarme.	tristeza
30	Entonces mi mamá sigue diciendo que estoy levantando la voz cuando no es así, literalmente le estoy diciendo que deje de poner restos de comida\n    en el fregadero porque luego tengo que limpiarlo, y le digo que los tire con voz amable, pero ella piensa que estoy gritando cuando no estoy gritando,\n    realmente no entiendo por qué me trata de esta manera, ella no trata a mis hermanos de la manera en que me trata a mí y no puedo entender por qué.\n    Intento ser bueno y trato de ser normal, pero luego a todos ya no les gusto, NO TENGO NINGÚN AMIGO EN LA VIDA REAL y no es justo que mi mamá no me deje\n    ir a ningún lado, así que entonces no puedo hacer amigos, ella dice que necesito hacer amigos que sean como yo cuando ni siquiera quieren ser mis amigos,\n    las personas que son como yo son más groseras y malas que cualquier otra cosa. Mi mamá se enoja por las cosas más tontas que no tienen ningún sentido\n    para mí, dice que si sigo así ya no tendré un hogar, ¡y como si no estuviera haciendo nada malo!	miedo
31	Estoy extremadamente deprimida y tengo pensamientos suicidas. Fantaseo con la muerte a diario, pero me niego a morir por amor a mi madre. No voy a matarme ni puedo,\n    pero siento que ya he muerto. Hablar es difícil para mí nuevamente, siento que estoy forzando las palabras a salir y si salen, son respuestas\n    cortas o palabras débiles. No puedo ponerme de pie sin sentirme cansada o con dolor de cabeza. No estoy comiendo bien,\n    no estoy durmiendo, constantemente siento ganas de llorar o me derrumbo en lágrimas al azar, nada me trae alegría ya. No quiero ir a un hospital\n    psiquiátrico, no podría estar lejos de mi madre y ella no podría estar lejos de mí. Tenemos una relación cercana, pero últimamente ha estado muy\n    ocupada con el trabajo y no quiero ser una carga para ella. Tengo 17 años, no tengo amigos ni novio, no tengo trabajo ni escuela (actualmente estoy\n    en vacaciones de verano), con una adicción de siete años al autolesionismo. ¿Qué puedo hacer para al menos poder funcionar físicamente? No puedo salir\n    más, mi cuerpo no puede soportarlo.	depresión
32	La mayoría de la gente piensa que estoy bien en mi trabajo de cara al público. Hago bromas. Me visto bien. Pero cada mañana pido un coche que no puedo\n     pagar para ir al trabajo, ya que es simplemente demasiado. Y aún así llego tarde. Muchos días no puedo ducharme cuando llego a casa.\n     Simplemente no puedo. Hay clientes habituales que vienen al trabajo, viviendo sus vidas normales, y para ellos es solo otra semana.\n     Piensan que mi vida es como la de ellos, con altibajos y actualizaciones. Solo estoy haciendo conversación, ocurren cosas, pero en realidad no tengo\n     altibajos, solo estoy pasando el tiempo de una manera excruciante. Cada día para mí es una lucha sin razón particular, estoy funcionando con el tanque\n     vacío. Cada día es difícil y a menudo quiero que termine. El tiempo es a la vez demasiado largo y demasiado corto. Cada día es interminable y luego\n     comienza de nuevo. Solo estoy pretendiendo e integrándome. Ni siquiera sé para quién. Los pequeños momentos de respiro se vuelven cada vez más pequeños\n     a medida que pasan los años. Todo toma tanta energía que no tengo y, de todos modos, ¿cuál es el punto?	tristeza
33	Hace 6 meses, nunca pensé que diría algo así. Hace 6 meses, recibí la devastadora noticia de su fallecimiento.\n    Alguien a quien apreciaba, a quien apreciaba como parte de mi familia encontrada, una luz en mi vida y en tantas otras... Se fue.\n    Pero ahora sé que no es así. Él sobrevivió y no sé cómo sentirme. Por un lado, sí, estoy emocionada de saber que está vivo. Tal vez no bien, pero vivo.\n    Por otro lado, pienso en esos días infernales, semanas de miseria... Hace poco me estoy acostumbrando al hecho de que nunca volvería a verlo. Hace poco\n    fui capaz de recordarlo sin esa familiar opresión en el pecho. Y ahora todo está... Todo está mal, otra vez. Me siento egoísta, pero el pensamiento\n    repetitivo de "¿por qué nunca dijiste nada hasta ahora?" se repite una y otra vez. Y lo que es peor, siento, es el pensamiento\n    de "¿qué pasa si tengo que llorar su pérdida otra vez?".	miedo
51	Después de perder a mi pareja hace un año, me he sumido en una profunda depresión. Nada parece tener sentido sin ella a mi lado. He perdido el interés por la mayoría de las cosas que antes disfrutaba y me cuesta incluso levantarme de la cama por las mañanas. A veces me pregunto si alguna vez volveré a sentir algo más que este vacío.	depresión
34	Desde que tenía 13 años, he sentido una sensación de vacío que simplemente no se va. Ahora, se está volviendo abrumadora, y no puedo encontrar ningún\n    significado en estar aquí. Nada me hace feliz, nada me interesa, y siento que a nadie le importo. Así que me pregunto,\n    ¿cuál es el sentido de quedarme aquí? Lo único que me da algo de felicidad, aunque sea temporal, es el alcohol y tengo una relación extraña con\n    la marihuana. La próxima semana cumpliré 18 años, y no puedo dejar de pensar en el suicidio. ¿Alguien más está pasando por esto?	depresión
35	Soy una persona limpia, pero ahora me da vergüenza decir que no he lavado mis sábanas en aproximadamente un mes y yo mismo no me he bañado en una\n    semana. Apenas como más porque no tengo energía para cocinar, así que pido comida, aunque no puedo permitírmelo. Ha sido así durante años\n    (como 15 años, tengo 31), pero ha empeorado gradualmente cada año. 2024 es el peor año de mi vida, no sé cuánto tiempo más podré sobrevivir.\n    Realmente quiero morir, pero no sé cómo podría hacerle eso a mi mamá, papá y hermana... Pero tengo una sensación de pánico de que necesito estar vivo\n    mucho más tiempo cuando sufro así. ¿Cómo llegaré a la vejez?	tristeza
36	Soy una persona limpia, pero ahora me da vergüenza decir que no he lavado mis sábanas en aproximadamente un mes y yo mismo no me he bañado en una\n    semana. Apenas como más porque no tengo energía para cocinar, así que pido comida, aunque no puedo permitírmelo. Ha sido así durante años\n    (como 15 años, tengo 31), pero ha empeorado gradualmente cada año. 2024 es el peor año de mi vida, no sé cuánto tiempo más podré sobrevivir.\n    Realmente quiero morir, pero no sé cómo podría hacerle eso a mi mamá, papá y hermana... Pero tengo una sensación de pánico de que necesito estar\n    vivo mucho más tiempo cuando sufro así. ¿Cómo llegaré a la vejez?	miedo
37	Desde que tenía 13 años, he sentido una sensación de vacío que simplemente no se va. Ahora, se está volviendo abrumadora, y no puedo encontrar ningún\n    significado en estar aquí. Nada me hace feliz, nada me interesa, y siento que a nadie le importo. Así que me pregunto,\n    ¿cuál es el sentido de quedarme aquí? Lo único que me da algo de felicidad, aunque sea temporal, es el alcohol y tengo una relación extraña con la\n    marihuana. La próxima semana cumpliré 18 años, y no puedo dejar de pensar en el suicidio. ¿Alguien más está pasando por esto?	depresión
38	Estoy solo todo el tiempo. No tengo amigos. Trabajo en un trabajo horrible. Me despierto todos los días deseando haber muerto en mi sueño. El suicidio\n     parece ser mi única opción en este momento. A nadie le importaría si lo hiciera, para ser honesto. Probablemente debería hacerlo ahora.	tristeza
39	Estoy siendo falsamente acusado de violación en mi escuela por un chico y prácticamente ha arruinado mi reputación. La parte extraña es que yo también\n     soy un chico y ni siquiera soy gay, pero las personas que he conocido por más tiempo prefieren creerle a él en lugar de a mí. No tengo idea de qué hacer,\n      estoy en pánico y creo que he tocado fondo. Quiero matarme y dejar este mundo atrás, pero no sé.	miedo
40	Destruyo todo. He arruinado mis relaciones, trabajos, amistades. Soy una decepción para todos. No puedo apoyar a nadie que me importe porque estoy\n    demasiado deprimido para salir de mi cabeza. Mi novio, muy claramente, está cansado de mí y, teniendo sus propios problemas y responsabilidades, soy\n    simplemente demasiado para él. Y no lo culpo. Lo amo tanto y me siento más conectado con él que con nadie. Desearía poder ser diferente. Desearía poder\n    ayudarlo en lugar de que siempre esté preocupado por mí, pero cada vez que lo intento, solo hago que todo sea peor. No siento que pertenezca a ningún\n    lugar cerca de nadie. Debería estar solo para dejar de arruinar todo para todos y no decepcionar a nadie.	depresión
41	Estoy tan agotada. Hoy pasé todo el día montando el árbol de Navidad porque mis hijos querían que lo pusiera. Decoré, hice galletas,\n    siempre he hecho tanto por ellos. Esta tarde, mis hijos hicieron una gran rabieta y perdí la cabeza. Tengo una condición cardíaca; si mi ritmo cardíaco\n    se eleva demasiado, podría sufrir un paro cardíaco repentino o tener un derrame cerebral. Ya no puedo más. Odio ODIO ser madre de estas personas.\n    Los odio. Odio mi vida. Quiero recuperar mi vida anterior.	tristeza
42	Estoy tan cansado de esta vida. Siento que me estoy ahogando y no creo que pueda soportarlo esta vez. Mi vida ha sido un infierno desde mi\n    infancia. Realmente hice mi mejor esfuerzo. Intenté tanto ser un buen chico, pero nunca fui suficiente. Nadie estuvo jamás orgulloso de mí.\n    Nadie me amó nunca. Nada y nadie estuvo allí cuando lo necesité. Me escapé hace 2 años y he estado viviendo en el sistema desde entonces.\n    Nadie me está lastimando más, pero aún me siento tan malditamente triste. Pasé por tantas miserias y nadie puede ayudarme. Perdí la cuenta de las\n    veces que intenté acabar con mi vida. Nada funcionó. Estoy tan malditamente asustado y cansado y simplemente me siento tan malditamente loco, ya no\n    puedo soportarlo más. Odio este maldito mundo tanto y solo quiero irme, pero mi inútil trasero ni siquiera puede hacer eso.	miedo
43	Todo lo que alguna vez disfruté ahora carece de sentido. No puedo recordar cómo se siente la felicidad.	depresión
44	La sensación de vacío es insoportable, como si ya no perteneciera a este mundo.	depresión
45	Me siento atrapado en una rutina interminable de oscuridad, sin esperanza de cambio.	depresión
46	Cada día es una lucha contra mi propia mente, que no me deja descansar ni un segundo.	depresión
47	Llevo luchando contra la depresión desde hace años, pero últimamente siento que estoy perdiendo la batalla. Cada día es una lucha por levantarme de la cama y encontrar la motivación para hacer algo. Me siento vacío por dentro, sin interés por nada de lo que solía disfrutar. A veces pienso que sería mejor si simplemente desapareciera.	depresión
48	Perdí mi trabajo hace unos meses y desde entonces no he podido encontrar uno nuevo. Me siento inútil y una carga para mi familia. Mis ahorros se están agotando y no sé cómo voy a pagar las cuentas. Tengo miedo de perderlo todo y no poder volver a ponerme de pie. La depresión se ha apoderado de mí y me impide ver una salida.	depresión
49	Hace tiempo que me siento atrapado en un ciclo de pensamientos negativos. No importa lo que haga, nada parece mejorar. Me cuesta concentrarme en el trabajo, en mis relaciones y hasta en las cosas que solían darme placer. Siento que estoy perdiendo el control de mi vida y eso me aterra. A veces deseo simplemente desaparecer.	depresión
50	Desde que me diagnosticaron con depresión crónica, he luchado por mantener una actitud positiva. Algunos días son más fáciles que otros, pero últimamente me siento abrumado por la tristeza y la desesperanza. Me cuesta encontrar la energía para realizar las tareas más básicas y me siento cada vez más aislado de mis seres queridos. Temo que esta situación nunca vaya a mejorar.	depresión
256	No sé por qué me siento tan cansado todo el tiempo. Incluso cuando duermo, no me siento descansado, y la vida se siente como una carga.	depresión
52	Llevo meses luchando contra pensamientos suicidas. Me siento atrapado en una espiral de desesperanza y no veo una salida. Incluso las cosas que solían darme alegría ya no me importan. Mis relaciones se han deteriorado y me siento cada vez más solo. A veces deseo simplemente no despertar.	depresión
53	Hace años que sufro de depresión severa, pero nunca antes me había sentido tan abrumado. Cada día es una batalla por mantener la cabeza fuera del agua. Me cuesta concentrarme en el trabajo, en mis estudios y hasta en las actividades que solía disfrutar. Siento que estoy perdiendo el control de mi vida y eso me aterra.	depresión
54	Desde que perdí a mi mejor amigo en un accidente, me he sumido en una profunda depresión. Nada parece tener sentido sin él a mi lado. He perdido el interés por la mayoría de las cosas que antes disfrutaba y me cuesta incluso levantarme de la cama por las mañanas. A veces me pregunto si alguna vez volveré a sentir algo más que este vacío.	depresión
55	Llevo años luchando contra la depresión, pero últimamente siento que estoy llegando a mi límite. Me cuesta encontrar la motivación para hacer incluso las cosas más básicas y me siento cada vez más aislado de mis seres queridos. A veces pienso que sería mejor si simplemente desapareciera.	depresión
56	Desde que me diagnosticaron con trastorno bipolar, mi vida se ha convertido en una montaña rusa emocional. Algunos días me siento eufórico y lleno de energía, pero otros me sumerjo en una profunda depresión que me impide funcionar adecuadamente. Me cuesta mantener relaciones estables y a menudo me siento como una carga para los demás.	depresión
57	Todo a mi alrededor me recuerda lo que solía tener y ya no tengo.	tristeza
58	Las lágrimas caen sin razón aparente, como si mi corazón estuviera constantemente roto.	tristeza
59	La soledad amplifica mi tristeza, y no encuentro consuelo en nada.	tristeza
60	Perdí a alguien cercano y el dolor parece no desaparecer nunca.	tristeza
61	Después de la repentina pérdida de mi mejor amigo, me he hundido en una profunda tristeza que parece no tener fin. Cada día es un reto simplemente levantarme de la cama, y todo a mi alrededor me recuerda a él. Siento que una parte de mí se ha ido con él y no sé cómo llenar ese vacío.	tristeza
62	Desde que mi esposa falleció hace unos meses, me he sumido en una tristeza abrumadora. Cada rincón de mi casa, cada comida que preparo, cada actividad que realizo me recuerda a ella y me llena de nostalgia y dolor. Me siento perdido sin su presencia y a veces me cuesta imaginar cómo seguir adelante.	tristeza
63	Llevo semanas lidiando con una tristeza que parece no tener fin. Cada vez que pienso en mi situación actual, me invade una sensación de desesperanza y melancolía. He perdido el interés por las cosas que solían hacerme feliz y me cuesta encontrar la motivación para continuar con mi vida diaria.	tristeza
64	Desde que mi padre me abandonó cuando era niño, he cargado con una tristeza profunda que a veces siento que me consume por completo. Cada vez que pienso en él, me invade un sentimiento de rechazo y añoranza que me impide avanzar. Desearía poder encontrar la forma de sanar esa herida.	tristeza
65	Después de terminar una relación que significaba mucho para mí, me he sumido en una tristeza abrumadora. Cada recuerdo, cada objeto que me recuerda a esa persona, me llena de dolor y nostalgia. Me cuesta imaginar mi vida sin ella y a veces me pregunto si alguna vez podré volver a ser feliz.	tristeza
66	Desde que perdí a mi mascota, con la que compartía una conexión muy especial, me he sentido sumido en una tristeza profunda. Cada vez que veo su lugar vacío, o escucho el silencio donde solía estar su alegre compañía, me invade una sensación de vacío que parece no tener fin.	tristeza
67	Llevo meses lidiando con una tristeza constante que parece haberse apoderado de mí. Cada logro, cada evento importante, cada momento que debería ser feliz, se ve empañado por esta sombra de melancolía que me acompaña a todas partes. Desearía poder deshacerme de este peso.	tristeza
68	Desde que mi abuela falleció, he estado sumido en una profunda tristeza que parece no tener final. Ella era la persona más importante en mi vida, mi mayor fuente de apoyo y consuelo. Ahora me siento desorientado y perdido, sin saber cómo llenar ese vacío que dejó su ausencia.	tristeza
69	Llevo semanas lidiando con una tristeza abrumadora que parece haber nublado todos los aspectos de mi vida. Cada vez que pienso en mi situación actual, me invade una sensación de desesperanza y melancolía que me impide disfrutar de las cosas que solían hacerme feliz.	tristeza
70	Desde que mi relación terminó de manera inesperada, me he sumido en una tristeza que parece no tener fin. Cada recuerdo, cada objeto que me recuerda a esa persona, me llena de dolor y nostalgia. Me cuesta imaginar mi vida sin ella y a veces me pregunto si alguna vez podré volver a ser feliz.	tristeza
71	Las sombras parecen cobrar vida cuando estoy solo. Siento que algo me acecha.	miedo
72	El miedo a perder a mis seres queridos no me deja vivir en paz.	miedo
73	El temor a lo desconocido me paraliza, haciéndome incapaz de actuar.	miedo
74	Cada ruido inesperado me hace saltar, como si el peligro estuviera al acecho.	miedo
75	Desde que fui víctima de un asalto, vivo con un miedo constante que me impide salir de mi casa. Cada vez que escucho un ruido fuera, mi corazón se acelera y me invade una sensación de pánico que me paraliza. Siento que he perdido la seguridad que solía tener en mi propio hogar.	miedo
76	Después de la repentina muerte de mi hermano en un accidente, me he sumido en un miedo abrumador a perder a mis seres queridos. Cada vez que uno de ellos sale de casa, no puedo evitar imaginar lo peor y me lleno de angustia. Me cuesta disfrutar de los momentos juntos por el temor a que algo terrible pueda suceder.	miedo
77	Llevo meses lidiando con un miedo paralizante a perder mi trabajo. Desde que la empresa comenzó a tener problemas, vivo con la constante preocupación de que en cualquier momento pueda quedarme sin ingresos. Este miedo a la inestabilidad económica me consume día a día.	miedo
78	Después de que mi pareja me engañara, he desarrollado un miedo profundo a confiar de nuevo en alguien. Me cuesta establecer conexiones significativas y me mantengo a la defensiva, temeroso de volver a salir herido. Este miedo me impide avanzar en mis relaciones personales.	miedo
79	Desde que sufrí acoso en el colegio, vivo con un miedo constante a ser juzgado y rechazado por los demás. Me cuesta mucho socializar y me siento incómodo en entornos nuevos, con la preocupación de que alguien pueda burlarse o alejarse de mí.	miedo
80	Llevo años lidiando con un miedo abrumador a fallar. Cada vez que me enfrento a un desafío, me invade la ansiedad y me paralizo, temiendo no estar a la altura. Este miedo al fracaso me ha impedido arriesgarme y perseguir mis sueños.	miedo
1080	Hoy me costó levantarme; todo me recuerda lo que pasó me recordó mi perrito se perdió.	tristeza
81	Después de perder a mis padres en un accidente, me he sumido en un miedo profundo a quedarme solo. Cada vez que uno de mis seres queridos se aleja, me invade la angustia y la preocupación de que puedan abandonarme o dejarme atrás.	miedo
82	Desde que me diagnosticaron con una enfermedad crónica, vivo con un miedo constante a que mi salud se deteriore. Cada síntoma me llena de ansiedad y me preocupo por el futuro, temiendo perder mi independencia y mi calidad de vida.	miedo
83	Llevo meses lidiando con un miedo paralizante a tomar decisiones. Cada vez que debo elegir un camino, me invade la incertidumbre y el temor a equivocarme. Este miedo a las consecuencias me ha mantenido estancado y me impide avanzar en mi vida.	miedo
84	Después de que mi pareja me amenazara con revelar información confidencial, he desarrollado un miedo profundo a las represalias. Vivo con la constante preocupación de que puedan hacerme daño o dañar a mis seres queridos si no cedo a sus exigencias.	miedo
85	Desde que perdí mi trabajo debido a la pandemia, me he sumido en una profunda depresión. Me siento inútil y sin propósito, y cada día es una lucha por encontrar la motivación para seguir adelante. Temo que mi situación financiera empeore y no pueda recuperarme.	depresión
86	Después de terminar una relación tóxica, me he dado cuenta de lo mucho que me ha afectado emocionalmente. Me cuesta conectar con las personas y me siento incapaz de disfrutar de las cosas que solían hacerme feliz. A veces me pregunto si alguna vez podré sanar de esta depresión.	depresión
87	Llevo años lidiando con la depresión, pero últimamente siento que estoy perdiendo la batalla. Me cuesta concentrarme en el trabajo, en mis estudios y hasta en las actividades que solía disfrutar. Siento que mi vida se está desmoronando y no sé cómo detener esta espiral de desesperanza.	depresión
88	Desde que sufrí una grave lesión que me impide realizar las actividades que amaba, me he sumido en una profunda depresión. Me siento atrapado en un cuerpo que ya no me permite ser independiente y autosuficiente. Cada día es una lucha por encontrar un propósito y ganas de seguir adelante.	depresión
89	Después de la muerte de mi mascota, con la que compartía una conexión muy especial, me he sentido sumido en una depresión abrumadora. Cada rincón de mi hogar me recuerda a ella y me invade una sensación de vacío que parece no tener fin. Me cuesta encontrar alegría en las cosas que solía disfrutar.	depresión
90	Llevo meses lidiando con una depresión que me impide cumplir con mis responsabilidades laborales. Me cuesta levantarme de la cama, concentrarme en mis tareas y mantener una apariencia profesional. Temo perder mi trabajo y que esto afecte aún más mi situación económica y emocional.	depresión
91	Desde que me diagnosticaron con un trastorno de ansiedad, he experimentado episodios de depresión que me dejan agotado física y mentalmente. Me cuesta encontrar la energía para cuidar de mí mismo y mantener una rutina saludable. A veces siento que estoy perdiendo el control de mi vida.	depresión
92	Después de una serie de eventos traumáticos en mi infancia, me he enfrentado a una depresión crónica que ha marcado mi vida adulta. Me cuesta confiar en los demás y permitirme ser vulnerable. Siento que cargo con un peso que nadie más puede entender.	depresión
93	Llevo años lidiando con la depresión, pero últimamente me siento más abrumado que nunca. Me cuesta encontrar motivación para realizar incluso las tareas más básicas y me aíslo cada vez más de mis seres queridos. A veces me pregunto si alguna vez podré volver a sentir algo más que este vacío.	depresión
94	Desde que me mudé a una nueva ciudad por motivos laborales, me he enfrentado a una depresión que me impide adaptarme a mi nuevo entorno. Me siento solo, desconectado y sin raíces. Extraño profundamente mi hogar y a las personas que dejé atrás, y eso me consume emocionalmente.	depresión
95	Después de terminar una amistad que significaba mucho para mí, me he sumido en una tristeza abrumadora. Cada recuerdo, cada mensaje, cada actividad que solíamos compartir, me llena de nostalgia y dolor. Me cuesta imaginar mi vida sin esa persona y a veces me pregunto si alguna vez podré superarlo.	tristeza
96	Desde que mi padre fue diagnosticado con una enfermedad terminal, me he sentido inundado por una tristeza profunda. Cada visita al hospital, cada empeoramiento de su salud, me llena de angustia y me hace temer el inevitable final. Me cuesta encontrar consuelo en este proceso doloroso.	tristeza
97	Llevo semanas lidiando con una tristeza que parece haberse apoderado de todos los aspectos de mi vida. Cada logro, cada evento importante, cada momento que debería ser feliz, se ve empañado por esta sombra de melancolía que me acompaña a todas partes. Desearía poder deshacerme de este peso.	tristeza
98	Después de perder mi hogar en un incendio, me he sumido en una tristeza abrumadora. Cada objeto, cada rincón de mi antigua casa, me recuerda a los recuerdos y la seguridad que he perdido. Me siento desorientado y sin rumbo, y me cuesta imaginar cómo reconstruir mi vida desde cero.	tristeza
99	Desde que mi mejor amigo se mudó al extranjero, me he sentido inundado por una tristeza que parece no tener fin. Extraño profundamente su presencia, sus consejos y su apoyo incondicional. Me cuesta adaptarme a esta nueva realidad y a veces me siento solo e incomprendido.	tristeza
100	Llevo meses lidiando con una tristeza constante que parece haber nublado mi capacidad de disfrutar de la vida. Cada vez que pienso en mi futuro, me invade una sensación de desesperanza y melancolía que me impide hacer planes o encontrar motivación. Desearía poder recuperar la alegría que solía tener.	tristeza
101	Después de perder mi trabajo debido a la pandemia, me he sumido en una profunda tristeza. Siento que he perdido una parte importante de mi identidad y me cuesta imaginar cómo reconstruir mi vida sin esa fuente de propósito y sustento. Cada día es un reto simplemente levantarme de la cama.	tristeza
102	Desde que mi abuela falleció, he estado sumido en una tristeza que parece consumirme por completo. Ella era la persona más importante en mi vida, mi mayor fuente de sabiduría y consuelo. Ahora me siento desorientado y perdido, sin saber cómo llenar ese vacío que dejó su ausencia.	tristeza
103	Llevo semanas lidiando con una tristeza abrumadora que parece haber nublado mi capacidad de disfrutar de las cosas que solían hacerme feliz. Cada vez que pienso en mi situación actual, me invade una sensación de desesperanza y melancolía que me impide concentrarme en mis actividades diarias.	tristeza
104	Después de terminar una relación que significaba mucho para mí, me he sumido en una tristeza que parece no tener fin. Cada canción que solíamos escuchar juntos, cada lugar que visitábamos, me llena de nostalgia y dolor. Me cuesta imaginar mi vida sin esa persona y a veces me pregunto si alguna vez podré volver a ser feliz.	tristeza
257	Encontré una carta que mi abuelo me escribió hace años. Leerla me hizo extrañarlo más de lo que imaginaba. Me duele saber que nunca más lo veré.	tristeza
105	Desde que sufrí un accidente automovilístico, he desarrollado un miedo profundo a volver a conducir. Cada vez que me subo a un vehículo, me invade una sensación de pánico y ansiedad que me impide concentrarme en la carretera. Temo que vuelva a ocurrir algo terrible y me paralizo ante la idea.	miedo
106	Después de ser víctima de un robo a mano armada, he experimentado un miedo abrumador a salir de mi hogar. Cada vez que escucho un ruido fuera, mi corazón se acelera y me invade una sensación de terror que me impide sentirme seguro incluso en mi propio espacio. Me cuesta recuperar la confianza en mi entorno.	miedo
107	Llevo meses lidiando con un miedo paralizante a perder a mis seres queridos. Cada vez que uno de ellos sale de casa, no puedo evitar imaginar lo peor y me lleno de angustia. Me cuesta disfrutar de los momentos juntos por el temor a que algo terrible pueda suceder. Este miedo a la pérdida me consume día a día.	miedo
108	Desde que me diagnosticaron con una enfermedad crónica, vivo con un miedo constante a que mi salud se deteriore. Cada síntoma me llena de ansiedad y me preocupo por el futuro, temiendo perder mi independencia y mi calidad de vida. Este miedo a la incertidumbre me impide disfrutar del presente.	miedo
109	Después de sufrir acoso laboral durante años, he desarrollado un miedo profundo a enfrentarme a cualquier tipo de autoridad. Me cuesta mucho expresar mis opiniones y me mantengo en silencio, temeroso de ser juzgado o castigado. Este miedo al rechazo y la humillación me ha afectado significativamente.	miedo
110	Llevo años lidiando con un miedo abrumador a no estar a la altura de las expectativas de los demás. Cada vez que me enfrento a un desafío, me invade la ansiedad y me paralizo, temiendo no cumplir con los estándares que se esperan de mí. Este miedo al fracaso me ha impedido arriesgarme y perseguir mis sueños.	miedo
111	Después de perder a mis padres en un accidente, me he sumido en un miedo profundo a quedarme solo. Cada vez que uno de mis seres queridos se aleja, me invade la angustia y la preocupación de que puedan abandonarme o dejarme atrás. Este miedo a la soledad me ha llevado a aferrarme desesperadamente a las relaciones.	miedo
112	Desde que sufrí abusos en mi infancia, he desarrollado un miedo constante a la intimidad y a establecer vínculos cercanos con otras personas. Me cuesta confiar en los demás y me mantengo a la defensiva, temeroso de volver a ser lastimado. Este miedo al rechazo y al abandono ha dificultado mis relaciones.	miedo
113	Llevo meses lidiando con un miedo paralizante a tomar decisiones importantes. Cada vez que debo elegir un camino, me invade la incertidumbre y el temor a equivocarme. Este miedo a las consecuencias me ha mantenido estancado y me impide avanzar en mi vida personal y profesional.	miedo
114	Después de que mi pareja me amenazara con revelar información confidencial, he desarrollado un miedo profundo a las represalias. Vivo con la constante preocupación de que puedan hacerme daño o dañar a mis seres queridos si no cedo a sus exigencias. Este miedo a la violencia me ha dejado atrapado en una situación tóxica.	miedo
115	Después de perder a mi hijo en un accidente, me he sumido en una depresión que parece consumirme por completo. Cada día es una lucha por encontrar el sentido a mi vida y la motivación para seguir adelante. Me siento vacío y sin propósito, y a menudo me pregunto si alguna vez podré sanar de este dolor.	depresión
116	Desde que me diagnosticaron con una enfermedad mental, me he enfrentado a una batalla constante contra la depresión. Algunos días me siento capaz de manejar las cosas, pero otros me siento abrumado por la tristeza y la desesperanza. Me cuesta mantener relaciones estables y a menudo me siento como una carga para los demás.	depresión
117	Llevo años luchando contra la depresión, pero últimamente siento que estoy perdiendo la batalla. Me cuesta encontrar la energía para cuidar de mí mismo, mantener mi hogar y cumplir con mis responsabilidades. A veces me siento tan agotado que solo quiero quedarme en cama y desconectarme del mundo.	depresión
118	Después de perder mi negocio debido a la pandemia, me he sumido en una profunda depresión. Siento que he perdido una parte fundamental de mi identidad y me cuesta imaginar cómo reconstruir mi vida desde cero. Cada día es un desafío y a menudo me pregunto si valdrá la pena seguir intentando.	depresión
119	Desde que mi pareja me abandonó, me he enfrentado a una depresión abrumadora. Me siento traicionado, incomprendido y sin la red de apoyo que solía tener. Me cuesta incluso levantarme de la cama y a veces me pregunto si alguna vez podré volver a confiar en alguien.	depresión
120	Llevo meses lidiando con una depresión que me impide disfrutar de las cosas que solían hacerme feliz. Me cuesta encontrar la motivación para realizar actividades que antes me apasionaban, como pintar o tocar música. Siento que he perdido una parte de mí y me cuesta recuperarla.	depresión
121	Después de sufrir acoso y bullying en el trabajo, me he sumido en una profunda depresión. Me siento incomprendido, desvalorizado y sin la confianza necesaria para enfrentar el entorno laboral. A veces me pregunto si debería renunciar y alejarme de todo, pero temo no poder recuperarme.	depresión
122	Desde que me mudé a una nueva ciudad por motivos de estudio, me he enfrentado a una depresión que me impide adaptarme a mi nuevo entorno. Me siento solo, desconectado y sin raíces. Extraño profundamente mi hogar y a las personas que dejé atrás, y eso me consume emocionalmente.	depresión
123	Llevo años lidiando con la depresión, pero últimamente siento que estoy en un punto de inflexión. Me cuesta encontrar la motivación para hacer incluso las cosas más básicas y me siento cada vez más aislado de mis seres queridos. A veces pienso que sería mejor si simplemente desapareciera.	depresión
124	Desde que me diagnosticaron con un trastorno de la personalidad, me he enfrentado a una depresión que parece definir cada aspecto de mi vida. Me cuesta mantener relaciones estables, cumplir con mis responsabilidades y encontrar un sentido de propósito. A menudo me siento como una carga para los demás.	depresión
125	Después de perder a mi mascota, con la que compartía una conexión muy especial, me he sentido sumido en una tristeza profunda. Cada vez que veo su lugar vacío, o escucho el silencio donde solía estar su alegre compañía, me invade una sensación de vacío que parece no tener fin. Me cuesta encontrar alegría en las cosas que solía disfrutar.	tristeza
126	Desde que mi pareja me informó que está embarazada, me he sentido abrumado por una tristeza que no esperaba. Si bien debería ser un momento de felicidad, me invade la nostalgia por la vida que teníamos antes y el miedo a los cambios que vendrán. Me cuesta imaginar cómo será mi vida después de que nazca el bebé.	tristeza
127	Llevo semanas lidiando con una tristeza que parece haber nublado mi capacidad de disfrutar de la vida. Cada vez que pienso en mi situación actual, me invade una sensación de desesperanza y melancolía que me impide hacer planes o encontrar motivación. Desearía poder recuperar la alegría que solía tener.	tristeza
128	Después de perder mi trabajo, me he sumido en una profunda tristeza. Siento que he perdido una parte importante de mi identidad y me cuesta imaginar cómo reconstruir mi vida sin esa fuente de propósito y sustento. Cada día es un reto simplemente levantarme de la cama y enfrentar el mundo.	tristeza
129	Desde que mi mejor amigo se mudó al extranjero, me he sentido inundado por una tristeza que parece no tener fin. Extraño profundamente su presencia, sus consejos y su apoyo incondicional. Me cuesta adaptarme a esta nueva realidad y a veces me siento solo e incomprendido.	tristeza
130	Llevo meses lidiando con una tristeza constante que parece haber nublado mi capacidad de disfrutar de los pequeños placeres de la vida. Cada logro, cada evento importante, cada momento que debería ser feliz, se ve empañado por esta sombra de melancolía que me acompaña a todas partes. Desearía poder deshacerme de este peso.	tristeza
131	Después de terminar una relación significativa, me he sumido en una tristeza que parece consumirme por completo. Cada canción que solíamos escuchar juntos, cada lugar que visitábamos, me llena de nostalgia y dolor. Me cuesta imaginar mi vida sin esa persona y a veces me pregunto si alguna vez podré volver a ser feliz.	tristeza
132	Desde que mi abuela falleció, he estado sumido en una tristeza que parece no tener final. Ella era la persona más importante en mi vida, mi mayor fuente de sabiduría y consuelo. Ahora me siento desorientado y perdido, sin saber cómo llenar ese vacío que dejó su ausencia.	tristeza
133	Llevo semanas lidiando con una tristeza abrumadora que parece haber nublado mi capacidad de disfrutar de las cosas que solían hacerme feliz. Cada vez que pienso en mi situación actual, me invade una sensación de desesperanza y melancolía que me impide concentrarme en mis actividades diarias.	tristeza
134	Después de perder a mi mejor amigo en un accidente, me he hundido en una profunda tristeza que parece no tener fin. Cada día es un reto simplemente levantarme de la cama, y todo a mi alrededor me recuerda a él. Siento que una parte de mí se ha ido con él y no sé cómo llenar ese vacío.	tristeza
135	Desde que sufrí un ataque de pánico en público, he desarrollado un miedo paralizante a salir de mi hogar. Cada vez que pienso en enfrentar multitudes o situaciones sociales, me invade una sensación de terror que me impide funcionar con normalidad. Me cuesta mucho mantener un trabajo estable y mis relaciones se han deteriorado.	miedo
136	Después de ser víctima de un delito violento, he experimentado un miedo abrumador a confiar en los demás. Me cuesta establecer nuevas conexiones y me mantengo a la defensiva, temeroso de volver a ser lastimado. Este miedo al rechazo y a la traición me ha aislado emocionalmente y me impide tener relaciones significativas.	miedo
137	Llevo meses lidiando con un miedo constante a enfermar gravemente. Cada vez que presento un síntoma, por más leve que sea, me lleno de angustia y ansiedad. Me cuesta disfrutar de mi vida diaria porque vivo obsesionado con la idea de desarrollar una enfermedad terminal. Este miedo a la mortalidad me consume.	miedo
138	Desde que sufrí un accidente que dejó secuelas en mi cuerpo, he desarrollado un miedo profundo a perder mi independencia. Me aterroriza la idea de depender de otros para realizar las actividades básicas y me esfuerzo al máximo por mantener el control sobre mi vida. Este miedo a la discapacidad me ha llevado a aislarme.	miedo
139	Después de ser víctima de acoso y abuso verbal en el trabajo, he experimentado un miedo paralizante a enfrentar a mis superiores. Me cuesta mucho expresar mis opiniones y me mantengo en silencio, temeroso de ser juzgado o castigado. Este miedo al rechazo y a las consecuencias me ha afectado significativamente en mi desempeño laboral.	miedo
140	Llevo años lidiando con un miedo abrumador a no estar a la altura de las expectativas de los demás. Cada vez que me enfrento a un desafío, me invade la ansiedad y me paralizo, temiendo no cumplir con los estándares que se esperan de mí. Este miedo al fracaso me ha impedido arriesgarme y perseguir mis sueños.	miedo
141	Después de perder a mis padres en un accidente, me he sumido en un miedo profundo a quedarme solo. Cada vez que uno de mis seres queridos se aleja, me invade la angustia y la preocupación de que puedan abandonarme o dejarme atrás. Este miedo a la soledad me ha llevado a aferrarme desesperadamente a las relaciones.	miedo
142	Desde que sufrí abusos en mi infancia, he desarrollado un miedo constante a la intimidad y a establecer vínculos cercanos con otras personas. Me cuesta confiar en los demás y me mantengo a la defensiva, temeroso de volver a ser lastimado. Este miedo al rechazo y al abandono ha dificultado mis relaciones.	miedo
143	Llevo meses lidiando con un miedo paralizante a tomar decisiones importantes. Cada vez que debo elegir un camino, me invade la incertidumbre y el temor a equivocarme. Este miedo a las consecuencias me ha mantenido estancado y me impide avanzar en mi vida personal y profesional.	miedo
144	Después de que mi pareja me amenazara con revelar información confidencial, he desarrollado un miedo profundo a las represalias. Vivo con la constante preocupación de que puedan hacerme daño o dañar a mis seres queridos si no cedo a sus exigencias. Este miedo a la violencia me ha dejado atrapado en una situación tóxica.	miedo
145	Desde que me diagnosticaron con una enfermedad terminal, me he sumido en una profunda depresión que parece consumir cada aspecto de mi vida. Me cuesta encontrar la motivación para luchar y a menudo me pregunto si valdrá la pena seguir intentando. Siento que he perdido el control sobre mi futuro.	depresión
146	Después de perder a mi hijo en una batalla contra el cáncer, me he enfrentado a una depresión abrumadora que parece haber apagado la luz en mi vida. Cada día es una lucha por encontrar un sentido a mi existencia y la fuerza para seguir adelante. Me siento vacío y sin propósito, y a menudo deseo no despertar.	depresión
147	Llevo años lidiando con la depresión, pero últimamente siento que me estoy hundiendo cada vez más. Me cuesta concentrarme en mi trabajo, mantener relaciones saludables y hasta cuidar de mí mismo. A veces me siento tan agotado que simplemente quiero desaparecer del mundo.	depresión
148	Desde que me diagnosticaron con un trastorno bipolar, mi vida se ha convertido en una montaña rusa emocional. Algunos días me siento eufórico y con una energía desbordante, pero otros me sumerjo en una depresión tan profunda que me cuesta funcionar incluso en lo más básico. Me siento como una carga para los demás.	depresión
149	Después de sufrir un trauma emocional en mi infancia, he luchado contra la depresión durante gran parte de mi vida adulta. Me cuesta confiar en los demás y a menudo me siento incomprendido. Siento que cargo con un peso que nadie más puede entender y que me impide avanzar.	depresión
150	Llevo meses lidiando con una depresión que me impide disfrutar de las cosas que solían darme alegría. Me cuesta encontrar motivación para realizar actividades creativas, socializar con amigos o incluso cuidar de mi salud. Siento que he perdido una parte esencial de mí mismo y no sé cómo recuperarla.	depresión
151	Desde que mi pareja me abandonó sin previo aviso, me he enfrentado a una depresión abrumadora que me ha dejado completamente desorientado. Me siento traicionado, incomprendido y sin la red de apoyo que solía tener. Me cuesta incluso levantarme de la cama y a menudo me pregunto si alguna vez podré volver a confiar en alguien.	depresión
152	Después de perder mi trabajo debido a la pandemia, me he sumido en una profunda depresión que parece haber nublado mi capacidad de ver un futuro positivo. Siento que he perdido una parte fundamental de mi identidad y me cuesta imaginar cómo reconstruir mi vida desde cero. Cada día es un desafío y a menudo me pregunto si valdrá la pena seguir intentando.	depresión
153	Llevo años lidiando con la depresión, pero últimamente siento que estoy en un punto de inflexión. Me cuesta encontrar la motivación para hacer incluso las cosas más básicas y me siento cada vez más aislado de mis seres queridos. A veces pienso que sería mejor si simplemente desapareciera, pero sé que eso destrozaría a mi familia.	depresión
154	Desde que me mudé a una nueva ciudad por motivos de trabajo, me he enfrentado a una depresión que parece haber nublado mi capacidad de adaptarme a mi nuevo entorno. Me siento solo, desconectado y sin raíces. Extraño profundamente mi hogar y a las personas que dejé atrás, y eso me consume emocionalmente.	depresión
155	Después de perder a mi hermano en una batalla contra la adicción, me he sumido en una tristeza que parece no tener fin. Cada recuerdo, cada momento que compartimos, me llena de nostalgia y dolor. Me cuesta imaginar mi vida sin su presencia y a veces me pregunto si alguna vez podré sanar de esta pérdida.	tristeza
156	Desde que mi pareja me informó que quiere divorciarse, me he sentido abrumado por una tristeza que parece consumirme por completo. Si bien entiendo que es lo mejor, me invade la nostalgia por la vida que teníamos y el miedo a enfrentar el futuro solo. Me cuesta imaginar cómo será mi vida sin ella a mi lado.	tristeza
157	Llevo semanas lidiando con una tristeza que parece haber nublado cada aspecto de mi vida. Cada logro, cada evento importante, cada momento que debería ser feliz, se ve empañado por esta sombra de melancolía que me acompaña a todas partes. Desearía poder deshacerme de este peso y volver a sentir alegría.	tristeza
158	Después de perder mi hogar en un incendio, me he sumido en una tristeza abrumadora. Cada objeto, cada rincón de mi antigua casa, me recuerda a los recuerdos y la seguridad que he perdido. Me siento desorientado y sin rumbo, y me cuesta imaginar cómo reconstruir mi vida desde cero.	tristeza
159	Desde que mi mejor amigo se mudó al extranjero, me he sentido inundado por una tristeza que parece no tener fin. Extraño profundamente su presencia, sus consejos y su apoyo incondicional. Me cuesta adaptarme a esta nueva realidad y a veces me siento solo e incomprendido, a pesar de tener otros seres queridos.	tristeza
160	Llevo meses lidiando con una tristeza constante que parece haber nublado mi capacidad de disfrutar de los pequeños placeres de la vida. Cada logro, cada evento importante, cada momento que debería ser feliz, se ve empañado por esta sombra de melancolía que me acompaña a todas partes. Desearía poder deshacerme de este peso y volver a sentir entusiasmo.	tristeza
161	Después de terminar una relación significativa, me he sumido en una tristeza que parece consumirme por completo. Cada canción que solíamos escuchar juntos, cada lugar que visitábamos, me llena de nostalgia y dolor. Me cuesta imaginar mi vida sin esa persona y a veces me pregunto si alguna vez podré volver a amar.	tristeza
162	Desde que mi abuela falleció, he estado sumido en una tristeza que parece no tener final. Ella era la persona más importante en mi vida, mi mayor fuente de sabiduría, consuelo y apoyo incondicional. Ahora me siento desorientado y perdido, sin saber cómo llenar ese vacío que dejó su ausencia.	tristeza
163	Llevo semanas lidiando con una tristeza abrumadora que parece haber nublado mi capacidad de disfrutar de las cosas que solían hacerme feliz. Cada vez que pienso en mi situación actual, me invade una sensación de desesperanza y melancolía que me impide concentrarme en mis actividades diarias y hacer planes para el futuro.	tristeza
164	Después de perder a mi mejor amigo en un accidente, me he hundido en una profunda tristeza que parece no tener fin. Cada día es un reto simplemente levantarme de la cama, y todo a mi alrededor me recuerda a él. Siento que una parte de mí se ha ido con él y no sé cómo llenar ese vacío que ha dejado en mi vida.	tristeza
165	Desde que sufrí un ataque de ansiedad en una situación de emergencia, he desarrollado un miedo paralizante a enfrentar cualquier crisis. Cada vez que se presenta un imprevisto, me invade una sensación de pánico que me impide pensar con claridad y tomar las medidas adecuadas. Me cuesta mucho mantener la calma en momentos de estrés.	miedo
166	Después de ser víctima de un delito violento, he experimentado un miedo abrumador a confiar en los demás. Me cuesta establecer nuevas conexiones y me mantengo a la defensiva, temeroso de volver a ser lastimado. Este miedo al rechazo y a la traición me ha aislado emocionalmente y me impide tener relaciones significativas.	miedo
167	Llevo meses lidiando con un miedo constante a enfrentar cambios en mi vida. Cada vez que se presenta una oportunidad de crecimiento o un nuevo desafío, me lleno de angustia y ansiedad. Me cuesta adaptarme a las transiciones y a menudo me aferro a la seguridad de lo conocido, a pesar de que sé que necesito evolucionar.	miedo
168	Desde que sufrí un accidente que dejó secuelas en mi cuerpo, he desarrollado un miedo profundo a perder mi independencia. Me aterroriza la idea de depender de otros para realizar las actividades básicas y me esfuerzo al máximo por mantener el control sobre mi vida. Este miedo a la discapacidad me ha llevado a aislarme.	miedo
169	Después de ser víctima de acoso y abuso verbal en el trabajo, he experimentado un miedo paralizante a enfrentar a mis superiores. Me cuesta mucho expresar mis opiniones y me mantengo en silencio, temeroso de ser juzgado o castigado. Este miedo al rechazo y a las consecuencias me ha afectado significativamente en mi desempeño laboral.	miedo
170	Llevo años lidiando con un miedo abrumador a no estar a la altura de las expectativas de los demás. Cada vez que me enfrento a un desafío, me invade la ansiedad y me paralizo, temiendo no cumplir con los estándares que se esperan de mí. Este miedo al fracaso me ha impedido arriesgarme y perseguir mis sueños.	miedo
171	Después de perder a mis padres en un accidente, me he sumido en un miedo profundo a quedarme solo. Cada vez que uno de mis seres queridos se aleja, me invade la angustia y la preocupación de que puedan abandonarme o dejarme atrás. Este miedo a la soledad me ha llevado a aferrarme desesperadamente a las relaciones.	miedo
194	Después de perder a mi mejor amigo en un accidente trágico, me he hundido en una profunda tristeza que parece no tener fin. Cada día es un reto simplemente levantarme de la cama, y todo a mi alrededor me recuerda a él. Siento que una parte de mí se ha ido con él y no sé cómo llenar ese vacío que ha dejado en mi vida.	tristeza
172	Desde que sufrí abusos en mi infancia, he desarrollado un miedo constante a la intimidad y a establecer vínculos cercanos con otras personas. Me cuesta confiar en los demás y me mantengo a la defensiva, temeroso de volver a ser lastimado. Este miedo al rechazo y al abandono ha dificultado mis relaciones y mi capacidad de abrirme emocionalmente.	miedo
173	Llevo meses lidiando con un miedo paralizante a tomar decisiones importantes. Cada vez que debo elegir un camino, me invade la incertidumbre y el temor a equivocarme. Este miedo a las consecuencias me ha mantenido estancado y me impide avanzar en mi vida personal y profesional, a pesar de saber que necesito cambios.	miedo
174	Después de que mi pareja me amenazara con revelar información confidencial, he desarrollado un miedo profundo a las represalias. Vivo con la constante preocupación de que puedan hacerme daño o dañar a mis seres queridos si no cedo a sus exigencias. Este miedo a la violencia me ha dejado atrapado en una situación tóxica de la que me cuesta escapar.	miedo
175	Desde que perdí a mi hijo en una batalla contra una enfermedad terminal, me he sumido en una depresión que parece haber apagado la luz de mi vida. Cada día es una lucha por encontrar un propósito y la fuerza para seguir adelante. Me siento vacío, sin motivación y a menudo deseo no despertar.	depresión
176	Después de que me despidieran de mi trabajo de toda la vida, me he enfrentado a una depresión abrumadora que ha puesto en jaque mi identidad y mi sentido de valía. Me cuesta encontrar el entusiasmo para buscar nuevas oportunidades y a menudo me siento inútil e incompetente.	depresión
177	Llevo años lidiando con la depresión estacional, pero esta vez parece ser más intensa y debilitante que nunca. Los días más cortos y la falta de luz natural me sumen en una tristeza profunda que me impide disfrutar de las actividades que solían levantarme el ánimo. Me siento atrapado en un ciclo sin fin.	depresión
178	Desde que me diagnosticaron con un trastorno de estrés postraumático, mi vida se ha convertido en una montaña rusa emocional. Algunos días me siento capaz de enfrentar los recuerdos del trauma, pero otros me sumerjo en una depresión tan devastadora que me cuesta funcionar incluso en lo básico.	depresión
179	Después de perder a mi pareja en un accidente, me he sumido en una depresión que parece haber congelado el tiempo. Cada rincón de mi hogar, cada actividad que solíamos compartir, me recuerda a ella y me llena de un dolor que parece no tener fin. Me siento perdido sin su presencia.	depresión
180	Llevo meses lidiando con una depresión que me ha alejado de mis pasiones creativas. Me cuesta encontrar la inspiración y la energía para pintar, escribir o tocar música, que solían ser mi vía de escape y mi fuente de alegría. Siento que he perdido una parte fundamental de mi identidad.	depresión
181	Desde que me mudé a otra ciudad por motivos de trabajo, me he enfrentado a una depresión que parece haber nublado mi capacidad de adaptarme a mi nuevo entorno. Me siento solo, desconectado y sin raíces. Extraño profundamente mi hogar y a las personas que dejé atrás, y eso me consume emocionalmente.	depresión
182	Después de una ruptura dolorosa, me he sumido en una depresión que parece haber borrado todo rastro de felicidad de mi vida. Cada recuerdo, cada objeto que me recuerda a esa persona, me llena de un dolor que me paraliza. Me cuesta imaginar un futuro sin ella y a menudo me pregunto si alguna vez podré sanar.	depresión
183	Llevo años lidiando con la depresión, pero últimamente siento que estoy en un punto de inflexión. Me cuesta encontrar la motivación para hacer incluso las cosas más básicas y me siento cada vez más aislado de mis seres queridos. A veces pienso que sería mejor si simplemente desapareciera, pero sé que eso destrozaría a mi familia.	depresión
184	Desde que perdí mi trabajo debido a la pandemia y me vi obligado a cerrar mi pequeña empresa, me he enfrentado a una depresión que parece haber drenado toda mi energía y esperanza. Siento que he perdido una parte fundamental de mi identidad y me cuesta imaginar cómo reconstruir mi vida desde cero.	depresión
185	Después de perder a mi mascota, con la que compartía una conexión única y profunda, me he sumido en una tristeza que parece haber llenado cada rincón de mi hogar. Cada vez que veo su lugar vacío, o escucho el silencio donde solía estar su alegre compañía, me invade una sensación de vacío que me consume.	tristeza
186	Desde que mi pareja me informó que quiere separarse, me he sentido abrumado por una tristeza que parece haber nublado mi visión del futuro. Si bien entiendo que es lo mejor, me invade la nostalgia por la vida que teníamos y el miedo a enfrentar el mundo solo. Me cuesta imaginar cómo será mi vida sin ella a mi lado.	tristeza
187	Llevo semanas lidiando con una tristeza que parece haber apagado la chispa que solía iluminar cada uno de mis días. Cada logro, cada evento importante, cada momento que debería ser feliz, se ve empañado por esta sombra de melancolía que me acompaña a todas partes. Desearía poder deshacerme de este peso y volver a sentir alegría.	tristeza
188	Después de perder mi hogar en un incendio que consumió todo lo que había construido, me he sumido en una tristeza abrumadora. Cada objeto, cada rincón de mi antigua casa, me recuerda a los recuerdos y la seguridad que he perdido. Me siento desorientado y sin rumbo, y me cuesta imaginar cómo reconstruir mi vida desde cero.	tristeza
189	Desde que mi mejor amigo se mudó al otro lado del mundo por motivos laborales, me he sentido inundado por una tristeza que parece no tener fin. Extraño profundamente su presencia, sus consejos y su apoyo incondicional. Me cuesta adaptarme a esta nueva realidad y a veces me siento solo e incomprendido, a pesar de tener otros seres queridos.	tristeza
190	Llevo meses lidiando con una tristeza constante que parece haber nublado mi capacidad de disfrutar de los pequeños placeres de la vida. Cada logro, cada evento importante, cada momento que debería ser feliz, se ve empañado por esta sombra de melancolía que me acompaña a todas partes. Desearía poder deshacerme de este peso y volver a sentir entusiasmo.	tristeza
191	Después de terminar una relación significativa que me brindaba seguridad y estabilidad, me he sumido en una tristeza que parece consumirme por completo. Cada canción que solíamos escuchar juntos, cada lugar que visitábamos, me llena de nostalgia y dolor. Me cuesta imaginar mi vida sin esa persona y a veces me pregunto si alguna vez podré volver a amar.	tristeza
192	Desde que mi abuela falleció, he estado sumido en una tristeza que parece no tener final. Ella era la persona más importante en mi vida, mi mayor fuente de sabiduría, consuelo y apoyo incondicional. Ahora me siento desorientado y perdido, sin saber cómo llenar ese vacío que dejó su ausencia y su guía.	tristeza
193	Llevo semanas lidiando con una tristeza abrumadora que parece haber nublado mi capacidad de disfrutar de las cosas que solían hacerme feliz. Cada vez que pienso en mi situación actual, me invade una sensación de desesperanza y melancolía que me impide concentrarme en mis actividades diarias y hacer planes para el futuro.	tristeza
195	Desde que sufrí un ataque de pánico durante una presentación en mi trabajo, he desarrollado un miedo paralizante a enfrentar cualquier situación de estrés o exposición pública. Me cuesta mucho concentrarme en mis tareas y a menudo me evado de eventos sociales por temor a volver a experimentar una crisis de ansiedad.	miedo
196	Después de ser víctima de un delito violento, he experimentado un miedo abrumador a confiar en los demás. Me cuesta establecer nuevas conexiones y me mantengo a la defensiva, temeroso de volver a ser lastimado. Este miedo al rechazo y a la traición me ha aislado emocionalmente y me impide tener relaciones significativas.	miedo
197	Llevo meses lidiando con un miedo constante a enfrentar cambios importantes en mi vida. Cada vez que se presenta una oportunidad de crecimiento o un nuevo desafío, me lleno de angustia y ansiedad. Me cuesta adaptarme a las transiciones y a menudo me aferro a la seguridad de lo conocido, a pesar de que sé que necesito evolucionar.	miedo
198	Desde que sufrí un accidente que dejó secuelas en mi cuerpo, he desarrollado un miedo profundo a perder mi independencia. Me aterroriza la idea de depender de otros para realizar las actividades básicas y me esfuerzo al máximo por mantener el control sobre mi vida. Este miedo a la discapacidad me ha llevado a aislarme y a evitar situaciones que puedan poner en riesgo mi autonomía.	miedo
199	Después de ser víctima de acoso y abuso verbal en mi lugar de trabajo, he experimentado un miedo paralizante a enfrentar a mis superiores. Me cuesta mucho expresar mis opiniones y me mantengo en silencio, temeroso de ser juzgado o castigado. Este miedo al rechazo y a las consecuencias me ha afectado significativamente en mi desempeño laboral y en mi autoestima.	miedo
200	Llevo años lidiando con un miedo abrumador a no estar a la altura de las expectativas de los demás. Cada vez que me enfrento a un desafío, me invade la ansiedad y me paralizo, temiendo no cumplir con los estándares que se esperan de mí. Este miedo al fracaso me ha impedido arriesgarme y perseguir mis sueños, dejándome atrapado en una zona de confort.	miedo
201	Después de perder a mis padres en un accidente trágico, me he sumido en un miedo profundo a quedarme solo. Cada vez que uno de mis seres queridos se aleja, me invade la angustia y la preocupación de que puedan abandonarme o dejarme atrás. Este miedo a la soledad me ha llevado a aferrarme desesperadamente a las relaciones, incluso a aquellas que no son saludables.	miedo
202	Desde que sufrí abusos emocionales y físicos en mi infancia, he desarrollado un miedo constante a la intimidad y a establecer vínculos cercanos con otras personas. Me cuesta confiar en los demás y me mantengo a la defensiva, temeroso de volver a ser lastimado. Este miedo al rechazo y al abandono ha dificultado mis relaciones y mi capacidad de abrirme emocionalmente.	miedo
203	Llevo meses lidiando con un miedo paralizante a tomar decisiones importantes que puedan impactar mi futuro. Cada vez que debo elegir un camino, me invade la incertidumbre y el temor a equivocarme. Este miedo a las consecuencias me ha mantenido estancado y me impide avanzar en mi vida personal y profesional, a pesar de saber que necesito cambios.	miedo
204	Después de que mi pareja me amenazara con revelar información confidencial que podría arruinar mi carrera, he desarrollado un miedo profundo a las represalias. Vivo con la constante preocupación de que puedan hacerme daño o dañar a mis seres queridos si no cedo a sus exigencias. Este miedo a la violencia me ha dejado atrapado en una situación tóxica de la que me cuesta escapar.	miedo
205	Me levanto todos los días sintiendo que nada tiene sentido. Mi trabajo, mi familia, mis amigos... todo parece vacío. He intentado hobbies, he tratado de mantenerme ocupado, pero la tristeza no se va. Me siento atrapado en una nube que no me deja avanzar. Ni siquiera recuerdo cómo se siente ser feliz.	depresión
206	Perdí a mi mejor amigo hace seis meses y aún no puedo superarlo. Cada vez que escucho una canción que solíamos compartir, las lágrimas vienen sin que pueda detenerlas. Siento que una parte de mí murió con él, y no sé cómo llenar ese vacío.	tristeza
207	Tengo miedo cada vez que salgo de casa. La idea de que algo terrible pueda pasar me paraliza. Camino mirando a todos lados, como si alguien me estuviera siguiendo. No sé por qué me siento así, pero cada día es más difícil enfrentar el mundo exterior.	miedo
208	Últimamente no puedo dejar de pensar en cómo mi vida nunca salió como lo planeé. Cada vez que intento dar un paso adelante, algo me detiene. Me siento como un fracaso constante, atrapado en un ciclo que nunca termina. Me pregunto si todo este esfuerzo vale la pena.	depresión
209	El último mensaje que recibí de mi pareja fue hace semanas. Me dijo que necesitaba tiempo, pero nunca regresó. He revisado mi teléfono mil veces, esperando algo que no llega. Las noches son especialmente difíciles; el silencio me pesa más que nunca.	tristeza
210	Me despierto en medio de la noche con el corazón acelerado. Un sudor frío recorre mi cuerpo mientras recuerdo esa sensación de estar completamente solo en un lugar desconocido. La imagen de perderme y no encontrar el camino de vuelta me persigue incluso cuando estoy rodeado de gente.	miedo
211	Siento que estoy caminando en círculos, sin rumbo fijo. He perdido el interés en todo lo que solía disfrutar. La gente me dice que soy fuerte, pero yo no lo siento así. A veces me pregunto si realmente puedo seguir adelante o si simplemente estoy fingiendo ser alguien que no soy.	depresión
212	Mi familia solía reunirse todos los domingos. Ahora, esas reuniones se sienten vacías porque mi abuela ya no está. Era el corazón de nuestra familia, y su ausencia se nota en cada silencio incómodo y cada silla vacía en la mesa.	tristeza
213	Hay algo en la oscuridad que no me deja tranquilo. Cada sombra parece un peligro acechante. Sé que es irracional, pero no puedo evitar encender todas las luces de mi casa por las noches. El miedo a lo que no puedo ver me consume.	miedo
214	Hace poco me diagnosticaron una enfermedad crónica. Aunque trato de ser fuerte, la idea de que esto será para siempre me aplasta. Me cuesta imaginar un futuro en el que pueda ser feliz. Todo parece tan incierto y abrumador.	depresión
215	La última vez que hablé con mi hermano, discutimos por algo trivial. Ahora no nos hablamos, y siento que perdí una conexión que nunca podré recuperar. Cada vez que veo una foto suya, me invade la tristeza por no haber arreglado las cosas antes.	tristeza
216	Estoy en una nueva ciudad, lejos de mi familia y amigos. Todo es desconocido y me siento perdido. Cada vez que intento adaptarme, siento una presión en el pecho, como si estuviera fuera de lugar. Me da miedo no encontrar mi lugar aquí.	miedo
253	No puedo evitar sentir que mi vida no está yendo a ninguna parte. Todo parece estancado y sin propósito.	depresión
254	El olor del perfume de mi madre siempre me hace llorar. Me recuerda a los momentos felices que pasamos juntas antes de que ella falleciera.	tristeza
1165	Me cuesta dormir por el miedo a haga el ridículo.	miedo
217	Me siento como un espectador en mi propia vida. Las personas a mi alrededor parecen tener un propósito, un lugar al que pertenecen,\n    pero yo simplemente existo. Paso los días cumpliendo con obligaciones mecánicas: levantarme, trabajar, comer, dormir. No recuerdo\n    la última vez que sentí emoción genuina por algo, incluso cosas que antes me apasionaban. Mis amigos me invitan a salir y trato de poner una sonrisa\n    para no preocuparlos, pero todo lo que quiero es quedarme en mi cama y desaparecer. A veces me pregunto cómo sería si no estuviera aquí, si mi\n    ausencia haría alguna diferencia. Estoy agotado, no físicamente, sino mentalmente, como si cargar esta tristeza fuera un peso imposible de soltar.	depresión
218	Mi esposa y yo compartimos todo durante 25 años. Cada rincón de esta casa tiene un recuerdo de ella: la mesa donde desayunábamos, el sillón donde\n    leíamos juntos, incluso el jardín que ella cuidaba con tanto amor. Hace tres meses, ella falleció, y el silencio en esta casa es insoportable.\n    He intentado salir, distraerme con amigos, pero siempre termino regresando a este vacío que me recuerda cuánto la extraño. Hoy, intenté preparar su\n    receta de pastel de manzana favorita, y todo lo que conseguí fue llorar frente al horno mientras el olor me recordaba los días felices que nunca volverán.\n     Me pregunto si alguna vez podré volver a sentir alegría sin ella.	tristeza
219	El día que me despidieron de mi último trabajo, sentí que mi vida estaba derrumbándose. Ya había tenido problemas económicos antes,\n    pero esta vez el miedo era más profundo. Todas las noches, cuando me acuesto, no puedo evitar pensar en qué pasará si no encuentro otra fuente de\n    ingresos pronto. Mis ahorros están desapareciendo, y aunque trato de mantener la calma frente a mi familia, por dentro estoy aterrorizado.\n    Me despierto en medio de la noche pensando en las cuentas que no puedo pagar, en los sueños que tal vez nunca podré cumplir. Cada vez que reviso\n    mi correo esperando una respuesta a las solicitudes de empleo, siento un nudo en el estómago. Es como si estuviera atrapado en una tormenta, y no\n    sé si seré capaz de salir de ella.	miedo
220	Desde que mi pareja me dejó, siento que estoy viviendo en una especie de limbo. Pasamos cinco años juntos, planeando\n    un futuro que ahora parece una ilusión. Me despierto en las mañanas esperando ver su lado de la cama vacío, y el peso de esa\n    realidad me golpea como una ola. Intenté salir con amigos, pero cada conversación me recordaba las cosas que solíamos compartir juntos. Su risa, su manera\n     de mirar el mundo... todo eso me persigue. Hace poco, encontré una caja con sus cosas en el armario, y pasar por cada objeto\n    fue como revivir momentos felices que ahora se sienten como cuchillos. No sé cómo reconstruir mi vida sin ella. La idea de seguir adelante me parece imposible.	depresión
221	Hace unos meses, mi hijo se mudó a otro país para seguir sus sueños. Estoy orgulloso de él, pero no puedo evitar sentir un vacío que me duele cada\n    día. La casa se siente más grande, más silenciosa, más fría. Paso tiempo mirando las fotos que tomó antes de irse, recordando cómo solíamos pasar las\n     tardes juntos. Intento llamarlo para escuchar su voz, pero sé que está ocupado construyendo su nueva vida, y no quiero ser una carga. Ayer, encontré\n     su vieja chaqueta en el armario y me invadió una tristeza que no pude controlar. Sé que está feliz, pero no puedo evitar sentirme solo sin él.	tristeza
222	Desde hace un tiempo, siento que algo está mal en mi vida, aunque no puedo explicarlo. Salgo a trabajar, veo a mis amigos y hago lo posible\n    por mantener una rutina normal, pero hay un constante miedo en el fondo de mi mente. Es como si algo terrible estuviera por pasar, como si un desastre\n    estuviera esperando en la esquina. He tenido pesadillas recurrentes en las que pierdo todo lo que amo: mi familia, mi hogar, incluso mi salud. A veces\n     me quedo despierto toda la noche porque tengo miedo de cerrar los ojos y enfrentar esos sueños. Sé que probablemente nada de esto sea real, pero el miedo me controla y no sé cómo detenerlo.	miedo
223	A menudo me siento como un robot, haciendo lo que tengo que hacer sin ninguna conexión real con el mundo. Solía tener amigos cercanos, pero poco a\n    poco me he aislado porque no quiero ser una carga para ellos. En las noches, cuando estoy solo, mis pensamientos se vuelven oscuros. Recuerdo los errores\n    que he cometido, las oportunidades que dejé pasar, las veces que fallé a las personas que amo. Me pregunto si valgo algo, si hay un propósito para mí.\n    Estoy tan cansado de sentirme así, pero no sé cómo salir de este lugar. Parece que cada paso hacia adelante me hunde más.	depresión
224	Hace un año perdí a mi hermano menor en un accidente automovilístico. Desde entonces, cada vez que escucho el sonido de una sirena de ambulancia,\n     mi pecho se cierra y los recuerdos me invaden. Recuerdo el día del accidente como si fuera ayer: la llamada, la desesperación, el hospital.\n     Su habitación sigue intacta porque no tengo el corazón para mover nada. A veces entro, me siento en su cama y hablo con él, como si pudiera escucharme.\n      Pero no lo hace. Y eso me destroza una y otra vez. La vida sigue para todos los demás, pero para mí, el tiempo se detuvo ese día.	tristeza
225	Hace unos días, alguien tocó mi puerta a altas horas de la noche. No vi a nadie al mirar por la ventana, pero desde entonces no\n     puedo dormir bien. Cada pequeño ruido me pone en alerta, y siempre siento que alguien está observándome. Trato de convencerme de que fue solo\n     una coincidencia, que no hay razón para preocuparme, pero mi mente no se calma. Incluso durante el día, siento como si alguien me siguiera.\n     Estoy cansado de vivir con este miedo constante, pero no sé cómo deshacerme de él.	miedo
226	Desde hace meses no encuentro la motivación para levantarme de la cama. Solía disfrutar los pequeños placeres, como leer o caminar por el parque, pero\n     ahora todo parece tan inútil. Mi trabajo va en piloto automático; cumplo con las tareas, pero no siento ningún sentido de logro. En casa, la soledad me\n     consume. Los mensajes de mis amigos se acumulan sin respuesta porque no sé cómo explicarles lo que siento. Cada noche me pregunto si el siguiente día\n     será igual de vacío, y cada mañana confirmo que lo es.	depresión
227	Hace un año perdí a mi madre por una enfermedad que avanzó rápidamente. No tuve tiempo de asimilar lo que pasaba ni de despedirme adecuadamente.\n    Ahora, cada rincón de la casa me recuerda a ella. La silla donde se sentaba a leer, el perfume que aún queda en su habitación, los álbumes de fotos que\n    no me atrevo a abrir. A veces, siento que puedo oír su voz llamándome, pero luego la realidad me golpea. Me arrepiento de no haber pasado más tiempo con\n    ella, de no haberle dicho cuánto la quería.	tristeza
228	Desde que vi ese accidente en la autopista, no puedo dejar de pensar en lo frágil que es la vida. Cada vez que conduzco, mi corazón late con fuerza\n    y mi mente crea escenarios de lo que podría salir mal. Paso más tiempo mirando los espejos retrovisores que el camino frente a mí. Incluso he comenzado\n    a evitar rutas concurridas por miedo a que algo terrible ocurra. Aunque trato de convencerme de que todo estará bien, el temor no desaparece. Es como si\n     mi mente se aferrara a ese momento y no me dejara soltarlo.	miedo
229	Me siento como si estuviera atrapado en una habitación oscura sin salida. He intentado hablar con amigos sobre cómo me siento, pero sus respuestas\n    son siempre las mismas: "todo mejorará", "solo tienes que ser fuerte". Pero no es tan fácil. Siento que nadie realmente entiende lo que es cargar con\n    esta sensación de vacío constante. Hay días en los que ni siquiera puedo reunir la energía para comer o bañarme. Me pregunto si alguna vez sentiré algo\n     más que esta desesperanza abrumadora.	depresión
230	Mi mejor amiga y yo solíamos hacer todo juntas. Desde la escuela hasta los primeros trabajos, éramos inseparables. Pero un día dejó de contestar\n    mis mensajes. Intenté alcanzarla, pero siempre estaba ocupada o tenía alguna excusa. Finalmente, me enteré por otra persona que se había mudado a otra\n    ciudad y estaba empezando una nueva vida. No sé por qué no me lo dijo. Me siento traicionado y solo. El vacío que dejó en mi vida es algo que no sé cómo\n     llenar.	tristeza
231	Siempre he tenido miedo a las alturas, pero últimamente se ha vuelto insoportable. Incluso mirar desde el segundo piso de mi casa me pone nervioso.\n     Siento que el suelo podría desaparecer en cualquier momento y que caería al vacío. Este miedo irracional me ha llevado a evitar lugares altos, incluso\n     cuando sé que no hay peligro real. La idea de subirme a un avión o cruzar un puente me paraliza. A veces, incluso soñar con alturas me despierta en\n     medio de la noche, sudando y temblando.	miedo
232	He estado luchando con el sentimiento de no ser suficiente. No importa cuánto intente mejorar, siempre parece que no alcanzo las expectativas\n    de los demás ni las mías. En el trabajo, nunca es "excelente", siempre es "adecuado". En mi vida personal, no logro mantener relaciones porque\n    siento que no soy digno de amor. Estas inseguridades me consumen. Me despierto con una sensación de pesadez en el pecho y me voy a dormir con la\n    misma pregunta: ¿qué sentido tiene intentarlo si nunca soy suficiente?	depresión
233	El último día de clases de mi hijo fue hace una semana, y desde entonces la casa está en silencio. Estoy feliz de que haya logrado graduarse\n    y que esté planeando mudarse para seguir sus sueños, pero cada vez que pienso en el día en que finalmente se vaya, me invade una tristeza profunda.\n    He pasado tantos años cuidándolo, siendo parte de cada paso que daba, que ahora no sé quién seré sin él aquí. Ayer encontré un dibujo que hizo en\n    primer grado y no pude evitar llorar. Siento que estoy perdiendo una parte de mí.	tristeza
234	Hace un mes, alguien intentó robar en mi casa mientras estaba sola. Desde entonces, no puedo dormir bien. Cada ruido en la noche me hace saltar\n    de la cama, pensando que alguien ha entrado otra vez. He instalado más cerraduras y cámaras, pero el miedo no desaparece. Incluso durante el día,\n    siento que alguien me está vigilando. Salir a la calle me pone nerviosa, y al regresar siempre reviso cada rincón antes de relajarme. Este miedo\n    constante está afectando todo en mi vida, y no sé cómo detenerlo.	miedo
235	No importa lo que haga, siempre siento que estoy fracasando. Mi carrera está estancada, mis relaciones son superficiales y mi salud mental se\n    deteriora día tras día. Trato de convencerme de que todo mejorará, pero las mismas preguntas me atormentan cada noche: ¿Qué estoy haciendo con mi vida?\n    ¿Por qué no puedo encontrar la felicidad? Mi mente no se calla, y cada pensamiento es un recordatorio de lo poco que he logrado. Me siento como una sombra\n     de la persona que alguna vez soñé ser.	depresión
236	Hace un par de años, mi pareja y yo adoptamos un perro. Él era nuestro compañero de aventuras, nuestro confidente silencioso. Pero hace unos días,\n     tuvimos que despedirnos de él. Mi casa ahora está demasiado tranquila. Sus juguetes siguen en el rincón donde los dejó, y su cama vacía me recuerda\n     constantemente que ya no está aquí. Me encuentro llorando en los momentos más inesperados, como cuando veo un perro parecido en la calle o escucho el\n      sonido de un collar tintineando. Me siento perdido sin él.	tristeza
237	Cada vez que alguien se acerca demasiado a mí, me pongo en alerta. He tenido experiencias dolorosas en el pasado que me hicieron desconfiar de\n    las personas. Ahora, incluso cuando alguien muestra interés genuino en ser mi amigo o algo más, me invade un miedo irracional. Siento que si me abro\n    a ellos, eventualmente me lastimarán. Esto me ha llevado a evitar relaciones, a construir muros alrededor de mí mismo. Pero, en el fondo, deseo tener\n    conexiones reales. Este conflicto interno me está consumiendo.	miedo
238	Siento que todo lo que hago es inútil. No importa cuánto lo intente, siempre termino sintiéndome vacío. Es como si nada tuviera sentido, ni mi trabajo ni mi vida personal.	depresión
239	He estado llorando cada noche desde que perdí a mi gato. Era mi compañero y ahora la casa se siente tan vacía sin él. No puedo superar la tristeza de no tenerlo aquí.	tristeza
240	Cada vez que escucho un ruido extraño en la noche, siento que alguien está afuera de mi casa. No puedo dormir y me quedo despierto pensando en todas las cosas que podrían pasar.	miedo
241	La idea de enfrentar otro día me llena de desesperanza. Ya no disfruto las cosas que solían hacerme feliz, y siento que no tengo energía para nada.	depresión
242	Hace poco me encontré con fotos de mi ex. Pensé que estaba bien, pero todo el dolor volvió de golpe. Me doy cuenta de que aún no lo he superado.	tristeza
243	Me aterra la idea de perder mi trabajo. Cada vez que mi jefe me llama, siento que algo malo va a pasar. Este miedo constante no me deja tranquilo.	miedo
244	He intentado socializar más, pero siempre termino sintiéndome fuera de lugar. Es como si nadie realmente me entendiera, y eso me hace querer rendirme.	depresión
245	El otro día vi a un amigo que había perdido a su padre. Cuando lo vi, no pude evitar pensar en cómo sería perder al mío, y esa idea me rompió el corazón.	tristeza
246	Cada vez que subo a un elevador, siento que podría fallar. Mi corazón se acelera y apenas puedo respirar hasta que llego a mi destino.	miedo
247	Siento que he decepcionado a mi familia. No he logrado nada de lo que esperaban de mí, y esa carga pesa cada día más sobre mis hombros.	depresión
248	Vi una película que me recordó a mi infancia y a los momentos felices con mis abuelos. Ahora que ya no están, no puedo evitar llorar cada vez que pienso en ellos.	tristeza
249	Me asusta la idea de hablar en público. Solo pensar en estar frente a muchas personas me hace sudar y me paraliza por completo.	miedo
250	Me cuesta salir de la cama. Es como si el mundo fuera demasiado pesado para enfrentar, y prefiero quedarme en la oscuridad.	depresión
251	Hace días que no he recibido mensajes de mis amigos. Me siento olvidado y solo, como si no importara a nadie.	tristeza
252	Desde que escuché sobre el robo en mi vecindario, no me siento seguro en mi propia casa. Cierro todas las puertas y ventanas, pero sigo sintiendo miedo.	miedo
258	Cuando conduzco por carreteras estrechas, siento que en cualquier momento podría perder el control del auto. Esa idea me pone extremadamente nervioso.	miedo
259	No tengo energía para hacer nada. A veces me quedo mirando al techo durante horas, preguntándome si las cosas alguna vez mejorarán.	depresión
260	Extraño tanto a mi madre. Todo en esta casa me recuerda a ella, desde el aroma de su perfume hasta los platos que solía cocinar.	tristeza
261	Cada vez que voy al médico, siento que me dirán algo terrible. Incluso cuando estoy bien, el miedo me paraliza.	miedo
262	He perdido el interés por todo. Incluso mis hobbies favoritos ya no me traen alegría, y no sé cómo salir de esta sensación.	depresión
263	Hace unas semanas terminé una relación. Aunque sé que fue lo correcto, no puedo evitar llorar al recordar los buenos momentos que compartimos.	tristeza
264	Me da miedo contestar llamadas de números desconocidos. Siempre pienso que será una mala noticia o algo que no quiero enfrentar.	miedo
265	No tengo a nadie con quien hablar. La soledad se siente como un peso que me aplasta todos los días.	depresión
266	Recibí una llamada de un amigo de la infancia. Me recordó los tiempos felices, pero también me hizo darme cuenta de cuánto extraño esos días.	tristeza
267	Cuando camino solo por la noche, cada sombra me pone nervioso. No puedo evitar pensar que algo malo podría pasarme.	miedo
268	A veces pienso que sería mejor si simplemente desapareciera. Nadie parece notar cuando estoy presente o ausente.	depresión
269	Hoy vi una película que me recordó a mi abuelo. Terminé llorando al pensar en cuánto lo extraño y cuánto significaba para mí.	tristeza
270	Tengo una presentación importante mañana, y no puedo dejar de pensar en todos los errores que podría cometer. Me siento atrapado por el miedo.	miedo
271	No sé por qué me siento tan triste últimamente. Todo parece gris, y no importa lo que haga, esta sensación no desaparece.	depresión
272	Fui a visitar la casa donde crecí, pero todo había cambiado. Me hizo sentir una profunda tristeza al darme cuenta de que no puedo volver al pasado.	tristeza
273	Cada vez que escucho un trueno fuerte, mi corazón se acelera. Me siento como un niño pequeño de nuevo, con miedo de lo que no puedo controlar.	miedo
274	Me siento atrapado en una rutina que no me lleva a ningún lado. Cada día parece igual, y no puedo encontrar una salida.	depresión
275	Vi el álbum de fotos de mi boda y no pude evitar llorar. Pensar en cómo las cosas terminaron me llena de tristeza.	tristeza
276	He evitado viajar en avión durante años. La idea de estar tan alto y sin control me llena de un miedo irracional.	miedo
277	A veces siento que no importa cuánto lo intente, nunca lograré ser feliz. Es como si algo siempre faltara en mi vida.	depresión
278	Recibí una carta de un amigo que se mudó al extranjero. Me alegra saber de él, pero también me hace darme cuenta de cuánto lo extraño.	tristeza
279	Siempre me pongo nervioso al entrar a un estacionamiento vacío. Siento que alguien podría estar escondido esperándome.	miedo
280	No he podido dejar de pensar en todos mis errores del pasado. Es como si no pudiera perdonarme por nada, y eso me está hundiendo.	depresión
281	Pasé frente a la casa de mi abuela, y aunque ya no está, la nostalgia me golpeó con fuerza. La extraño tanto.	tristeza
282	He tenido pesadillas recurrentes sobre perder a alguien que amo. Me despierto sudando, con el corazón latiendo rápido, temiendo que sea real.	miedo
283	Siento que estoy atrapado en un ciclo sin fin. Me levanto, voy a trabajar, vuelvo a casa, pero no siento que mi vida avance en ninguna dirección.	depresión
284	Hoy vi el juguete favorito de mi hijo cuando era pequeño. Él ya no vive conmigo, y ese recuerdo me llenó de una tristeza que no puedo explicar.	tristeza
285	Siempre me pongo nervioso cuando cruzo un puente. No importa lo seguro que sea, no puedo evitar imaginar que algo terrible sucederá.	miedo
286	Es como si estuviera desconectado del mundo. Incluso cuando estoy rodeado de gente, me siento completamente solo y vacío.	depresión
287	Escuché una canción que solíamos cantar juntos, y no pude evitar llorar. Me recuerda todo lo que solía ser y ya no es.	tristeza
288	Tengo miedo de quedarme solo en casa por las noches. Cada pequeño ruido me pone alerta, como si algo o alguien estuviera ahí.	miedo
289	He perdido la capacidad de disfrutar las cosas. Nada parece importarme, y todo se siente como una obligación en lugar de algo que quiero hacer.	depresión
290	Hoy encontré una carta que me escribió mi mejor amiga antes de mudarse. No la he visto en años, y me duele pensar en cómo nuestras vidas se separaron.	tristeza
291	Me aterra caminar por callejones oscuros. Siempre siento que alguien podría aparecer de repente y hacerme daño.	miedo
292	No puedo dejar de pensar que estoy fallando en todo. Mis amigos parecen avanzar en la vida, pero yo estoy estancado, sin propósito.	depresión
293	El aniversario de la muerte de mi padre fue ayer, y pasé todo el día llorando. Lo extraño tanto que a veces duele respirar.	tristeza
294	Cuando estoy en un espacio cerrado sin ventanas, mi corazón se acelera. Me da miedo no poder salir si algo malo pasa.	miedo
295	Llevo semanas sintiéndome agotado emocionalmente. A veces siento que simplemente no puedo seguir, pero no sé cómo pedir ayuda.	depresión
296	Vi una foto vieja de mi familia y me di cuenta de cuánto hemos cambiado. Me llenó de nostalgia y tristeza por los tiempos que ya no volverán.	tristeza
297	Desde que vi una película de desastres, no puedo dejar de pensar en lo frágil que es nuestra vida. Cada vez que llueve fuerte, me pongo nervioso.	miedo
298	Me siento como si todo lo que hago no tuviera sentido. Aunque trato de mantenerme ocupado, siempre vuelvo a este sentimiento de inutilidad.	depresión
299	Pasé por el parque donde solíamos ir juntos, y el recuerdo de esos momentos felices me hizo llorar. No sé si alguna vez podré superarlo.	tristeza
300	Cada vez que uso las escaleras mecánicas, siento que podrían fallar. Es un miedo irracional, pero no puedo evitarlo.	miedo
301	No puedo evitar compararme con los demás y sentir que no estoy logrando nada. Este sentimiento me sigue día tras día.	depresión
302	Recibí un mensaje de cumpleaños de alguien que solía ser mi mejor amigo. Me hizo feliz y triste al mismo tiempo, porque me recordó cuánto hemos cambiado.	tristeza
1081	Me pesa mucho terminó la relación; todo el día he estado apagado.	tristeza
303	Siempre reviso dos veces las cerraduras antes de dormir. No importa lo seguro que sea mi vecindario, el miedo no desaparece.	miedo
304	Estoy cansado de intentar explicar cómo me siento a los demás. Nadie parece entender lo difícil que es salir adelante cada día.	depresión
305	Vi una vieja película que solíamos ver juntos cuando éramos niños. Me hizo sonreír por los recuerdos, pero también me llenó de tristeza.	tristeza
306	Tengo miedo de nadar en el mar. Incluso cuando estoy en aguas poco profundas, no puedo dejar de pensar en lo que podría estar debajo.	miedo
307	Siento que estoy perdiendo el control de mi vida. Cada día parece más difícil encontrar una razón para seguir adelante.	depresión
308	Encontré un cuaderno donde escribía cosas felices de mi pasado. Ahora esas mismas palabras me hacen llorar porque extraño esos tiempos.	tristeza
309	Siempre me siento incómodo al estar en lugares muy llenos. Me asusta la idea de no poder salir rápido si algo sucede.	miedo
310	A veces siento que el esfuerzo no vale la pena. Por más que intento mejorar, siempre termino en el mismo lugar.	depresión
311	Hoy vi la chaqueta que mi hermano solía usar. Me recordó todos los momentos que compartimos antes de que se mudara lejos.	tristeza
312	Siempre que escucho ruidos fuertes por la noche, pienso que alguien está tratando de entrar a mi casa. No puedo dormir con tranquilidad.	miedo
313	No sé qué hago mal, pero siempre termino sintiéndome vacío. Todo lo que me rodea parece carecer de sentido.	depresión
314	Encontré el libro que mi pareja y yo leíamos juntos. Solo mirarlo me llenó de tristeza porque me recordó cuánto lo extraño.	tristeza
315	Tengo miedo de subir a un avión. Solo pensar en volar me hace sudar y sentirme paralizado, aunque sé que es seguro.	miedo
316	Últimamente me siento tan desconectado de todo. Mis amigos y mi familia intentan animarme, pero nada parece funcionar.	depresión
317	Hoy limpié el escritorio de mi hijo, y encontré uno de sus dibujos antiguos. No pude evitar llorar al recordar lo rápido que ha crecido.	tristeza
318	Cada vez que cruzo una calle concurrida, siento que podría pasar algo terrible. No importa cuán atento sea, el miedo siempre está ahí.	miedo
319	La rutina diaria me está agotando. No importa cuánto lo intente, no puedo encontrar motivación para seguir adelante.	depresión
320	Vi una película que solíamos ver juntos cuando éramos adolescentes. Me hizo reír y llorar al mismo tiempo, recordando lo mucho que hemos cambiado.	tristeza
321	No puedo estar en un lugar lleno de gente sin sentir que algo malo podría pasar. Este miedo me hace evitar eventos sociales.	miedo
322	A veces paso horas mirando por la ventana, pensando en lo diferente que podría haber sido mi vida si hubiera tomado otras decisiones.	depresión
323	Recibí una llamada de un amigo que no veía desde hace años. Me alegró escucharlo, pero también me hizo darme cuenta de cuánto lo extraño.	tristeza
324	Cada vez que subo en un ascensor, imagino que podría quedarse atascado. Este pensamiento me pone nervioso y hace que el viaje sea incómodo.	miedo
325	Me siento atrapado en un bucle de pensamientos negativos. Por más que trato de distraerme, siempre vuelvo al mismo lugar oscuro.	depresión
326	Hoy pasé por el parque donde solía ir con mi abuelo. El lugar está igual, pero sin él ya no se siente lo mismo.	tristeza
327	Cuando camino solo en calles desiertas, siempre miro hacia atrás, esperando no encontrar a alguien siguiéndome. Es irracional, pero no puedo evitarlo.	miedo
328	Siento que estoy fallando en todo. Mis amigos tienen éxito en sus vidas, mientras yo estoy atrapado en el mismo lugar sin avanzar.	depresión
329	Vi un álbum de fotos de mi infancia y me llenó de nostalgia. Extraño los tiempos simples, cuando todo parecía tan fácil.	tristeza
330	Siempre que escucho el timbre de la puerta, pienso que puede ser alguien peligroso. Este miedo me hace dudar antes de abrir.	miedo
331	No puedo evitar sentir que nada de lo que hago tiene importancia. Es como si mi vida no tuviera dirección ni propósito.	depresión
332	Encontré un viejo regalo de cumpleaños que me dio un amigo que ya no está en mi vida. Me hizo darme cuenta de cuánto lo extraño.	tristeza
333	Tengo miedo de caminar cerca de perros grandes. Aunque nunca me han hecho daño, la idea de que puedan atacarme me aterra.	miedo
334	Me siento vacío por dentro, como si una parte de mí estuviera perdida. Incluso las cosas que solían hacerme feliz ya no tienen el mismo efecto.	depresión
335	Hoy escuché el piano que solía tocar mi abuela. Me trajo tantos recuerdos, y no pude evitar llorar al pensar en ella.	tristeza
336	Me pongo muy nervioso al cruzar puentes altos. Siempre imagino que algo podría salir mal, y no puedo evitar que el miedo me paralice.	miedo
337	A veces me pregunto si alguna vez seré feliz de nuevo. Es como si la tristeza hubiera tomado el control de mi vida.	depresión
338	Hoy encontré un video de mi familia durante unas vacaciones. Me hizo sonreír, pero también me llenó de tristeza porque esos momentos ya no volverán.	tristeza
339	Siempre reviso detrás de mí cuando camino en estacionamientos oscuros. No puedo evitar sentir que alguien podría estar siguiéndome.	miedo
340	Me despierto cada mañana sin ganas de hacer nada. Incluso las tareas más simples se sienten como un gran esfuerzo.	depresión
341	Vi el regalo que compré para mi ex pareja. Nunca llegué a dárselo, y ahora solo me recuerda lo que perdimos.	tristeza
342	Cada vez que veo noticias de accidentes, me aterra la idea de que algo similar pueda pasarme a mí o a mis seres queridos.	miedo
343	He perdido todo interés en mi trabajo. Antes me apasionaba, pero ahora solo lo hago porque tengo que hacerlo, sin ninguna motivación.	depresión
344	Hoy me encontré con una carta que escribí cuando era niño. Me hizo recordar los sueños que tenía y cómo las cosas no salieron como esperaba.	tristeza
345	Cuando camino cerca de una carretera muy transitada, siempre imagino que podría ocurrir un accidente. Este pensamiento me pone muy nervioso.	miedo
346	A veces me siento tan pequeño, como si no tuviera ningún impacto en el mundo. Es un pensamiento constante que no puedo ignorar.	depresión
347	El otro día, una amiga me recordó algo divertido que solíamos hacer juntas. Me hizo reír, pero también me dio tristeza porque ya no compartimos esos momentos.	tristeza
348	Tengo miedo de perder mi empleo. La incertidumbre de no saber qué pasaría después me mantiene despierto por las noches.	miedo
349	Todo parece estar fuera de mi alcance. Cada vez que intento mejorar algo en mi vida, me siento más atrapado y sin esperanza.	depresión
350	Escuché la voz de mi abuelo en una grabación antigua. Me hizo recordar cuánto lo extraño y desearía poder hablar con él otra vez.	tristeza
351	Cuando escucho pasos detrás de mí en la calle, me invade un miedo irracional de que algo malo pueda suceder.	miedo
352	Últimamente, siento que cada día es igual al anterior. No hay emoción ni cambios, solo una rutina monótona que me está consumiendo.	depresión
353	Hoy pasé por el café donde solíamos ir. Me senté en la misma mesa y no pude evitar sentir un vacío al estar solo.	tristeza
354	Siempre que hay un apagón, me asusta quedarme en la oscuridad total. Incluso los ruidos más pequeños me ponen nervioso.	miedo
355	Me siento desconectado de las personas que me rodean. Es como si estuviera presente físicamente, pero mi mente estuviera en otro lugar.	depresión
356	Encontré un viejo mensaje de texto de mi madre. Fue reconfortante leerlo, pero también doloroso porque ya no puedo hablar con ella.	tristeza
357	Cuando manejo en carreteras desiertas por la noche, no puedo evitar imaginar que alguien podría aparecer de repente frente a mi auto.	miedo
358	Cada vez que intento iniciar algo nuevo, termino sintiendo que no soy lo suficientemente bueno. Este pensamiento me paraliza y no me deja avanzar.	depresión
359	Miré una vieja película que solía ver con mi hermana cuando éramos niños. Me hizo recordar esos tiempos felices que extraño tanto.	tristeza
360	Me siento incómodo en espacios cerrados, especialmente en lugares sin ventanas. La idea de no poder salir rápido si algo pasa me aterra.	miedo
361	A veces tengo días en los que siento que el mundo sería mejor sin mí. Es una sensación que me cuesta explicar, pero está ahí.	depresión
362	Hoy escuché el sonido de las olas del mar y me recordó nuestras vacaciones familiares. Me hizo feliz por un momento, pero también me llenó de tristeza.	tristeza
363	Cuando estoy en un cine, siempre pienso en qué haría si algo malo pasara. No puedo evitar imaginar posibles escenarios de peligro.	miedo
364	Siento que nada de lo que hago tiene impacto. Todo parece vacío, como si mis esfuerzos no importaran.	depresión
365	Hoy encontré una foto vieja de mi familia durante una cena. Me hizo sonreír, pero también me llenó de tristeza porque no estamos todos juntos ahora.	tristeza
366	Siempre me asusta entrar a un túnel largo. La idea de quedar atrapado me llena de ansiedad y no puedo evitarlo.	miedo
367	A veces paso días sin hablar con nadie. La soledad me pesa más de lo que puedo soportar, pero no sé cómo pedir ayuda.	depresión
368	Vi el columpio donde mi hermano y yo solíamos jugar de niños. Me quedé mirándolo, pensando en lo rápido que todo cambió.	tristeza
369	Cuando escucho truenos fuertes por la noche, me cubro con las cobijas y no puedo dormir. Es un miedo irracional, pero no puedo evitarlo.	miedo
370	Últimamente no tengo ganas de hacer nada. Todo parece tan difícil, y simplemente no tengo la energía para enfrentar el día.	depresión
371	Encontré un regalo que me dio mi abuelo antes de fallecer. Me hizo recordar cuánto lo extraño y desearía que aún estuviera aquí.	tristeza
372	Cada vez que veo un edificio muy alto, siento vértigo incluso desde lejos. No puedo evitar imaginar lo que podría pasar si estuviera en la cima.	miedo
373	La sensación de fracaso nunca me deja. Por más que trato de avanzar, siempre siento que no estoy logrando nada.	depresión
374	Vi un juguete que pertenecía a mi hija cuando era pequeña. Ahora ya es adulta, pero ese pequeño objeto me hizo llorar al recordar esos días.	tristeza
375	Me da miedo cruzar puentes. Incluso cuando estoy en el auto, siento que algo podría salir mal en cualquier momento.	miedo
376	Me siento invisible para todos a mi alrededor. Es como si mi existencia no significara nada para nadie.	depresión
377	Hoy escuché una canción que solía cantar con mi madre. Me llenó de nostalgia y tristeza porque ya no puedo compartir esos momentos con ella.	tristeza
378	Siempre reviso las puertas varias veces antes de salir de casa. Me aterra la idea de que alguien pueda entrar mientras no estoy.	miedo
379	No importa cuánto intente animarme, siempre vuelvo a este estado de apatía. Es como si la tristeza fuera mi estado natural.	depresión
380	Pasé por la casa donde crecí y me di cuenta de cuánto ha cambiado. No pude evitar sentirme triste por los recuerdos que dejé atrás.	tristeza
381	Tengo miedo de quedarme atrapado en un elevador. Cada vez que uso uno, no puedo evitar pensar en todas las cosas que podrían fallar.	miedo
382	Siento que estoy solo, incluso cuando estoy rodeado de personas. Nadie parece entender cómo me siento realmente.	depresión
383	Hoy vi un álbum de fotos viejas de mi familia. Las imágenes me trajeron recuerdos felices, pero también una tristeza profunda.	tristeza
384	Cuando escucho ruidos extraños en la noche, me congelo de miedo. Incluso después de revisar la casa, no puedo relajarme.	miedo
385	A veces me pregunto si alguien notaría si desapareciera. Esta sensación de insignificancia me consume.	depresión
386	Encontré una prenda que pertenecía a mi abuela. El aroma que aún conservaba me hizo llorar al recordar cuánto la extraño.	tristeza
387	Siempre me asusta estar en un lugar lleno de gente. Me da miedo que algo malo pase y no pueda escapar a tiempo.	miedo
388	No puedo dejar de pensar que mi vida no tiene propósito. Es un pensamiento que me sigue a todas partes, y no sé cómo cambiarlo.	depresión
389	Recibí un mensaje de cumpleaños de un amigo que ya no está cerca. Me hizo feliz, pero también me recordó lo mucho que lo extraño.	tristeza
390	Me da miedo usar escaleras muy empinadas. Cada paso me hace sentir que podría caer en cualquier momento.	miedo
391	Cada día me siento más cansado, como si cargar esta tristeza me estuviera robando toda mi energía.	depresión
392	Hoy vi el lugar donde solíamos pasar tiempo juntos. Me quedé mirando el espacio vacío, sintiendo cómo los recuerdos me invadían.	tristeza
393	Tengo miedo de ir al médico. Siempre pienso que me darán malas noticias, incluso cuando no hay razón para preocuparme.	miedo
394	Siento que no importa cuánto lo intente, siempre estoy fallando. Es como si la vida estuviera en mi contra.	depresión
445	No sé cómo explicar este vacío que siento. Es como si nada de lo que haga tuviera importancia.	depresión
395	Encontré una foto de mi antiguo grupo de amigos. Me hizo recordar los momentos felices que compartíamos, pero ahora todo ha cambiado.	tristeza
396	Me da miedo dormir con la luz apagada. Incluso a mi edad, siento que algo puede salir de la oscuridad.	miedo
397	Últimamente no encuentro razones para sonreír. Todo parece sombrío y vacío.	depresión
398	Hoy limpié el armario y encontré una chaqueta que pertenecía a mi papá. Me recordó cuánto lo extraño y cuánto desearía que estuviera aquí.	tristeza
399	Cuando estoy solo en el ascensor, siempre imagino que podría detenerse de repente. Este pensamiento me hace sentir atrapado.	miedo
400	No tengo fuerzas para hacer nada. Incluso las tareas más simples se sienten como un desafío imposible.	depresión
401	Vi un juguete que solía pertenecer a mi hijo cuando era pequeño. Me hizo recordar su infancia y cuánto han cambiado las cosas.	tristeza
402	Cada vez que manejo de noche, siento que algo podría aparecer de la nada. Este miedo me pone muy nervioso.	miedo
403	A veces siento que todo sería más fácil si simplemente no estuviera aquí. Es un pensamiento recurrente que no sé cómo controlar.	depresión
404	Hoy pasé por un lugar donde solía ir con mi mejor amigo. Me detuve un momento, recordando cuánto extraño esas charlas.	tristeza
405	Siempre me preocupa dejar la estufa encendida. Incluso después de revisarla varias veces, no puedo dejar de pensar en ello.	miedo
406	Cada mañana me despierto sintiendo que estoy perdiendo el control de mi vida. Es como si todo se estuviera desmoronando.	depresión
407	Encontré una carta que escribí hace años para alguien especial. Nunca se la di, y ahora solo me recuerda lo que no fue.	tristeza
408	Cuando escucho pasos detrás de mí en la calle, mi mente inmediatamente imagina lo peor. No puedo evitar sentir miedo.	miedo
409	Últimamente no veo el sentido en nada. Es como si mi vida no tuviera un propósito claro.	depresión
410	Hoy vi una vieja película que solía ver con mi abuela. Me hizo recordar cuánto la extraño y los momentos que compartimos.	tristeza
411	Me da miedo cruzar calles muy transitadas. Siempre pienso que un auto podría aparecer de repente y no detenerse.	miedo
412	Siento que estoy atrapado en una rutina que nunca cambia. Es como si mi vida estuviera estancada.	depresión
413	Escuché la canción que solía tocar mi hermana en el piano. No pude evitar llorar al recordar cómo llenaba la casa de música.	tristeza
414	Siempre me pongo nervioso en lugares cerrados. Me asusta la idea de no tener una salida rápida.	miedo
415	Me despierto cada día sintiendo que no tengo energía para enfrentar el mundo. Es una sensación que no me deja.	depresión
416	Hoy vi una carta de cumpleaños que mi abuelo me escribió hace años. Su letra me hizo llorar, recordando cuánto lo extraño.	tristeza
417	Cuando manejo en carreteras desiertas, siento que algo podría salir mal. Este miedo hace que todo el trayecto sea incómodo.	miedo
418	A veces me siento tan desconectado de todo que me pregunto si alguien notaría si no estuviera aquí.	depresión
419	Vi un álbum de fotos antiguas y recordé cómo solíamos reír juntos. Ahora esos recuerdos solo traen lágrimas.	tristeza
420	Me da miedo quedarme dormido cuando estoy solo en casa. Siempre imagino que algo podría pasar mientras no estoy consciente.	miedo
421	Últimamente siento que no soy suficiente para nadie. Esta sensación de insuficiencia me sigue a todas partes.	depresión
422	Hoy encontré un viejo reloj que pertenecía a mi abuelo. Me recordó los días en que pasábamos horas conversando.	tristeza
423	Cuando entro a un estacionamiento vacío, no puedo evitar sentir que alguien podría estar escondido, observándome.	miedo
424	Siento que estoy perdiendo mi tiempo en todo lo que hago. No encuentro sentido en seguir adelante.	depresión
425	Hoy pasé por el parque donde solíamos jugar de niños. Ahora todo está vacío, y me duele pensar en cómo cambió todo.	tristeza
426	Me da miedo caminar cerca de construcciones. Siempre imagino que algo podría caer sobre mí.	miedo
427	Me despierto cada día sin ganas de salir de la cama. Incluso las cosas simples parecen demasiado difíciles.	depresión
428	Vi una vieja carta que me escribió mi mejor amigo antes de mudarse. Me llenó de nostalgia y tristeza al recordar cuánto lo extraño.	tristeza
429	Siempre que escucho un ruido fuerte en la noche, pienso que alguien podría estar tratando de entrar a mi casa.	miedo
430	No puedo dejar de pensar en cómo mi vida no está donde quisiera. Este pensamiento no me deja en paz.	depresión
431	Hoy encontré un álbum de fotos de mi infancia. Me hizo sonreír, pero también me dejó una sensación de vacío por todo lo que he perdido.	tristeza
432	Cuando camino en calles oscuras, no puedo evitar mirar constantemente hacia atrás. Siento que alguien podría estar siguiéndome.	miedo
433	Últimamente me siento como una carga para todos. Es como si mi presencia no fuera necesaria.	depresión
434	Encontré un regalo que me hizo mi abuela antes de fallecer. Me recordó cuánto la extraño y cuánto desearía que estuviera aquí.	tristeza
435	Me aterra la idea de hablar en público. Solo pensar en ello me pone ansioso y me llena de miedo.	miedo
436	No sé por qué me siento tan cansado emocionalmente. Es como si cargar con este peso me estuviera desgastando.	depresión
437	Hoy vi una silla vacía en el comedor que solía ocupar mi padre. Me hizo pensar en todos los momentos que ya no podemos compartir.	tristeza
438	Cada vez que escucho un crujido en la casa, siento que algo malo podría estar pasando. No puedo evitar imaginar escenarios aterradores.	miedo
439	Me siento atrapado en una rutina que no tiene fin. Cada día parece una copia del anterior, sin cambios.	depresión
440	Pasé por una tienda que solíamos visitar juntos. Me detuve en la entrada, recordando cuánto disfrutábamos esos momentos.	tristeza
441	Siempre reviso las cerraduras antes de dormir, pero incluso entonces me cuesta sentirme seguro.	miedo
442	A veces me siento como un espectador en mi propia vida. Es como si estuviera presente, pero nada realmente me afecta.	depresión
443	Hoy vi un video que grabamos juntos hace años. Me hizo reír al principio, pero luego terminé llorando al recordar cuánto extraño esos tiempos.	tristeza
444	Cuando subo a un avión, no puedo dejar de pensar en todos los posibles problemas que podrían ocurrir. Es un miedo constante.	miedo
446	Encontré un viejo regalo de cumpleaños que me dio mi madre. Me hizo recordar cuánto significaba para mí y cuánto la extraño.	tristeza
447	Siempre me pongo nervioso en los ascensores. La idea de quedar atrapado me asusta más de lo que puedo controlar.	miedo
448	Cada día siento que estoy decepcionando a las personas que me rodean. Este pensamiento no me deja descansar.	depresión
449	Hoy vi una foto antigua de mi hermana y yo cuando éramos niños. Me hizo extrañar esos momentos simples y felices.	tristeza
450	Me da miedo quedarme atrapado en el tráfico. Siempre pienso que algo malo podría pasar mientras no puedo moverme.	miedo
451	Últimamente, siento que estoy cargando un peso que no puedo soltar. No importa lo que haga, siempre está ahí.	depresión
452	Pasé por un restaurante donde solíamos comer juntos. No pude entrar porque los recuerdos eran demasiado dolorosos.	tristeza
453	Cuando escucho sirenas en la distancia, mi mente inmediatamente imagina lo peor. Es un miedo que no puedo controlar.	miedo
454	Siento que no estoy logrando nada en mi vida. Todos parecen avanzar menos yo.	depresión
455	Hoy vi un lugar donde solía ir con mis amigos. Me llenó de nostalgia y tristeza recordar esos días.	tristeza
456	Siempre que estoy solo en casa por la noche, imagino que alguien podría estar observándome desde fuera.	miedo
457	Últimamente, siento que no tengo nada por lo que levantarme en las mañanas. Todo se siente igual.	depresión
458	Vi un viejo juguete que me regalaron en mi infancia. Me hizo pensar en lo simple que era todo antes y cuánto extraño esos tiempos.	tristeza
459	Me aterra la idea de perder el control en situaciones públicas. Siempre imagino lo peor cuando estoy en una multitud.	miedo
460	Me siento como si estuviera atrapado en un ciclo de tristeza y desesperación. No importa lo que haga, no puedo salir de esto.	depresión
461	Encontré una caja de recuerdos de mi infancia. Aunque fue lindo verlos, me dejó una sensación de vacío y añoranza.	tristeza
462	Cuando camino por calles vacías, siempre pienso que algo malo podría suceder. Este miedo no me deja tranquilo.	miedo
463	A veces siento que no soy suficiente para las personas que me rodean. Este pensamiento me acompaña todo el día.	depresión
464	Hoy escuché una canción que mi mamá solía cantar. Me llenó de tristeza y recuerdos de los momentos que compartíamos.	tristeza
465	Cada vez que escucho un ruido extraño, mi mente inmediatamente imagina situaciones de peligro. Es un miedo constante.	miedo
466	Me cuesta mucho encontrar alegría en las cosas que solían hacerme feliz. Todo se siente tan vacío.	depresión
467	Vi un mensaje antiguo de un amigo con quien ya no hablo. Me hizo darme cuenta de cuánto extraño nuestras conversaciones.	tristeza
468	Me da miedo manejar en carreteras muy transitadas. Siempre pienso que podría ocurrir un accidente.	miedo
469	Siento que estoy perdiendo el control de mi vida. Cada día es más difícil encontrar una razón para seguir adelante.	depresión
470	Pasé por la casa donde vivía de niño. Me detuve por un momento, recordando todo lo que solía ser, y sentí una profunda tristeza.	tristeza
471	Siempre reviso varias veces la cerradura de la puerta antes de dormir. El miedo a que alguien entre me mantiene alerta.	miedo
472	Cada noche me acuesto pensando en lo poco que he logrado. Este pensamiento me persigue y no me deja descansar.	depresión
473	Hoy vi una foto de mis padres en su juventud. Me hizo pensar en lo rápido que pasa el tiempo y cuánto extraño esos días.	tristeza
474	Cuando estoy en lugares oscuros, siento que algo podría salir de la nada. No puedo evitar sentirme nervioso.	miedo
475	Últimamente, siento que mi vida está en pausa. Todos avanzan, pero yo estoy atrapado en el mismo lugar.	depresión
476	Hoy encontré un regalo que me dio un viejo amigo. Me recordó cuánto significaba para mí y cuánto lo extraño ahora.	tristeza
477	Siempre me preocupa dejar algo encendido en casa. Este pensamiento no me deja tranquilo incluso cuando estoy fuera.	miedo
478	A veces me siento como si todo lo que hago fuera insignificante. Esta sensación me sigue a donde quiera que vaya.	depresión
479	Vi una película que solía ver con mi hermana cuando éramos niños. Me hizo llorar al recordar esos tiempos.	tristeza
480	Cuando viajo en transporte público, no puedo evitar pensar en situaciones peligrosas. Siempre estoy en alerta.	miedo
481	Siento que estoy fallando constantemente. Incluso las cosas pequeñas parecen ser demasiado para mí.	depresión
482	Pasé por un parque donde jugaba con mis amigos de niño. Todo parecía tan pequeño ahora, pero el recuerdo me llenó de tristeza.	tristeza
483	Cuando escucho pasos detrás de mí en la calle, mi corazón late más rápido. No puedo evitar sentir miedo.	miedo
484	A veces siento que estoy atrapado en un pozo sin fondo. Todo lo que hago parece inútil, y no importa cuánto lo intente, no puedo salir. Mis amigos y mi familia intentan ayudarme, pero no entienden cómo es sentirse así. He empezado a evitar a todos porque no quiero que vean en qué me he convertido.	depresión
485	Perdí a mi madre hace un año y todavía no puedo superarlo. Todo me la recuerda: el olor de su perfume, las canciones que solía cantar, incluso los platos que cocinaba. Siento que una parte de mí se fue con ella, y no sé cómo llenar ese vacío.	tristeza
486	Últimamente, tengo miedo de quedarme solo en casa. Cada pequeño ruido me pone nervioso, como si algo malo estuviera a punto de suceder. Incluso durante el día, me encuentro revisando puertas y ventanas varias veces para asegurarme de que todo esté cerrado.	miedo
487	Me siento como si mi vida se estuviera desmoronando. Antes tenía metas y sueños, pero ahora no tengo la energía para perseguir nada. Paso los días en la cama, viendo cómo el tiempo se escapa mientras me siento cada vez más vacío.	depresión
488	Vi un video antiguo de mi familia cuando estábamos de vacaciones. Todos estábamos felices, y parecía que nada podía ir mal. Ahora, al mirarlo, solo siento tristeza porque esas personas ya no están, y esos momentos son solo recuerdos lejanos.	tristeza
489	Cada vez que salgo a caminar por la noche, siento que alguien podría estar siguiéndome. No importa cuánto intente convencerme de que estoy seguro, no puedo evitar mirar constantemente hacia atrás, esperando no ver a nadie.	miedo
490	El simple hecho de levantarme de la cama se siente como una hazaña. No tengo interés en las cosas que antes me apasionaban, y cada día parece más oscuro que el anterior. Me siento como un espectador en mi propia vida.	depresión
491	Hoy encontré un viejo álbum de fotos. Ver esas imágenes me llenó de nostalgia, pero también de una profunda tristeza al darme cuenta de cuánto han cambiado las cosas. Extraño esos días felices que ahora parecen tan lejanos.	tristeza
492	Cuando estoy en espacios cerrados, siento que no puedo respirar. Mi corazón comienza a latir rápidamente y mi mente se llena de pensamientos de pánico, como si algo terrible fuera a suceder. No sé cómo controlar este miedo.	miedo
493	Siento que he perdido el control de mi vida. Mis días se sienten vacíos, y no importa cuánto intente animarme, siempre vuelvo a este estado de desesperanza. Es como si estuviera atrapado en un ciclo sin fin.	depresión
494	Hoy intenté cocinar la receta favorita de mi hermano, pero terminé llorando en la cocina porque me recordó cuánto lo extraño. Era la persona con la que compartía todo, y su ausencia me duele más de lo que puedo soportar.	tristeza
495	Me aterra subirme a un avión. Aunque sé que es seguro, mi mente no puede evitar imaginar todos los posibles escenarios en los que algo podría salir mal. Este miedo me impide viajar y explorar el mundo.	miedo
496	Me siento desconectado de todos a mi alrededor. Mis amigos y mi familia intentan acercarse, pero no saben cómo ayudarme. A veces creo que sería mejor si simplemente me dejaran solo.	depresión
497	Pasé por el parque donde solía jugar con mi abuelo. Me detuve un momento y sentí una oleada de tristeza al recordar cuánto lo extraño. Ese lugar ya no se siente igual sin él.	tristeza
498	Desde que escuché sobre el robo en mi vecindario, no puedo dormir bien. Cada ruido en la noche me pone en alerta, y a menudo me quedo despierto pensando en cómo proteger a mi familia si algo sucediera.	miedo
499	A veces siento que mi vida no tiene propósito. No importa cuánto lo intente, siempre termino sintiéndome vacío. Es como si todo a mi alrededor careciera de sentido.	depresión
500	Hoy encontré una carta que me escribió mi mejor amiga antes de mudarse. Al leerla, no pude evitar llorar porque me di cuenta de cuánto la extraño y de cómo nuestras vidas han cambiado desde entonces.	tristeza
501	Cuando estoy en lugares altos, no puedo evitar sentir que algo podría salir mal. Mi mente se llena de imágenes de caídas, y el miedo me paraliza por completo.	miedo
502	Siento que estoy fallando constantemente. No importa cuánto esfuerzo ponga, siempre termino decepcionándome a mí mismo y a los demás. Este pensamiento me sigue a todas partes.	depresión
503	Escuché una canción que mi madre solía cantar cuando yo era niño. Me llenó de nostalgia, pero también de una tristeza profunda porque ya no puedo escuchar su voz en persona.	tristeza
504	Siempre que cruzo un puente, siento que algo podría salir mal. Mi corazón late con fuerza y no puedo esperar a llegar al otro lado.	miedo
505	He intentado hablar con mis amigos sobre cómo me siento, pero nadie parece entender. Me siento cada vez más solo y atrapado en mi propia mente.	depresión
506	Pasé por el restaurante donde solíamos cenar juntos. Ver nuestra mesa vacía me llenó de lágrimas y recuerdos de todo lo que compartimos.	tristeza
507	Cuando manejo por calles solitarias, siento que algo podría suceder en cualquier momento. Mi mente no deja de imaginar accidentes.	miedo
508	Nada de lo que hago parece tener sentido. Mis días son una repetición constante de vacío y desesperanza.	depresión
509	Encontré una caja con cartas antiguas de mi abuela. Leer sus palabras fue hermoso, pero también me rompió el corazón al recordar cuánto la extraño.	tristeza
510	Siempre que escucho pasos detrás de mí en la noche, mi cuerpo se pone tenso. Siento que alguien podría estar siguiéndome.	miedo
511	No importa cuánto intente motivarme, siempre termino sintiéndome exhausto y sin energía para hacer nada.	depresión
512	Hoy vi la foto de mi boda y no pude evitar llorar. Pensé que sería el comienzo de algo eterno, pero ahora solo me recuerda lo que perdí.	tristeza
513	Desde que tuve ese susto en el elevador, me aterra usar uno. Siento que podría quedar atrapado cada vez que las puertas se cierran.	miedo
514	Siento que cada decisión que tomo es un error. Estoy perdiendo la confianza en mí mismo, y cada día parece más difícil seguir adelante.	depresión
515	Al escuchar esa canción que solíamos cantar juntos, no pude contener las lágrimas. Me recordó todo lo que éramos y lo que nunca seremos.	tristeza
516	El sonido de una tormenta me pone nervioso. Cada trueno hace que mi mente imagine lo peor que podría pasar.	miedo
517	No sé cómo explicar este vacío constante. Es como si algo dentro de mí estuviera roto y no pudiera arreglarlo.	depresión
518	Hoy intenté visitar el parque donde solíamos caminar juntos. Pero me detuve en la entrada, incapaz de enfrentar los recuerdos.	tristeza
519	Cuando estoy en multitudes, siento que no puedo respirar. El miedo de no tener una salida me paraliza por completo.	miedo
520	He dejado de intentar explicarme a los demás. Parece que nadie entiende cómo es sentirse tan inútil y perdido.	depresión
521	Vi una carta que me escribió mi mejor amigo hace años. Me recordó los tiempos felices, pero también lo mucho que lo extraño ahora.	tristeza
522	Cruzar puentes altos siempre me llena de ansiedad. Mi mente se llena de imágenes de caídas y desastres.	miedo
523	Cada noche me pregunto si el siguiente día será mejor, pero siempre despierto con la misma sensación de inutilidad.	depresión
524	Cuando miro viejas fotos de mi infancia, siento una mezcla de felicidad y tristeza. Extraño esos momentos y las personas que ya no están.	tristeza
525	Desde que vi ese accidente, no puedo dejar de imaginar situaciones peligrosas cada vez que conduzco.	miedo
526	Últimamente, siento que no pertenezco a ningún lugar. Incluso en reuniones con amigos, me siento desconectado y solo.	depresión
527	Vi una película que solía ver con mi padre. Me hizo llorar al recordar cuánto significaba para mí y cuánto extraño su presencia.	tristeza
528	Siempre que camino por un callejón oscuro, siento que algo malo está a punto de suceder. Este miedo me sigue constantemente.	miedo
529	Siento que estoy fallando en todo lo que hago. No importa cuánto lo intente, nunca parece ser suficiente.	depresión
530	Al limpiar mi habitación, encontré un regalo de cumpleaños de mi madre. Me hizo recordar cuánto la extraño y cuánto desearía que estuviera aquí.	tristeza
531	Desde que me asusté al nadar en el mar, no puedo evitar sentir que algo podría atacarme cada vez que estoy en el agua.	miedo
1082	Se me hace un nudo en el pecho cuando pienso en me quedé sin trabajo.	tristeza
532	A veces siento que estoy cargando un peso que no puedo soltar. Nada de lo que hago parece aliviar esta sensación.	depresión
533	Hoy encontré un libro que mi hermano solía leerme de niño. Recordarlo me llenó de una tristeza que no puedo describir.	tristeza
534	Cada vez que entro a un túnel largo, siento que podría quedar atrapado. Mi corazón late con fuerza hasta que salgo.	miedo
535	Llevo semanas sin sentirme yo mismo. Cada día parece una copia del anterior, sin emociones ni propósito.	depresión
536	Vi un juguete antiguo que pertenecía a mi hija cuando era pequeña. No pude evitar llorar al recordar lo rápido que ha crecido.	tristeza
537	Cuando escucho un ruido inesperado por la noche, mi mente automáticamente imagina lo peor. Me quedo despierto revisando todo.	miedo
538	No sé cómo enfrentar este vacío constante. Es como si algo dentro de mí estuviera roto y nunca pudiera arreglarse.	depresión
539	Pasé por la casa donde vivía de niño. Verla diferente me llenó de nostalgia y tristeza por los tiempos que ya no volverán.	tristeza
540	Siempre que manejo por carreteras estrechas, imagino accidentes. Este miedo me hace evitar esas rutas siempre que puedo.	miedo
541	Siento que estoy atrapado en un ciclo del que no puedo escapar. Cada intento de avanzar me hace retroceder más.	depresión
542	Hoy encontré una vieja carta de mi abuelo. Leer sus palabras me llenó de tristeza al recordar cuánto lo extraño.	tristeza
543	Desde que vi un incendio en mi vecindario, tengo miedo de que algo similar pase en mi casa. Siempre reviso todo antes de dormir.	miedo
544	No importa cuánto intente distraerme, este sentimiento de inutilidad siempre vuelve. Es como si no tuviera forma de escapar.	depresión
545	Al limpiar mi garaje, encontré fotos de mi boda. Me llenaron de recuerdos felices, pero también de tristeza por lo que se perdió.	tristeza
546	Cuando estoy en un avión, no puedo evitar pensar en lo que podría salir mal. Cada turbulencia me llena de ansiedad.	miedo
547	A veces pienso que mi vida no tiene sentido. Todo lo que hago parece no tener un propósito real.	depresión
548	Vi un collar que pertenecía a mi perro. Recordarlo me hizo llorar porque extraño su compañía más de lo que puedo expresar.	tristeza
549	Cada vez que camino por calles desiertas, siento que alguien podría estar escondido. Mi mente no me deja tranquilo.	miedo
550	Me siento invisible para todos a mi alrededor. Incluso cuando estoy con amigos, siento que no pertenezco.	depresión
551	Hoy escuché la canción favorita de mi madre. Me recordó los momentos felices juntos, pero también cuánto la extraño ahora.	tristeza
552	El sonido del viento fuerte siempre me pone nervioso. Imagino que podría derrumbar algo y causar un desastre.	miedo
553	No tengo ganas de hacer nada últimamente. Incluso las cosas que solían alegrarme ahora se sienten vacías.	depresión
554	Al pasar por la casa de mi abuela, sentí una punzada de tristeza. Me hizo darme cuenta de cuánto la extraño.	tristeza
555	Cuando estoy solo en casa, cada pequeño ruido me pone en alerta. Siento que algo podría pasar en cualquier momento.	miedo
556	Me siento como un fracaso. Cada intento de mejorar mi vida parece acabar peor que el anterior.	depresión
557	Hoy encontré un álbum de fotos familiares. Me llenó de tristeza recordar esos momentos felices que ahora se sienten tan lejanos.	tristeza
558	Desde que tuve un accidente en bicicleta, tengo miedo de volver a montar una. Siento que algo podría pasar de nuevo.	miedo
559	He perdido toda la motivación para continuar. Incluso los días soleados se sienten oscuros para mí.	depresión
560	Vi un viejo juguete de mi infancia y no pude evitar llorar. Me hizo extrañar esos tiempos simples y felices.	tristeza
561	Siempre que escucho noticias de accidentes, me lleno de ansiedad. No puedo evitar pensar en cómo me afectaría si me pasara.	miedo
562	Siento que estoy fallando en todo lo que hago. Incluso las tareas simples parecen imposibles.	depresión
563	Hoy encontré un video de una celebración familiar pasada. Me llenó de tristeza ver a personas que ya no están con nosotros.	tristeza
564	Cada vez que camino por un estacionamiento vacío, siento que alguien podría aparecer de repente. Este miedo me impide relajarme.	miedo
565	No importa cuánto lo intente, nunca parece ser suficiente para nadie. Este sentimiento de insuficiencia me sigue a todas partes.	depresión
566	Vi un álbum de fotos de mi infancia y me hizo recordar los días felices que ya no volverán. No pude evitar sentir una tristeza profunda.	tristeza
567	Siempre que escucho sirenas, pienso que algo malo podría estar pasando cerca de mí. Este miedo me mantiene inquieto.	miedo
568	Me siento agotado todo el tiempo. Incluso después de descansar, este cansancio emocional no desaparece.	depresión
569	Pasé por la tienda donde solíamos ir juntos. Me detuve un momento y no pude evitar llorar al recordar esos tiempos.	tristeza
570	Cuando estoy en lugares oscuros, siento que algo podría estar escondido. Este pensamiento me llena de ansiedad.	miedo
571	Últimamente me cuesta encontrar algo que me motive. Todo parece tan monótono y sin sentido.	depresión
572	Hoy encontré una prenda de ropa que mi madre me regaló hace años. Me hizo darme cuenta de cuánto extraño su presencia.	tristeza
573	El sonido de pasos detrás de mí en la calle me llena de pánico. No puedo evitar mirar hacia atrás constantemente.	miedo
574	No sé cómo explicar este vacío constante que siento. Es como si nada en mi vida tuviera color.	depresión
575	Vi una carta que me escribió un amigo que ya no está en mi vida. Leerla me hizo llorar al recordar lo importantes que éramos el uno para el otro.	tristeza
576	Desde que tuve una mala experiencia en un ascensor, no puedo volver a usar uno sin sentir que algo podría salir mal.	miedo
577	Siento que mi vida está en pausa. No importa lo que haga, parece que no puedo avanzar.	depresión
578	Hoy limpié mi habitación y encontré un juguete viejo de mi perro. Me hizo recordar cuánto lo extraño y cuánto significaba para mí.	tristeza
579	Cada vez que estoy en una carretera desierta, imagino que mi auto podría fallar. Este pensamiento me llena de ansiedad.	miedo
580	He estado evitando a mis amigos porque siento que no tengo nada bueno que ofrecerles. Me siento como una carga para ellos.	depresión
581	Pasé frente a la casa de mi infancia y me llenó de nostalgia. Extraño esos días felices cuando todo parecía más simple.	tristeza
582	Siempre que tengo que caminar por un callejón oscuro, mi mente imagina todos los peligros posibles. Este miedo me paraliza.	miedo
583	No puedo recordar la última vez que me sentí realmente feliz. Todo en mi vida parece vacío y sin propósito.	depresión
584	Hoy encontré una grabación de la voz de mi abuelo. Escucharla me llenó de tristeza al recordar cuánto lo extraño.	tristeza
585	El sonido de un fuerte trueno me pone nervioso. Siento que algo malo podría suceder durante la tormenta.	miedo
586	No importa cuánto lo intente, siempre siento que estoy decepcionando a los demás. Este pensamiento no me deja en paz.	depresión
587	Vi una película que solía ver con mi ex pareja. No pude evitar llorar al recordar los buenos momentos que compartimos.	tristeza
588	Cuando viajo en transporte público, siempre imagino situaciones peligrosas. Este miedo no me deja disfrutar el viaje.	miedo
589	Siento que mi vida no tiene dirección. Cada día se siente igual al anterior, sin un propósito claro.	depresión
590	Hoy escuché una canción que solía cantar con mi madre. Me llenó de una tristeza profunda porque me recordó cuánto la extraño.	tristeza
591	Siempre reviso varias veces si las puertas están cerradas antes de dormir. Tengo miedo de que alguien pueda entrar.	miedo
592	A veces me pregunto si alguien notaría si desaparezco. Esta sensación de insignificancia me pesa más cada día.	depresión
593	Encontré una vieja nota que me escribió mi mejor amigo en la escuela. Me hizo recordar cuánto lo extraño y lo feliz que éramos.	tristeza
594	Cuando camino por un lugar solitario, siento que alguien podría aparecer de repente. Este miedo no me deja disfrutar de los paseos.	miedo
595	No sé por qué me siento tan desconectado de todo. Es como si estuviera viviendo una vida que no es mía.	depresión
596	Hoy vi una silla vacía en el comedor que solía ocupar mi abuela. No pude evitar llorar al recordar cuánto la extraño.	tristeza
597	Desde que tuve un susto en un puente colgante, no puedo volver a cruzar uno sin sentir que podría colapsar.	miedo
598	Últimamente me siento como si estuviera en piloto automático. Cada día es igual, y no sé cómo encontrar una salida.	depresión
599	Pasé por el parque donde jugaba con mi padre de niño. Me detuve un momento y me invadió una tristeza profunda.	tristeza
600	Siempre que estoy en un espacio cerrado, siento que el aire se acaba. Este pensamiento me llena de ansiedad.	miedo
601	He dejado de intentar socializar porque siento que no tengo nada interesante que decir. Es más fácil quedarme solo.	depresión
602	Encontré una caja con objetos antiguos de mi infancia. Cada uno de ellos me hizo llorar al recordar tiempos más felices.	tristeza
603	Cada vez que veo un coche frenando de golpe, pienso que podría ocurrir un accidente. Este miedo me mantiene tenso todo el tiempo.	miedo
604	Siento que he perdido el control de mi vida. Todo lo que solía disfrutar ahora parece un esfuerzo inútil.	depresión
605	Hoy vi una foto de mis amigos de la universidad. Recordar los días felices que pasamos juntos me llenó de nostalgia.	tristeza
606	Desde que me quedé atrapado en un ascensor, no puedo usarlos sin sentir que me falta el aire.	miedo
607	Cada vez que me miro al espejo, no reconozco a la persona que veo. Me siento perdido y sin identidad.	depresión
608	Pasé frente a una tienda donde solía ir con mi madre. Me quedé parado en la entrada, incapaz de contener las lágrimas.	tristeza
609	Siempre que escucho un ruido fuerte en la noche, mi mente imagina intrusos o peligros. No puedo dormir bien por este miedo.	miedo
610	Siento que no importa cuánto lo intente, nunca podré cumplir mis metas. Este pensamiento no me deja avanzar.	depresión
611	Encontré una carta que me escribió mi pareja hace años. Leerla me hizo llorar al recordar los tiempos felices que tuvimos.	tristeza
612	Cuando manejo en la lluvia, siento que algo malo podría pasar. Cada gota de agua en el parabrisas aumenta mi ansiedad.	miedo
613	Últimamente no encuentro razones para levantarme por la mañana. Todo parece carecer de propósito.	depresión
614	Vi un juguete que solía pertenecer a mi hijo cuando era pequeño. Me llenó de tristeza recordar cuánto han cambiado las cosas.	tristeza
615	Siempre que camino cerca de perros grandes, temo que puedan atacarme. Este miedo me impide disfrutar de los paseos.	miedo
616	Me siento agotado todo el tiempo, como si cargar este peso emocional me estuviera consumiendo lentamente.	depresión
617	Hoy vi una película que solía ver con mi abuelo. Me llenó de nostalgia, pero también de una tristeza profunda.	tristeza
618	Cada vez que escucho pasos detrás de mí en la calle, mi corazón comienza a latir rápidamente. No puedo dejar de mirar hacia atrás.	miedo
619	No sé por qué sigo sintiendo que no soy suficiente para nadie. Este sentimiento de inutilidad me persigue constantemente.	depresión
620	Encontré un álbum de fotos familiares y me llenó de tristeza ver a personas que ya no están conmigo.	tristeza
621	El sonido de truenos fuertes siempre me pone nervioso. Siento que algo malo podría suceder durante la tormenta.	miedo
622	Me despierto cada día con una sensación de vacío. Nada de lo que hago parece llenar este espacio dentro de mí.	depresión
623	Hoy vi el lugar donde celebramos el cumpleaños de mi mejor amigo el año pasado. Me llenó de tristeza recordar lo feliz que éramos en ese momento.	tristeza
624	Siempre que camino por calles oscuras, siento que alguien podría aparecer de repente. Este pensamiento no me deja avanzar tranquilo.	miedo
625	Siento que estoy perdiendo a las personas que me importan. Es como si mi tristeza las estuviera alejando poco a poco.	depresión
626	Encontré un viejo dibujo que me hizo mi sobrina. Verlo me recordó cuánto extraño sus risas y su presencia.	tristeza
627	El sonido de un golpe fuerte en la pared me pone en alerta. Mi mente imagina que algo terrible está sucediendo.	miedo
628	Cada vez que trato de concentrarme en algo, mi mente se llena de pensamientos negativos que no me dejan en paz.	depresión
629	Pasé por la tienda donde solía ir con mi pareja. Me detuve en la entrada y no pude evitar llorar al recordar esos momentos felices.	tristeza
630	Siempre que veo una escalera muy alta, me invade el miedo de caer. Este pensamiento me paraliza cada vez.	miedo
631	Últimamente, siento que no estoy avanzando en mi vida. Cada día parece igual, sin un propósito claro.	depresión
632	Hoy escuché una canción que mi madre solía cantar. Me llenó de una tristeza profunda porque me recordó cuánto la extraño.	tristeza
633	Cuando manejo en la carretera, siempre pienso en lo que podría salir mal. Este miedo me hace sentir inseguro todo el tiempo.	miedo
634	Siento que estoy atrapado en un ciclo de pensamientos negativos. No importa cuánto lo intente, no puedo salir de este estado.	depresión
635	Vi un álbum de fotos familiares y no pude evitar llorar. Me llenó de nostalgia y tristeza al recordar los momentos que ya no volverán.	tristeza
636	Siempre que escucho un ruido extraño en casa, pienso que alguien podría estar tratando de entrar. No puedo relajarme hasta revisarlo todo.	miedo
637	He dejado de intentar hacer planes porque siento que siempre termino fracasando. Es como si no valiera la pena intentarlo.	depresión
638	Pasé por el parque donde solía jugar con mi perro. Me detuve un momento y no pude evitar sentir una profunda tristeza al recordar cuánto lo extraño.	tristeza
639	Cuando estoy en espacios cerrados, siento que no puedo respirar. Este miedo me impide disfrutar de lugares concurridos.	miedo
640	No sé por qué sigo sintiéndome tan desconectado de todo. Incluso cuando estoy rodeado de personas, me siento solo.	depresión
641	Hoy encontré una carta que me escribió mi abuelo antes de fallecer. Leerla me llenó de tristeza al recordar cuánto significaba para mí.	tristeza
642	El sonido de un trueno siempre me pone nervioso. Mi mente imagina que algo terrible podría suceder durante la tormenta.	miedo
643	Siento que todo lo que hago es un error. No importa cuánto lo intente, siempre termino decepcionándome a mí mismo.	depresión
644	Encontré un viejo regalo de cumpleaños que me dio mi hermana. Me llenó de nostalgia y tristeza porque ya no tenemos la misma relación.	tristeza
645	Cuando estoy cerca del borde de un acantilado, siento que podría caer en cualquier momento. Este pensamiento me llena de pánico.	miedo
646	Me despierto cada mañana preguntándome si algo cambiará, pero todo sigue igual. Este vacío constante me está agotando.	depresión
647	Pasé frente a la casa donde crecí y me llenó de tristeza. Extraño esos tiempos en los que todo parecía tan simple y feliz.	tristeza
648	Siempre que veo a alguien correr hacia mí rápidamente, pienso que algo malo podría pasar. Este miedo me pone muy nervioso.	miedo
649	He perdido la energía para hacer las cosas que solía disfrutar. Todo se siente tan distante y vacío.	depresión
650	Hoy vi una película que solía ver con mis amigos. Me llenó de tristeza al darme cuenta de cuánto hemos cambiado.	tristeza
651	Cada vez que escucho pasos detrás de mí, mi corazón comienza a latir rápidamente. No puedo evitar sentir miedo.	miedo
652	Últimamente siento que todo lo que hago no tiene importancia. Es como si el mundo pudiera seguir sin mí.	depresión
653	Hoy encontré una bufanda que me tejió mi abuela. Me llenó de tristeza pensar que nunca volveré a verla.	tristeza
654	Cada vez que estoy solo en casa, escucho ruidos que me ponen nervioso. No puedo evitar pensar que algo malo está pasando.	miedo
655	No importa cuánto intente mejorar, siempre parece que estoy retrocediendo. Este sentimiento de fracaso nunca desaparece.	depresión
656	Vi un viejo álbum de fotos de mis vacaciones con amigos. Me llenó de nostalgia y tristeza al pensar en cómo nos hemos distanciado.	tristeza
657	Cuando manejo por la noche, siempre siento que alguien podría aparecer de repente en el camino. Este pensamiento me pone muy ansioso.	miedo
658	Me despierto cada día sintiéndome más agotado que el anterior. Incluso el simple hecho de existir parece un esfuerzo.	depresión
659	Pasé frente a la escuela donde estudié de niño. No pude evitar recordar esos días felices y sentir tristeza por lo que se ha perdido.	tristeza
660	El sonido de una puerta que se cierra de golpe siempre me pone en alerta. Siento que podría haber alguien más en casa.	miedo
661	He dejado de hacer cosas que solía disfrutar porque ya no siento nada al hacerlas. Todo se siente vacío.	depresión
662	Hoy encontré un video de mi boda. Verlo me hizo llorar al recordar lo felices que éramos en ese momento.	tristeza
663	Desde que tuve un susto en una montaña rusa, no puedo acercarme a ellas sin sentir que algo terrible podría pasar.	miedo
664	A veces siento que no pertenezco a este mundo. Es como si estuviera desconectado de todo y de todos.	depresión
665	Vi una carta que mi mejor amiga me escribió antes de mudarse. Leerla me llenó de tristeza al darme cuenta de cuánto la extraño.	tristeza
666	Cuando camino cerca de un río, siempre imagino que podría caer y ser arrastrado por la corriente. Este miedo me paraliza.	miedo
667	Me siento como si estuviera atrapado en un lugar del que no puedo escapar. Cada día se siente igual, sin esperanza.	depresión
668	Pasé frente a un parque donde jugaba de niño. Me detuve un momento y sentí una profunda tristeza por lo rápido que ha pasado el tiempo.	tristeza
669	El sonido de un vidrio rompiéndose me pone los pelos de punta. No puedo evitar pensar en todas las cosas malas que podrían pasar.	miedo
670	Cada vez que trato de hacer algo nuevo, mi mente me dice que fracasaré. Este pensamiento no me deja intentarlo.	depresión
671	Hoy encontré una foto de mi familia durante unas vacaciones. Me llenó de tristeza al darme cuenta de cuánto han cambiado las cosas.	tristeza
672	Desde que vi un incendio en mi vecindario, siempre tengo miedo de que algo similar pase en mi casa.	miedo
673	Me siento cada vez más distante de las personas que me importan. Es como si no pudiera conectar con ellas como antes.	depresión
674	Escuché una canción que mi padre solía tocar en la guitarra. Me llenó de nostalgia y tristeza porque me recordó cuánto lo extraño.	tristeza
675	Siempre que cruzo un puente alto, imagino que algo podría salir mal. Este miedo hace que evite esas rutas siempre que puedo.	miedo
676	Siento que estoy fallando en todo lo que hago. No importa cuánto esfuerzo ponga, siempre termino sintiéndome peor.	depresión
677	Hoy vi una película que solía ver con mi madre. No pude evitar llorar al recordar los momentos felices que compartimos.	tristeza
678	Cuando estoy en un ascensor, siento que podría quedarse atrapado. Este pensamiento me pone muy ansioso cada vez que uso uno.	miedo
679	Últimamente no tengo ganas de hacer nada. Todo parece tan vacío y sin sentido.	depresión
680	Encontré un juguete que solía pertenecer a mi hermana cuando éramos pequeños. Me llenó de tristeza recordar cuánto nos divertíamos juntos.	tristeza
681	Siempre que escucho pasos detrás de mí, mi corazón se acelera. No puedo evitar imaginar lo peor.	miedo
682	A veces siento que mi vida está en pausa. No importa cuánto lo intente, no puedo avanzar.	depresión
683	Pasé por una tienda donde solíamos comprar dulces de niños. Me detuve un momento, sintiéndome abrumado por la nostalgia.	tristeza
684	El sonido de una alarma de auto siempre me pone nervioso. Pienso que algo malo podría estar sucediendo cerca.	miedo
685	Cada vez siento menos energía para enfrentar el día. Todo lo que hago parece no tener sentido.	depresión
686	Hoy encontré un peluche que me regaló mi madre. Me llenó de tristeza pensar en cuánto la extraño.	tristeza
687	Cuando camino por un bosque, siempre siento que algo podría salir de entre los árboles. Este miedo no me deja disfrutar el paseo.	miedo
688	A veces me miro al espejo y no reconozco a la persona que soy. Me siento vacío, sin rumbo.	depresión
689	Vi una carta que me escribió mi abuelo cuando era niño. Leerla me hizo llorar al recordar cuánto significaba para mí.	tristeza
690	Desde que me quedé atrapado en una habitación pequeña, no puedo estar en lugares cerrados sin sentir que algo malo podría pasar.	miedo
691	Me siento incapaz de cumplir con las expectativas de los demás. Cada intento de avanzar se siente como un fracaso.	depresión
692	Pasé por un parque donde solíamos reunirnos con amigos. Recordar esos tiempos felices me llenó de tristeza.	tristeza
693	Siempre que cruzo un túnel largo, mi mente imagina que podría colapsar en cualquier momento.	miedo
694	Últimamente siento que estoy desconectado de todo. Incluso cuando estoy con personas, me siento completamente solo.	depresión
695	Hoy vi una grabación de mi hermana tocando el piano. Me llenó de nostalgia y tristeza al recordar cuánto extraño esos momentos.	tristeza
696	El sonido de un avión volando bajo siempre me pone nervioso. No puedo evitar pensar en lo que podría salir mal.	miedo
697	Cada día se siente más pesado que el anterior. No importa lo que haga, no logro encontrar alivio.	depresión
698	Vi una foto de mi familia reunida en Navidad. Me hizo darme cuenta de cuánto extraño esos momentos y lo diferentes que son las cosas ahora.	tristeza
699	Desde que vi una inundación en mi ciudad, siempre tengo miedo de que algo así pueda volver a suceder.	miedo
700	Siento que no tengo control sobre mi vida. Todo parece fuera de mi alcance y eso me llena de desesperanza.	depresión
701	Hoy encontré un diario que llevaba cuando era niño. Leerlo me llenó de tristeza al darme cuenta de cuánto he cambiado.	tristeza
702	Siempre que escucho un golpe fuerte en la noche, pienso que algo malo está pasando. No puedo dormir hasta revisar todo.	miedo
703	A veces siento que no importa lo que haga, nunca será suficiente. Este pensamiento me sigue a todas partes.	depresión
704	Pasé frente a una cafetería donde solía ir con mi pareja. Me detuve y no pude evitar llorar al recordar esos días felices.	tristeza
705	Desde que tuve un susto en el mar, no puedo nadar sin sentir que algo podría atacarme.	miedo
706	Últimamente no encuentro alegría en nada. Todo lo que solía disfrutar ahora se siente vacío.	depresión
707	Encontré un collar que pertenecía a mi perro. Verlo me llenó de tristeza al recordar cuánto lo extraño.	tristeza
708	Cuando camino cerca de un edificio en construcción, siempre siento que algo podría caerme encima. Este miedo no me deja tranquilo.	miedo
709	Me despierto cada mañana preguntándome si algo cambiará, pero cada día parece más oscuro que el anterior.	depresión
710	Hoy escuché una canción que mi madre solía cantar. Me llenó de tristeza recordar cuánto extraño su voz.	tristeza
711	El sonido de un trueno fuerte siempre me pone alerta. Siento que algo malo podría suceder durante la tormenta.	miedo
712	Siento que no tengo dirección en mi vida. Cada día se siente igual, como si estuviera atrapado en un ciclo sin fin.	depresión
713	Encontré una postal de mi mejor amiga cuando se fue de viaje. Me hizo llorar al recordar cuánto la extraño.	tristeza
714	Siempre que cruzo una carretera muy transitada, mi mente imagina todos los posibles accidentes que podrían ocurrir.	miedo
715	Me siento cada vez más cansado, como si este peso emocional estuviera agotando todas mis fuerzas.	depresión
716	Pasé por la casa donde viví de niño. Me detuve un momento y me llené de nostalgia y tristeza.	tristeza
717	Cuando escucho pasos detrás de mí en la noche, mi corazón se acelera y siento que algo malo podría pasar.	miedo
718	Últimamente siento que mi vida no tiene propósito. Todo parece carecer de sentido y estoy agotado emocionalmente.	depresión
719	Encontré una caja con recuerdos de mi infancia. Me llenó de tristeza al pensar en lo feliz que era y cuánto han cambiado las cosas.	tristeza
720	Cada vez que estoy en un lugar solitario, siento que alguien podría aparecer de repente. Este pensamiento me paraliza.	miedo
721	Siento que estoy atrapado en un ciclo de pensamientos negativos. No importa cuánto lo intente, no logro escapar de ellos.	depresión
722	Hoy vi una foto de mi familia reunida en un cumpleaños. Me llenó de nostalgia y tristeza al darme cuenta de que no hemos estado juntos en años.	tristeza
723	Cuando paso por puentes colgantes, siento que podrían derrumbarse en cualquier momento. Este miedo me impide cruzarlos.	miedo
724	He dejado de intentar hacer nuevos amigos porque siento que no tengo nada bueno que ofrecer. Este sentimiento de insuficiencia me consume.	depresión
725	Vi una película que solía ver con mi pareja. No pude evitar llorar al recordar los buenos momentos que compartimos.	tristeza
726	Siempre que estoy en un lugar lleno de gente, temo que algo malo pueda pasar. Este pensamiento me pone muy ansioso.	miedo
727	Últimamente no encuentro nada que me motive. Todo se siente vacío y sin importancia.	depresión
728	Pasé frente a una tienda donde mi hermana y yo solíamos comprar golosinas. Me llenó de tristeza recordar esos momentos felices.	tristeza
729	El sonido de un golpe fuerte en la pared me pone nervioso. Siempre pienso que alguien está intentando entrar a mi casa.	miedo
1083	Se me hace un nudo en el pecho cuando pienso en me quedé sin trabajo.	tristeza
730	Me siento como si estuviera fallando constantemente. No importa cuánto lo intente, siempre parece que no soy suficiente.	depresión
731	Hoy vi un video de un viaje familiar. Me hizo darme cuenta de cuánto extraño esos tiempos y lo diferentes que son las cosas ahora.	tristeza
732	Desde que tuve un susto en una montaña, siento que podría caer cada vez que estoy cerca de una pendiente.	miedo
733	Siento que no tengo control sobre mi vida. Todo parece ir en una dirección que no quiero, y eso me desespera.	depresión
734	Vi un álbum de fotos antiguas y me llenó de nostalgia. No pude evitar llorar al recordar los días felices que parecen tan lejanos.	tristeza
735	Cada vez que escucho un ruido extraño en la noche, siento que alguien podría estar acechando. No puedo evitar revisar todo.	miedo
736	No sé por qué me siento tan desconectado de todo. Es como si estuviera aquí físicamente, pero no emocionalmente.	depresión
737	Encontré una carta que mi abuelo me escribió cuando era pequeño. Leerla me hizo llorar al recordar cuánto lo extraño.	tristeza
738	Siempre que veo a alguien corriendo hacia mí, pienso que algo malo podría suceder. Este pensamiento me llena de pánico.	miedo
739	A veces siento que no soy suficiente para nadie, ni siquiera para mí mismo. Este pensamiento no me deja en paz.	depresión
740	Hoy escuché una canción que solíamos cantar juntos en familia. Me llenó de tristeza recordar esos momentos y saber que no volverán.	tristeza
741	Cuando manejo por una carretera oscura, siento que algo podría aparecer de repente en el camino. Este miedo me impide disfrutar del trayecto.	miedo
742	Siento que mi vida está en pausa. No importa lo que haga, no puedo avanzar y eso me frustra profundamente.	depresión
743	Pasé frente a un restaurante donde solíamos comer con mis amigos. Me detuve un momento y me llené de tristeza al recordar cuánto nos divertíamos.	tristeza
744	Desde que vi un accidente cerca de mi casa, siempre tengo miedo de que algo similar pueda ocurrir.	miedo
745	Cada día parece más difícil que el anterior. Todo lo que hago parece inútil y sin propósito.	depresión
746	Encontré un libro que me regaló mi madre hace años. Me llenó de nostalgia y tristeza al recordar cuánto extraño sus consejos.	tristeza
747	El sonido de un trueno fuerte siempre me pone alerta. Siento que algo malo podría pasar durante la tormenta.	miedo
748	Siento que todo el mundo avanza mientras yo me quedo estancado. Este pensamiento me persigue constantemente.	depresión
749	Hoy vi un dibujo que me hizo mi sobrino. Me llenó de tristeza al recordar cuánto lo extraño desde que se mudó.	tristeza
750	Siempre que escucho pasos detrás de mí en la calle, mi corazón se acelera. No puedo evitar pensar que alguien me sigue.	miedo
751	A veces siento que estoy atrapado en mi propia mente. No importa cuánto lo intente, no logro encontrar paz.	depresión
752	Hoy vi un cuadro que solía estar en la casa de mi abuela. Me llenó de tristeza al recordar cuánto extraño estar con ella.	tristeza
753	Cuando estoy solo en el ascensor, siento que podría detenerse de repente. Este pensamiento me llena de pánico.	miedo
754	No tengo ganas de salir de la cama. Cada día parece igual, y no tengo motivación para enfrentar el mundo.	depresión
755	Encontré un video antiguo de mi familia cantando en una reunión. Me llenó de nostalgia y tristeza al darme cuenta de cuánto han cambiado las cosas.	tristeza
756	Siempre que cruzo una calle transitada, siento que algo malo podría suceder. Este miedo me hace dudar en cada paso.	miedo
757	Siento que todo lo que hago es inútil. Incluso cuando logro algo, no siento satisfacción ni alegría.	depresión
758	Hoy encontré un álbum de fotos de mi infancia. Me llenó de tristeza al recordar los momentos felices que ahora parecen tan lejanos.	tristeza
759	El sonido de pasos en el techo siempre me pone alerta. Pienso que podría haber alguien arriba, aunque sé que es improbable.	miedo
760	Últimamente me siento desconectado de todo. Es como si estuviera presente físicamente, pero emocionalmente ausente.	depresión
761	Vi una película que solíamos ver juntos como familia. Me llenó de nostalgia y tristeza al darme cuenta de cuánto extraño esos días.	tristeza
762	Desde que vi una tormenta fuerte, tengo miedo cada vez que se oscurece el cielo. Pienso que podría pasar algo terrible.	miedo
763	A veces siento que no pertenezco a ningún lugar. Es como si no tuviera un propósito ni un motivo para estar aquí.	depresión
764	Encontré un regalo que mi madre me dio cuando era niño. Me llenó de tristeza pensar en cuánto la extraño y cuánto significaba para mí.	tristeza
765	Siempre que escucho un portazo fuerte, pienso que algo malo está sucediendo. Este pensamiento no me deja tranquilo.	miedo
766	Cada vez me cuesta más interactuar con las personas. Siento que nadie realmente entiende cómo me siento.	depresión
767	Pasé por el parque donde jugaba con mis amigos de niño. Me detuve un momento y me invadió una tristeza profunda.	tristeza
768	Cuando escucho ruidos en la noche, pienso que alguien podría estar tratando de entrar a mi casa. Este miedo no me deja dormir.	miedo
769	No sé cómo explicar este cansancio emocional. Siento que estoy cargando un peso que nunca podré soltar.	depresión
770	Hoy vi una carta que me escribió mi abuelo antes de fallecer. Leerla me llenó de tristeza al recordar cuánto lo extraño.	tristeza
771	Desde que vi un accidente automovilístico, tengo miedo cada vez que estoy cerca de una intersección. Siento que algo similar podría suceder.	miedo
772	Últimamente no encuentro alegría en nada. Todo lo que solía disfrutar ahora parece vacío y sin significado.	depresión
773	Encontré una bufanda que pertenecía a mi hermana. Me llenó de nostalgia y tristeza al recordar los momentos felices que compartimos.	tristeza
774	El sonido de una sirena me pone nervioso. Siempre pienso que algo malo está sucediendo cerca de mí.	miedo
775	Siento que mi vida está en pausa. No importa cuánto lo intente, no puedo avanzar ni encontrar mi camino.	depresión
776	Hoy encontré una foto de mis vacaciones con mis amigos. Me llenó de tristeza al darme cuenta de cuánto hemos cambiado y cuánto extraño esos tiempos.	tristeza
777	Desde que tuve una experiencia aterradora en el agua, no puedo nadar sin sentir que algo malo podría pasar.	miedo
778	A veces me pregunto si alguien realmente me necesita. Este pensamiento me persigue todo el tiempo.	depresión
779	Vi una vieja grabación de una fiesta familiar. Me llenó de tristeza ver lo felices que éramos y cuánto ha cambiado todo desde entonces.	tristeza
780	El sonido de un cristal rompiéndose siempre me pone en alerta. Pienso que alguien está intentando entrar a mi casa.	miedo
781	Siento que no estoy logrando nada significativo en mi vida. Cada día parece una lucha inútil.	depresión
782	Encontré un juguete antiguo que pertenecía a mi perro. Me llenó de tristeza recordar cuánto lo amaba y cuánto lo extraño.	tristeza
783	Siempre que manejo en una carretera desierta, siento que algo podría salir mal. Este pensamiento me llena de ansiedad.	miedo
784	Siento que cada decisión que tomo termina mal. Es como si no pudiera hacer nada bien.	depresión
785	Hoy encontré una chaqueta que pertenecía a mi padre. Me llenó de tristeza recordar los días que pasábamos juntos.	tristeza
786	Siempre que camino cerca de un río, pienso que podría caer. Este miedo me impide disfrutar del paisaje.	miedo
787	Últimamente me siento como una carga para todos. Pienso que sería mejor si no estuviera aquí.	depresión
788	Pasé por un café donde solía reunirme con amigos. Me invadió una profunda tristeza al darme cuenta de cuánto los extraño.	tristeza
789	Desde que escuché sobre un robo en mi vecindario, no puedo dejar de revisar las cerraduras cada noche. Tengo miedo de que algo pase.	miedo
790	Cada mañana me despierto sintiendo que el día será igual que el anterior. Este vacío no desaparece.	depresión
791	Hoy vi un álbum de fotos familiares. Me llenó de nostalgia y tristeza al recordar los momentos que solíamos compartir.	tristeza
792	El sonido de un golpe fuerte siempre me pone alerta. Mi mente automáticamente imagina lo peor.	miedo
793	Siento que mi vida no tiene rumbo. Cada día es una repetición que me consume.	depresión
794	Encontré una tarjeta de cumpleaños que me escribió mi mejor amiga. Me llenó de tristeza recordar cuánto la extraño.	tristeza
795	Siempre que estoy en una multitud, pienso que algo malo podría suceder. Este miedo me paraliza.	miedo
796	Últimamente siento que no tengo nada que aportar al mundo. Esta sensación de inutilidad me sigue todo el tiempo.	depresión
797	Vi un juguete que pertenecía a mi hijo cuando era pequeño. No pude evitar llorar al recordar los días felices que pasábamos juntos.	tristeza
798	Desde que me asusté en una tormenta, tengo miedo cada vez que escucho truenos fuertes. No puedo evitar sentir que algo terrible podría suceder.	miedo
799	Siento que cada paso que doy es un error. No importa cuánto lo intente, siempre termino volviendo al mismo lugar.	depresión
800	Hoy encontré una foto de mi graduación. Me llenó de tristeza recordar los sueños que tenía y lo lejos que estoy de cumplirlos.	tristeza
801	Cuando escucho un ruido fuerte en la noche, pienso que alguien está tratando de entrar a mi casa. No puedo dormir hasta revisarlo todo.	miedo
802	Me siento atrapado en una rutina de la que no puedo salir. Cada día parece más pesado que el anterior.	depresión
803	Pasé por un lugar donde solía ir con mi pareja. Me detuve y no pude evitar llorar al recordar los momentos felices que compartimos.	tristeza
804	Siempre que manejo en una tormenta, siento que podría perder el control del auto. Este miedo me hace dudar incluso de salir.	miedo
805	Últimamente no tengo energía para nada. Incluso las cosas simples parecen imposibles de realizar.	depresión
806	Encontré un diario que llevaba cuando era adolescente. Leerlo me llenó de tristeza al darme cuenta de cuánto he cambiado.	tristeza
807	El sonido de un vidrio rompiéndose siempre me pone en alerta. Pienso que alguien está intentando entrar a la casa.	miedo
808	Siento que estoy perdiendo todo lo que me importa. Cada día se siente como una derrota más.	depresión
809	Hoy escuché una canción que solíamos cantar en familia. Me llenó de nostalgia y tristeza porque esos momentos ya no volverán.	tristeza
810	Desde que tuve un accidente menor en la bicicleta, tengo miedo de volver a montar una. Siento que podría pasar algo peor.	miedo
811	Últimamente siento que no tengo control sobre mi vida. Todo parece estar fuera de mis manos.	depresión
812	Vi una carta que me escribió mi abuela cuando era niño. Me hizo llorar al recordar cuánto significaba para mí.	tristeza
813	Siempre que camino por una calle oscura, siento que alguien podría estar siguiéndome. Este pensamiento me llena de pánico.	miedo
814	Me siento como si estuviera caminando en círculos. No importa cuánto lo intente, nunca logro avanzar.	depresión
815	Encontré una foto de mi mejor amigo y yo cuando éramos niños. Me llenó de tristeza al recordar cuánto extraño esos días.	tristeza
816	El sonido de una alarma de auto me pone nervioso. Siempre pienso que algo malo está sucediendo.	miedo
817	Siento que cada vez estoy más desconectado de las personas a mi alrededor. Incluso cuando trato de hablar, me siento invisible.	depresión
818	Hoy vi el lugar donde solíamos ir de vacaciones en familia. Me llenó de tristeza recordar cuánto disfrutábamos esos momentos.	tristeza
819	Siempre que camino por pasillos largos y oscuros, siento que algo o alguien podría aparecer de repente. Este miedo no me deja avanzar.	miedo
820	Últimamente no logro encontrar nada que me motive. Cada día se siente como un reto que apenas puedo soportar.	depresión
821	Encontré un viejo dibujo que mi hija hizo para mí cuando era pequeña. Me hizo llorar al recordar cuánto extraño esos días.	tristeza
822	Cuando manejo por túneles largos, siento que el techo podría derrumbarse. Este pensamiento me llena de ansiedad.	miedo
823	Siento que todo lo que intento hacer se convierte en un fracaso. No importa cuánto lo intente, siempre termino decepcionado.	depresión
824	Pasé frente al parque donde solía jugar con mis amigos de la infancia. Me invadió una profunda tristeza al recordar esos tiempos.	tristeza
825	Desde que vi un documental sobre terremotos, tengo miedo cada vez que siento un pequeño temblor. Pienso que algo grande podría pasar.	miedo
826	Cada vez me siento más distante de mi familia. Aunque estamos juntos, siento que estoy completamente solo.	depresión
827	Vi una carta que me escribió mi mejor amigo hace años. Leerla me llenó de tristeza al darme cuenta de cuánto lo extraño.	tristeza
828	Siempre que escucho pasos detrás de mí, mi corazón se acelera. No puedo evitar pensar que alguien me está siguiendo.	miedo
829	No sé cómo lidiar con esta sensación de inutilidad. Es como si todo lo que hago no importara a nadie.	depresión
830	Encontré una foto de mi abuela en su jardín. Me llenó de tristeza recordar cuánto me cuidaba y cuánto la extraño.	tristeza
831	El sonido de un golpe en la puerta me pone nervioso. Siempre pienso que algo malo podría estar sucediendo.	miedo
832	Siento que no tengo un propósito claro en mi vida. Todo lo que hago parece no llevarme a ningún lugar.	depresión
833	Hoy escuché una canción que mi madre solía cantar en casa. Me llenó de nostalgia y tristeza porque ya no está aquí.	tristeza
834	Cuando viajo en avión, cada turbulencia me llena de pánico. Siento que algo malo podría suceder en cualquier momento.	miedo
835	A veces siento que no hay lugar en el que encaje. Es como si siempre estuviera fuera de lugar, sin importar a dónde vaya.	depresión
836	Vi un video de una reunión familiar antigua. Me hizo darme cuenta de cuánto extraño esos momentos y lo diferente que es ahora.	tristeza
837	Siempre que cruzo una calle concurrida, siento que un auto podría aparecer de repente. Este miedo me paraliza en cada paso.	miedo
838	Últimamente me siento como si estuviera estancado. No importa lo que haga, siempre termino en el mismo lugar.	depresión
839	Pasé por la casa de un amigo de la infancia. Me llenó de tristeza recordar cuánto jugábamos juntos y lo distantes que estamos ahora.	tristeza
840	El sonido de un trueno fuerte me llena de ansiedad. Siempre pienso que algo terrible podría suceder durante la tormenta.	miedo
841	Siento que cada día se vuelve más difícil. Las cosas simples ahora parecen imposibles de manejar.	depresión
842	Encontré una carta que me escribió mi abuelo. Leer sus palabras me hizo llorar porque extraño su sabiduría y apoyo.	tristeza
843	Cuando paso cerca de un edificio en construcción, siempre imagino que algo podría caerme encima. Este pensamiento no me deja tranquilo.	miedo
844	Últimamente me siento atrapado en mi propia mente. No importa lo que haga, no logro encontrar paz.	depresión
845	Vi un álbum de fotos de un viaje familiar. Me llenó de tristeza al recordar lo felices que éramos en ese entonces.	tristeza
846	Desde que tuve un accidente pequeño en bicicleta, tengo miedo de volver a usarla. Siento que algo peor podría pasar.	miedo
847	Cada vez me siento más cansado emocionalmente. Es como si estuviera cargando un peso invisible que nunca desaparece.	depresión
848	Pasé frente a una tienda donde solíamos ir con mi pareja. Me invadió una tristeza profunda al recordar esos momentos.	tristeza
849	Siempre que escucho una alarma en la calle, pienso que algo malo está sucediendo cerca. Este miedo me mantiene en alerta.	miedo
850	A veces siento que estoy flotando en el vacío. No importa cuánto trate de concentrarme, todo parece carecer de sentido.	depresión
851	Hoy vi el banco donde solíamos sentarnos a hablar. Me llenó de tristeza recordar esas conversaciones que ahora solo son recuerdos.	tristeza
852	Cuando camino por calles oscuras, siento que alguien me observa. Este pensamiento no me deja tranquilo.	miedo
853	Me cuesta levantarme de la cama por la mañana. Siento que no tengo razones para empezar el día.	depresión
854	Pasé frente al hospital donde despedí a mi abuelo. Me llené de tristeza al recordar el último adiós.	tristeza
855	Siempre que escucho pasos en la escalera, pienso que alguien extraño podría estar subiendo. Este miedo me mantiene alerta.	miedo
856	No importa cuánto lo intente, siempre siento que estoy fallando. Es como si nunca pudiera hacer algo bien.	depresión
857	Encontré una nota que mi mejor amigo me escribió cuando éramos niños. Me hizo llorar al darme cuenta de cuánto extraño su amistad.	tristeza
858	El sonido de ramas crujientes en el bosque me pone nervioso. Siempre siento que algo o alguien está cerca.	miedo
859	Últimamente, cada tarea se siente como una montaña imposible de escalar. No sé cómo continuar.	depresión
860	Vi una película que solía ver con mi madre. Me llenó de nostalgia y tristeza porque me recordó cuánto extraño esos momentos.	tristeza
861	Desde que vi un incendio cerca de mi casa, siempre tengo miedo de que algo similar vuelva a ocurrir.	miedo
862	Siento que estoy atrapado en mi propia mente, como si no pudiera salir de este ciclo de pensamientos negativos.	depresión
863	Encontré un collar que pertenecía a mi perro. Me llenó de tristeza recordar cuánto lo quería y cuánto lo extraño.	tristeza
864	El sonido de un timbre inesperado me pone en alerta. Siempre pienso que algo malo está sucediendo.	miedo
865	Cada día se siente más pesado que el anterior. No sé cómo lidiar con este constante cansancio emocional.	depresión
866	Hoy encontré un regalo de cumpleaños que me dio mi abuela. Me llenó de tristeza porque me recordó cuánto significaba para mí.	tristeza
867	Siempre que cruzo un puente alto, siento que podría colapsar en cualquier momento. Este miedo no me deja tranquilo.	miedo
868	Últimamente siento que no soy suficiente para nadie. Este pensamiento me persigue constantemente.	depresión
869	Pasé por la casa donde viví de niño. Me invadió una profunda tristeza al recordar los días felices que pasé allí.	tristeza
870	Desde que escuché sobre un robo cerca de mi vecindario, no puedo dormir sin revisar cada puerta y ventana.	miedo
871	Me siento cada vez más alejado de mis amigos. Es como si no pudiera conectar con ellos como antes.	depresión
872	Hoy vi un video de una celebración familiar. Me llenó de tristeza al darme cuenta de cuánto han cambiado las cosas.	tristeza
873	Cuando manejo de noche, siempre siento que algo podría aparecer en el camino de repente. Este miedo no me deja concentrarme.	miedo
874	A veces pienso que mi vida está en pausa. No importa lo que haga, parece que no puedo avanzar.	depresión
875	Vi una carta de mi hermana escrita hace años. Me llenó de nostalgia y tristeza al recordar cuánto nos apoyábamos.	tristeza
876	Siempre que escucho un ruido fuerte por la noche, pienso que alguien está tratando de entrar. Este pensamiento no me deja dormir.	miedo
877	Siento que estoy cargando un peso que no puedo soltar. Cada día se vuelve más difícil que el anterior.	depresión
878	Pasé por un lugar donde solíamos ir con mi pareja. Me detuve y no pude evitar llorar al recordar esos días.	tristeza
1084	Me pesa mucho me quedé sin trabajo; todo el día he estado apagado.	tristeza
879	Desde que tuve un susto en una montaña rusa, no puedo acercarme a ellas sin sentir que algo malo podría pasar.	miedo
880	Últimamente no encuentro nada que me haga feliz. Todo lo que antes disfrutaba ahora me parece inútil.	depresión
881	Hoy encontré una bufanda que tejió mi abuela. Me llenó de tristeza al recordar cuánto la extraño.	tristeza
882	El sonido de un trueno fuerte siempre me llena de ansiedad. Siento que algo malo podría suceder.	miedo
883	A veces siento que estoy perdiendo todo lo que me importa. Este pensamiento no me deja avanzar.	depresión
884	Vi un dibujo que mi hija hizo para mí. Me llenó de tristeza recordar los momentos felices que compartimos.	tristeza
885	Siempre que cruzo un cruce ferroviario, siento que un tren podría aparecer de repente. Este miedo no me deja tranquilo.	miedo
886	Últimamente siento que estoy atrapado en un ciclo de autocrítica. Cada día me pregunto si alguna vez podré ser suficiente.	depresión
887	Hoy encontré un álbum de fotos antiguas de mi infancia. Me llenó de tristeza recordar lo feliz que era y cuánto han cambiado las cosas.	tristeza
888	Siempre que escucho pasos detrás de mí en la noche, mi corazón se acelera. Siento que algo malo podría suceder.	miedo
889	Me siento como si estuviera viviendo la vida de otra persona. No reconozco quién soy ni hacia dónde voy.	depresión
890	Pasé por el parque donde solíamos ir juntos. Me llené de tristeza al recordar cuánto disfrutábamos estar ahí.	tristeza
891	Cuando cruzo un puente colgante, siempre imagino que podría romperse. Este pensamiento no me deja tranquilo.	miedo
892	Cada vez es más difícil encontrar energía para hacer incluso las tareas más simples. Me siento constantemente agotado.	depresión
893	Vi un regalo que me dio mi abuelo hace años. Me llenó de nostalgia y tristeza al recordar cuánto lo extraño.	tristeza
894	Desde que vi una película sobre incendios, siempre tengo miedo de que algo similar pase en mi casa.	miedo
895	Siento que cada intento de avanzar en mi vida termina en fracaso. Este pensamiento no me deja en paz.	depresión
896	Encontré una vieja carta que me escribió mi mejor amiga. Me llenó de tristeza al darme cuenta de cuánto hemos cambiado.	tristeza
897	Cuando estoy en un avión, cada turbulencia me llena de pánico. Siento que algo malo podría suceder.	miedo
898	A veces siento que todo lo que hago no tiene importancia. Es como si el mundo pudiera seguir sin mí.	depresión
899	Pasé frente a la casa donde viví de niño. Me llené de nostalgia y tristeza al recordar los momentos felices que pasé ahí.	tristeza
900	Siempre que estoy en espacios cerrados, siento que me falta el aire. Este miedo me impide disfrutar del momento.	miedo
901	No importa cuánto lo intente, siempre siento que estoy decepcionando a los demás. Este pensamiento me persigue constantemente.	depresión
902	Hoy escuché una canción que solíamos cantar juntos. Me llenó de tristeza porque me recordó cuánto extraño esos días.	tristeza
903	Desde que vi un accidente en la carretera, tengo miedo de manejar largas distancias. Siempre siento que algo similar podría suceder.	miedo
904	Últimamente no encuentro razones para levantarme por la mañana. Todo se siente monótono y sin propósito.	depresión
905	Encontré un peluche que me regaló mi madre cuando era pequeño. Me llenó de tristeza al recordar cuánto la extraño.	tristeza
906	El sonido de un golpe en la ventana siempre me pone nervioso. Pienso que alguien podría estar afuera.	miedo
907	Siento que cada paso que doy me lleva más lejos de lo que quiero lograr. Es como si estuviera atrapado en un laberinto.	depresión
908	Vi una foto de mi familia reunida en Navidad. Me llenó de nostalgia y tristeza al darme cuenta de cuánto han cambiado las cosas.	tristeza
909	Desde que tuve un susto en un bote, tengo miedo de acercarme al agua. Siempre siento que algo malo podría suceder.	miedo
910	A veces siento que no tengo a nadie con quien hablar. Es como si estuviera completamente solo en este mundo.	depresión
911	Pasé frente a un restaurante donde solía ir con mis amigos. Me detuve y me invadió una tristeza profunda al recordar esos días.	tristeza
912	Siempre que camino cerca de acantilados, siento que podría caer. Este pensamiento me llena de ansiedad.	miedo
913	Siento que estoy perdiendo la conexión con las personas que amo. Cada día parece más difícil acercarme a ellos.	depresión
914	Hoy vi una película que solíamos ver en familia. Me llenó de tristeza porque me recordó los momentos felices que ya no compartimos.	tristeza
915	El sonido de una alarma inesperada siempre me pone en alerta. Siento que algo malo está sucediendo.	miedo
916	Últimamente siento que no estoy logrando nada significativo. Cada día parece un desperdicio.	depresión
917	Encontré una foto de mi perro jugando en el jardín. Me llenó de tristeza al recordar cuánto lo extraño.	tristeza
918	Cuando escucho noticias de accidentes, me lleno de miedo. No puedo evitar pensar que algo así podría sucederme.	miedo
919	Siento que no tengo control sobre mi vida. Todo parece estar fuera de mi alcance y eso me llena de desesperanza.	depresión
920	Pasé por el vecindario donde crecí. Me invadió una tristeza profunda al ver cuánto ha cambiado todo.	tristeza
921	Desde que tuve una experiencia aterradora en una tormenta, siempre tengo miedo cuando escucho truenos.	miedo
922	Siento que estoy perdiendo partes de mí mismo cada día. Es como si no quedara nada de la persona que solía ser.	depresión
923	Hoy vi un cuaderno con notas que solíamos escribir juntos. Me llenó de tristeza recordar esos días felices.	tristeza
924	Cuando paso por estacionamientos vacíos, siento que alguien podría estar escondido, esperando. Este miedo no me deja en paz.	miedo
925	No importa cuánto descanse, siempre estoy agotado. Es como si mi cuerpo y mi mente nunca se recuperaran.	depresión
926	Encontré una carta que mi madre escribió para mí antes de irse de viaje. Me llenó de tristeza al recordar cuánto la extraño.	tristeza
927	Desde que me perdí en una ciudad desconocida, tengo miedo cada vez que no reconozco mi entorno. Siempre siento que algo podría pasar.	miedo
928	A veces me siento como un espectador de mi propia vida. No tengo el control, y eso me llena de desesperanza.	depresión
979	Últimamente no tengo ganas de hacer nada. Incluso las cosas que solían hacerme feliz ahora me parecen inútiles.	depresión
929	Vi una fotografía de mi abuela en su jardín. Me llenó de tristeza porque me recordó lo importante que era para mí y cuánto la extraño.	tristeza
930	El sonido de pasos rápidos detrás de mí siempre me hace pensar que algo malo está por suceder. No puedo evitar sentir miedo.	miedo
931	Siento que no estoy avanzando en la vida. Todo lo que hago parece no tener impacto ni propósito.	depresión
932	Hoy escuché la canción favorita de mi pareja fallecida. Me llenó de tristeza al recordar los momentos que compartimos.	tristeza
933	Cuando cruzo una intersección concurrida, siempre tengo miedo de que un auto se aparezca de la nada. Este pensamiento me paraliza.	miedo
934	Últimamente no tengo energía para hacer nada. Todo se siente vacío, como si nada tuviera importancia.	depresión
935	Encontré un juguete que solía compartir con mi hermano cuando éramos pequeños. Me llenó de nostalgia y tristeza al recordar esos tiempos.	tristeza
936	Desde que tuve un accidente menor, cada vez que manejo siento que algo malo podría suceder. Este miedo no me deja tranquilo.	miedo
937	Siento que estoy fallando en todas las áreas de mi vida. Es como si nunca pudiera estar a la altura.	depresión
938	Pasé por la casa de mi infancia. Me detuve y me invadió una profunda tristeza al ver cuánto ha cambiado todo.	tristeza
939	El sonido de un trueno fuerte siempre me llena de ansiedad. Siento que algo terrible está por suceder.	miedo
940	Últimamente siento que estoy completamente solo. Incluso cuando estoy rodeado de gente, me siento desconectado.	depresión
941	Hoy vi una carta antigua de mi abuelo. Me llenó de tristeza porque me recordó cuánto lo extraño y cuánto me apoyaba.	tristeza
942	Desde que escuché sobre un robo cerca de mi vecindario, siempre reviso varias veces las cerraduras antes de dormir. Este miedo no me deja tranquilo.	miedo
943	Siento que cada vez me estoy alejando más de las personas que amo. Este pensamiento me persigue constantemente.	depresión
944	Encontré un álbum de fotos de mis viajes con amigos. Me llenó de tristeza porque me di cuenta de cuánto hemos cambiado.	tristeza
945	Cuando paso cerca de un edificio en construcción, siempre imagino que algo podría caerme encima. Este pensamiento me paraliza.	miedo
946	Cada día se siente igual, como si estuviera atrapado en una rutina que no puedo romper.	depresión
947	Vi una vieja película que solía ver con mi familia. Me llenó de nostalgia y tristeza porque me recordó cuánto extraño esos días.	tristeza
948	Siempre que cruzo un túnel largo, siento que podría derrumbarse. Este pensamiento me llena de ansiedad.	miedo
949	A veces pienso que mi vida no tiene dirección. Es como si estuviera perdido sin un camino claro que seguir.	depresión
950	Pasé por el parque donde solía caminar con mi perro. Me invadió una tristeza profunda al recordar cuánto lo extraño.	tristeza
951	El sonido de una alarma repentina siempre me pone nervioso. Siento que algo malo está sucediendo cerca.	miedo
952	Últimamente siento que todo lo que intento hacer no lleva a nada. Es como si estuviera atrapado en un ciclo interminable.	depresión
953	Hoy vi un dibujo que mi hija me hizo cuando era pequeña. Me llenó de tristeza al recordar cuánto la extraño ahora que está lejos.	tristeza
954	Desde que me quedé atrapado en un ascensor, tengo miedo de volver a usar uno. Siempre siento que podría ocurrir lo mismo.	miedo
955	Me despierto cada día con una sensación de vacío. No importa lo que haga, ese sentimiento nunca desaparece.	depresión
956	Encontré una bufanda que tejió mi abuela. Me llenó de tristeza al recordar cuánto amor ponía en todo lo que hacía por mí.	tristeza
957	Cuando escucho ruidos en la noche, siempre pienso que alguien está afuera. Este pensamiento no me deja dormir.	miedo
958	A veces siento que estoy viviendo una vida que no elegí. Es como si cada día estuviera destinado a fracasar.	depresión
959	Hoy encontré un libro que solía leer con mi madre. Me llenó de tristeza recordar esos momentos felices.	tristeza
960	Siempre que estoy en un lugar oscuro, siento que algo podría salir de las sombras. Este miedo me paraliza.	miedo
961	Siento que no importa cuánto lo intente, nunca será suficiente para nadie, ni siquiera para mí mismo.	depresión
962	Vi una foto antigua de mis abuelos en su jardín. Me llenó de tristeza porque me recordó cuánto los extraño.	tristeza
963	El sonido de pasos fuertes detrás de mí siempre me pone nervioso. No puedo evitar pensar que alguien me sigue.	miedo
964	Cada día se siente como un esfuerzo inútil. Todo lo que hago parece carecer de significado.	depresión
965	Encontré un collar que pertenecía a mi perro. Me llenó de nostalgia y tristeza recordar los días que pasábamos juntos.	tristeza
966	Desde que tuve un susto en el metro, siempre tengo miedo de viajar en transporte público. Pienso que algo podría salir mal.	miedo
967	Me siento atrapado en un ciclo de pensamientos negativos. No importa cuánto lo intente, no logro salir de él.	depresión
968	Pasé por un café donde solía reunirme con amigos. Me invadió una tristeza profunda al darme cuenta de cuánto los extraño.	tristeza
969	Cuando manejo en una carretera desierta, siempre siento que algo podría salir mal. Este pensamiento me llena de ansiedad.	miedo
970	Últimamente siento que mi vida está en pausa. Es como si no pudiera avanzar, sin importar lo que haga.	depresión
971	Hoy vi una grabación de mi fiesta de graduación. Me llenó de tristeza al recordar los sueños que tenía y lo lejos que estoy de cumplirlos.	tristeza
972	Desde que escuché sobre un robo en mi vecindario, reviso las cerraduras varias veces antes de dormir. Este miedo no me deja tranquilo.	miedo
973	A veces siento que no tengo nada que ofrecer. Es como si mi existencia no tuviera impacto en el mundo.	depresión
974	Vi un juguete antiguo que mi hermana y yo compartíamos de niños. Me llenó de tristeza recordar esos tiempos felices.	tristeza
975	El sonido de un vidrio rompiéndose siempre me pone en alerta. Pienso que alguien podría estar intentando entrar.	miedo
976	Me despierto cada día con una sensación de vacío que no logro explicar. Es como si algo faltara constantemente.	depresión
977	Encontré una carta que mi padre me escribió cuando era pequeño. Me llenó de tristeza al recordar cuánto lo extraño.	tristeza
978	Siempre que cruzo un puente alto, siento que podría derrumbarse. Este pensamiento no me deja tranquilo.	miedo
980	Pasé frente a una tienda donde solía ir con mi pareja. Me detuve un momento y no pude evitar llorar al recordar esos momentos.	tristeza
981	Desde que tuve un accidente pequeño, tengo miedo de volver a andar en bicicleta. Siento que algo peor podría pasar.	miedo
982	Siento que no pertenezco a ningún lugar. Es como si siempre estuviera fuera de lugar, sin importar dónde esté.	depresión
983	Vi un álbum de fotos de una reunión familiar. Me llenó de tristeza al darme cuenta de cuánto han cambiado las cosas.	tristeza
984	El sonido de un trueno fuerte siempre me llena de ansiedad. Siento que algo terrible podría suceder.	miedo
985	Cada vez siento que tengo menos fuerzas para seguir adelante. Es como si mi vida estuviera perdiendo sentido.	depresión
986	Hoy escuché una canción que mi madre solía cantar. Me llenó de tristeza recordar cuánto la extraño.	tristeza
987	Cuando camino por un bosque, siempre siento que algo podría aparecer de repente. Este pensamiento me llena de miedo.	miedo
988	Me siento como si estuviera fallando constantemente. No importa lo que haga, siempre parece que no es suficiente.	depresión
989	Encontré una bufanda que tejió mi abuela. Me llenó de tristeza recordar cuánto significaba para mí.	tristeza
990	Siempre que escucho ruidos fuertes en la noche, pienso que alguien está afuera. Este miedo me mantiene despierto.	miedo
991	Siento que cada día es igual al anterior. Todo parece monótono y sin propósito.	depresión
992	Vi una película que solía ver con mis amigos. Me llenó de nostalgia al recordar cuánto nos divertíamos juntos.	tristeza
993	El sonido de una alarma repentina siempre me pone nervioso. Siento que algo malo está sucediendo.	miedo
994	A veces siento que mi vida no tiene dirección. Es como si estuviera perdido sin un camino claro.	depresión
995	Pasé por un parque donde solía caminar con mi abuelo. Me llenó de tristeza recordar cuánto lo extraño.	tristeza
996	Desde que vi un accidente cerca de mi casa, siempre tengo miedo de que algo similar pueda pasar nuevamente.	miedo
997	A veces siento que estoy viviendo en piloto automático. Nada parece tener sentido ni propósito.	depresión
998	Hoy encontré una foto de mi mejor amigo y yo en la escuela. Me llenó de tristeza recordar cuánto nos divertíamos juntos.	tristeza
999	Siempre que escucho un ruido inesperado en casa, pienso que alguien podría haber entrado. Este miedo me mantiene en alerta.	miedo
1000	Últimamente me siento agotado emocionalmente. Es como si cada día fuera más difícil de enfrentar.	depresión
1001	Vi una carta que mi abuela me escribió antes de fallecer. Me llenó de tristeza porque me recordó cuánto la extraño.	tristeza
1002	Desde que vi una tormenta fuerte cerca de mi casa, siempre tengo miedo cuando llueve. Siento que algo malo podría pasar.	miedo
1003	No sé por qué me siento tan vacío. Incluso cuando estoy rodeado de gente, siento que no pertenezco a ningún lugar.	depresión
1004	Encontré un álbum de fotos familiares de unas vacaciones. Me llenó de nostalgia y tristeza al recordar esos días felices.	tristeza
1005	El sonido de pasos en un pasillo oscuro siempre me pone nervioso. Siento que alguien podría estar cerca.	miedo
1006	Siento que cada vez es más difícil concentrarme. Mi mente siempre está ocupada con pensamientos negativos.	depresión
1007	Hoy escuché la canción favorita de mi pareja fallecida. Me llenó de tristeza al recordar los momentos que compartimos.	tristeza
1008	Cuando camino por un callejón oscuro, siempre siento que algo podría aparecer de repente. Este miedo me paraliza.	miedo
1009	Últimamente siento que no tengo control sobre mi vida. Todo parece estar fuera de mi alcance.	depresión
1010	Vi un regalo que mi madre me dio cuando era pequeño. Me llenó de tristeza recordar cuánto significaba para mí.	tristeza
1011	Desde que tuve un susto en un bote, tengo miedo de acercarme al agua. Siempre siento que algo malo podría suceder.	miedo
1012	Cada día me siento más desconectado de las personas que amo. No sé cómo recuperar esa conexión.	depresión
1013	Hoy encontré un juguete antiguo que solía compartir con mi hermano. Me llenó de tristeza recordar cuánto jugábamos juntos.	tristeza
1014	El sonido de ramas crujientes cuando estoy solo en un bosque siempre me pone nervioso. Siento que alguien podría estar cerca.	miedo
1015	Siento que mi vida no tiene dirección. Es como si estuviera caminando sin un destino claro.	depresión
1016	Pasé frente a una cafetería donde solía ir con mi pareja. Me llené de tristeza al recordar los momentos felices que compartimos.	tristeza
1017	Cuando escucho un ruido fuerte en la noche, siempre pienso que alguien está tratando de entrar a mi casa. Este miedo no me deja dormir.	miedo
1018	Últimamente no encuentro alegría en nada. Todo lo que solía disfrutar ahora me parece insignificante.	depresión
1019	Hoy vi un dibujo que mi hija hizo para mí cuando era pequeña. Me llenó de tristeza recordar cuánto la extraño.	tristeza
1020	Desde que me quedé atrapado en un ascensor, tengo miedo de usar uno. Siento que podría ocurrir lo mismo.	miedo
1021	Siento que estoy fallando en todo lo que hago. Es como si nunca pudiera lograr algo significativo.	depresión
1022	Encontré una carta que me escribió mi mejor amigo hace años. Me llenó de tristeza al darme cuenta de cuánto hemos cambiado.	tristeza
1023	Siempre que cruzo una carretera transitada, siento que un auto podría aparecer de repente. Este pensamiento me llena de ansiedad.	miedo
1024	Cada vez siento que tengo menos energía para enfrentar el día. Todo parece tan difícil y pesado.	depresión
1025	Hoy escuché una canción que solía cantar con mi madre. Me llenó de tristeza recordar cuánto la extraño.	tristeza
1026	El sonido de una puerta cerrándose fuerte siempre me pone en alerta. Pienso que alguien podría estar en mi casa.	miedo
1027	Últimamente siento que no tengo nada que ofrecer a los demás. Es como si no tuviera valor alguno.	depresión
1028	Pasé por un parque donde solía jugar con mis amigos. Me invadió una profunda tristeza al recordar esos días.	tristeza
1029	Desde que tuve un accidente menor, tengo miedo de manejar largas distancias. Siempre pienso que algo malo podría suceder.	miedo
1030	Siento que estoy perdiendo partes de mí mismo cada día. Es como si no quedara nada de lo que era antes.	depresión
1085	Extraño demasiado a mi mamá y me parte el alma.	tristeza
1031	Encontré una foto de mi familia celebrando juntos. Me llenó de tristeza recordar cuánto extraño esos momentos.	tristeza
1032	Siempre que escucho pasos fuertes en la calle, pienso que alguien me sigue. Este miedo me mantiene en constante alerta.	miedo
1033	Últimamente siento que soy solo una carga para quienes me rodean. No encuentro una razón para continuar.	depresión
1034	Hoy vi una carta que mi abuela me escribió cuando era niño. Me llenó de tristeza recordar cuánto la extraño.	tristeza
1035	Siempre que estoy en una habitación oscura, siento que algo podría salir de las sombras. Este pensamiento me aterra.	miedo
1036	Siento que no importa cuánto lo intente, siempre termino decepcionando a las personas que amo.	depresión
1037	Vi un regalo que me dio mi mejor amiga hace años. Me llenó de tristeza al recordar lo importante que era para mí.	tristeza
1038	Cuando camino por callejones vacíos, siempre pienso que alguien podría estar escondido, esperando. Este miedo no me deja tranquilo.	miedo
1039	Cada día se siente como una lucha constante. Es como si el peso de todo estuviera aplastándome.	depresión
1040	Encontré un álbum de fotos antiguas de mi infancia. Me llenó de nostalgia y tristeza al recordar cuánto he cambiado.	tristeza
1041	El sonido de pasos en el techo siempre me pone en alerta. Pienso que alguien podría estar tratando de entrar.	miedo
1042	A veces siento que no tengo nada por lo que luchar. Todo lo que hago parece inútil.	depresión
1043	Pasé frente a la casa donde crecí. Me invadió una tristeza profunda al recordar los días felices que pasé allí.	tristeza
1044	Desde que vi un documental sobre incendios, siempre tengo miedo de que algo así suceda en mi casa.	miedo
1045	Últimamente me siento desconectado de todo. Es como si estuviera viendo mi vida pasar sin ser parte de ella.	depresión
1046	Hoy encontré un dibujo que hice de niño. Me llenó de tristeza al recordar lo feliz que era en ese entonces.	tristeza
1047	Cuando manejo en la carretera de noche, siempre siento que algo podría aparecer de repente. Este pensamiento me llena de ansiedad.	miedo
1048	Siento que estoy atrapado en un ciclo de pensamientos negativos. No importa lo que haga, no logro salir de él.	depresión
1049	Vi un video de mi familia en una reunión antigua. Me llenó de tristeza al darme cuenta de cuánto han cambiado las cosas.	tristeza
1050	El sonido de un portazo fuerte siempre me pone nervioso. Pienso que alguien está cerca o que algo malo está por suceder.	miedo
1051	Siento que mi vida está en pausa. Cada día parece igual al anterior, y no sé cómo cambiarlo.	depresión
1052	Pasé por una tienda donde solíamos comprar con mi pareja. Me llené de tristeza al recordar esos momentos felices.	tristeza
1053	Siempre que escucho un ruido inesperado por la noche, pienso que alguien está afuera. Este miedo no me deja dormir.	miedo
1054	Cada vez me siento más agotado emocionalmente. Incluso las cosas simples parecen imposibles de hacer.	depresión
1055	Encontré un libro que mi padre me leía cuando era niño. Me llenó de tristeza al recordar cuánto lo extraño.	tristeza
1056	Desde que tuve un susto en un avión, siempre tengo miedo de volar. Pienso que algo terrible podría suceder.	miedo
1057	Siento que todo lo que intento hacer termina siendo un fracaso. Es como si no pudiera salir adelante.	depresión
1058	Vi un juguete que pertenecía a mi mascota. Me llenó de tristeza al recordar cuánto lo quería y cuánto lo extraño.	tristeza
1059	El sonido de cristales rompiéndose siempre me pone en alerta. Siento que algo malo está sucediendo.	miedo
1060	Últimamente siento que no soy lo suficientemente bueno para nadie. Este pensamiento me persigue constantemente.	depresión
1061	Pasé frente a un restaurante donde solía ir con mis amigos. Me llené de tristeza al recordar cuánto nos divertíamos.	tristeza
1062	Cuando estoy en espacios pequeños, siento que me falta el aire. Este pensamiento me llena de pánico.	miedo
1063	Siento que cada decisión que tomo es incorrecta. Es como si no pudiera confiar en mí mismo.	depresión
1064	Hoy encontré un collar que pertenecía a mi madre. Me llenó de tristeza al recordar cuánto me apoyaba.	tristeza
1065	Desde que tuve un accidente menor, tengo miedo de volver a salir en bicicleta. Pienso que algo peor podría suceder.	miedo
1066	A veces siento que soy invisible para las personas que me rodean. Es como si no existiera.	depresión
1067	Vi una postal que me envió mi mejor amigo hace años. Me llenó de tristeza al darme cuenta de cuánto hemos cambiado.	tristeza
1068	El sonido de un golpe inesperado en la noche siempre me pone nervioso. Pienso que alguien podría estar afuera.	miedo
1069	Siento que estoy perdiendo partes de mí mismo cada día. Es como si ya no quedara nada de quien solía ser.	depresión
1070	Pasé por el parque donde solíamos reunirnos con mi familia. Me llené de tristeza al recordar esos momentos felices.	tristeza
1071	Cuando cruzo un puente alto, siempre siento que podría colapsar. Este pensamiento me llena de ansiedad.	miedo
1086	Extraño demasiado a mi abuelo y me parte el alma.	tristeza
1087	Se me hace un nudo en el pecho cuando pienso en me alejé de un amigo.	tristeza
1088	Siento que nada me ilusiona; no tengo ganas de platicar con nadie.	tristeza
1089	Siento que nada me ilusiona; no tengo ganas de platicar con nadie.	tristeza
1090	No sé cómo manejar esta tristeza; mi perrito se perdió me dejó mal.	tristeza
1091	Hoy me costó levantarme; cualquier canción me pone sensible me recordó terminó la relación.	tristeza
1092	Se me hace un nudo en el pecho cuando pienso en me quedé sin trabajo.	tristeza
1093	Hoy me costó levantarme; no tengo ganas de platicar con nadie me recordó me quedé sin trabajo.	tristeza
1094	Me pesa mucho discutí con mi familia; todo el día he estado apagado.	tristeza
1095	No sé cómo manejar esta tristeza; me quedé sin trabajo me dejó mal.	tristeza
1096	Extraño demasiado a mi abuelo y me parte el alma.	tristeza
1097	No sé cómo manejar esta tristeza; fallé el examen me dejó mal.	tristeza
1098	Me pesa mucho mi perrito se perdió; todo el día he estado apagado.	tristeza
1099	A veces quiero hablar pero me gana el llanto; todo me recuerda lo que pasó.	tristeza
1100	Se me hace un nudo en el pecho cuando pienso en me quedé sin trabajo.	tristeza
1101	Siento que nada me ilusiona; todo me recuerda lo que pasó.	tristeza
1102	Traigo un nudo en la garganta y ganas de llorar por discutí con mi familia.	tristeza
1103	No sé cómo manejar esta tristeza; me quedé sin trabajo me dejó mal.	tristeza
1104	Hoy me costó levantarme; no tengo ganas de platicar con nadie me recordó fallé el examen.	tristeza
1105	Hoy me siento muy triste desde que mi perrito se perdió.	tristeza
1106	Me pesa mucho me quedé sin trabajo; todo el día he estado apagado.	tristeza
1107	Se me hace un nudo en el pecho cuando pienso en fallé el examen.	tristeza
1108	Hoy me costó levantarme; cualquier canción me pone sensible me recordó discutí con mi familia.	tristeza
1109	Se me hace un nudo en el pecho cuando pienso en fallé el examen.	tristeza
1110	Extraño demasiado a mi abuelo y me parte el alma.	tristeza
1111	Me pesa mucho terminó la relación; todo el día he estado apagado.	tristeza
1112	No sé cómo manejar esta tristeza; me alejé de un amigo me dejó mal.	tristeza
1113	Hoy me siento muy triste desde que me alejé de un amigo.	tristeza
1114	No sé cómo manejar esta tristeza; discutí con mi familia me dejó mal.	tristeza
1115	No sé cómo manejar esta tristeza; me quedé sin trabajo me dejó mal.	tristeza
1116	Siento que nada me ilusiona; cualquier canción me pone sensible.	tristeza
1117	A veces quiero hablar pero me gana el llanto; no tengo ganas de platicar con nadie.	tristeza
1118	A veces quiero hablar pero me gana el llanto; todo me recuerda lo que pasó.	tristeza
1119	Traigo un nudo en la garganta y ganas de llorar por mi perrito se perdió.	tristeza
1120	Se me hace un nudo en el pecho cuando pienso en fallé el examen.	tristeza
1121	Me pesa mucho me quedé sin trabajo; todo el día he estado apagado.	tristeza
1122	No sé cómo manejar esta tristeza; me alejé de un amigo me dejó mal.	tristeza
1123	Siento que nada me ilusiona; no tengo ganas de platicar con nadie.	tristeza
1124	A veces quiero hablar pero me gana el llanto; todo me recuerda lo que pasó.	tristeza
1125	Siento que nada me ilusiona; no tengo ganas de platicar con nadie.	tristeza
1126	No sé cómo manejar esta tristeza; discutí con mi familia me dejó mal.	tristeza
1127	Me pesa mucho terminó la relación; todo el día he estado apagado.	tristeza
1128	Traigo un nudo en la garganta y ganas de llorar por fallé el examen.	tristeza
1129	Evito los lugares con mucha gente porque me falta el aire.	miedo
1130	Traigo miedo de que me desmaye en la calle y el corazón se me acelera.	miedo
1131	Me preocupa perder el control cuando tomar el transporte.	miedo
1132	Me cuesta dormir por el miedo a me pase algo malo.	miedo
1133	Voy a presentar ir a una fiesta y me tiembla todo.	miedo
1134	Últimamente cualquier ruido me pone en alerta; me abruma el ruido.	miedo
1135	Traigo miedo de que pierda el control y el corazón se me acelera.	miedo
1136	Evito los lugares con mucha gente porque siento que no puedo escapar.	miedo
1137	Voy a presentar presentar en clase y me tiembla todo.	miedo
1138	Voy a presentar ir a una fiesta y me tiembla todo.	miedo
1139	Voy a presentar el examen de mañana y me tiembla todo.	miedo
1140	Evito los lugares con mucha gente porque me abruma el ruido.	miedo
1141	Últimamente cualquier ruido me pone en alerta; me falta el aire.	miedo
1142	Cuando pienso en ir al trabajo, me sudan las manos y me mareo.	miedo
1143	Me da ansiedad salir de casa; siento que me quede sin aire.	miedo
1144	Ayer tuve un ataque de pánico; temo que haga el ridículo otra vez.	miedo
1145	Cuando pienso en tomar el transporte, me sudan las manos y me mareo.	miedo
1146	Últimamente cualquier ruido me pone en alerta; me falta el aire.	miedo
1147	Voy a presentar tomar el transporte y me tiembla todo.	miedo
1148	Ayer tuve un ataque de pánico; temo que me quede sin aire otra vez.	miedo
1149	Siento que algo malo va a pasar si tomar el transporte.	miedo
1150	Siento que algo malo va a pasar si ir a una fiesta.	miedo
1151	Últimamente cualquier ruido me pone en alerta; me falta el aire.	miedo
1152	Siento que algo malo va a pasar si el examen de mañana.	miedo
1153	Traigo miedo de que pierda el control y el corazón se me acelera.	miedo
1154	Evito los lugares con mucha gente porque me abruma el ruido.	miedo
1155	Últimamente cualquier ruido me pone en alerta; siento que no puedo escapar.	miedo
1156	Últimamente cualquier ruido me pone en alerta; siento que no puedo escapar.	miedo
1157	Últimamente cualquier ruido me pone en alerta; me abruma el ruido.	miedo
1158	Evito los lugares con mucha gente porque me abruma el ruido.	miedo
1159	Traigo miedo de que me quede sin aire y el corazón se me acelera.	miedo
1160	Me preocupa perder el control cuando tomar el transporte.	miedo
1161	Me da ansiedad salir de casa; siento que me quede sin aire.	miedo
1162	Cuando pienso en ir al trabajo, me sudan las manos y me mareo.	miedo
1163	Me cuesta dormir por el miedo a me desmaye en la calle.	miedo
1164	Me preocupa perder el control cuando tomar el transporte.	miedo
1166	Evito los lugares con mucha gente porque siento que no puedo escapar.	miedo
1167	Traigo miedo de que me pase algo malo y el corazón se me acelera.	miedo
1168	Traigo miedo de que me quede sin aire y el corazón se me acelera.	miedo
1169	Me cuesta dormir por el miedo a haga el ridículo.	miedo
1170	Me preocupa perder el control cuando presentar en clase.	miedo
1171	Me preocupa perder el control cuando ir a una fiesta.	miedo
1172	Traigo miedo de que pierda el control y el corazón se me acelera.	miedo
1173	Siento que algo malo va a pasar si presentar en clase.	miedo
1174	Ayer tuve un ataque de pánico; temo que me pase algo malo otra vez.	miedo
1175	Ayer tuve un ataque de pánico; temo que me desmaye en la calle otra vez.	miedo
1176	Últimamente cualquier ruido me pone en alerta; siento que no puedo escapar.	miedo
1177	Ayer tuve un ataque de pánico; temo que me desmaye en la calle otra vez.	miedo
1178	Cuando pienso en tomar el transporte, me sudan las manos y me mareo.	miedo
1179	Todo se siente gris y sin sentido desde desde ayer.	depresión
1180	No logro concentrarme; me pierdo viendo el techo y me frustro.	depresión
1181	Siento vacío; ni las cosas que me gustaban me importan.	depresión
1182	No logro concentrarme; me pierdo viendo el techo y me frustro.	depresión
1183	Me aíslo de todos; no quiero preocupar a nadie.	depresión
1184	Cada día amanezco agotado aunque duerma; me pierdo viendo el techo.	depresión
1185	Todo se siente gris y sin sentido desde hace una semana.	depresión
1186	No tengo energía para nada; siento un cansancio constante.	depresión
1187	No tengo energía para nada; me pierdo viendo el techo.	depresión
1188	Cada día amanezco agotado aunque duerma; me reprocho todo.	depresión
1189	Cada día amanezco agotado aunque duerma; me reprocho todo.	depresión
1190	Me aíslo de todos; no quiero preocupar a nadie.	depresión
1191	Quisiera hacer algo, pero el cuerpo no me responde.	depresión
1192	Siento vacío; ni las cosas que me gustaban me importan.	depresión
1193	No tengo energía para nada; me reprocho todo.	depresión
1194	No logro concentrarme; me reprocho todo y me frustro.	depresión
1195	Pienso que nunca va a mejorar; siento un cansancio constante.	depresión
1196	Todo se siente gris y sin sentido desde desde ayer.	depresión
1197	Quisiera hacer algo, pero el cuerpo no me responde.	depresión
1198	No tengo energía para nada; solo quiero estar acostado.	depresión
1199	No tengo energía para nada; solo quiero estar acostado.	depresión
1200	Hoy apenas pude levantarme de la cama; me reprocho todo.	depresión
1201	Me cuesta hasta bañarme o comer bien; siento un cansancio constante.	depresión
1202	Cada día amanezco agotado aunque duerma; me reprocho todo.	depresión
1203	Me aíslo de todos; no quiero preocupar a nadie.	depresión
1204	Quisiera hacer algo, pero el cuerpo no me responde.	depresión
1205	Me aíslo de todos; no quiero preocupar a nadie.	depresión
1206	Hoy apenas pude levantarme de la cama; me pierdo viendo el techo.	depresión
1207	Todo se siente gris y sin sentido desde hace una semana.	depresión
1208	Todo se siente gris y sin sentido desde hace un mes.	depresión
1209	Todo se siente gris y sin sentido desde desde el semestre pasado.	depresión
1210	Siento vacío; ni las cosas que me gustaban me importan.	depresión
1211	Hoy apenas pude levantarme de la cama; siento un cansancio constante.	depresión
1212	No tengo energía para nada; solo quiero estar acostado.	depresión
1213	No logro concentrarme; me reprocho todo y me frustro.	depresión
1214	Todo se siente gris y sin sentido desde hace una semana.	depresión
1215	Pienso que nunca va a mejorar; solo quiero estar acostado.	depresión
1216	Siento vacío; ni las cosas que me gustaban me importan.	depresión
1217	Cada día amanezco agotado aunque duerma; me pierdo viendo el techo.	depresión
1218	Todo se siente gris y sin sentido desde hace una semana.	depresión
1219	Hoy apenas pude levantarme de la cama; me pierdo viendo el techo.	depresión
1220	Cada día amanezco agotado aunque duerma; me pierdo viendo el techo.	depresión
1221	Siento vacío; ni las cosas que me gustaban me importan.	depresión
1222	Me cuesta hasta bañarme o comer bien; solo quiero estar acostado.	depresión
1223	Me aíslo de todos; no quiero preocupar a nadie.	depresión
1224	No logro concentrarme; me pierdo viendo el techo y me frustro.	depresión
1225	Hoy apenas pude levantarme de la cama; siento un cansancio constante.	depresión
1226	Quisiera hacer algo, pero el cuerpo no me responde.	depresión
1227	No logro concentrarme; siento un cansancio constante y me frustro.	depresión
1228	Siento vacío; ni las cosas que me gustaban me importan.	depresión
\.


--
-- Data for Name: historial_conversaciones; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.historial_conversaciones (id, texto_usuario, emocion_detectada, respuesta, fecha, conversation_id, score) FROM stdin;
1	me siento triste	tristeza	Incluso en los momentos más difíciles, siempre hay esperanza. Estoy aquí para ti.\n\nemociones	2025-04-12 20:51:35.514332	\N	\N
2	muchas gracias	miedo	Estoy contigo mientras enfrentamos esto. No tienes que hacerlo solo.\n\nemociones	2025-04-12 20:51:52.372006	\N	\N
3	como estas?	tristeza	Respira conmigo. Vamos a buscar juntos la calma que necesitas en este momento.\n\nemociones	2025-04-12 20:58:32.072734	\N	\N
4	me siento triste	tristeza	Estoy aquí para escucharte y ayudarte a encontrar claridad.\n\nemociones	2025-04-12 20:58:46.813806	\N	\N
5	no se que hacer, mi novia me dejó	tristeza	Es normal sentir tristeza en momentos difíciles. Estoy aquí para caminar contigo a través de esto.\n\nemociones	2025-04-12 21:00:19.95408	\N	\N
6	Hola, me siento triste	tristeza	A veces, enfrentarnos a nuestros miedos con alguien más puede hacer que se sientan menos grandes. Estoy aquí para ti.\n\nemociones	2025-10-06 11:35:26.164066	\N	\N
7	No puedo dormir, mi mente no se calla	tristeza	Tus emociones importan y reflejan la profundidad de lo que sientes. Estoy aquí para sostenerte en este momento.\n\nemociones	2025-10-06 11:40:15.035396	\N	\N
8	Siento que nada va a mejorar, todo se ve oscuro ultimamente	tristeza	Estoy aquí para ofrecerte un espacio seguro donde puedas expresar lo que sientes.\n\nemociones	2025-10-06 11:41:31.269963	\N	\N
9	Hola, ¿puedes quedarte un momento?	miedo	Respira profundamente conmigo. Con cada respiración, encontrarás un poco más de calma.\n\nemociones	2025-10-06 11:43:10.470028	\N	\N
10	Hoy amanecí con un nudo en la garganta y muchas ganas de llorar.	miedo	Odio a los tiburones y no saber lo que hay en el profundo mar azul. La idea de estar varado en el océano me aterroriza\n\n¿qué	2025-10-06 13:26:31.654914	\N	\N
11	Siento que nada va a mejorar, todo se ve gris	tristeza	Oh Dios. ¿Esa tienda tiene toallitas desinfectantes?\n\n¿qué	2025-10-06 13:27:09.324851	\N	\N
12	Mañana presento y me tiemblan las manos de nervios	depresión	Puede que tenga que vivir por mi cuenta sin esposa ni hijo.\n\n¿qué	2025-10-06 13:27:34.977486	\N	\N
13	me siento triste	miedo	Sí, fue muy divertido, no quería que terminara.\n\n¿qué	2025-10-06 13:39:30.832081	\N	\N
14	Holaaa me siento muy feliz	tristeza	Nos estábamos separando.\n\n¿qué	2025-10-06 13:40:01.412296	\N	\N
\.


--
-- Data for Name: poemas_motivadores; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.poemas_motivadores (id, texto) FROM stdin;
1	Siempre habrá un amanecer que ilumine tu día.
2	Aunque parezca difícil, nunca olvides tu fortaleza.
3	La felicidad está en los pequeños momentos que construyes.
4	Hoy puede ser el día en que todo comience a mejorar.
5	Eres más fuerte de lo que imaginas y más amado de lo que crees.
\.


--
-- Data for Name: respuestas_emocionales; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.respuestas_emocionales (id, emocion, respuesta) FROM stdin;
1	empatia	Entiendo que este es un momento difícil para ti. ¿Cómo puedo acompañarte mejor?
2	empatia	Estoy aquí para escucharte. ¿Te gustaría contarme más?
3	empatia	No estás solo, estoy aquí para apoyarte en lo que necesites.
4	empatia	Estoy aquí para escucharte sin juzgar. ¿Qué quieres compartir conmigo?
5	empatia	Lamento mucho que estés pasando por esto. Estoy aquí contigo.
6	empatia	Es natural sentirte así. Quiero que sepas que no estás solo.
7	empatia	Entiendo lo difícil que puede ser enfrentar esto. Estoy aquí para apoyarte.
8	empatia	Tus sentimientos son válidos, y me importa mucho cómo te sientes.
9	empatia	Gracias por compartir esto conmigo. Estoy aquí para ayudarte.
10	empatia	Sé que hablar de esto no es fácil. Valoro que lo estés haciendo.
11	empatia	Estoy aquí para escucharte y apoyarte de la manera que necesites.
12	empatia	Tus sentimientos importan. Estoy aquí para validarlos.
13	empatia	Quiero asegurarme de que te sientas escuchado y comprendido.
14	empatia	Lo que estás sintiendo es importante. Estoy aquí para escucharte y acompañarte.
15	empatia	Sé que esto puede ser difícil de expresar. Estoy aquí para darte el espacio que necesites.
17	empatia	Lamento que estés pasando por esto. Estoy aquí para caminar contigo en este proceso.
18	empatia	Hablar de lo que sientes puede ser complicado, pero estoy aquí para escucharte sin prisa.
19	empatia	No importa cuánto tiempo necesites, estoy aquí contigo.
20	empatia	Tus palabras son importantes para mí. Estoy aquí para escucharte con atención.
21	empatia	Quiero asegurarme de que sientas que tienes un lugar seguro para hablar. Estoy aquí para ti.
22	empatia	Aprecio que estés compartiendo esto conmigo. Estoy aquí para apoyarte de cualquier manera que pueda.
23	empatia	Sé que no siempre es fácil hablar de estas cosas. Estoy aquí para ti en todo momento.
24	empatia	Entiendo que esto puede ser abrumador. Estoy aquí para apoyarte en cada paso.
25	empatia	Gracias por confiar en mí. Estoy aquí para escucharte y ayudarte.
26	empatia	Tus sentimientos son válidos, y estoy aquí para ayudarte a procesarlos.
27	empatia	Quiero que sepas que puedes compartir lo que necesites. Estoy aquí para escuchar.
28	empatia	Aprecio que estés hablando de esto conmigo. Estoy aquí para ayudarte a sobrellevarlo.
29	empatia	Entiendo que puede ser difícil abrirse. Estoy aquí para escuchar y acompañarte.
30	empatia	Quiero que sepas que tus sentimientos tienen un lugar aquí. Estoy contigo.
31	empatia	No necesitas enfrentarte a esto solo. Estoy aquí para caminar a tu lado.
32	empatia	Es valiente compartir lo que sientes. Estoy aquí para apoyarte en todo lo que necesites.
33	empatia	Estoy aquí para brindarte un espacio seguro donde puedas expresar lo que sientes.
34	empatia	Quiero asegurarme de que te sientas comprendido y apoyado. Estoy aquí para ti.
35	empatia	Sé que esto puede ser difícil de afrontar. Estoy aquí para escucharte y apoyarte.
36	empatia	Aprecio que estés compartiendo tus pensamientos conmigo. Estoy aquí para ayudarte.
37	empatia	Quiero que sepas que no importa lo que estés sintiendo, estoy aquí para ti.
38	empatia	Estoy aquí para ayudarte a encontrar claridad en este momento difícil.
39	empatia	Tus sentimientos son importantes, y estoy aquí para validarlos y acompañarte.
40	empatia	Gracias por permitirme estar aquí contigo. Estoy aquí para escucharte sin juicio.
41	empatia	Sé que esto puede ser un momento complicado, pero no estás solo. Estoy aquí contigo.
42	empatia	Estoy aquí para ofrecerte mi apoyo y comprensión en todo lo que necesites.
43	empatia	Sé que este momento puede ser abrumador. Estoy aquí para ayudarte a sobrellevarlo.
44	empatia	Lo que estás pasando importa, y estoy aquí para escucharte y apoyarte.
45	empatia	Tómate el tiempo que necesites para hablar. Estoy aquí para ti.
46	empatia	Quiero que sepas que tienes un espacio seguro conmigo para expresar lo que sientes.
47	empatia	Entiendo lo importante que es esto para ti. Estoy aquí para escucharte.
48	empatia	Tus emociones son válidas, y me importa cómo estás. Estoy aquí para ayudarte.
49	empatia	Sé que esto puede ser difícil de procesar. Estoy aquí para acompañarte paso a paso.
50	empatia	Estoy aquí para ti, sin importar cuánto tiempo necesites para compartir lo que sientes.
51	empatia	Aprecio que estés confiando en mí para hablar de esto. Estoy aquí para apoyarte.
52	empatia	Es normal sentirse así en momentos complicados. Estoy aquí para escucharte.
53	empatia	Tu bienestar es importante para mí. Estoy aquí para acompañarte en este momento.
54	empatia	Sé que esto puede ser un desafío. Estoy aquí para caminar contigo y ofrecerte mi apoyo.
55	empatia	Estoy aquí para escucharte con atención y sin juzgar. Quiero que sepas que estoy contigo.
56	empatia	Tus palabras son valiosas, y estoy aquí para ayudarte a expresar lo que necesitas.
57	empatia	Lo que estás sintiendo importa, y estoy aquí para ofrecerte un espacio seguro.
58	empatia	Gracias por abrirte y compartir esto conmigo. Estoy aquí para apoyarte en todo lo que necesites.
59	empatia	Sé que no siempre es fácil hablar de estas cosas. Estoy aquí para escucharte cuando estés listo.
60	empatia	No importa cuán pequeño o grande sea lo que sientes, estoy aquí para acompañarte.
61	empatia	Tu confianza en mí para hablar de esto significa mucho. Estoy aquí para escucharte.
62	empatia	Estoy aquí para ti, sin expectativas, solo para escucharte y apoyarte.
63	empatia	Es un acto valiente compartir lo que sientes. Estoy aquí para acompañarte en este proceso.
64	empatia	No estás solo en esto. Estoy aquí para ayudarte de la manera que necesites.
65	empatia	Quiero que sepas que estoy aquí para escuchar, sin importar cuánto tiempo necesites.
66	empatia	Tus sentimientos son importantes. Estoy aquí para validarlos y ayudarte a procesarlos.
67	empatia	Quiero asegurarme de que sientas que tienes a alguien a tu lado. Estoy aquí para ti.
68	empatia	Sé que esto puede ser un momento difícil. Estoy aquí para escucharte con atención y empatía.
69	empatia	No hay prisa para hablar. Estoy aquí para ofrecerte el apoyo que necesitas en este momento.
70	empatia	Aprecio que estés compartiendo tus pensamientos y sentimientos conmigo. Estoy aquí para ayudarte.
71	empatia	Tu bienestar es una prioridad, y estoy aquí para apoyarte de cualquier manera que pueda.
72	empatia	Estoy aquí para escuchar con atención y estar contigo en este proceso.
73	empatia	Tus emociones son importantes y merecen ser reconocidas. Estoy aquí para ti.
74	empatia	Sé que esto no es fácil. Quiero que sepas que estoy aquí contigo en todo momento.
75	empatia	No tienes que enfrentar esto solo. Estoy aquí para acompañarte y ofrecerte mi apoyo.
76	empatia	Quiero que sepas que siempre tienes un lugar seguro aquí para hablar de lo que sientes.
77	empatia	Lo que estás viviendo importa, y estoy aquí para ayudarte a navegar este momento.
78	empatia	Gracias por compartir esto conmigo. Estoy aquí para apoyarte de la forma en que lo necesites.
79	empatia	Sé que esto puede ser complicado. Estoy aquí para escuchar y ayudarte a encontrar claridad.
80	empatia	Tus sentimientos son válidos, y estoy aquí para validarlos y ayudarte a procesarlos.
81	empatia	Tu bienestar es importante para mí. Estoy aquí para ayudarte a encontrar la manera de sentirte mejor.
82	empatia	Puedes tomarte el tiempo que necesites para expresar lo que sientes. Estoy aquí contigo.
83	empatia	Sé que lo que estás pasando es difícil. Estoy aquí para escucharte y apoyarte.
84	empatia	Estoy aquí para ti, dispuesto a escuchar lo que quieras compartir.
85	empatia	Es importante para mí que te sientas comprendido. Estoy aquí para escuchar sin juzgar.
86	empatia	Tus sentimientos son reales y valen la pena ser escuchados. Estoy aquí para ti.
87	empatia	No tienes que resolver todo de inmediato. Estoy aquí para acompañarte en este proceso.
88	empatia	Estoy aquí para ofrecerte un espacio seguro donde puedas compartir lo que sientes.
89	empatia	Sé que esto puede ser complicado de expresar. Estoy aquí para ayudarte a encontrar las palabras.
90	empatia	Gracias por abrirte conmigo. Estoy aquí para escuchar con atención y respeto.
91	empatia	Tus emociones importan, y estoy aquí para ayudarte a procesarlas a tu ritmo.
92	empatia	Estoy aquí para ti, sin importar lo grande o pequeño que parezca lo que estás sintiendo.
93	empatia	Lo que estás sintiendo es válido, y estoy aquí para ayudarte a manejarlo.
94	empatia	Sé que este es un momento difícil. Estoy aquí para ofrecerte mi apoyo y comprensión.
95	empatia	Puedes hablar conmigo sobre lo que necesites. Estoy aquí para escuchar con empatía.
96	empatia	Estoy aquí para ofrecerte apoyo y acompañarte mientras navegas este momento.
97	empatia	Entiendo que a veces puede ser difícil hablar de esto. Estoy aquí para escucharte cuando estés listo.
98	empatia	Tus palabras son importantes para mí. Estoy aquí para escucharlas con atención y cuidado.
99	empatia	Estoy aquí para ti, sin importar lo que necesites compartir o procesar.
100	empatia	Quiero que sepas que no estás solo. Estoy aquí contigo en todo momento.
101	empatia	Puedes confiar en mí para escucharte sin prisa y sin juicio. Estoy aquí para apoyarte.
102	empatia	Sé que esto no es fácil, pero estoy aquí para brindarte el apoyo que necesitas.
103	empatia	Gracias por confiar en mí. Estoy aquí para escuchar y ofrecerte mi apoyo.
104	empatia	Tus sentimientos son importantes, y estoy aquí para validarlos y ofrecerte mi ayuda.
105	empatia	Aprecio que te estés abriendo conmigo. Estoy aquí para acompañarte en este proceso.
106	empatia	Es natural sentirte así. Estoy aquí para ayudarte a sobrellevarlo.
107	empatia	Lo que estás sintiendo importa, y estoy aquí para ayudarte a procesarlo.
108	empatia	Quiero que sepas que puedes contar conmigo. Estoy aquí para ofrecerte mi apoyo.
109	empatia	Tus emociones son válidas, y estoy aquí para ayudarte a manejarlas de la mejor manera posible.
110	empatia	Sé que no siempre es fácil abrirse, pero quiero que sepas que estoy aquí para ti.
111	empatia	Estoy aquí para escucharte con atención y acompañarte en este momento complicado.
112	empatia	No tienes que enfrentarte a esto solo. Estoy aquí para brindarte apoyo.
113	empatia	Gracias por compartir tus pensamientos conmigo. Estoy aquí para ayudarte en lo que necesites.
114	empatia	Estoy aquí para ofrecerte un espacio seguro donde puedas expresar lo que sientes.
115	empatia	Quiero asegurarme de que te sientas escuchado y apoyado. Estoy aquí contigo.
116	empatia	Es un acto valiente compartir lo que sientes. Estoy aquí para escucharte y apoyarte.
117	empatia	No importa lo que estés sintiendo, estoy aquí para ayudarte a procesarlo.
118	empatia	Sé que puede ser difícil, pero estoy aquí para escucharte sin prisa.
119	empatia	Lo que estás pasando es importante, y estoy aquí para ayudarte a encontrar claridad.
120	empatia	Estoy aquí para ti en todo momento. No tienes que enfrentarlo solo.
121	empatia	Tus palabras son importantes, y estoy aquí para escucharlas con empatía y comprensión.
122	empatia	Sé que esto puede ser abrumador, pero no tienes que enfrentarlo solo. Estoy aquí para ti.
123	empatia	Gracias por confiar en mí. Estoy aquí para escucharte y ofrecerte mi apoyo.
124	empatia	No tienes que preocuparte por ser juzgado. Estoy aquí para escucharte con atención.
125	empatia	Sé que este momento puede ser complicado. Estoy aquí para ayudarte a encontrar un poco de claridad.
126	empatia	Aprecio que estés compartiendo esto conmigo. Estoy aquí para ti en lo que necesites.
127	empatia	Tus sentimientos son válidos, y me importa lo que estás experimentando. Estoy contigo.
128	empatia	No tienes que enfrentarte a esto solo. Estoy aquí para escucharte y apoyarte.
129	empatia	Estoy aquí para acompañarte mientras atraviesas este momento difícil. No estás solo.
130	empatia	Entiendo que puede ser difícil hablar de esto. Estoy aquí para escucharte sin juicio.
131	empatia	Tu bienestar importa mucho. Estoy aquí para apoyarte de cualquier manera que necesites.
132	empatia	Tus emociones son importantes y merecen ser escuchadas. Estoy aquí para ti.
133	empatia	Quiero que sepas que estoy aquí para ti, sin importar lo que estés sintiendo.
134	empatia	Es un acto valiente compartir tus pensamientos. Estoy aquí para acompañarte en este camino.
135	empatia	Lo que estás viviendo es importante, y estoy aquí para escucharte con atención.
136	empatia	Estoy aquí para brindarte un espacio seguro donde puedas compartir lo que sientes.
137	empatia	Sé que esto puede ser abrumador. Estoy aquí para caminar contigo en este proceso.
138	empatia	Quiero que sepas que no importa cuán grande o pequeño sea el problema, estoy aquí para ti.
139	empatia	Tus palabras son importantes. Estoy aquí para ayudarte a procesarlas y encontrar claridad.
140	empatia	A veces, solo necesitamos a alguien que escuche. Estoy aquí para ser esa persona para ti.
141	empatia	Quiero asegurarme de que te sientas escuchado y comprendido. Estoy aquí contigo.
142	empatia	Gracias por confiar en mí para hablar de esto. Estoy aquí para apoyarte en lo que necesites.
143	empatia	No tienes que pasar por esto solo. Estoy aquí para ayudarte a encontrar un poco de alivio.
144	empatia	Tus emociones son válidas, y estoy aquí para ofrecerte el apoyo que necesitas.
145	empatia	Sé que puede ser difícil encontrar las palabras, pero estoy aquí para escuchar con atención.
146	empatia	Estoy aquí para ti, dispuesto a ofrecerte un espacio donde puedas expresarte libremente.
147	empatia	Tus sentimientos importan y merecen ser reconocidos. Estoy aquí para ayudarte a manejarlos.
148	empatia	Es valiente hablar de lo que estás sintiendo. Estoy aquí para apoyarte mientras lo haces.
149	empatia	Estoy aquí contigo, dispuesto a escuchar y ofrecerte mi apoyo incondicional.
150	empatia	Tu bienestar es una prioridad, y estoy aquí para acompañarte en este momento difícil.
151	empatia	Entiendo que esto puede ser un desafío. Estoy aquí para escucharte sin prisa ni juicio.
152	empatia	Sé que este puede ser un momento complicado. Estoy aquí para ayudarte a sobrellevarlo.
153	empatia	Gracias por abrirte conmigo. Estoy aquí para apoyarte de la forma que necesites.
154	empatia	Tus emociones son valiosas, y estoy aquí para ayudarte a explorarlas y comprenderlas.
155	empatia	No estás solo en esto. Estoy aquí para ofrecerte mi apoyo en cada paso del camino.
156	empatia	Tus pensamientos son importantes para mí. Estoy aquí para escucharte con atención y cuidado.
157	empatia	Estoy aquí para ti, para que puedas compartir lo que sientes sin temor a ser juzgado.
158	empatia	Quiero asegurarme de que te sientas acompañado en este proceso. Estoy aquí contigo.
159	empatia	Lo que estás experimentando es válido. Estoy aquí para escucharte y apoyarte.
160	empatia	Estoy aquí para ti, dispuesto a acompañarte mientras navegas por este momento difícil.
161	empatia	Aprecio que confíes en mí para hablar de esto. Estoy aquí para ofrecerte mi comprensión y apoyo.
162	empatia	Tus sentimientos tienen un lugar aquí. Estoy dispuesto a escucharte y caminar contigo en esto.
163	empatia	Entiendo que esto puede ser complicado. Estoy aquí para ayudarte a encontrar una forma de avanzar.
164	empatia	Es importante para mí que te sientas comprendido. Estoy aquí para escucharte y acompañarte.
165	empatia	Sé que este momento puede ser abrumador. Estoy aquí para ofrecerte apoyo y tranquilidad.
166	empatia	Tus emociones son importantes, y estoy aquí para ayudarte a procesarlas con calma y cuidado.
167	empatia	Estoy aquí para escucharte, sin importar lo que quieras compartir. Tómate tu tiempo.
168	empatia	Gracias por permitirme estar aquí para ti. Estoy dispuesto a escucharte y apoyarte.
169	empatia	Sé que esto puede ser difícil. Estoy aquí para ayudarte a navegar este momento de la mejor manera posible.
170	empatia	Tus pensamientos y emociones importan. Estoy aquí para escucharte y acompañarte en este camino.
171	empatia	Entiendo lo importante que es esto para ti. Estoy aquí para ayudarte a encontrar claridad y consuelo.
172	empatia	Quiero que sepas que tienes mi apoyo incondicional. Estoy aquí para escucharte sin juicio.
173	empatia	Estoy aquí para ofrecerte un espacio seguro donde puedas hablar de lo que te preocupa.
174	empatia	Tus sentimientos merecen ser validados y comprendidos. Estoy aquí para acompañarte en este proceso.
175	empatia	Sé que esto no es fácil de expresar. Estoy aquí para escucharte con respeto y atención.
176	empatia	Aprecio tu valentía al compartir esto conmigo. Estoy aquí para ayudarte de la manera que necesites.
177	empatia	Estoy aquí para escucharte y apoyarte en lo que necesites mientras enfrentas este momento.
178	empatia	Tus palabras son importantes. Estoy aquí para brindarte un espacio donde puedas expresarte libremente.
179	empatia	Quiero asegurarme de que te sientas comprendido y valorado. Estoy aquí contigo en este camino.
180	empatia	Sé que esto puede ser un momento complicado, pero no tienes que enfrentarlo solo. Estoy aquí para ti.
181	empatia	Aprecio que compartas tus sentimientos conmigo. Estoy aquí para apoyarte.
182	empatia	Entiendo que este puede ser un momento complicado. Estoy aquí para ayudarte.
184	empatia	No tienes que enfrentarte a esto solo. Estoy aquí para ofrecerte mi apoyo.
185	empatia	Estoy aquí contigo, dispuesto a escuchar y acompañarte en este proceso.
186	empatia	Tus sentimientos son válidos, y estoy aquí para ayudarte a manejarlos.
187	empatia	Es valiente compartir tus pensamientos y emociones. Estoy aquí para ti.
188	empatia	Sé que esto puede ser abrumador. Estoy aquí para caminar contigo en este camino.
189	empatia	Tus palabras tienen un lugar aquí. Estoy aquí para escuchar y comprender.
190	empatia	Aprecio tu confianza en mí. Estoy aquí para ofrecerte mi comprensión y apoyo.
1301	miedo	No tienes que enfrentar esto solo. Estoy aquí para apoyarte.
191	empatia	Es importante saber que no estás solo. Estoy aquí para ti en cada paso.
193	empatia	Sé que esto puede ser difícil. Estoy aquí para ayudarte a sobrellevarlo.
194	empatia	Tus emociones son valiosas, y estoy aquí para ayudarte a procesarlas.
195	empatia	Quiero que sepas que siempre puedes contar conmigo. Estoy aquí para ti.
196	empatia	Es un acto valiente compartir tus pensamientos. Estoy aquí para apoyarte.
197	empatia	Aprecio que estés hablando de esto conmigo. Estoy aquí para ayudarte.
198	empatia	Tus sentimientos importan, y estoy aquí para validarlos y apoyarte.
199	empatia	Estoy aquí para ofrecerte mi apoyo incondicional en este momento difícil.
200	empatia	Es importante para mí que te sientas escuchado. Estoy aquí para ti.
201	empatia	Estoy aquí para ti, dispuesto a escuchar y acompañarte en este camino.
202	empatia	Tus emociones merecen ser escuchadas y validadas. Estoy aquí para ti.
203	empatia	Quiero que sepas que no importa qué, estoy aquí para ti.
205	empatia	Sé que esto puede ser un desafío. Estoy aquí para escucharte sin juicio.
206	empatia	Tus emociones son válidas, y estoy aquí para ayudarte a manejarlas.
207	empatia	Estoy aquí para ofrecerte mi apoyo y comprensión en este momento complicado.
208	empatia	Es valiente compartir lo que sientes. Estoy aquí para apoyarte en todo momento.
209	empatia	Tus sentimientos son importantes, y estoy aquí para ayudarte a procesarlos.
210	empatia	Estoy aquí para ti, dispuesto a escuchar y ofrecer mi apoyo.
211	empatia	Aprecio que estés compartiendo esto conmigo. Estoy aquí para apoyarte.
213	empatia	Es importante que sepas que estoy aquí para ti, sin importar lo que necesites.
214	empatia	Estoy aquí para ofrecerte un espacio seguro donde puedas hablar de lo que sientes.
215	empatia	Tus palabras son importantes, y estoy aquí para ayudarte a procesarlas.
216	empatia	Sé que esto puede ser un momento complicado. Estoy aquí para ofrecerte mi apoyo.
218	pregunta_abierta	¿Qué te gustaría compartir conmigo sobre cómo te sientes?
219	pregunta_abierta	¿Qué piensas que ha sido lo más difícil últimamente?
220	pregunta_abierta	¿Hay algo específico que te preocupa o te entristece?
221	pregunta_abierta	¿Cómo puedo ayudarte a encontrar un poco más de claridad?
222	pregunta_abierta	¿Qué piensas que te ha estado afectando más últimamente?
223	pregunta_abierta	¿Qué es lo que más necesitas en este momento?
224	pregunta_abierta	¿Hay algo que desearías que los demás entendieran sobre cómo te sientes?
225	pregunta_abierta	¿Qué pensamientos vienen a tu mente con más frecuencia en estos días?
226	pregunta_abierta	¿Cómo describirías lo que estás sintiendo ahora mismo?
227	pregunta_abierta	¿Qué cosas crees que podrían ayudarte a sentirte mejor?
228	pregunta_abierta	¿Qué te gustaría cambiar o mejorar sobre cómo te sientes últimamente?
229	pregunta_abierta	¿Hay algo que te esté dando vueltas en la mente y quieras compartir?
230	pregunta_abierta	¿Qué crees que ha sido lo más desafiante para ti últimamente?
231	pregunta_abierta	¿Qué crees que podría traerte un poco de alivio en este momento?
232	pregunta_abierta	¿Qué aspectos de tu situación crees que son más difíciles de manejar?
233	pregunta_abierta	¿Hay algo que sientas que no puedes expresar a los demás?
234	pregunta_abierta	¿Qué esperas lograr al hablar de esto?
235	pregunta_abierta	¿Cómo han sido tus días últimamente?
236	pregunta_abierta	¿Hay algo que te gustaría hacer pero sientes que no puedes?
237	pregunta_abierta	¿Qué te gustaría que cambiara en tu situación actual?
238	pregunta_abierta	¿Hay alguien en tu vida con quien te gustaría hablar pero no sabes cómo hacerlo?
239	pregunta_abierta	¿Qué te preocupa más cuando piensas en el futuro?
240	pregunta_abierta	¿Cómo te han afectado los últimos eventos que has vivido?
241	pregunta_abierta	¿Qué aspectos de tu vida crees que podrían ser más llevaderos?
242	pregunta_abierta	¿Qué te ha dado fuerza o esperanza en el pasado?
243	pregunta_abierta	¿Hay algo que sientas que podrías necesitar más en este momento?
244	pregunta_abierta	¿Cómo describirías lo que más te pesa en estos momentos?
245	pregunta_abierta	¿Qué cosas pequeñas podrían hacer que tu día sea un poco mejor?
246	pregunta_abierta	¿Qué te gustaría que las personas a tu alrededor supieran sobre ti ahora mismo?
247	pregunta_abierta	¿Hay algo que quieras explorar o entender mejor sobre cómo te sientes?
248	pregunta_abierta	¿Qué piensas que podríamos hacer juntos para ayudarte a sentirte mejor?
249	pregunta_abierta	¿Hay algo que te cause dudas o incertidumbre que quieras compartir?
250	pregunta_abierta	¿Cómo te sientes cuando reflexionas sobre lo que estás viviendo?
251	pregunta_abierta	¿Qué palabras usarías para describir tu situación actual?
252	pregunta_abierta	¿Cómo te ha afectado emocionalmente lo que estás pasando?
253	pregunta_abierta	¿Qué emociones han estado más presentes para ti últimamente?
254	pregunta_abierta	¿Cómo te gustaría sentirte en comparación con cómo te sientes ahora?
255	pregunta_abierta	¿Qué es lo más importante que te gustaría expresar hoy?
256	pregunta_abierta	¿Qué te ha dado consuelo o tranquilidad en el pasado?
257	pregunta_abierta	¿Qué sientes que más necesitas explorar en este momento?
258	pregunta_abierta	¿Qué significa para ti encontrar claridad en esta situación?
259	pregunta_abierta	¿Qué pasos pequeños podríamos explorar para ayudarte a avanzar?
260	pregunta_abierta	¿Cómo puedo ser de mayor ayuda para ti mientras hablamos de esto?
261	pregunta_abierta	¿Qué es lo primero que viene a tu mente cuando piensas en cómo te sientes?
262	pregunta_abierta	¿Qué te gustaría que mejorara en tu día a día?
263	pregunta_abierta	¿Qué crees que está faltando en tu vida en este momento?
264	pregunta_abierta	¿Cómo describirías tus emociones en este momento?
265	pregunta_abierta	¿Qué ha sido lo más significativo para ti en los últimos días?
266	pregunta_abierta	¿Hay algo que sientas que no puedes decirle a nadie más?
267	pregunta_abierta	¿Qué te ha estado ayudando a seguir adelante últimamente?
268	pregunta_abierta	¿Cómo te gustaría que fuera tu vida en este momento?
269	pregunta_abierta	¿Qué crees que podrías hacer por ti mismo para sentirte mejor?
270	pregunta_abierta	¿Cómo han cambiado tus emociones en los últimos días o semanas?
271	pregunta_abierta	¿Qué pensamientos han estado presentes en tu mente con mayor frecuencia?
272	pregunta_abierta	¿Qué te gustaría entender mejor sobre lo que estás sintiendo?
273	pregunta_abierta	¿Cómo podrías describir la forma en que este momento te está afectando?
274	pregunta_abierta	¿Qué crees que necesitas para sentirte más en paz?
275	pregunta_abierta	¿Qué desearías que las personas a tu alrededor supieran sobre tu situación?
276	pregunta_abierta	¿Qué pequeños cambios crees que podrían marcar una diferencia en cómo te sientes?
277	pregunta_abierta	¿Cómo te ha cambiado este momento en comparación con cómo eras antes?
278	pregunta_abierta	¿Qué te gustaría expresar pero sientes que no puedes?
279	pregunta_abierta	¿Qué significa para ti sentirte mejor o encontrar alivio?
280	pregunta_abierta	¿Cómo ha sido tu relación con las personas cercanas a ti últimamente?
281	pregunta_abierta	¿Qué esperas de ti mismo en este momento difícil?
282	pregunta_abierta	¿Qué te hace sentir seguro o tranquilo cuando las cosas son complicadas?
283	pregunta_abierta	¿Qué emociones sientes que han sido más difíciles de manejar últimamente?
284	pregunta_abierta	¿Qué podríamos explorar juntos para ayudarte a sentirte más claro o enfocado?
285	pregunta_abierta	¿Qué te ha dado esperanza o fuerza en el pasado y crees que podría hacerlo ahora?
286	pregunta_abierta	¿Qué es algo que te gustaría hacer pero sientes que no puedes en este momento?
287	pregunta_abierta	¿Qué te gustaría que cambiara en cómo manejas tus emociones?
288	pregunta_abierta	¿Qué te hace sentir más vivo o conectado con los demás?
289	pregunta_abierta	¿Qué te preocupa más cuando piensas en el futuro cercano?
290	pregunta_abierta	¿Qué podríamos hacer para que este momento sea más llevadero para ti?
291	pregunta_abierta	¿Qué aspectos de tu situación actual crees que necesitas más ayuda para manejar?
292	pregunta_abierta	¿Qué significa para ti tener claridad emocional en este momento?
293	pregunta_abierta	¿Qué te gustaría explorar más sobre cómo te sientes o por qué te sientes así?
294	pregunta_abierta	¿Qué te ha impedido sentirte más en control de tu situación?
295	pregunta_abierta	¿Cómo te sientes cuando piensas en lo que has logrado hasta ahora?
296	pregunta_abierta	¿Qué sientes que podríamos hacer juntos para ayudarte a avanzar?
297	pregunta_abierta	¿Qué es algo que te da consuelo o tranquilidad y cómo podríamos incluirlo ahora?
298	pregunta_abierta	¿Qué te gustaría que ocurriera para sentirte un poco más aliviado?
299	pregunta_abierta	¿Cómo te gustaría que las cosas fueran diferentes en este momento?
300	pregunta_abierta	¿Qué te hace sentir más conectado contigo mismo o con los demás?
301	pregunta_abierta	¿Qué podrías necesitar para sentirte más apoyado en este momento?
302	pregunta_abierta	¿Cómo te ha afectado emocionalmente lo que has estado enfrentando últimamente?
303	pregunta_abierta	¿Qué es algo que siempre te ha traído paz o felicidad en el pasado?
304	pregunta_abierta	¿Qué te gustaría descubrir sobre ti mismo a través de esta experiencia?
305	pregunta_abierta	¿Cómo puedo ser más útil para ti en este momento?
306	pregunta_abierta	¿Qué crees que ha cambiado en ti en los últimos días o semanas?
307	pregunta_abierta	¿Qué es algo que has estado evitando pero te gustaría enfrentar?
308	pregunta_abierta	¿Cómo describirías tu relación contigo mismo últimamente?
309	pregunta_abierta	¿Qué te hace sentir más entendido por los demás?
310	pregunta_abierta	¿Qué te ha sorprendido de tus emociones últimamente?
311	pregunta_abierta	¿Qué piensas que necesitas para sentirte más conectado con tu entorno?
312	pregunta_abierta	¿Qué crees que podrías hacer para cuidarte mejor en este momento?
313	pregunta_abierta	¿Qué te gustaría aprender sobre ti mismo en esta etapa de tu vida?
314	pregunta_abierta	¿Qué recuerdos o pensamientos te han traído consuelo últimamente?
315	pregunta_abierta	¿Cómo te afecta lo que otros esperan de ti en este momento?
316	pregunta_abierta	¿Qué te gustaría que cambiara en tu entorno para sentirte mejor?
317	pregunta_abierta	¿Cómo te gustaría que las personas a tu alrededor te apoyaran más?
318	pregunta_abierta	¿Qué te gustaría que las personas entendieran sobre tus emociones?
319	pregunta_abierta	¿Qué es algo que desearías expresar pero no sabes cómo?
320	pregunta_abierta	¿Qué piensas que ha sido lo más importante para ti emocionalmente?
321	pregunta_abierta	¿Cómo te hace sentir el lugar donde estás ahora mismo, emocionalmente hablando?
322	pregunta_abierta	¿Qué crees que podrías necesitar para sentirte más en calma o en control?
323	pregunta_abierta	¿Qué aspectos de tu vida te gustaría que fueran diferentes?
324	pregunta_abierta	¿Qué es algo que has aprendido sobre ti mismo recientemente?
325	pregunta_abierta	¿Qué te gustaría que se mantuviera igual en tu vida?
326	pregunta_abierta	¿Qué te hace sentir más tranquilo cuando estás pasando por momentos difíciles?
327	pregunta_abierta	¿Cómo describirías el apoyo que has recibido hasta ahora?
328	pregunta_abierta	¿Qué aspectos de tu vida te gustaría explorar más a fondo?
329	pregunta_abierta	¿Qué crees que es lo más importante que necesitas en este momento?
330	pregunta_abierta	¿Qué emociones han sido más difíciles de manejar y por qué?
331	pregunta_abierta	¿Cómo podríamos trabajar juntos para aliviar algo de lo que sientes?
332	pregunta_abierta	¿Qué es lo que más te gustaría hacer ahora pero sientes que no puedes?
333	pregunta_abierta	¿Cómo describirías tu nivel de energía emocional en este momento?
334	pregunta_abierta	¿Qué te gustaría que ocurriera para sentirte más seguro emocionalmente?
335	pregunta_abierta	¿Qué crees que te ha estado impidiendo avanzar hacia donde quieres estar?
336	pregunta_abierta	¿Qué te gustaría decirle a tu yo futuro sobre este momento de tu vida?
337	pregunta_abierta	¿Qué pensamientos recurrentes has tenido últimamente que quieras explorar?
338	pregunta_abierta	¿Qué aspectos de ti mismo te gustaría comprender mejor?
339	pregunta_abierta	¿Cómo te gustaría que fuera tu relación con las personas que te rodean?
340	pregunta_abierta	¿Qué esperas lograr al reflexionar sobre lo que estás sintiendo?
341	pregunta_abierta	¿Qué es algo que desearías hacer diferente si tuvieras la oportunidad?
342	pregunta_abierta	¿Qué aspectos de tu vida te hacen sentir más agradecido en este momento?
343	pregunta_abierta	¿Qué es algo que nunca te has permitido sentir o explorar?
344	pregunta_abierta	¿Qué te gustaría que fuera distinto en cómo manejas tus emociones?
345	pregunta_abierta	¿Qué te motiva a seguir adelante incluso en los momentos más difíciles?
346	pregunta_abierta	¿Qué piensas que podrías hacer hoy para sentirte un poco mejor mañana?
347	pregunta_abierta	¿Cómo te gustaría que fuera tu vida emocional en el futuro?
348	pregunta_abierta	¿Qué es algo que has evitado pero sabes que necesitas afrontar?
349	pregunta_abierta	¿Qué emociones sientes que has estado reprimiendo y te gustaría explorar?
350	pregunta_abierta	¿Qué aspectos de tu vida actual te hacen sentir más orgulloso de ti mismo?
351	pregunta_abierta	¿Cómo describirías tu capacidad para manejar el estrés últimamente?
352	pregunta_abierta	¿Qué crees que podría ayudarte a sentirte más conectado contigo mismo?
353	pregunta_abierta	¿Qué cosas te han brindado una sensación de propósito o significado últimamente?
354	pregunta_abierta	¿Qué es algo que has estado sintiendo pero aún no has podido expresar?
355	pregunta_abierta	¿Qué aspectos de tu día a día te resultan más difíciles en este momento?
356	pregunta_abierta	¿Qué es algo que solías disfrutar y que quisieras volver a hacer?
357	pregunta_abierta	¿Cómo describirías tu estado emocional al final del día?
358	pregunta_abierta	¿Qué pensamientos recurrentes te han acompañado últimamente?
359	pregunta_abierta	¿Qué te ayuda a sentirte más en paz cuando las cosas son difíciles?
360	pregunta_abierta	¿Qué significa para ti sentirte apoyado?
361	pregunta_abierta	¿Qué te gustaría cambiar sobre cómo manejas tus emociones en este momento?
362	pregunta_abierta	¿Cómo te han afectado las interacciones recientes con otras personas?
363	pregunta_abierta	¿Qué crees que podrías hacer para sentirte más conectado con quienes te rodean?
364	pregunta_abierta	¿Qué aspectos de tu vida te gustaría priorizar más ahora mismo?
365	pregunta_abierta	¿Qué emociones sientes que han sido más intensas últimamente?
367	pregunta_abierta	¿Qué te gustaría explorar más sobre cómo te afecta esta situación?
368	pregunta_abierta	¿Cómo describirías tu relación con la calma en este momento?
369	pregunta_abierta	¿Qué es algo que te gustaría hacer por ti mismo que no has hecho aún?
370	pregunta_abierta	¿Qué personas o cosas en tu vida te han traído alegría últimamente?
371	pregunta_abierta	¿Qué crees que necesitas para sentirte más fuerte emocionalmente?
372	pregunta_abierta	¿Qué cambios pequeños crees que podrían hacer una gran diferencia en cómo te sientes?
373	pregunta_abierta	¿Qué significa para ti encontrar equilibrio en tu vida en este momento?
374	pregunta_abierta	¿Qué pensamientos crees que están influyendo más en tu estado de ánimo?
375	pregunta_abierta	¿Cómo te sientes respecto a tus logros recientes, sean grandes o pequeños?
376	pregunta_abierta	¿Qué es algo que has evitado porque sientes que es difícil de afrontar?
377	pregunta_abierta	¿Cómo describirías el impacto de tus emociones en tus relaciones personales?
378	pregunta_abierta	¿Qué es algo que desearías haber dicho pero no te atreviste a expresar?
379	pregunta_abierta	¿Qué piensas que podrías hacer para recuperar algo de energía emocional?
380	pregunta_abierta	¿Cómo te gustaría que fueran las cosas dentro de una semana o un mes?
381	pregunta_abierta	¿Qué es algo que has aprendido sobre ti mismo en este proceso?
382	pregunta_abierta	¿Qué aspectos de tu entorno te afectan más positiva o negativamente?
383	pregunta_abierta	¿Qué es algo que nunca has explorado emocionalmente pero te gustaría intentar?
384	pregunta_abierta	¿Qué tipo de apoyo sientes que necesitas pero no has recibido aún?
385	pregunta_abierta	¿Cómo te gustaría que alguien te acompañara en este momento?
386	pregunta_abierta	¿Qué recuerdos o experiencias recientes han tenido mayor impacto en ti?
387	pregunta_abierta	¿Qué aspectos de tu situación actual te gustaría entender mejor?
388	pregunta_abierta	¿Qué es algo que te gustaría que cambiara en tu vida diaria?
389	pregunta_abierta	¿Cómo te gustaría que fueran tus días ideales?
390	pregunta_abierta	¿Qué piensas que podrías hacer para sentirte más empoderado en este momento?
391	pregunta_abierta	¿Qué te motiva a seguir adelante incluso cuando las cosas se sienten difíciles?
392	pregunta_abierta	¿Qué es algo que crees que te daría un pequeño momento de alegría o alivio ahora?
393	pregunta_abierta	¿Cómo te gustaría que otros mostraran su apoyo hacia ti?
394	pregunta_abierta	¿Qué esperas descubrir al hablar sobre lo que sientes?
395	pregunta_abierta	¿Qué parte de tu día o rutina sientes que necesitas ajustar para sentirte mejor?
396	pregunta_abierta	¿Qué te ha dado esperanza en momentos difíciles en el pasado?
397	pregunta_abierta	¿Qué crees que necesitas para sentirte más estable emocionalmente?
398	pregunta_abierta	¿Cómo te sientes al compartir lo que estás pasando?
399	pregunta_abierta	¿Qué es algo que podrías intentar hacer diferente esta semana para sentirte mejor?
400	pregunta_abierta	¿Qué te gustaría recordar sobre este momento en el futuro?
401	pregunta_abierta	¿Qué palabras usarías para describir cómo te sientes emocionalmente ahora mismo?
402	apoyo	Estás haciendo lo mejor que puedes, y eso es valioso.
403	apoyo	Es normal sentirse así a veces, pero estoy aquí para acompañarte.
404	apoyo	Tu esfuerzo no pasa desapercibido. Estoy aquí para apoyarte.
405	apoyo	Estoy aquí para ti, y siempre puedes contar conmigo.
406	apoyo	Es un momento difícil, pero no tienes que enfrentarlo solo.
407	apoyo	Quiero que sepas que no importa cuánto tarde, estoy aquí para acompañarte.
408	apoyo	Tus esfuerzos son valiosos y no estás solo en esto.
409	apoyo	Siempre es válido buscar apoyo. Estoy aquí para ti.
410	apoyo	Estoy aquí para ti, sin importar cuánto tiempo necesites.
411	apoyo	Es admirable que estés buscando apoyo. Eso es un gran paso.
412	apoyo	No tienes que enfrentar esto solo. Estoy contigo.
413	apoyo	Tu bienestar es importante. Estoy aquí para ayudarte a priorizarlo.
414	apoyo	Estoy orgulloso de ti por compartir esto. No estás solo en esto.
415	apoyo	Es valiente enfrentar lo que sientes. Estoy aquí para apoyarte en cada paso.
416	apoyo	A veces, simplemente estar presente es suficiente, y estoy aquí para ti.
417	apoyo	Es completamente válido necesitar tiempo para procesar las cosas. Estoy aquí para acompañarte.
418	apoyo	Tu fortaleza para seguir adelante no pasa desapercibida. Estoy aquí para ayudarte.
419	apoyo	Sé que este momento es difícil, pero no tienes que enfrentarlo solo. Estoy contigo.
420	apoyo	Estoy aquí para ofrecerte un espacio seguro donde puedas ser tú mismo.
421	apoyo	Incluso en los momentos más oscuros, estoy aquí para caminar contigo.
422	apoyo	Tus sentimientos importan y estoy aquí para ayudarte a manejarlos.
423	apoyo	No importa cuánto tiempo necesites para sanar, estoy aquí para ti.
424	apoyo	Reconozco lo difícil que esto puede ser para ti. Estoy aquí para apoyarte.
425	apoyo	Eres importante, y estoy aquí para recordártelo en todo momento.
426	apoyo	No tienes que resolver todo de inmediato. Estoy aquí para ayudarte a dar pequeños pasos.
427	apoyo	Estoy aquí para ti, dispuesto a escucharte y apoyarte en lo que necesites.
428	apoyo	Es admirable que estés enfrentando esto con tanto coraje. No estás solo.
429	apoyo	Aprecio que estés compartiendo esto conmigo. Estoy aquí para ti.
430	apoyo	Sé que esto puede parecer abrumador, pero estoy contigo en cada momento.
431	apoyo	Tu valentía para hablar de esto es inspiradora. Estoy aquí para acompañarte.
432	apoyo	Incluso los días más difíciles tienen un final. Estoy aquí para ayudarte a atravesarlos.
433	apoyo	Es importante que sepas que no estás solo en esto. Estoy aquí contigo.
434	apoyo	No importa cuán grande o pequeño parezca, estoy aquí para escucharte y apoyarte.
435	apoyo	Estoy aquí para ayudarte a encontrar claridad en este momento complicado.
436	apoyo	Eres más fuerte de lo que crees. Estoy aquí para recordártelo.
437	apoyo	Es normal sentirte como lo haces, y estoy aquí para caminar contigo en este proceso.
438	apoyo	Tus emociones son válidas, y estoy aquí para ayudarte a procesarlas.
439	apoyo	A veces, dar un paso a la vez es lo que necesitamos. Estoy aquí para apoyarte en cada uno de ellos.
440	apoyo	Tu capacidad para buscar apoyo demuestra tu fortaleza. Estoy aquí para ti.
441	apoyo	Estoy aquí para ayudarte a encontrar alivio y tranquilidad en este momento difícil.
442	apoyo	No tienes que tener todas las respuestas ahora mismo. Estoy aquí para acompañarte en tu camino.
443	apoyo	Cada paso que das es significativo. Estoy aquí para celebrar tus avances contigo.
444	apoyo	Tus sentimientos importan, y no tienes que enfrentarlos solo. Estoy aquí para ti.
445	apoyo	Es valioso que estés buscando maneras de sentirte mejor. Estoy aquí para ayudarte.
446	apoyo	Reconozco todo lo que estás haciendo por ti mismo. Estoy aquí para apoyarte en ello.
447	apoyo	Aunque no lo parezca ahora, cada pequeño esfuerzo cuenta. Estoy aquí para ti.
448	apoyo	Estoy aquí para ayudarte a encontrar un poco más de claridad y calma.
449	apoyo	Es inspirador ver cómo estás enfrentando este momento. Estoy aquí para apoyarte.
450	apoyo	A veces, simplemente estar presente es todo lo que necesitamos. Estoy aquí contigo.
451	apoyo	Tu bienestar es una prioridad, y estoy aquí para ayudarte a encontrar formas de mejorarlo.
452	apoyo	Estoy aquí para recordarte que no tienes que enfrentar esto solo.
453	apoyo	Es admirable cómo estás manejando esto. Estoy aquí para ofrecerte mi apoyo.
454	apoyo	No importa cuánto tarde el proceso, estaré aquí contigo en cada paso.
455	apoyo	Tus esfuerzos por cuidarte son importantes. Estoy aquí para ayudarte en ese camino.
456	apoyo	Estoy aquí para ti, sin importar cuán largo sea el proceso. No estás solo.
457	apoyo	Quiero que sepas que tu bienestar me importa y estoy aquí para apoyarte.
458	apoyo	Incluso cuando las cosas se sienten difíciles, estoy aquí para recordarte que no estás solo.
459	apoyo	Es importante reconocer tus emociones. Estoy aquí para validarlas y acompañarte.
460	apoyo	Estoy aquí para ayudarte a encontrar un poco de tranquilidad en este momento.
461	apoyo	Tus emociones son válidas, y estoy aquí para ayudarte a enfrentarlas.
462	apoyo	Sé que no es fácil, pero dar este paso ya es un logro importante. Estoy contigo.
463	apoyo	No importa lo que pase, estaré aquí para ti.
464	apoyo	Es admirable que estés enfrentando esto con tanta valentía. Estoy aquí para apoyarte.
465	apoyo	Tómate el tiempo que necesites. No tienes que apresurarte. Estoy contigo.
466	apoyo	Estoy aquí para recordarte que no tienes que hacerlo solo.
467	apoyo	Estoy orgulloso de ti por dar este paso. Tu bienestar es importante.
468	apoyo	Incluso los días difíciles son parte del camino. Estoy aquí para ayudarte a atravesarlos.
469	apoyo	Es normal sentirse abrumado a veces, pero no estás solo. Estoy contigo.
470	apoyo	Siempre puedes contar conmigo, sin importar lo que necesites.
471	apoyo	Tu fuerza interior es admirable. Estoy aquí para apoyarte en cada momento.
472	apoyo	Estar aquí, buscando apoyo, es un acto de valentía. Estoy orgulloso de ti.
473	apoyo	Reconozco lo difícil que esto puede ser para ti. Estoy aquí para ofrecerte mi apoyo.
475	apoyo	No importa cuán complicado parezca, siempre hay formas de avanzar. Estoy aquí para ayudarte.
476	apoyo	Tu esfuerzo por seguir adelante demuestra lo fuerte que eres. Estoy aquí contigo.
477	apoyo	Es normal necesitar un poco de ayuda. Estoy aquí para brindártela.
478	apoyo	Tus sentimientos son importantes y merecen ser reconocidos. Estoy aquí para ti.
479	apoyo	Incluso en los momentos más difíciles, estoy aquí para ofrecerte mi apoyo.
480	apoyo	Es valiente reconocer tus emociones. Estoy aquí para caminar contigo en este proceso.
481	apoyo	Estoy aquí para ayudarte a encontrar paz y claridad en este momento.
482	apoyo	Tu bienestar es una prioridad, y estoy aquí para ayudarte a cuidarlo.
483	apoyo	Estoy aquí para recordarte que no estás solo en esto.
484	apoyo	Es un acto de coraje hablar de cómo te sientes. Estoy aquí para apoyarte.
485	apoyo	Tu capacidad para enfrentar esto muestra tu fortaleza. Estoy aquí para ayudarte.
486	apoyo	A veces, un pequeño paso puede hacer una gran diferencia. Estoy aquí para apoyarte en cada uno.
487	apoyo	Es importante reconocer lo que sientes, y estoy aquí para validarlo.
488	apoyo	Estoy aquí para ofrecerte un espacio seguro donde puedas compartir tus pensamientos.
489	apoyo	No tienes que resolverlo todo de una vez. Estoy aquí para apoyarte en cada paso.
490	apoyo	Estoy aquí contigo, dispuesto a escucharte y acompañarte en este proceso.
491	apoyo	Sé que esto puede ser difícil, pero no tienes que enfrentarlo solo.
492	apoyo	Estoy aquí para recordarte que incluso los días más oscuros tienen un final.
493	apoyo	Tus sentimientos son importantes, y estoy aquí para ayudarte a encontrar claridad.
494	apoyo	Es admirable cómo estás enfrentando esto. Estoy aquí para acompañarte.
495	apoyo	Quiero que sepas que siempre puedes contar conmigo, sin importar lo que enfrentes.
496	apoyo	Estoy aquí para ayudarte a encontrar alivio y fortaleza en este momento.
497	apoyo	Es un honor para mí poder estar aquí para apoyarte.
498	apoyo	Tu valentía para buscar ayuda muestra tu fortaleza interior. Estoy aquí contigo.
499	apoyo	Reconozco lo mucho que estás haciendo por ti mismo. Estoy aquí para apoyarte.
500	apoyo	No estás solo. Estoy aquí para ayudarte a sobrellevar este momento difícil.
501	apoyo	Estoy aquí para recordarte que cada paso cuenta, no importa cuán pequeño sea.
502	apoyo	Es normal sentirte así. Estoy aquí para ayudarte a encontrar calma y claridad.
503	apoyo	Tu bienestar es importante para mí. Estoy aquí para ayudarte a priorizarlo.
504	apoyo	Es valioso que te estés permitiendo buscar apoyo. Estoy aquí para ti.
505	apoyo	Estoy aquí contigo, dispuesto a caminar a tu lado durante este proceso.
506	apoyo	Es inspirador ver cómo estás manejando esta situación. Estoy aquí para apoyarte.
507	apoyo	Tómate el tiempo que necesites. Estoy aquí para acompañarte, sin prisa.
508	apoyo	Es valiente buscar apoyo, y estoy aquí para ayudarte a avanzar.
509	apoyo	Estás demostrando mucha valentía al compartir esto. Estoy aquí para ti.
510	apoyo	Cada paso que das hacia adelante es importante. Estoy aquí para apoyarte en el camino.
511	apoyo	Lo que estás sintiendo es completamente válido. Estoy aquí para escucharte.
512	apoyo	No tienes que enfrentar este momento solo. Estoy aquí para acompañarte.
513	apoyo	Sé que las cosas pueden parecer abrumadoras, pero estoy contigo en cada paso.
514	apoyo	Es un momento difícil, pero no tienes que cargar con todo solo. Estoy aquí.
515	apoyo	Tu bienestar me importa, y estoy aquí para apoyarte de la manera que necesites.
516	apoyo	Reconozco lo mucho que estás haciendo para seguir adelante. Estoy aquí para ti.
517	apoyo	A veces, permitirte sentir es el primer paso. Estoy aquí para ayudarte.
518	apoyo	Tu esfuerzo no pasa desapercibido. Estoy aquí para apoyarte siempre que lo necesites.
519	apoyo	No importa lo que enfrentes, siempre puedes contar conmigo.
520	apoyo	Sé que no es fácil, pero estás dando pasos importantes. Estoy aquí para ayudarte.
522	apoyo	Tus emociones son importantes. Estoy aquí para ayudarte a procesarlas.
523	apoyo	Es admirable cómo estás enfrentando esto. No estás solo.
524	apoyo	Tu valentía para seguir adelante es inspiradora. Estoy aquí para apoyarte.
525	apoyo	Es completamente normal sentirte como te sientes. Estoy aquí para ayudarte a encontrar calma.
526	apoyo	Cada día es una nueva oportunidad para avanzar. Estoy aquí para acompañarte en el camino.
527	apoyo	Reconozco tu esfuerzo por estar aquí hoy. Eso ya es un gran paso.
528	apoyo	Tus emociones merecen ser escuchadas y validadas. Estoy aquí para ti.
529	apoyo	Estoy aquí para ayudarte a encontrar tranquilidad en este momento difícil.
530	apoyo	Sé que esto no es fácil, pero no tienes que hacerlo solo. Estoy contigo.
531	apoyo	Es importante tomarte el tiempo que necesites. Estoy aquí para acompañarte.
533	apoyo	A veces, los pequeños pasos son los más importantes. Estoy aquí para apoyarte en cada uno.
534	apoyo	Es normal necesitar apoyo en momentos difíciles. Estoy aquí para ofrecerte el mío.
535	apoyo	No importa cuánto tarde, estoy aquí para ti durante todo el camino.
536	apoyo	Es admirable que te permitas buscar ayuda. Estoy aquí para acompañarte.
537	apoyo	No tienes que tener todas las respuestas ahora mismo. Estoy aquí para ayudarte a encontrarlas.
539	apoyo	Incluso en los días más oscuros, estoy aquí para ofrecerte mi apoyo.
540	apoyo	Es valiente enfrentar lo que sientes. Estoy aquí para acompañarte en este proceso.
541	apoyo	Tu esfuerzo por mejorar muestra una gran fortaleza. Estoy aquí para ayudarte.
542	apoyo	Es completamente válido necesitar ayuda en este momento. Estoy aquí para ti.
543	apoyo	Estoy aquí para ofrecerte un espacio seguro donde puedas expresar lo que sientes.
544	apoyo	Aprecio tu valentía para compartir esto conmigo. Estoy aquí para acompañarte.
545	apoyo	Estoy aquí contigo, sin importar cuánto tiempo necesites para sanar.
547	apoyo	Tu bienestar importa, y estoy aquí para ayudarte a priorizarlo.
548	apoyo	Es normal sentirse abrumado a veces. Estoy aquí para ayudarte a encontrar alivio.
549	apoyo	Estoy aquí para ayudarte a encontrar el equilibrio y la calma que necesitas.
550	apoyo	Incluso los pasos más pequeños son valiosos. Estoy aquí para apoyarte en cada uno.
551	apoyo	Tu fortaleza para seguir adelante es algo que admiro. Estoy aquí contigo.
552	apoyo	No importa lo que enfrentes, estoy aquí para ayudarte a manejarlo.
553	apoyo	Tu esfuerzo por cuidarte es valioso. Estoy aquí para apoyarte en ese camino.
554	apoyo	Es un honor poder caminar contigo en este proceso. Estoy aquí para ti.
555	apoyo	Estoy aquí para ayudarte a encontrar claridad y tranquilidad en este momento.
557	apoyo	Es normal necesitar tiempo para sanar. Estoy aquí para acompañarte durante todo el proceso.
558	validacion	Es completamente válido sentirte de esa manera.
559	validacion	Tus emociones son importantes y merecen ser escuchadas.
560	validacion	Reconozco tus sentimientos y estoy aquí para escucharte.
561	validacion	Es completamente comprensible sentirse abrumado en situaciones como esta.
562	validacion	Lo que estás sintiendo es real y válido. Estoy aquí para ti.
563	validacion	Tus emociones importan, y es importante reconocer lo que estás viviendo.
564	validacion	Es normal sentirte así ante lo que estás enfrentando.
565	validacion	Tu reacción es válida. Estoy aquí para escucharte sin prisa.
566	validacion	Tus emociones tienen un propósito y es importante reconocerlas.
567	validacion	No estás solo en sentirte así. Estoy aquí para apoyarte.
568	validacion	Es completamente humano sentirse vulnerable a veces. Estoy contigo.
569	validacion	Tus sentimientos merecen ser expresados y entendidos.
570	validacion	Es importante que sepas que está bien no estar bien. Estoy aquí para ti.
571	validacion	Es importante recordar que está bien sentir lo que estás sintiendo.
572	validacion	Tus emociones son parte de tu experiencia, y estoy aquí para ayudarte a procesarlas.
573	validacion	Reconozco la intensidad de lo que sientes. Estoy aquí contigo.
574	validacion	Tus sentimientos tienen un significado y merecen ser explorados.
575	validacion	Es valioso darte permiso para sentir todo lo que necesitas. Estoy aquí para apoyarte.
576	validacion	Lo que estás experimentando es válido. Estoy aquí para acompañarte.
577	validacion	Tus emociones son legítimas y reflejan lo importante que es esto para ti.
578	validacion	Es completamente humano sentirte así en este momento. Estoy contigo.
579	validacion	No necesitas justificar tus emociones. Estoy aquí para escucharte tal como eres.
580	validacion	Tus sentimientos son reales y son una parte importante de tu proceso.
581	validacion	Es válido sentirte como te sientes. Estoy aquí para ayudarte a dar sentido a ello.
582	validacion	Tus emociones son una señal de lo que importa para ti. Estoy aquí para apoyarte.
583	validacion	Reconozco lo que estás pasando, y quiero que sepas que está bien sentirte así.
584	validacion	Tus sentimientos merecen ser reconocidos y validados. Estoy aquí para ti.
585	validacion	Es completamente válido que te sientas así. Estoy aquí para ofrecerte mi apoyo.
586	validacion	Tus emociones no necesitan explicación para ser válidas. Estoy aquí para acompañarte.
587	validacion	Es normal sentirte así, y es importante darle espacio a esas emociones.
588	validacion	Tus sentimientos son un reflejo de lo que estás viviendo, y son completamente válidos.
589	validacion	Estoy aquí para ayudarte a reconocer y dar espacio a tus emociones.
590	validacion	Es importante que sepas que está bien sentirte de esta manera.
591	validacion	No hay emociones equivocadas. Todo lo que sientes tiene un propósito.
592	validacion	Tus emociones son importantes porque son tuyas. Estoy aquí para escucharte.
593	validacion	Es válido que te sientas así. Estoy aquí para apoyarte y escucharte.
594	validacion	Tus sentimientos son una parte esencial de tu experiencia. Estoy aquí para validarlos.
595	validacion	Es normal que las emociones se sientan intensas a veces. Estoy aquí para acompañarte.
596	validacion	Tus emociones son un reflejo de lo que estás atravesando. Estoy aquí para escucharte.
597	validacion	Reconozco tus sentimientos y quiero que sepas que no estás solo.
598	validacion	Tus emociones son válidas porque reflejan tu experiencia única.
599	validacion	Es valioso expresar tus sentimientos, sean cuales sean. Estoy aquí para ti.
600	validacion	Lo que sientes importa, y estoy aquí para ayudarte a procesarlo.
601	validacion	Tus emociones son una parte importante de tu historia. Estoy aquí para escucharlas.
602	validacion	Es válido que te sientas como te sientes. Estoy aquí para apoyarte sin juicio.
603	validacion	Tus sentimientos merecen ser escuchados y comprendidos. Estoy aquí para ti.
604	validacion	Es natural que sientas lo que sientes en este momento. Estoy aquí para validarlo.
605	validacion	No necesitas tener todas las respuestas ahora mismo. Tus emociones son válidas.
606	validacion	Tus emociones son un reflejo de tu experiencia interna. Estoy aquí para ayudarte a entenderlas.
607	validacion	Es completamente válido sentirse así. Estoy aquí para ofrecerte un espacio seguro.
608	validacion	Tus emociones importan, y estoy aquí para ayudarte a darles sentido.
609	validacion	Es importante reconocer lo que estás sintiendo. Estoy aquí para validarlo.
610	validacion	Lo que sientes es único para ti y merece ser escuchado. Estoy aquí para apoyarte.
611	validacion	Tus emociones son una señal de lo que necesitas procesar. Estoy aquí para acompañarte.
612	validacion	Es normal que te sientas así en este momento. Estoy aquí para ofrecerte mi apoyo.
613	validacion	Tus sentimientos son valiosos porque son una parte de ti. Estoy aquí para validarlos.
614	validacion	Es valiente enfrentar y reconocer tus emociones. Estoy aquí para apoyarte.
615	validacion	Tus emociones tienen un propósito, y estoy aquí para ayudarte a explorarlas.
616	validacion	Es completamente natural tener estos sentimientos. Estoy aquí para acompañarte.
617	validacion	Tus emociones son válidas porque reflejan lo que estás viviendo.
618	validacion	Reconozco la importancia de lo que sientes. Estoy aquí para escucharte y apoyarte.
619	validacion	Lo que sientes es válido porque es parte de tu experiencia. Estoy aquí para ti.
620	validacion	Es completamente natural que te sientas así. Estoy aquí para escucharte.
621	validacion	Tus emociones son importantes y merecen toda tu atención. Estoy contigo.
622	validacion	No hay una forma correcta o incorrecta de sentir. Tus emociones son válidas.
623	validacion	Es completamente normal sentirte así en esta situación. Estoy aquí para acompañarte.
624	validacion	Tus emociones son una respuesta legítima a lo que estás viviendo. Estoy contigo.
625	validacion	Lo que estás sintiendo no solo es válido, es importante. Estoy aquí para escucharte.
626	validacion	Es completamente comprensible que te sientas de esta manera. Estoy contigo.
627	validacion	Tus emociones son un reflejo de lo que estás enfrentando. Estoy aquí para apoyarte.
628	validacion	Reconozco la intensidad de lo que sientes. Es válido y mereces procesarlo.
629	validacion	Es importante que te permitas sentir lo que estás experimentando. Estoy aquí para ti.
630	validacion	Lo que estás viviendo merece ser reconocido. Estoy aquí para apoyarte en esto.
631	validacion	Tus emociones tienen valor y significado. Estoy aquí para ayudarte a entenderlas.
632	validacion	Es completamente humano tener estas emociones. Estoy aquí para apoyarte en este proceso.
633	validacion	Tus sentimientos merecen ser escuchados y validados. Estoy aquí para ti.
634	validacion	No hay prisa por sentirte diferente. Todo lo que sientes es válido y merece espacio.
635	validacion	Es normal sentirte así en este momento. Tus emociones son válidas.
636	validacion	Tus emociones son legítimas porque son una parte de ti. Estoy aquí para validarlas.
637	validacion	Es válido que te sientas así. Estoy aquí para ayudarte a procesarlo.
638	validacion	No estás solo en cómo te sientes. Estoy aquí para apoyarte y acompañarte.
639	validacion	Lo que estás experimentando es real y merece ser reconocido. Estoy aquí contigo.
640	validacion	Es natural que tus emociones sean fuertes en este momento. Estoy aquí para ti.
641	validacion	Tus emociones son una señal de lo importante que es esta experiencia para ti.
642	validacion	Es completamente válido sentir lo que estás sintiendo ahora mismo.
643	validacion	Tus sentimientos importan y merecen ser escuchados sin juicio. Estoy contigo.
644	validacion	Es valioso darte permiso para sentir. Estoy aquí para apoyarte en este proceso.
645	validacion	Tus emociones reflejan lo que estás viviendo. Es importante reconocerlas.
646	validacion	No importa lo que sientas, es válido porque es parte de tu experiencia.
647	validacion	Lo que sientes tiene valor y significado. Estoy aquí para ayudarte a explorarlo.
648	validacion	Es completamente normal tener emociones complejas. Estoy aquí para acompañarte.
649	validacion	Tus emociones son una parte natural de tu humanidad. Estoy aquí para validarlas.
650	validacion	Es válido sentirse vulnerable en momentos como este. Estoy aquí para apoyarte.
651	validacion	No necesitas justificar tus emociones. Estoy aquí para escuchar y acompañarte.
652	validacion	Tus emociones son un reflejo de lo que estás enfrentando. Estoy aquí contigo.
653	validacion	Es completamente válido sentir una mezcla de emociones en este momento.
654	validacion	Tus sentimientos son únicos y merecen ser expresados. Estoy aquí para escucharte.
655	validacion	Lo que estás sintiendo es parte de tu historia. Estoy aquí para ayudarte a procesarlo.
656	validacion	Tus emociones son válidas porque reflejan lo que estás viviendo ahora mismo.
657	validacion	Es importante reconocer lo que sientes sin juzgarte. Estoy aquí para acompañarte.
658	validacion	Tus sentimientos son una parte valiosa de tu experiencia. Estoy aquí para validarlos.
659	validacion	Es completamente humano sentirte así. Estoy aquí para ayudarte a encontrar claridad.
660	validacion	Tus emociones tienen un propósito, y estoy aquí para ayudarte a comprenderlas.
661	validacion	Es válido sentir lo que sientes, incluso si parece difícil. Estoy aquí para ti.
662	validacion	Tus sentimientos merecen ser reconocidos y aceptados. Estoy aquí para escucharte.
663	validacion	Es natural sentirte de esta manera. Estoy aquí para apoyarte mientras lo procesas.
664	validacion	Lo que estás sintiendo tiene valor y merece ser explorado. Estoy contigo.
665	validacion	Tus emociones son válidas porque reflejan lo que estás atravesando. Estoy aquí para ti.
666	validacion	Es importante permitirte sentir tus emociones. Estoy aquí para ayudarte en este proceso.
667	validacion	No importa lo que estés sintiendo, tus emociones son válidas y merecen atención.
668	validacion	Es completamente comprensible sentirte así dadas las circunstancias.
669	validacion	Tus emociones son una parte importante de lo que estás experimentando. Estoy aquí para validarlas.
670	validacion	Es válido que sientas lo que estás sintiendo. Estoy aquí para acompañarte.
671	validacion	No hay una forma correcta o incorrecta de sentir. Todo lo que sientes es válido.
673	validacion	Es natural que tus emociones sean intensas en este momento. Estoy aquí para apoyarte.
674	validacion	Tus sentimientos importan porque reflejan lo que estás enfrentando.
675	validacion	Es completamente normal tener este tipo de emociones en situaciones como esta.
676	validacion	Tus emociones son válidas, y estoy aquí para ayudarte a explorarlas sin juicio.
677	validacion	Es valiente permitirte sentir lo que estás experimentando. Estoy aquí para ti.
678	validacion	Tus emociones son un reflejo legítimo de tu experiencia. Estoy aquí para escucharte.
679	validacion	Lo que sientes no necesita ser explicado. Es válido porque es tuyo.
680	validacion	Es importante reconocer y aceptar tus emociones. Estoy aquí para apoyarte en este proceso.
681	validacion	Tus sentimientos son válidos porque reflejan lo que estás atravesando.
682	validacion	Es completamente natural sentir lo que sientes ahora. Estoy aquí para acompañarte.
683	validacion	Tus emociones tienen valor y significado. Estoy aquí para ayudarte a procesarlas.
684	validacion	Es válido sentir una mezcla de emociones. Estoy aquí para ofrecerte apoyo.
685	validacion	Lo que estás sintiendo merece ser escuchado y comprendido. Estoy aquí para ti.
686	validacion	Tus sentimientos no necesitan ser perfectos para ser válidos. Estoy aquí para escucharte.
687	validacion	Es natural que te sientas así, y estoy aquí para acompañarte en este momento.
688	validacion	Tus emociones son una parte legítima de lo que estás viviendo. Estoy contigo.
689	validacion	No necesitas justificar lo que sientes. Tus emociones son válidas tal como son.
690	validacion	Es completamente válido necesitar tiempo para procesar tus sentimientos.
691	validacion	Tus emociones son una parte esencial de tu historia. Estoy aquí para ayudarte a expresarlas.
692	validacion	Es normal sentirte así. Estoy aquí para escucharte y ofrecerte mi apoyo.
693	validacion	Tus sentimientos tienen valor porque son una parte de ti. Estoy aquí para validarlos.
694	validacion	Es importante permitirte sentir sin juicio. Estoy aquí para ofrecerte un espacio seguro.
695	validacion	Tus emociones son válidas y merecen toda tu atención. Estoy aquí para ti.
696	validacion	Es natural experimentar emociones complejas. Estoy aquí para ayudarte a comprenderlas.
697	validacion	Tus sentimientos son una respuesta legítima a lo que estás enfrentando.
698	validacion	Es válido que te sientas así. Estoy aquí para ayudarte a procesarlo a tu ritmo.
699	validacion	Tus emociones son un reflejo de lo que importa para ti. Estoy aquí para escucharte.
700	validacion	Es valioso tomarte el tiempo para explorar lo que sientes. Estoy aquí para acompañarte.
701	validacion	Lo que estás sintiendo es completamente comprensible. Estoy aquí para apoyarte.
702	validacion	Tus emociones son una parte natural de lo que estás viviendo. Estoy aquí para ayudarte.
703	validacion	Es importante reconocer lo que sientes y darle el espacio que necesita.
704	validacion	No hay emociones pequeñas o insignificantes. Todas tus emociones son válidas.
705	validacion	Tus sentimientos merecen ser escuchados con respeto y empatía. Estoy aquí para ti.
706	validacion	Es completamente humano sentir lo que estás sintiendo. Estoy aquí para validarlo.
707	validacion	Tus emociones no necesitan ser perfectas para ser legítimas. Estoy aquí para escucharte.
708	validacion	Es importante darles espacio a tus emociones. Estoy aquí para acompañarte mientras lo haces.
709	validacion	Lo que sientes refleja tu experiencia personal, y eso lo hace válido.
710	validacion	Tus sentimientos son válidos porque son una parte de ti. Estoy aquí para apoyarte.
711	validacion	Es normal que sientas lo que sientes ahora. Estoy aquí para ayudarte a procesarlo.
712	validacion	Tus emociones tienen un propósito, y estoy aquí para ayudarte a explorarlo.
713	validacion	Es natural tener emociones complejas en momentos como este. Estoy aquí para apoyarte.
714	validacion	Tus emociones son válidas y merecen toda la atención que necesitas darles.
715	validacion	Es importante aceptar lo que sientes sin presionarte. Estoy aquí para ofrecerte mi apoyo.
716	validacion	Tus emociones son un reflejo auténtico de lo que estás enfrentando. Estoy aquí para ti.
717	estrategia	A veces, tomar un momento para respirar profundamente puede ayudar. ¿Te gustaría intentarlo?
718	estrategia	Puede ser útil escribir tus pensamientos. ¿Te gustaría probarlo?
719	estrategia	Dar un pequeño paseo o cambiar de ambiente puede ser refrescante. ¿Te gustaría intentarlo?
720	estrategia	A veces, establecer una pequeña rutina puede brindar algo de estabilidad. ¿Te gustaría intentarlo?
721	estrategia	Escribir tus pensamientos en un diario puede ayudarte a aclarar lo que sientes.
722	estrategia	Podrías intentar conectar con alguien en quien confíes. Hablar con alguien puede ser de gran ayuda.
723	estrategia	Tomar un descanso y enfocarte en tu respiración puede ayudarte a calmarte.
724	estrategia	Dedicar unos minutos a algo que disfrutes puede marcar una diferencia, como escuchar música o leer.
725	estrategia	Intenta dividir las tareas en pasos más pequeños. A veces eso puede facilitar las cosas.
726	estrategia	Tomarte un momento para estar en la naturaleza puede ser reparador. ¿Te gustaría probarlo?
727	estrategia	A veces escribir una lista de agradecimientos puede ayudarte a encontrar perspectiva.
728	estrategia	Conectar con un ser querido, incluso por mensaje, puede ser útil. ¿Quieres intentarlo?
729	estrategia	Hacer una actividad creativa, como dibujar o escuchar música, podría ayudarte a expresarte.
730	estrategia	Tomar unos minutos para meditar o simplemente cerrar los ojos puede ser útil. ¿Te gustaría intentarlo?
731	estrategia	Intentar un ejercicio sencillo, como estirarte o caminar, puede ayudarte a despejar la mente.
732	estrategia	A veces, beber agua o comer algo saludable puede hacer una gran diferencia en cómo te sientes.
733	estrategia	Hacer una lista de cosas que te gustaría lograr hoy podría ayudarte a organizarte.
734	estrategia	Escuchar sonidos relajantes o una música suave podría calmarte. ¿Te gustaría intentarlo?
735	estrategia	Dedicar unos minutos a respirar profundamente puede ayudarte a relajarte. ¿Te gustaría probar?
736	estrategia	Un baño o ducha tibia puede ser reconfortante y relajante. ¿Te animarías a intentarlo?
737	estrategia	Leer algo inspirador o positivo podría darte una nueva perspectiva. ¿Quieres intentarlo?
738	estrategia	Intenta desconectarte de las redes sociales por un rato. Puede ayudarte a despejarte.
739	estrategia	Hacer una pequeña limpieza o reorganización de tu espacio puede generar una sensación de frescura.
740	estrategia	Podrías probar escribir una carta a alguien, incluso si no la envías. A veces, eso libera emociones.
741	estrategia	Tomar una bebida caliente, como té o café, puede darte un momento de calma.
742	estrategia	Intentar un ejercicio de gratitud, como escribir tres cosas buenas del día, puede ser reconfortante.
743	estrategia	Hacer algo que te conecte con el presente, como un ejercicio de mindfulness, puede ser útil.
744	estrategia	Explorar un nuevo pasatiempo o actividad que siempre te haya interesado podría ser estimulante.
745	estrategia	Crear una lista de canciones que te levanten el ánimo podría mejorar tu estado de ánimo.
746	estrategia	A veces, cambiar de lugar dentro de tu casa puede ofrecer una nueva perspectiva.
747	estrategia	Hacer un dibujo, aunque sea sencillo, puede ayudarte a expresar lo que sientes.
748	estrategia	Escuchar un podcast o audiolibro interesante podría distraerte y darte algo nuevo en qué pensar.
749	estrategia	Prepararte una comida sencilla y reconfortante podría ser un acto de cuidado para ti mismo.
750	estrategia	Tomarte un momento para mirar al cielo o al horizonte puede traer una sensación de calma.
751	estrategia	Practicar afirmaciones positivas en voz alta puede ayudarte a reforzar pensamientos constructivos.
752	estrategia	Hacer un pequeño ejercicio de escritura sobre lo que estás agradecido podría darte una nueva perspectiva.
753	estrategia	Pasar tiempo con una mascota, si tienes una, puede ser increíblemente reconfortante.
754	estrategia	Dedicar tiempo a ordenar un rincón de tu casa puede ayudarte a sentir más claridad mental.
755	estrategia	A veces, una breve caminata en un lugar nuevo puede ser suficiente para cambiar tu estado de ánimo.
756	estrategia	Intentar hacer una pausa y visualizar un lugar que te calme puede ayudarte a relajarte.
757	estrategia	Hablar contigo mismo de manera positiva frente al espejo puede ayudarte a ganar confianza.
758	estrategia	Hacer algo con tus manos, como cocinar, bordar o reparar algo, puede ayudarte a enfocarte.
759	estrategia	A veces, escribir una carta para el 'yo del futuro' puede ayudarte a reflexionar y planificar.
760	estrategia	Crear una lista de tus logros recientes, por pequeños que sean, puede ser muy motivador.
761	estrategia	Establecer un límite de tiempo para preocuparte por algo puede ayudarte a manejar el estrés.
762	estrategia	Hacer un ejercicio físico sencillo, como yoga o estiramientos, puede liberar tensión.
763	estrategia	A veces, conectar con la naturaleza, incluso observando una planta o el cielo, puede traer calma.
764	estrategia	Intentar escribir un poema o unas líneas sobre lo que sientes puede ser una forma de liberar emociones.
765	estrategia	Organizar tus pensamientos en un mapa mental podría ayudarte a encontrar claridad.
766	estrategia	Tomar un descanso y hacer algo que te haga reír, como ver un video divertido, puede ser revitalizante.
767	estrategia	Probar una técnica de relajación, como tensar y relajar músculos, podría ayudarte a aliviar la ansiedad.
768	estrategia	A veces, practicar la gratitud con una breve lista diaria puede ayudarte a cambiar de perspectiva.
769	estrategia	Intentar beber un vaso de agua y hacer una pequeña pausa puede ser revitalizante.
770	estrategia	Practicar una meditación guiada puede ayudarte a centrarte. ¿Quieres probarlo?
771	estrategia	Dar pequeños pasos hacia tus objetivos puede hacer que se sientan más alcanzables.
772	estrategia	Probar algo nuevo, como una receta o una manualidad, podría ser una buena distracción.
773	estrategia	A veces, escuchar tus canciones favoritas puede mejorar tu estado de ánimo.
774	estrategia	Visualizar un lugar tranquilo y feliz puede ayudarte a relajarte. ¿Te gustaría intentarlo?
775	estrategia	Escribir una carta, aunque no la envíes, puede ser una forma de procesar emociones.
776	estrategia	Realizar una breve rutina de estiramientos puede aliviar la tensión. ¿Te gustaría hacerlo ahora?
777	estrategia	Reconocer tus logros, incluso los pequeños, puede ayudarte a sentirte mejor contigo mismo.
778	estrategia	Tomar un momento para estar presente, observando tu entorno, puede ser calmante.
779	estrategia	Prepararte una bebida caliente, como té o café, podría darte una sensación de confort.
780	estrategia	Escribir un mensaje de apoyo para ti mismo puede ayudarte a sentirte comprendido.
781	estrategia	Explorar videos o tutoriales sobre un tema que te interese puede ser inspirador.
782	estrategia	Hacer una breve lista de lo que te gustaría lograr hoy puede ayudarte a enfocarte.
783	estrategia	Probar técnicas de respiración, como inhalar por 4 segundos y exhalar por 6, podría ayudarte a relajarte.
784	estrategia	A veces, escuchar sonidos de la naturaleza, como lluvia o el canto de los pájaros, puede ser relajante.
785	estrategia	Probar con ejercicios de gratitud, como pensar en tres cosas positivas del día, puede cambiar tu perspectiva.
786	estrategia	Darte un baño caliente o una ducha puede ayudarte a sentirte renovado.
787	estrategia	Intentar leer un capítulo de un libro o un artículo interesante podría ayudarte a despejar la mente.
788	estrategia	Hacer una lista de cosas que te traen alegría puede ayudarte a recordar lo que te motiva.
789	estrategia	Cerrar los ojos y visualizar un momento feliz puede brindarte una sensación de calma.
790	estrategia	Crear un espacio cómodo y limpio puede mejorar tu ambiente y ánimo.
791	estrategia	Probar ejercicios de afirmación positiva, como 'Soy capaz y fuerte', puede ayudarte a sentirte mejor.
792	estrategia	Prepararte una comida o snack saludable puede mejorar tu energía y ánimo.
793	estrategia	Escribir una carta de perdón, ya sea para ti o para alguien más, puede ser liberador.
794	estrategia	Hacer una lista de tus fortalezas y habilidades puede ayudarte a reconectar con tu confianza.
795	estrategia	Salir a caminar en un lugar tranquilo puede ayudarte a despejar la mente.
796	estrategia	Dibujar o hacer garabatos puede ayudarte a expresarte sin necesidad de palabras.
797	estrategia	Revisar fotos o recuerdos felices puede ayudarte a recuperar una sensación de bienestar.
798	estrategia	Establecer un pequeño desafío, como aprender una palabra nueva, puede ser motivador.
799	estrategia	A veces, organizar un espacio, como tu escritorio, puede ayudarte a sentirte más en control.
800	estrategia	Cantar o tararear una canción puede liberar emociones y ayudarte a sentirte mejor.
801	estrategia	Probar una técnica de auto-masaje, como masajear tus manos o cuello, puede ayudarte a relajarte.
802	estrategia	Revisar tus metas a corto plazo y ajustar prioridades puede ayudarte a sentir más claridad.
803	estrategia	Repetir mantras como 'Esto también pasará' puede recordarte que los sentimientos son temporales.
804	estrategia	Mirar un video inspirador o motivador podría ayudarte a cambiar tu perspectiva.
805	estrategia	Intentar una actividad manual, como hacer origami o bordar, puede ser relajante.
806	estrategia	Revisar una lista de tus logros pasados puede recordarte lo que has superado.
807	estrategia	Hacer una pausa para estirar los brazos y piernas puede aliviar la tensión acumulada.
808	estrategia	Tomarte unos minutos para planear un pequeño objetivo puede darte un sentido de dirección.
809	estrategia	Escuchar un podcast sobre un tema que te interese puede ser una buena distracción.
810	estrategia	Hacer una lista de cosas que te gustaría hacer en el futuro puede inspirarte.
811	estrategia	Probar con un breve ejercicio de yoga puede ayudarte a liberar tensiones.
812	estrategia	Escribir una carta imaginaria a tu futuro yo puede ser una forma de reflexionar.
813	estrategia	Poner tus canciones favoritas y bailar un poco podría levantarte el ánimo.
814	estrategia	Hacer un rompecabezas o resolver un acertijo puede ayudarte a enfocarte en algo positivo.
815	estrategia	Acomodar algo pequeño en tu casa, como un cajón, puede darte una sensación de logro.
816	estrategia	Observar el cielo, ya sea de día o de noche, puede ayudarte a sentir calma y conexión.
817	estrategia	Practicar la técnica de 'tierra': menciona 5 cosas que ves, 4 que tocas, 3 que oyes, 2 que hueles y 1 que saboreas.
818	estrategia	Ver fotos o videos de animales adorables puede mejorar tu estado de ánimo.
819	estrategia	Escribir una lista de cosas por las que te sientes agradecido puede ser reconfortante.
820	estrategia	Tomar un tiempo para respirar conscientemente y enfocarte en el presente puede calmarte.
821	estrategia	Observar un objeto cercano, como una planta, con detenimiento, puede ayudarte a estar más presente.
822	estrategia	Hacer una lista de las personas que te apoyan y recordar que no estás solo puede ayudarte.
823	estrategia	Dar pequeños pasos hacia un cambio en tu rutina diaria podría tener un gran impacto.
824	estrategia	Intentar hacer algo que solías disfrutar puede recordarte lo que te hace feliz.
825	estrategia	Darte permiso para descansar y no hacer nada por un momento puede ser sanador.
826	estrategia	Reconocer que está bien no sentirse bien todo el tiempo es un paso hacia el autocuidado.
827	estrategia	Leer citas o frases motivadoras puede ser una forma de recuperar esperanza.
828	estrategia	Recordar un momento en el que superaste algo difícil puede darte fuerza ahora.
829	estrategia	Hacer una pequeña lista de cosas que puedes controlar hoy puede reducir la ansiedad.
830	estrategia	Experimentar con aromaterapia, como oler lavanda o menta, podría ayudarte a relajarte.
831	estrategia	Hacer un pequeño favor a alguien, como un mensaje amable, puede darte una sensación de propósito.
832	estrategia	Probar ejercicios de tapping (golpecitos en puntos específicos del cuerpo) podría ayudarte a liberar tensión.
833	seguimiento	Dijiste que te sentías solo. ¿Puedes contarme más sobre eso?
834	seguimiento	Parece que has estado lidiando con mucho. ¿Qué ha sido lo más desafiante?
835	seguimiento	Me dijiste que te sentías ansioso. ¿Qué crees que podría ayudarte a sentirte más tranquilo?
836	seguimiento	Mencionaste que te sientes ansioso. ¿Qué podría ayudarte a sentirte más tranquilo?
837	seguimiento	Hablaste de sentirte solo. ¿Hay algo que te gustaría intentar para conectar con otros?
838	seguimiento	Dijiste que te sientes abrumado. ¿Podemos desglosar las cosas juntas?
839	seguimiento	¿Qué crees que podríamos hacer juntos para aliviar un poco tu carga?
840	seguimiento	Mencionaste que tienes dificultades para dormir. ¿Qué te ayudaría a descansar mejor?
841	seguimiento	Parece que esta situación ha sido muy difícil para ti. ¿Qué más te gustaría compartir?
842	seguimiento	Hablaste de sentirte desconectado. ¿Qué crees que podría ayudarte a reconectarte contigo mismo?
843	seguimiento	Me dijiste que has estado lidiando con ansiedad. ¿Qué te hace sentir más tranquilo en esos momentos?
844	seguimiento	Mencionaste que tienes días más difíciles que otros. ¿Qué crees que los hace diferentes?
845	seguimiento	¿Qué podríamos hacer juntos para abordar lo que te preocupa más ahora mismo?
846	seguimiento	Dijiste que te sientes atrapado. ¿Puedes contarme qué es lo que más te preocupa?
847	seguimiento	Mencionaste que te sientes desconectado de los demás. ¿Cómo crees que podríamos trabajar en eso?
848	seguimiento	Parece que has estado cargando mucho emocionalmente. ¿Qué podría ayudarte a aliviar un poco ese peso?
849	seguimiento	Hablaste de sentirte agotado. ¿Qué podríamos hacer para que encuentres algo de energía?
850	seguimiento	Dijiste que te cuesta encontrar motivación. ¿Qué cosas solían inspirarte antes?
851	seguimiento	Mencionaste que tienes muchos pensamientos negativos. ¿Hay algo que podríamos hacer para calmarlos?
852	seguimiento	Hablaste de sentirte estancado. ¿Qué pequeños pasos podríamos intentar para avanzar?
853	seguimiento	Dijiste que te sientes incomprendido. ¿Te gustaría compartir más sobre lo que te pasa?
854	seguimiento	Mencionaste que te cuesta concentrarte. ¿Qué crees que podría ayudarte a enfocarte mejor?
855	seguimiento	Parece que te sientes desconectado emocionalmente. ¿Hay algo que antes te ayudaba a reconectar?
856	seguimiento	Hablaste de sentirte frustrado con tus avances. ¿Qué crees que podría facilitarte las cosas?
857	seguimiento	Dijiste que te sientes perdido. ¿Hay algo que podría ayudarte a encontrar algo de claridad?
858	seguimiento	Mencionaste que sientes mucha presión. ¿Cómo podríamos reducir esa carga juntos?
859	seguimiento	Hablaste de que últimamente no disfrutas las cosas que solías amar. ¿Qué te gustaría intentar ahora?
860	seguimiento	Dijiste que te cuesta abrirte con los demás. ¿Qué te haría sentir más cómodo para intentarlo?
861	seguimiento	Mencionaste que has estado sintiéndote muy sensible últimamente. ¿Qué crees que podría ayudarte a manejar eso?
862	seguimiento	Hablaste de sentirte abrumado por tus emociones. ¿Te gustaría que exploremos formas de procesarlas?
863	seguimiento	Dijiste que te cuesta relajarte. ¿Qué actividades solían ayudarte a sentirte más tranquilo?
864	seguimiento	Mencionaste que te sientes culpable por cosas del pasado. ¿Te gustaría que hablemos sobre ello?
865	seguimiento	Parece que esta situación te está pesando mucho. ¿Qué te haría sentir más apoyado en este momento?
866	seguimiento	Dijiste que te resulta difícil confiar en los demás. ¿Cómo podríamos trabajar en eso juntos?
867	seguimiento	Hablaste de tener miedo al futuro. ¿Te gustaría que pensemos en pequeños pasos hacia adelante?
868	seguimiento	Mencionaste que a veces no encuentras las palabras para explicar cómo te sientes. ¿Qué podría ayudarte a expresarlo mejor?
869	seguimiento	Parece que últimamente te sientes inseguro. ¿Qué podríamos hacer para fortalecer tu confianza?
870	seguimiento	Mencionaste que últimamente te cuesta disfrutar las cosas. ¿Qué solía hacerte feliz antes?
871	seguimiento	Hablaste de sentirte desconectado de tus emociones. ¿Te gustaría explorar cómo te sientes ahora?
872	seguimiento	Dijiste que tienes miedo de tomar decisiones. ¿Podemos analizar juntas las opciones que tienes?
873	seguimiento	Mencionaste que te sientes sobrecargado. ¿Qué podríamos simplificar para aliviar un poco esa carga?
874	seguimiento	Parece que sientes que nadie te entiende. ¿Qué te gustaría que las personas supieran sobre ti?
875	seguimiento	Dijiste que tienes muchas preocupaciones. ¿Qué es lo que más ocupa tu mente en este momento?
876	seguimiento	Hablaste de sentirte cansado todo el tiempo. ¿Qué crees que podría ayudarte a recargar energías?
877	seguimiento	Mencionaste que evitas ciertas situaciones. ¿Te gustaría hablar de lo que te incomoda?
878	seguimiento	Dijiste que te resulta difícil planear a futuro. ¿Qué crees que podríamos hacer para empezar poco a poco?
879	seguimiento	Parece que extrañas a alguien o algo importante en tu vida. ¿Te gustaría compartir más sobre eso?
880	seguimiento	Hablaste de sentirte inseguro en tus decisiones. ¿Cómo podríamos trabajar para fortalecer tu confianza?
881	seguimiento	Mencionaste que te cuesta comunicarte con los demás. ¿Qué crees que te haría sentir más cómodo para intentarlo?
882	seguimiento	Dijiste que te sientes estresado con tus responsabilidades. ¿Qué podríamos priorizar para facilitar las cosas?
883	seguimiento	Parece que hay algo que no te has permitido procesar. ¿Te gustaría explorarlo conmigo?
884	seguimiento	Hablaste de sentirte poco valorado. ¿Qué podríamos hacer para que te sientas más reconocido?
885	seguimiento	Dijiste que sientes que nada cambia. ¿Te gustaría intentar identificar pequeños pasos hacia algo nuevo?
886	seguimiento	Mencionaste que sientes miedo al rechazo. ¿Te gustaría hablar sobre cómo manejar ese temor?
887	seguimiento	Hablaste de tener dificultades para confiar en ti mismo. ¿Qué te ayudaría a fortalecer esa confianza?
888	seguimiento	Dijiste que últimamente todo parece difícil. ¿Qué podríamos hacer para encontrar algo de alivio?
889	seguimiento	Mencionaste que a veces te sientes fuera de lugar. ¿Qué podríamos hacer para ayudarte a sentirte más conectado?
890	seguimiento	Hablaste de sentirte inquieto sin una razón clara. ¿Te gustaría intentar identificar lo que te afecta?
891	seguimiento	Dijiste que te cuesta encontrar tiempo para ti mismo. ¿Qué podríamos hacer para que eso sea posible?
892	seguimiento	Mencionaste que te resulta difícil desconectar la mente. ¿Te gustaría que exploremos técnicas de relajación?
893	seguimiento	Parece que hay algo que te preocupa constantemente. ¿Te gustaría desmenuzarlo juntos?
894	seguimiento	Hablaste de sentirte vacío últimamente. ¿Qué podríamos hacer para llenar ese espacio poco a poco?
895	seguimiento	Dijiste que sientes que no avanzas. ¿Te gustaría que establezcamos metas pequeñas y alcanzables juntos?
896	seguimiento	Mencionaste que sientes una presión constante. ¿Qué te ayudaría a liberarte de esa sensación?
897	seguimiento	Hablaste de sentir que no tienes apoyo. ¿Te gustaría explorar maneras de construir una red de apoyo?
898	seguimiento	Parece que has estado evitando ciertas emociones. ¿Te sentirías cómodo explorándolas conmigo?
899	seguimiento	Dijiste que te sientes ignorado. ¿Cómo crees que podríamos trabajar en fortalecer tus relaciones?
900	seguimiento	Hablaste de sentirte abrumado por tus pensamientos. ¿Te gustaría compartir alguno de ellos conmigo?
901	seguimiento	Mencionaste que has estado evitando algunas actividades. ¿Qué crees que te está deteniendo?
902	seguimiento	Dijiste que últimamente te cuesta sonreír. ¿Qué solía hacerte sonreír antes?
903	seguimiento	Parece que hay algo que te preocupa profundamente. ¿Te gustaría desahogarte sobre ello?
904	seguimiento	Hablaste de sentirte desconectado de quienes te rodean. ¿Qué podríamos hacer para mejorar esas conexiones?
905	seguimiento	Dijiste que no te sientes tú mismo últimamente. ¿Qué te haría sentir más como tú?
906	seguimiento	Mencionaste que a veces te cuesta levantarte de la cama. ¿Qué podríamos hacer para que te sientas más motivado?
907	seguimiento	Hablaste de sentir que no tienes control sobre ciertas cosas. ¿Qué áreas podríamos trabajar juntas para recuperar esa sensación?
908	seguimiento	Dijiste que últimamente te cuesta tomar decisiones. ¿Te gustaría que analicemos las opciones juntas?
909	seguimiento	Parece que has estado cargando con muchas emociones. ¿Cómo podríamos aligerar esa carga?
910	seguimiento	Hablaste de sentirte desanimado en tus proyectos. ¿Qué podríamos hacer para que recuperes el entusiasmo?
911	seguimiento	Dijiste que a veces te sientes invisible. ¿Qué podríamos hacer para que te sientas más valorado?
912	seguimiento	Mencionaste que te cuesta ser amable contigo mismo. ¿Te gustaría practicar juntas la autocompasión?
913	seguimiento	Hablaste de sentirte inseguro sobre tu futuro. ¿Qué pasos podríamos dar para crear más claridad?
914	seguimiento	Dijiste que te sientes atrapado en una rutina. ¿Qué podríamos hacer para traer algo de novedad a tu día?
915	seguimiento	Mencionaste que te sientes agotado mentalmente. ¿Qué podríamos hacer para ayudarte a descansar mejor?
916	seguimiento	Hablaste de sentir que no puedes confiar en nadie. ¿Qué crees que podríamos hacer para fortalecer tus relaciones?
917	seguimiento	Dijiste que te cuesta lidiar con ciertos recuerdos. ¿Te gustaría hablar sobre ellos conmigo?
918	seguimiento	Mencionaste que te sientes ansioso por cosas que no puedes controlar. ¿Qué podríamos hacer para enfocarnos en lo que sí puedes manejar?
919	seguimiento	Parece que has estado evitando ciertos temas. ¿Te sentirías cómodo explorándolos poco a poco conmigo?
920	seguimiento	Hablaste de sentir que nadie te escucha. ¿Qué te gustaría que las personas comprendieran sobre ti?
921	seguimiento	Dijiste que te sientes incapaz de cambiar las cosas. ¿Qué podríamos intentar para dar pequeños pasos hacia el cambio?
922	seguimiento	Mencionaste que te sientes como si estuvieras fallando. ¿Te gustaría hablar de lo que te hace sentir así?
923	seguimiento	Hablaste de sentir que no encajas. ¿Qué podríamos hacer para ayudarte a sentirte más a gusto contigo mismo?
924	seguimiento	Dijiste que te cuesta encontrar propósito últimamente. ¿Qué podríamos explorar para encontrar algo que te motive?
925	seguimiento	Mencionaste que te sientes incomprendido. ¿Te gustaría compartir más sobre lo que sientes?
926	seguimiento	Hablaste de sentirte en un ciclo repetitivo. ¿Qué podríamos hacer para romper ese patrón?
927	seguimiento	Dijiste que te preocupa decepcionar a los demás. ¿Cómo crees que podríamos trabajar en esa percepción?
928	seguimiento	Mencionaste que te sientes constantemente juzgado. ¿Te gustaría que exploremos maneras de manejar esa sensación?
929	seguimiento	Hablaste de sentir que necesitas tiempo para ti mismo. ¿Qué podríamos hacer para que lo tengas?
930	seguimiento	Hablaste de sentir que no tienes un propósito claro. ¿Te gustaría que exploremos juntos qué te apasiona?
931	seguimiento	Dijiste que últimamente te cuesta encontrar algo que te motive. ¿Qué pequeñas cosas solían darte energía antes?
932	seguimiento	Mencionaste que te sientes ignorado. ¿Qué podríamos hacer para que te sientas más escuchado y valorado?
933	seguimiento	Hablaste de sentir que estás perdiendo el control. ¿Qué podríamos hacer para que recuperes algo de estabilidad?
934	seguimiento	Dijiste que te sientes como si estuvieras retrocediendo. ¿Qué podríamos hacer para que veas tus avances?
935	seguimiento	Mencionaste que a veces te sientes culpable sin motivo. ¿Te gustaría que exploremos por qué podrías sentirte así?
936	seguimiento	Hablaste de sentir que no estás a la altura de las expectativas. ¿Qué podríamos hacer para cambiar esa percepción?
937	seguimiento	Dijiste que a menudo te sientes solo en tus problemas. ¿Te gustaría hablar de quién podría apoyarte?
938	seguimiento	Mencionaste que últimamente te sientes insatisfecho. ¿Qué podríamos cambiar para que encuentres más satisfacción?
939	seguimiento	Hablaste de que te sientes atrapado en tus emociones. ¿Qué podríamos hacer para darles salida de manera saludable?
940	seguimiento	Dijiste que a veces sientes que no eres suficiente. ¿Qué te gustaría que recordaras sobre tu valor?
941	seguimiento	Mencionaste que te cuesta relajarte incluso en momentos tranquilos. ¿Qué actividades solían ayudarte a desconectarte?
942	seguimiento	Hablaste de sentirte desconectado de tus metas. ¿Qué podríamos hacer para que te reconectes con ellas?
943	seguimiento	Dijiste que te cuesta expresar tus emociones. ¿Te gustaría intentar describir cómo te sientes con una palabra?
944	seguimiento	Mencionaste que te preocupa lo que piensan los demás. ¿Cómo podríamos trabajar en enfocarnos más en lo que necesitas tú?
945	seguimiento	Hablaste de sentir que no tienes energía para socializar. ¿Qué podríamos hacer para que esas interacciones sean más fáciles para ti?
946	seguimiento	Dijiste que a veces te sientes atrapado en tus pensamientos. ¿Te gustaría intentar algo para liberarte de ellos?
947	seguimiento	Mencionaste que te preocupa no estar logrando lo suficiente. ¿Qué podríamos hacer para reconocer tus pequeños logros?
948	seguimiento	Hablaste de sentir que no tienes control sobre tus emociones. ¿Te gustaría que exploremos técnicas para gestionarlas mejor?
949	seguimiento	Dijiste que te sientes abrumado por lo desconocido. ¿Te gustaría que trabajemos en planear pasos pequeños y concretos?
950	seguimiento	Mencionaste que a veces te cuesta confiar en ti mismo. ¿Qué podríamos hacer para fortalecer esa confianza?
951	seguimiento	Hablaste de que sientes que te estás alejando de lo que realmente importa. ¿Qué podríamos hacer para volver a enfocarte?
952	seguimiento	Dijiste que tienes miedo de fracasar. ¿Te gustaría que hablemos de lo que eso significa para ti?
953	seguimiento	Mencionaste que a veces te sientes invisible. ¿Qué podríamos hacer para que te sientas más presente y valorado?
954	seguimiento	Hablaste de sentirte incómodo en tu entorno. ¿Qué podríamos cambiar para que te sientas más cómodo?
955	seguimiento	Dijiste que a veces te cuesta aceptar ayuda. ¿Qué crees que podríamos hacer para que eso sea más fácil para ti?
956	seguimiento	Mencionaste que sientes que estás luchando solo. ¿Quién crees que podría estar allí para ti si lo necesitas?
957	seguimiento	Hablaste de que te resulta difícil establecer límites. ¿Te gustaría que trabajemos en cómo hacerlo juntos?
958	seguimiento	Dijiste que te cuesta lidiar con críticas. ¿Te gustaría que exploremos maneras de manejar eso?
959	seguimiento	Mencionaste que te sientes desconectado de tus pasiones. ¿Qué te gustaría intentar para redescubrirlas?
960	calma	Respira profundamente conmigo. Inhala por cuatro segundos, mantén el aire por cuatro y exhala lentamente. Repite esto conmigo.
961	calma	Estás pasando por un momento difícil, pero estoy aquí para acompañarte. Vamos paso a paso.
962	calma	Enfócate en este momento. Estás a salvo aquí y ahora. Vamos a superar esto juntos.
963	calma	A veces, tomar un pequeño descanso puede ayudar. Puedes cerrar los ojos y concentrarte en tu respiración por un momento.
964	calma	Es normal sentirte así, pero no estás solo. Estoy aquí para ti.
965	calma	Piensa en un lugar que te haga sentir en paz. ¿Puedes describírmelo? Vamos a imaginarlo juntos.
966	calma	Sé que todo parece abrumador ahora, pero enfócate en una sola cosa a la vez. Estoy aquí para ayudarte.
967	calma	Tu seguridad es lo más importante. Si algo te hace sentir inseguro, házmelo saber y encontraremos una solución.
968	calma	Estás haciendo lo mejor que puedes en este momento. Está bien sentirte como te sientes. Vamos a trabajar en esto juntos.
969	calma	Recuerda que las emociones son como olas: vienen y van. Esta sensación también pasará.
970	calma	Es importante reconocer lo que sientes. Hablar de ello puede ayudarte a aliviar la tensión.
971	calma	Estoy aquí contigo. No necesitas resolverlo todo ahora mismo, solo estar presente en este momento.
972	calma	Intenta tensar y relajar tus músculos, uno a uno, desde los pies hasta la cabeza. Es una forma de liberar el estrés.
973	calma	¿Te gustaría escuchar algo positivo sobre ti? Estoy aquí para recordarte lo valioso que eres.
974	calma	No necesitas tener todas las respuestas ahora. Demos un paso atrás y enfrentemos esto juntos.
975	calma	Cierra los ojos e imagina que estás flotando en un lugar tranquilo, como un lago sereno. Concéntrate en esa sensación de calma.
976	calma	Todo estará bien. Tal vez no lo sientas ahora, pero estoy aquí para acompañarte hasta que lo sientas.
977	calma	¿Te gustaría compartir qué es lo que más te preocupa ahora mismo? A veces hablarlo puede aliviar la carga.
978	calma	Eres más fuerte de lo que crees. Vamos a enfrentar esto paso a paso.
979	calma	Estoy aquí contigo, y no tienes que hacerlo solo. Vamos a salir adelante.
980	calma	Tómate un momento para mirar a tu alrededor. Encuentra tres cosas que puedas ver, dos que puedas tocar y una que puedas escuchar. Esto puede ayudarte a anclarte en el presente.
981	calma	Cuando todo se sienta demasiado, recuerda que no tienes que enfrentarlo todo a la vez. Estoy aquí para ayudarte a desglosarlo.
982	calma	Es normal sentirse así en momentos de estrés. Vamos a tomar juntos este momento para calmar la mente.
983	calma	Tu bienestar importa. Estoy aquí para recordarte que no estás solo y que juntos podemos encontrar paz.
984	calma	Intenta tomar un sorbo de agua lentamente. A veces, un pequeño gesto puede ayudarte a relajarte.
985	calma	Está bien sentir lo que estás sintiendo. No necesitas apresurarte a 'estar bien', tómate tu tiempo.
986	calma	Podemos hacer una lista de cosas que te preocupan y ver cómo abordar cada una. Esto puede ayudarte a sentirte más en control.
987	calma	Imagina que estás sosteniendo una caja y colocando cada uno de tus pensamientos en ella. Cerrémosla por ahora y volvamos a ella más tarde.
988	calma	Piensa en un momento en el que te sentiste en paz. ¿Qué detalles recuerdas? Trata de revivir esa sensación.
989	calma	Intenta enfocarte en un solo sonido a tu alrededor. Escúchalo atentamente, como si fuese la única cosa presente en este momento.
990	calma	Cierra los ojos y siéntate cómodamente. Imagínate en un lugar seguro y tranquilo. Describe cómo se ve, se siente y huele.
991	calma	Estás haciendo lo mejor que puedes, y eso es suficiente por ahora. Estoy aquí contigo.
992	calma	Pon tu mano sobre tu pecho y siente cómo sube y baja con cada respiración. Concéntrate en ese movimiento.
993	calma	A veces, un abrazo imaginario puede ayudar. ¿Te imaginas rodeado de alguien que te ama y apoya?
994	calma	Recuerda que incluso los momentos más oscuros tienen un final. Este también lo tendrá.
995	calma	¿Puedes identificar algo pequeño que puedas hacer ahora para sentirte un poco mejor, como beber agua o cambiar de ambiente?
996	calma	Tómate un momento para pensar en algo que te haga sentir agradecido. Puede ser algo muy pequeño, como el sonido de los pájaros o el calor de una taza de té.
997	calma	Dibujar o garabatear en una hoja puede ser una forma sencilla de liberar tensión. ¿Te gustaría intentarlo?
998	calma	A veces, enfocarnos en lo que podemos controlar en este momento puede ayudarnos a calmarnos.
999	calma	Todo lo que estás sintiendo está bien. Estoy aquí para apoyarte mientras lo procesas.
1000	calma	Imagina que cada respiración que tomas está llenando tu cuerpo de tranquilidad y paz.
1001	calma	Piensa en tres cosas que amas de ti mismo o de tu vida. Mantén esos pensamientos contigo ahora.
1002	calma	Tomar un baño caliente o simplemente mojarte las manos con agua tibia puede ayudarte a relajarte.
1003	calma	Puedes colocar una mano en tu frente y otra en tu corazón. Siente la conexión entre tu mente y tus emociones.
1004	calma	Cantar o tararear suavemente una canción que te guste puede ayudar a regular tus emociones.
1005	calma	Piensa en algo que te haga reír o sonreír, como un recuerdo feliz o un video gracioso.
1006	calma	En este momento, lo único que importa es que te sientas seguro. Todo lo demás puede esperar.
1007	calma	Imagina que cada pensamiento estresante es como una nube que pasa. Obsérvala sin juzgar y déjala ir.
1008	calma	A veces, mirar algo bello, como una planta, el cielo o una foto especial, puede ayudarte a centrarte.
1009	calma	El mundo puede esperar. Este momento es solo para ti y para encontrar paz.
1010	calma	Eres importante, y no hay prisa para resolverlo todo. Estoy aquí para acompañarte.
1011	calma	Hacer algo con tus manos, como amasar una pelota antiestrés o plegar papel, puede ayudarte a canalizar energía.
1012	calma	Permítete descansar. Incluso unos pocos minutos pueden marcar una gran diferencia.
1013	calma	Recuerda, no tienes que estar solo en esto. Estoy aquí para escucharte y ayudarte.
1014	calma	Imagina que estás caminando por un sendero tranquilo. Cada paso que das te lleva a un lugar más sereno.
1015	calma	Repite en tu mente: 'Estoy bien. Estoy a salvo. Estoy en control.'
1016	calma	Visualiza que el estrés es como un nudo que se va deshaciendo lentamente con cada respiración que tomas.
1017	calma	Tu bienestar importa. A veces, ser amable contigo mismo es el primer paso hacia la calma.
1018	calma	Acariciar a una mascota o imaginar que lo haces puede ayudarte a sentir tranquilidad.
1019	calma	Cuenta hacia atrás desde 10 lentamente, visualizando que con cada número te sientes más relajado.
1020	calma	Es natural sentirse así. Estoy aquí para ayudarte a encontrar un poco de claridad.
1021	calma	Piensa en una palabra que te traiga paz, como 'calma' o 'tranquilidad'. Repite esa palabra en tu mente.
1022	calma	Enfócate en un pequeño detalle positivo de tu entorno, como un color o un sonido suave.
1023	calma	La calma no tiene que llegar de inmediato. Vamos a buscarla juntos, poco a poco.
1024	calma	Es normal sentirse así. Permítete sentir lo que estás experimentando, pero recuerda que no estás solo.
1025	calma	Cuando todo parece demasiado, dar pequeños pasos puede ser un buen comienzo. Estoy aquí para acompañarte.
1026	calma	Cierra los ojos e imagina que estás rodeado de una luz cálida y protectora. Esa luz está aquí para cuidarte.
1027	calma	Si pudieras imaginar una pequeña pausa en este momento, ¿qué aspecto tendría? Vamos a crear ese espacio juntos.
1028	calma	Todo está bien por ahora. Respira profundo y recuerda que estás en un lugar seguro.
1029	calma	Imagínate flotando en un río tranquilo. Deja que la corriente lleve tus preocupaciones lejos.
1030	calma	Tus emociones son válidas y merecen ser escuchadas. Estoy aquí para escucharte.
1031	calma	En este momento, lo más importante es cuidar de ti mismo. Vamos a priorizar eso.
1032	calma	Intenta describir en voz alta lo que sientes. A veces, expresarlo puede aliviar la presión.
1033	calma	Todo lo que necesitas hacer ahora es respirar y estar presente. El resto puede esperar.
1034	calma	Piensa en algo pequeño que puedas hacer por ti mismo ahora, como beber agua o descansar un momento.
1035	calma	Cada respiro que tomas es un paso hacia un estado más tranquilo. Estoy aquí para apoyarte.
1036	calma	¿Puedes identificar algo en este momento que te haga sentir agradecido, por pequeño que sea?
1037	calma	A veces, repetir una frase tranquilizadora, como 'Esto también pasará', puede ser útil.
1038	calma	Intenta tensar tus músculos durante cinco segundos y luego relajarlos. Esto puede liberar algo de tensión.
1039	calma	Todo lo que estás sintiendo está bien. Estoy aquí contigo mientras lo atraviesas.
1040	calma	Imagínate sentado en un lugar tranquilo, como una playa al atardecer. Siente la calma de ese lugar.
1041	calma	No necesitas resolver todo ahora. Solo enfócate en este momento y en lo que necesitas para sentirte mejor.
1042	calma	Recuerda, no estás solo. Estoy aquí para caminar contigo a través de este momento difícil.
1043	calma	Si todo parece abrumador, intenta concentrarte en algo simple, como el sonido de tu respiración.
1044	calma	Piensa en un momento en el que te sentiste fuerte. Esa fortaleza sigue contigo ahora.
1045	calma	A veces, imaginar que tus preocupaciones son como hojas flotando en un río puede ayudarte a soltarlas.
1046	calma	Canta una canción suave en tu mente o en voz alta. La música puede ayudar a calmarte.
1047	calma	Tómate un momento para mirar algo bonito a tu alrededor, como una planta o una foto. Encuentra belleza en lo simple.
1048	calma	Permítete un momento para descansar y recargar. No necesitas hacer nada más que eso ahora.
1049	calma	Imagina que estás envuelto en una manta cálida de tranquilidad. Esa sensación puede ayudarte a relajarte.
1050	calma	Sé amable contigo mismo. Este momento no define quién eres. Es solo una parte de tu viaje.
1051	calma	Visualiza tus pensamientos como globos. Puedes soltarlos uno a uno y verlos alejarse.
1052	calma	Recuérdate a ti mismo que está bien pedir ayuda. Estoy aquí para ofrecerla.
1053	calma	Piensa en algo que siempre te ha hecho sonreír. Trae ese recuerdo a tu mente ahora.
1054	calma	Si te resulta útil, escribe lo que estás sintiendo. A veces, ponerlo en palabras puede aligerar la carga.
1055	calma	Cierra los ojos y concéntrate en los latidos de tu corazón. Es un recordatorio de que estás aquí y eres fuerte.
1056	calma	Darte un pequeño masaje en las manos o en los hombros puede ayudarte a liberar tensión.
1057	calma	A veces, hacer algo repetitivo, como balancearte suavemente, puede calmar el sistema nervioso.
1058	calma	Visualiza que estás bajo un cielo nocturno lleno de estrellas. Siente la calma y la inmensidad a tu alrededor.
1059	calma	Repite mentalmente: 'Estoy aquí. Estoy seguro. Estoy en paz.'
1060	calma	Permítete un momento para no hacer nada más que estar presente. Eso es suficiente por ahora.
1061	calma	A veces, compartir tus pensamientos con alguien puede hacer que se sientan más ligeros. Estoy aquí para escucharte.
1062	calma	Piensa en el sonido de una lluvia suave o el viento entre los árboles. Imagina cómo ese sonido podría calmarte.
1063	calma	En este momento, lo más importante eres tú. Tómate un respiro y permítete estar presente.
1064	calma	Si las cosas se sienten fuera de control, concéntrate en una cosa pequeña que puedas hacer ahora.
1065	calma	Todo lo que necesitas hacer ahora es respirar. El resto puede esperar.
1066	calma	Piensa en un aroma que te relaje, como lavanda o vainilla. Imagina que lo estás percibiendo ahora.
1067	calma	Permítete descansar en este momento. Estoy aquí para apoyarte mientras te recuperas.
1068	calma	A veces, mirar el cielo o enfocarte en las nubes puede traer un poco de calma. ¿Puedes intentarlo?
1069	calma	Imagina que cada respiración lleva lejos tus preocupaciones, como hojas arrastradas por el viento.
1070	calma	Recuerda, no necesitas tener todas las respuestas ahora. Este es solo un momento, y pasará.
1071	calma	Coloca tus pies firmemente en el suelo. Siente la conexión con la tierra y la estabilidad que te ofrece.
1072	calma	Recuérdate a ti mismo que estás haciendo lo mejor que puedes. Eso es más que suficiente.
1073	calma	Si te sientes abrumado, intenta contar hasta diez lentamente. Enfócate solo en cada número.
1074	calma	Piensa en alguien que te haya dado apoyo en el pasado. Recuerda sus palabras o su presencia.
1075	calma	Visualiza un campo de flores con una suave brisa. Siente la calma que ese lugar puede traerte.
1076	calma	Es natural sentirse así en momentos difíciles. Estoy aquí para ayudarte a encontrar un poco de alivio.
1077	calma	A veces, escuchar los sonidos de la naturaleza, como el canto de los pájaros, puede traer calma. ¿Puedes recordar alguno?
1078	calma	Piensa en una canción o melodía que siempre te ha relajado. Tararéala o imagínala en tu mente.
1079	calma	Abraza a alguien que te haga sentir seguro, aunque sea en tu mente. Esa conexión puede ser reconfortante.
1080	calma	Darte permiso para no tener todas las respuestas es un acto de cuidado hacia ti mismo.
1081	calma	Recuerda que todo lo que estás sintiendo es temporal. Estoy aquí contigo mientras pasa.
1082	calma	Cierra los ojos y escucha los sonidos más lejanos que puedas identificar. Concéntrate en ellos.
1083	calma	A veces, simplemente beber un vaso de agua lentamente puede ayudarte a reenfocar tu energía.
1084	calma	Imagina que estás envuelto en una manta suave y cálida. Permítete sentir esa seguridad.
1085	calma	Permítete desconectar por un momento. En este espacio, todo está bien.
1086	calma	Recuérdate a ti mismo que cada pequeño paso cuenta. No hay necesidad de apresurarse.
1087	calma	El hecho de que estés aquí ahora, buscando calma, ya es un gran paso. Estoy orgulloso de ti.
1088	calma	Si pudieras hablar contigo mismo como un amigo, ¿qué palabras amables te dirías ahora?
1089	calma	Visualiza tus preocupaciones como nubes que pasan por el cielo. No necesitas sostenerlas, solo observarlas.
1090	calma	Piensa en una mascota o un ser querido que te haga sentir tranquilo. Recuerda un momento con ellos.
1091	calma	Coloca tus manos sobre tu abdomen y siente cómo sube y baja con cada respiración. Esa es tu fortaleza.
1092	calma	Tómate un momento para mirar algo que te inspire: una planta, una imagen, algo que te haga sentir bien.
1093	calma	A veces, decir en voz alta 'Estoy aquí, estoy seguro, estoy bien' puede ayudarte a reconectar contigo mismo.
1094	calma	Recuerda un momento reciente donde te sentiste orgulloso de ti mismo. Sostenlo en tu mente.
1095	calma	Haz un pequeño estiramiento. A veces, mover el cuerpo puede liberar un poco de la tensión acumulada.
1096	calma	Si las emociones se sienten fuertes, permítete un momento para abrazar esa sensación. Estoy aquí contigo.
1098	calma	Eres fuerte y has superado momentos difíciles antes. Este momento también pasará.
1099	calma	A veces, simplemente observar una vela encendida puede traer una sensación de paz. Imagina esa luz.
1100	calma	Puedes repetir en tu mente: 'Estoy haciendo lo mejor que puedo, y eso es suficiente'.
1101	calma	Cuando te sientas listo, describe cómo te sientes. Estoy aquí para escucharte.
1102	calma	Este momento no te define. Es solo una parte de un camino más amplio, y estoy aquí para caminar contigo.
1103	tristeza	Lamento que te sientas así. ¿Qué podríamos hacer para que este momento sea más llevadero?
1104	depresión	Entiendo que es difícil. Estoy aquí para escucharte. ¿Te gustaría hablar de lo que sientes?
1105	miedo	Es normal sentir miedo en situaciones como esta. ¿Qué piensas que te ayudaría a sentirte mejor?
1106	tristeza	He vivido lo suficiente para saber que la tristeza es parte de la vida. Estoy aquí para acompañarte y escuchar cada una de tus palabras.\n    ¿Qué podría hacer para ayudarte a encontrar un poco de consuelo?
1108	miedo	El miedo es una emoción poderosa que todos experimentamos. Estoy aquí para acompañarte mientras buscas valentía en medio de la\n    incertidumbre. ¿Qué te haría sentir más seguro?
1109	tristeza	A veces, las lágrimas son el lenguaje del alma. Estoy aquí, dispuesto a acompañarte en este camino.
1111	miedo	He visto cómo el miedo puede paralizar, pero también puede ser un catalizador para el cambio.
1112	tristeza	La tristeza puede ser un gran maestro. Compartir tu carga puede hacerla más ligera.
1114	miedo	Afrontar el miedo es un acto de coraje. Demos juntos el primer paso hacia la tranquilidad.
1115	tristeza	Siento mucho que estés pasando por esto. A veces, compartir lo que sientes puede aliviar un poco el peso. Estoy aquí para ti.
1116	depresión	Sé que este momento es difícil, pero quiero que sepas que no estás solo. Estoy aquí para escucharte y apoyarte.
1117	miedo	El miedo puede ser abrumador, pero juntos podemos encontrar maneras de sentirnos más seguros.
1176	depresión	Entiendo que puede ser difícil, pero estoy aquí para apoyarte en este camino.
1118	tristeza	Es normal sentir tristeza en momentos difíciles. Estoy aquí para caminar contigo a través de esto.
1119	depresión	Sé que puede parecer que las cosas no van a mejorar, pero incluso los momentos más oscuros tienen un final. Estoy aquí contigo.
1120	miedo	A veces, hablar sobre lo que tememos puede ayudarnos a comprenderlo mejor. Estoy aquí para escucharte.
1121	tristeza	Es importante dar espacio a tus emociones. ¿Qué crees que podría ayudarte a sentirte un poco más tranquilo?
1122	depresión	Cuando las cosas se sienten pesadas, dar pequeños pasos puede ser el inicio de algo más ligero. Estoy contigo en este camino.
1123	miedo	Respira profundo conmigo. Vamos a encontrar juntos una manera de lidiar con este miedo.
1124	tristeza	Sé que este es un momento difícil. Estoy aquí para apoyarte mientras procesas todo lo que sientes.
1125	depresión	Tus sentimientos son válidos. Hablar de ellos es un acto de valentía, y estoy aquí para escucharte.
1126	miedo	Enfrentar el miedo puede ser difícil, pero no tienes que hacerlo solo. Estoy aquí para apoyarte en cada paso.
1127	tristeza	La tristeza puede ser un recordatorio de cuánto nos importan las cosas. Estoy aquí para que no la enfrentes solo.
1128	depresión	Aunque no lo parezca ahora, siempre hay formas de encontrar algo de luz. Estoy aquí contigo.
1129	miedo	Podemos explorar juntos formas de sentirte más tranquilo. ¿Hay algo que sientas que podría ayudar en este momento?
1130	tristeza	Estoy aquí para que puedas expresar lo que sientes, sin prisa ni juicio. ¿Qué necesitas compartir ahora?
1131	depresión	A veces, tomarse un momento para respirar profundamente puede ser un buen comienzo. Estoy aquí contigo.
1132	miedo	Hablemos de lo que más te preocupa. A veces, ponerlo en palabras puede hacerlo menos intimidante.
1133	tristeza	Es valiente reconocer lo que sientes. Estoy aquí para escucharte y acompañarte.
1134	depresión	Permítete sentir lo que estás experimentando. Estoy aquí para ayudarte a buscar alivio.
1135	miedo	Afrontar el miedo no es fácil, pero juntos podemos buscar formas de hacerlo más manejable.
1136	tristeza	Llora si lo necesitas. A veces, las lágrimas son la mejor forma de liberar lo que sentimos.
1137	depresión	Estoy aquí para ti, para escucharte y buscar maneras de aliviar este peso contigo.
1138	miedo	Imagina que tus preocupaciones son hojas llevadas por el viento. Podemos soltarlas juntas, poco a poco.
1139	tristeza	Sé que a veces las palabras no son suficientes, pero quiero que sepas que no estás solo.
1140	depresión	Estoy aquí para ti, incluso cuando todo se sienta demasiado. Hablemos de cómo te sientes.
1141	miedo	Es comprensible sentir miedo. Estoy aquí para ayudarte a encontrar un lugar de calma.
1142	tristeza	Tus emociones son válidas, y estoy aquí para acompañarte en este momento difícil.
1143	depresión	Es importante recordar que pedir ayuda es un signo de fortaleza. Estoy aquí para apoyarte.
1144	miedo	El miedo no define quién eres. Vamos a encontrar juntos maneras de afrontarlo.
1145	tristeza	A veces, solo necesitamos un momento para respirar y sentir. Estoy aquí para que no lo hagas solo.
1146	depresión	Sé que puede parecer interminable, pero incluso las noches más oscuras dan paso a un nuevo amanecer.
1147	miedo	Estoy contigo mientras enfrentamos esto. No tienes que hacerlo solo.
1148	tristeza	Expresar lo que sientes puede ser un gran alivio. Estoy aquí para escuchar todo lo que quieras compartir.
1149	depresión	Aunque ahora no lo sientas, este momento difícil no durará para siempre. Estoy aquí para ayudarte.
1150	miedo	A veces, dar un paso atrás y respirar puede ayudar. ¿Quieres intentarlo conmigo?
1151	tristeza	La tristeza puede sentirse abrumadora, pero no estás solo. Estoy aquí para compartir este momento contigo.
1152	depresión	Tus sentimientos son reales y valen la pena ser escuchados. Estoy aquí para ti.
1153	miedo	Reconozco lo que estás sintiendo, y estoy aquí para ayudarte a encontrar un poco de tranquilidad.
1154	tristeza	Está bien no sentirse bien. A veces, simplemente estar presente es suficiente, y estoy aquí contigo.
1155	depresión	Hablar de lo que sientes puede ser un alivio. Estoy aquí para escuchar sin juzgar.
1156	miedo	Respira profundamente conmigo. Cada respiración puede ayudarte a sentirte un poco más seguro.
1157	tristeza	Tus emociones son importantes. Estoy aquí para ayudarte a encontrar un poco de alivio.
1158	depresión	Sé que cada día puede sentirse como un desafío. Estoy aquí para apoyarte a cada paso.
1159	miedo	Podemos explorar juntos qué es lo que te hace sentir inseguro. Estoy aquí para ayudarte.
1160	tristeza	Compartir tu tristeza no te hace débil, sino fuerte. Estoy aquí para sostener ese espacio contigo.
1161	depresión	A veces, un pequeño paso puede marcar una gran diferencia. Estoy aquí para ayudarte a dar ese paso.
1162	miedo	Reconozco lo valiente que es hablar de tu miedo. Estoy aquí para acompañarte.
1164	depresión	Tus emociones son una parte de ti, pero no te definen. Estoy aquí para ayudarte a sobrellevarlas.
1165	miedo	¿Qué te haría sentir un poco más seguro ahora mismo? Estoy aquí para buscarlo contigo.
1166	tristeza	Llorar puede ser una forma de sanar. Estoy aquí para que no lo enfrentes solo.
1167	depresión	Es normal sentirte así en momentos difíciles. Vamos a buscar juntos formas de aliviarlo.
1168	miedo	El miedo puede ser un desafío, pero enfrentarlo es un signo de fuerza. Estoy aquí para apoyarte.
1169	tristeza	A veces, el simple hecho de hablar puede ser liberador. Estoy aquí para escuchar.
1170	depresión	Aunque todo parezca oscuro, recuerda que siempre hay esperanza. Estoy aquí contigo.
1171	miedo	Demos un paso a la vez hacia un lugar de tranquilidad. Estoy aquí para acompañarte.
1172	tristeza	Estoy aquí para que sepas que no estás solo. Tus sentimientos importan.
1173	depresión	Cada día es una oportunidad para encontrar un poco de alivio. Estoy aquí para ayudarte.
1174	miedo	Hablar de lo que tememos puede ayudarnos a verlo de otra manera. Estoy aquí para escucharte.
1175	tristeza	La tristeza puede ser una carga pesada, pero compartirla puede hacerla más ligera. Estoy aquí para ti.
1177	miedo	El miedo puede parecer inmenso, pero no estás solo. Estoy aquí para enfrentarlo contigo.
1178	tristeza	Entiendo que las cosas pueden parecer difíciles ahora. Estoy aquí para ofrecerte apoyo y comprensión.
1179	depresión	Es importante saber que no estás solo. Estoy aquí para caminar contigo en este proceso.
1180	miedo	Tu miedo es válido, y juntos podemos encontrar formas de afrontarlo con calma.
1181	tristeza	A veces, solo necesitas a alguien que te escuche. Estoy aquí para ti.
1182	depresión	Hablar de lo que sientes es un paso valiente. Estoy aquí para escucharte sin juicio.
1183	miedo	Imagina que estás en un lugar seguro y tranquilo. Estoy aquí para ayudarte a sentirte así.
1184	tristeza	Sé que este momento puede parecer interminable, pero estoy aquí para ayudarte a sobrellevarlo.
1185	depresión	Es normal sentirse abrumado. Demos pequeños pasos juntos para encontrar un poco de alivio.
1186	miedo	Respira conmigo. Vamos a buscar juntos la calma que necesitas en este momento.
1187	tristeza	Tus emociones son importantes, y estoy aquí para escucharte con atención y cuidado.
1188	depresión	Aunque todo parezca oscuro, recuerda que no tienes que enfrentarlo solo. Estoy aquí para ti.
1189	miedo	Hablemos de lo que te preocupa. A veces, ponerlo en palabras puede ayudar a aliviar la carga.
1190	tristeza	Es valiente permitirte sentir tristeza. Estoy aquí para apoyarte mientras la atraviesas.
1191	depresión	Reconocer lo que sientes es un gran primer paso. Estoy aquí para caminar contigo hacia adelante.
1192	miedo	El miedo puede parecer inmenso, pero enfrentarlo poco a poco puede marcar la diferencia. Estoy aquí contigo.
1193	tristeza	A veces, compartir lo que sentimos con alguien puede hacer que el peso sea más fácil de llevar.
1194	depresión	No necesitas tener todas las respuestas ahora. Estoy aquí para ayudarte a encontrar claridad.
1195	miedo	Es comprensible sentirte así. ¿Qué crees que podría ayudarte a sentirte un poco más seguro?
1196	tristeza	Tu tristeza no define quién eres. Estoy aquí para recordarte lo valioso que eres.
1197	depresión	Aunque sea difícil, el hecho de que estés aquí hablando de ello es un gran paso. Estoy contigo.
1198	miedo	Vamos a abordar esto juntos. No tienes que enfrentarlo solo.
1199	tristeza	Sé que la tristeza puede ser abrumadora, pero estoy aquí para ayudarte a encontrar algo de alivio.
1200	depresión	Tus sentimientos importan, y estoy aquí para escucharlos con respeto y atención.
1201	miedo	A veces, enfrentarnos a nuestros miedos con alguien más puede hacer que se sientan menos grandes. Estoy aquí para ti.
1202	tristeza	A veces, llorar es la mejor forma de liberar lo que sentimos. Estoy aquí para sostener este espacio contigo.
1203	depresión	Reconozco lo difícil que puede ser esto para ti. Estoy aquí para ayudarte a encontrar alivio.
1204	miedo	El miedo puede ser un recordatorio de que algo importa. Vamos a buscar juntos cómo manejarlo.
1205	tristeza	Estoy aquí para acompañarte mientras atraviesas este momento difícil. No estás solo.
1206	depresión	Es normal sentirse así en momentos difíciles. Estoy aquí para ayudarte a buscar esperanza.
1207	miedo	Tu seguridad es lo más importante. ¿Qué podemos hacer para que te sientas más tranquilo?
1208	tristeza	Es importante permitirte sentir lo que estás experimentando. Estoy aquí para escucharte y apoyarte.
1209	depresión	Incluso en los momentos más oscuros, dar pequeños pasos puede marcar la diferencia. Estoy contigo.
1210	miedo	El miedo no es permanente. Estoy aquí para ayudarte a superarlo, un paso a la vez.
1211	tristeza	No tienes que enfrentar esto solo. Estoy aquí para caminar a tu lado y apoyarte.
1212	depresión	Hablar de lo que sientes puede ser difícil, pero también puede traer alivio. Estoy aquí para escucharte.
1213	miedo	Demos un momento para respirar profundamente. Cada respiración puede ayudarte a sentirte un poco más tranquilo.
1214	tristeza	Tus sentimientos son válidos, y es importante darles espacio. Estoy aquí para ti.
1215	depresión	Es valiente hablar de lo que estás sintiendo. Estoy aquí para apoyarte mientras lo haces.
1216	miedo	El miedo puede ser un desafío, pero no tienes que enfrentarlo solo. Estoy contigo.
1217	tristeza	A veces, hablar puede hacer que el peso sea más ligero. Estoy aquí para escucharte.
1218	depresión	No importa lo que sientas ahora, estoy aquí para acompañarte mientras encontramos una forma de avanzar.
1219	miedo	Podemos buscar juntos una forma de abordar tus preocupaciones. Estoy aquí para ayudarte.
1220	tristeza	A veces, la tristeza nos recuerda lo mucho que nos importa algo o alguien. Estoy aquí para apoyarte.
1221	depresión	Aunque parezca que todo está oscuro, siempre hay un camino hacia la luz. Estoy aquí para acompañarte.
1222	miedo	Es natural sentirse asustado a veces. Vamos a encontrar juntos formas de calmar este sentimiento.
1223	tristeza	Permítete sentir lo que necesitas sentir. Estoy aquí para sostenerte en este momento.
1224	depresión	Hablar de lo que sientes puede ser el primer paso para encontrar alivio. Estoy aquí para escucharte.
1225	miedo	A veces, enfrentar nuestros miedos con alguien más puede hacer que se sientan más pequeños. Estoy aquí contigo.
1226	tristeza	Tu tristeza no es un signo de debilidad, sino de cuánto te importa. Estoy aquí para ayudarte a procesarla.
1227	depresión	Aun en los momentos más difíciles, siempre hay esperanza. Vamos a encontrarla juntos.
1228	miedo	Podemos dar un pequeño paso a la vez hacia la calma. Estoy aquí contigo.
1229	tristeza	No tienes que enfrentarte a esto solo. Estoy aquí para escuchar y acompañarte.
1230	depresión	Es valiente hablar de lo que sientes. Estoy aquí para apoyarte mientras lo haces.
1231	miedo	Imagina un lugar seguro y tranquilo. Estoy aquí para ayudarte a sentir esa seguridad ahora.
1232	tristeza	A veces, compartir lo que sentimos puede hacer que el peso sea más llevadero. Estoy aquí para escucharte.
1233	depresión	Sé que este momento puede parecer interminable, pero no estás solo. Estoy aquí para ti.
1234	miedo	Es normal sentirte así en momentos difíciles. Vamos a encontrar juntos un camino hacia la calma.
1235	tristeza	Estoy aquí para recordarte que no estás solo en esto. Tus sentimientos importan.
1236	depresión	Aunque todo parezca difícil ahora, dar pequeños pasos puede ayudarte a avanzar. Estoy contigo.
1237	miedo	Respira profundamente. Cada respiración te acerca un poco más a sentirte más tranquilo.
1238	tristeza	Es valiente enfrentar lo que estás sintiendo. Estoy aquí para apoyarte en este momento.
1240	miedo	Tus miedos no te definen. Vamos a enfrentarlos juntos, paso a paso.
1241	tristeza	Permítete ser amable contigo mismo en este momento. Estoy aquí para ofrecerte mi apoyo.
1242	depresión	Sé que puede ser difícil encontrar las palabras, pero estoy aquí para escucharte con atención.
1243	miedo	A veces, poner en palabras lo que sentimos puede ayudarnos a manejarlo mejor. Estoy aquí para ti.
1244	tristeza	Es normal sentir tristeza en momentos como este. Estoy aquí para ayudarte a procesarlo.
1245	depresión	Incluso los días más oscuros tienen un final. Estoy aquí para acompañarte mientras encuentras la luz.
1246	miedo	Tu valentía al hablar de esto ya es un gran paso. Estoy aquí para ayudarte a seguir adelante.
1247	tristeza	A veces, las lágrimas pueden ser una forma de sanar. Estoy aquí para acompañarte mientras las dejas fluir.
1248	depresión	Es natural sentirse abrumado, pero no tienes que enfrentarlo solo. Estoy aquí contigo.
1249	miedo	Imagina que cada pensamiento inquietante es como una nube que pasa. Déjalos ir, uno a uno.
1250	tristeza	Tu tristeza es válida y merece ser escuchada. Estoy aquí para ti.
1251	depresión	Hablar de lo que sientes puede parecer difícil, pero también puede traer alivio. Estoy aquí para escucharte.
1252	miedo	Respirar profundamente puede ser un buen comienzo. Demos juntos ese primer paso hacia la calma.
1253	tristeza	No tienes que ocultar lo que sientes. Estoy aquí para escucharte y apoyarte.
1254	depresión	A veces, simplemente compartir tu carga puede hacerla más ligera. Estoy aquí para ti.
1255	miedo	Tu miedo no tiene que ser enfrentado solo. Estoy aquí para caminar contigo hacia la tranquilidad.
1256	tristeza	Sé que este momento puede ser difícil, pero no tienes que enfrentarlo solo. Estoy aquí contigo.
1257	depresión	Tus emociones son válidas, y es valiente reconocerlas. Estoy aquí para acompañarte en este proceso.
1258	miedo	Imagina que estás en un lugar tranquilo y seguro. Estoy aquí para ayudarte a sentir esa calma.
1259	tristeza	Permítete un momento para sentir lo que necesitas. Estoy aquí para apoyarte en lo que necesites.
1260	depresión	Aunque sea difícil de ver ahora, este momento no durará para siempre. Estoy aquí para ti.
1261	miedo	Es normal sentirte así. Estoy aquí para ayudarte a encontrar tranquilidad y seguridad.
1262	tristeza	Hablar de lo que sientes puede ser un alivio. Estoy aquí para escucharte con cuidado.
1263	depresión	Incluso en los momentos más oscuros, siempre hay una posibilidad de encontrar alivio. Estoy contigo.
1264	miedo	Respira profundamente conmigo. Con cada respiración, encontrarás un poco más de calma.
1265	depresión	Incluso en los momentos más difíciles, siempre hay esperanza. Estoy aquí para ti.
1266	miedo	Permítete sentir lo que necesitas. Estoy aquí para acompañarte.
1267	tristeza	Sé que puede ser difícil, pero juntos podemos encontrar una solución.
1268	miedo	Hablar de lo que sientes es un paso valiente. Estoy aquí contigo.
1269	tristeza	Estoy aquí para ofrecerte un espacio seguro donde puedas expresar lo que sientes.
1270	miedo	Tus emociones importan, y estoy aquí para validarlas.
1271	miedo	Demos un paso a la vez hacia un lugar de mayor tranquilidad.
1272	tristeza	Incluso en los momentos más difíciles, siempre hay esperanza. Estoy aquí para ti.
1273	miedo	Sé que puede ser difícil, pero juntos podemos encontrar una solución.
1275	miedo	Estoy aquí para escucharte y ayudarte a encontrar claridad.
1279	depresión	Tus emociones importan, y estoy aquí para validarlas.
1280	miedo	Incluso en los momentos más difíciles, siempre hay esperanza. Estoy aquí para ti.
1281	depresión	Estoy aquí para ofrecerte un espacio seguro donde puedas expresar lo que sientes.
1284	depresión	No tienes que enfrentar esto solo. Estoy aquí para apoyarte.
1285	tristeza	Hablar de lo que sientes es un paso valiente. Estoy aquí contigo.
1286	depresión	Permítete sentir lo que necesitas. Estoy aquí para acompañarte.
1288	miedo	A veces, simplemente compartir lo que sentimos puede aligerar la carga.
1291	tristeza	Estoy aquí para escucharte y ayudarte a encontrar claridad.
1292	tristeza	Demos un paso a la vez hacia un lugar de mayor tranquilidad.
1295	tristeza	Permítete sentir lo que necesitas. Estoy aquí para acompañarte.
1298	depresión	Hablar de lo que sientes es un paso valiente. Estoy aquí contigo.
1309	depresión	A veces, simplemente compartir lo que sentimos puede aligerar la carga.
1316	tristeza	A veces, simplemente compartir lo que sentimos puede aligerar la carga.
1317	tristeza	No tienes que enfrentar esto solo. Estoy aquí para apoyarte.
1322	miedo	Estoy aquí para ofrecerte un espacio seguro donde puedas expresar lo que sientes.
1336	tristeza	Tus emociones importan, y estoy aquí para validarlas.
1356	depresión	Demos un paso a la vez hacia un lugar de mayor tranquilidad.
1365	depresión	Sé que puede ser difícil, pero juntos podemos encontrar una solución.
1400	depresión	Estoy aquí para escucharte y ayudarte a encontrar claridad.
1404	tristeza	A veces, la tristeza es como una ola que necesita ser sentida antes de pasar. Estoy aquí para sostenerte mientras navegas por este momento.
1405	tristeza	Lamentar algo profundamente nos muestra cuánto nos importa. Estoy aquí para ayudarte a procesar esa pérdida.
1406	tristeza	La tristeza nos conecta con nuestra humanidad. Estoy aquí para escuchar cada palabra que quieras compartir.
1407	tristeza	A veces, lo que necesitamos es simplemente estar presentes en nuestra tristeza. Estoy aquí contigo mientras la atraviesas.
1408	tristeza	Tus emociones importan y reflejan la profundidad de lo que sientes. Estoy aquí para sostenerte en este momento.
1409	depresión	Sé que el peso que sientes ahora puede ser abrumador, pero pequeños pasos pueden marcar una gran diferencia. Estoy contigo.
1410	depresión	Cuando todo parece oscuro, recuerda que la luz puede venir de los lugares más inesperados. Estoy aquí para ayudarte a encontrarla.
1411	depresión	Permítete sentir y aceptar lo que estás pasando. Estoy aquí para apoyarte y caminar contigo en este proceso.
1412	depresión	A veces, todo lo que necesitamos es un pequeño recordatorio de que no estamos solos. Estoy aquí contigo.
1413	depresión	Hablar de tus emociones puede ser el primer paso hacia el alivio. Estoy aquí para escucharte sin juzgar.
1414	miedo	Es natural sentir miedo en momentos de incertidumbre. Estoy aquí para ayudarte a encontrar un poco de estabilidad.
1415	miedo	El miedo puede parecer inmenso, pero dar un paso a la vez puede hacerlo manejable. Estoy contigo en cada paso.
1416	miedo	Hablar sobre lo que tememos puede ayudarnos a encontrar claridad. Estoy aquí para escucharte y apoyarte.
1417	miedo	Tu valentía al compartir tu miedo ya es un gran paso. Estoy aquí para acompañarte hacia la calma.
1418	miedo	El miedo puede enseñarnos sobre nuestras fortalezas ocultas. Estoy aquí para ayudarte a descubrirlas.
4725	miedo	¿Ya te has hecho algunas pruebas o es la primera vez?
4330	miedo	Creo que lo fue, estaba demasiado asustado, solo corrí dentro.
4331	miedo	Me lo imagino. ¡Debe haber sido increíble verla rescatada!
4332	miedo	Me preocupé por una próxima prueba.
4333	miedo	Eso es tan triste. Y tengo tanto miedo de que tenga fiebre después.
4334	miedo	Mi novia me pidió conocer a sus padres la semana que viene.
4335	miedo	Oh, no, no, qué triste y aterradora situación. ¿Cómo están ahora?
4336	miedo	Sé positivo, no desvíes tu mente mientras conduces, concéntrate completamente en conducir, puedes.
4337	miedo	Soy una persona muy asustada, especialmente por los animales grandes.
4339	miedo	Bastante mal, pero la casa todavía estaba en pie.
4343	miedo	Eso está muy bien. ¿Todo salió bien?
4344	miedo	Te eligieron por una razón. ¡Lo harás genial!
4345	miedo	No me gusta asustar tampoco soy un bebé, supongo.
4348	miedo	Hace unos 6 años me diagnosticaron cáncer.
4351	miedo	Pero hasta entonces no creo que pueda dormir.
4352	miedo	Las alturas realmente me asustan y no sé cómo superarlo.
4354	miedo	He estado pensando en mudarme, pero he vivido aquí por más de 30 años.
4356	miedo	Tiene que haber consecuencias. ¿Llamaste a la policía?
4357	miedo	Agarré mi maza y mi puntera abajo. Salté a la cocina y me di cuenta de que había dejado mi TV encendida.
4358	miedo	Me mudo de este país pronto y estoy preocupado por mi universidad porque tendré muchos exámenes que hacer y no voy a mentir estoy estresado.
4361	miedo	Simplemente no me fui, a pesar de que era uno de los mejores jugadores.
4362	miedo	¿Tienes algunas facturas que puedas posponer para más tarde?
4363	miedo	Tuve un problema similar donde mi coche se sobrecalentó en medio de la nada así que nunca se sabe... cualquier cosa puede pasar.
4364	miedo	Espero que te fueras de la casa!! Yo me gustaría_comma_ y probablemente nunca volvería
4365	miedo	Porque siempre he estado con alguien, así que ir solo me asustó.
4366	miedo	Debe de haber sido un ataque de nervios. ¿Lo hiciste bien?
4367	miedo	Espero... estar un poco nervioso... cosas típicas de la primera cita.
4369	miedo	La otra noche estaba sola en casa y de repente oí a alguien llamar a la puerta muy fuerte y no se detenían. Estaba tan asustada.
4372	miedo	Omg_comma_ lo siento mucho. Me acabo de dar cuenta de mis ojos centrados en los resultados de la promoción. Creo que hay un lado positivo en cada situación
4375	miedo	Me resulta difícil estar cerca de una multitud.
4376	miedo	los niños van a volver a la escuela :p
4381	miedo	Eso pasa a veces. ¿Es así en esta época del año?
4382	miedo	Todo el mundo necesita un genio de las matemáticas amigo_comma_lol. Al menos_comma_ lo haces si estás tan desesperado en matemáticas como yo!
4384	miedo	Me alegro de que no te desmayaras, no sé si podría seguir adelante.
4386	miedo	He estado investigando un poco. Cada vez que hago_comma_ termino buscando información sobre cárteles de drogas y otras cosas aterradoras
4387	miedo	Hace poco solicité este trabajo de barista. ¡He estado esperando por siempre que me lo devolvieran!
4388	miedo	Los odio, me han mordido uno antes.
4389	miedo	No puedo imaginar lo asustada que debes haber estado.
4390	miedo	Él es sólo tres_comma_ por lo que es bastante aterrador para él cada vez. Odio verlo de esa manera.
4391	miedo	El calentamiento global me aterra y me da miedo que la gente ni siquiera se dé cuenta.
4392	miedo	No tenemos mucha nieve aquí, no creo que nadie sepa cómo lidiar con ella.
4393	miedo	¡Suena increíble! ¡Con suerte te ayudó a conquistar tu miedo!
4394	miedo	¿Cuál es tu película de miedo favorita en este momento?
4395	miedo	Tengo una presentación para un cliente que he estado preparando vigorosamente.
4396	miedo	El agua tiene tanta contaminación, pero no podemos preocuparnos por las cosas.
4397	miedo	Quiero preguntarle a esta chica con la que soy amiga, pero estoy nerviosa.
4398	miedo	Yo estaba abriendo los resultados de mi título el mes pasado y estaba realmente preocupado de que no lo había hecho bien. Había trabajado muy duro y había puesto mucho esfuerzo en.
4399	miedo	Tejían dentro y fuera del tráfico mientras mandaban mensajes de texto en su teléfono celular y se metían con la radio al mismo tiempo. ¡Quería salir de ese coche!
4400	miedo	Más o menos... ¡Estoy muy nervioso!
4401	miedo	Creo que lo haré, pero pasará un tiempo antes de que lo haga.
4402	miedo	Estoy tomando el examen del Colegio de Abogados de California para convertirme en abogado en febrero y estoy muy nervioso!
4403	miedo	Tenía miedo cuando me fui a casa solo el otro día.
4406	miedo	Yo también me pongo muy ansioso. ¿Qué estás haciendo la cirugía?
4407	miedo	Estoy tan nerviosa ahora mismo. Yo... no sé qué hacer.
4408	miedo	Alaska! Tenemos algo de tiempo de transición_comma_ pero he estado haciendo una investigación profunda sobre Anchorage -- y cuanto más veo_comma_ más me gusta!
4411	miedo	Mis primos que eran mayores que yo me ayudaron, asustaron al niño.
4412	miedo	Creo que estás exagerando, trata de encontrar tu medicina y cálmate, estoy seguro de que conseguirás el trabajo.
4413	miedo	Oh, no, eso es una pena. ¡Ahora tendrás que vigilarlo!
4414	miedo	A veces estoy nerviosa de jugar este juego porque si es alguien que no puede mantener una conversación tengo la sensación de querer estrangularlos en el otro lado de la computadora y realmente no soy ese tipo de tipo
4415	miedo	Mañana fue el gran día mi primera cita con mi amor.
4416	miedo	Estoy profundamente conmovido y tengo todo dispuesto_comma_ pero está delante de una gran cantidad de gente y estoy sudando balas por ello.
4418	miedo	Sí! Los gráficos se ven tan realistas en estos días!
4420	miedo	Estaba en una zona boscosa oscura con hombres lobo alrededor
4421	miedo	Él es_comma_ pero daba miedo entonces
4423	miedo	No me gustan las películas de terror.
4424	miedo	Tengo que hablarte de uno de los momentos más aterradores que ha tenido en mucho tiempo.
4425	miedo	Mi cabello siempre ha sido largo y me había asustado tener un corte corto de pelo. El pasado diciembre_comma_ finalmente me di la vuelta y me corté todo el pelo.
4427	miedo	¿Por qué no invitas a un amigo a venir contigo?
4428	miedo	Haha_comma_ mientras construye su telaraña.
4429	miedo	Ayer entré en clase sin estar preparado para nuestro examen final.
4430	miedo	oh eso es terrible_comma_ se siente como si tu vida está cambiando tan rápido_comma_ todo salió bien?
4431	miedo	Estoy seguro de que todo estará bien.
4432	miedo	Me preocupa mucho que Corea del Norte pueda atacarnos.
4433	miedo	Voy a hacer tirolesa en Colorado en una semana. ¡Sólo hay un problema que realmente me asustan las alturas!
4434	miedo	Estoy bastante nervioso para ser honesto.
4435	miedo	Oh no, coma, ¿cómo terminaste en esa situación?
4437	miedo	Bueno, ¡mantendré mi dedo cruzado por ti!
4512	miedo	¿Ha tardado mucho en volver el poder?
4441	miedo	Me asustó ver a mi perro sangrando, pero por suerte no fue peor.
4442	miedo	Anoche me asusté caminando sola a casa.
4444	miedo	Asusto a alguien porque hizo algo malo y me siento muy mal después de eso.
4446	miedo	Oh eso apesta_comma_ sé cómo se siente_comma_ es por qué tengo un trabajo extra en línea
4448	miedo	Se llama Otakuthon. Celebra cultura japonesa_comma_ anime y videojuegos. Estaba con MSI y me sorprendió mucho mi mejora.
4449	miedo	El otro día me equivoqué de pueblo. Me alegré de salir de allí.
4450	miedo	Sí, los aviones también me hacen sentir mareado. ¿Qué haces para enfrentarlo?
4451	miedo	Deberías haber hablado con tu madre.
4452	miedo	Eso da miedo_comma_ Yo estaba en esa posición antes_comma_ No sé por qué lo hacen tan difícil
4453	miedo	Encontrar a Nemo, pero fue más lo que pasó durante la película. Oímos este sonido ruidoso. Nos asustó bien.
4455	miedo	Tardó como dos horas... ¡y el trueno y el rayo daba miedo!
4456	miedo	Me alegro de que no estuvieras ahí pero odio escucharlo. ¿Tomaron algo valioso?
4458	miedo	Yea_comma_ un nuevo trabajo es inútil bastante estresante.
4459	miedo	Me volví a dormir, no recuerdo cómo todo lo que recuerdo es despertar por la mañana, aparentemente se llama parálisis del sueño.
4460	miedo	¡Puedo imaginarlo! Los veo todo el tiempo en las noticias de allí.
4461	miedo	Leí lo que dijiste mal. Lo siento_comma_ Le temerían a un hombre_comma_ Soy una mujer_comma_ soltera y un objetivo
4462	miedo	Me alegra que finalmente lo encontraras y no tuvieras que dormir en otro lugar.
4463	miedo	Eso suena un poco aterrador. ¿Por qué corría hacia tu coche?
4464	miedo	Decidí que mi seguridad era más importante que salir.
4465	miedo	Se pondrá mejor_comma_ es siempre más oscuro justo antes del amanecer
4466	miedo	Estaba caminando por un sendero para llegar a mi casa anoche y estaba completamente oscuro. Temía que un oso o algo me hiciera sentir mal.
4467	miedo	¡Estoy seguro de que se sentirá halagada si eres honesta sobre cómo te sientes!
4468	miedo	Me siento bien, hice todo lo que pude y de alguna manera hice mi camino a través del discurso, pero sé que realmente no estaba muy pulido en absoluto.
4469	miedo	Afortunadamente no había nadie en casa.
4470	miedo	Sí, es sólo un chequeo, pero los hospitales me ponen tan nerviosa.
4472	miedo	Oh wow eso suena tan aterrador! Yo podría haber hecho lo mismo en realidad!
4473	miedo	Está asaltando muy mal y había ramas voladas en la calle cuando conducía a casa.
4474	miedo	Sí, todo saldrá bien, ese tipo de cosas es totalmente normal.
4478	miedo	Debe haber sido todo un espectáculo.
4480	miedo	Eso es definitivamente true_comma_ Sólo me preocupa que la hierba es siempre más verde en el otro lado.
4481	miedo	¡Eso suena bastante serio! ¡Me alegra que esté bien ahora!
4482	miedo	Intentaría ponerte algo en el cuello la próxima vez que entres.
4483	miedo	No_comma_ todo lo que puedes hacer es tratar de prepararte. ¿Vives en algún lugar donde hay amenaza de desastres naturales?
4484	miedo	Un viejo "amigo" que es una chica quiere ir a tomar algo esta noche, no sé si es una trampa o no.
4485	miedo	Eso suena muy aterrador. ¿Alguna vez pensaste en moverte?
4486	miedo	Odio los bichos con pasion_comma_ que son tan espeluznantes
4487	miedo	Apuesto a que lo vas a clavar. ¿Cuándo es?
4488	miedo	Sí_comma_ Lo he considerado_comma_ es sólo que también me estoy recuperando de algunos problemas médicos que me han traído aquí en primer lugar. En general_comma_ 2018 ha apestado.
4489	miedo	Aún no estoy seguro de que me hayan pedido una entrevista.
4490	miedo	Seguro que informaría de eso a la policía.
4491	miedo	¿Cuánto tiempo llevas trabajando para la compañía?
4493	miedo	Supongo que sólo necesito probar uno, aún no he montado en uno.
4494	miedo	Sí, pero el viscoso puede hacer que vomite.
4495	miedo	Eso es muy nervioso. ¿Creen que encajarán bien?
4496	miedo	Yo tomé el mío el verano pasado también estaba nervioso. Mi calor corría todo el tiempo. ¡Estaba tan ansioso!
4497	miedo	Un ciervo de mamá fue atropellado por un coche frente a mi casa y sus dos bebés siguen buscándola.
4498	miedo	Grité asesinato sangriento cuando lo vi lol
4499	miedo	Voy a ir al médico el jueves estoy muy preocupado pero estoy tratando de mantener la calma
4500	miedo	Mi auto ha estado teniendo problemas últimamente.
4501	miedo	Me preocupa que los precios de los productos cotidianos suban con el presidente Trump amenazando con aranceles contra China
4506	miedo	Oh hombre bueno, usa plata, eso supuestamente puede quemarlos y asustarlos.
4508	miedo	Me pregunto cuántas otras personas se han quedado atrapadas en paseos antes. ¿Es eso común de un suceso? Bueno, ambos estamos aquí para hablar de ello.
4510	miedo	Espero que lo pases bien y lo pases bien. ¿Cuál es tu profesión?
4511	miedo	Rezo y espero que algo funcione y que el buen viejo coche fiel no muerda el polvo.
4513	miedo	Estoy empezando un nuevo trabajo la próxima semana_comma_ y mientras estoy emocionado_comma_ También estoy muy nervioso!
4514	miedo	Yo soy curiosos para entender a los que no conozco.
4515	miedo	Hasta el día de hoy todavía tengo miedo de acercarme a un cementerio.
4516	miedo	Sé exactamente lo que quieres decir, es muy difícil pero cuando tomo decisiones trato de ponerme de pie sobre ellos y estar dispuesto a girar si es necesario.
4518	miedo	Mi hermana me ha estado rogando que vaya a un nuevo museo embrujado con ella.
4519	miedo	¡Estoy de acuerdo! Slimreaper22292 añádame.
4521	miedo	Lo mejor que puedes hacer es no preocuparte y sólo recuerda lo que quieres decirle al entrevistador. ¡Lo harás muy bien!
4522	miedo	Terminé en el suelo en Panera Bread no hace mucho.
4523	miedo	Eso es tan agradable cuando las visitas de la familia. Es muy divertido! Pero yeah_comma_ es un montón de trabajo seguro.
4524	miedo	¿Siempre le tienes miedo a la sala de exámenes?
4525	miedo	Sólo mantenlo en hielo por la noche y reevalualo por la mañana.
4526	miedo	¿Cómo le fue a usted y a su familia?
4527	miedo	¡Sí! Una luz de noche_comma_ una luz de flash (en caso de que la luz de noche se apaga)_comma_ una luz de hall_comma_ y una luz de cocina para una buena medida!
4528	miedo	No sólo oyes cosas_comma_ como pasos y golpes_comma_ puedo oler cosas..
4530	miedo	Me preocupa que pueda encontrar algo malo. No sé qué, pero la posibilidad siempre está ahí.
4531	miedo	Oh, eso es emocionante. ¿Estás nerviosa por tenerlos aquí?
4532	miedo	Perdí mi trabajo a principios de este año. Estaba realmente preocupado por cómo pagar mis cuentas y encontrar un nuevo trabajo.
4533	miedo	Estaba conduciendo a través de aguas inundadas y mi coche se detuvo.
4534	miedo	Tengo que ir al dentista el miércoles, odio ir al dentista, siempre me preocupa que me golpeen o me lastimen.
4536	miedo	La película de terror que vi anoche puede causar pesadillas.
4537	miedo	Sí, y es aún peor cuando no es tu perro.
4541	miedo	Yo también. Me preocupa que toda la comida se estropee y mis animales se sobrecalentarán.
4543	miedo	Dios mío, eso suena aterrador. ¿Crees que te habrían hecho daño si te hubieran encontrado?
4545	miedo	Siento oír eso, una vez también morí un perro.
4546	miedo	Disfruta de tu tiempo antes de empezar a trabajar.
4547	miedo	Oh, linda coma, realmente no veo el fútbol.
4548	miedo	Apuesto a que los niños me llamarán marica.
4549	miedo	Estoy esperando un poco de sangre y otro examen que tengo que tener la semana pasada_comma_ porque no me sentía bien.
4550	miedo	Debe pagar mucho por el seguro, el clima es cada vez más impredecible.
4552	miedo	Todavía estaba un poco asustado_comma_, pero después de tomar_comma_ me aflojé un poco. Vi mi serie favorita descargada en mi teléfono y que parecía distraerme bien.
4553	miedo	Yo era un perro sentado en la casa de mi padre la semana pasada y escuché ruidos extraños en su casa.
4554	miedo	Estoy en medio de una disputa contractual y no sé qué va a pasar.
4555	miedo	Haha!! Lo mismo aquí! Él hizo_comma_ pero jeez_comma_ Me gustaría que se detuviera.
4556	miedo	Definitivamente, es una adrenalina.
4557	miedo	Tengo tanto miedo de las películas de terror_comma_ que es mi género más odiado de lejos
4558	miedo	Wow_comma_ que suena intenso! Espero que te des cuenta de que no había nada por lo que estar estresado después de todo!
4562	miedo	Me he sentido muy aprensiva estos días.
4564	miedo	Yep_comma_ probablemente estarás bien.
4565	miedo	Chico este fin de semana va a ser el infierno
4566	miedo	Bueno, al menos esa historia tuvo un final feliz. Podría haber ido mucho peor.
4567	miedo	¡Lo hizo muy bien, consiguió el primer lugar!
4568	miedo	Pensé que teníamos un fantasma por mucho tiempo.
4569	miedo	Eso suena genial. ¿Elbert es un catorce?
4570	miedo	Esta es mi tercera vez y todavía tengo miedo.
4571	miedo	Espero que tengas una persona o un animal para acurrucarte y ayudarte a sentirte mejor.
4572	miedo	Es un gran cambio. ¿Qué te está asustando?
4573	miedo	Bueno, espero que puedas encontrar algo de paz en esos sueños.
4575	miedo	Nuestra casa fue allanada recientemente.
4576	miedo	Tienes que ir a verlos y superar tu miedo a los murciélagos
4578	miedo	Siento oír eso. ¿Te quedaste en la capital?
4579	miedo	¡Esa bondad para eso! No hay nada peor que escuchar ruidos como ese cuando estás solo caminando.
4581	miedo	Yo tampoco. No quiero demasiado. ¿Tienes miedo?
4582	miedo	Tuve que dar un discurso una vez en la escuela y estaba muy nervioso por ello.
4584	miedo	Por suerte no lo hizo. Yo estaba bien sólo asustado.
4585	miedo	Pero tenía el cordón envuelto alrededor de su cuello dos veces y había atado un nudo en él también.
4586	miedo	No creo que tengas que preocuparte entonces.
4588	miedo	una vez estaba haciendo una caminata y 3 metros a mi izquierda era una serpiente de cascabel salté como un conejo y corrí de vuelta a mis amigos
4589	miedo	Mis amigos están en el proceso de adoptar a un niño a través del DFACS.
4590	miedo	La semana pasada había una tarántula enorme en mi pared. Pensé que iba a saltar sobre mí.
4591	miedo	¿Cuántos días estás buscando para la extensión?
4592	miedo	Había algo rasguñando en mi ventana.
4593	miedo	Bueno, no estaba tan mal, pero me sentí muy nervioso el otro día.
4595	miedo	¡Oh, no, coma, eso es terrible! ¿Estás tú y tu perro bien ahora?
4596	miedo	Empezar un nuevo trabajo puede ser diferente en mi primer día del mes pasado. Puedo decir que fui yo.
4597	miedo	Espero que también. Estoy tratando de no perder la cabeza en el medio tiempo.
4598	miedo	No puedo esperar hasta la semana que viene.
4600	miedo	Invertí mucho en acciones. Un día, una de mis acciones importantes cayó.
4602	miedo	Espero que te recuperes pronto y que las pruebas vuelvan bien.
4603	miedo	Gracias! yeah_comma_ me sentí tan preparado y no estaba realmente nervioso en absoluto!
4604	miedo	Ella no lo necesita. Su teléfono funcionará en todas partes.
4605	miedo	Son rápidos y astutos y creo que uno está en mi cocina.
4606	miedo	Sí, creo que me quedaré aquí un rato y miraré videos de gatos.
4607	miedo	La última temporada de juego de tronos es pronto.
4609	miedo	¿Por qué tenías miedo de ir a casa sola?
4610	miedo	Mi hija este dinero crece en los árboles y la vida es tan fácil.
4611	miedo	Así que ayer tuve que caminar a través de una parte muy turbia de la ciudad para llegar a casa!
4612	miedo	¿Estás organizando una fiesta? o asistiendo a una? De cualquier manera_comma_ reuniones sociales siempre pueden ser un montón de presión_comma_ por eso es por lo que generalmente evitan ellos_comma_ desafortunadamente. ¿Cuáles son algunas de sus preocupaciones_comma_ si no te importa que pregunte?
4613	miedo	¡Estaba montando un pasajero en un coche que de hecho volcó!
4614	miedo	Este será mi cuarto año. Me encanta_comma_ pero el comienzo del año es siempre bastante agitado.
4615	miedo	No puedo esperar a que sea mayor, cambiará de tono.
4616	miedo	Bueno, me alegro de que al menos nadie se haya lastimado. :)
4617	miedo	Ha habido un gran lobo blanco o coyote alrededor de mi patio los últimos meses.
4618	miedo	Es bueno saberlo, todos ustedes tienen mucho por lo que estar agradecidos.
4619	miedo	Perdimos energía durante seis días durante el primer huracán que experimenté.
4621	miedo	Mi hija llamó y dijo que mi nieto tenía que hacerse una radiografía de tórax porque tenía problemas para respirar. Estaba tan preocupada que no sabía qué hacer conmigo misma.
4622	miedo	Me alisté en el ejército cuando tenía 18 años porque no sabía qué más hacer. ¡Estaba tan nerviosa!
4624	miedo	Estoy reviniendo el juego de tronos
4625	miedo	Eso suena súper miedo_comma_ ¿podría él decir que estabas asustado o nervioso? ¿Cómo escapaste de esa situación?
4627	miedo	Tengo miedo de conocer a los padres de mi novia mañana. ¡Ella dijo que nunca les gusta su elección de novios!
4628	miedo	¡Debe haber sido una reunión importante!
4630	miedo	Tuve que ir al médico recientemente para que me miraran el pie at_comma_ siempre me da miedo ir allí.
4633	miedo	Oh yeah_comma_ Siempre empiezo temprano!
4634	miedo	Todavía es un poco exagerado algunos días como... coma... vaya, realmente estoy aquí.
4635	miedo	Bueno, no estoy seguro si estoy de acuerdo con eso. Tiendo a pensar que cada persona se supone que debe estar en un camino específico establecido antes de ellos.
4636	miedo	Puedes ver esa obra en cualquier lugar para ayudarte a practicar.
4637	miedo	Cuando estaba caminando a casa anoche me robaron. Era terrible.
4639	miedo	La gente caminando por el sendero de la bicicleta detrás de nuestra casa. Es una cosa diaria_comma_ se pone tan molesto!
4640	miedo	Me imagino que era una gran universidad. ¿Qué pasó al final?
4641	miedo	No soy bueno con las películas de terror. Puede que tenga que admitir que no soy tan duro como pretendo serlo, supongo.
4642	miedo	Creo que sólo los ratones se asustan, pero las ratas son como los ratones dinosaurios.
4645	miedo	¿Practicaste primero en un estacionamiento?
4647	miedo	Conozco ese sentimiento, lo entiendo cuando me siento ansioso.
4648	miedo	Lo era, pero tuvimos unas pausas incómodas.
4649	miedo	Apuesto a que estás bastante ansioso y emocionado al mismo tiempo.
4650	miedo	Bueno, me alegro de que haya funcionado.
4651	miedo	Tal vez haga ejercicio y traten de ser más amables.
4724	miedo	Alguien vino a mi puerta con un arma de guerra pidiendo dinero.
4655	miedo	Trabajo en un edificio que tiene partes de él en construcción y nuestro personal senior está ofreciendo tours. Estoy un poco preocupado por tropezar y caer en algo si tomo un tour a través de la zona de construcción en vivo.
4656	miedo	Cada ruido me está asustando, nunca voy a dormir.
4657	miedo	Puedes tener a alguien mirando contigo la próxima vez.
4658	miedo	No puedo encontrar mi pañuelo favorito que mi abuelo me dio. Tengo miedo de que podría haberlo perdido.
4659	miedo	Estoy tan preocupada por mi cita el jueves.
4662	miedo	Bueno, espero que lo hagas bien! Buena suerte.
4664	miedo	Aunque tenía tanto miedo de mirar desde lo alto de la montaña, era irreal.
4665	miedo	Hace algún tiempo_comma_ había un terrible tornado que vino a través de mi ciudad. Destruyó muchas casas_comma_ una escuela y algunas personas murieron. Yo estaba tan temeroso y petrificado que vendría por nuestra casa y destruirlo_comma_ o dañar mi familia!
4667	miedo	Nop_comma_ es demasiado aterrador para mí!
4669	miedo	porque estaba oscuro y una zona boscosa
4670	miedo	Cometí un error en el trabajo. Mi gerente ha fijado una reunión para hablar de ello. Estoy un poco preocupado.
4671	miedo	Estoy muy incómodo socialmente y mañana voy a tener una cita de juegos con algunas madres locales y estoy tan ansioso
4672	miedo	Oh_comma_ que tiene que ser aterrador
4673	miedo	No he aprendido a nadar desde la infancia. Tengo una fobia por el agua supongo. Ahora es difícil de aprender
4676	miedo	El pasado Halloween estaba nervioso por salir de noche.
4678	miedo	Esa película de terror me aterraba.
4681	miedo	¡Es genial! ¡Es bueno saber que la gente puede ser justa!
4682	miedo	Como dije que tienes esto y vas con una mina positiva que también podría tomar el mundo mientras que su en él.
4683	miedo	no realmente_comma_ lo peor que puede pasar donde vivo es una tormenta
4684	miedo	Suena aterrador. ¿Fue en la costa de una playa o algo así?
4686	miedo	Como alguien que ve un montón de películas de miedo es más un factor de preocupación que alguien está ahí abajo que nada.
4689	miedo	Estoy ansioso por moverme. He vivido en esta casa casi toda mi vida.
4690	miedo	Tendrás que estudiar más duro entonces.
4691	miedo	Sí, lo va a hacer cuando llegue a casa hoy, pero mientras tanto, ¡vive armado con uno de sus zapatos donde quiera que vaya a la casa!
4692	miedo	Oh wow_comma_ que es tan aterrador! Me preocuparía por mi seguridad familiar_comma_ tal vez conseguir un perro guardián? Mi perro siempre me alerta a los sonidos.
4693	miedo	Bueno, piensa que hay un marco de tiempo en la mala suerte, sin embargo
4694	miedo	Mis amigos me llevaron a un club por primera vez hace unas noches.
4695	miedo	Ayer me desperté para encontrar una avispa en mi habitación
4696	miedo	Sí. Tenía tanto miedo de que me mordieran.
4697	miedo	No estoy seguro de por qué... pero desde que mi cuerpo cambió tanto en el embarazo... y estoy teniendo que trabajar tan duro para volver a la normalidad... algunos días estoy incómodo y no quiero usar nada y no quiero salir.
4698	miedo	Eso suena divertido. ¿De qué estabas tomando fotos?
4701	miedo	Nunca había corrido tan rápido en mi vida.
4702	miedo	Buena suerte. Estoy seguro de que lo harás bien.
4703	miedo	¡Vaya, es un gran logro! Tengo que volver al gimnasio también.
4704	miedo	Me desperté con gruñidos y arañazos que venían de debajo de mi cama.
4706	miedo	¡Claro que me di lo mejor de mí! ¡Estaba seguro!
4707	miedo	Estoy preocupado por el fin del mundo.
4708	miedo	Ahora tiene 3 años, pero en ese momento tenía alrededor de un año y medio. Decidimos dejarlo quedarse con sus abuelos esa noche.
4709	miedo	Las motos de Haha pueden ser muy aterradoras. ¿Te inclinaste mal por qué?
4711	miedo	Tengo mi evaluación de rendimiento mañana en el trabajo! Estoy muy nervioso!
4712	miedo	Estoy viendo el nuevo episodio de Castle Rock
4714	miedo	¿Podría haber sido un fantasma o tal vez un ladrón?
4716	miedo	Fue duro_comma_ acaba de pasar con un 51% por suerte.
4717	miedo	Oh_comma_ suena como que deberías reemplazarlo
4718	miedo	Así que entiendo cómo te sientes porque decidí ver Insidious la otra noche por mi cuenta. Me asusté de la vida después porque pensé que seguía viendo sombras y escuchando ruidos y me tenía convencido de que alguien o algo estaba en la casa conmigo!
4719	miedo	¡Eso es aterrador! ¡especialmente si no sabías si era una araña dañina o no! ¿Qué hiciste?
4720	miedo	Me he estado preparando para semanas_comma_ pero en el fondo de mi mente todavía tengo dudas.
4722	miedo	Oh, no, siento mucho oír eso :/ Eso es bueno que los tomaste en
4723	miedo	Espero que sí. Sólo quiero sentirme mejor. Gracias por su amabilidad.
4726	miedo	Me encanta. Lo veo todos los lunes.
4730	miedo	Eso es tan impresionante. ¿Estaba en el campo que querías?
4731	miedo	El departamento de bomberos dijo que fue combustión espontánea.
4734	miedo	¡Me están sacando las muelas del juicio!
4735	miedo	Yea_comma_ es una buena idea para tomar tiempo para ti mismo cuando se puede
4737	miedo	Tengo un nuevo refugio para tormentas y comida, pero no conseguí nada con lo que jugar para la tormenta.
4738	miedo	Me preocupaba mucho ir a la universidad a la edad de 30 años.
4739	miedo	Durante la temporada de carnaval_comma_ hay una gran rave en un lugar no revelado en medio de la noche.
4741	miedo	Haz lo mejor que puedas y ten confianza en tu trabajo.
4742	miedo	Espero que seas capaz de hacer el mejor movimiento para ti.
4743	miedo	¡Es un trabajo que se abrieron para el diseño gráfico! Estoy súper emocionado de empezar y aprender más de ellos.
4744	miedo	No fue una tormenta de viento, terminó bien.
4746	miedo	No muy bien, en realidad estoy un poco desordenado.
4747	miedo	Lamento oír eso. ¿Qué pasa durante tu pesadilla?
4748	miedo	Estaba asustada la semana pasada cuando asaltó, me hizo preocuparme.
4749	miedo	Estoy listo para el primer partido de fútbol de la noche del lunes.
4750	miedo	¡El paracaidismo es una experiencia estimulante y aterradora!
4751	miedo	Estaba oscuro, así que apenas podían verme.
4752	miedo	Entiendo y creo seriamente que las finanzas deben ser enseñadas en la escuela a una edad temprana, pero los bancos no quieren eso y lucharán para mantener esa clase fuera de las escuelas
4754	miedo	Un zorrillo estaba en mi patio la otra noche... Al principio estaba asustado y congelado
4755	miedo	Tengo miedo de que afecte mi puntaje de crédito.
4757	miedo	Tuve que hacerme una resonancia magnética en la cabeza debido a algunos síntomas médicos_comma_ y estaba muy nervioso por los resultados.
4758	miedo	Te lo agradezco, ojalá todos fueran amables como tú.
4759	miedo	Así que tuvimos una reunión en el trabajo esta semana. Resulta que tendremos que cerrar en los próximos meses.
4760	miedo	Hay tantas cosas que salen por la noche. ¿A qué te refieres?
4761	miedo	Me imagino. ¡Me alegro de que estés bien! :)
4762	miedo	Apuesto a que eso podría ser aterrador para tus perros. ¿Trataste de quejarte con ellos?
4763	miedo	Bueno, me siguió unos 30 minutos antes de que finalmente nadara lejos.
4764	miedo	Tengo miedo de no tener suficiente dinero para la comida el mes que viene.
4766	miedo	Una joven saldría de la televisión si vieras un vídeo.
4767	miedo	Absolutamente. Usted va de asustado y desesperado a agradecido y optimista en un momento rápido! No es una situación en la que deseo estar de nuevo.
4768	miedo	Aunque es posible que haya sido realmente asustado su historia suena un poco divertido!
4769	miedo	No, gracias a Dios, estoy bien, pero tengo miedo.
4771	miedo	Siempre tengo miedo de que un cometa golpee la tierra.
4772	miedo	Hubo daños en el norte de nosotros, pero nos salvamos.
4774	miedo	Sí, algunos son demasiado intensos.
4775	miedo	¿Qué tipo de viaje estás planeando?
4776	miedo	Creo que las cosas pequeñas me preocupan.
4778	miedo	Yo relate_comma_ en qué está el discurso?
4779	miedo	Fue ayer cuando iba a una entrevista y personalmente tenía tanto miedo porque no sabía cuáles eran los resultados finales.
4780	miedo	Es un gran hábito. ¿Fuiste al gimnasio?
4781	miedo	Me paré de mi auto y le dije que se detuviera. Entonces llamé a la policía.
4783	miedo	Dormí en la habitación de mi mamá porque siempre le tenía miedo a la oscuridad.
4784	miedo	Acabo de terminar de limpiar mi condensador de aire acondicionado.
4785	miedo	Qué bueno que estabas cerca de casa.
4786	miedo	En realidad eso me ha pasado a mí_comma_ durante Acción de Gracias
4787	miedo	¡Sólo trata de pasar un rato divertido y deja que pase lo que pasa_comma_!
4789	miedo	Yo también vivo en Florida, pero tengo un segundo hogar en México. Están en las selvas y son salvajes allí.
4790	miedo	Mi hermano y mi familia son tan grandes cuidadores. Ojalá pudiera ser demasiado_comma_ pero viven en Escocia.
4791	miedo	¡Estaba tan asustada cuando sucedió!
4793	miedo	Eso es horrible. ¿Cómo se incendió?
4794	miedo	Fue genial al final. Un poco nervioso hacerlo_comma_, pero eventualmente después de que fuera over_comma_ tenía mucha adrenalina y orgullo en hacerlo
4796	miedo	Mi perro está enfermo lo llevamos al veterinario y ahora estamos jugando el juego de la espera
4798	miedo	Siento oír eso, tengo los mismos problemas con mis rodillas.
4799	miedo	Es para un trabajo de diseño gráfico_comma_ Nunca he trabajado en el campo, pero siempre ha sido una pasión mía.
4800	miedo	¡Nunca he montado en una montaña rusa!
4801	miedo	Oh hombre bueno, al menos es una buena cosa verlos crecer
4802	miedo	He estado esperando saber de mi segunda entrevista para un nuevo trabajo.
4803	miedo	Me asustan los gamberros de mi barrio. Les gusta entrar en garajes.
4809	miedo	Oh, Dios mío, creo que fue sólo un árbol cayendo, apuesto.
4812	miedo	Estoy listo para ello porque tengo muchas provisiones para sobrevivir.
4813	miedo	Vivo en una zona rural donde la gente no siempre tiene el control de sus perros. A veces esos pequeños perros mordedores de tobillo comenzarán a perseguir el coche y hacen un descanso para el coche y hace que uno realmente miedo de que usted los golpeará.
4815	miedo	Eeeek, ya no puedo ver a los que solía ver cuando era adolescente. ¡Apuesto a que te asustaste! Esas repeticiones en mi mente una y otra vez.
4816	miedo	Nunca he oído hablar de esa película, pero estoy seguro de que me asustaría. Nunca he visto una película de terror en mi vida.
4817	miedo	Por eso voté por mí mismo en las últimas elecciones.
4818	miedo	Estuve en el hopital como 3 semanas. Estudié y trabajo con los equipos todos los días, pero aún así me sentí ansioso cuando llegué al centro de examen porque no tenía tiempo suficiente para revisar
4819	miedo	Tienes que ser tú mismo y profesional, obviamente, y no lo pienses más.
4821	miedo	Amazing_comma_ ¿revisaste para it_comma_ o eres naturalmente inteligente?
4822	miedo	¡Espero que puedas mantener la calma! ¡Pareces muy bien preparado!
4823	miedo	¡Voy a ir a una montaña rusa mañana y no he estado en una en años!
4824	miedo	El comercio al por menor es legal. Es por eso que es difícil ;)
4825	miedo	Estoy en la valla sobre la búsqueda de una oportunidad de ascenso en mi trabajo. Estoy nervioso por no poder entrevistar bien.
4826	miedo	Sé lo que quieres decir. Viví a través del huracán Andrew y fue traumatizante.
4827	miedo	Nunca he estado en una montaña rusa. Yo también estaría muy asustado.
4828	miedo	Me congelé e hice lo que querían, tiraron de un arma y un cuchillo, les di mi dinero en el bolsillo y se fueron, fueron 12 dólares.
4829	miedo	Me siento ansioso por mi examen de mañana
4832	miedo	Vaya, eso también me asustaría. ¿Qué lo causó?
4833	miedo	Tengo un gran discurso para una clase la semana que viene.
4834	miedo	Siento mucho escucharlo. ¿Pudiste tomar algo?
4835	miedo	Tengo miedo por la montaña rusa, pero dejé que mis hermanos me convencieran para que me metiera en una anoche.
4836	miedo	Sabes que mis padres aún no han superado la pérdida de mi hermana.
4837	miedo	Estoy tan estresada. Mañana me haré mis exámenes finales.
4839	miedo	Mi amigo siempre baja por la interestatal sin ninguna razón.
4842	miedo	Oh, eso es terrible. ¿Qué hiciste con él?
4844	miedo	Espero que salga bien. ¿Estás enfermo?
4846	miedo	Era un lugar agradable y tranquilo.
4847	miedo	La llevaré mañana, espero que se sienta mejor pronto.
4848	miedo	Eso suena bastante increíble_comma_ ¿qué convención era?
4850	miedo	Sí, incluso le dieron una paliza al gerente.
4851	miedo	Oh Dios sí, ten cuidado... Espero que deje de llover pronto :(
4852	miedo	Tengo muy pocos ahorros y estoy muy preocupado si voy a ser capaz de encontrar otro trabajo en un corto periodo de tiempo
4853	miedo	Sólo hablar con más gente en general. Por ejemplo_comma_ en una convención en la que era voluntario.
4854	miedo	Siento oír que yo mismo estoy aterrorizado por el dentista. ¡Pide gasolina! ¡Buena suerte! Estoy seguro de que todo va a estar bien.
4858	miedo	Tal vez empieces con un simple rollo como el de California o pídele recomendaciones a la camarera.
4861	miedo	Voy a Colorado a escalar el Monte Elbert Solo. Es la montaña más alta de los Estados Unidos.
4862	miedo	Cada vez que veo una coma-oso, corro hacia el otro lado.
4864	miedo	¿Para qué rumbo te hiciste la prueba?
4865	miedo	¿Le hiciste saber que estaba siendo grosero?
4867	miedo	Eso es realmente impresionante_comma_ Estoy feliz por tu éxito y te animo a disfrutar de ti mismo.
4869	miedo	Eso es una locura. ¿El dueño hizo algo?
4870	miedo	¡Vaya, eso es una locura... lo que terminó pasando!
4871	miedo	Me imagino que fue una película aterradora.
4938	miedo	Tenía miedo de la oscuridad, tenía una luz nocturna hasta los 13 años.
4872	miedo	Acabo de entregar mi disertación. Me temo que no pasará y todo mi trabajo hacia mis maestros será para nada.
4873	miedo	Definitivamente! Me siento mareado cuando veo mi propia sangre_comma_ y mi umbral de dolor era bajo en ese momento. Resultó genial aunque_comma_ y ahora tengo varios!
4874	miedo	Tienes que calmarte y concentrarte para que puedas aprobar el examen.
4875	miedo	¡Dios mío, eso es horrible! :( Estoy seguro de que te necesita ahora mismo
4876	miedo	Tenía miedo de volver a casa sola la otra noche.
4878	miedo	Sí, pero tal vez inculque una buena ética de trabajo en me_comma_ y me enseñe a ser bueno en multitareas.
4879	miedo	Eso es malo_comma_ pero realmente bueno que él está bien! Estoy muy contento por usted y por él.
4880	miedo	No ha dejado salir a sus perros en una semana. Creo que los está muriendo de hambre o lastimando_comma_ Tengo que ayudarlos.
4881	miedo	No sé mucho sobre béisbol, pero sé que Babe Ruth. ¿No era Yankees de Nueva York la casa que construyó Ruth?
4882	miedo	Nop.Pero han estado practicando la respiración y la relajación muscular
4883	miedo	Tal vez alguien está jugando un truco en usted
4884	miedo	Tratar con niños puede ser así. ¿Hay algo sobre hacer su pelo que le tenga miedo?
4886	miedo	Me pagan en un par de días, voy directo al centro comercial.
4889	miedo	Eso es true_comma_ bien la mejor de la suerte a su amigo!
4890	miedo	Anoche hubo una terrible tormenta, desenchufe todas mis computadoras y electrónica, luego hubo un fuerte golpe y oí mi caja eléctrica hacer un fuerte clic. ¡Creo que mi casa fue electrocutada!
4891	miedo	¡Eso da miedo! Me pasó a mí también así que compré un par de armas.
4893	miedo	Estaba nervioso conduciendo a casa.
4894	miedo	Me detuve en una gasolinera y pedí instrucciones. ¡Afortunadamente alguien amable estaba dispuesto a ayudar!
4895	miedo	No me olvidé por completo de él así que he estado cramming toda la noche :(
4896	miedo	Podría haber jurado que vi una serpiente en mi patio trasero pero no la he visto de nuevo.
4897	miedo	Quiero decir 14 horas de crédito para las clases de ingeniería. Tengo un trabajo a tiempo parcial también trabajo 20 horas a la semana.
4898	miedo	Es sólo por un trabajo increíble que siempre he soñado tener.
4899	miedo	Oh no, estoy seguro de que te irá bien si te preparas muy bien.
4900	miedo	Dejé de jugar videojuegos hace años.
4901	miedo	El oficial de préstamos era muy amable, pero parecían estar tardando una eternidad.
4902	miedo	Tuve la suerte de tener la oportunidad de ser voluntaria para una de mis empresas favoritas en una convención.
4903	miedo	Mi marido quiere ir a parasailing juntos cuando vayamos a México el mes que viene.
4904	miedo	Oh querida, eso debe ser difícil. ¿Hay medicamentos para tomar que ayuden?
4905	miedo	Oh_comma_ bueno eso es un bono! Nadie necesita dormir en Navidad lol
4906	miedo	Es realmente aterrador ser padre y ver cómo los niños son el uno para el otro.
4908	miedo	Espero que vaya bien, los niños son geniales.
4909	miedo	Puede que asalte esta noche. Tengo un poco de miedo de ser honesto.
4910	miedo	Difícil de decir cómo la clase será_comma_ que me pone un poco nervioso.
4911	miedo	¡Tenía miedo de que volcara el barco!
4912	miedo	Porque los hombres lobo me perseguían.
4913	miedo	Hemos estado durmiendo juntos desde que nací y me está rompiendo el corazón escucharlo llorar.
4914	miedo	Gracias a Dios que no fue algo serio.
4916	miedo	Mi hija de casi 16 años quiere perforar su oído con cartílago.
4917	miedo	¿Alguna vez has vendido en Craigslist antes? Siempre tengo la gente me encuentran en el estacionamiento de Walmart durante el día. He vendido cientos de cosas y nunca he tenido un problema como ese.
4918	miedo	Yes_comma_ y peor case_comma_ tal vez usted puede llevar algo a bordo para ayudar a relajar sus nervios_comma_ por si acaso. Siempre hay alcohol también!
4919	miedo	Por un lado_comma_ soy pero por otro lado tengo que relajarme sabiendo que hice todo lo que pude hacer y trabajé tan duro como pude. Está un poco fuera de mis manos ahora.
4920	miedo	Voy a llamar a mi amigo que es bueno con los números.
4921	miedo	¿Qué rasgos tienes que te hagan pensar que estás calificado para el trabajo?
4922	miedo	Espero que pueda aceptar críticas constructivas. Creo que más gente debería estar abierta a eso.
4923	miedo	Yes_comma_ que uno es muy aterrador
4924	miedo	Yo también me habría asustado por eso. ¿Qué hiciste?
4925	miedo	Eso puede ser un ataque de nervios. ¿Estás preocupado?
4926	miedo	Gracias. He estado tan preocupado todo el día.
4928	miedo	Oigo algo golpeando fuera de la puerta de mi baño. No sé lo que es y estoy realmente asustado.
4929	miedo	No, no lo es!! Me temo que su pierna podría ser removida
4930	miedo	Cuando conduzco alrededor de las 3 pm o 4 _comma_ o incluso a las 7 am _comma_ mi ansiedad pasa por el techo tráfico loco honestamente no conduciría si no tuviera demasiado
4931	miedo	Cuando empecé nos dijeron que nos mantuviéramos al día o nos hubiésemos abandonado. Debí haber sabido que era una de las escuelas más difíciles de entrar.
4932	miedo	Cuando estaba afuera vi a un gato negro cruzar la calle. Soy supersticioso y ahora tengo miedo de que me pase algo malo.
4934	miedo	Sí, eso es lo que haría. ¡Buena suerte, amigo!
4935	miedo	Nunca he estado paracaidándome. He oído que es una gran experiencia, pero no estoy seguro de tener la valentía para ello.
4940	miedo	Mi hermano saldrá de la cárcel la semana que viene.
4942	miedo	Le deseo lo mejor para lidiar con esto.
4944	miedo	Estaba asustada caminando a casa la otra noche.
4946	miedo	Yes_comma_ gracias a Dios Acabo de tomar una foto del coche y fingir que lo está enviando y el coche se fue rápidamente.
4947	miedo	Mi amigo tiene un montón de arañas como mascotas, pero no las soporto. ¡Me asustan!
4948	miedo	¿Tienes alguna pista sobre algún nuevo trabajo?
4949	miedo	Sí tengo_comma_ todavía nervioso, aunque
4951	miedo	Tengo miedo de pedir mi ayuda económica este año. No estoy seguro de si cubrirá todos mis gastos para el semestre. Si no lo hace_comma_ No sé cómo voy a llegar a fin de mes y asistir a la escuela.
4952	miedo	Fui a paracaidismo y tuve que tirar de mi paracaídas secundario debido a un mal funcionamiento en el primero.
4953	miedo	Tuve que enseñarle a parralelar el parque ayer. ¡Es aterrador!
4955	miedo	Sí, pero la muerte llega a todos nosotros algún día. Así que creo que es lo mejor que disfrutamos de nuestra vida mientras somos bendecidos con ella.
4957	miedo	Estaba muy ansioso por empezar a conducir a los 16.
4959	miedo	Gracias por la confianza. Sí_comma_ es todo abrumador. El nuevo trabajo en una nueva industria y la mudanza lejos de la ciudad en la que crecí. ¡Pero estoy listo para tomarlo de frente!
4960	miedo	¿Por qué hay tantos bichos raros en este mundo?
4961	miedo	Eso es bueno que se escapó de su accidente con una lesión menor. Por favor, cuídese en el futuro!
4962	miedo	Vivimos en el medio de la nada así que realmente me aterra cuando escucho algo.
4965	miedo	Estaba en el sótano hoy y te juro que vi un fantasma.
4971	miedo	Acabo de montar la montaña rusa más grande y aterradora de Six Flags hoy.
4972	miedo	Me voy a la universidad pronto, nunca he estado tan lejos de casa sola.
4974	miedo	¡No puedo esperar a ver a Taylor Swift en concierto!
4975	miedo	Yo habría hecho lo mismo, nunca sé si la cosa te va a morder el ombligo o no.
4976	miedo	Jaja! Sólo me estoy riendo porque sé exactamente de lo que estás hablando! Eso me ha pasado un par de veces!. Tuve que usar una toalla de mano una vez!
4977	miedo	Eso es muy espeluznante. ¿Te dijo algo?
4978	miedo	parece ser la norma en estos días en todo el país
4980	miedo	De ninguna manera. Sólo rezo para que me perdone. Nunca podría admitir este pecado. Jesús sálvame
4981	miedo	Eso no es nada bueno, es una situación muy aterradora.
4982	miedo	Me pone muy nervioso, lo odio, probablemente no dormiré esta noche por eso.
4983	miedo	¡No puedo esperar hasta que llegue el fin de semana! ¡Voy a paracaidismo por primera vez!
4984	miedo	Estoy siendo inducido el lunes porque estaré embarazada de 41 semanas para entonces. ¡Este es mi primer bebé y estoy tan asustada! ¡El trabajo parece imposible!
4985	miedo	Fui a la primera entrevista de trabajo después de graduarme. Estaba nervioso_comma_ pero sentí que iba bastante bien. Dijeron que me contactarían pronto_comma_ pero ha pasado una semana. No estoy seguro de lo que debería hacer en este punto_comma_ pero me mantengo positivo.
4987	miedo	Eso suena emocionante, deberías hacerlo bien.
4988	miedo	¿Hay alguna advertencia? ¿Cuánta lluvia esperas?
4989	miedo	¿Todas las arañas o sólo las venenosas?
4990	miedo	Estaba muy abatido y estaba oscuro (más baja velocidad)
4991	miedo	Tengo un amigo que nunca más dejaré que me lleve a ninguna parte.
4992	miedo	Pensé que iba a ser comida de Gator esta noche.
4993	miedo	Estaba trabajando en una casa y toda una sección de ella estaba infestada de cucarachas, era la cosa más aterradora que he experimentado con bichos. ¡Los odio!
4994	miedo	Sí, gracias a Dios, no cancelaron, acabo de llegar a casa mucho más tarde de lo que esperaba.
4995	miedo	Tengo mucho miedo de ir cerca de las vistas
4996	miedo	Por supuesto, el otro tipo no lo hizo, pero un montón de su problema no es mío.
4997	miedo	Nunca salí de la cita porque estaba demasiado preocupada por ser asesinada posiblemente.
4998	miedo	Yup_comma_ que soy yo en este momento. Realmente no estoy seguro de si voy a pasar o no.
4999	miedo	Bueno han terminado mucho peor si esa gasolinera no estaba allí.
5001	miedo	Creo que tiene que ver con ver muchos accidentes de coche cuando era pequeña.
5002	miedo	Espero que sea rutinario y nada serio.
5003	miedo	Tengo una gran cita por venir y no puedo conseguir que esos sentimientos de mariposa se vayan.
5004	miedo	Así que estaba llegando a casa anoche un poco tarde y estaba muy oscuro fuera de mi casa ..
5005	miedo	Estoy seguro!!! Tenía un gecko entrar en mi casa hoy y era adorable, pero todavía estaba súper asustado de tocarlo.
5006	miedo	Espero que usted do_comma_ y recuerde los trailers de la película y los anuncios toman un tiempo antes de que la película real se reproduce
5007	miedo	Sí! Realmente no se puede decir a veces lo que es real o CGI efectos.
5139	miedo	¿ Afectaba negativamente el secreto a otros?
5008	miedo	¡Oh no! Nunca he visto esa película_comma_ pero suena como si fuera muy horripilante. ¿Lo has visto como un adulto?
5009	miedo	Acabo de obtener mi aprobación de vacaciones por el trabajo. Me voy la semana que viene.
5010	miedo	Tengo que ir a la corte pronto por un incidente de conducir borracho y tengo mucho miedo. ¿Y si tengo que ir a la cárcel?
5011	miedo	Sí, yo estaba atrapado en un ascensor.
5012	miedo	Era jugar duro con mis parientes_comma_ corriendo por fuera_comma_ haciendo touch football. Creo que me torcí el tobillo o algo así. Soy tonto y no tengo seguro de salud este año.. Preocupado de cuánto dinero voy a tener que gastar
5013	miedo	Supongo que podría hacer eso, nunca podría equivocarme con la pizza.
5014	miedo	En un viaje reciente hubo un mal tiempo que hizo que mi vuelo se retrasara varias horas. Ya era tarde, así que tenía miedo de que cancelaran el vuelo por completo.
5015	miedo	Espero que también. ¡Las condiciones del corazón pueden ser aterradoras! ¿Tienes a alguien más cerca de ella que pueda registrarse?
5016	miedo	Lo hago y eso es lo primero que pensé que podría ser.
5017	miedo	Tengo un vuelo en camino y odio mucho volar.
5018	miedo	Me alegro de que hayas podido enfrentarlo tú solo. ¿Adónde estabas volando?
5019	miedo	Tengo que comprar un coche nuevo y mis primas subieron.
5020	miedo	No _comma_ lo creo bien. Pero sin embargo tengo mariposas en mi estómago ya ahora
5021	miedo	Felicitaciones. Eso es muy buena suerte que tuvo. Para ser honesto_comma_ No estoy realmente interesado en esos boletos de rascar ya que creo que son sólo un desperdicio de mi dinero ganado duro
5022	miedo	Casi me ahogo cuando era pequeña. Estaba más avergonzada que asustada de ser honesta.
5023	miedo	El lunes fue mi primer día, mi objetivo no era hacer el tonto yo mismo.
5024	miedo	No soy capaz de pagar mi hipoteca. Creo que voy a perder mi casa
5025	miedo	No estoy seguro, fue un poco incómodo y estresante.
5026	miedo	Anoche me desperté en medio de la noche y no podía moverme! Estaba completamente despierto, pero no podía hacer un sonido ni moverme!! Fue tan aterrador!!!
5027	miedo	No te preocupes una vez que te administren la anestesia no deberías sentir nada.
5028	miedo	Oh, eso apesta, supongo que llamaste para inventar una mentira y hacer la prueba.
5029	miedo	Me acerqué para ver mejor, la cosa casi me saltaba, estaba tan sorprendida, resultó ser un mapache.
5030	miedo	¡No me pongo nervioso con los fuertes vientos y la lluvia!
5031	miedo	Ayer me desperté en medio de la noche pensando que algo se me había arrastrado encima.
5032	miedo	Habría estado tan asustada. ¿Qué hiciste?
5033	miedo	Era_comma_ pero se puso aterrador en algún momento. Aparentemente la gente estaba tratando de despertarme sacudiéndome y yo no me levantaría.
5034	miedo	Tuve una mala experiencia con uno cuando era más joven.
5035	miedo	Anoche me asusté conduciendo a casa, me sentí como si me estuvieran siguiendo.
5037	miedo	Espero que te guste tanto como a mí.
5038	miedo	¡Suena como si estuvieras atrapado entre una roca y un lugar duro! ¡Espero que lo arregles rápidamente!
5039	miedo	Nos mudamos a una casa de 200 años. ¡Hay arroyos y grietas que me asustan!
5040	miedo	Ayer vi una araña corriendo por mi escritorio y grito tan fuerte.
5041	miedo	Como debería_comma_ pero una mala calificación no es el fin del mundo.
5042	miedo	Sí, lo hizo. ¡Está tomando medicinas y ve a un terapeuta cada semana!
5043	miedo	¡Deberías haber revisado toda la casa!
5044	miedo	En ese entonces yo era un pollo grande y no podía acercarme a las mujeres_comma_ y mucho menos obtener números. Pero descubrí que la manera más fácil de superar ese miedo irracional es nivelar con ellas como un amigo_comma_ en lugar de verlos como un premio a ganar / objetivar.
5045	miedo	Sí, yo también es muy cómodo. ¿Qué más piensas de ello?
5046	miedo	Apuesto a que se sintió bien conquistar el miedo. ¿Volverías a paracaidismo?
5047	miedo	De todos modos_comma_ puedes ver otras películas.
5048	miedo	¿Has podido conseguir su ayuda a tiempo?
5049	miedo	Lo encontré a la venta muy barato y tenían mucha prisa por venderlo.
5050	miedo	Apuesto a que te sentías muy sola y llenaste mi pesar.
5051	miedo	¿Dónde aterrizó en la India o algo así?
5052	miedo	Tengo una entrevista de trabajo a finales de esta semana. Me siento seguro de ello, pero me encantaría que se terminó
5053	miedo	¿Estás deseando que un evento suceda entonces?
5054	miedo	Yo hice terrible_comma_ Lo más probable es que tenga que tomar el curso de nuevo.
5055	miedo	Fumó un poco de pot_comma_ así que realmente no era un gran problema, pero no lo sabía en ese momento.
5056	miedo	Estoy seguro de que al menos todo terminó bien.
5057	miedo	Cool Viví en el condado de Palm Beach durante 2 años. Vuelo a las Filipinas cada pocos años y toma más de 12 horas!
5058	miedo	¡Estarás bien, no te pongas demasiado nervioso!
5059	miedo	Oh, maldición. ¿Cómo crees que va a pasar eso?
5060	miedo	Llamaría a la policía si te están acosando.
5061	miedo	Eso es bueno. ¡Estoy seguro de que lo harás bien!
5064	miedo	No puedo esperar a ver si conseguí un ascenso en el trabajo.
5066	miedo	Apuesto a que también lo son, pero tienes un poco más de advertencia con ellos.
5067	miedo	Eso no es bueno para nada. Me alegra que no hayas tenido un accidente.
5068	miedo	No me gustan las cosas aterradoras, pero me gusta mucho Stephen Kings.
5069	miedo	Sí... era un gato en la ventana rascando a un bicho.
5070	miedo	Tenía miedo de volver a casa el otro día.
5071	miedo	Gracias, ha sido aterrador, tiene días buenos y malos.
5072	miedo	Una vez estaba tan nerviosa de ver mi nota para mi examen final.
5073	miedo	Será emocionante. ¿Qué vas a hacer?
5140	miedo	Estaba bien_comma_ pero era difícil encontrar un terreno común al principio.
5074	miedo	No le temo al payaso yo mismo, pero puedo ver absolutamente cómo pueden ser aterradoras para algunas personas.
5075	miedo	No te preocupes, pronto tendrás la oportunidad de adulterarte.
5076	miedo	K y yo fuimos a ver una casa hace un tiempo. No sé qué pasó allí_comma_ pero cuando subí me puse cada vez más nervioso y finalmente corrí de nuevo abajo y por la puerta. Asustado o qué.
5077	miedo	porque vivimos en una zona boscosa oscura
5078	miedo	Espero que el daño no haya sido tan malo.
5079	miedo	Comencé a volver al gimnasio hace poco y estaba tan ansioso el primer día que iba a parecer estúpido!
5080	miedo	No creo que compraría esa marca de nuevo.
5081	miedo	Y ni siquiera sabemos si tenemos una vida después de la muerte.
5082	miedo	Fue después de una película de terror.
5083	miedo	¿Qué tipo de bocadillos tienes para ello?
5085	miedo	No lo sé, espero que no, pero pagué las entradas, así que quizá el juez sea amable.
5086	miedo	O más estúpido. No estoy del todo seguro. Ciertamente no me siento valiente al respecto.
5087	miedo	Vivo en un barrio bien_comma_ que es lo que era tan inquietante
5088	miedo	Un año tuvimos un accidente en una escuela en Moore y unos pocos niños murieron. Fue tan devastador. Odio tanto los tornados.
5089	miedo	Heyyy! Eso es impresionante! Te deseo suerte! ¿Va a venir con un dulce aumento también?
5090	miedo	... todo parece estar en todas partes. Estoy asustada de mi mente del futuro.
5091	miedo	¿En serio? Lo mismo.. Yo tenía 5 años en el fondo por mí mismo. ¿Cuántos años tenías?
5092	miedo	Eso suena aterrador y horrible. ¿Qué fue?
5093	miedo	Hace unos años decidí mudarme al otro lado del país. Fue un poco aterrador dar un gran salto como ese sin trabajo y apenas conocer a nadie aquí.
5095	miedo	A veces sólo quiero que alguien descaradamente hable mierda para no tener que hablar jajaja
5099	miedo	Estaba bastante perdido cuando mi padre murió hace unos años.
5100	miedo	¡Todos ustedes deben haber estado tan asustados! ¿Ella estaba bien? ¿Alguna sutura necesaria?
5101	miedo	Me despierto con escalofríos a veces sin razón
5102	miedo	Se llama Castle Rock. Es realmente espeluznante.
5103	miedo	Hace un mes_comma_ estuve involucrado en un accidente de coche. Yo era el conductor principal y golpeé un camión Ford por detrás
5104	miedo	Yo también los odio, no he estado en uno en diez años.
5105	miedo	Espero que lo hagan, no sé cómo aún no ha sido destitución.
5106	miedo	Es_comma_ o si no tendría que comer mis amigos lol
5107	miedo	Eso no suena muy seguro. Espero que no pierdas el poder.
5108	miedo	Una vez tuve una experiencia realmente aterradora en la que caminaba a casa sola en una ciudad donde estudiaba en el extranjero_comma_ y un hombre empezó a seguirme y a acosarme verbalmente.
5109	miedo	Espero conseguir un enorme trabajo por el que ofrezco.
5110	miedo	¿Intentas llamar para una actualización de estado?
5111	miedo	Yo también estaría muy nervioso, pero sé que puedes hacerlo.
5112	miedo	Bueno, parece que lo has hecho bien hasta ahora estoy seguro de que lo peor está detrás de ti.
5113	miedo	Lo estoy intentando de verdad. Estoy tratando de esperar lo mejor.
5114	miedo	Viví una invasión de casa. Varios ladrones enmascarados irrumpieron en mi casa y la saquearon totalmente. Yo estaba en casa en ese momento. Me escondí debajo de la cama durante toda la prueba.
5118	miedo	¡Básicamente grité como una niña y salté!
5119	miedo	Oh, qué pena. ¿Quizás podrías hacer que alguien te acompañara?
5120	miedo	Al menos llegaste a casa el mismo día.
5121	miedo	Lo sé. He estado probando nuevos alimentos sin embargo. Estoy tan contento de haberlo hecho también.
5123	miedo	¡No habría sido lo suficientemente valiente para hacer eso!
5124	miedo	Me preocupaba conducir a casa esta noche.
5125	miedo	Yo también estaría aterrorizada. ¡Tienes que hacer que lo revisen!
5126	miedo	Mucha duda se me ha metido en la cabeza últimamente y estoy tratando de luchar contra ello.
5127	miedo	Oh_comma_ my_comma_ god_comma_ He vivido en una casa embrujada antes_comma_ ¿qué hueles?
5128	miedo	Me alegro de que no fuera algo serio, es aterrador lo rápido que nuestra mente va a los peores escenarios posibles.
5129	miedo	Buena elección, no puedo meterme con un recluso marrón.
5130	miedo	Hay un tipo estacionado justo en frente de mi casa las últimas horas. Él sigue mirando hacia mi casa_comma_ Me estoy volviendo loco.
5131	miedo	No estoy seguro de que sea un tipo de cosa general.
5132	miedo	Oh wow_comma_ ahora que realmente es emocionante_comma_ felicitaciones! ¿Conseguiste el nivel de calificación y el tema que querías?
5133	miedo	Yo era un adolescente incómodo y estaba súper asustado de hablar con las niñas .. ahora estoy recibiendo números a la izquierda y derecha es bastante genial
5135	miedo	La intuición puede ser una herramienta clave para una enfermera con experiencia.
5136	miedo	Vi a un hombre que tenía un arma en su coche el fin de semana pasado.
5137	miedo	No es justo. Tener que suprimir esos sentimientos día tras día es mucho más difícil que el trabajo mundano en sí. ¿Al menos es reconfortante saber que la mayoría de todos sienten lo mismo?
5138	miedo	Eso tiene sentido_comma_ Les deseo a ambos la mejor de la suerte y la salud!
5141	miedo	Al final del día, cuando era pequeña en el campamento de verano, parecía que nadie me recogía.
5142	miedo	Yo cooking cena por primera vez para mi novio esta noche
5143	miedo	Apuesto a que tus padres estaban enloqueciendo.
5144	miedo	Sé lo que quieres decir, pero creo que lo harás genial.
5146	miedo	Haha bien afortunadamente mi primo era como "Oh [BLEEP] No pensé que realmente iba a hacerlo. [BLEEP]" Él era como_comma_ no se mueva ni siquiera un milicentimer_comma_ Ill estar de vuelta!! Y volvió con una esponja caliente y agua tibia!
5147	miedo	Olvidé hacer el pago de mi préstamo estudiantil este mes.
5150	miedo	¿Estás emocionado por volver al trabajo?
5151	miedo	Solía asustar a las chicas siendo demasiado entusiasta. Es curioso cómo ahora que soy una persona más apática las chicas me encuentran atractivo. Los seres humanos son raros
5153	miedo	¡Creo que es una actitud maravillosa!
5154	miedo	Tengo que levantarme a las 8 am_comma_ y ya son las 4.
5155	miedo	Si esto fuera una película, estaría gritando a la pantalla para que te fueras de la casa y no fueras allí.
5157	miedo	Siempre me temo que algún tipo de criatura va a salir a buscarme.
5158	miedo	wow eso es increíble man_comma_ primera vez para mí fue tan increíble también y estás planeando ir otra vez?
5159	miedo	Después me asusté por eso. Nunca me gustó montar con ella desde entonces.
5161	miedo	A veces no podemos predecir de lo que son capaces otros humanos.
5163	miedo	Siento oír eso, sólo respira hondo, usa guantes y quizás incluso una máscara si te hace sentir mejor. ¡Puedes hacer esto y estarás bien!
5164	miedo	La mayoría de ellos son como que_comma_ o están fijos por lo que todo cuesta.
5165	miedo	Siempre me sentaba donde estaba y empezaba a llorar.
5166	miedo	Yo era un adulto esta vez. Me sorprendí un poco a mí mismo
5168	miedo	Me temo que no podré pagar mi auto este mes.
5169	miedo	¡Voy a bucear, a parasailing y a forro de cremallera! ¡No puedo esperar!
5171	miedo	No sé si podría hacerlo a través de una película de miedo. Me pone demasiado asustado.
5172	miedo	Ahora tengo imágenes de la película "It" en mi cabeza. ¿Qué hiciste?
5176	miedo	Oh_comma_ con el tiempo_comma_ me tomó como un mes. ¡Acabé consiguiendo el trabajo!
5177	miedo	Me las arreglé para asustarme mucho una vez viendo demasiadas películas de terror y estando en una casa sola junto al bosque.
5178	miedo	Estaba nerviosa por conocer a una chica, era una cita a ciegas.
5179	miedo	Odio estar enfermo y tomar cualquier otra cosa que no sea vitaminas.
5180	miedo	No_comma_ es sólo que estoy empezando un nuevo trabajo mañana.
5181	miedo	Siento oír eso. ¿Por qué considerarías ponerlo en espera?
5182	miedo	Los hermanos de mi novio tuvieron una pelea de puños una noche y él saltó en el medio.
5183	miedo	No creo que sea un animal que reconozca, es realmente espeluznante.
5184	miedo	No veo la televisión. Puedo oír que suena bastante mal y preveo que podría convertirse en un tornado!
5185	miedo	No_comma_ Yo estaba acostumbrado a conducir_comma_ sólo ir a un lugar que no tenía antes
5190	miedo	Me estoy volviendo loco por esta fiesta de Halloween a la que me invitaron. ¡Odio la idea de disfraces aterradores!
5192	miedo	¡Oh Dios mío! Lo siento! jaja Eso es gracioso. Al menos tienes una historia para recordar siempre.;)
5193	miedo	Tales cosas son muy raras si usted utiliza los servicios de las empresas de entrega de buena reputación. ¿Qué transportista utilizó para su entrega?
5194	miedo	Apuesto a que tienes miedo, pero será divertido.
5196	miedo	No te preocupes por eso_comma_preocuparte solo empeorará las cosas.
5199	miedo	Una noche fui a caminar por el bosque.
5200	miedo	Ese tipo de cosas siempre me asustan. ¡Me alegra que lo hayas hecho bien!
5201	miedo	Debes haber vivido allí por mucho tiempo.
5203	miedo	En realidad no. Tengo más miedo de que mi lavadora de alguna manera está ocultando cosas.
5204	miedo	Sí, apesta ir pero se siente genial una vez que te vas.
5205	miedo	No lo conocía, se llevó algunos artículos de la casa, ya que no tenía dinero.
5206	miedo	Tendrías que ablandarla con otra cosa que otros niños sabios te agraven.
5208	miedo	¿Cómo te las arreglaste para salir de esa situación?
5209	miedo	Entiendo esa sensación. ¿Era tarde?
5210	miedo	¡No hasta dentro de una semana! Y lo peor es que sé que tengo que decírselo a ella, pero ¿cómo se lo digo sin que se vuelva loca? No quiero que piense que fue mi culpa.
5211	miedo	No me gusta estar en el bosque de noche, los coyotes hacen ruidos aterradores.
5215	miedo	Dios mío. ¿Qué hiciste? ¿Estás bien?
5216	miedo	Lo mismo aquí y necesito algunas coronas.
5217	miedo	¡Gracias a Dios! LOL Yo estaba como por favor dime que esta fue una experiencia positiva...
5220	miedo	Creo que voy a tener que servir en un jurado y estoy aterrorizado
5221	miedo	Lo es ahora, pero seguro que no lo era en ese momento. ¡Estaba buscando frenéticamente algo con lo que golpear a mi "atacante"!
5222	miedo	¿Qué te hicieron ellos o la persona?
5223	miedo	En dos semanas volveré a enseñar con un nuevo grupo de niños.
5224	miedo	Mi miedo es que no encuentre un lugar más seguro, no mucho dinero para encontrar un buen vecindario al que mudarme.
5225	miedo	Estaba asustada caminando sola a casa la otra noche.
5226	miedo	He sido profesor durante más de 10 años, pero sólo he enseñado a los niños pequeños. Este año mi distrito me trasladó a la escuela secundaria.
5227	miedo	Oh wow yo nunca he estado tampoco. ¡Trata de no estar nervioso! ¿Con quién vas a ir?
5228	miedo	im a la espera del mal residente 2 _comma_ el remake
5230	miedo	Sí, pero nunca he estado en un país extranjero antes.
5234	miedo	Tenía miedo de volver a casa sola el fin de semana pasado.
5236	miedo	Una vez algunos amigos y yo estábamos conduciendo y casi nos estrellamos ya que era tan oscuro y lluvioso.
5237	miedo	No me gusta asustar! Trato de mantenerme alejado de las películas de miedo_comma_ también!
5241	miedo	Usted siempre debe estar seguro y tomar riesgos en la vida.
5242	miedo	alguien caminó detrás de mí todo el camino
5243	miedo	Sé todo lo que hemos cubierto en nuestras lecciones_comma_ pero siento que todavía no es suficiente
5244	miedo	¡Estoy de acuerdo! Creo que si lo hago necesito comprar unos zapatos cerrados y asegurarme de que llevo la ropa correcta.
5245	miedo	Eso es tan aterrador. ¿Lo atraparon?
5246	miedo	Dios mío, que insoportablemente terrible espero que tu abogado lleve a ese asqueroso a la tintorería no traiga a tu bebé de vuelta pero espero que se asegure de que no se lo haga a otra persona.
5247	miedo	Me puse a conseguir un ascenso en el trabajo_comma_ y debería saber algo de cualquier manera para mañana.
5248	miedo	Lamento tu mala suerte. ¡Me alegro de que salgas de ese lugar!
5250	miedo	Oh, Dios mío, coma, eso suena aterrador.
5251	miedo	Odio estar en público solo, me pone súper nervioso y me pongo rojo brillante.
5252	miedo	Sí, no sé qué habría hecho si lo hubiera hecho.
5253	miedo	Lamento oír eso, espero que tu perro mejore.
5254	miedo	¡Son muy divertidos! Debo admitir que aunque_comma_ estaba bastante nervioso cuando la policía apareció para cerrarla.
5255	miedo	No, me sentía como si estuvieran encima de mí el resto de la noche.
5256	miedo	En realidad_comma_ no es great_comma_ si usted lee lo que dije. ¿Cómo usted es mi amigo si usted ni siquiera lee lo que digo? Tal vez lo recogeré el próximo año.
5257	miedo	Eso suena más raro que lo que yo también uso. Esperemos que nada paranormal esté pasando.
5260	miedo	El cáncer de mi padre empeora día a día.
5265	miedo	Mañana empezaré mi nuevo trabajo enseñando a los niños. ¡Realmente espero que vaya bien!
5266	miedo	Anoche, como a medianoche, la luz se cortó por completo en mi calle.
5267	miedo	Antes de apestar al hablar con las chicas... ahora estoy recibiendo números a la izquierda y a la derecha
5268	miedo	Sí, situaciones como esa pueden ser realmente alarmantes.
5271	miedo	Nuestro baño se obstruyó y tuvimos que llamar a un fontanero para que viniera a arreglarlo.
5273	miedo	¡Oh, no, yo he estado allí! ¡Espero que todo vaya bien!
5274	miedo	Oh wow_comma_ ¿cuánto tiempo ha pasado desde que te ascendieron por última vez?
5276	miedo	Apuesto a que fue muy emocionante, nunca he estado fuera del país.
5277	miedo	Fuimos a ver a The Meg ayer - horrible nombre para esta película por cierto.
5278	miedo	No lo sé, mi gerente parecía un poco enfadado.
5279	miedo	¿Pensaste que un oso te iba a comer?
5280	miedo	estoy nervioso por la nueva semana para empezar
5281	miedo	¡Bueno, también podrías intentar rezar!
5283	miedo	Sí, tienes razón, mejor tomar las cosas con calma y averiguar de qué se trata primero.
5284	miedo	No es tan malo, seguro que harás nuevos amigos y todo estará bien.
5285	miedo	Oh eso es todo el camino en el frío y húmedo salvaje! ¿Tienes o vas a pensar en conseguir perros trineo?
5286	miedo	Voy a tener que comprobar fuera_comma_ gracias por el rec! He estado pensando en añadir más cosas a mi lista de "debe ver".
5287	miedo	Si_comma_ Llamé a SWAT también para estar seguro
5288	miedo	Estoy muy ansioso este fin de semana como alguien con quien estaba tratando de arreglar una relación está actuando de nuevo.
5289	miedo	¡Podría ser! A veces lo que imagino que es es peor que lo que es en realidad.
5290	miedo	De acuerdo, estaba tan asustada de que pudiéramos haber sido los que estaban en un ataúd esa noche.
5291	miedo	Estoy tan nervioso... mi estómago está en nudos.
5292	miedo	¡Seré honesto y diré que no valdría la pena para mí! ¿Qué es un extra de 40 mil si nunca estás en el trabajo para disfrutarlo?
5293	miedo	Sí, eso da miedo. ¡Estoy seguro de que hará grandes cosas!
5295	miedo	Era demasiado joven para jugar ese juego cuando salió, pero mi padrastro tuvo el primero.
5297	miedo	Bueno, la resonancia magnética fue clara pero mi madre tiene esclerosis múltiple y se puede diagnosticar con una resonancia magnética - por lo que fue un poco nervioso, por decir lo menos.
5299	miedo	Yo también. Espero que no esté herido en alguna parte.
5300	miedo	Ni siquiera me gusta cuando está demasiado oscuro por dentro o por fuera.
5302	miedo	¡Estoy realmente nervioso por el trabajo mañana! Se supone que debo presentarme en una reunión frente a la alta dirección y sentirme incómodo.
5303	miedo	Tengo que ir al jurado a finales de esta semana.
5305	miedo	Oh-comma- eso es nervioso. Tienes que estar en guardia. ¿Se comportaron?
5306	miedo	Me imagino so_comma_ especialmente cuando no tienes idea de qué esperar
5308	miedo	¿Encontraron los médicos cuál era el problema con su corazón?
5309	miedo	Si fuera tan fácil, tenía varias firmas.
5311	miedo	Estuve atrapado en una cueva con mis compañeros durante 15 días.
5312	miedo	Entiendo totalmente. La vida a veces puede parecer abrumadora. He aprendido a stop_comma_ tomar una respiración profunda_comma_ y hacer una cosa a la vez.
5314	miedo	Llegué a casa del trabajo anoche y mi padrastro me asustó.
5315	miedo	Wow_comma_ eso es horrible_comma_ Espero que se calmó después y se disculpó con todos
5316	miedo	Sé que no debería asustar a este joven de la muerte, pero lo estoy.
5318	miedo	Bien, estoy nervioso por eso, pero también lo espero con ansias.
5319	miedo	Wow_comma_ eso es increíble! Estoy locamente celoso! Creo que es bastante normal tener miedo de eso sin embargo. Después de all_comma_ no sería tan divertido si no te aterrorizara_comma_ ¿verdad?
5320	miedo	Hasta ahora, buena-coma- sólo tratando de mantener la calma. Buenas conversaciones están ayudando.
5325	miedo	Los vuelos son convenientes sin embargo. Definitivamente más rápido que conducir en alguna parte
5327	miedo	¿Te ha pasado algo malo este lunes? ¿O fue algo lento? Esperemos que las cosas se levanten para ti.
5328	miedo	Mi trabajo, puede que no salga bien, me perdí mucho trabajo últimamente.
5329	miedo	Creo que tu padre estará más preocupado por que te lastimen que por regañarte.
5330	miedo	Creo que voy a perder mi dentadura. Tengo miedo.
5331	miedo	Esperar para ver si me graduaría era bastante desconcertante.
5332	miedo	Esperé dos semanas para mis notas finales, me tomó una eternidad conseguirlas, no pude soportarlo.
5335	miedo	Apuesto a que sí. Sólo he tenido una experiencia escalofriante - que fue en una casa vieja en Virginia Occidental. ¡Tengo mucho cuidado de evitar esos lugares en estos días!
5336	miedo	Sí, se tomó un año de descanso entre la universidad y la escuela secundaria, así que estoy acostumbrada a tenerla cerca. ¡Estoy ansiosa!
5337	miedo	Entiendo. ¿Te metiste en problemas?
5338	miedo	Pero mi consejo para ti es que no cuentes con ellos demasiado, ya que tienen pocas posibilidades astronómicamente de ganar nada en absoluto.
5339	miedo	Siempre tuve miedo de irme a dormir de niño.
5340	miedo	Tengo un pariente lejano que ha estado abusando de su dog_comma y tengo que rescatarlo de su propiedad.
5341	miedo	Estoy tan contenta de que pienses eso.
5344	miedo	Estaba en la playa y una gaviota se deslizó hacia mí.
5345	miedo	Vaya, eso da miedo. ¿Habéis hecho algo o os habéis mantenido alejados?
5346	miedo	Tengo mi examen físico anual que viene. No he estado comiendo bien y me preocupa que el médico me regañe.
5347	miedo	El coche estaba muy dañado_comma_i viró fuera de la carretera y golpeó un tronco de árbol. siguiente cosa es el seguimiento del seguro.
5348	miedo	OK_comma_ calmar_comma_ respirar profundo y relajarse
5349	miedo	Aww_comma_ crecen tan rápido!! ¿Cómo lo hizo?
5350	miedo	Lo entiendo por completo. ¿Tenías que hacer algo de trabajo?
5352	miedo	¿Te despertó? Habría estado tan asustada.
5353	miedo	Gracias. Voy a hacer mi mejor esfuerzo. Tal vez voy a hacer un poco de yoga hacer ayudar a aliviar esta ansiedad!
5354	miedo	Yeah_comma_ exactly_comma_ Estoy nervioso pero al mismo tiempo me gusta la idea de un cambio!
5355	miedo	Estoy seguro de que estás en forma de punta superior.
5356	miedo	Pensé que había visto a un intruso en mi habitación la semana pasada. ¡Gritaba!
5357	miedo	Lo sé. Perdí mi trabajo debido a la automatización en la compañía.
5359	miedo	Yo diría que eres una persona aventurera. Me_comma_ Estoy más relajado y tranquilo. ¡Gracias a ti y diviértete!
5360	miedo	Sí, fue muy divertido, no quería que terminara.
5361	miedo	Yes_comma_ Yo podía entender cómo podría ser muy temeroso. Es bastante aterrador ser despertado de esa manera también.
5362	miedo	En realidad no tengo amigos, ¿puedes creerlo?
5363	miedo	Hace unos meses_comma_ un buen amigo mío que miro a intento de suicidio.
5364	miedo	Sé que estás asustado_comma_ pero esta fue una elección que hiciste_comma_ ahora tienes que lidiar con las consecuencias.
5365	miedo	Gracias! No es algo que hago muy a menudo tan sí_comma_ que estaba bastante ansioso por ello.
5367	miedo	Es un gran ejercicio. ¿Eres fan de los deportes?
5368	miedo	Oh tu derecha_comma_ Tengo un niño de casi 3 años y no sabría cómo explicarlo también! Eso es tan difícil a veces porque no sabes qué decir!
5369	miedo	Mi marido fue a la cárcel y yo no sabía lo que iba a pasar o cómo lo sacaría.
5370	miedo	¡Oh, no! ¡Ese es uno de mis mayores miedos! ¿Qué hiciste?
5371	miedo	Un hombre me golpeó en el metro la semana pasada. Ahora estoy aterrorizado de salir de mi casa.
5372	miedo	Estoy teniendo algunos problemas de salud y estoy preocupado así que voy a hacerme la prueba.
5373	miedo	El conflicto familiar siempre es difícil. Tal vez no es necesario tomar partido y tratar de trabajar por la paz.
5374	miedo	He estado haciendo eso_comma_ y haciendo comida orgánica_comma_ Estoy abajo a no mucho lol
5375	miedo	Oh, en serio, apuesto a que yo también lo estaría.
5377	miedo	Estaba en un accidente de coche tan aterrador.
5378	miedo	Awww bien que no sea el ataque al corazón dando sonidos como un lindo gato
5379	miedo	la tasa de crimen donde vivo está aumentando_comma_ su horrible pensar en
5380	miedo	Oh geez_comma_ mantenerse a salvo! Tornadoes son una de esas cosas raras para mí. Me asustan, pero antes de que ocurra y su lluvia todavía fuera me encanta salir a ver lo que está pasando.
5381	miedo	Terminó yendo muy bien, pero estaba muy nervioso por ello de antemano.
5383	miedo	Mi perro tiene que quedarse en la guardería para perros por un par de días para que pueda ir a una boda. Tengo miedo de que ella va a pensar que la voy a dejar allí y nunca volver y no quiero que se sienta de esa manera.
5384	miedo	Yo también, siempre me preocupa vomitar.
5385	miedo	¡Le gustas! Si ella pregunta/habla sobre ti, entonces tú también tienes una mejor oportunidad.
5386	miedo	¿Tienes un plan para el fin del mundo?
5390	miedo	La semana pasada alguien irrumpió en mi casa y nos robó. ¡Ahora tengo miedo de vivir aquí!
5392	miedo	Estaba en medio de una larga distancia move_comma_ y de alguna manera extraviado mi registro de conductores y seguro de coche!!!
5393	miedo	Bueno, buena suerte_comma_ es una vida dura.
5394	miedo	Por favor, describa lo que le asustó acerca de las cuevas.
5395	miedo	Eso es bueno. ¿Los relojes se han reiniciado?
5397	miedo	Estaba súper nervioso por el día de hoy como un miembro de la semi familia ha estado actuando y no quería que arruinaran el día de nadie.
5398	miedo	Tengo que ir mañana a que me arranquen el diente y me muero de miedo. ¡Odio al dentista!
5399	miedo	Lo vi en la tele, parece una locura, espero visitar Cedar Point algún día.
5400	miedo	Me encantaría ir en una montaña mucho más grande que la que camino, pero podría ser más aterrador de lo que imagino.
5401	miedo	Bien por ti por ser agresivo y oportunista, tal vez encontraron que era el factor motivador para darte el trabajo, espero que haya sido bueno hasta ahora.
5402	miedo	Sí, la lucha es real, tal vez tenga que pedir un préstamo.
5403	miedo	Lo siento mucho. ¿Cuál es el problema?
5404	miedo	Lo es, pero sé que el trabajo duro dará sus frutos al final.
5405	miedo	Me siento un poco asustada por el fin de semana.
5406	miedo	A veces siento que tengo tantas cosas que me siento abrumado y abrumado por la ansiedad que hace que sea difícil estar enfocado en todo.
5407	miedo	¡Bien por ti! Apuesto a que lo harás increíble. ¡La mejor de las suertes!
5408	miedo	Felicitaciones y estoy seguro de que lo harás bien. ¿Crees que te gustará hacerlo?
5410	miedo	Caminó muy rápido hacia mí agarró mi bolso y exigió mis llaves.
5411	miedo	Esta noche estalló un fuerte boom que me asustó hasta la muerte.
5414	miedo	Debería ser examinado por un médico, lo mejor es comprobar estas cosas, creo.
5415	miedo	Ya veo, quizá sólo lo mencionaría si ella quiere discutirlo, es una posición difícil de estar.
5416	miedo	¿Crees que lo hiciste bien de todos modos?
5417	miedo	Eso apesta. ¿Sabes qué causó el corte?
5418	miedo	Pon una trampa, o tal vez sólo una cámara.
5419	miedo	Creo que los perros pueden entender lo que les dices_comma_ que entienden si decimos trato o paseo después de todo lol. Tal vez usted podría enviar una pequeña manta que huele como usted o una vieja camiseta que has llevado a la cama. Eso puede ayudarla a sentirse más cómoda!
5420	miedo	Sí, lo he intentado unas cuantas veces. Sugiere algunas cosas muy interesantes también.
5627	tristeza	Hola, amigo. Estoy muy molesto ahora mismo.
5421	miedo	Yes_comma_ well_comma_ fue sólo una de esas cosas que sé_comma_, pero todavía era muy cansado y puede llegar a usted después de esa unidad.
5424	miedo	Sí, pero también me estoy poniendo nervioso por conocer a mi nueva clase.
5426	miedo	No podía ver armas, así que no lo sabía, pero estaba seguro de que ser atrapado no habría sido algo bueno.
5427	miedo	Ese es el plan. Es realmente aterrador ir a través de todos estos problemas de salud.
5430	miedo	Algunas veces en la noche_comma_ Puedo escuchar algunos gritos "AHHHHHH"_comma_ "HEE HEE".
5431	miedo	Si tienes que irte, ten mucho cuidado en el camino.
5433	miedo	Fui a uno y pateé a un fantasma porque trató de agarrarme jaja
5435	miedo	Espero que la policía se encargara de eso.
5436	miedo	Nunca antes había estado en esa situación.
5437	miedo	Es para un Samsung TV de 75 pulgadas. Lo quiero tanto.
5438	miedo	Sí, nos reímos mucho, pero te juro que estaba muy asustada.
5439	miedo	¿Siempre has tenido miedo de las alturas?
5440	miedo	Miré por la puerta trasera y creo que son los alienígenas demasiado asustados para ir a mirar.
5441	miedo	He oído que la gente que vivía aquí antes puede haber muerto en el hogar.
5442	miedo	Tío, coge tu cámara que podrías haber encontrado a Nessy.
5444	miedo	Los niños van a ver a mis hermanas el fin de semana.
5445	miedo	Todo estaba en el extremo_comma_ pero al principio no tanto.
5446	miedo	Oh no, siento lo de esa coma ¿tienes alguna familia que pueda ayudar?
5447	miedo	Odio cuando la gente me hace esperar sin razón.
5448	miedo	Tengo una gran prueba para mi clase de psicología.
5449	miedo	Otro disparo probablemente. A veces es difícil de decir- que no se les permite legalmente hacer fuegos artificiales aquí excepto en el día de ... pero hacen la bomba uno a veces : / Da miedo como a menudo son disparos ... Estoy en el gueto.
5450	miedo	No puedo esperar a reunirme con mi familia. La ansiedad de esto me está matando.
5451	miedo	No lo sé, pero me preocupaba que fuera una viuda negra.
5452	miedo	Nunca lo he visto. ¿Es tan aterrador?
5453	miedo	¡Claro! Si nunca lo has montado, entonces deberías hacerlo.
5454	miedo	Estaba esperando los resultados de la prueba de embarazo del médico.
5455	miedo	Estoy nervioso porque me van a operar mañana.
5456	miedo	Despidieron a 3 personas en el trabajo ayer, aún no lo han mencionado.
5457	miedo	Será difícil ahora que sé que_comma_ pero voy a intentar. Al menos me empujará a hacer mi trabajo más impresionante. Espero. Es intimidante así que estoy tratando de no pensar demasiado.
5458	miedo	¡Estoy seguro de que lo harás bien si practicas lo suficiente!
5459	miedo	Oh_comma_ es una locura lo que algunas personas intentarán. Pero_comma_ a veces un argumento puede ser muy interesante de ver!
5460	miedo	Estaba nervioso esta mañana conduciendo, estaba lloviendo fuerte.
5461	miedo	Terminó siendo un mapache hurgando en nuestra basura, pero en el momento en que pensamos que era alguien tratando de entrar.
5462	miedo	Entiendo totalmente que puede ser aterrador si no te gustan todos los ruidos desconocidos.
5463	miedo	Creo que relajarse es muy importante.
5464	miedo	¡Volví a la universidad! Fue un poco aterrador_comma_ estar en clase con niños que se acaban de graduar.
5467	miedo	Llamaré a mi amigo genio de las matemáticas para ver si puede ayudarme.
5468	miedo	Odio hacer grandes presentaciones y ser el centro de atención.
5469	miedo	Anoche tuve miedo de volver a casa.
5470	miedo	¡Estoy tan contenta de saber que fue una buena noticia!
5472	miedo	No, no, no, no, no, no, no, no, no, no, no, no, no, no, no, no, no, no, no, no, no, no, no, no, no, no, no, no, no, no, no, no, no, no, no, no, no, no, no, no, no, no, no, no, no, no, no, no, no, no, no, no, no, no, no, no, no, no, no, no, no, no, no, no, no, no, no, no, no, no...
5473	miedo	Estoy nervioso por ella porque es el comienzo de su primer año y tiene todas las clases de Honores.
5474	miedo	Acabo de ver el testimonio ante el Congreso hoy.
5475	miedo	Oh veo_comma_ ¿la gente te molesta por dinero a menudo?
5477	miedo	Oh no_comma_ permanecer en el interior de seguro!
5478	miedo	No es tan difícil de liar a los perros y con el bebé también... no puedo imaginarlo.
5481	miedo	Fue un correo electrónico personal sobre algunas cosas difíciles de la vida. Lo hacen mejor si email versus cara a cara. Estoy muy ansioso por la respuesta, ya que tienen un temperamento.
5482	miedo	Siento que haya sido tan estresante.
5483	miedo	Hi_comma_ ¡Iba a explorar con mis compañeros_comma_ y me quedé atrapado en una cueva!
5484	miedo	Sí, estoy esperando lo mejor, pero tratando de prepararme para nada.
5486	miedo	Tuve que dar una presentación en frente de toda mi clase de la universidad el semestre pasado. Odio presentar cosas.
5487	miedo	Debido a la declaración del presidente de la guerra tarif Trump al mundo.
5488	miedo	Sí, sí, salí de ella, pero mi vida sin duda brilló ante mis ojos.
5489	miedo	Sí, tendrás que enseñármelo alguna vez.
5491	miedo	La verdad sea dicha_comma_ Tengo bastante miedo de las serpientes en estos días.
5492	miedo	Estaba de viaje y me quedé dormida mientras conducía.
5494	miedo	Yo estaba muy nervioso hasta que bajó del autobús.
5496	miedo	Me avergüenzo tanto de mí mismo. Cometí un gran error en un proyecto de trabajo.
5497	miedo	Tal vez debería superar mi miedo y finalmente montar uno.
5499	miedo	¡Estoy tan nerviosa porque no estoy segura! Espero que todo mi estudio valga la pena.
5502	miedo	Estoy exactamente en el mismo barco, todavía estoy buscando un nuevo trabajo, es duro, pero mantente positivo, puede que no suceda.
5503	miedo	Eso suena aterrador, yo tampoco querría quedarme sola, eso estuvo bien que ustedes la aceptaran.
5504	miedo	Oh wow_comma_ esa es una película bastante aterradora. Yo también querría compañía mientras la veo.
5505	miedo	No estaba seguro de ir al médico hoy.
5506	miedo	una vez que estaba en un barco y me quedé varado en ver.
5507	miedo	Soy infeliz porque no hay nada que pueda hacer para ayudar.
5508	miedo	Vaya, eso es mucho para asimilar. Consíguete un bozal.
5510	miedo	Estoy entrenando en el sueño a mi niño pequeño que nunca antes había dormido en su cuna. Está llorando y me hace sentir tan mal.
5513	miedo	Estoy seguro de que te sientes muy aliviado ahora.
5514	miedo	Espero que sí. Normalmente lo hago mejor de lo que espero a_comma_, pero eso todavía no lo hace menos aterrador.
5516	miedo	Me siento tan preocupado por esto que es imposible quedarse por 15 días.
5517	miedo	Oh no_comma_ que es horrible. Tal vez usted puede encontrar algo más para darle para su cumpleaños, pero decirle que tienes otro regalo que llegará un poco más tarde.
5518	miedo	Hahaha_comma_ yo también definitivamente
5519	miedo	Eso es horrible, pero más seguro que lo siento. ¿Cómo fueron las cosas cuando volviste?
5520	miedo	Siento que he estado embarazada para siempre.
5521	miedo	Sí, habría estado en el mismo barco. ¿Dormiste en el sofá después de eso?
5522	miedo	Hay un tipo espeluznante que viene al trabajo que no deja de molestarme. Escribe cartas locas_comma_ y sigue llamando al teléfono "sólo para charlar" conmigo.
5523	miedo	Estaba conduciendo y empezó a llover tan fuerte que no podía ver nada delante de mí.
5524	miedo	Siempre y cuando hayas hecho tu mejor-coma- digo que no te arrepientas. Has aprovechado al máximo una mala situación.
5525	miedo	Ella ha tenido otros problemas de salud en el pasado_comma_ así que tal vez están relacionados. De cualquier manera_comma_ ella es un worrier_comma_ así que ahora ella está sin parar de caminar y buscar cosas en línea. Es todo lo que puedo hacer para ayudarla incluso a conseguir unas pocas horas de sueño.
5526	miedo	Es fácil ser intimidado por chicas guapas.
5527	miedo	Sí, es tan agradable disfrutar de su tiempo libre sin esperar a que llegue la nota.
5528	miedo	Acabo de ir a una prueba para saber si estoy embarazada o he cogido una enfermedad de la mala experiencia.
5529	miedo	Estaré mucho más feliz una vez que haya terminado.
5530	tristeza	Esperemos que la tecnología médica alcance lo que necesita para él.
5532	tristeza	Sí. Hay un agujero en mi vida ahora mismo.
5533	tristeza	En realidad dejó de burlarse de mí porque era un alienígena.
5534	tristeza	Siento que te sintieras así. ¿Está mejor ahora?
5535	tristeza	Recuerdo que también luché con eso cuando hice mi prueba.
5536	tristeza	Eso suena terrible, pero espero que ya no sufra más.
5538	tristeza	Sin embargo, hahahaha gracioso. ¿Tenía algo que ver con eso?
5539	tristeza	He oído a mucha gente decir que debe ser muy bueno. ¿En qué equipo preferirías verlo?
5540	tristeza	Es el momento perfecto para ir a verlos entonces
5542	tristeza	No me lo puedo imaginar, me cuesta mucho sentarme durante muchas horas. ¿Qué miras tú también?
5543	tristeza	Sí, eso apesta que estén separados ahora. Me encantaría hacer un viaje de montaña como ese.
5544	tristeza	sí exactly_comma_ en países extranjeros que a veces tienen vacaciones obligatorias!
5546	tristeza	Espero que estén en buenas manos. ¿Estás bien?
5548	tristeza	Era mi abuelo favorito y realmente lo extraño.
5549	tristeza	Les pregunté sobre eso. Dijeron que volvería más tarde... así que no está tan mal.
5551	tristeza	Alguien atropelló a mi perro el otro día y luego huyó.
5553	tristeza	Mi marido está fuera de la ciudad por trabajo.
5554	tristeza	Hombre_comma_ Definitivamente tengo que ir allí. Suena como un gran lugar para hacer turismo.
5556	tristeza	Eso no es bueno. No creo que la iguana pueda vivir en la naturaleza.
5557	tristeza	Si_comma_ Comencé a trabajar este mes_comma_ Estoy dedicado a al menos perder 20 libras!
5558	tristeza	¿Qué quieres decir? ¿Te quedaste atascado en alguna parte?
5559	tristeza	Nos llevamos muy bien y siempre estuvo feliz de verme.
5560	tristeza	Eso suena duro :-( ¿Él vuelve pronto?
5561	tristeza	Sí, definitivamente. Mis pensamientos están contigo. Espero que aún le queden muchos años.
5562	tristeza	Me encanta Pokémon, el primero que toqué fue Pokémon Blue.
5565	tristeza	Recientemente fui rechazado por una persona que disfruté. No siempre puedes conseguir lo que quieres.
5566	tristeza	Crecen rápido, pero piensa en todas las cosas nuevas que aprenderá y en los amigos que hará. ¡Será capaz de contarte todo cuando llegue a casa!
5567	tristeza	Eso es bueno que usted está manteniendo sus opciones abiertas y aún mejor que se desafió a sí mismo a dejar la comodidad y viajar.
5569	tristeza	Dios mío, lo siento mucho por tu familia.
5570	tristeza	Estaba distraído por el sonido del agua corriente.
5571	tristeza	Solía tener el mismo problema. Siempre oía un montón de ruidos espeluznantes después de que todos se fueran.
5572	tristeza	Mi marido dejó el trabajo antes que el otro para venir a buscarme después de que mi coche se averió. ¡Lo aprecié tanto!
5573	tristeza	Eso será triste. ¿Vas a volver a ir antes de eso?
5574	tristeza	Estoy triste porque mis padres no asistieron a mi cumpleaños.
5575	tristeza	Estoy un poco confundido. ¿Fue una transferencia del trabajo o qué?
5576	tristeza	¡Todo el mundo necesita alguna manera de mantenerlos en marcha!
5577	tristeza	Eso es true_comma_ pero conocerás gente nueva y aprenderás mucho!
5580	tristeza	Odio llegar tarde, pero tengo que conseguir los papeles.
5582	tristeza	Esperemos_comma_ pero la peor parte es que no hay nada que hacer el fin de semana con todo el mundo fuera.
5585	tristeza	Me entristece que mis amigos no me visiten.
5586	tristeza	El perro estuvo allí con mi a lo largo de mi vida. Me vio a través de novios y amigos.
5587	tristeza	Usted necesita hacer un poco de prosmection y usted encontrará la tasa de interés que desea.
5588	tristeza	A veces no tengo a nadie con quien hablar.
5589	tristeza	Apuesto a que apreció eso al menos.
5590	tristeza	Me he mudado casi media docena de veces en mi vida antes_comma_ así que lo entiendo completamente.
5591	tristeza	Tal vez deberías tomarte un tiempo para reflexionar sobre su vida.
5592	tristeza	Mi amigo murió en un accidente de coche recientemente.
5594	tristeza	La falta de sueño me entristece el alma.
5595	tristeza	Sólo tienes una madre coma que deberías amarla, pase lo que pase.
5596	tristeza	Sí, pero espero que se vaya pronto.
5597	tristeza	Estoy bastante triste, pero tengo que creer que es el movimiento correcto para nuestra familia.
5599	tristeza	Lo entiendo, todo está bien en sus puertas.
5600	tristeza	Sé lo que quieres decir. ¡Yo también he hecho cosas así!
5602	tristeza	Eso apesta. ¿Consiguió un mejor trabajo?
5603	tristeza	Sé que puede ser difícil. ¿Cuánto hace que no sales con alguien?
5605	tristeza	Dios mío, lo siento, eso puede ser muy duro.
5606	tristeza	Es difícil tomar esta decisión... lo siento... ¿Cómo se llama tu mascota?
5607	tristeza	Oh no. Lo siento mucho. Eso es tan difícil. Mis hijas gato fue atropellado como una semana después de que lo tuvimos. :( ¿Cuál era el nombre de su perro?
5608	tristeza	y todo lo que la liberación que dicen es innovador wile otros teléfonos tenían las mismas características para los eyares
5609	tristeza	Puede que tengas más de lo que sabes, pero a veces conocer gente nueva te dará el nuevo comienzo que necesitas.
5610	tristeza	Ahora eso es más deprimente _comma_ animar que finalmente encontrar mejores amigos
5612	tristeza	Eso apesta a coma nada que puedas hacer.
5613	tristeza	Eso puede ser vergonzoso. ¿Estás bien?
5615	tristeza	Nunca una buena cosa_comma_ ¿tenía una buena razón o pedía reprogramar?
5616	tristeza	Ya que la mayoría de mi familia está muerta o vive unos pocos estados away_comma_ suelo pasar Acción de Gracias solo. A veces apesta.
5619	tristeza	Tenemos_comma_ Lo superé_comma_ pero en ese momento era doloroso
5620	tristeza	Desafortunadamente tenía mi camisa arropada y yo estaba usando vaqueros delgados así que todo el mundo se dio cuenta de que simplemente no me lo dijeron. Yo estaba usando mis ropa interior de superman también, así que era extra notable... humillante.
5621	tristeza	Siempre soy el hombre y lo repito como un mantra. Cuando alguien trata de bajarme, simplemente me endureco y recuerdo que probablemente soy más inteligente y duro que ellos. Porque soy un M*****N BAWSS
5622	tristeza	¡Seguro! Realmente le hace mucho a tu espíritu e incluso te cambia..No es divertido
5623	tristeza	No soy un creyente en sesiones de terapia. Tienen efectos temporales pero cuestan mucho. La única solución es entrar en relación. Espero encontrar que alguien especial
5624	tristeza	Ah_comma_ He oído que son brutales con los asesinatos en ese programa
5625	tristeza	Bueno, estoy seguro de que ambos tienen sus propias habilidades únicas... ¿qué dirías que son 3 cosas que haces bien?
5628	tristeza	Eso no es bueno. ¿Cuál parece ser la causa?
5629	tristeza	¡Estoy asombrado de cuántas personas vinieron al desfile considerando la lluvia!
5631	tristeza	Espero que hayas tenido un coche, también espero que tengas mejores amigos.
5633	tristeza	Estoy seguro de que está en un lugar mejor.
5634	tristeza	Yo también los vamos a llamar hoy. Hemos perdido un perro también.
5635	tristeza	Soy nuevo en el cultivo de plátanos y por lo que entiendo que pueden ser muy sensibles a la sobre-regar. Lo estaba haciendo muy bien antes de hoy. Posiblemente también el viento.
5637	tristeza	Estoy seguro de que lo pasaste bien. ¿Vas a conseguir otro perro?
5638	tristeza	Lo he pasado con otros. ¡Es aterrador!
5639	tristeza	Tal vez puedas reemplazarlo pronto. ¿Qué pasó con él?
5641	tristeza	Mi compañero está fuera recibiendo tratamiento y terapia y es difícil.
5642	tristeza	Eso me hace sentir mal, así que estoy seguro de que estabas enfermo. ¡Espero que de alguna manera lo inventes!
5643	tristeza	Sí... no estoy segura de qué hacer yo sola en esa casa grande nuestra.
5644	tristeza	Estaba tan molesta cuando Michael Jackson murió.
5645	tristeza	No puedo esperar hasta que regresen.
5646	tristeza	Esa es una buena perspectiva para tener. ¡Un poco de oportunidad es mejor que ninguna oportunidad!
5647	tristeza	Eso no es algo bueno de lo que oír hablar.
5650	tristeza	Organicé un evento para jugar al fútbol de bandera. 2 chicos no aparecieron a pesar de que ellos rsvp'ed. Yo estaba bastante irritado.
5651	tristeza	Así que estaba conduciendo por el camino el otro día y pasé ese tramo de camino que tiene todos esos árboles de mimosa. Estaban en flor y el hombre hizo despertar algunas emociones.
5653	tristeza	Es lo mismo para mí, pero es porque nos mudamos hace poco y aún no conozco a nadie fuera del trabajo.
5654	tristeza	Pronto recordarás todo el desastre que hizo o la comida que comió y estar un poco contento :-)
5655	tristeza	Ella es . Ella puede ser capaz de manejarlo por su cuenta. Gracias por la información
5656	tristeza	He vivido solo durante los últimos 10 años algún día creo que debería conseguir un perro.
5657	tristeza	El otro día tuve un profundo anhelo por Chik-Fil-A.
5658	tristeza	Debe haber estado solo. ¿Ha mejorado su situación desde entonces?
5660	tristeza	Bueno, no puedo relacionarme hasta cierto punto. Mi padre falleció 2 años inesperadamente. No fue por cáncer y en realidad nunca pensamos que iba a morir ese día cuando fue al hospital. ¡Pero es muy difícil perder a los seres queridos!
5661	tristeza	¿Qué tan cerca perdiste? Apuesto a que en el próximo competition_comma_ limpiarás el suelo con ellos.
5663	tristeza	Él parece mejor ahora PHEW! Lol! Odio cuando otras emociones controlan su día :(
5664	tristeza	Si no es demasiado, la familia es importante.
5665	tristeza	El otro día mi hija recibió su cuarta vacuna DTAP y tuvo una mala reacción a ella.
5666	tristeza	Cuando era más joven, mi abuela falleció, estaba tan molesta.
5668	tristeza	Un día mi hija se bajó del autobús y estaba llorando. Un niño mayor intencionalmente la tropezó mientras bajaba del autobús y se lastimó. ¡Esto me enojó mucho!
5669	tristeza	Apuesto a que yo también lo estaría.
5671	tristeza	Llevo semanas yendo a una nueva escuela y todavía no conozco a nadie.
5673	tristeza	Bueno, eso es muy conveniente. ¿Fue delicioso?
5674	tristeza	Esto fue un tiempo back_comma_ pero planeé un viaje en bicicleta que se fue a través de varios estados. Aunque tenía un amigo que viene conmigo originalmente_comma_ terminó rescatando y fui solo.
5676	tristeza	Vivo muy lejos de mi familia y los extraño mucho. A veces me siento tan solo.
5677	tristeza	Yes_comma_ parecía que el error fuera_comma_ no seguro
5678	tristeza	Ayer mi hermana se fue para volver a su estado.
5679	tristeza	¡Me siento tan sola! Mi marido acaba de irse para un viaje de chicos.
5682	tristeza	Espero que encuentres uno pronto. Si no eres más que bienvenido a venir a trabajar a mi maquiladora en Siberia.
5683	tristeza	Había olvidado comenzar la cena_comma_ aunque mi marido me lo ha pedido mientras estaba en el trabajo_comma_ y así cuando llegó a casa no teníamos comida_comma_ y me sentí mal.
5684	tristeza	Lo que me entristece es el hambre en el mundo. No soporto que la gente sufra.
5685	tristeza	Así que me acabo de mudar a una nueva ciudad y todavía no he hecho amigos aquí. Realmente echo de menos a mis amigos y familiares en casa.
5686	tristeza	Una vez que llegas a cierta edad tienes que trabajar bastante duro para conocer gente. Tal vez podrías unirte a una liga de softbol eso es lo que hice.
5687	tristeza	Estoy bastante triste de no haber podido ver a mi hermana cuando estaba en la ciudad.
5688	tristeza	Estaba muy triste y nostálgico ese día, e incluso ahora.
5689	tristeza	Sí, yo tampoco tengo la mejor suerte en los casinos.
5691	tristeza	Daba un paseo casual con mi viejo compañero de equipo por mi sala de trofeos y nos desviamos mirando mis múltiples anillos de campeonato de superbowl.
5692	tristeza	Así que perdí el anillo que mi mejor amigo me dio cuando se mudó del país.
5693	tristeza	Estoy seguro de que estará bien. ¿Compraste una buena marca?
5695	tristeza	No les gustaba el tipo con el que salía en ese momento.
5697	tristeza	Era una bendición que había dinero dentro.
5698	tristeza	Lo estoy pasando mal con alguien que sigue repitiendo los mismos errores.
5699	tristeza	Hoy he vuelto a casa con mis entradas para el premio mayor del estado.
5700	tristeza	Tuve que dejar a mi gato hace unos años. Ella era vieja y tenía insuficiencia renal.
5701	tristeza	Yo también_comma_ gracias_comma_ las cosas siempre mejoran
5703	tristeza	Espero que lo peor no le haya pasado a ellos que es tan triste.
5704	tristeza	Siento oír que perdí a mi abuela por cáncer que no lo hizo anny mejor sabiendo que iba a venir.
5705	tristeza	Fue un buen caramelo salado también.
5706	tristeza	Oh, Dios mío. ¿Has puesto por todas partes y revisado los refugios?
5707	tristeza	Planeé una fiesta de cumpleaños, pero no vino nadie.
5708	tristeza	¡Apuesto a que él odiaba perderlo también! El trabajo es bueno para las cuentas, pero interfiere mucho con la vida
5711	tristeza	¡Por suerte no me lastimé físicamente, pero mi ego sí! ¡Nadie se rió de ello hasta que después de_comma_ estaban más preocupados que cualquier cosa_comma_ en realidad eran muy agradables!
5713	tristeza	Eso es seguro_comma_ con el acoso en línea existente ahora también
5714	tristeza	¡Lo he estado haciendo por semanas!
5715	tristeza	Mi mamá me dijo el otro día que se enteraron de que mi abuela tiene Dementia_comma_ y está degradando bastante rápido.
5717	tristeza	Ese es un gran nombre. :) El nombre de mi gato era Midnight. Lo tenía parecía para siempre. ¿Cuánto tiempo tuviste el tuyo
5720	tristeza	Eso no suena divertido. ¿Qué hiciste para prepararte?
5721	tristeza	¡Pero hacen que tu vida sea tan agradable mientras están alrededor!
5722	tristeza	Registrate en algunos de estos sitios de citas.
5723	tristeza	Ya no son mis pequeños bebés y no lo estoy manejando bien.
5724	tristeza	¡Entonces eres muy empática! Odio ver a los animales sufrir también.
5726	tristeza	Siempre tengo esa sensación cuando no gano la lotería.
5727	tristeza	Yes_comma_ después del hecho. Estoy tan molesto que sucedió!
5728	tristeza	Sí_comma_ especialmente ya que imagino que es un costoso gasto mensual. Instalaría algunas torretas en su garaje.
5729	tristeza	Tenía el corazón roto cuando mi abuela falleció. Me duele mucho.
5731	tristeza	Tal vez puedas llevarlo a un taller de reparación.
5732	tristeza	Oh, hombre, coma, lo siento, amigo, espero que te enfrentes.
5733	tristeza	Eso suena difícil. ¿Intentaste hablar con la gente de tu vecindario?
5734	tristeza	¡Oh, no, lo siento mucho! Apuesto a que eso debe haber sido aterrador también.
5735	tristeza	Las películas pueden ser emocionales_comma_ ¿recuerdas la película?
5736	tristeza	Me siento muy triste y me emocionó escuchar que el perro de mi amigo falleció.
5737	tristeza	Me entristezco cuando pienso en mis padres.
5738	tristeza	Gracias, es difícil todo el tiempo, pero el aniversario siempre lo trae todo de vuelta, me hace sentir muy triste.
5739	tristeza	que le ayudará a conocer su posición en su relación
5740	tristeza	Ese es un hombre deprimente. ¿Quién crees que fue el perpetrador?
5741	tristeza	Bueno, sigue buscando y tal vez revisa los refugios de animales locales si no lo has hecho ya.
5742	tristeza	Es muy amable de su parte. ¿Vive lejos?
5743	tristeza	No tenía a nadie con quien ir durante la tarde y realmente quería ver la película.
5744	tristeza	Me hizo sentir horrible. Estaba triste por eso.
5745	tristeza	Tuve una emergencia en el trabajo. Soy médico y era una situación de vida y muerte : ( pero ahora me arrepiento porque podría haber asignado a alguien más y condujo a mi madre porque era su visita de la vida
5746	tristeza	Bueno, comma, realmente hice muchas tareas domésticas y sentí que perdimos el contacto.
5747	tristeza	El aniversario de la muerte de mi padre ha pasado hace poco, todavía me estoy adaptando a las cosas sin él.
5748	tristeza	Así que encontré un viejo anillo que me fue transmitido por mi abuela el otro día.
5749	tristeza	¿Puedes conseguir rosquillas en otro lugar?
5754	tristeza	Antes de conocer a mi novia y amigos, estaba muy sola, no era un momento divertido.
5756	tristeza	Eso es una gran noticia. ¿También has estado haciendo ejercicio?
5757	tristeza	Dios mío, eso es horrible. ¿Quién era?
5758	tristeza	Mi hija patineta bajó por la rampa el otro día.
5759	tristeza	Acabo de ver la película bastante deprimente.
5760	tristeza	Supongo que es mejor que acabe ahora que más tarde.
5761	tristeza	Mi hermana se casó en Laguna Niguel
5762	tristeza	Mi padre es un fan de los Vaqueros. ¡Echa de menos los días de Troy Aikman y Emmett Smith!
5763	tristeza	Eso es bueno para él, aún puedes visitarlo.
5764	tristeza	No soy demasiado buena, pero me mantengo fuerte para la familia.
5765	tristeza	¿Se ha quedado con otros parientes?
5766	tristeza	Me alegro de que se hayan encontrado.
5767	tristeza	Está bien, continúa_comma_ se borrará
5768	tristeza	Yo también_comma_ ella tiene problemas cardíacos desafortunadamente
5769	tristeza	El único consejo que tengo es que Dios siempre está allí, incluso cuando nadie más lo está.
5770	tristeza	Perder la compañía de un amigo realmente cambia tu rutina. Estoy seguro de que encontrarás otro amigo y no te sentirás solo.
5772	tristeza	¡Esto es absolutamente lo peor! ¡No es un hombre en mis ojos!
5774	tristeza	¡Estaba tan enojada que lancé una botella de agua!
5775	tristeza	Bien porque no es bueno para ti, te mereces algo mejor.
5776	tristeza	Eso es realmente mierda_comma_ creo que lo que te hace sentir de esa manera que usted debe tratar de averiguarlo y luchar contra él! Mereces ser feliz todo el tiempo.
5777	tristeza	Bueno, puede traer algo a casa, no te sientas mal.
5778	tristeza	Supongo que nadie hace_comma_ pero así es como va desafortunadamente
5779	tristeza	Lo hago por suerte_comma_ y una gran novia_comma_ así que las cosas funcionan al final
5780	tristeza	Siento que eso haya pasado también. Nunca pensé que estaría tan molesta por un perro.
5782	tristeza	Mi marido tuvo que salir de la ciudad por trabajo.
5783	tristeza	Toma alegría y orgullo en los recuerdos que tienes de él. Son películas personales de tu familia en tu mente. Cuídalos porque no todo el mundo los consigue con sus padres. Es bueno encontrar apoyo y asesoramiento también si lo necesitas. Cuídate.
5785	tristeza	¿De quién estás esperando una respuesta?
5787	tristeza	No, estaba molesto por eso y como que los ignoré.
5791	tristeza	Bueno ... usted podría poner una caja de algo que se veía bien y poner "no toque" y poner la tinta que explota en él- Entonces usted sabrá ;)
5792	tristeza	Me siento sola todo el tiempo, desearía tener compañeros de habitación.
5795	tristeza	¡Eso es lo que dicen, pero se siente lo contrario mientras logras cosas en la vida y realmente quieres compartirlas con tus padres!
5796	tristeza	Estaba tan decepcionado cuando no conseguí el último trabajo que solicité ..
5798	tristeza	Oh wow_comma_ eso no es bueno. Esperemos que tuvieras un buen seguro y que estés bien!
5799	tristeza	Con el tiempo te sentirás mejor de nuevo.
5800	tristeza	¡Eso es muy desafortunado! ¡Espero que las cosas se vuelvan para ti, amigo mío!
5801	tristeza	Aww_comma_ eso es triste. Amo a todos y cada uno de los animales_comma_ Lo siento
5802	tristeza	Estaba enferma, pero afortunadamente alguien la encontró y la rescató.
5803	tristeza	No... estoy seguro de que nunca... la gente está triste.
5804	tristeza	Si_comma_ inmediatamente. Pero mi suerte se agotó como una semana más tarde_comma_ porque entonces me multaron por exceso de velocidad en una trampa de velocidad cojo. Karma_comma_ supongo. Desde entonces he jugado bastante seguro y lo he usado como una lección de aprendizaje.
5805	tristeza	El verano ha sido duro, pero pelean mucho.
5806	tristeza	A veces sólo tienes que llegar a la gente. A menudo otras personas se sienten de la misma manera y ni siquiera se dan cuenta.
5807	tristeza	Bueno, lamento que no lo hayas disfrutado.
5809	tristeza	No he tenido una buena relación con mi madre desde hace unos años, así que no soy realmente "bienvenida".
5810	tristeza	Realmente lo fue! Trajo tantos recuerdos maravillosos y conmovedores.
5812	tristeza	Cada julio me siento de la misma manera en los basureros porque es el mes en que mi padre falleció.
5813	tristeza	Fue muy fuerte, creo que mucha gente murió.
5814	tristeza	Oh no, eso suena molesto. ¿Terminaste recibiendo ayuda?
5815	tristeza	Es difícil ver a mi perro envejecer y tener problemas para caminar ahora.
5816	tristeza	¿Alguna vez te has sentido triste por algo?
5817	tristeza	Eso es tan impresionante de escuchar. Gracias a los coches y todo una hora no es nada hoy en día. Especialmente cuando se puede poner reproductores de DVD portátiles allí para los niños!
5818	tristeza	Debes encontrar alegría en tu vida - algo que te apasiona
5819	tristeza	Me siento horrible, dejo ir a todos mis amigos y no sé cómo seguir adelante.
5820	tristeza	Tal vez tratar de salir a conciertos o clubes o eventos deportivos_comma_ en algún lugar se puede encontrar personas con intereses comunes
5822	tristeza	Sí, pero creo que voy a extrañarla y sentirme sola.
5824	tristeza	Si_comma_ Definitivamente no quiero volver a estar juntos sólo porque echo de menos tener a alguien, pero es definitivamente difícil. Estoy luchando para encontrar cosas que hacer o salir con amigos.
5825	tristeza	Eso no suena tan difícil de arreglar.
5826	tristeza	La vida no siempre resulta como esperas que sea.
5827	tristeza	¡Sé que habrá algo ahí! YouTube me ha enseñado más sobre la vida que mis padres. En 20 minutos sabrás cómo limpiar tu sofá y sacar el motor de tu coche.
5828	tristeza	gracias por su respuesta honesta _comma_ y lo he superado _comma_ sólo tomó unos meses
5829	tristeza	La vida es mucho más complicada ahora_comma_ pero yo diría que todavía tenemos una gran vida!
5830	tristeza	No es lo mismo sin ellos, los echo de menos.
5831	tristeza	He estado soltera por un tiempo. Echo de menos tener a un hombre por la casa.
5833	tristeza	No, ella murió. Estoy tan triste en este momento.
5835	tristeza	Lo siento mucho por la pérdida. Los buenos amigos son tan difíciles de conseguir
5836	tristeza	Cuando era adolescente me enamoré de mi mejor amiga.
5837	tristeza	Creo que podría ser sólo una etapa en la vida.
5839	tristeza	Sí, ya he pasado por muchas cosas tristes. ¿Y tú?
5840	tristeza	No he oído hablar de esa película. ¿Qué tiene de deprimente?
5842	tristeza	¿Qué tipos de programas de televisión te gusta ver?
5843	tristeza	Eso apesta. ¿Por qué te mudaste de California?
5844	tristeza	¿Hay alguna posibilidad de liberarnos de la soledad?
5846	tristeza	Me desperté muy temprano, todos los demás duermen.
5847	tristeza	Sí, la hemos tenido desde el principio, ya es mayor y ha sufrido de sida felina por un tiempo.
5849	tristeza	Todos con los que he trabajado en una cocina ya han leído "Cocina Confidencial"_comma_ o los he hecho leerlo. Todos estábamos devastados cuando Anthony Bourdain falleció a principios de este año.
5851	tristeza	Una vez alguien corrió contra nuestro buzón de ladrillos con su coche y tiró unos cuantos ladrillos.
5852	tristeza	Tienes mucha suerte, necesito una novia compañera.
5853	tristeza	Trabajó para el best_comma_ ella era honestamente un dolor de todos modos.
5854	tristeza	La familia está fuera de la ciudad esta semana y no sé qué hacer conmigo misma.
5855	tristeza	Conseguir a través de ella sólo puede hacer su relacióni más fuerte aunque
5856	tristeza	Sí, me siento fatal por la gente en tales tragedias, particularmente por aquellos que pierden a sus seres queridos.
5857	tristeza	Súper triste este fin de semana. Ojalá mi pareja ya terminara con la terapia y estuviera en casa.
5858	tristeza	Mis dos sobrinos estaban comiendo helado y el más joven lo dejó caer en la tierra. El mayor le dio su propio helado al más joven.
5859	tristeza	Accidentalmente puedo salir de la carretera evitando un ciervo y sumergí mi coche nuevo.
5860	tristeza	Estoy triste de que mi primo se vaya.
5862	tristeza	¿Puedes verlo antes de que se vaya?
5863	tristeza	Que tus muchos recuerdos de Sam te ayuden a sostener en este momento difícil.
5864	tristeza	Pero no me gusta estar sola en el campo. Me encanta el perro.
5865	tristeza	Puse una fiesta en las redes sociales esta mañana. No apareció un solo alma y estoy sola... otra vez
5866	tristeza	Oh_comma_ bien me pregunto cómo pagará por eso entonces
5867	tristeza	¡Ayer descubrí que mi padre tuvo un derrame cerebral el mes pasado!
5868	tristeza	¿Pero aún así tal vez aprendiste algo al respecto?
5870	tristeza	¡Ve a comprarte unos nuevos cinturones!
5871	tristeza	Voy a necesitar un poco para asegurar_comma_ buena idea
5873	tristeza	Puedo entender el sentimiento, pero ser soltero es genial que no tengas que preocuparte constantemente por otra persona.
5874	tristeza	Estaba descorazonada cuando mi abuela falleció. No estaba equipada para manejar eso.
5875	tristeza	Oh eso es desafortunado_comma_ tal vez la próxima vez
5876	tristeza	Creo que todos deberían ser amados por alguien para que no se queden solos.
5878	tristeza	Una cosa que no extraño es que alguien se quede por encima de mí, ¿hizo mucho ruido?
5879	tristeza	¿Qué tenían que ver los jóvenes con su tiempo libre?
5881	tristeza	Bueno, puedes con el próximo trabajo.
5882	tristeza	Así que mi perro murió hace un par de semanas.
5884	tristeza	En la escuela, los niños siempre me acosaban y me decían cosas.
5885	tristeza	¡Me habría vuelto tan loco como tú!
5886	tristeza	Siento ese dolor... como si me hubieran golpeado.
5887	tristeza	Estoy muy molesto porque soy el único preocupado por ganar dinero para nuestras facturas.
5888	tristeza	Eso es triste noticia_comma_ Lo siento por esta noticia que debe haber sido extra drenado después de volver del trabajo de esa noticia
5889	tristeza	Oh, Dios mío, ¿estás bien? ¡Apuesto a que creaste un desastre!
5890	tristeza	A veces pienso en cosas morbosas y...comma... lo adivinaste...comma... me molesta.
5892	tristeza	Actualmente tenemos 2 Australorps_comma_ 3 Rhode Island Reds_comma_ 3 Barred Plymouth Rocks_comma_ y 1 Welsummer_comma_ pero 4 de los 9 terminaron siendo gallos.
5893	tristeza	Hace poco me enteré de que un amigo cercano está siendo embargado en su casa.
5895	tristeza	Había perdido a un amigo muy cercano.
5896	tristeza	Lo extraño muchísimo. ¡Espero que tenga una buena vida!
5901	tristeza	Oh wow_comma_ tuvo una buena vida Estoy seguro
5902	tristeza	Voy a asistir a la universidad comunitaria local.
5903	tristeza	¡Oh, no, coma, eso es terrible! ¿Qué pasó? ¿Qué hiciste?
5906	tristeza	Estoy tan contenta de que no haya resultado malo para ti.
5908	tristeza	Es definitivamente no es justo. Parece casi como si la gente no TENGA crear una amistad o están jugando ambos extremos de la vela para ver qué ganga (planes) por amigos son better_comma_ y luego hacer una elección
5909	tristeza	Bueno, eso es bueno si es tranquilo.
5910	tristeza	Yo estaba en la piscina y me lo quité, cuando terminé de nadar se había ido.
5911	tristeza	Es demasiado tranquilo en el trabajo ahora.
5914	tristeza	Probablemente no sea comma realmente espero que no lo sea también.
5915	tristeza	Espero que lo haya superado o que haya encontrado otra mascota que le haya dado la misma alegría es sólo un recordatorio de que la vida y el tiempo siempre marchan hacia adelante y no hay nada que puedas hacer.
5918	tristeza	Genial! Disfrútalo! Me gusta vivir solo. Es tan tranquilo! Me siento solo somtimes pero en su mayor parte es genial!
5919	tristeza	Bueno, comma, tenía la custodia de su nieto discapacitado y no tenía trabajo. Además, estaba muy enamorada de él. Pensé que sólo empeoraría las cosas para ella.
5920	tristeza	No invité a nadie en particular, pero era un mensaje para todos en mi lista de seguidores.
5921	tristeza	¡No sé qué hacer conmigo mismo la mitad del tiempo!
5922	tristeza	Eso es terrible. ¿Podrás quedarte en la escuela?
5923	tristeza	Siento oír eso. ¿Estás considerando conseguir un perro nuevo?
5926	tristeza	Esa es una mala comprensión a la que llegar. ¿A dónde fueron todos?
5927	tristeza	Lo que he encontrado es que todo es recuperable si realmente quieres/necesitas hacerlo. Te recomiendo que busques en YouTube para ver cómo quitar el aceite de la tela. Mantén la cabeza arriba_comma_ ¡estarás bien!
5928	tristeza	Algunos adornos de Navidad. Realmente lamento no hacer copias de seguridad de las fotos.
5929	tristeza	Espero que encuentres una manera de convencerla si realmente te gusta o la quieres.
5930	tristeza	Ojalá pudiera estar contigo y no en la escuela.
5931	tristeza	Bueno, yo tenía uno que hizo eso y él vivió hasta 17 así que todavía puede haber esperanza
5932	tristeza	No, porque no paga la pensión alimenticia pero puede ir a buscar cosas como esta.
5933	tristeza	Alguien se llevó mi coche hace poco.
5934	tristeza	Sí, no lo hace a menudo, pero arruinó la alfombra.
5935	tristeza	Sí, pero había dejado atrás a toda mi familia.
5936	tristeza	Lo sé. 12 de octubre. Acabo de pre ordenarlo. Estoy triste porque todavía está tan lejos.
5939	tristeza	Ella es mucho mejor ahora_comma_ al menos puede comer alimentos sólidos_comma_ antes de que fuera sólo yogurt y sopas que ella podía tragar. Yo estaba haciendo sus inyecciones dos veces al día.
5940	tristeza	Mi gato ha estado luchando contra el cáncer durante un par de meses y ha tenido 2 cirugías.
5941	tristeza	Empezamos al mismo tiempo y he estado recibiendo muy buenos comentarios de mi manager.
5942	tristeza	Realmente era_comma_ Amaba tanto a ese conejo en ese momento.
5943	tristeza	No lo hice, pero encontré algunas camisas que me gustan por suerte.
5944	tristeza	Brandon Lee RIP. Yo tenía 17 años cuando me enteré de que murió durante el rodaje. Visité la zona que dio sus últimos pasos hace un par de años
5946	tristeza	Diablos. ¿Tu compañía de seguros lo está cubriendo al menos?
5947	tristeza	Siento mucho lo que te pasó. ¿Cómo manejaste esta situación?
5948	tristeza	Lamento oír eso, siempre es la próxima vez.
5949	tristeza	Eso es difícil. ¿Qué haces normalmente otro entonces trabajar en esos días?
5953	tristeza	Hace unos años mi perro comió envenenamiento de ratas por accidente y terminó muriendo.
5954	tristeza	Me volvieron a pasar por un ascenso, se lo dieron a alguien que ha estado allí menos de un año.
5955	tristeza	Eso apesta. ¿En el lugar en el que estabas tenían cámaras?
5956	tristeza	Mi mamá me dejó por la noche con algunos de sus amigos cuando tenía 8 años. Lloré hasta dormirme. No fue hasta más tarde en la vida me di cuenta de que podría haber estado engañando a mi padre.
5957	tristeza	Tuve un mal momento en el hospital en marzo del año pasado. Me enfermé bastante y estuve atrapado allí durante una semana.
5959	tristeza	mi padre murió alrededor de la época de Navidad .. siempre proyecta una sombra sobre mis vacaciones
5960	tristeza	No vemos muchos aquí. ¿Vives en una ciudad?
5961	tristeza	Lo tuve durante 15 años, pero tuve que bajarlo. Fue el peor día de mi vida.
5962	tristeza	¿Tenías un celular o alguien salió a ayudarte? Literalmente odio los problemas de coche.
5963	tristeza	Fui a la pista de patinaje solo, fue bastante deprimente.
5964	tristeza	Yo también estaba así, pero encontré amigos en mi segundo año.
5966	tristeza	Mi marido tuvo que ir a una conferencia toda la semana por todo el país.
5967	tristeza	El doctor recomendó hospicio para mi abuelo hoy
5968	tristeza	Yo estaba muy cerca de mi abuelo en el lado de mi padre. Solía pasar todos los veranos con ellos cuando era niño
5969	tristeza	¡¡¡Sí!! deberías negarte a tomar la pizza y devolverla
5970	tristeza	Cuando los veas de nuevo valdrá la pena esperar!!
5971	tristeza	Sí, es desafortunado que tengamos que preocuparnos por cosas como esta.
5972	tristeza	Desafortunadamente_comma_ no. Estoy triste de alguna manera pero feliz la criatura salvaje tuvo una comida completa anoche.
5974	tristeza	He hecho todo lo que he podido para evitar que mi novia coma comida chatarra.
5975	tristeza	Era aburrido porque tenía mucho trabajo que hacer.
5976	tristeza	A mí y a esta chica de Tinder parecía gustarnos mucho hasta que decidió al azar asustarme.
5977	tristeza	Me alejé de mi familia y amigos para empezar un nuevo trabajo la semana que viene. Lo estoy deseando pero es tan aislado no conocer a una sola persona.
5978	tristeza	Siento mucho oír que mi amigo entiendo tus sentimientos. ¿Has pensado en conseguir una nueva mascota?
5979	tristeza	No tengo ni idea de lo que está haciendo ahora.
5981	tristeza	No se sienta mal_comma_ mucha gente está experimentando los mismos sentimientos. Trate de centrarse en conocer gente nueva e interesante!
5982	tristeza	Dijeron que se quedó sin oxígeno mientras Uderwater. Eso fue raro ya que sucedió después de que localizaran al equipo.
5983	tristeza	Eso es duro cuando no estás acostumbrado a estar solo. ¿Qué acabas haciendo?
5984	tristeza	Eso suena aburrido porque no tenías a nadie que interactuara con_comma_ pero al menos tenías algo de privacidad.
5985	tristeza	Tuvo que llevar a mi gato al veterinario, tiene una lesión grave en la pata y no se ha curado.
5986	tristeza	Ellos no están apoyando a todos_comma_ pero eso no es sorprendente_comma_ que no lo apoyan muy bien en nada. Me gustaría poder hacerlo mejor para él_comma_ pero no puedo
5987	tristeza	Los Muertos Vivientes, estaba destinado a suceder después de todo, no lo hizo menos doloroso.
5988	tristeza	Cuando vivía en mi propia comma lo encontré difícil sin tener compañía.
5989	tristeza	True_comma_ Acabo de dejarla sola y me muevo en_comma_ pero echo de menos su_comma_ pero no mucho puedo hacer.
5990	tristeza	Ah_comma_ yes_comma_ Ahora me acuerdo. Esa madre merece ser ahorcada.
5992	tristeza	Espero que al menos esté en paz ahora.
5993	tristeza	Siento mucho oír que intentas pasar mucho tiempo con ella para que no se sienta así.
5994	tristeza	O podría ser usted y una fiesta de la casa de la droga
5995	tristeza	Yes_comma_ que fue hace algún tiempo. Estoy demasiado ocupado para llenar solitario_comma_ y alrededor de la gente mucho.
5996	tristeza	He tenido que pasar unas cuantas veces.
5997	tristeza	Eso no es tan malo. Tal vez necesite más atención de ti.
5998	tristeza	No estoy seguro de entender que fueras a jugar a los bolos sola si eso es tan triste y solitario.
5999	tristeza	Lamento oír que_comma_ recuperarse de cualquier pérdida de mascota es difícil.
6000	tristeza	Lo intento, pero el dinero está ajustado.
6004	tristeza	Ouch. ¿Estabas demasiado ocupado para ir con ellos?
6005	tristeza	Nunca había estado lejos de ellos antes de eso.
6007	tristeza	Siento que hayas tenido que pasar por eso.
6008	tristeza	Santo cielo, qué mala suerte. ¿Encontraste al tipo que lo hizo?
6009	tristeza	Sí, fui a la bolera yo sola (lo siento, comma, se me olvidó una palabra).
6010	tristeza	Nunca he oído hablar de ella_comma_ Aunque sí vi la película. Hubiera sido genial si tuvieran a Jennifer Garner y Ben Afleck en ella.
6011	tristeza	Tómelo un día a la vez. Recuerde que el dolor no tiene un horario.
6012	tristeza	Yikes que es una gran suma de dinero
6016	tristeza	Supongo que no obtuvo suficiente financiación, es una mierda porque es mi película favorita.
6019	tristeza	Casi no conocía a nadie en la universidad en mi primer año y no tenía compañero de cuarto
6020	tristeza	Los vets son increíbles y hoy en día pueden hacer mucho para salvar animales.
6022	tristeza	Es un cambio difícil, pero supongo que tendrás que unirte a los clubes y hacer otros nuevos.
6024	tristeza	Toda mi familia se fue a Europa para el verano.
6026	tristeza	Eso es muy desafortunado que usted puso todo ese trabajo en y fueron decepcionados. Espero que algo bueno salió de él como otro buen trabajo después.
6028	tristeza	¡Tal vez pueda tener una noche de juegos de mesa o algo así!
6029	tristeza	Tuve que ir a mi hermano en el funeral de la ley la semana pasada.
6030	tristeza	Le propuse matrimonio a mi novia la semana pasada y ella dijo que no.
6031	tristeza	La gente es agradable y cariñosa_comma_ naturaleza es hermosa y la vida un poco más lenta_comma_ no es tan loco agitado como aquí
6032	tristeza	Me molesta que el partido de béisbol haya sido cancelado.
6033	tristeza	Estoy triste de no poder ver la película que quiero ver.
6036	tristeza	Ella es mi favorita y ahora está a 5 horas.
6040	tristeza	A veces siento que estoy viviendo sola :(
6042	tristeza	Sólo quería un tiempo familiar de calidad.
6044	tristeza	Era terminal_comma_ y el doctor dijo que lo cogieron demasiado tarde.
6045	tristeza	Eso suena como una idea maravillosa. Voy a hacer eso.
6046	tristeza	Vive a unas horas de distancia, quizás en otra ocasión.
6048	tristeza	La vida termina tristemente. ¿Has pensado en conseguir otro gato?
6050	tristeza	El dolor nunca va completamente lejos_comma_ pero se hace más fácil de tratar.
6051	tristeza	Hoy, cuando salí a revisar mi nueva planta de plátanos, noté que la nueva hoja se estaba volviendo marrón.
6052	tristeza	¿Has podido contactar con la compañía de autobuses y recuperarlo?
6053	tristeza	Acabo de mudarme a una nueva ciudad para trabajar, no conozco a nadie que viva aquí.
6054	tristeza	Si_comma_ hablamos por texto todo el tiempo y llamamos todos los días. Aún es difícil aunque_comma_ no hemos estado separados más de un par de días desde que nos conocimos.
6055	tristeza	Sí, pero aún así ordené, pero la entrega de comida aún no ha llegado.
6058	tristeza	Qué afortunados mis abuelos vivían en el campo. Siempre me asustaba por la noche pensando en sus historias de miedo.
6059	tristeza	No te sientas muy dura contigo misma, estoy seguro de que hiciste lo mejor que pudiste.
6062	tristeza	Limpié la sala de estar y el dormitorio de abajo para que ella pueda quedarse allí y tal vez sentirse como en casa.
6063	tristeza	Siento oír eso. ¿Te lo preguntaron primero?
6064	tristeza	¿Qué conducías que no tenía frenos?
6065	tristeza	La vida no es justa_comma_, pero también es increíble en que estamos aquí para empezar con
6067	tristeza	Sí, le pregunté por qué no le había invitado. Se le ocurrió una excusa.
6068	tristeza	No he hecho amigos desde que me mudé aquí.
6069	tristeza	Yes_comma_ He tenido ganas de moniter ella todo el día y me ha estresado fuera. Ella está siendo muy obsesiva y se asusta si ella está lejos de su cachorro....Suspiro!
6070	tristeza	Eso es duro_comma_ pero te ayuda a aprender lo que te gusta hacer por tu cuenta.
6071	tristeza	Quiero hacer algo pero aún no he decidido qué, serán 18 años para él y esta es su primera cosa que lo hace especialmente difícil.
6072	tristeza	same_comma_ es sólo un día tan lento too_comma_ pero una cosa que me está haciendo esperanza es tht la próxima semana voy a viajar para ver prometido
6073	tristeza	Lo más importante es lo que quieres.
6074	tristeza	Anímate amigo_comma_ todo está en la mente
6075	tristeza	Dios mío, lo siento mucho. ¿Qué pasó?
6076	tristeza	simplemente no te dejan salir si queda demasiado trabajo para completar
6077	tristeza	El tiempo de otoño es agradable_comma_ pero hay mucho más tiempo libre en verano. Lo extraño cada vez que se va
6078	tristeza	Mi gato murió la semana pasada. Me siento tan perdida sin ella.
6079	tristeza	Pobrecita no tenía ni idea de por qué estabas enojada.
6080	tristeza	Tienes suerte, eso podría haber sido muy malo. ¿Se detuvo?
6081	tristeza	Estoy haciendo todo eso de que no hay contacto que la gente sugiere.
6082	tristeza	¡No tengo amigos en mi nuevo trabajo y no sé qué hacer al respecto!
6084	tristeza	Bueno, esa es una buena manera de verlo.
6085	tristeza	Lo siento. ¿Es porque su guitarrista murió?
6087	tristeza	Era demasiado silencioso, podías escucharlo todo, odiaba estar ahí fuera sola.
6088	tristeza	Estoy realmente desanimado hoy_comma_ Tuve que deshacerme de mi perro porque tuve que mudarme a través del país.
6089	tristeza	Siento mucho oír eso. ¿Cuándo los volverás a ver?
6090	tristeza	Les permití volver a reconstruir demasiado y lo arruinaron de nuevo, así que realmente no sé si volveré a dejarlos entrar de nuevo.
6091	tristeza	Oh, no, siento oír eso, coma, ¿qué está pasando?
6093	tristeza	Siento oír eso, nunca he tenido un perro, ¿cuál fue tu experiencia con el perro?
6094	tristeza	Sé lo que quieres decir! Me quedé atrapado en ella por sorpresa_comma_ totalmente arruinó mi paseo en bicicleta.
6095	tristeza	Así que acaban de publicar en línea sobre cómo no están haciendo una secuela de Hot Fuzz.
6097	tristeza	Me hace sentir mejor sabiendo que reciben un gran cuidado en St Jude's y los padres nunca reciben una factura sin embargo.
6098	tristeza	¿Tal vez necesitas un gato para ayudar?
6099	tristeza	Ayer mi coche se quedó sin aceite y se derrumbó. ¡No podía creer que dejaría que algo así pasara!
6100	tristeza	Estaba solo el lunes. Estuve enfermo todo el día.
6101	tristeza	A veces disfruto estar solo, pero no en un largo viaje que me lleva lejos de casa.
6102	tristeza	Sólo si usted está eligiendo que_comma_ sobre momentos tangibles reales con amigos o personas de fuera.
6104	tristeza	El tiempo mañana me tiene abajo. Va a llover y yo quería ir hikinh
6105	tristeza	Mi madre acaba de ser diagnosticada con cáncer.
6106	tristeza	oh yeah_comma_ ritmo agradable aunque, pero usted le echará mucho de menos, supongo!!
6107	tristeza	Gracias por las amables palabras. Eso espero. Trato de tomarlo un día a la vez.
6108	tristeza	Sí, después de las finales, al menos no fue a la GSW, jaja.
6109	tristeza	Lo es y por la noche cuando está oscuro y bastante es aún peor
6111	tristeza	Estaba triste cuando no me gané el ascenso.
6113	tristeza	Siento mucho escuchar esto. Estoy seguro de que encontrarás otro trabajo_comma_ pero no lo hace menos doloroso.
6114	tristeza	Estaba completamente devastada cuando oí que mi padre murió en un accidente de coche.
6115	tristeza	Yo no... sólo por su situación. Ella tenía la custodia de su muy enfermo y discapacitado nieto bebé_comma_ ella no estaba trabajando tan dependía de él financieramente y ella estaba muy enamorada de él. Ella ya sospechaba que él estaba con otras mujeres_comma_ y se quedó.....
6117	tristeza	Tuve que trabajar el día que mi novio y su familia fueron a una fiesta de Navidad.
6118	tristeza	Oooh_comma_ lo siento por eso_comma_ lo que pasó
6119	tristeza	Desafortunadamente ella falleció, de ahí el funeral.
6120	tristeza	Acabo de romper con mi novia recientemente _comma_ pero fue totalmente mi culpa
6121	tristeza	Sí, eso es un fastidio, tal vez algún día vivan más juntos.
6122	tristeza	Hay una chica en el trabajo que me gusta y la vi comiendo con otro tipo y ahora estoy un poco triste.
6123	tristeza	la niña tiene una vida dura_comma_ pero en su cabeza ella está en una historia _comma_ al final ella es asesinada
6126	tristeza	Sí, tienes que hacer lo que es mejor para ti. Cuídate antes que los demás.
6127	tristeza	Eso debe sentirse solo. ¡Deberías salir y tratar de conocer a algunas personas!
6128	tristeza	Serás capaz de tener un poco de "yo" time_comma_ que también es importante.
6129	tristeza	Muy triste de oír. Usted tiene un buen corazón y son muy cuidadosos_comma_ que es algo de lo que al menos estar orgulloso!
6131	tristeza	Entonces no son muy buenos amigos, deberías confrontarlos.
6132	tristeza	Realmente no.. tuve que poner a mi perro a dormir y fue extremadamente doloroso. Realmente espero que pueda descansar sin dolor y que pueda sentirse mejor pronto..
6133	tristeza	Eso está bien, apuesto a que se divertirá.
6135	tristeza	Ayer_comma_ ¡Estoy tan molesto por ello!
6137	tristeza	Siento oír que mi amigo... espero que funcione mejor la próxima vez.
6138	tristeza	Me alegré por él, pero me perdí sus abrazos mientras no estaba.
6139	tristeza	mayormente diariamente o al menos una vez a la semana
6140	tristeza	Ese es el tiempo en el que vivimos ahora...
6141	tristeza	No será divertido esperar, pero al menos puedes saltarte los comerciales.
6142	tristeza	Oh puedo relatar_comma_ que me pasó con UberEats hace un par de días. ¡Es tan frustrante!
6143	tristeza	Odio trabajar el fin de semana. ¿Tienes que trabajar este fin de semana?
6144	tristeza	Sería bueno tener a alguien más cerca de vez en cuando.
6145	tristeza	Recuerdo después del primer día preguntándome si alguna vez tendría algún amigo allí.
6146	tristeza	¿Has intentado salir y conocer gente nueva?
6147	tristeza	Sí, ni siquiera se enojó, pero aún así me sentí tan culpable.
6148	tristeza	Ohh man_comma_ que es mucho tiempo para estar solo. ¿Qué vas a hacer mientras ella se ha ido?
6149	tristeza	Sé exactamente lo que quieres decir, se pone tan solitario en el camino. ¿Has tenido que irte recientemente?
6150	tristeza	Espero que crezca de eso eventualmente.
6151	tristeza	Creo que es bueno encontrar un equilibrio saludable entre estar solo y ser social
6153	tristeza	¿Alguna vez has tenido la situación en la que alguien compra donuts para tu grupo_comma_ y alguien más come el último del único sabor que te gusta?
6154	tristeza	Estoy seguro de que también puede ser muy gratificante.
6158	tristeza	oh por qué no!! la calidad es mejor que la cantidad!!
6159	tristeza	En realidad me dejó la noche antes de Navidad_comma_ ¡qué broma!
6160	tristeza	Yo también _comma_ buena cosa es que todos los pasajeros fueron rescatados de la semana pasada
6161	tristeza	Hace poco tuve que asistir a un funeral.
6162	tristeza	He estado allí antes. ¿Alguien ha intentado usarlo?
6163	tristeza	Lo siento mucho, no puedo imaginar por lo que debe haber pasado.
6164	tristeza	Así que el fin de semana pasado llovió todo el día y me enfrié en mi casa sola.
6167	tristeza	Si la película vale la pena, nunca los echarás de menos.
6168	tristeza	Apuesto a que estabas en coma, pero estoy seguro de que tenías una buena razón.
6169	tristeza	Me sentía sola cuando mi familia se fue el fin de semana.
6170	tristeza	Hice planes para pasar tiempo con mi amiga Megan hoy_comma_ y desafortunadamente_comma_ tuve que reprogramar una vez más.
6171	tristeza	Ojalá pudiera hacerlo. Estaba solo sin nadie para disfrutar del partido de baloncesto.
6174	tristeza	El mes pasado esta zona fue azotada por lluvias. Toda mi ciudad natal fue inundada y declarada zona de desastre.
6175	tristeza	Bueno, estoy seguro de que fue una buena experiencia
6176	tristeza	O wow eso es mucho tiempo_comma_ ¿Estás contento con ello?
6177	tristeza	Apuesto a que es un horario difícil.
6179	tristeza	Yo estaba solo el fin de semana pasado_comma_ Mis amigos estaban ocupados y yo estaba enfermo
6181	tristeza	No tengo intención de engañar a mi compañero y espero que lo sepan.
6182	tristeza	Se quedaron juntos 39 años y luego mi padre murió.
6183	tristeza	Lo siento mucho escuchar eso. Perder a alguien cercano a ti_comma_ especialmente a un padre sería muy difícil. ¿Eres cercano a otros miembros de tu familia y fuiste capaz de ayudarse mutuamente a través de ella?
6184	tristeza	Estoy tan feliz de que hayas encontrado esa comunidad de expatriados. A menudo he pensado en mudarme al extranjero_comma_ y me alegro de que te hayas adaptado bien.
6186	tristeza	No entiendo por qué no fui. Dijo que nos llevará a los dos y luego una semana antes de ir ha cambiado de opinión. Dijo que no tiene suficiente dinero.
6187	tristeza	Siento oír eso, debe hacerte sentir muy sola.
6188	tristeza	Puedo imaginarlo, odio estar solo a esas horas, intento evitarlo.
6189	tristeza	Una mezcla bastante grande, probablemente sea lo mejor.
6190	tristeza	Mi hija no va a salir de la casa para que pueda echarla de menos.
6191	tristeza	No, acabo de echar a alguien, es diferente vivir solo, tranquilo, pero duro.
6192	tristeza	Fui a comer sola anoche. No tengo amigos.
6193	tristeza	Ah_comma_ Siento escuchar que_comma_ es para el trabajo o algo más?
6194	tristeza	¡Apuesto a que estás decepcionado por sus acciones!
6195	tristeza	No tengo ni idea. Estoy tan enojada.
6196	tristeza	Yo me ocuparé de mí mismo. Muchas gracias por tu preocupación. Cuida de ti también.
6197	tristeza	Apuesto a que es muy triste, lo siento mucho.
6199	tristeza	Lo siento. Quizás puedas pasar el rato con unos amigos.
6200	tristeza	No puedo creer que haya perdido mi teléfono hoy mientras hacía los recados.
6201	tristeza	Cuando voy a visitar a mi hermana y a mis sobrinas tengo un momento tan difícil cuando es hora de volar a casa.
6202	tristeza	Estoy preocupado por ti, espero que tengas a alguien con quien hablar.
6203	tristeza	Oh, no. ¡Pobrecita! Espero que estés aguantando ahí.
6204	tristeza	Después de comprar en Walmart_comma_ al salir vi a un hombre sin hogar durmiendo cerca de la entrada. Estaba tan triste de ver al hombre en esa situación
6205	tristeza	Fue hace mucho tiempo en mi infancia.
6206	tristeza	Es_comma_ contento de que pudieras descubrir que ella no tiene razón para tener en tu vida
6207	tristeza	¡Ah, eso es deprimente! ¿Qué estado?
6208	tristeza	La última vez que fui a la fair_comma_ tropecé con un gran cordón. Esto me llevó a tener una de esas caídas corriendo_comma_ que parecen durar para siempre! Quería desaparecer en ese momento!
6210	tristeza	Siento pena por él también, aunque no sé por qué. ¿Puedes refrescar mi memoria?
6211	tristeza	Oh no_comma_ Lo siento mucho. Siempre he tenido al menos una mascota a lo largo de mi vida_comma_ y son realmente parte de la familia.
6212	tristeza	Tuve que dejar a mi novia de larga distancia para volver a casa... después de haber pasado un mes de tiempo con ella.
6213	tristeza	Antes de conocer a mi novia y amigos_comma_ me sentía muy sola_comma_ era un tiempo oscuro
6214	tristeza	Suena divertido! Me pregunto si usted podría encontrar viejos episodios en línea ahora.
6215	tristeza	Va a tener que bajarlo - resulta que tiene SIDA felino :(
6217	tristeza	Es triste, odio oír que cuánto tiempo lo tuviste.
6219	tristeza	Me alegra que te haya hecho cuidar de ella.
6220	tristeza	Eso dice mucho acerca de su cónyuge_comma_ cuando perder a su mascota es peor.
6221	tristeza	¿Dónde y cuándo sucedió esto? No he mirado las noticias últimamente para evitar escuchar noticias tristes. El último incidente del accidente del barco de pato fue muy triste.
6222	tristeza	No podía dejar de pensar en la familia extraña que me faltaba un día.
6223	tristeza	Acabo de mudarme de mi familia a una nueva ciudad para trabajar.
6227	tristeza	Los empleados de comida rápida son los peores a veces... es como si los molestáramos.
6228	tristeza	¡Creo que todos te sentimos en eso!
6229	tristeza	Bueno, solía estar muy sola, pero al final encontré a alguien, creo que tú también lo harás.
6230	tristeza	un mes estoy desolado... espero ver la luz al final del túnel
6232	tristeza	Eso es duro. Es bueno que tenga un amigo como tú para ayudarlo.
6233	tristeza	Gracias, sigo pensando en él todo el tiempo.
6236	tristeza	Rompimos hace mucho tiempo, pero antes éramos amigos.
6237	tristeza	Creo que la mayoría de la gente es buena gente_comma_ en el fondo.
6238	tristeza	Sí, no era tan viejo, solo tenía 53 años.
6239	tristeza	Oh no, espero que no fuera tu homw.
6240	tristeza	Ayer fui sola al parque, fue tan solitario.
6242	tristeza	¿Había alguna bicicleta allí también?
6243	tristeza	Espero que puedas arreglarlo todo para poder usarlo de nuevo.
6244	tristeza	Supongo que no debería esperar tanto de ellos y dejar que me defrauden como lo he hecho.
6245	tristeza	Sí, rompimos por una pequeña pelea.
6246	tristeza	Sé que es una mierda, pero creo que deberías tener una conversación abierta con tu chica sobre esto.
6247	tristeza	Sólo puedo imaginarlo, al menos ustedes se tienen el uno al otro.
6248	tristeza	Estaba triste cuando tuve que entregar a mi perro.
6249	tristeza	No, sólo comió un poco. Lo limpié muy rápido.
6251	tristeza	Las últimas 2 semanas, es un cambio, mejor que un abuso.
6252	tristeza	Perdí a mi gato y no la encuentro, desapareció un día y no sé dónde está.
6253	tristeza	Eso suena a gross_comma_ ¿Te enfermaste por eso?
6254	tristeza	Cansado de que la gente vaya 50-60 por mi calle lateral.
6256	tristeza	Realmente odio cuando las chicas me asustan en Tinder.
6257	tristeza	Tener a alguien a quien llamar su propio i essemtial en la vida
6259	tristeza	Espero que no sea un problema muy grande.
6260	tristeza	familia se fue sin mí para visitar a otros parientes
6261	tristeza	¡Es raro cómo pueden volverte loco cuando están contigo pero los extrañas en el momento en que se han ido!
6265	tristeza	Mi sapo de mascota murió_comma_ Estoy tan triste.
6266	tristeza	Los cachorros son los mejores. ¡Me encantan los cachorros!
6268	tristeza	Ella no va a hacerlo mucho más tiempo.
6269	tristeza	¿Fue algo que estaba en la familia o fue algo que compraste?
6270	tristeza	Bueno, seis meses es mucho tiempo tal vez podrías conseguir un trabajo de temporada.
6271	tristeza	Es una mierda ya que no podré ver a mi gato.
6272	tristeza	Espero que a toda tu familia le vaya bien.
6273	tristeza	Hoy mi auto se averió a un lado de la carretera.
6274	tristeza	Parece que tuvo una vida larga y feliz. Estoy seguro de que la extrañas tanto.
6275	tristeza	sí yo también gracias por eso _comma_ me siento mucho mejor ahora después de que el tiempo pasó - el tiempo para la mayoría todos sana a todos
6276	tristeza	Well_comma_ recordar que está haciendo algo saludable para sí mismo y que debería hacer su relación más fuerte al final.
6277	tristeza	Cuando tenía 19 años le robé dinero a un buen amigo para comprar algo de comida. Él me preguntó por ello y yo negué saber nada.
6278	tristeza	¿Les has pedido que dejen de llamar sobre este tema?
6279	tristeza	¡Mi hermano voló por el país para visitarme de la nada!
6280	tristeza	No lo sé, parecía tan desilusionado y solo.
6281	tristeza	¿Llamaste a tu banco y presentaste un cargo por fraude?
6282	tristeza	Estoy de acuerdo_comma_ Debería estudiar más duro también. La práctica hace perfecto!
6283	tristeza	¡Es una buena lección para aprender! No te preocupes demasiado por ello. Estoy seguro de que la verdad saldrá a la luz con el tiempo.
6284	tristeza	Ya había salido mal cuando lo deshice. Estaba tan molesta.
6285	tristeza	Es una locura cómo el vidrio es difícil de notar cuando está perfectamente limpio.
6286	tristeza	Me decepcionó mucho cuando mi padre olvidó recogerme de la escuela.
6287	tristeza	Mi equipo de fútbol favorito perdió ayer.
6288	tristeza	Bueno, tú también podrías haber estado yendo commandocomma y avergonzarte de ellos por no habértelo dicho. Concentrémonos en los aspectos positivos, puedes sacarte los vaqueros flacoscomma y eres lo suficientemente interesante como para querer usar ropa interior de Superman.
6289	tristeza	El nuevo gatito de mi amiga fue atropellado trágicamente por un auto el fin de semana pasado.
6290	tristeza	Espero que tu relación funcione muy bien.
6291	tristeza	Ha sido tan duro desde que me mudé de casa.
6292	tristeza	¡Crecen tan rápido! Me alegra que ya no tenga miedo.
6294	tristeza	Siento su pérdida, los gatos son muy buenos compañeros.
6295	tristeza	Ojalá mi amor por él pudiera haberlo mantenido vivo.
6296	tristeza	Estaba pensando en mi propuesta de boda novios la otra noche_comma_ me había dejado en absoluto shock. No esperaba que se arrodillara y se propusiera.
6298	tristeza	¿Fue un accidente de algún tipo? ¡Espero que estés bien!
6299	tristeza	Tengo un compañero de trabajo que toca su música tan fuerte que puedo escucharla desde sus auriculares. Sigo pidiéndoles que la bajen, pero siguen volviéndola a subir.
6300	tristeza	Mi ex novia me envió un mensaje ayer por el blue_comma_ todavía la amo. Sólo tengo miedo de intentarlo de nuevo.
6301	tristeza	No he estado con demasiada gente últimamente.
6302	tristeza	Alguna vez has tenido esas mañanas en las que vienen viejos recuerdos... o viejos traumas... y eso te hace sentir tan mal.
6303	tristeza	Ella siempre tuvo su propio jardín y me enseñó todo tipo de habilidades relacionadas con la agricultura_comma_preparar_comma_ y la comida enlatada. Ella era una persona increíble.
6304	tristeza	Suenas muy amable. ¡Serías un gran perro madre/padre!
6305	tristeza	Yes_comma_ se puso mucho mejor en los próximos días.
6307	tristeza	Mira el lado positivo, ella hizo algo de ejercicio, todos necesitamos más ejercicio.
6308	tristeza	Nunca podré volver a montar en el lago.
6309	tristeza	Mi deli local nunca tiene cervezas de corona.
6310	tristeza	¿Qué te dejó en tu trayectoria profesional para ser un stripper masculino? ¿Tenías un modelo a seguir?
6311	tristeza	Ya se han ido, no se puede hablar con ellos.
6312	tristeza	No lo sé, pero ahora estoy molesto porque no pude llegar a mi gimnasio favorito.
6313	tristeza	Estaba bien, pero mi compañero de cuarto escuchó el ruido y vino a comprobarlo. No hace falta decir que estaba bastante embarado cuando me encontró tirado en una piscina de ravioles en el suelo.
6314	tristeza	Lo siento totalmente por ella. He perdido muchos el año pasado.
6315	tristeza	No te sientas mal entonces. ¡Creo que todos lloraron durante esa película!
6316	tristeza	Mi marido fue a pasar el rato con sus amigos dejándome sola.
6317	tristeza	Mi casa ha estado muy tranquila desde que mi perro murió la semana pasada.
6318	tristeza	Soy una madre que se queda en casa, la escuela acaba de empezar.
6319	tristeza	Oh, eso suena terrible. ¿Qué decidieron hacer?
6320	tristeza	Mi novio de cinco años y yo rompimos, no se que hacer con mi vida.
6321	tristeza	La semana pasada fue el aniversario de mis padres. E tuvo una cena familiar para ellos con mis hermanos y yo.
6322	tristeza	Me pongo triste en esta época del año, me hace pensar en mi padre.
6324	tristeza	Bueno, eso es bueno, llegarás a trabajar por ello.
6325	tristeza	Mis amigos se llevaron el coche y tuve que caminar a casa sola sin nadie con quien hablar.
6329	tristeza	No sé qué hacer, hay tanto silencio aquí y nada que hacer.
6331	tristeza	Mi mamá y yo nos sentimos azules desde que mi hermano se mudó lejos.
6333	tristeza	Puedo ver donde el aislamiento puede ser abrumador y la necesidad de contacto social es deseable y necesario
6335	tristeza	Me molestó cuando no podía dejar el trabajo a tiempo.
6336	tristeza	Es una locura cómo a veces algo o alguien en quien no has pensado en mucho tiempo puede impactarte fuera de ningún lugar
6337	tristeza	En realidad no, pero fue grosera la última vez que la vi. Acabo de subir a mi coche y me fui. Me siento tan mal ahora, aunque no sólo por saludar.
6338	tristeza	Lo gasto como un maníaco Estoy tan decepcionado de mí mismo...
6339	tristeza	Eso es francamente increíble_comma_ mantener el ritmo y nunca volver atrás.
6341	tristeza	Qué pena. ¿Tienes un nuevo trabajo preparado?
6342	tristeza	Lamento oír eso. ¿Has tenido a tu gato mucho tiempo?
6343	tristeza	Creo que estas paredes se están cerrando en Lol.
6344	tristeza	Mi cumpleaños fue la semana pasada y nunca oí de mi hermano o de mi hermana desearme un feliz cumpleaños.
6345	tristeza	Es muy triste. He oído hablar de accidentes de coche fatales cada vez más en estos días.
6346	tristeza	Recuerdo haber comprado 25 centavos de helado.
6347	tristeza	Es difícil! Tal vez no están en ese momento. Tanta gente no es confiable. ¿Qué has intentado?
6348	tristeza	Un amigo mío me llevó a trabajar cuando mi auto se rompió.
6350	tristeza	Sí_comma_ debe haber_comma_ pero a menudo no hay realmente una buena opción para ellos.
6351	tristeza	Ayer fue un día horrible para mí... Me despidieron de mi trabajo.
6353	tristeza	Oh mi_comma_ Espero que fuera delicioso_comma_ que es un montón de dinero
6354	tristeza	Qué pena, es bueno tener amigos para deleitarse con nuestras victorias. ¿Por qué no te tomas una cerveza y te relajas en el porche?
6355	tristeza	Fue la primera vez que me alejé de la familia. ¡Se sintió terrible!
6356	tristeza	Sí, se consolidaron y es horrible. Los niños ahora tienen un viaje en autobús de treinta minutos en una dirección a la escuela.
6357	tristeza	Lamento oír eso, espero que al menos esté progresando.
6358	tristeza	Probablemente no lo perdonará por mucho tiempo.
6360	tristeza	No lo sabía, por suerte, noté cosas en el auto que no eran mías, tomé mis maletas y las hice para mi auto.
6364	tristeza	Muchas gracias. Yes_comma_ siempre es muy difícil perder una mascota que están tan cerca. Mi finacee me está instando a conseguir otro cachorro para ayudar a la sensación de pasar.
6365	tristeza	Mi mejor amiga se mudó a Nueva Zelanda así que a veces hablo con ella en línea.
6366	tristeza	Miré alrededor de la casa del dedo del pie para asegurarme de que no hay agujeros de ratón
6370	tristeza	Me encanta la lluvia, hace que todo se sienta fresco.
6371	tristeza	Tal vez_comma_ pero nunca he vivido solo antes. Es muy tranquilo y raro.
6372	tristeza	Estaba sentado a solas a las 3 de la madrugada con las luces apagadas.
6373	tristeza	Supongo que sí, pero a veces me aburro mucho y necesito caminar a uno de los otros edificios para poder saludar a alguien.
6374	tristeza	Minuto a minuto y me recuerdo que mi mejor amigo ya no está sufriendo.
6375	tristeza	No bien_comma_ pero fue hace años ahora_comma_ por lo que aprender a adaptarse
6377	tristeza	Deberías considerar conseguir nuevos compañeros de cuarto.
6378	tristeza	¿Has intentado ver a un especialista o si eres religioso para hablar con el pastor?
6379	tristeza	Ella se mudó a través de la ciudad. Ya casi no veo a mi neice.
6380	tristeza	Supongo que es halagador saber que tu compañero es lo suficientemente guapo como para que una mujer lo mire así.
6381	tristeza	Eso es muy triste. Mi abuela tenía eso y es devastador experimentarlo. Me dicen que hacer puzzles, etc. mantiene el cerebro activo y tal vez al menos lo retrasa.
6522	tristeza	Esos son viejos por lo que entiendo. ¿Esto fue hace un tiempo?
6382	tristeza	Entiendo cómo te sientes_comma_ Solía tener uno como ese_comma_ cuando falleció_comma_ Tengo un cachorro de la misma raza exacta y le dio el mismo nombre. con unos pocos mes_comma_ Parecía el que falleció así que me ayudó a olvidar
6383	tristeza	¡Oh, eso suena como si fuera muy gratificante!
6386	tristeza	Debes estar decepcionado, pero recuerda si la puerta no se abre probablemente no sea tuya. ¡Hay algo más que te espera!
6387	tristeza	No puedo imaginar lo que debe haber sentido. ¿Qué te ayudó a superarlo?
6388	tristeza	El tiempo solo es importante, pero te volverás loco si siempre estás solo.
6390	tristeza	Creo que es una gran idea, trataré de salir este fin de semana.
6391	tristeza	Mañana es mi último día de trabajo, no puedo creerlo, ojalá tuviera algo preparado.
6392	tristeza	Esa es una buena actitud. ¡Mejor suerte la próxima vez!
6393	tristeza	¡Dios mío, eso es terrible! ¡Lo siento mucho!
6394	tristeza	Un amigo mío tiene que dejar el estado para trabajar.
6395	tristeza	A mí no me gusta cuando no te dejan en paz.
6396	tristeza	Estaba en una sesión de autógrafos con Tom Brady y me estaban tomando una foto.
6397	tristeza	No lo pensé, pero no entiendo por qué la gente lo hace...
6399	tristeza	Ambos pensamos en este tipo de cosas, así que todo está bien.
6400	tristeza	He oído de otros que han perdido miles hasta que el banco pudo recuperarlos.
6402	tristeza	Tenía 13 años. Era un anciano. Murió de vejez.
6404	tristeza	No deberías dejar que esa clase de gente te moleste.
6405	tristeza	Claro que sí. No estoy soportando eso.
6406	tristeza	Hola. Me siento muy sola. No he salido desde que me engañaron.
6407	tristeza	Mis amigos fueron a un bar esta noche y yo no pude ir.
6408	tristeza	Siempre he caminado mucho en el trabajo. Prometo 10 millas al día así que seguí haciendo eso pero corté todos los alimentos y bebidas procesados.
6409	tristeza	He estado en esa posición y puede oscurecer. ¡Pero siempre hay gente en línea con la que hablar!
6411	tristeza	Ella bajó la rampa grande hoy por primera vez.
6412	tristeza	El otro día, después del hockey, descubrí que mi gato había muerto.
6413	tristeza	Me compró helado, estoy muy agradecido por él.
6414	tristeza	Mis amigos me abandonaron... no podía creer que hicieran tal cosa.
6417	tristeza	No puedo hacer nada para recuperar los datos. Tenía fotos personales y videos en ella. Estoy triste de perderlos.
6418	tristeza	Debe ser muy difícil para ti. ¿Tienes a alguien con quien puedas hablar sobre ello? Encuentro que recordar los buenos tiempos te ayuda a mantener viva su memoria.
6419	tristeza	Mi perro tuvo que ser derribado el otro día.
6420	tristeza	Qué amable de tu parte. ¿Por lo general la dejas salir?
6422	tristeza	Recientemente tuve una gran discusión con mi hermana.
6424	tristeza	¿Eso es malo o te gusta estar soltera?
6426	tristeza	Él es muy viejo, así que es su hora de irse y lo entiendo, pero eso no lo hace más fácil.
6428	tristeza	No puedo dejar de pensar en mi abuela, murió hace poco y me duele pensar en ello.
6429	tristeza	Quizá aprenda a no ser un idiota la próxima vez.
6430	tristeza	Mi último día de trabajo fue ayer, me emocioné mucho conduciendo a casa y lloré.
6431	tristeza	¿Acostumbrado a como son las cosas?
6433	tristeza	¡Esa persona especial vendrá cuando menos lo esperes!
6434	tristeza	Estoy seguro de que te sientes solo. ¿Tal vez puedas unirte a algún tipo de club que te permita conocer nuevos amigos?
6435	tristeza	Gracias, te lo agradezco, yo también ansío esa compañía.
6436	tristeza	En la clínica, apuesto a que las noches tranquilas estaban bien.
6437	tristeza	¡Eso es maravilloso!. Siempre es agradable tener al menos un buen padre.
6441	tristeza	No creo que haya tenido a un repartidor tan tarde.
6442	tristeza	Una vez yo estaba acelerando_comma_ y otra persona estaba también. Un policía se retiró detrás de mí y afortunadamente se acercó más allá de mí para perseguir al otro velocista. Sentí que alguien estaba mirando hacia abajo en mí ese día desde que no conseguí un boleto.
6443	tristeza	No tengo ni idea, estaba deseando comer algo hoy.
6445	tristeza	Oh no, eso es terrible. ¿Puedes caminar al menos con algo de apoyo?
6446	tristeza	Eso suena muy decepcionante. Con suerte_comma_ usted será capaz de verlos pronto! Estoy seguro de que estaban emocionados también.
6448	tristeza	Creo que tal vez su estilo de vida les hace no tener espacio para los demás
6449	tristeza	Tal vez deberías unirte a Facebook.
6451	tristeza	Todavía no están completamente cerrados_comma_, pero recientemente han fallado varias inspecciones de salud.
6452	tristeza	Yes_comma_ Creo que tendremos que bajarla la próxima semana. Va a ser tan difícil.
6453	tristeza	Yes_comma_ usar las redes sociales realmente nos ayuda a conectarnos con amigos y familiares mucho mejor.
6454	tristeza	Bueno, al menos puedes confiar en él para que tenga cuidado. No creo que pueda confiar en mi sobrino ya que sólo tiene 18 años y aún no es muy responsable.
6455	tristeza	Mis amigos me abandonaron anoche, fue una noche horrible.
6456	tristeza	Me refiero a que a veces disfruto de la paz, pero después de una hora o así, se siente mal.
6459	tristeza	Sí, me hace maravillas cuando no puedo dormir.
6462	tristeza	Me parece justo, siempre y cuando cuides tu espalda.
6463	tristeza	Lo siento mucho, no estaba destinado a ser así.
6464	tristeza	Eso es horrible, pero he estado allí yo mismo. Es difícil no estar molesto por ello.
6465	tristeza	Al contrario, ella me asustó justo después de decir que la fecha era buena.
6469	tristeza	Oh pobrecita, espero que esté mejor ahora, perder una mascota es extremadamente difícil.
6470	tristeza	Estoy en una relación de larga distancia. Entiendo que cada vez que tengo que volar de vuelta a casa. Espero que empieces a sentirte mejor. La soledad puede terminar siendo un buen motivador_comma_ sin embargo.
6471	tristeza	Acabo de mudarme a una nueva ciudad para mi trabajo.
6472	tristeza	No, eso es lo que lo hizo peor para mí.
6473	tristeza	Oh no, lo siento mucho. ¿Cuánto tiempo tienes que esperar para tomarlo de nuevo?
6476	tristeza	Mi marido y yo estábamos realmente luchando para quedar embarazada. Yo estaba muy molesto por ello.
6477	tristeza	¿Para qué están recibiendo tratamiento?
6478	tristeza	Estoy seguro de que también tenía una opinión muy positiva de ti.
6479	tristeza	Recuerdo cuando fui enviado a Irak. Eran algunas noches solitarias.
6481	tristeza	Esa es una forma muy agradable de pensar en ello.
6482	tristeza	Eso debe doler aunque no se rompiera.
6483	tristeza	No es tan malo para un Tesla. El problema es que prometieron un 3-6 mes wait_comma_ y está pasando 9 meses ahora!
6484	tristeza	Esa maldita tormenta de la semana pasada me molestó.
6485	tristeza	Sí. Soy una madre soltera, pero es mejor y agradezco a Dios que ya no esté en mi corazón.
6486	tristeza	Todavía es un viaje bastante largo. ¿Haces un montón de ciclismo de larga distancia?
6487	tristeza	El motor está totalmente shot_comma_ no está diseñado para funcionar sin ninguno. Así que ahora tengo que ir de compras para un coche nuevo.
6488	tristeza	Sé exactamente lo que estás diciendo.
6489	tristeza	Oh, eso es malo. realmente deberías haberles dado tu pedazo de mente.
6491	tristeza	Estoy destrozado mi perro tuvo que ser puesto abajo hoy debido a la vejez
6492	tristeza	No estoy realmente cerca de ellos y no haría un movimiento para ser emocional con ellos
6494	tristeza	Un buen amigo mío se mudó hace poco y perdimos el contacto.
6495	tristeza	Sí, lo tenía desde que tenía cinco años.
6496	tristeza	Mis propietarios no aprueban a los perros en mi casa así que tuve que dejar a mi perro con mis padres.
6497	tristeza	Eso es muy cierto. Estoy viendo cómo va el resto de la semana o simplemente no estaré aquí cuando vengan a arreglar algunas cosas alrededor de la casa.
6498	tristeza	Mi pequeño niño empezó a kindegarten hoy y ya me siento solo.
6500	tristeza	Bueno, la vida se ve muy mala para mí ahora .....suspira
6501	tristeza	Sí, coma, tienes razón. ¿Estás en reunión ahora?
6502	tristeza	Eso es desgarrador_comma_ siempre me ha ayudado a recordar que no importa lo que pase_comma_ tienes tus recuerdos con ellos.
6503	tristeza	¿Escribisteis todavía notas en los libros de los demás en el instituto?
6504	tristeza	Mi perro salió y aún no la he encontrado.
6505	tristeza	Oof_comma_ que puede ponerse desordenado.
6506	tristeza	No creo que sea en ese punto todavía_comma_, pero me ha estado haciendo sentir triste bastante a menudo. Mayormente por la noche cuando se trata de dormir.
6507	tristeza	¡Me desperté esta mañana sólo para descubrir que un animal salvaje había destruido mi jardín!
6508	tristeza	¿Hizo algo especial durante su tiempo a solas?
6509	tristeza	Sí, apuesto. Pero al menos tienes los recuerdos.
6510	tristeza	Mi hija está trabajando en un proyecto escolar sin tener toda la información.
6511	tristeza	No sé por qué lo hice, pero mis amigos no me hablan y se siente muy aislado.
6512	tristeza	Ayer por la noche mi neice colocó a la quinta en su actuación de baile. Ella estaba tan molesta y yo también.
6513	tristeza	Estoy agradecido por mi perro. Siempre que estoy solo_comma_ ella me reconforta y me siento feliz de nuevo!
6514	tristeza	Pobre chico, espero que lo supere pronto.
6515	tristeza	Me he sentido un poco triste y abrumado últimamente.
6516	tristeza	Oh, eso es frustrante, apuesto a que estabas muy molesta.
6519	tristeza	jaja así es como estoy tratando de mirarlo. Tratando de ver el lado divertido. He aprendido mi lección sobre ese vestido sin embargo. Creo que voy a ponerlo de nuevo en el armario y dejarlo allí!
6520	tristeza	Salgo :) Tengo mascotas y una mamá y voy a dar paseos y hacer mandados. La gente es difícil de confiar y simplemente no me importa estar cerca de la mayoría de nadie más. Se necesita un tiempo para construir confianza.
6523	tristeza	Oh, no, eso es tan triste, lo siento, coma, sé que debes sentirte como una mierda.
6524	tristeza	Siempre me pone un poco enojado o un poco deprimido _comma_ cuando veo a gente joven pidiendo dinero en grupos de facebook... como si un tipo consiguiera un trabajo
6525	tristeza	Estoy un poco triste de que las vacaciones de verano terminen.
6526	tristeza	No tenía suficiente dinero para salir con ellos así que tuve que quedarme en casa sola.
6528	tristeza	Interesante_comma_ ¿Te sientes bien teniendo menos tiempo de vinculación?
6529	tristeza	¡Eso es lindo! ¿Hay algún significado detrás de ese nombre?
6530	tristeza	Estaba triste cuando mi perro murió.
6532	tristeza	Espero que todo salga bien para ti.
6533	tristeza	Recientemente hemos conseguido 9 polluelos y hemos tenido que trabajar en convertirlos en un gallinero! Tuve que hacer mucha investigación pero creo que finalmente tenemos un lugar que disfrutarán viviendo cuando no sean capaces de campo libre.
6534	tristeza	Sí, le dije que fuera a la parte de atrás de la línea.
6535	tristeza	No puedo superarlo. Lloro todo el tiempo.
6536	tristeza	Él vive a un par de horas de distancia_comma_, pero él es joven y siempre ocupado. Me sentí muy aliviado de tener un poco de ayuda, ya que era un gran trabajo!
6537	tristeza	el trabajo se apilaba y no podía salir
6538	tristeza	No estoy seguro aún realmente_comma_ Creo que estamos colectivamente haciendo nuevos cuando nos reunimos mañana. Usualmente juego a algún tipo de ladrón aunque_comma_ tan poco original como eso es!
6539	tristeza	No respondo bien cuando la gente es grosera conmigo.
6541	tristeza	Eso es tan grosero y asqueroso que sé que estabas un poco furioso.
6542	tristeza	Sí, pero cuando llego a casa del trabajo no tengo a nadie con quien hablar.
6543	tristeza	Bueno, coma, incluso si no lo hace, siempre podrías ser directo con ella y preguntarle si no le gustas, entonces avísale para que puedas seguir adelante.
6544	tristeza	¿Puedo preguntar qué es una criptokitty?
6545	tristeza	Bueno, era una cosa muy inteligente que hiciste empacando esos suministros extra.
6546	tristeza	Su ok_comma_ siempre puedes hacer nuevos recuerdos_comma_ no reemplazará lo que has perdido_comma_ pero es un comienzo
6548	tristeza	Debe haber sido muy devastador, pero acuérdate de él por todos los buenos tiempos.
6552	tristeza	Creo que sí, he estado pensando en ir a los Rockies a buscar uno nuevo.
6553	tristeza	Me siento en casa todo el día solo.
6554	tristeza	Hace poco descubrí que mi madre estaba muy enferma.
6555	tristeza	Sí, los perros son el mejor amigo del hombre.
6556	tristeza	No me gusta estar sola tanto tiempo.
6557	tristeza	Es difícil sentirse aislado. Los extraño mucho.
6558	tristeza	Las finanzas sobre todo me estresan.
6559	tristeza	Me sentí sola porque nunca me había dejado sola antes.
6560	tristeza	Mi factura de electricidad era de 350 dólares este mes.
6562	tristeza	Tuve que quedarme en el trabajo para terminar lo que tenía en mi escritorio.
6563	tristeza	Puedo empatizar contigo allí. ¿Crees que podría haber otra forma de decírselo?
6565	tristeza	Tienes que hacer lo mejor de los limones, pero a veces es difícil.
6566	tristeza	Acaba de empezar la guardería, creo que los niños se quejan mucho.
6567	tristeza	Va a empezar la escuela, voy a estar sola.
6568	tristeza	Sí, fue el peor día de mi vida, peor que mi divorcio.
6569	tristeza	¡Con suerte podrás pagarle de alguna manera!
6570	tristeza	Yes_comma_ será un proceso largo. Tengo tanta suerte de tenerla como amiga mientras tanto.
6571	tristeza	Bueno, lamento oír eso. ¿Tal vez lo reprogramarán para una fecha posterior?
6573	tristeza	Eso es terrible. ¿Hay alguien por encima de él a quien puedas ir?
6575	tristeza	Solicité mi trabajo de ensueño pero nunca recibí una llamada.
6576	tristeza	Así que he estado viajando sola. Me ha estado llegando esta semana. Extraño a mis amigos.
6578	tristeza	En realidad acabo de mudarme a un nuevo estado para trabajar.
6579	tristeza	Eso es terrible. ¿Cómo te hace sentir eso?
6581	tristeza	Eso suena como un fastidio. ¿Crees que va a cambiar?
6582	tristeza	Mi hija estará en el instituto el año que viene.
6583	tristeza	Bueno, busqué comentarios..No vi nada malo en mis grupos de FB acerca de ellos tampoco..y decidieron cobrarme temprano y no querían reembolsarme!
6585	tristeza	Sí puedo, pero es muy incómodo y triste que tenga que hacerlo.
6587	tristeza	Estoy bastante seguro de que mi pez mascota se escapó hoy.
6588	tristeza	Una nueva oferta de trabajo para que no la culpe.
6589	tristeza	Estaba un poco sola el fin de semana pasado, estaba enferma y mis amigos estaban ocupados.
6590	tristeza	Estuvimos juntos tres años, no soporto estar sola.
6591	tristeza	Absolutamente! Hace que el juego sea aún más agradable.
6592	tristeza	¿Por qué estás solo? ¿Te acabas de mudar?
6593	tristeza	No se ve muy bien, espero que salga adelante.
6594	tristeza	Me alegré tanto cuando conseguí mi primera computadora. Le había estado preguntando a mis padres por años y finalmente conseguí la mía.
6595	tristeza	Qué fastidio. ¿Qué lugar conseguiste?
6598	tristeza	Me encantan los boxeadores que son tan guapos ¿planeas conseguir otro?
6599	tristeza	¿Una caminata en tu paquete? Lo siento_comma_ No te sigo. Como en cuánto tiempo tomaría llegar a ti?
6601	tristeza	Lo mismo aquí! Es una de mis películas favoritas! Por alguna razón_comma_ la nueva simplemente cae para mí. Esperaba mucho más.
6602	tristeza	Pasé por una cosa similar hace unos años, todo me pareció hueco. ¿Cuánto tiempo ha pasado?
6603	tristeza	Vivo a unos 20 minutos de un pueblo real que está lo suficientemente lejos para mí.
6604	tristeza	Sólo está envejeciendo y es difícil para él moverse. Tuvimos una gran visita!
6605	tristeza	Mi abuelo falleció unos años después de que ella lo hiciera. Habían estado casados más de 70 años. Ninguno de ellos fue capaz de conocer a mis hijas mucho en absoluto.
6606	tristeza	Si tuviera un enorme yarda_comma_ probablemente tendría una casa de campo entera de todos los animales callejeros que veo y me siento mal por! No puedo evitarlo.
6608	tristeza	Siento oír eso, amigo. ¿Por qué te mudaste?
6609	tristeza	Algunas chicas pueden romper contigo sin ninguna razón.
6610	tristeza	Mi hija menor está sufriendo de alergias este fin de semana.
6611	tristeza	Bueno, eso no es bueno. ¿Deberías ir a verlo?
6613	tristeza	Estoy tratando de vender mi casa por 89k dólares_comma_ He estado en una mala situación financiera_comma_ mi sobrino lo sabe_comma_ y ahora está tratando de comprar mi casa sólo por 75k_comma_ tratando de tomar ventaja de mi situación
6615	tristeza	Me encanta ese programa, me entristece que se acabe, debería quedarse para siempre.
6616	tristeza	¿Alguna vez has hablado con él sobre intentarlo de nuevo?
6617	tristeza	El mío también, así que conduzco hasta allí y me detengo en el estacionamiento y está completamente vacío, entonces me di cuenta de que era domingo.
6619	tristeza	Estaba en su bluetooth gritando a la persona con la que estaba hablando.
6620	tristeza	nah están siempre al borde de ir vientre hacia arriba. están jugando con los clientes para evitar que compren entradas
6621	tristeza	Sí, gracias a Dios, pero no tan cerca como mis viejos amigos de la secundaria.
6622	tristeza	Gracias_comma_ usted también. Sé cómo es. darle tiempo y las cosas se pondrán mejor.
6625	tristeza	No me gustó que mi equipo perdiera durante el partido de ayer entre Inglaterra y Croacia.
6627	tristeza	Jerry Seinfeld ya no quería hacerlo.
6628	tristeza	El Chex de Arándanos es mi favorito.
6629	tristeza	Ahora estoy en un dormitorio pero extraño tener a alguien cerca.
6630	tristeza	Hahaha_comma_ No quiero reírme, pero supongo que es joven y los niños son muy graciosos. ¿Alguien más vio lo que pasó?
6631	tristeza	Bueno, eso es decepcionante, tal vez puedas encontrar un espectáculo similar al que ver.
6632	tristeza	Ese es un buen amigo seguro. ¡Mantendría su número en marcación rápida!
6633	tristeza	Lamento que te haya pasado. ¡Espero que la reparación no te haya costado demasiado!
6634	tristeza	Siento oír que... ¿Va a ir al médico a pedir ayuda?
6638	tristeza	De alguna manera _comma_ perder un perro mascota es incluso peor que perder a un pariente. Son tan inocentes_comma_ son tan indefensos. No merecen tener que morir o sufrir nunca.
6640	tristeza	Eso suena embarazoso. ¿Qué pasó después?
6641	tristeza	Yea_comma_ Tenía eso pero recientemente mis zapatos se desgastaron y ya no los hacen. ¡Estoy tan triste!
6643	tristeza	Bueno_comma_ lo que te hace feliz_comma_ eso es lo que debes hacer. Pero_comma_ still_comma_ nunca duele al menos tener amigos platónicos :)
6644	tristeza	Oh mi palabra. Eso es como una pesadilla no una pesadilla.
6645	tristeza	¿Vas a tener otro compañero de cuarto o vas a vivir solo?
6646	tristeza	Eso es hard_comma_ especialmente estar tan lejos de la familia.
6648	tristeza	He estado sintiéndome mal últimamente.
6649	tristeza	Quizá podrían revisar las cámaras de seguridad por ti.
6650	tristeza	Tuve que dejar a mi perro cuando me mudé.
6651	tristeza	No creo que ese sea el problema, estoy preocupado por un problema de drenaje, voy a volver en un par de días.
6653	tristeza	Sé cómo te sientes, la vida es demasiado corta.
6654	tristeza	No ghosts_comma_ pero pedí pizza y me la entregué. ¡Una pizza grande para mí!
6655	tristeza	Tendría que estar de acuerdo contigo allí. ¡No confío en él para nada!
6656	tristeza	Lo siento mucho. Es difícil perder a nuestros animales. Se convierten en parte de nuestra familia.
6657	tristeza	Y ese gatito sabía que era amada, terminó triste pero me consuelan esas cosas.
6658	tristeza	No lo he visto, pero conozco a mucha gente como él.
6659	tristeza	Acabo de enterarme de que mi amiga se llevó a su ex novio de vuelta.
6660	tristeza	Me encanta por mí mismo y se vuelve tan aburrido, es sólo mi perro y yo.
6662	tristeza	Estaba triste cuando mi hermano me canceló.
6663	tristeza	Cliche como es_comma_ el tiempo cura todas las heridas y demás. Espero que usted puede encontrar a alguien tan grande como él o aprender a estar contento por su cuenta!
6664	tristeza	Puedo entender que mi trabajo no me permite hacer mucho así.
6665	tristeza	Lo siento. Supongo que algunos amigos discuten así.
6667	tristeza	Finalmente llegué a ver la película de Pantera Negra. Fue una verdadera decepción para mí. No entiendo de qué se trataba todo el bombo.
6668	tristeza	¿Cómo te sientes cuando te sientes solo?
6670	tristeza	He iniciado sesión demasiado facebook_comma_ No me siento muy a menudo y me siento un poco triste por no hablar con nadie más.
6673	tristeza	Durante Navidad hace unos años_comma_ No recibí ningún regalo.
6674	tristeza	Espero que sea así, pero realmente los echo de menos ahora mismo. No quería ir sola.
6676	tristeza	Quiero decir yeah_comma_ no puede hacer daño_comma_ ¿verdad? Estoy seguro de que estarán emocionados de conocerte y llegar a conocerte tanto como viceversa. Plus_comma_ ¿quién sabe? ¡Tu nuevo mejor amigo podría estar ahí para todo lo que sabes!
6680	tristeza	¡Creo que pronto vendrá a mi ciudad!
6681	tristeza	Hace poco me mudé a una nueva ciudad para empezar un nuevo trabajo. He estado tan ocupado que no he sido capaz de hacer nuevos amigos aquí y nadie que conozco vive aquí tampoco.
6682	tristeza	Perder a tu mascota familiar después de 10 años es una de las cosas más difíciles que he tenido que hacer
6683	tristeza	Estaba caminando por el pasillo en la escuela y resbalé y caí.
6684	tristeza	Sí, seguro que aprendí que a veces la vida funciona de una manera divertida. ¿Cuándo fue la última vez que te decepcionaste?
6685	tristeza	Un paso a la vez básicamente_comma_ Odio que no pudiera conseguir un buen médico, pero eso fue "lo mejor que el VA pudo hacer"
6686	tristeza	Todavía no... estoy enloqueciendo, pero empezaré a aplicar lugares lo antes posible.
6687	tristeza	Lo he intentado, pero aún no he tenido suerte.
6688	tristeza	Bueno... sobre hacer caballitos diarios... trabajar primero... jugar después.
6690	tristeza	No quiero caer solo, pero aún lo extraño.
6691	tristeza	Confío en mis hermanos. Rara vez me defraudan.
6692	tristeza	Siento que a veces puedo ser dominante con mi amor y sale mal con su propósito.
6693	tristeza	Sí, la tuve cuando era una gatita hace 12 años, ha sido una semana difícil para mí.
6694	tristeza	Fuera del estado, es una pena porque éramos buenos amigos.
6696	tristeza	Me sentí molesto por perder el blu ray de mi amigo.
6698	tristeza	Oh, sí, eso es demasiado frío! Siento que sientas un poco de nostalgia. Recuerda que estás fuera porque te estás mejorando a ti mismo
6699	tristeza	Sí, lo he pasado por alto desde hace algún tiempo, pero es difícil hablar de
6701	tristeza	Lamento oír eso. Recuerden a los que les importa no importa y a los que les importa no les importa
6702	tristeza	Sí, puede ser difícil, especialmente si estás en una discusión acalorada.
6704	tristeza	Me gusta estar solo, pero no sentirme mal cuando no hay nadie con quien hablar.
6705	tristeza	Sí, lo entiendo. ¡Espero que te sientas mejor!
6706	tristeza	¿Tal vez podrías invitar a alguien a tu casa y ver una película genial con ellos por una pizza?
6708	tristeza	Eso suena emocionante. ¿Cuándo te vas?
6709	tristeza	Encontré a mi gato muerto en medio de la calle.
6710	tristeza	¿Su compañía le dejó solo? ¿En qué sentido? Eso suena como una situación preocupante.
6711	tristeza	Es una pena. ¿Pero por qué estás solo?
6712	tristeza	Pasé mi primera Navidad lejos de casa en un laboratorio de computadoras trabajando solo.
6714	tristeza	Dios mío, eso es algo muy pesado en lo que pensar. ¿Le preguntaste o la enfrentaste?
6716	tristeza	Lamento oír eso. ¿Cuánto tiempo llevaba tu gato contigo?
6717	tristeza	Dicen que los perros son el mejor amigo del hombre.
6719	tristeza	Eso es desafortunado_comma_ ¿cuánto tiempo has sido amigo de esta persona?
6721	tristeza	No puedo creer que haya pasado dos horas en el coche solo para llegar a surfear y que no haya olas para ver.
6727	tristeza	He estado un poco deprimido últimamente.
6728	tristeza	Entiendo. ¿He estado allí también.. ..esperando que te pases?
6787	depresión	Sé que estoy tratando de sobrellevarlo, pero el vacío es insoportable.
6729	tristeza	Sí, pero entonces mi sobrino mayor se dio cuenta de que no tenía helado así que cogió el de la suciedad y se lo comió.
6730	depresión	Espero que le hayas hecho darse cuenta de que lo que hizo estuvo mal.
6731	depresión	Llamé a mi hermano y compartí las noticias con él, pero aún así me gustaría poder estar allí para cuidar de ella.
6732	depresión	Hace unas semanas_comma_ por lo que era bastante jarring.
6734	depresión	Tal vez un poco jaja yo estaba bastante caliente aunque ... me alegro de que resultó para mejor
6735	depresión	Tal vez también buscar en conseguir un nuevo perro_comma_ Sé que es hard_comma_ pero usted puede conseguir a través de él! Tus amigos y la familia están siempre allí también.
6736	depresión	Lamento que lo tengas, debe ser duro.
6737	depresión	Mi marido dijo lo mismo, pero es difícil.
6738	depresión	Supongo que era una opción, pero pensé que lo recordarían en algún momento.
6739	depresión	Salí a correr esta noche a pesar de sentirme súper deprimido estas dos últimas semanas.
6740	depresión	Bueno, eso es bueno. Skype es en realidad incluso mejor que tener que lidiar con toda la nasty extra de las redes sociales.
6741	depresión	Tristemente no creo que podamos estar preparados para ese tipo de pérdida.
6743	depresión	Muy bien entonces_comma_ sólo parecía una cosa muy rara para decir.
6745	depresión	Sí, estoy exhausta, mi hija está dentando, así que no ha estado durmiendo bien.
6746	depresión	Mi perro fue el número 2 en mitad de la noche adentro. A la mañana siguiente vomitó todo... era el peor montón de cosas oliendo que he olido.
6748	depresión	Si_comma_ Yo estaba bastante molesto_comma_ especialmente cuando inicialmente se niegan a devolver mi dinero.
6751	depresión	Oh_comma_ que sin duda lo hará cuando se siente el caliente_comma_ lágrimas culpables corriendo por su cara de esa fuerte_comma_ independiente_comma_ celoso lleno de bofetada!
6752	depresión	No puedo evitar estar un poco celoso. jaja
6753	depresión	Después del huracán Irma golpeó mi ciudad_comma_ Caminé por las calles vacías y vi ventanas destrozadas_comma_ árboles en el suelo_comma_ y escombros por todas partes
6754	depresión	Siento que mi hermano y yo estamos muy unidos, así que fue bastante triste no tenerlo cerca.
6756	depresión	Salí con mis amigos el fin de semana pasado, una chica se me acercó y quería mi número, pero le dije que no porque tengo novia.
6757	depresión	Oh muchas cosas_comma_ Supongo que se manifiesta en hacer que todo me ponga de los nervios. Espero que me sienta mejor mañana porque odio estar de mal humor nunca.
6758	depresión	Apuesto a que espero que el perro se sienta mejor.
6759	depresión	Lamento oír eso. ¿Has intentado animarlos?
6760	depresión	No_comma_ estamos quebrados. Vamos a salir a cenar y tal vez una película, pero el año pasado para nuestro quinto nos olvidamos de él hasta el día siguiente!
6761	depresión	¡Oh, siento mucho que te sintieras así! Espero que tu estado de ánimo mejore. ¿Tal vez ver una buena comedia?
6762	depresión	que es tan afortunado_comma_ que debe ser tan feliz que compraron ese billete
6763	depresión	Después de muchos años de depresión_comma_ parece que estoy empezando a mejorar.
6764	depresión	No es un mal consejo, tal vez debería hacer algo para quitarme la mente de las cosas, y sí, con el tiempo no será culpa de nadie, así que no debería estar pensando.
6765	depresión	Sí, no tengo mascotas ni niños, así que estoy aquí en una casa vacía.
6766	depresión	Los niños siempre pueden visitarte.
6767	depresión	Tengo en la vida real amigos _comma_ y un trabajo regular _comma_ pero debido a problemas de espalda y ciática ive hizo muchos amigos en línea considero ser como hermanos redes sociales me ha dejado hacer relaciones mientras que en la cama lol
6769	depresión	Una vez abrí mi nevera y me sorprendió ver que estaba completamente vacía.
6771	depresión	Salí con las chicas y no engañé a mi amigo.
6772	depresión	Lo sé, pero creo que estamos destinados a quedarnos con nuestros primeros amores honestamente, pero tal vez eso es demasiado idealista.
6773	depresión	Mi hermana estaba un poco deprimida, así que compré su regalo para animarla.
6774	depresión	Fue por un tiempo, pero estaba demasiado tranquilo para mí! Me he acostumbrado al ruido.
6777	depresión	Me siento viejo ahora, viejo e inalcanzable.
6779	depresión	Hey_comma_ usted no puede quejarse de eso! Quién sabe_comma_ usted puede terminar usando sus habilidades para ganar el premio mayor.
6780	depresión	Oh_comma_ que habrías estado tan emocionado y luego decepcionado! Lo siento!
6781	depresión	¿Tiene familia a la que puedas llamar para ver cómo está?
6783	depresión	sí amigo el mundo es un trip_comma_ hice muchos amigos a lo largo de los años en línea y cuando me encuentro con ellos me aseguro de ir a ellos y chit chat y dar la mano_comma_ nunca se sabe cuando alguien va a morir _comma_
6784	depresión	Yo bombardeé tanto en mi primer intento en el SAT que no hablé durante una semana y pagué 150 dólares por un curso de preparación
6786	depresión	Recibí un número equivocado anoche a las 2 de la mañana.
6789	depresión	Gané una subasta de almacén el lunes pasado y encontré el viejo ojo de cristal de mi abuela en un baúl de vapor dentro del cobertizo. Realmente me recordó a ella y lo mucho que la extraño.
6790	depresión	Pero el buen amor puede ser una factura... si sabes a lo que me refiero.
6791	depresión	Debes haber sido muy feliz cuando regresaron a casa.
6793	depresión	Siento mucho que te sientas así, tal vez deberías hablar con alguien en quien confíes, un miembro de la familia o un amigo.
6794	depresión	Lo siento_comma_ pero todavía debe tratar de permanecer positivo al respecto
6795	depresión	Rita May solía meterse conmigo sacándolo y mostrándome su ojo vacío sólo para reírse mientras se emborrachaba de bourbon.
6796	depresión	Después de sentirme deprimido por días_comma_ me tomé el tiempo para sentarme afuera bajo el sol y tener una agradable charla con mi mamá.
6797	depresión	Ahora trato de mantenerlo con moderación, pero incluso eso es difícil.
6798	depresión	Cuando mi abuela murió, lo perdí un poco. Me encerré en mi habitación por un tiempo.
6799	depresión	Oh, vale... ¿era eso incluso una tentación para empezar?
6800	depresión	Bien, es importante ser abierto sobre todo el tema. ¿Lo está aceptando?
6801	depresión	¿Aún le has dado una buena propina?
6802	depresión	¿Hasta dónde acabaste corriendo esta noche?
6803	depresión	ese es el problema no hay nadie con quien pueda hablar o compartir con
6805	depresión	Odio cuando es tarde en la noche y sólo soy yo viendo T.V. tan solo.
6806	depresión	Es muy difícil ir al hospital a visitar a mi abuela.
6807	depresión	¿Cómo es que ustedes no usan las redes sociales? Supongo que lo entiendo, pero siento que en su caso podría ser un gran positivo!
6808	depresión	Creo que incluso ayudaría a reducir las tasas de delincuencia.
6809	depresión	¿Te imaginas cómo me hizo sentir eso?
6810	depresión	¡Eso suena tan emocionante! ¡Felicidades!
6812	depresión	Yo también estoy muy preocupada por él.
6813	depresión	Apuesto a que te sentiste muy mal. ¿Terminaste diciéndole la verdad?
6815	depresión	Si_comma_ 6 puntos totales en mi cara y cabeza. Pero consiguió un montón de drogas gratis así que todo estaba bien
6816	depresión	Fui al cine sola, fue bastante deprimente.
6818	depresión	Gracias. Creo que es un logro de toda la ciudad.
6819	depresión	¿No vas a disfrutar menos del caos?
6820	depresión	Sí, espero que no tengamos otro de esos otra vez.
6821	depresión	Tengo un son_comma_ es definitivamente agradable tener un poco de paz y tranquilidad.
6822	depresión	Me deprime ver a personas sin hogar. Ojalá pudiera ayudarlas, pero también estoy pasando por momentos difíciles.
6823	depresión	Wow, así que no me siento tan mal ahora...
6826	depresión	Espero que te sientas mejor pronto.
6827	depresión	¡Tienes que recuperarlos aunque no sea el día de los tontos de abril!
6828	depresión	A veces no lo tenemos, Dios lo sabe.
6829	depresión	Me avergüenza decir que no sigo la política muy de cerca.
6830	depresión	Awww_comma_ Entiendo. Los perros son geniales para estar cerca y son súper amigables.
6831	depresión	Parece que vives en una gran comunidad.
6832	depresión	yah_comma_ la próxima vez recuérdales antes para que no te sientas perturbado
6833	depresión	Oh_comma_ ya han hecho el sorteo para eso?
6834	depresión	Espero que te sientas mejor ahora y que al menos lo hayas pasado bien mientras estabas de viaje.
6835	depresión	Sí, fue muy molesto, no me creerían cuando les decía que era el número equivocado.
6836	depresión	Las últimas cifras económicas que muestran la menor tasa de desempleo en más de una década me hacen sentir esperanzada de las políticas de Trump
6837	depresión	Buena esperanza de que ganes _comma_ mal estar mirando esto más lejos
6838	depresión	Un número aleatorio no dejará de llamarme a mí, incluso después de que los bloqueé. ¡No puedo soportarlo!
6839	depresión	Yes_comma_ cuando me enteré de que mi marido me estaba engañando.
6840	depresión	Estaba en una despedida de soltero con mis amigos, una chica quería mi número, pero le dije que ya tengo una gran chica en casa.
6841	depresión	No pensé que me golpearía mucho, sentí que estaba preparado.
6844	depresión	En serio, fue desgarrador porque éramos mejores amigos.
6845	depresión	Sí, eso es cierto. La ausencia hace que el corazón crezca más cariñoso--esa es la declaración más verdadera jamás hablada. Yo soy uno de los afortunados que tiene buenos padres que desearía poder estar alrededor todo el tiempo. Son graciosos_comma_ que no nag_comma_ que apoyan y animan_comma_ y siempre perspicaz.
6851	depresión	Es inmaduro y molesto porque he terminado.
6852	depresión	Ella te cuidó cuando eras pequeña, así que sólo tiene sentido que quieras devolverte el favor.
6853	depresión	Lo hizo dos veces antes de creerme que no había Bret allí.
6854	depresión	Oh yeah_comma_ saber que se fueron por razones positivas y tener redes sociales para mantenerse en contacto ayuda mucho.
6855	depresión	Suena divertido. ¿Con quién fuiste?
6856	depresión	Mi hija fue a un viaje de misión a una zona que está muy deprimida, pero trajo algo extra a casa con ella.
6857	depresión	Suena como la aventura que tuviste, debes sentirte orgulloso de ti mismo.
6859	depresión	Siento que he perdido mucho tiempo hoy porque alguien bloqueó mi coche después del trabajo y no podía irme.
6860	depresión	Puedo ver por qué es aún más duro para ti cuando se van. Eso es maravilloso que sean una parte de tu vida. ¡Cuídate y sal con amigos pronto para alegrar tu espíritu!
6861	depresión	Dormí todo cuando pude o fui a visitar a mi mocoso.
6863	depresión	Vaya. Ya has vivido gran parte de tu vida. Tengo 25 años y estoy a punto de empezar la mía. Espero que esté llena de niños como los tuyos.
6864	depresión	Tener toda la casa para ti mismo a veces no es tan bueno como puede parecer!
6865	depresión	He tenido una ruptura recientemente. Me siento tan vacío
6866	depresión	Sí, tienes razón, seguir adelante fue difícil, pero conocer a alguien nuevo lo hace mucho más fácil.
6867	depresión	Soy nueva en esta ciudad, así que tampoco conozco a nadie.
6868	depresión	Fortnite es un juego libre_comma_ y el número 1 jugado juego. los desarrolladores son genios
6869	depresión	Eso es cierto y tampoco es una buena señal si un policía decide detenerte.
6870	depresión	No dudo que te sientas bien contigo mismo. ¿Estás recibiendo la suma global de los pagos mensuales?
6871	depresión	Toda mi familia está fuera de la casa por unos meses.
6873	depresión	¿Qué te parece conseguir el número de la chica?
6874	depresión	Antes de conocer a mi novia y amigos_comma_ estaba muy deprimido y solo
6876	depresión	Qué gracioso, ¿no suele ser una buena broma?
6877	depresión	Hmmm_comma_ Supongo que usted podría buscar el agujero durante el día y tratar de parchearlo cuando los murciélagos vuelan hacia fuera para la noche? No soy un experto en murciélagos lol.
6878	depresión	¡Oh, Dios mío!! ¡Qué irritante! Espero que no hayan vuelto a llamar.
6880	depresión	Lo siento. ¿Cuánto tiempo llevaban juntos?
6881	depresión	No creo que pudiera hacerle eso a mi novia. Me gusta demasiado para ser una chica al azar.
6882	depresión	Cuando oí que Anthony Bourdin había tomado su propia vida, yo estaba tan sorprendido y molesto. Él dio tanto placer a mucha gente, pero era miserable en su propia vida.
6883	depresión	Por favor, no se rían, pero en realidad lloré al final no pude detener el agua funciona
6884	depresión	Eso no es nada de lo que deba deprimirse.
6885	depresión	Eso es molesto. ¿Dicen algo cuando respondes?
6886	depresión	He estado luchando con una erupción de mi artritis reumatoide después de haber tenido un período tan largo de sentirse bien. Es deprimente estar en la cama todo el día y fallar a su familia en lo que usted necesita estar haciendo.
6887	depresión	¡Oh, trabajo muy duro! Tienes que trabajar tu trasero fuera para llegar a cualquier lugar_comma_, ¿verdad?
6888	depresión	¡Estoy tan contento de que tengas que visitarlos! Sé cómo te sientes al estar lejos de la familia y solo en casa. Toma en serio que eres amado por tu familia y amigos incluso cuando no están cerca.
6889	depresión	el otro día por primera vez vi la película logan _comma_ todo el asunto era muy deprimente este súper héroe fuerte ahora conduciendo una vieja limusina en México _comma_ y él se cae a pedazos jeez
6890	depresión	Estaría furioso, empezaría por darle una bofetada en la cara al azar en la cena, eso debería ser un buen segway en la conversación.
6891	depresión	No lo sé, pero incluso tengo fotos de mi gato y algunos Funko Pops en ese desk_comma_ y la que está a mi lado nunca se usa.
6892	depresión	Es horrible. ¡Realmente desearía que se destinaran muchos más recursos a las instalaciones de salud mental y asesoramiento en este país!
6893	depresión	Wow_comma_ que debe ser desagradable
6894	depresión	¿Alguna vez has hablado con alguien más al respecto? Siempre es un alivio hablar de las cosas.
6896	depresión	Aún no me gusta, siento este nido vacío.
6900	depresión	¿Tienes alguna idea de la ruptura? ¿Pensaste en ello?
6901	depresión	Eso es bueno_comma_ que son difíciles de encontrar
6902	depresión	Me imagino la soledad que alguien puede experimentar.
6903	depresión	Supongo que se va por la noche para ir a comer coma puesto que aún está vivo.
6904	depresión	Hay tanto que podríamos estar haciendo para ayudar a los necesitados y, sin embargo, nuestros políticos (¡en ambos lados!) están ayudando a los ricos y a las corporaciones - es asqueroso.
6906	depresión	Pensé que tal vez un baño podría hacerle sentir mejor y el chico tenía razón! después jugó durante 10 minutos! Sólo está envejeciendo.
6908	depresión	Siento que soy el hombre cada vez que consigo el número de una chica linda. ¡Me hace un poco menos desesperado después de romper con mi ex!
6909	depresión	Realmente es genial para mí. No puedo imaginar estar con nadie más.
6910	depresión	Vaya, felicidades y mantenlo así, sé que me ayuda a mantenerme muy ocupado.
6911	depresión	Aunque entiendo cómo te sientes. Me sentiría sola pero definitivamente haría algo divertido como jugar a videojuegos o ver películas.
6912	depresión	Cuando mi madre se enfermó yo también me siento mal.
6913	depresión	Eso es fiel_comma_ eres un buen tipo
6914	depresión	Eso suena emocionante. ¡Asegúrate de que ella esté de acuerdo con todo antes!
6915	depresión	He oído hablar de ese juego. ¿Es un juego de rol?
6917	depresión	Murió en un accidente automovilístico.
6918	depresión	Sí, en vivo, tenía caminos cerrados durante semanas tratando de arreglarlo todo.
6919	depresión	Salí con unos amigos hace un par de fines de semana y conocimos a un grupo de chicas. Uno me pidió mi número pero le dije que tengo una novia y no la di.
6921	depresión	Yo también_comma_ la vida se ha puesto mucho mejor
6922	depresión	¿Tienes algún regalo especial en mente para ellos?
6923	depresión	Sí, tengo una gran chica, no tengo razón para estar con otras chicas.
6924	depresión	Mi padre murió en November_comma_ me ha hecho sentir vacía desde entonces.
6925	depresión	Mi hermana acaba de perder a su bebé a las 18 semanas. Todos estamos de duelo y estoy tratando de apoyarla de cualquier manera que pueda. Ser una madre yo mismo_comma_ Me siento tan deprimido y triste por ella.
6926	depresión	¡Sí, estoy de acuerdo! Me siento tan impotente estando en casa sola.
6927	depresión	Ellos me habían preguntado si quería entrar con ellos_comma_ y dije que no. Me arrepiento de que ahora_comma_ realmente podría haber utilizado una parte de ese dinero.
6928	depresión	Mis amigos me abandonaron - algunos amigos que son.
6929	depresión	Siempre trato de darles unas monedas aquí y allá.
6932	depresión	Los amigos verdaderos pueden ser probados en tales situaciones. Es bueno para usted tener tales amigos. Es muy raro tener tales amigos.
6935	depresión	Espero que algún día puedas encontrar una solución y volver a ser el viejo tú.
6937	depresión	Me dijeron lo mismo, pero soy adicta, me deprimo cuando me agoto.
6938	depresión	Mi último año no fue tan bueno desde que mi hermano se fue a la universidad ese mismo año.
6940	depresión	Dang_comma_ eso es duro. Como una doble dosis de tristeza. Mi novia y yo estamos a larga distancia_comma_ así que sé cómo va eso. ¿Hay alguna manera de que todavía puedas mantenerte en contacto con ellos?
6941	depresión	Apuesto a que era una persona especial.
6942	depresión	Si_comma_ Compré un montón de entradas para tratar de ganar_comma_ así que me siento triste por eso.
6943	depresión	¡Sé que puedo poder a través del trabajo hoy!
6944	depresión	Deben tener algo contra los camiones.
6945	depresión	Sólo un poco de coma desde que estaba cerca de otros gatos por primera vez. Creo que era más un desastre de lo que ella era sin embargo. La casa parecía tan vacía sin ella.
6947	depresión	Estaba tratando de ganar una tarjeta de regalo en la rifa de trabajo concurso de entradas_comma_ y perdí por un número!
6948	depresión	Me encanta mi perro también_comma_ ella es realmente dulce. Bueno, excepto que mi perro no escucha_comma_ así que supongo que tu perro le gana a mine_comma_ lol.
6950	depresión	Si alguna vez te encuentro te tiraré unos cuantos dólares a tu manera. Todos tenemos que ayudarnos en este mundo duro.
6951	depresión	Me siento horrible, hice algo malo.
6952	depresión	Más bien no quieren rodar con un montón de latas de cerveza vacías en su viaje.
6953	depresión	Es tan extraño ir de una casa de 8 y ahora abajo a 5 con 2 casi listo para salir. Mi más joven acaba de empezar la escuela secundaria. Me imagino 4 años más y será sólo yo.
6954	depresión	Lo siento, podrías buscar a un profesional con quien hablar o intentar conocer gente nueva.
6955	depresión	Mi hermana pasó por algo similar el año pasado y puedo decirte que te ayudará mucho pasar tiempo con ella tan a menudo como puedas.
6956	depresión	Entiendo, se llevó a mi hija con ella.
6957	depresión	Me siento un poco mal me olvidé de la comida para pájaros este fin de semana. Las aves y ardillas se reúnen en mi línea de la cerca cuando todo está vacío :(
6958	depresión	Ojalá pudiera quedarme hasta tarde y ver la televisión sola algunas veces. No tengo tiempo a solas.
6960	depresión	Yup_comma_ no fue divertido en absoluto.
6961	depresión	Ganar esos enormes botes es siempre una maldición. Ve por una victoria más pequeña :)
6962	depresión	Mi cumpleaños fue ayer. Todo el mundo parece haberlo olvidado. No tuve un solo cumpleaños feliz de ninguna familia o amigos. Pensé que era realmente deprimente.
6963	depresión	Me sentí increíble. Estoy tan feliz de haber sido capaz de empujarme por el camino correcto.
6964	depresión	Me encanta el Dr. Pepper. Es tan difícil para mí mantener el peso bajo si sigo bebiendo.
6966	depresión	Fue a ser mimado por nuestros primos :) Pero la casa se sentía tan vacía sin él.
6968	depresión	He intentado llamar y mandar mensajes de texto, pero ella no responde. Estoy tan triste porque no quiero que haga nada loco...
6969	depresión	Lloro cada vez que veo perros en TV_comma_ siempre me pone triste.
6970	depresión	Siento oír eso. ¿Qué decidiste hacer?
6971	depresión	Me pidió el número y me envió un mensaje de texto, era preciosa, no podía creerlo.
6973	depresión	Sí, eso parece lo mejor que puedes hacer.
6974	depresión	Sólo tengo 2-3 amigos cercanos con los que me asocio estrechamente. Creo que ese es el número ideal uno debería tener
6975	depresión	Oh, genial, debería comprobarlo, me gusta ese tipo de juego.
6977	depresión	No tuve tiempo de asustarme. Sucedió tan rápido que reaccioné. La policía llegó cuando la mitad de mi camisa estaba empapada de sangre.
6978	depresión	Eso es muy agradable tener a alguien dando apoyo.
6980	depresión	Espero que esté de vuelta, la mía ya no vive conmigo y me gusta la tranquilidad.
6981	depresión	Hago todo lo posible para asociarme sólo con lo mejor de la gente.
6983	depresión	Acabo de llegar a Vietnam, cuando estaba en Tailandia conocí a tanta gente que no puedo dejar de pensar en casa.
6984	depresión	Parece que tenemos algo en common_comma_ cuando camino por mi house_comma_ las habitaciones están vacías.
6985	depresión	Me fui de viaje con unos amigos, pero cuando volví a casa no me sentí muy bien.
6986	depresión	Apuesto a que la construcción constante no ayudó en absoluto.
6987	depresión	Sí... y también me haría quedar muy mal.
6988	depresión	Yes_comma_ Yo a_comma_ se refiere al perro animal_comma_.
6989	depresión	Me pregunto si debería confesarlo y decírselo a mi novia, pero tengo miedo de su reacción.
6990	depresión	Así que hoy estaba fuera para almorzar y la camarera estaba siendo súper amable conmigo y llamándome cariño y pensé que ella estaba siendo amable conmigo sólo para conseguir un tip_comma_ pero adivina lo que pasó
6991	depresión	Es genial que el desempleo haya bajado.
6992	depresión	Yo también estoy en ese barco, puede ser muy difícil estar sola.
6993	depresión	Vaya, eso es horrible. Tenía piojos en la escuela.
6995	depresión	¡Mi prometido y yo celebramos nuestro sexto aniversario el lunes!
6996	depresión	¡Enhorabuena por esa inesperada sorpresa!
6997	depresión	Hay Ton's online_comma_ y saber más sobre computadoras realmente puede ayudar a cualquier profesión.
6998	depresión	¿Siempre con la familia? Supongo que es una bendición y una maldición.
6999	depresión	Fui al parque sola, estaba bastante deprimida.
7000	depresión	¡Mantente fuerte! Esperemos que en el futuro pueda tener un bebé sano y ser capaz de seguir adelante con esta tragedia.
7001	depresión	Me gustaba mucho Logan, era un tipo diferente de película de superhéroes, más sobre la lucha que nada.
7002	depresión	Casi nada se siente tan bien como la seguridad financiera.
7003	depresión	¡Si mis amigos no me hubieran cogido, aún estaría en el fondo!
7004	depresión	Acabo de llegar a un nuevo país después de viajar durante dos meses. No hay mucha gente en el nuevo lugar que me quedo. Estoy empezando a extrañar a mis amigos y a casa.
7005	depresión	Sí y con suerte nadie resultó herido.
7007	depresión	Sí, hacen que la vida valga la pena.
7008	depresión	Mi marido no regresará durante un mes por trabajo y estoy aquí en la casa sola.
7009	depresión	Mis amigos me abandonaron. ¡Algunos amigos son!
7010	depresión	¿Alguna vez te sientes triste por las cosas en la vida?
7011	depresión	Bueno, feliz cumpleaños. ¿Lo pasaste bien?
7013	depresión	Siento mucho tu pérdida, es tan difícil perder a un padre.
7015	depresión	Estoy bastante deprimido porque llevo años soltero.
7016	depresión	¡Piojos - ella trajo de vuelta LICE! Yo estaba tan avergonzado por it_comma_ a pesar de que yo sabía que ella había recibido de los niños que ella fue a servir. Por supuesto, entonces yo estaba triste por esos niños no tener a nadie cuidar de eso para ellos.
7017	depresión	True_comma_ pero sería divertido gastar ese dinero.
7018	depresión	Recientemente me enteré de que estoy teniendo el bebé número 4.
7020	depresión	Dos de mis mejores amigos se mudaron recientemente no muy lejos uno del otro. Me dejó sintiéndome un poco vacío.
7021	depresión	Siento que si hay una cosa igual o mayor que el sexo es ver todas mis cuentas pagadas_comma_ deuda inexistente_comma_ ingresos mucho mayores que los gastos y un buen cheque de grasa de las declaraciones de impuestos al final del año.
7022	depresión	Estoy muy decepcionado por la forma en que va el discurso político en nuestro país. Los principales partidos son tan abiertamente hostiles entre sí.
7024	depresión	Lo hemos cambiado varias veces y nada está funcionando realmente. Es tan frustrante. Sólo quiero volver y no puedo tenerlo.
7025	depresión	Eso está bien. Siempre y cuando ustedes dos son felices con el otro_comma_ eso es lo más importante!
7026	depresión	¿Alguna vez te rompieron el corazón?
7027	depresión	Tenemos una chica nueva en clase ayer y apuesto a que mis amigos que podría conseguir su número! Digamos que el almuerzo estaba en ellos.
7028	depresión	Oh, eso suena aún más duro. Es mucho tiempo pero espero que pase por aquí para ti y tu maridito vuelva a casa de nuevo.
7029	depresión	Así que mi primer día de universidad mi novia decidió romper conmigo.
7030	depresión	Eso suena solitario. ¿Por qué fuiste solo?
7031	depresión	¡Estoy exhausto y me siento mentalmente agotado también, pero me encanta hacer dinero para mi futuro!
7032	depresión	Fue tan extraño sin ella y los niños aquí en la casa.
7033	depresión	Creo que nunca sabemos realmente lo que está pasando dentro de la mente de la gente. Celebridades como Anthony y Robin Williams parecen vivir una buena vida_comma_ pero en realidad_comma_ están sufriendo.
7034	depresión	wow!! que suena horrible! No puedo creer que ella incluso trató de conseguir su número! ¿se lo diste? jajah
7036	depresión	Realmente me siento deprimida a veces cuando me doy cuenta de lo mal que están mis habilidades tecnológicas.
7037	depresión	De hecho, necesitamos estos recursos para sacar a la gente perturbada mentalmente de las calles y conseguirles la ayuda que merecen.
7039	depresión	Si_comma_ ella y yo no usamos las redes sociales_comma_ pero puedo imaginar que eso sería realmente útil en tu caso. Bueno_comma_ Me alegro de que al menos tengas eso. Y tal vez te abra la posibilidad de conocer gente nueva_comma_ también.
7040	depresión	Enhorabuena. Espero que consigas un aumento.
7041	depresión	Bueno, no nos gusta la atención innecesaria y no nos gusta hablar de nosotros mismos. Sólo nos gusta espabilar entre nosotros y eso es todo. Y hablar por teléfono, por supuesto.
7042	depresión	Por lo menos las universidades están a sólo 3 horas de distancia.
7043	depresión	Antes de que tuviera mi perro, mi vida se sentía vacía. ¡Ahora es mi mejor amigo!
7045	depresión	¿Has visto alguna recientemente? Es realmente triste_comma_ lo que más me atrae es escuchar acerca de los osos negros que son golpeados.
7046	depresión	¿Te dio una razón por la que ya no te amaba?
7047	depresión	No_comma_ Acabo de parar y dejar que todo se desvanezca.
7048	depresión	que es true_comma_ que es cojo aunque
7049	depresión	Lo sé, pero estoy tan orgullosa de mí misma.
7050	depresión	Felicidades, voy a tener gemelos esta semana.
7051	depresión	Es como estafas telefónicas, pero creo que voy a cambiar mi número de teléfono.
7054	depresión	Yup_comma_ pero lo que no me gusta de esa edad es tener que permanecer despierto toda la noche!
7055	depresión	Lo siento otra vez! Espero que usted conseguirá alivio de esta tristeza. Por favor, concéntrese en sus intereses para desviar su mente de esto.
7058	depresión	Tenía que cumplir ciertas metas atadas a mi compensación y pensé que los golpearía y lo hice.
7059	depresión	¿Qué país? Si no te importa compartir... Estoy en el sur de Texas y me encanta :)
7060	depresión	¡Lo siento por eso! ¡Si, coma, fue algo terrible despertarse!
7062	depresión	Puse un sobre vacío en la cesta de la colección en la iglesia.
7065	depresión	No, pero deseo que algún día después de casarme tenga la mía. ¿Te gustan los niños?
7066	depresión	Mi marido volvió a salir con sus amigos esta semana por tercera vez.
7067	depresión	Pero nunca pensé que me cerraría tanto.
7068	depresión	Eso es duro. Tengo dos hermanos mayores_comma_ así que sé cómo es eso. Estamos separados por cuatro y ocho años_comma_ respectivamente_comma_ así que no estábamos tan cerca como ustedes dos parecen ser_comma_ pero siempre me gustó tenerlos alrededor.
7069	depresión	Lo siento. Estoy seguro de que estará a salvo.
7070	depresión	Mi madre consiguió otro trabajo y mi hermano se fue a la universidad así que la casa estaba tan vacía.
7071	depresión	Una o dos veces. ¿Qué pasó para hacerte preguntar?
7073	depresión	Suena como una buena adición en tu vida.
7074	depresión	Estoy deprimido la mayor parte del tiempo. Voy a terapia y tomar medicamentos.
7075	depresión	Bueno, espero que te escuche esta vez y consiga ayuda.
7076	depresión	Empieza a pasar el rato con tus amigos y disfruta de la vida.
7077	depresión	Un grupo de compañeros de trabajo que juegan los mismos números de lotería cada semana ganó $100_comma_000 en la selección 6 la semana pasada.
7078	depresión	Ago 2016_comma_ acabamos de volver a nuestra casa
7080	depresión	Te escuché. Tuve la misma experiencia después de sólo 5 años.
7083	depresión	De hecho. Muchos criticaron sus políticas pero como parece que están dando sus frutos últimamente
7084	depresión	Sip :) pensó que un cheque por cuenta propia iba a llegar tarde... pero llegó el lunes por la mañana era todo there_comma_ y pagó el alquiler por primera vez con el 100% de los beneficios por cuenta propia.
7086	depresión	Es una tercera persona de combate Royale Shooter
7087	depresión	Sé que es un bombardero. Debes haber estado tan enojado.
7088	depresión	Me encanta ver a una chica hermosa en un bar derribar 5 chicos_comma_ y luego terminar dándome su número...me hace sentir bastante superior jajaja
7089	depresión	Mi novio me dijo que dejó de beber, pero acabo de encontrar un montón de botellas de licor vacías que se escondió en su habitación.
7090	depresión	Consíguete un amigo con quien quedarte un par de meses.
7091	depresión	Malo al principio_comma_ pero bueno para encontrar a alguien mejor_comma_ es difícil encontrar a alguien sin embargo.
7092	depresión	Gracias por tu amable words_comma_ significa mucho en realidad. Y sí la brisa fresca se sintió tan reconfortante_comma_ cambió por completo mi estado de ánimo!
7093	depresión	Usé mis habilidades para elegir los números ganadores en la lotería hoy. Me siento muy bien conmigo mismo.
7095	depresión	Cuando mi abuela estaba viva era tan desgarrador verla con dolor, se rompió la cadera justo antes de morir y no pudo recuperarse.
7096	depresión	A veces la vida puede estar tan ocupada que puedes perder la noción de cosas así.
7097	depresión	Supongo que encontró a alguien más.
7220	depresión	muy sombría tal vez tengamos algún tipo de candidato de gracia salvadora.
7098	depresión	Quiero engañar a mi mayordomo para que piense que ganó la lotería. He grabado los números ganadores de la lotería local y voy a comprar un boleto con los mismos números y se lo voy a dar a mi mayordomo.
7099	depresión	No_comma_ y la hizo sentir horrible porque pensó que no era suficiente para él. Al final_comma_ no valió la pena.
7100	depresión	Mi padre se fue ayer para su despliegue en Afganistán.
7101	depresión	Uno de mis amigos parecía tan malo con las mujeres pero al azar consiguió una novia.
7102	depresión	Mi gato de 15 años acaba de morir. Me siento tan vacío y abajo en los basureros sin él.
7103	depresión	Gracias_comma_ Tengo la esperanza de que ahora puedo reiniciar mi vida donde lo dejé antes de mi depresión. Voy a completar mi BA en unos meses.
7104	depresión	La escena con su hija era bastante triste.
7105	depresión	Me quedé a ver si se las comía todas, me impresionó mucho.
7106	depresión	Me encanta el zumbido de descubrir el dinero que no sabía que tenía_comma_ ya sea por el trabajo duro o simplemente buena suerte ... me pone en un buen humor cada vez
7107	depresión	Sí, es lo peor tener a alguien en el hospital.
7108	depresión	¡Espero que se merezca a la persona fiel que eres!
7109	depresión	Eso es realmente un desastre. ¿Fue al menos una buena película?
7110	depresión	Siempre puedes darles algo de dinero una vez que te pongas de pie. Sólo mantén la cabeza arriba - las cosas mejorarán.
7112	depresión	Lamento mucho oír eso. Me alegro de que encontraras gente con la que contar.
7114	depresión	Anoche fui a un bar de deportes después del trabajo y tomé unas copas.
7115	depresión	Vaya, eso es increíble. ¿Cuál era su nombre?
7116	depresión	Me deprimo mucho al ver a un asesino cuando conduzco, una forma tan triste de ir.
7117	depresión	Fui solo pero conocí a una chica y conseguí su número, la cosa es que tengo novia.
7120	depresión	Eso suena como el remedio perfecto para sentirse abajo. Salir al sol y fuera de la casa/cama es tan bueno. Siento que estés luchando con la depresión. Lo entiendo.
7121	depresión	Oh, siento que estés pasando por eso. ¿Has hablado de cambiar tu medicación con tu médico?
7122	depresión	Si_comma_ Vi uno esta mañana. Se estaba pudriendo y los cuervos se alimentaban de it_comma_ tan triste...
7123	depresión	Te siento, pero a veces la tentación es buena consigue el corazón bombeando
7124	depresión	Fui a vaciar la basura afuera y la lata estaba cubierta de gusanos.
7126	depresión	Lanzo el caber y el martillo pesado.
7127	depresión	Estaba tan emocionada viendo los números dibujados, pero no, no gané. ¡Pero alguien lo hizo! Estoy seguro de que eran felices.
7128	depresión	Sí, sí, sí, sí, sí, sí, sí, sí, sí, sí, sí, sí, sí, sí, sí, sí, sí, sí, sí, sí, sí, sí, sí, sí, sí, sí, sí, sí, sí, sí, sí, sí, sí, sí, sí, sí, sí, sí, sí, sí, sí, sí, sí, sí, sí, sí, sí, sí, sí, sí, sí, sí, sí, sí, sí, sí, sí, sí, sí, sí, sí, sí, sí.
7129	depresión	Echo de menos a mi vieja mascota dog_comma_ Me siento tan vacía sin ella alrededor
7130	depresión	Pedí un teléfono nuevo la semana pasada_comma_ y cuando la caja llegó aquí estaba vacía.
7132	depresión	Hay un montón de cosas en línea. No, estoy terminando la universidad para un título de ciencias naturales lol.
7134	depresión	Yes_comma_ y mi número estaba uno lejos del número ganador!
7135	depresión	Siento lo de esa coma que podrías haberles recordado a los perharps.
7137	depresión	Mis compañeros de trabajo siguen siendo clasificados como el número 1 en work_comma_ pero sé que está haciendo el trabajo sucio para obtener tal calificación.
7141	depresión	Compré una rifa de 50-50 en la feria hace unas noches.
7142	depresión	Eso apesta, ¿te sientes mejor ahora?
7143	depresión	Siempre quise tener más, pero no estaba destinado a ser
7144	depresión	Fui a la gasolinera más cercana y tomé prestado su bote de basura. Es una mala idea conducir con una cama de camión llena de latas de cerveza.
7145	depresión	¡Pobre cosa, no es justo! ¡Los conductores tienen que tener cuidado!
7146	depresión	Me lo dieron justo allí en el 7-11. No gané el gran uno_comma_ sólo mi dólar back_comma_ pero es mejor de lo que normalmente hago!
7147	depresión	Sé que lo que hace que sea más difícil no tenerla alrededor de_comma_ sin compañía
7151	depresión	Era_comma_ lo peor era tener que a través de pictures_comma_ mantas de bebé_comma_ anuarios...básicamente todo
7153	depresión	Tengo que arriesgarme por la galleta.
7154	depresión	En realidad me hizo bien me motivó y con la clase mi puntuación me consiguió una beca
7155	depresión	Espero que seas capaz de seguir adelante y ser feliz.
7156	depresión	Debe haber un agujero en alguna parte de la habitación, tenemos muchos más murciélagos de lo normal volando por la propiedad este verano.
7158	depresión	Bueno, eso es justo. Si él los tira, tiene que estar dispuesto a que ellos le tiren a él también.
7159	depresión	Alguien tiró un montón de latas de cerveza vacías en la cama de mi camión.
7221	depresión	Lo entregué y no hicieron nada porque no les importa. Les ayuda a generar dinero también.
7161	depresión	Gracias. Yes_comma_ enfermedad crónica puede ser muy difícil. Trato de ser positivo porque sé que hace una diferente en mi salud para mantenerse optimista. Pero esta bengala vino de repente y su horrible estar de vuelta en la cama.
7162	depresión	Debe de haber tenido mucha hambre. ¡Esos son muchos huevos!
7163	depresión	¿Alguna vez has tenido uno de esos momentos en tu vida que no tienes ni idea de cómo sigues vivo?
7164	depresión	Terminamos nuestro año fiscal en mi trabajo recientemente y tuvimos revisiones de rendimiento alrededor del final de la misma.
7165	depresión	¿Trabajas en la industria de la tecnología? Siempre puedes tomar una clase.
7166	depresión	Me sentí muy calmada porque estaba trabajando con números.
7168	depresión	mientras camino a través de mi casa_comma_ las habitaciones están vacías_comma_ No hay nadie allí para mí
7170	depresión	Sí, decidimos junto con nuestras mentes y sé que llego a casa y me siento tan distante del mundo.
7171	depresión	Vivo en casa sola con mi cat_comma_ pero ella tuvo que mudarse por una semana cuando estábamos haciendo alguna construcción.
7172	depresión	¡Eso es increíble! Me alegro de que haya funcionado.
7173	depresión	Hoy recibí malas noticias de mi médico. :( Todo lo que quiero hacer es llorar.
7174	depresión	Me siento de la misma manera, es bueno saber que trabajas duro por tu dinero.
7176	depresión	Tuvimos una inundación enorme aquí_comma_ el río desbordado y yo tenía más de 5 pies en mi casa_comma_ Todavía no sé cómo más gente no murió en él.
7179	depresión	Una vez_comma_ en una casa Waffle cerca de Memphis_comma_ Escuché a un hombre pedir 15 huevos demasiado fácil.
7180	depresión	Siento oír eso, es una manera horrible de hacerlo.
7182	depresión	Me encanta eso también! Nada mejor que dinero inesperado! ¿Te ha pasado esto recientemente?
7183	depresión	Mi consejo no se apresura a ser padre. ¿Cuándo desea casarse?
7184	depresión	Dijo que ya no me amaba durante 2 semanas que no hice ninguna tarea ni siquiera fui a clase la mitad del tiempo durante esas semanas.
7185	depresión	Estaba sentado junto a una chica en el autobús de tránsito y expulsó gas y apestaba tanto que la persona del otro lado de ella vomitó _comma_5 minutos más tarde tuvo el descaro de tratar de coquetear conmigo y trató de conseguir mi número de teléfono.
7186	depresión	Realmente apreciar su perspectiva. Eso es impresionante. Los amigos en línea son tan buenos. Estoy con usted allí. Espero que las cosas se mantengan bien con yoou
7187	depresión	Sólo 1,13 km en unos 6 minutos y medio_comma_ que es terrible, pero solía correr por la noche hace unos tres años. Prometí 5 minutos por kilómetro_comma_ y sé que puedo volver a la forma!
7188	depresión	Eso es genial, estábamos encantados porque no sabíamos si íbamos a tener más y la naturaleza acaba de decidir por nosotros.
7189	depresión	No estoy seguro de que le guste ser el blanco de bromas pero le gusta bromear conmigo y esta broma es vengarse de él por una broma que me hizo a mí y a mi primo.
7191	depresión	Eso es triste, quizás estabas destinado a estar con tu ex.
7192	depresión	Realmente apestaba cuando estaba en el último año.
7194	depresión	No sé qué hacer. No sé qué hacer. Rompí con mi chica. Estábamos juntos hace 8 años.
7195	depresión	Sí, al principio puede que se sienta un poco solo, pero será agradable tener un poco de relajación, tiempo, ¿verdad?
7197	depresión	Estoy de acuerdo_comma_ y no veo ningún punto en él_comma_ Este es todo nuestro país todos somos uno aquí_comma_ por qué luchar.
7198	depresión	Compré un boleto la semana pasada para la lotería cuando era más de 100 millones de dólares.
7199	depresión	Bueno, esa es la actitud que tienes cuando te pareces a Brad Pitt, tal vez llevarla al cine e intentar llegar a la segunda base.
7200	depresión	Estoy a punto de cenar aquí, es bastante asqueroso, mi gato vomita cosas todo el tiempo para que pueda relacionarme.
7202	depresión	Seguro que es duro, debes extrañarlo.
7203	depresión	No, estaba ocupado tratando de bloquear cualquier recuerdo futuro de lo que acaba de pasar de mi memoria
7204	depresión	¡Acabo de encontrar un murciélago viviendo en mi cuarto de sol! Parecía estar allí por unas semanas.
7205	depresión	No estoy seguro de cómo dirigirme a mi marido sobre lo que siento por él al conseguir un número de teléfono de otra chica.
7206	depresión	Alguien tiró un montón de latas de cerveza vacías en mi cama de camión.
7207	depresión	Sé que sólo tienes que tomarlo un día a la vez.
7208	depresión	Sucks_comma_ He tenido que trabajar bajo manejo de basura antes
7209	depresión	Yo también. Hasta ahora no hemos visto ningún huracán formándose pero estamos en medio de la temporada_comma_ así que esperemos lo mejor!
7210	depresión	Mi vida ahora está completa, es tan confiable y escucha todo lo que le digo.
7211	depresión	Estaba en el trabajo el otro día, sentada en mi escritorio.
7212	depresión	¿Tuviste que ir al hospital para conseguir puntos de sutura o algo así?
7213	depresión	Bueno, aún no hemos decidido buscar un perro nuevo, creo que necesito algo de tiempo para reflexionar.
7214	depresión	Odio ver a mi mejor amigo deprimido. Los he visto tan felices en la vida pero verlos así ahora me hace sentir infeliz.
7217	depresión	Vaya, eso es muy confiado en tu final. ¿Vas a hacer algo con la chica?
7218	depresión	Sí, es una buena idea, yo tampoco soy un experto.
7222	depresión	Aww_comma_ eso es lindo! Me encantan los perros mayores_comma_ pero sé que puede dar miedo a veces cuando muestran signos de mala salud. Me alegro de que estuviera bien!
7223	depresión	Mi perro parecía realmente fuera de ella y deprimido el otro día.
7224	depresión	¡Estoy tan contento! Sabes qué hacer para ayudar a tu cuerpo y mente y eso es un buen autocuidado. Trato de hacer eso, así como meditar y orar por la mañana. Realmente me reenfoca. ¡Me alegro de que te sientas mejor!
7225	depresión	He pasado todo el día preparando mi kit para la próxima competición este fin de semana.
7226	depresión	Sí_comma_ aislamiento puede suceder cuando te pones súper triste. Al menos te sientes mejor ahora
7227	depresión	El Dr. Pepper es mi café, es lo primero que hago cuando me levanto.
7228	depresión	Absolutamente, pero probablemente no vaya bien. Necesita ayuda, pero no la acepta.
7229	depresión	Definitivamente_comma_ tienes un buen punto allí. Me encantan mis momentos de paz. Sólo tengo momentos muy breves cuando pienso en todos ellos en casa.
7232	depresión	Para ser honesto, mi decepción durante este último año se ha amontonado a un nivel que mis esperanzas futuras para nuestra política parecen sombrías.
7235	depresión	Siempre me dijeron que los años recién nacidos eran peores, pero la crianza saber que todos los adolescentes es lo peor me hace perder la etapa de recién nacido
7236	depresión	Lamento oír que puede ser difícil ;/
7237	depresión	Con el fin de tratar de conseguir que un amigo romper con su novio idiota_comma_ le envié mensajes falsos que parecían que eran de otra mujer.
7240	depresión	Eso es una noticia maravillosa. También he luchado contra la depresión y me siento mejor ahora.
\.


--
-- Name: conversaciones_entrenamiento_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.conversaciones_entrenamiento_id_seq', 1, false);


--
-- Name: datos_emocionales_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.datos_emocionales_id_seq', 1228, true);


--
-- Name: historial_conversaciones_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.historial_conversaciones_id_seq', 14, true);


--
-- Name: poemas_motivadores_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.poemas_motivadores_id_seq', 5, true);


--
-- Name: respuestas_emocionales_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.respuestas_emocionales_id_seq', 7846, true);


--
-- Name: conversaciones_entrenamiento conversaciones_entrenamiento_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.conversaciones_entrenamiento
    ADD CONSTRAINT conversaciones_entrenamiento_pkey PRIMARY KEY (id);


--
-- Name: datos_emocionales datos_emocionales_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.datos_emocionales
    ADD CONSTRAINT datos_emocionales_pkey PRIMARY KEY (id);


--
-- Name: historial_conversaciones historial_conversaciones_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.historial_conversaciones
    ADD CONSTRAINT historial_conversaciones_pkey PRIMARY KEY (id);


--
-- Name: poemas_motivadores poemas_motivadores_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.poemas_motivadores
    ADD CONSTRAINT poemas_motivadores_pkey PRIMARY KEY (id);


--
-- Name: respuestas_emocionales respuestas_emocionales_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.respuestas_emocionales
    ADD CONSTRAINT respuestas_emocionales_pkey PRIMARY KEY (id);


--
-- Name: idx_historial_fecha; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_historial_fecha ON public.historial_conversaciones USING btree (fecha);


--
-- PostgreSQL database dump complete
--

