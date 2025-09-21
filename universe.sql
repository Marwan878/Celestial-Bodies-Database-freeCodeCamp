--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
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
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(100) NOT NULL,
    age_in_million_of_years numeric(11,6) NOT NULL,
    description text,
    has_life boolean,
    distance_from_earth_in_km integer
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(100) NOT NULL,
    age_in_million_of_years numeric(10,6) NOT NULL,
    description text,
    has_life boolean,
    distance_from_earth_in_km integer,
    planet_id integer
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(100) NOT NULL,
    age_in_million_of_years numeric(10,6) NOT NULL,
    description text,
    has_life boolean,
    distance_from_earth_in_km integer,
    star_id integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: rocket; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.rocket (
    rocket_id integer NOT NULL,
    name character varying(50),
    fuel_capacity_in_liters integer NOT NULL
);


ALTER TABLE public.rocket OWNER TO freecodecamp;

--
-- Name: rocket_rocket_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.rocket_rocket_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.rocket_rocket_id_seq OWNER TO freecodecamp;

--
-- Name: rocket_rocket_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.rocket_rocket_id_seq OWNED BY public.rocket.rocket_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(100) NOT NULL,
    age_in_million_of_years numeric(10,6) NOT NULL,
    description text,
    has_life boolean,
    distance_from_earth_in_km integer,
    galaxy_id integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: rocket rocket_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.rocket ALTER COLUMN rocket_id SET DEFAULT nextval('public.rocket_rocket_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 13600.000000, 'Our home galaxy containing the Solar System.', true, 0);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 10000.000000, 'Nearest major galaxy to the Milky Way.', false, 2537000);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 12000.000000, 'A member of the Local Group of galaxies.', false, 3000000);
INSERT INTO public.galaxy VALUES (4, 'Whirlpool', 11000.000000, 'Famous for its spiral arms and interaction with a companion galaxy.', false, 23000000);
INSERT INTO public.galaxy VALUES (5, 'Sombrero', 13000.000000, 'Noted for its bright nucleus and large central bulge.', false, 29000000);
INSERT INTO public.galaxy VALUES (6, 'Messier 87', 13500.000000, 'A giant elliptical galaxy with a supermassive black hole at its core.', false, 53000000);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 4500.000000, 'Earth’s only natural satellite.', false, 384400, 1);
INSERT INTO public.moon VALUES (2, 'Phobos', 4500.000000, 'Larger and closer of Mars’ two moons.', false, 9377, 2);
INSERT INTO public.moon VALUES (3, 'Deimos', 4500.000000, 'Smaller and farther moon of Mars.', false, 23460, 2);
INSERT INTO public.moon VALUES (4, 'Proxima b I', 4800.000000, 'Hypothetical rocky moon orbiting Proxima b.', NULL, 40180500, 3);
INSERT INTO public.moon VALUES (5, 'Proxima b II', 4800.000000, 'Potential icy moon of Proxima b.', NULL, 40181000, 3);
INSERT INTO public.moon VALUES (6, 'Proxima c I', 4800.000000, 'Gas giant moon, likely icy.', false, 40191500, 4);
INSERT INTO public.moon VALUES (7, 'Andromeda I-A', 6000.000000, 'Large moon with volcanic activity.', false, 2537150, 5);
INSERT INTO public.moon VALUES (8, 'Andromeda I-B', 6000.000000, 'Outer icy moon orbiting Andromeda I.', false, 2537200, 5);
INSERT INTO public.moon VALUES (9, 'Andromeda II-A', 5900.000000, 'Small rocky moon.', false, 2537250, 6);
INSERT INTO public.moon VALUES (10, 'Andromeda III-A', 5800.000000, 'Hot volcanic moon close to its planet.', false, 2537350, 7);
INSERT INTO public.moon VALUES (11, 'Andromeda III-B', 5800.000000, 'Icy faraway moon.', false, 2537400, 7);
INSERT INTO public.moon VALUES (12, 'Andromeda IV-A', 5700.000000, 'Frozen rocky moon.', false, 2537450, 8);
INSERT INTO public.moon VALUES (13, 'Triangulum Alpha I', 7000.000000, 'Rocky moon with cratered surface.', false, 3000650, 9);
INSERT INTO public.moon VALUES (14, 'Triangulum Alpha II', 7000.000000, 'Icy moon orbiting far from its planet.', false, 3000700, 9);
INSERT INTO public.moon VALUES (15, 'Triangulum Beta I', 7100.000000, 'Gas giant’s large moon, possible subsurface ocean.', NULL, 3000750, 10);
INSERT INTO public.moon VALUES (16, 'Triangulum Beta II', 7100.000000, 'Second moon, mostly icy.', false, 3000800, 10);
INSERT INTO public.moon VALUES (17, 'Triangulum Beta III', 7100.000000, 'Outer rocky moon.', false, 3000850, 10);
INSERT INTO public.moon VALUES (18, 'Whirlpool Prime I', 8000.000000, 'Massive rocky moon.', false, 23000070, 11);
INSERT INTO public.moon VALUES (19, 'Whirlpool Prime II', 8000.000000, 'Icy captured object.', false, 23000080, 11);
INSERT INTO public.moon VALUES (20, 'Whirlpool Secunda I', 8200.000000, 'Tiny irregular moon.', false, 23000090, 12);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Earth', 4540.000000, 'Our home planet, the only known planet with life.', true, 0, 1);
INSERT INTO public.planet VALUES (2, 'Mars', 4500.000000, 'Known as the Red Planet, potential for past water.', false, 225000000, 1);
INSERT INTO public.planet VALUES (3, 'Proxima b', 4800.000000, 'Exoplanet in the habitable zone of Proxima Centauri.', false, 40180000, 2);
INSERT INTO public.planet VALUES (4, 'Proxima c', 4800.000000, 'A larger exoplanet orbiting Proxima Centauri.', false, 40190000, 2);
INSERT INTO public.planet VALUES (5, 'Andromeda I', 6000.000000, 'Gas giant orbiting Andromeda A.', false, 2537100, 3);
INSERT INTO public.planet VALUES (6, 'Andromeda II', 5900.000000, 'Rocky planet with thin atmosphere.', false, 2537200, 3);
INSERT INTO public.planet VALUES (7, 'Andromeda III', 5800.000000, 'A hot planet orbiting close to Andromeda B.', false, 2537300, 4);
INSERT INTO public.planet VALUES (8, 'Andromeda IV', 5700.000000, 'Ice world far from Andromeda B.', false, 2537400, 4);
INSERT INTO public.planet VALUES (9, 'Triangulum Alpha', 7000.000000, 'Super-Earth with rocky surface.', false, 3000600, 5);
INSERT INTO public.planet VALUES (10, 'Triangulum Beta', 7100.000000, 'Gas giant with large rings.', false, 3000700, 5);
INSERT INTO public.planet VALUES (11, 'Whirlpool Prime', 8000.000000, 'Massive gas giant near the Whirlpool galaxy core.', false, 23000050, 6);
INSERT INTO public.planet VALUES (12, 'Whirlpool Secunda', 8200.000000, 'Smaller rocky planet orbiting Whirlpool Core Star.', false, 23000060, 6);


--
-- Data for Name: rocket; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.rocket VALUES (1, 'Apollo 15', 50000);
INSERT INTO public.rocket VALUES (2, 'SpaceX 18', 20000);
INSERT INTO public.rocket VALUES (3, 'Nasa Mk32', 10000);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 4600.000000, 'The star at the center of the Solar System.', true, 0, 1);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 4850.000000, 'Closest known star to the Sun, part of Alpha Centauri system.', false, 40172400, 1);
INSERT INTO public.star VALUES (3, 'Andromeda A', 7000.000000, 'A bright giant star in the Andromeda Galaxy.', false, 2537000, 2);
INSERT INTO public.star VALUES (4, 'Andromeda B', 6000.000000, 'Another prominent star in the Andromeda Galaxy.', false, 2537100, 2);
INSERT INTO public.star VALUES (5, 'Triangulum Star X', 8000.000000, 'A luminous star located in the Triangulum Galaxy.', false, 3000500, 3);
INSERT INTO public.star VALUES (6, 'Whirlpool Core Star', 9000.000000, 'One of the brightest stars near the core of the Whirlpool Galaxy.', false, 23000000, 4);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: rocket_rocket_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.rocket_rocket_id_seq', 3, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: rocket rocket_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.rocket
    ADD CONSTRAINT rocket_name_key UNIQUE (name);


--
-- Name: rocket rocket_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.rocket
    ADD CONSTRAINT rocket_pkey PRIMARY KEY (rocket_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

