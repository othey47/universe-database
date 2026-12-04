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
    name character varying(50),
    number_of_stars integer DEFAULT 0 NOT NULL,
    number_of_planets integer DEFAULT 0 NOT NULL,
    age_in_billions numeric,
    galaxy_type text,
    has_black_hole boolean
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

ALTER TABLE public.galaxy ALTER COLUMN galaxy_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.galaxy_galaxy_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(50),
    orbital_period_days integer DEFAULT 0 NOT NULL,
    discovey_year integer DEFAULT 0 NOT NULL,
    raduis_km numeric,
    surface_type text,
    has_atmosphere boolean,
    planet_id integer NOT NULL
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

ALTER TABLE public.moon ALTER COLUMN moon_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.moon_moon_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(50),
    number_of_moons integer DEFAULT 0 NOT NULL,
    orbital_period_days integer DEFAULT 0 NOT NULL,
    mass_in_earth_masses numeric,
    planet_type text,
    has_rings boolean,
    star_id integer NOT NULL
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

ALTER TABLE public.planet ALTER COLUMN planet_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.planet_planet_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: satellite; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.satellite (
    satellite_id integer NOT NULL,
    name character varying(50),
    launch_year integer DEFAULT 0 NOT NULL,
    mission_duration integer DEFAULT 0 NOT NULL,
    mass_kg numeric,
    is_operational boolean
);


ALTER TABLE public.satellite OWNER TO freecodecamp;

--
-- Name: satellite_satellite_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

ALTER TABLE public.satellite ALTER COLUMN satellite_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.satellite_satellite_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(50),
    temperature_kelvin integer DEFAULT 0 NOT NULL,
    age_in_millions integer DEFAULT 0 NOT NULL,
    mass_in_solar_masses numeric,
    star_type text,
    is_visible_to_naked_eye boolean,
    galaxy_id integer NOT NULL
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

ALTER TABLE public.star ALTER COLUMN star_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.star_star_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES (1, 'Milky Way', 0, 0, NULL, NULL, NULL);
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES (2, 'Andromeda', 0, 0, NULL, NULL, NULL);
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES (3, 'Triangulum', 0, 0, NULL, NULL, NULL);
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES (4, 'Whirlpool', 0, 0, NULL, NULL, NULL);
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES (5, 'Sombrero', 0, 0, NULL, NULL, NULL);
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES (6, 'Messier 87', 0, 0, NULL, NULL, NULL);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (1, 'Moon', 27, 1609, 1737, 'Rocky', false, 7);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (2, 'Europa', 3, 1610, 1560, 'Icy', true, 8);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (3, 'Io', 2, 1610, 1821, 'Volcanic', false, 8);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (4, 'Ganymede', 7, 1610, 2634, 'Icy', false, 8);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (5, 'Callisto', 17, 1610, 2410, 'Icy', false, 8);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (6, 'Amalthea', 1, 1892, 84, 'Rocky', false, 8);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (7, 'Himalia', 251, 1904, 85, 'Rocky', false, 8);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (8, 'Thebe', 1, 1979, 49, 'Rocky', false, 8);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (9, 'Phobos', 1, 1877, 11, 'Rocky', false, 12);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (10, 'Deimos', 1, 1877, 6, 'Rocky', false, 12);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (11, 'Titan', 16, 1655, 2575, 'Icy', true, 13);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (12, 'Enceladus', 1, 1789, 252, 'Icy', false, 13);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (13, 'Rhea', 4, 1672, 764, 'Icy', false, 13);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (14, 'Iapetus', 79, 1671, 735, 'Icy', false, 13);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (15, 'Dione', 3, 1684, 561, 'Icy', false, 13);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (16, 'Titania', 9, 1787, 789, 'Icy', false, 14);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (17, 'Oberon', 13, 1787, 761, 'Icy', false, 14);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (18, 'Ariel', 3, 1851, 579, 'Icy', false, 14);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (19, 'Umbriel', 4, 1851, 585, 'Icy', false, 14);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (20, 'Triton', 6, 1846, 1353, 'Icy', true, 15);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (7, 'Earth', 1, 365, 1.0, 'Terrestrial', false, 1);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (8, 'Jupiter', 95, 4333, 317.8, 'Gas Giant', true, 1);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (9, 'Planet X', 0, 500, 5.0, 'Unknown', false, 2);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (10, 'Mercury', 0, 88, 0.055, 'Terrestrial', false, 1);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (11, 'Venus', 0, 225, 0.815, 'Terrestrial', false, 1);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (12, 'Mars', 2, 687, 0.107, 'Terrestrial', false, 1);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (13, 'Saturn', 146, 10759, 95.2, 'Gas Giant', true, 1);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (14, 'Uranus', 28, 30687, 14.5, 'Ice Giant', true, 1);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (15, 'Neptune', 16, 60190, 17.1, 'Ice Giant', true, 1);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (16, 'Proxima Centauri b', 0, 11, 1.27, 'Terrestrial', false, 4);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (17, 'Sirius b', 0, 0, 1.0, 'Unknown', false, 2);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (18, 'Vega b', 0, 100, 2.0, 'Unknown', false, 5);


--
-- Data for Name: satellite; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.satellite OVERRIDING SYSTEM VALUE VALUES (1, 'Hubble', 1990, 35, 11110, true);
INSERT INTO public.satellite OVERRIDING SYSTEM VALUE VALUES (2, 'Voyager 1', 1977, 49, 825, true);
INSERT INTO public.satellite OVERRIDING SYSTEM VALUE VALUES (3, 'James Webb', 2021, 5, 6200, true);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES (1, 'Sun', 5778, 4600, 1.0, 'G-type', true, 1);
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES (2, 'Sirius', 9940, 242, 2.0, 'A-type', true, 1);
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES (3, 'Alpheratz', 13700, 60, 3.8, 'B-type', true, 2);
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES (4, 'Proxima Centauri', 3042, 4850, 0.12, 'M-type', false, 1);
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES (5, 'Vega', 9602, 455, 2.1, 'A-type', true, 2);
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES (6, 'Polaris', 6015, 70, 5.4, 'F-type', true, 3);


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

SELECT pg_catalog.setval('public.planet_planet_id_seq', 18, true);


--
-- Name: satellite_satellite_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.satellite_satellite_id_seq', 3, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: satellite satellite_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.satellite
    ADD CONSTRAINT satellite_pkey PRIMARY KEY (satellite_id);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: galaxy unique_galaxy_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT unique_galaxy_name UNIQUE (name);


--
-- Name: moon unique_moon_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT unique_moon_name UNIQUE (name);


--
-- Name: planet unique_planet_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT unique_planet_name UNIQUE (name);


--
-- Name: satellite unique_satellite_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.satellite
    ADD CONSTRAINT unique_satellite_name UNIQUE (name);


--
-- Name: star unique_star_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT unique_star_name UNIQUE (name);


--
-- Name: moon fk_moon_planet; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT fk_moon_planet FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet fk_planet_star; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT fk_planet_star FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star fk_star_galaxy; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT fk_star_galaxy FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

