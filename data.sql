SET session_replication_role = replica;

--
-- PostgreSQL database dump
--

-- \restrict wsFzwOHvzO5swCUSDzJJ9bnrp7nfkgd1zB8bS457G0DfOhjN2V9daOC7ebACiVX

-- Dumped from database version 17.12
-- Dumped by pg_dump version 17.12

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

--
-- Data for Name: audit_log_entries; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."audit_log_entries" ("instance_id", "id", "payload", "created_at", "ip_address") FROM stdin;
\.


--
-- Data for Name: custom_oauth_providers; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."custom_oauth_providers" ("id", "provider_type", "identifier", "name", "client_id", "client_secret", "acceptable_client_ids", "scopes", "pkce_enabled", "attribute_mapping", "authorization_params", "enabled", "email_optional", "issuer", "discovery_url", "skip_nonce_check", "cached_discovery", "discovery_cached_at", "authorization_url", "token_url", "userinfo_url", "jwks_uri", "created_at", "updated_at", "custom_claims_allowlist", "client_auth_method", "client_assertion_audience") FROM stdin;
\.


--
-- Data for Name: flow_state; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."flow_state" ("id", "user_id", "auth_code", "code_challenge_method", "code_challenge", "provider_type", "provider_access_token", "provider_refresh_token", "created_at", "updated_at", "authentication_method", "auth_code_issued_at", "invite_token", "referrer", "oauth_client_state_id", "linking_target_id", "email_optional") FROM stdin;
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."users" ("instance_id", "id", "aud", "role", "email", "encrypted_password", "email_confirmed_at", "invited_at", "confirmation_token", "confirmation_sent_at", "recovery_token", "recovery_sent_at", "email_change_token_new", "email_change", "email_change_sent_at", "last_sign_in_at", "raw_app_meta_data", "raw_user_meta_data", "is_super_admin", "created_at", "updated_at", "phone", "phone_confirmed_at", "phone_change", "phone_change_token", "phone_change_sent_at", "email_change_token_current", "email_change_confirm_status", "banned_until", "reauthentication_token", "reauthentication_sent_at", "is_sso_user", "deleted_at", "is_anonymous") FROM stdin;
\.


--
-- Data for Name: identities; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."identities" ("provider_id", "user_id", "identity_data", "provider", "last_sign_in_at", "created_at", "updated_at", "id") FROM stdin;
\.


--
-- Data for Name: instances; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."instances" ("id", "uuid", "raw_base_config", "created_at", "updated_at") FROM stdin;
\.


--
-- Data for Name: oauth_clients; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."oauth_clients" ("id", "client_secret_hash", "registration_type", "redirect_uris", "grant_types", "client_name", "client_uri", "logo_uri", "created_at", "updated_at", "deleted_at", "client_type", "token_endpoint_auth_method") FROM stdin;
\.


--
-- Data for Name: sessions; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."sessions" ("id", "user_id", "created_at", "updated_at", "factor_id", "aal", "not_after", "refreshed_at", "user_agent", "ip", "tag", "oauth_client_id", "refresh_token_hmac_key", "refresh_token_counter", "scopes") FROM stdin;
\.


--
-- Data for Name: mfa_amr_claims; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."mfa_amr_claims" ("session_id", "created_at", "updated_at", "authentication_method", "id") FROM stdin;
\.


--
-- Data for Name: mfa_factors; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."mfa_factors" ("id", "user_id", "friendly_name", "factor_type", "status", "created_at", "updated_at", "secret", "phone", "last_challenged_at", "web_authn_credential", "web_authn_aaguid", "last_webauthn_challenge_data") FROM stdin;
\.


--
-- Data for Name: mfa_challenges; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."mfa_challenges" ("id", "factor_id", "created_at", "verified_at", "ip_address", "otp_code", "web_authn_session_data") FROM stdin;
\.


--
-- Data for Name: mfa_recovery_code_sets; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."mfa_recovery_code_sets" ("id", "user_id", "mfa_factor_id", "failed_verification_count", "verification_locked_until", "created_at", "updated_at") FROM stdin;
\.


--
-- Data for Name: mfa_recovery_codes; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."mfa_recovery_codes" ("id", "mfa_recovery_code_set_id", "code_hash", "consumed_at", "created_at") FROM stdin;
\.


--
-- Data for Name: oauth_authorizations; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."oauth_authorizations" ("id", "authorization_id", "client_id", "user_id", "redirect_uri", "scope", "state", "resource", "code_challenge", "code_challenge_method", "response_type", "status", "authorization_code", "created_at", "expires_at", "approved_at", "nonce") FROM stdin;
\.


--
-- Data for Name: oauth_client_states; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."oauth_client_states" ("id", "provider_type", "code_verifier", "created_at") FROM stdin;
\.


--
-- Data for Name: oauth_consents; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."oauth_consents" ("id", "user_id", "client_id", "scopes", "granted_at", "revoked_at") FROM stdin;
\.


--
-- Data for Name: one_time_tokens; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."one_time_tokens" ("id", "user_id", "token_type", "token_hash", "relates_to", "created_at", "updated_at", "expires_at", "link_token_hash") FROM stdin;
\.


--
-- Data for Name: refresh_tokens; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."refresh_tokens" ("instance_id", "id", "token", "user_id", "revoked", "created_at", "updated_at", "parent", "session_id") FROM stdin;
\.


--
-- Data for Name: sso_providers; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."sso_providers" ("id", "resource_id", "created_at", "updated_at", "disabled") FROM stdin;
\.


--
-- Data for Name: saml_providers; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."saml_providers" ("id", "sso_provider_id", "entity_id", "metadata_xml", "metadata_url", "attribute_mapping", "created_at", "updated_at", "name_id_format", "dedicated_scope") FROM stdin;
\.


--
-- Data for Name: saml_relay_states; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."saml_relay_states" ("id", "sso_provider_id", "request_id", "for_email", "redirect_to", "created_at", "updated_at", "flow_state_id") FROM stdin;
\.


--
-- Data for Name: scim_tokens; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."scim_tokens" ("id", "sso_provider_id", "token_hash", "prefix", "created_at", "expires_at", "revoked_at", "last_used_at") FROM stdin;
\.


--
-- Data for Name: scim_users; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."scim_users" ("id", "sso_provider_id", "user_id", "resource", "created_at", "updated_at", "deleted_at") FROM stdin;
\.


--
-- Data for Name: sso_domains; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."sso_domains" ("id", "sso_provider_id", "domain", "created_at", "updated_at") FROM stdin;
\.


--
-- Data for Name: webauthn_challenges; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."webauthn_challenges" ("id", "user_id", "challenge_type", "session_data", "created_at", "expires_at") FROM stdin;
\.


--
-- Data for Name: webauthn_credentials; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."webauthn_credentials" ("id", "user_id", "credential_id", "public_key", "attestation_type", "aaguid", "sign_count", "transports", "backup_eligible", "backed_up", "friendly_name", "created_at", "updated_at", "last_used_at") FROM stdin;
\.


--
-- Data for Name: books; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."books" ("id", "title", "author", "genres", "age_category", "origin", "comment", "progress", "read_month", "read_year", "rating", "cover_url", "added_at") FROM stdin;
4	1	1	{"Исторический роман",Мистика,Постапокалипсис}	Детская	Зарубежная	123124	20	декабрь	\N	5	\N	2026-12-20 01:19:44.406327+00
\.


--
-- Data for Name: movies; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."movies" ("id", "title", "year", "type", "genres", "rating", "status", "note", "watched", "added_at", "poster_url") FROM stdin;
7	RE: Death Island	\N	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
40	Дикие сердцем	\N	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
48	Другие. новая обитель	2025	\N	\N	\N	Некусец	\N	\N	2026-12-12 00:24:23.462309+00	\N
56	З/л/о. Хэллоуин	2025	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
75	Кот домохозяин	\N	\N	\N	\N	Некусец	\N	\N	2026-12-12 00:24:23.462309+00	\N
30	Восставший	2026	Фильм	{}	\N	Вместе		f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/uSDqNYQXOGTbWdMMmzMJkXROJDh.jpg
11	Амстердам	2022	Фильм	{Комедия,Детектив}	\N	Вместе		f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/gsDTxHc2CJ84ekd3evA1yTQcklL.jpg
25	Вервольф	2026	Фильм	{}	\N	Вместе		f	2026-12-12 00:24:23.462309+00	\N
24	Великий притворщик	2020	Мультсериал	{Боевик,Криминал,Детектив}	\N	Вместе	Аниме	f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/mbIDRegMm1sarDB65WNIezx3GqY.jpg
9	Актёр	2025	Сериал	{}	\N	Некусец		f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/o8ebppnru8hDxlgCFaLSMomhhlS.jpg
72	Козырные тузы	2006	Фильм	{}	\N	Вместе		f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/89971dKUQpHPQFAYFrF0IpobfGT.jpg
6	57 секунд	2023	Фильм	{}	\N	Вместе		f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/kQi520PFPmBqZ3s4BXiqKnTMg60.jpg
15	Астронавт	2025	Фильм	{}	\N	Вместе		f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/53pG3aqf13XKtw2rzBgkYssk2Nh.jpg
17	Бойтесь живых мертвецов	\N	Фильм	{}	\N	Вместе		f	2026-12-12 00:24:23.462309+00	\N
50	Дурной глаз	2022	Фильм	{Драма,Фэнтези,Триллер}	\N	Вместе	Ева Грин	f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/6iS4ojgfddnZ1z82vP5mFkMXVCm.jpg
20	В диких условиях	2007	Фильм	{}	\N	Некусец		f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/zPv4CUmDat12Pt2tZBorMgw8c4p.jpg
28	Вне поля зрения	1998	Фильм	{Комедия,Криминал,Драма,Триллер}	\N	Некусец	Есть книга	f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/bG9lH489WWw5sHPJZ1zfNBMDQxJ.jpg
27	Власть огня	2002	Фильм	{}	\N	Вместе		f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/uLJjsxFcZJK3YhSDPQrem7GaLBi.jpg
35	Газета	2025	Сериал	{Комедия,Документальный}	\N	Вместе		f	2026-12-12 00:24:23.462309+00	https://www.themoviedb.org/t/p/w1280/jv7b2ayAOAG9jRqMfHN6gg4TZ1k.jpg
38	Демон скорости	2026	Фильм	{}	\N	Некусец		f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/pKdqRkNYD58b6VUEx3zbCyzDPQq.jpg
33	Всевидящее око	2022	Фильм	{}	\N	Вместе		f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/8LznJoP3R3SoBCoS1UlsCHzbA3q.jpg
39	Джиа	\N	Фильм	{}	\N	Некусец		f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/oFi5OIvBf59W1KFaN0cuiMEEbs1.jpg
41	Добрый сынок	1993	Фильм	{}	\N	Вместе		f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/iiKXmJfJkXPfebrDE0s5BjLHUeA.jpg
78	Красный шелк	2025	Фильм	{}	\N	Вместе		f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/g45NVaq0o72UcKWzZxZ0EUnylH9.jpg
32	Всеведущий читатель	2025	Фильм	{}	\N	Некусец		f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/dF4xMpTxHJLXCOdj1Q2Jl00wMlV.jpg
37	Два дня в долине	1996	Фильм	{}	\N	Вместе		f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/vVYNONPIe5huRfhfGBNjW1Vp3iQ.jpg
61	Истинная грусть	1997	Фильм	{Драма,Мистика}	\N	Некусец		f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/d2FkkyKzihw9UbS1bCZorpZ0YSg.jpg
44	Дом на глубине	2021	Фильм	{}	\N	Некусец		f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/aSApSseZdOE6k9RddXJ7INlV0Hs.jpg
52	Дьявол носит Прада 2	2026	Фильм	{}	\N	Некусец		f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/rszWffz3SMz42OLvA6ks1pizRRY.jpg
54	Жатва	2024	Фильм	{}	\N	Вместе		f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/cmgGYpjw4vEfMR15v7sJQ5K2jgc.jpg
63	Исчезнувшая	2014	Фильм	{}	\N	Некусец		f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/4AlxoCnpOIUtRq2U9qxMu6chaQb.jpg
74	Короткая переправа	2001	Фильм	{}	\N	Некусец		f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/nT8wLojXXdUEjpISv0cCJ7XqPiz.jpg
76	Крабат. Ученик колдуна	2008	Фильм	{}	\N	Вместе		f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/5SY0qDCdQi6JBzHi5IyzE4r3SQX.jpg
79	Кровавый урожай	2024	Фильм	{}	\N	Вместе		f	2026-12-12 00:24:23.462309+00	\N
49	Дурак	2014	Фильм	{Драма,Триллер}	\N	Некусец	Российский	f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/3LesVrVsmWgHRF3FzTTtqkEWgz9.jpg
66	Казнить нельзя помиловать	2026	Фильм	{"Научная фантастика",Триллер}	\N	Вместе		t	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/kRnAyc7cGQQBnPrKlLvGefnv1yh.jpg
70	Квартира на двоих	2022	Сериал	{Комедия,Драма,Мелодрама}	\N	Некусец	Книга Бет О’Лири	f	2026-12-12 00:24:23.462309+00	\N
71	Ки и Пил	2012	Сериал	{Комедия}	\N	Вместе		f	2026-12-12 00:24:23.462309+00	\N
73	Контрол-фрик	2025	Фильм	{Ужасы}	\N	Некусец		f	2026-12-12 00:24:23.462309+00	\N
80	Кэнди	2006	Фильм	{Драма}	\N	Некусец		f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/zN945tecx9KgYc4ArMIgaaB1wX5.jpg
83	Лысый нянька	\N	\N	\N	\N	Некусец	\N	\N	2026-12-12 00:24:23.462309+00	\N
84	Лэндмэн	2024	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
86	Любовь и смерть	2023	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
87	Любовь по вызову	\N	\N	\N	\N	Некусец	\N	\N	2026-12-12 00:24:23.462309+00	\N
88	Любовь со словарём	2007	\N	\N	\N	Некусец	\N	\N	2026-12-12 00:24:23.462309+00	\N
90	Мармелад	2024	\N	\N	\N	Некусец	\N	\N	2026-12-12 00:24:23.462309+00	\N
91	Марти великолепный	\N	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
93	Мелочи жизни	2024	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
96	Микулай	2023	\N	\N	\N	Некусец	\N	\N	2026-12-12 00:24:23.462309+00	\N
98	Милашка программист	2021	\N	\N	\N	Некусец	\N	\N	2026-12-12 00:24:23.462309+00	\N
100	Монстр	2004	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
101	Монстр. 1 сезон – История Джеффри Дамера	2022	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
103	Мортал комбат 1	\N	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
104	Мортал комбат 2	\N	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
105	Мотель Бейтс	2013	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
106	Мышиная охота	\N	\N	\N	\N	Некусец	\N	\N	2026-12-12 00:24:23.462309+00	\N
107	На вершине горы	2025	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
108	На краю	2001	\N	\N	\N	Некусец	\N	\N	2026-12-12 00:24:23.462309+00	\N
109	На помощь!	2026	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
110	Наследник	2026	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
112	Невеста	2026	\N	\N	\N	Некусец	\N	\N	2026-12-12 00:24:23.462309+00	\N
113	Никто 2	2025	\N	\N	\N	Некусец	\N	\N	2026-12-12 00:24:23.462309+00	\N
116	Нормал	2026	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
117	Ночь с психопатом	2025	\N	\N	\N	Некусец	\N	\N	2026-12-12 00:24:23.462309+00	\N
118	Нулевой канал	2016	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
119	Одно целое	2025	\N	\N	\N	Некусец	\N	\N	2026-12-12 00:24:23.462309+00	\N
120	Они придут за тобой	2026	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
121	Оно следует	2014	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
122	Орион и тьма	\N	\N	\N	\N	Некусец	\N	\N	2026-12-12 00:24:23.462309+00	\N
123	Оставь весь мир позади	2023	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
124	Останься	2005	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
125	Ох уж эта наука!	1985	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
126	Оцепеневшие от страха	2017	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
127	Папе снова 17	\N	\N	\N	\N	Некусец	\N	\N	2026-12-12 00:24:23.462309+00	\N
128	Паранормальные истории	2024	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
130	Пассажир	2026	\N	\N	\N	Некусец	\N	\N	2026-12-12 00:24:23.462309+00	\N
131	Патруль времени	2013	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
132	Первобытный страх	1996	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
133	Первозданная Америка	2025	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
134	Перелом	2007	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
135	Перестрелка	2016	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
136	Плохая девочка	\N	\N	\N	\N	Некусец	\N	\N	2026-12-12 00:24:23.462309+00	\N
137	Плюрибус	2025	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
138	Побочный эффект	2013	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
139	Повар, вор, его жена и её любовник	1989	\N	\N	\N	Некусец	\N	\N	2026-12-12 00:24:23.462309+00	\N
140	Погребальные байки	2019	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
141	Под кайфом и в смятении	1993	\N	\N	\N	Некусец	\N	\N	2026-12-12 00:24:23.462309+00	\N
142	Подозрительные лица	1995	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
143	Пожалуйста, приготовьте	2016	\N	\N	\N	Некусец	\N	\N	2026-12-12 00:24:23.462309+00	\N
144	Покерфейс фильм	\N	\N	\N	\N	Некусец	\N	\N	2026-12-12 00:24:23.462309+00	\N
145	Полтергей	2006	\N	\N	\N	Некусец	\N	\N	2026-12-12 00:24:23.462309+00	\N
146	Помни	2000	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
147	Порок на экспорт	\N	\N	\N	\N	Некусец	\N	\N	2026-12-12 00:24:23.462309+00	\N
148	Порочные игры	2013	\N	\N	\N	Некусец	\N	\N	2026-12-12 00:24:23.462309+00	\N
149	Порочный круг	2025	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
150	Последний из могикан	\N	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
151	Потомок	2025	\N	\N	\N	Некусец	\N	\N	2026-12-12 00:24:23.462309+00	\N
152	Привет, Джули	\N	\N	\N	\N	Некусец	\N	\N	2026-12-12 00:24:23.462309+00	\N
153	Призрачный патруль	\N	\N	\N	\N	Некусец	\N	\N	2026-12-12 00:24:23.462309+00	\N
154	Прикосновение	1992	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
155	Прислуга	\N	\N	\N	\N	Некусец	\N	\N	2026-12-12 00:24:23.462309+00	\N
156	Провод мертвеца	2025	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
157	Прогулка	2003	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
158	Прозрачные земли	2025	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
159	Проклятый рыцарь	2026	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
160	Развод поамерикански	\N	\N	\N	\N	Некусец	\N	\N	2026-12-12 00:24:23.462309+00	\N
92	Мегалополис	2024	Фильм	{Драма}	\N	Вместе		f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/epglGr4yDHGaZVf8faMm7ilcHDu.jpg
89	Маргиналы	2024	Фильм	{}	\N	Вместе		f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/kCEST26K51Ymr7A3pUIfJpVqAIP.jpg
102	Море соблазна	2019	Фильм	{}	\N	Вместе		f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/oMMl18ufSO2jmti12kwzb9prjCU.jpg
161	Разделение	2022	Фильм	{}	\N	Вместе		f	2026-12-12 00:24:23.462309+00	\N
95	Метод исключения	2025	Фильм	{}	\N	Вместе		f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/wJw2YFDNv4UcygxZevDz5snPvTw.jpg
97	Милашка в розовом	1986	Фильм	{}	\N	Некусец		f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/jeFJyzJBufJexpOuywuPp8q2tCJ.jpg
111	Нация Z	2014	Фильм	{}	\N	Вместе		f	2026-12-12 00:24:23.462309+00	\N
162	Рейд	2011	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
163	Рейд 2	2014	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
164	Решала	\N	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
165	Рождение	2004	\N	\N	\N	Некусец	\N	\N	2026-12-12 00:24:23.462309+00	\N
166	Рустер	2026	\N	\N	\N	Некусец	\N	\N	2026-12-12 00:24:23.462309+00	\N
167	Самурай Чамплу	\N	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
168	Скала	1996	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
169	Слоновая кость	2026	\N	\N	\N	Некусец	\N	\N	2026-12-12 00:24:23.462309+00	\N
170	Созвездие Пса	2026	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
171	Солтберн	2023	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
172	Статский советник	2005	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
173	Стоутен	\N	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
174	Страх	1996	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
175	Супермарио гэлэкси	2026	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
176	Тайное окно	\N	\N	\N	\N	Некусец	\N	\N	2026-12-12 00:24:23.462309+00	\N
177	Тайный дневник Верити	2026	\N	\N	\N	Некусец	\N	\N	2026-12-12 00:24:23.462309+00	\N
178	Талантливый мистер рипли	1999	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
179	Тебе конец!	2011	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
180	Тёмная башня	2017	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
181	Транс	2013	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
182	Трудный ребенок	\N	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
183	Турист	\N	\N	\N	\N	Некусец	\N	\N	2026-12-12 00:24:23.462309+00	\N
184	Тяжёлый металл	1981	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
185	Убежище	2010	\N	\N	\N	Некусец	\N	\N	2026-12-12 00:24:23.462309+00	\N
186	Ужас Аммитивиля	2005	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
187	Уже не дети	\N	\N	\N	\N	Некусец	\N	\N	2026-12-12 00:24:23.462309+00	\N
188	Укрытие	2023	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
189	Ускользающая красота	1996	\N	\N	\N	Некусец	\N	\N	2026-12-12 00:24:23.462309+00	\N
190	Учитель	2020	\N	\N	\N	Некусец	\N	\N	2026-12-12 00:24:23.462309+00	\N
191	Фильмы Альфа Бакши	\N	\N	\N	\N	Некусец	\N	\N	2026-12-12 00:24:23.462309+00	\N
192	Финикийская схема	2025	\N	\N	\N	Некусец	\N	\N	2026-12-12 00:24:23.462309+00	\N
193	Флирт с дьяволом	\N	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
194	Фокуспокус	\N	\N	\N	\N	Некусец	\N	\N	2026-12-12 00:24:23.462309+00	\N
195	Фонари	2026	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
196	Формула 51	2001	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
197	Фрэнк	2014	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
198	Хищник	1987	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
199	Холодная гора	2003	\N	\N	\N	Некусец	\N	\N	2026-12-12 00:24:23.462309+00	\N
200	Хранитель	2022	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
201	Хэнкок	\N	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
202	Часы	2002	\N	\N	\N	Некусец	\N	\N	2026-12-12 00:24:23.462309+00	\N
203	Человекамфибия	1961	\N	\N	\N	Некусец	\N	\N	2026-12-12 00:24:23.462309+00	\N
204	Чепелуэйт	2021	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
205	Чёрная весна	\N	\N	\N	\N	Некусец	\N	\N	2026-12-12 00:24:23.462309+00	\N
206	Шепот за окном	2026	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
207	Эбигейл	2024	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
208	Эльвира, повелительница тьмы 2	\N	\N	\N	\N	Вместе	\N	\N	2026-12-12 00:24:23.462309+00	\N
210	Человек дьявол плакса	\N	\N	\N	\N	Вместе	\N	t	2026-12-12 00:24:23.462309+00	\N
212	Я иду искать 1 и 2	\N	\N	\N	\N	Вместе	\N	t	2026-12-12 00:24:23.462309+00	\N
239	Покерфейс	\N	\N	\N	\N	Некусец	\N	t	2026-12-12 00:24:23.462309+00	\N
243	Дедушка не лёгкого поведения	\N	\N	\N	\N	Вместе	\N	t	2026-12-12 00:24:23.462309+00	\N
218	Проект «Конец света»	2026	Фильм	{}	\N	Вместе		t	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/jucD9FzLjVsFfBiFcSdoLa6rPOl.jpg
209	Удачи, веселья, не сдохни	2026	Фильм	{}	\N	Вместе		t	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/gjDib0Do5YQQ8Ih8JNzgLZ08a2m.jpg
211	Черная месса	2015	Фильм	{}	\N	Вместе		t	2026-12-12 00:24:23.462309+00	\N
217	Грязные деньги	2026	Фильм	{}	\N	Вместе		t	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/eX68co76w7wunCRunji7kyglqTG.jpg
229	Девушка из плейнвилля	2022	Фильм	{}	\N	Некусец		t	2026-12-12 00:24:23.462309+00	\N
220	Следствие ведут овечки	2026	Фильм	{}	\N	Некусец		t	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/cArYRS41NKc8kEJXrGZBWCmUmBG.jpg
222	Усавич	2006	Фильм	{}	\N	Некусец		t	2026-12-12 00:24:23.462309+00	\N
223	У Марго проблемы с деньгами	\N	Фильм	{}	\N	Некусец		t	2026-12-12 00:24:23.462309+00	\N
221	Творец слёз	\N	Фильм	{}	\N	Некусец		t	2026-12-12 00:24:23.462309+00	\N
225	Обсессия	2026	Фильм	{}	\N	Вместе		t	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/cdRHtfzxbpjxD5yOyFrRummb0yO.jpg
228	Любовь и прочие неприятности	2006	Фильм	{}	\N	Некусец		t	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/5qsNEneFzChycanC4dqii14kgfk.jpg
232	Хокум	2026	Фильм	{}	\N	Вместе		t	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/60egk8TCOvbNTSOoPFODi2lZtGW.jpg
234	Шары вверх	2026	Фильм	{}	\N	Вместе		t	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/dZmtlNlsKqAS79GgfijpJE5pNBx.jpg
236	Опасный дуэт	2026	Фильм	{}	\N	Вместе		t	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/1nJjoONDlxkpkcE5UO8hfGv6oy5.jpg
240	Парки и зоны отдыха	\N	Фильм	{}	\N	Вместе		t	2026-12-12 00:24:23.462309+00	\N
241	Офис	\N	Фильм	{}	\N	Вместе		t	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/Af4lEwc1ETj8YN8uQoTT2Bh9Lnn.jpg
246	Я на перемотке	\N	\N	\N	\N	Некусец	\N	t	2026-12-12 00:24:23.462309+00	\N
248	Зараза	2026	\N	\N	\N	Некусец	\N	t	2026-12-12 00:24:23.462309+00	\N
253	Поймать монстра	\N	\N	\N	\N	Вместе	\N	t	2026-12-12 00:24:23.462309+00	\N
258	Возвращение в Сайлент Хилл	\N	\N	\N	\N	Вместе	\N	t	2026-12-12 00:24:23.462309+00	\N
264	Никто	\N	\N	\N	\N	Вместе	\N	t	2026-12-12 00:24:23.462309+00	\N
266	Миротворец 2	\N	\N	\N	\N	Вместе	\N	t	2026-12-12 00:24:23.462309+00	\N
267	Меню	2022	\N	\N	\N	Некусец	\N	t	2026-12-12 00:24:23.462309+00	\N
268	Лучшее предложение	2012	\N	\N	\N	Вместе	\N	t	2026-12-12 00:24:23.462309+00	\N
269	Кунгфу панда	\N	\N	\N	\N	Вместе	\N	t	2026-12-12 00:24:23.462309+00	\N
273	Голос с того света	\N	\N	\N	\N	Вместе	\N	t	2026-12-12 00:24:23.462309+00	\N
274	Всё ОК	\N	\N	\N	\N	Вместе	\N	t	2026-12-12 00:24:23.462309+00	\N
278	Помогите, я уменьшил свою училку	\N	\N	\N	\N	Некусец	\N	t	2026-12-12 00:24:23.462309+00	\N
280	Саша и Питер	\N	\N	\N	\N	Вместе	\N	t	2026-12-12 00:24:23.462309+00	\N
271	Ему HIM	2025	Фильм	{Драма}	\N	Вместе		t	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/cFHadaNVKS57VevH7iGB3cEIugB.jpg
256	Вуайеристы	2021	Фильм	{}	\N	Вместе		t	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/AfpVHF5JYeyKXSBzHgz6PwB5RgU.jpg
282	Начало	2010	Фильм	{Боевик,Приключения,Детектив}	8	Вместе		t	2026-12-12 02:37:48.993383+00	https://image.tmdb.org/t/p/w154/piQXcdOGgv1O9HQ07pI0tnjkGJw.jpg
275	Бескрайний бассейн	2023	Фильм	{}	\N	Вместе		t	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/8xjGHhNfETgZrfG0M1e346yebkR.jpg
277	Американский огурчик	2021	Фильм	{Комедия,Семейный}	5	Вместе		t	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/wVd37G2HhTgmyqme5L4kd9dLiXY.jpg
276	Бедные несчастные	2023	Фильм	{}	\N	Вместе		t	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/uE2QMiofUiPUyBAPagx35jpw9aF.jpg
13	Анемон	2025	Фильм	{}	\N	Вместе		f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/7MKZE0t9vEVZDP9WjoYB5eaoB1b.jpg
18	Братья	2009	Фильм	{}	\N	Вместе		f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/nNeCNTSKToxuwWzo3dqKLEgXcBp.jpg
22	Варвар	2022	Фильм	{}	\N	Вместе		f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/isePSMeCSShJrTcfDgRN7CM37BO.jpg
259	28 лет спустя: Храм костей	2026	Фильм	{Боевик,Приключения,Комедия,Триллер,Артхаус}	8	Вместе		t	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/lCel0uHnVgCGihg4xrWSPzOMnV4.jpg
8	А в душе я танцую	2004	Фильм	{Комедия,Драма}	\N	Вместе		f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/1WwXItmZaLm6H2J3JwrygB0bF2q.jpg
10	Американская готика	2016	Сериал	{Драма,Детектив,Триллер}	\N	Вместе		f	2026-12-12 00:24:23.462309+00	\N
12	Ананасовый экспресс	2008	Фильм	{Боевик,Приключения,Комедия}	\N	Некусец		f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/wZ9xIxK4qYcvYpG7oR0K1fngyor.jpg
16	Белый лотос	2021	Сериал	{Комедия,Детектив}	\N	Вместе	1 и 2 сезон просмотрены	f	2026-12-12 00:24:23.462309+00	\N
247	Бугония	\N	Фильм	{}	\N	Некусец		t	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/obeihpiGpQTdE7rPoWy1BVQsumY.jpg
261	28 лет спустя	2025	Фильм	{Боевик,Приключения,Комедия,Триллер,Артхаус}	6	Вместе		t	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/1GPXjQNumrQp5TSfdWxGvIhxYL9.jpg
250	Быть Джоном Малковичем	1999	Фильм	{}	\N	Некусец		t	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/hpUSNp5JM9aUigY9bVjKw09cgRe.jpg
249	Великолепная гилли хопкинс	\N	Фильм	{}	\N	Некусец		t	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/twSO8TPhEB9AKWGwXZYI40ImnfP.jpg
230	Виды доброты	2024	Фильм	{}	\N	Вместе		t	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/9iln3x4fOuDxpZbvs9amuCwBpLi.jpg
21	Вавилон	2022	Фильм	{}	\N	Некусец		f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/u8Hj5v5x0R4DJFW0yUX4iGTWtDT.jpg
238	Взрыв из прошлого	1999	Фильм	{}	\N	Некусец		t	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/uQBPahvHjytllUZJKRnO4usPn37.jpg
64	Изчезнувший	2021	Фильм	{}	\N	Вместе		f	2026-12-12 00:24:23.462309+00	\N
255	Горничная	2025	Фильм	{}	\N	Вместе		t	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/l9G0cHotnQRYJNJSBNdMjfwb5Fd.jpg
46	Драка в блоке 99	2017	Фильм	{}	\N	Вместе		f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/lysPYmLoTbi5sBChWISgcc3rIX0.jpg
270	Искусство самообороны	2019	Фильм	{}	\N	Вместе		t	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/8Dq9R6qnh27NiP1sElM1zk0fHR0.jpg
262	Орудия	2025	Фильм	{}	\N	Вместе		t	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/iIUK6jA6ZmJ4mxZsolYFsWONd2A.jpg
34	Выжить после	2013	Сериал	{Драма,Мистика,Триллер}	\N	Некусец		f	2026-12-12 00:24:23.462309+00	https://www.themoviedb.org/t/p/w1280/udZdOVpvqEBX7RppeX0ZtyBqigW.jpg
254	Заклятие 4	2025	Фильм	{}	\N	Вместе		t	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/1DPYceqs7OuKgUD13vrPFZ2SYRd.jpg
245	Эддингтон	2025	Фильм	{}	\N	Вместе		t	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/dvmvBTmjIJwG6LgyS5PJAFB53Qp.jpg
263	Оно: Добро пожаловать в Дерри	2025	Фильм	{}	\N	Вместе		t	2026-12-12 00:24:23.462309+00	\N
252	С кем переспать?!	2013	Фильм	{}	\N	Вместе		t	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/3Jn0CfKCUtlSSJFmo1QJqDWdO0s.jpg
260	Судья Дрэдд	\N	Фильм	{}	\N	Вместе		t	2026-12-12 00:24:23.462309+00	\N
279	Стажёр	2015	Фильм	{}	\N	Некусец		t	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/WT7mDImTIHzFrtZunY9EGGwMty.jpg
272	Джерри и Мардж играют по крупному	2022	Фильм	{}	\N	Вместе		t	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/sObNIqlneAtO2kzht5zoNBeLRRw.jpg
55	Жизнь Чака	2024	Фильм	{}	\N	Некусец		f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/lFYKrab8PqePYQ3L5UM0qwINoLP.jpg
5	55 шагов	2015	Фильм	{}	\N	Некусец		f	2026-12-12 00:24:23.462309+00	\N
85	Любовь и смерть	1975	Фильм	{}	\N	Вместе		f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/5mUzMb9DNxhrivn1xeR8FhwgwVy.jpg
82	Ловушка	2024	Фильм	{}	\N	Вместе		f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/3VmHv2WVdDFpD8xtoV2wfjtS5rl.jpg
42	Доктор Джекил	2023	Фильм	{Драма,Мистика}	\N	Некусец		t	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/vLwQ5iU7kzn4OP7pPmYLJjCNp0f.jpg
57	За Палыча	2023	Фильм	{Комедия}	\N	Некусец	Российский	f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/iaIpqGfbnSaxrfWSw0y6msD5c4S.jpg
283	Художник	2025	Сериал	{Криминал,Детектив}	\N	Некусец		f	2026-12-12 03:06:23.560724+00	https://www.themoviedb.org/t/p/w1280/tTnN9MmxmMdVDJKRtQtoPtELGPd.jpg
284	Супер Марио: Галактическое кино	2026	Мультфильм	{}	\N	Вместе		f	2026-12-12 03:08:48.254274+00	https://image.tmdb.org/t/p/w154/qKKstbeafWIjmZqTwAqt3brDNs1.jpg
36	Герой наших снов	2023	Фильм	{}	\N	Вместе		f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/7Nwir15KlhlRXI2nta0cEAbfze3.jpg
53	Её личный ад	2026	Фильм	{}	\N	Некусец		f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/vskIGrwH7li7btlgkpuPF8VVACS.jpg
59	Злодеи	2019	Фильм	{}	\N	Вместе		f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/ven5k2W6yvbc8LrPOtbdFH6Np53.jpg
47	Чужая мама	2026	Фильм	{Ужасы,Триллер}	\N	Вместе		f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/3LijuwABdxSALffLCO3YybqFKVP.jpg
81	Лето	2018	Фильм	{}	\N	Некусец		f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/jjr7WhPddz7v5Qy67G3nNJSDwMj.jpg
3	Buddy	2026	Фильм	{Ужасы,Триллер}	\N	Вместе		f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/1xuVUvb2B1Sq3KMHyPKIvoazrMZ.jpg
4	Ray Gunn	2026	Мультсериал	{Приключения,Семейный,Детектив}	\N	Вместе		f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/5xZWG7HdgxI8EAABKQHZtGeG7Ea.jpg
281	Эльвира, повелительница тьмы	1988	Фильм	{Приключения,Комедия,Мистика,Триллер}	7	Вместе		t	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/ylEokPNr3noDL3gFN1llrhrS5lE.jpg
19	Уидоус-Бэй	2026	Сериал	{Комедия,Ужасы,Мистика}	\N	Вместе		f	2026-12-12 00:24:23.462309+00	https://www.themoviedb.org/t/p/w1280/7Dc2FNMcOeNO61W2rOKgJDoVJ63.jpg
94	Мемуары Ванитаса	2021	Мультсериал	{Приключения,Фэнтези,Мистика}	\N	Вместе	Аниме	f	2026-12-12 00:24:23.462309+00	https://www.themoviedb.org/t/p/w1280/2MmmWDmlZ3wovgoGPqPgalhFgwu.jpg
26	Вкускилл	2026	Фильм	{Комедия,Ужасы,Триллер,Артхаус}	\N	Вместе	Японский	f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/xvWuweVLz3E1o7bLnqz3pdC4i8b.jpg
29	Вне/себя	2015	Фильм	{Боевик,"Научная фантастика",Триллер}	\N	Вместе	Рейнольдс	f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/vwuGP6N64rVVfrldQDu7Fx24Hy8.jpg
31	Всё что тебе нужно — убивать	2026	Мультсериал	{Боевик,Приключения,"Научная фантастика",Триллер}	\N	Вместе	Аниме	f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/1BsjAEB7RrQV2j0EVLeekPpJ9nJ.jpg
43	Долгая прогулка	2025	Фильм	{Драма,Ужасы,Триллер}	\N	Вместе	Стивен Кинг	f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/9aGgKE4sJODzQTcOaELtCZl6cyZ.jpg
45	Дом теней	2021	Мультсериал	{Детектив,Мистика}	\N	Вместе	Аниме	f	2026-12-12 00:24:23.462309+00	https://www.themoviedb.org/t/p/w1280/lyB5T6lWA4yCPZxolZ2KuVm8YV3.jpg
51	Дурнушка	2026	Сериал	{Мелодрама}	\N	Некусец		f	2026-12-12 00:24:23.462309+00	\N
58	Здесь был Юра	2025	Фильм	{Комедия,Драма,Артхаус}	\N	Вместе		f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/5u2A7QC6h4B3vguRNtf1b4D1kBW.jpg
65	Кабельщик	1996	Фильм	{Комедия}	\N	Вместе		f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/r3njXmsLwieJhXNGFNpEbhpst1R.jpg
62	Исчезновение Сидни Холла	2017	Фильм	{Комедия}	\N	Вместе		f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/syt6aIaTFVVCoJnJ99kDbNn3S0g.jpg
68	Как ограбить банк	2026	Фильм	{}	\N	Вместе		f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/bROcFOiRQBKZ6JeVmg2q4nMTxkW.jpg
67	Как живой	2019	Фильм	{Драма,Триллер}	\N	Некусец		f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/5R8rhUFn4cDEVoSMUBTiWUHyjIf.jpg
77	Красавчик Алфи, или чего хотят мужчины	2004	Фильм	{Комедия,Мелодрама}	\N	Некусец		f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/nrKBbm3SKpZrMi4XkMzqSDpjtne.jpg
115	Ничегошеньки	2025	Фильм	{Драма}	\N	Вместе		f	2026-12-12 00:24:23.462309+00	\N
227	Думаю, как все закончить	2020	Фильм	{Драма}	\N	Некусец		t	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/piOSUpyLpKwkiGq9lDaz6Vz0vIU.jpg
257	Воспоминание об убийстве	2003	Фильм	{Драма}	\N	Вместе		t	2026-12-12 00:24:23.462309+00	\N
213	Приглашение	2026	Фильм	{}	\N	Вместе		t	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/7CrrtqCpZmJsosektfOsakY2fMz.jpg
216	Частная жизнь	2025	Фильм	{}	\N	Некусец		t	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/A1gwYE2GBC15M4VNu89u3hiXLdQ.jpg
215	Страсти по Матвею	2023	Фильм	{}	\N	Некусец		t	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/k7uVF9DZhRlIxqNyQAzvXFNJpkM.jpg
60	Ира	2023	Сериал	{Комедия}	\N	Некусец	Российский	f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/tuX9qBWmNEm2Mx4uEeZBl6Vntvc.jpg
129	Парень из пузыря	2001	Фильм	{}	\N	Вместе		f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/jFDYZy5k0RaGpmFalYie6jZ5vbC.jpg
99	Милая, не надо	2025	Фильм	{}	\N	Вместе		f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/oKvUTbopNBGSnDVl1Tc6GU1YYLQ.jpg
114	Ничего хорошего в отеле ЭльРояль	2018	Фильм	{}	\N	Вместе		f	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/bGK0zxn63zxUNXE5y8c571xTAb7.jpg
219	Тряпичный союз	2015	Фильм	{}	\N	Некусец		t	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/s6AKdve5bl2TXG9e1ETEtO9soi7.jpg
224	Терминатор: да придёт спаситель	2009	Фильм	{}	\N	Вместе		t	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/irfM3I3nm9aVRN09HGQc18TJOyP.jpg
226	Тупой и ещё тупее	1994	Фильм	{}	\N	Вместе		t	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/ciLqMDkjL2wJFXo07mmVC3TfnhJ.jpg
231	Полутон	2026	Фильм	{}	\N	Вместе		t	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/c3YaQQDcjZGgIsgh1kcDc12Z00Y.jpg
233	Эдем	2024	Фильм	{}	\N	Вместе		t	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/aYSIBSiXTSZCzK7kZuhGIi0073A.jpg
235	Укрощение строптивого	\N	Фильм	{}	\N	Вместе		t	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/yT7BVU6IdE6CJAlTcmqdetZAG1h.jpg
237	Мумия	2026	Фильм	{}	\N	Вместе		t	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/jzwDpKRBi1gbqIcHLV2LdFqP2rb.jpg
242	Отпуск по обмену	\N	Фильм	{}	\N	Некусец		t	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/s8nco4vYuVwWFvxXR3vyGmS5K7F.jpg
244	Токсичный мститель	2025	Фильм	{}	\N	Некусец		t	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/9h9w7mU5f89ueP5TD8z7F4spNf.jpg
251	Тихое место 2	2021	Фильм	{}	\N	Вместе		t	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/9mLRf87tqKKpOjEx8M1yl1jZa1k.jpg
265	Моя мачеха – инопланетянка	\N	Фильм	{}	\N	Вместе		t	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/q2QGTweqVtBAePkl6BKVzLOPlu7.jpg
285	Праймтайм	2026	Фильм	{Биография,Документальный,Детектив,Триллер,Артхаус}	7	Вместе		t	2026-12-14 22:22:37.765016+00	https://image.tmdb.org/t/p/w154/rhtD872D5znYiRIEjTLWvd7ZNDz.jpg
214	Глиноликий	2026	Фильм	{Боевик,Криминал,Фэнтези,"Научная фантастика",Триллер}	8	Вместе		t	2026-12-12 00:24:23.462309+00	https://image.tmdb.org/t/p/w154/r2ib7b2QRLRlb8g7K2QI2rfFgeA.jpg
\.


--
-- Data for Name: buckets; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY "storage"."buckets" ("id", "name", "owner", "created_at", "updated_at", "public", "avif_autodetection", "file_size_limit", "allowed_mime_types", "owner_id", "type", "versioning_status", "lifecycle_configuration", "lifecycle_configuration_generation") FROM stdin;
\.


--
-- Data for Name: bucket_lifecycle_states; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY "storage"."bucket_lifecycle_states" ("bucket_id", "generation", "next_run_at", "claim_id", "claim_until", "continuation", "last_started_at", "last_completed_at", "last_success_at", "last_result", "failure_count", "last_error", "updated_at") FROM stdin;
\.


--
-- Data for Name: buckets_analytics; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY "storage"."buckets_analytics" ("name", "type", "format", "created_at", "updated_at", "id", "deleted_at") FROM stdin;
\.


--
-- Data for Name: lifecycle_abandoned_artifacts; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY "storage"."lifecycle_abandoned_artifacts" ("bucket_id", "key", "name", "version", "attempted_at") FROM stdin;
\.


--
-- Data for Name: objects; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY "storage"."objects" ("id", "bucket_id", "name", "owner", "created_at", "updated_at", "last_accessed_at", "metadata", "version", "owner_id", "user_metadata", "archived_at", "is_delete_marker", "is_versioned") FROM stdin;
\.


--
-- Data for Name: s3_multipart_uploads; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY "storage"."s3_multipart_uploads" ("id", "in_progress_size", "upload_signature", "bucket_id", "key", "version", "owner_id", "created_at", "user_metadata", "metadata") FROM stdin;
\.


--
-- Data for Name: s3_multipart_uploads_parts; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY "storage"."s3_multipart_uploads_parts" ("id", "upload_id", "size", "part_number", "bucket_id", "key", "etag", "owner_id", "version", "created_at") FROM stdin;
\.


--
-- Name: refresh_tokens_id_seq; Type: SEQUENCE SET; Schema: auth; Owner: supabase_auth_admin
--

SELECT pg_catalog.setval('"auth"."refresh_tokens_id_seq"', 1, false);


--
-- Name: books_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."books_id_seq"', 4, true);


--
-- Name: movies_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."movies_id_seq"', 285, true);


--
-- PostgreSQL database dump complete
--

-- \unrestrict wsFzwOHvzO5swCUSDzJJ9bnrp7nfkgd1zB8bS457G0DfOhjN2V9daOC7ebACiVX

RESET ALL;
