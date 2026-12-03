-- Faz 1: Temel PostgreSQL eklentileri.
-- pg_trgm : ürün adı/model araması için trigram indeksleri (Faz 2)
-- citext  : büyük/küçük harf duyarsız e-posta tekilliği (user modülü)
-- Her ikisi de PostgreSQL 13+ sürümünde "trusted" eklentidir; veritabanı sahibi oluşturabilir.
CREATE EXTENSION IF NOT EXISTS pg_trgm;
CREATE EXTENSION IF NOT EXISTS citext;
