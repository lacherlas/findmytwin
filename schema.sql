create extension if not exists "pgcrypto";

create table if not exists twins (
  id            uuid primary key default gen_random_uuid(),
  created_at    timestamptz not null default now(),
  -- what Spotify showed about the twin
  city          text not null,
  city_norm     text not null,
  age           int  not null check (age between 13 and 99),
  star_sign     text not null,
  listen_time   text not null,
  joined_month  int,
  joined_year   int,
  shared        text,
  -- the submitter themself (needed so two people can match each other)
  own_city      text not null,
  own_city_norm text not null,
  own_age       int  not null check (own_age between 13 and 99),
  own_sign      text not null,
  -- private: used for notifications only, never shown
  email         text not null,
  -- shown only after BOTH people agree to share
  spotify_username text,
  instagram     text,
  discord       text,
  twitter       text
);
create index if not exists twins_city_idx on twins (city_norm);
create index if not exists twins_age_idx  on twins (age);
create index if not exists twins_sign_idx on twins (star_sign);
create index if not exists twins_ocity_idx on twins (own_city_norm);
create index if not exists twins_oage_idx  on twins (own_age);
create index if not exists twins_osign_idx on twins (own_sign);

create table if not exists reveals (
  from_id uuid not null references twins(id) on delete cascade,
  to_id   uuid not null references twins(id) on delete cascade,
  created_at timestamptz not null default now(),
  primary key (from_id, to_id)
);

alter table twins   enable row level security;
alter table reveals enable row level security;
