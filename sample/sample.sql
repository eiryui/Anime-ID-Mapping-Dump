-- Database dump sample
-- table:     public.mapping
-- rows:      20 (ordered by anidb_id asc)
-- ids:       1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20
-- generated: 2026-12-26 04:42 UTC

--
-- PostgreSQL database dump
--

\restrict yVqetFwgO2mrIrzkEAHL3IU4O2zBpprWRd7iuq5oivZcAMHygsOvObp2qSoraez

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg12+1)
-- Dumped by pg_dump version 18.7 (Ubuntu 18.7-1.pgdg26.04+5)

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
-- Name: mapping; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.mapping (
    anidb_id integer NOT NULL,
    mal_id integer,
    anilist_id integer,
    kitsu_id integer,
    livechart_id integer,
    anisearch_id integer,
    anime_planet_id text,
    animenewsnetwork_id integer,
    animecountdown_id integer,
    simkl_id integer,
    tvdb_id integer,
    tmdb_tv_id integer,
    tmdb_movie_ids integer[],
    imdb_ids text[],
    type text,
    title text,
    airing boolean DEFAULT false NOT NULL,
    episode_progress integer,
    next_episode_at timestamp with time zone,
    default_tvdb_season integer,
    tvdb_absolute boolean DEFAULT false NOT NULL,
    tvdb_episode_offset integer,
    default_tmdb_season integer,
    tmdb_absolute boolean DEFAULT false NOT NULL,
    tmdb_episode_offset integer,
    mapping_list jsonb,
    source text DEFAULT 'pending'::text NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    notifymoe_id integer
);


--
-- Name: mapping mapping_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.mapping
    ADD CONSTRAINT mapping_pkey PRIMARY KEY (anidb_id);


--
-- Name: mapping_anilist_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX mapping_anilist_idx ON public.mapping USING btree (anilist_id);


--
-- Name: mapping_animecountdown_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX mapping_animecountdown_idx ON public.mapping USING btree (animecountdown_id);


--
-- Name: mapping_animeplanet_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX mapping_animeplanet_idx ON public.mapping USING btree (anime_planet_id);


--
-- Name: mapping_anisearch_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX mapping_anisearch_idx ON public.mapping USING btree (anisearch_id);


--
-- Name: mapping_ann_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX mapping_ann_idx ON public.mapping USING btree (animenewsnetwork_id);


--
-- Name: mapping_imdb_ids_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX mapping_imdb_ids_idx ON public.mapping USING gin (imdb_ids);


--
-- Name: mapping_kitsu_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX mapping_kitsu_idx ON public.mapping USING btree (kitsu_id);


--
-- Name: mapping_livechart_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX mapping_livechart_idx ON public.mapping USING btree (livechart_id);


--
-- Name: mapping_mal_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX mapping_mal_idx ON public.mapping USING btree (mal_id);


--
-- Name: mapping_notifymoe_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX mapping_notifymoe_idx ON public.mapping USING btree (notifymoe_id);


--
-- Name: mapping_simkl_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX mapping_simkl_idx ON public.mapping USING btree (simkl_id);


--
-- Name: mapping_tmdb_movie_ids_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX mapping_tmdb_movie_ids_idx ON public.mapping USING gin (tmdb_movie_ids);


--
-- Name: mapping_tmdb_tv_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX mapping_tmdb_tv_idx ON public.mapping USING btree (tmdb_tv_id);


--
-- Name: mapping_tvdb_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX mapping_tvdb_idx ON public.mapping USING btree (tvdb_id);


--
-- PostgreSQL database dump complete
--

\unrestrict yVqetFwgO2mrIrzkEAHL3IU4O2zBpprWRd7iuq5oivZcAMHygsOvObp2qSoraez


INSERT INTO public.mapping SELECT * FROM jsonb_populate_record(NULL::public.mapping, '{"type": "TV", "title": "Seikai no Monshou", "airing": false, "mal_id": 290, "source": "anime-lists-xml", "tvdb_id": 72025, "anidb_id": 1, "imdb_ids": ["tt0286390"], "kitsu_id": 265, "simkl_id": 36462, "anilist_id": 290, "tmdb_tv_id": 26209, "updated_at": "2026-12-22T23:06:41.315+00:00", "anisearch_id": 3039, "livechart_id": 4157, "mapping_list": null, "notifymoe_id": null, "tmdb_absolute": false, "tvdb_absolute": false, "tmdb_movie_ids": null, "anime_planet_id": "crest-of-the-stars", "next_episode_at": null, "episode_progress": null, "animecountdown_id": 36462, "animenewsnetwork_id": 14, "default_tmdb_season": 1, "default_tvdb_season": 1, "tmdb_episode_offset": 0, "tvdb_episode_offset": 0}');
INSERT INTO public.mapping SELECT * FROM jsonb_populate_record(NULL::public.mapping, '{"type": "OVA", "title": "3x3 Eyes", "airing": false, "mal_id": 300, "source": "anime-lists-xml", "tvdb_id": 70973, "anidb_id": 2, "imdb_ids": ["tt0102847"], "kitsu_id": 7749, "simkl_id": 38433, "anilist_id": 300, "tmdb_tv_id": 62913, "updated_at": "2026-12-22T23:06:41.826+00:00", "anisearch_id": 2747, "livechart_id": 5777, "mapping_list": null, "notifymoe_id": null, "tmdb_absolute": false, "tvdb_absolute": false, "tmdb_movie_ids": null, "anime_planet_id": "3x3-eyes", "next_episode_at": null, "episode_progress": null, "animecountdown_id": 38433, "animenewsnetwork_id": 382, "default_tmdb_season": 1, "default_tvdb_season": 1, "tmdb_episode_offset": 0, "tvdb_episode_offset": 0}');
INSERT INTO public.mapping SELECT * FROM jsonb_populate_record(NULL::public.mapping, '{"type": "OVA", "title": "3x3 Eyes: Seima Densetsu", "airing": false, "mal_id": 1225, "source": "anime-lists-xml", "tvdb_id": 70973, "anidb_id": 3, "imdb_ids": ["tt0102847"], "kitsu_id": 1102, "simkl_id": 40976, "anilist_id": 1225, "tmdb_tv_id": 62913, "updated_at": "2026-12-22T23:07:04.953+00:00", "anisearch_id": 3354, "livechart_id": 6605, "mapping_list": null, "notifymoe_id": null, "tmdb_absolute": false, "tvdb_absolute": false, "tmdb_movie_ids": null, "anime_planet_id": "3x3-eyes-seima-densetsu", "next_episode_at": null, "episode_progress": null, "animecountdown_id": 40976, "animenewsnetwork_id": 792, "default_tmdb_season": 2, "default_tvdb_season": 2, "tmdb_episode_offset": 0, "tvdb_episode_offset": 0}');
INSERT INTO public.mapping SELECT * FROM jsonb_populate_record(NULL::public.mapping, '{"type": "TV", "title": "Seikai no Senki", "airing": false, "mal_id": 396, "source": "anime-lists-xml", "tvdb_id": 72025, "anidb_id": 4, "imdb_ids": ["tt0286390"], "kitsu_id": 363, "simkl_id": 37584, "anilist_id": 396, "tmdb_tv_id": 26209, "updated_at": "2026-12-22T23:07:04.262+00:00", "anisearch_id": 375, "livechart_id": 4531, "mapping_list": null, "notifymoe_id": null, "tmdb_absolute": false, "tvdb_absolute": false, "tmdb_movie_ids": null, "anime_planet_id": "banner-of-the-stars", "next_episode_at": null, "episode_progress": null, "animecountdown_id": 37584, "animenewsnetwork_id": 447, "default_tmdb_season": 2, "default_tvdb_season": 2, "tmdb_episode_offset": 0, "tvdb_episode_offset": 0}');
INSERT INTO public.mapping SELECT * FROM jsonb_populate_record(NULL::public.mapping, '{"type": "TV", "title": "Seikai no Senki II", "airing": false, "mal_id": 397, "source": "anime-lists-xml", "tvdb_id": 72025, "anidb_id": 5, "imdb_ids": ["tt0286390"], "kitsu_id": 364, "simkl_id": 36399, "anilist_id": 397, "tmdb_tv_id": 26209, "updated_at": "2026-12-22T23:07:20.807+00:00", "anisearch_id": 772, "livechart_id": 5589, "mapping_list": [{"explicit": {"1": [4]}, "tmdbSeason": null, "tvdbSeason": 0, "anidbSeason": 0}], "notifymoe_id": null, "tmdb_absolute": false, "tvdb_absolute": false, "tmdb_movie_ids": null, "anime_planet_id": "banner-of-the-stars-ii", "next_episode_at": null, "episode_progress": null, "animecountdown_id": 36399, "animenewsnetwork_id": 448, "default_tmdb_season": 3, "default_tvdb_season": 3, "tmdb_episode_offset": 0, "tvdb_episode_offset": 0}');
INSERT INTO public.mapping SELECT * FROM jsonb_populate_record(NULL::public.mapping, '{"type": "SPECIAL", "title": "Seikai no Danshou: Tanjou", "airing": false, "mal_id": 1124, "source": "anime-lists-xml", "tvdb_id": 72025, "anidb_id": 6, "imdb_ids": ["tt0286390"], "kitsu_id": 1008, "simkl_id": 40816, "anilist_id": 1124, "tmdb_tv_id": 26209, "updated_at": "2026-12-22T23:07:20.426+00:00", "anisearch_id": 3304, "livechart_id": 6910, "mapping_list": null, "notifymoe_id": null, "tmdb_absolute": false, "tvdb_absolute": false, "tmdb_movie_ids": null, "anime_planet_id": "crest-of-the-stars-birth", "next_episode_at": null, "episode_progress": null, "animecountdown_id": 40816, "animenewsnetwork_id": 787, "default_tmdb_season": 0, "default_tvdb_season": 0, "tmdb_episode_offset": 0, "tvdb_episode_offset": 0}');
INSERT INTO public.mapping SELECT * FROM jsonb_populate_record(NULL::public.mapping, '{"type": "MOVIE", "title": "Mononoke-hime", "airing": false, "mal_id": 164, "source": "anime-lists-xml", "tvdb_id": null, "anidb_id": 7, "imdb_ids": ["tt0119698"], "kitsu_id": 142, "simkl_id": 36228, "anilist_id": 164, "tmdb_tv_id": null, "updated_at": "2026-12-26T01:25:38.06+00:00", "anisearch_id": 3320, "livechart_id": 3081, "mapping_list": null, "notifymoe_id": null, "tmdb_absolute": false, "tvdb_absolute": false, "tmdb_movie_ids": [128], "anime_planet_id": "princess-mononoke", "next_episode_at": null, "episode_progress": null, "animecountdown_id": 36228, "animenewsnetwork_id": 197, "default_tmdb_season": null, "default_tvdb_season": null, "tmdb_episode_offset": 0, "tvdb_episode_offset": 0}');
INSERT INTO public.mapping SELECT * FROM jsonb_populate_record(NULL::public.mapping, '{"type": "TV", "title": "Aquarian Age: Sign for Evolution", "airing": false, "mal_id": 1224, "source": "anime-lists-xml", "tvdb_id": 83584, "anidb_id": 8, "imdb_ids": ["tt1202772"], "kitsu_id": 1101, "simkl_id": 41153, "anilist_id": 1224, "tmdb_tv_id": 9113, "updated_at": "2026-12-22T23:07:36.684+00:00", "anisearch_id": 630, "livechart_id": 7350, "mapping_list": null, "notifymoe_id": null, "tmdb_absolute": false, "tvdb_absolute": false, "tmdb_movie_ids": null, "anime_planet_id": "aquarian-age", "next_episode_at": null, "episode_progress": null, "animecountdown_id": 41153, "animenewsnetwork_id": 1147, "default_tmdb_season": 1, "default_tvdb_season": 1, "tmdb_episode_offset": 0, "tvdb_episode_offset": 0}');
INSERT INTO public.mapping SELECT * FROM jsonb_populate_record(NULL::public.mapping, '{"type": "TV", "title": "Chicchana Yuki Tsukai Sugar", "airing": false, "mal_id": 831, "source": "anime-lists-xml", "tvdb_id": 80980, "anidb_id": 9, "imdb_ids": ["tt1155605"], "kitsu_id": 736, "simkl_id": 36352, "anilist_id": 831, "tmdb_tv_id": 22758, "updated_at": "2026-12-22T23:07:48.447+00:00", "anisearch_id": 2422, "livechart_id": 6721, "mapping_list": null, "notifymoe_id": null, "tmdb_absolute": false, "tvdb_absolute": false, "tmdb_movie_ids": null, "anime_planet_id": "a-little-snow-fairy-sugar", "next_episode_at": null, "episode_progress": null, "animecountdown_id": 36352, "animenewsnetwork_id": 1018, "default_tmdb_season": 1, "default_tvdb_season": 1, "tmdb_episode_offset": 0, "tvdb_episode_offset": 0}');
INSERT INTO public.mapping SELECT * FROM jsonb_populate_record(NULL::public.mapping, '{"type": "OVA", "title": "Bastard!! Ankoku no Hakaishin", "airing": false, "mal_id": 404, "source": "anime-lists-xml", "tvdb_id": 78922, "anidb_id": 10, "imdb_ids": ["tt0103775"], "kitsu_id": 371, "simkl_id": 38753, "anilist_id": 404, "tmdb_tv_id": 43798, "updated_at": "2026-12-22T23:08:01.07+00:00", "anisearch_id": 2370, "livechart_id": 6560, "mapping_list": null, "notifymoe_id": null, "tmdb_absolute": false, "tvdb_absolute": false, "tmdb_movie_ids": null, "anime_planet_id": "bastard", "next_episode_at": null, "episode_progress": null, "animecountdown_id": 38753, "animenewsnetwork_id": 519, "default_tmdb_season": 1, "default_tvdb_season": 1, "tmdb_episode_offset": 0, "tvdb_episode_offset": 0}');
INSERT INTO public.mapping SELECT * FROM jsonb_populate_record(NULL::public.mapping, '{"type": "OVA", "title": "Initial D Battle Stage", "airing": false, "mal_id": 821, "source": "anime-lists-xml", "tvdb_id": 70900, "anidb_id": 11, "imdb_ids": ["tt7941838"], "kitsu_id": 728, "simkl_id": 36955, "anilist_id": 821, "tmdb_tv_id": 1390599, "updated_at": "2026-12-26T01:20:52.436+00:00", "anisearch_id": 806, "livechart_id": 8274, "mapping_list": null, "notifymoe_id": null, "tmdb_absolute": false, "tvdb_absolute": false, "tmdb_movie_ids": [1390599], "anime_planet_id": "initial-d-battle-stage", "next_episode_at": null, "episode_progress": null, "animecountdown_id": 36955, "animenewsnetwork_id": 1155, "default_tmdb_season": null, "default_tvdb_season": 0, "tmdb_episode_offset": 0, "tvdb_episode_offset": 2}');
INSERT INTO public.mapping SELECT * FROM jsonb_populate_record(NULL::public.mapping, '{"type": "TV", "title": "Chobits", "airing": false, "mal_id": 59, "source": "anime-lists-xml", "tvdb_id": 72070, "anidb_id": 12, "imdb_ids": ["tt0326672"], "kitsu_id": 40, "simkl_id": 39931, "anilist_id": 59, "tmdb_tv_id": 37527, "updated_at": "2026-12-22T23:08:18.99+00:00", "anisearch_id": 1526, "livechart_id": 3672, "mapping_list": [{"explicit": {"1": [3], "2": [4]}, "tmdbSeason": null, "tvdbSeason": 0, "anidbSeason": 0}, {"explicit": {"9": [1], "18": [2]}, "tmdbSeason": null, "tvdbSeason": 0, "anidbSeason": 1}, {"end": 17, "start": 10, "offset": -1, "tmdbSeason": null, "tvdbSeason": 1, "anidbSeason": 1}, {"end": 26, "start": 19, "offset": -2, "tmdbSeason": null, "tvdbSeason": 1, "anidbSeason": 1}], "notifymoe_id": null, "tmdb_absolute": false, "tvdb_absolute": false, "tmdb_movie_ids": null, "anime_planet_id": "chobits", "next_episode_at": null, "episode_progress": null, "animecountdown_id": 39931, "animenewsnetwork_id": 357, "default_tmdb_season": 1, "default_tvdb_season": 1, "tmdb_episode_offset": 0, "tvdb_episode_offset": 0}');
INSERT INTO public.mapping SELECT * FROM jsonb_populate_record(NULL::public.mapping, '{"type": "TV", "title": "Noir", "airing": false, "mal_id": 272, "source": "anime-lists-xml", "tvdb_id": 78947, "anidb_id": 13, "imdb_ids": ["tt0294154"], "kitsu_id": 247, "simkl_id": 41458, "anilist_id": 272, "tmdb_tv_id": 1041, "updated_at": "2026-12-22T23:08:19.759+00:00", "anisearch_id": 211, "livechart_id": 3891, "mapping_list": [{"explicit": {"1": [0], "2": [0], "3": [0], "4": [0]}, "tmdbSeason": null, "tvdbSeason": 0, "anidbSeason": 0}], "notifymoe_id": null, "tmdb_absolute": false, "tvdb_absolute": false, "tmdb_movie_ids": null, "anime_planet_id": "noir", "next_episode_at": null, "episode_progress": null, "animecountdown_id": 41458, "animenewsnetwork_id": 407, "default_tmdb_season": 1, "default_tvdb_season": 1, "tmdb_episode_offset": 0, "tvdb_episode_offset": 0}');
INSERT INTO public.mapping SELECT * FROM jsonb_populate_record(NULL::public.mapping, '{"type": "TV", "title": "RahXephon", "airing": false, "mal_id": 165, "source": "anime-lists-xml", "tvdb_id": 72720, "anidb_id": 14, "imdb_ids": ["tt0364863"], "kitsu_id": 143, "simkl_id": 41306, "anilist_id": 165, "tmdb_tv_id": 13375, "updated_at": "2026-12-26T01:25:49.801+00:00", "anisearch_id": 1015, "livechart_id": 4139, "mapping_list": [{"explicit": {"1": [3], "2": [0], "3": [0]}, "tmdbSeason": null, "tvdbSeason": 0, "anidbSeason": 0}], "notifymoe_id": null, "tmdb_absolute": false, "tvdb_absolute": false, "tmdb_movie_ids": null, "anime_planet_id": "rahxephon", "next_episode_at": null, "episode_progress": null, "animecountdown_id": 41306, "animenewsnetwork_id": 849, "default_tmdb_season": 1, "default_tvdb_season": 1, "tmdb_episode_offset": 0, "tvdb_episode_offset": 0}');
INSERT INTO public.mapping SELECT * FROM jsonb_populate_record(NULL::public.mapping, '{"type": "TV", "title": "Kanon", "airing": false, "mal_id": 144, "source": "anime-lists-xml", "tvdb_id": 79107, "anidb_id": 15, "imdb_ids": ["tt1223625"], "kitsu_id": 7659, "simkl_id": 39255, "anilist_id": 144, "tmdb_tv_id": 72540, "updated_at": "2026-12-22T23:08:39.157+00:00", "anisearch_id": 1478, "livechart_id": 4655, "mapping_list": null, "notifymoe_id": null, "tmdb_absolute": false, "tvdb_absolute": false, "tmdb_movie_ids": null, "anime_planet_id": "kanon", "next_episode_at": null, "episode_progress": null, "animecountdown_id": 39255, "animenewsnetwork_id": 313, "default_tmdb_season": 1, "default_tvdb_season": 1, "tmdb_episode_offset": 0, "tvdb_episode_offset": 0}');
INSERT INTO public.mapping SELECT * FROM jsonb_populate_record(NULL::public.mapping, '{"type": "TV", "title": "Onegai Teacher", "airing": false, "mal_id": 195, "source": "anime-lists-xml", "tvdb_id": 79062, "anidb_id": 16, "imdb_ids": ["tt0366848"], "kitsu_id": 172, "simkl_id": 38451, "anilist_id": 195, "tmdb_tv_id": 19780, "updated_at": "2026-12-26T01:26:01.889+00:00", "anisearch_id": 3285, "livechart_id": 3925, "mapping_list": [{"explicit": {"3": [4], "4": [0], "5": [3], "14": [5], "15": [5], "16": [5], "17": [5], "18": [5], "19": [5], "20": [5], "21": [5]}, "tmdbSeason": null, "tvdbSeason": 0, "anidbSeason": 0}], "notifymoe_id": null, "tmdb_absolute": false, "tvdb_absolute": false, "tmdb_movie_ids": null, "anime_planet_id": "please-teacher", "next_episode_at": null, "episode_progress": null, "animecountdown_id": 38451, "animenewsnetwork_id": 386, "default_tmdb_season": 1, "default_tvdb_season": 1, "tmdb_episode_offset": 0, "tvdb_episode_offset": 0}');
INSERT INTO public.mapping SELECT * FROM jsonb_populate_record(NULL::public.mapping, '{"type": "TV", "title": "Fullmetal Panic!", "airing": false, "mal_id": 71, "source": "anime-lists-xml", "tvdb_id": 78914, "anidb_id": 17, "imdb_ids": ["tt0328739"], "kitsu_id": 51, "simkl_id": 38657, "anilist_id": 71, "tmdb_tv_id": 39379, "updated_at": "2026-12-26T01:26:14.108+00:00", "anisearch_id": 3324, "livechart_id": 3600, "mapping_list": [{"explicit": {"1": [0], "2": [0], "3": [0], "4": [0], "5": [0]}, "tmdbSeason": null, "tvdbSeason": 0, "anidbSeason": 0}], "notifymoe_id": null, "tmdb_absolute": false, "tvdb_absolute": false, "tmdb_movie_ids": null, "anime_planet_id": "full-metal-panic", "next_episode_at": null, "episode_progress": null, "animecountdown_id": 38657, "animenewsnetwork_id": 844, "default_tmdb_season": 1, "default_tvdb_season": 1, "tmdb_episode_offset": 0, "tvdb_episode_offset": 0}');
INSERT INTO public.mapping SELECT * FROM jsonb_populate_record(NULL::public.mapping, '{"type": "TV", "title": "Musekinin Kanchou Tylor", "airing": false, "mal_id": 569, "source": "anime-lists-xml", "tvdb_id": 71279, "anidb_id": 18, "imdb_ids": ["tt0106076"], "kitsu_id": 526, "simkl_id": 37501, "anilist_id": 569, "tmdb_tv_id": 34189, "updated_at": "2026-12-22T23:09:13.383+00:00", "anisearch_id": 3182, "livechart_id": 5044, "mapping_list": [{"explicit": {"1": [0], "2": [0], "3": [0], "4": [0], "5": [0], "6": [0], "7": [0], "8": [0], "9": [0], "10": [0]}, "tmdbSeason": null, "tvdbSeason": 0, "anidbSeason": 0}], "notifymoe_id": null, "tmdb_absolute": false, "tvdb_absolute": false, "tmdb_movie_ids": null, "anime_planet_id": "irresponsible-captain-tylor", "next_episode_at": null, "episode_progress": null, "animecountdown_id": 37501, "animenewsnetwork_id": 160, "default_tmdb_season": 1, "default_tvdb_season": 1, "tmdb_episode_offset": 0, "tvdb_episode_offset": 0}');
INSERT INTO public.mapping SELECT * FROM jsonb_populate_record(NULL::public.mapping, '{"type": "TV", "title": "Rizelmine", "airing": false, "mal_id": 197, "source": "anime-lists-xml", "tvdb_id": 83692, "anidb_id": 19, "imdb_ids": ["tt0328338"], "kitsu_id": 174, "simkl_id": 41130, "anilist_id": 197, "tmdb_tv_id": 34684, "updated_at": "2026-12-22T23:09:13.729+00:00", "anisearch_id": 3189, "livechart_id": 5341, "mapping_list": [{"end": 12, "start": 1, "tmdbSeason": null, "tvdbSeason": 1, "anidbSeason": 1}, {"end": 24, "start": 13, "offset": -12, "tmdbSeason": null, "tvdbSeason": 2, "anidbSeason": 1}], "notifymoe_id": null, "tmdb_absolute": true, "tvdb_absolute": true, "tmdb_movie_ids": null, "anime_planet_id": "rizelmine", "next_episode_at": null, "episode_progress": null, "animecountdown_id": 41130, "animenewsnetwork_id": 841, "default_tmdb_season": null, "default_tvdb_season": null, "tmdb_episode_offset": 0, "tvdb_episode_offset": 0}');
INSERT INTO public.mapping SELECT * FROM jsonb_populate_record(NULL::public.mapping, '{"type": "TV", "title": "Tokyo Underground", "airing": false, "mal_id": 175, "source": "anime-lists-xml", "tvdb_id": 72435, "anidb_id": 20, "imdb_ids": ["tt1547413"], "kitsu_id": 152, "simkl_id": 38000, "anilist_id": 175, "tmdb_tv_id": 34834, "updated_at": "2026-12-22T23:09:30.196+00:00", "anisearch_id": 2637, "livechart_id": 6314, "mapping_list": null, "notifymoe_id": null, "tmdb_absolute": false, "tvdb_absolute": false, "tmdb_movie_ids": null, "anime_planet_id": "tokyo-underground", "next_episode_at": null, "episode_progress": null, "animecountdown_id": 38000, "animenewsnetwork_id": 888, "default_tmdb_season": 1, "default_tvdb_season": 1, "tmdb_episode_offset": 0, "tvdb_episode_offset": 0}');
