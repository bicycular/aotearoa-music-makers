-- Optional migration: add image columns to public.musicians and populate portrait images
-- Licence policy (user decision): Wikimedia Commons Public Domain / CC0,
-- plus Wikimedia Commons CC BY / CC BY-SA (attribution required).
-- Fair-use and non-free local enwiki images are never included.
-- Populates 25 PD/CC0 + 157 CC BY/CC BY-SA image slots; all other slots remain NULL.
-- CC BY / CC BY-SA rows must be displayed with the attribution credit (see src/components/magazine-portrait.tsx).

BEGIN;

ALTER TABLE public.musicians
  ADD COLUMN IF NOT EXISTS image_url text,
  ADD COLUMN IF NOT EXISTS image_license text,
  ADD COLUMN IF NOT EXISTS image_source_url text;

-- Public Domain / CC0 (25)
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/8/84/Bang%21_Bang%21_Eche%21_in_Wellington.jpg',
    image_license = 'Public domain',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Bang!_Bang!_Eche!_in_Wellington.jpg'
WHERE slug = 'bang-bang-eche';
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/6/60/Singer_Rosina_Buckman_%28cropped%29.jpg',
    image_license = 'Public domain',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Singer_Rosina_Buckman_(cropped).jpg'
WHERE slug = 'rosina-buckman';
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/8/87/Shayne_Carter_playing_guitar.jpg',
    image_license = 'CC0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Shayne_Carter_playing_guitar.jpg'
WHERE slug = 'shayne-carter';
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/9/90/Drax_Project_in_London.jpg',
    image_license = 'CC0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Drax_Project_in_London.jpg'
WHERE slug = 'drax-project';
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/f/fd/Rubyfrost.jpg',
    image_license = 'CC0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Rubyfrost.jpg'
WHERE slug = 'ruby-frost';
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/5/55/Mika_Haka_Black_and_white.jpg',
    image_license = 'CC0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Mika_Haka_Black_and_white.jpg'
WHERE slug = 'mika-haka';
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/e/ec/SLNSW_10099_Joan_Hammond_putting.jpg',
    image_license = 'Public domain',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:SLNSW_10099_Joan_Hammond_putting.jpg'
WHERE slug = 'joan-hammond';
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/3/38/Herbs_live_in_February_2009.JPG',
    image_license = 'Public domain',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Herbs_live_in_February_2009.JPG'
WHERE slug = 'herbs';
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/7/7a/Signed_photograph_of_Fanny_Rose_Howie%2C_about_1898_01_%28cropped%29.jpg',
    image_license = 'Public domain',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Signed_photograph_of_Fanny_Rose_Howie,_about_1898_01_(cropped).jpg'
WHERE slug = 'fanny-howie';
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/4/45/Phil_Joel2.jpg',
    image_license = 'Public domain',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Phil_Joel2.jpg'
WHERE slug = 'phil-joel';
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/8/87/Kimbra_in_concert%2C_February_2023.png',
    image_license = 'CC0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Kimbra_in_concert,_February_2023.png'
WHERE slug = 'kimbra';
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/a/a2/Bill_Urale_MNZM_%28cropped%29.jpg',
    image_license = 'CC0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Bill_Urale_MNZM_(cropped).jpg'
WHERE slug = 'king-kapisi';
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/a/aa/Douglas_Lilburn.jpg',
    image_license = 'Public domain',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Douglas_Lilburn.jpg'
WHERE slug = 'douglas-lilburn';
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/b/b0/John-mcgough-nz-musician.jpg',
    image_license = 'CC0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:John-mcgough-nz-musician.jpg'
WHERE slug = 'john-mcgough';
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/9/9d/Misex01.jpg',
    image_license = 'Public domain',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Misex01.jpg'
WHERE slug = 'mi-sex';
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/4/4a/Suzanne_Prentice_CNZM_%28cropped%29.jpg',
    image_license = 'CC0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Suzanne_Prentice_CNZM_(cropped).jpg'
WHERE slug = 'suzanne-prentice';
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/5/58/Princess_Chelsea_2018.png',
    image_license = 'CC0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Princess_Chelsea_2018.png'
WHERE slug = 'princess-chelsea';
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/e/e4/John_Rowles.jpg',
    image_license = 'CC0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:John_Rowles.jpg'
WHERE slug = 'john-rowles';
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/e/e8/Bruce_Russell_ONZM_investiture.jpg',
    image_license = 'CC0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Bruce_Russell_ONZM_investiture.jpg'
WHERE slug = 'bruce-russell';
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/f/f6/SalmonellaDub16.jpg',
    image_license = 'Public domain',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:SalmonellaDub16.jpg'
WHERE slug = 'salmonella-dub';
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/5/51/Screaming_Meemees_at_Auckland_War_Memorial_Museum.jpg',
    image_license = 'CC0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Screaming_Meemees_at_Auckland_War_Memorial_Museum.jpg'
WHERE slug = 'screaming-meemees';
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/f/fd/Split_Enz_%22Time_and_Tide%22_%281982_A%26M_publicity_photo%29.jpg',
    image_license = 'Public domain',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Split_Enz_%22Time_and_Tide%22_(1982_A%26M_publicity_photo).jpg'
WHERE slug = 'split-enz';
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/a/a5/BohRunga.jpg',
    image_license = 'Public domain',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:BohRunga.jpg'
WHERE slug = 'stellar';
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/0/0a/Kiri_Te_Kanawa_80th_birthday_%28cropped%29.jpg',
    image_license = 'CC0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Kiri_Te_Kanawa_80th_birthday_(cropped).jpg'
WHERE slug = 'dame-kiri-te-kanawa';
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/c/c6/Urlichonstage.jpg',
    image_license = 'CC0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Urlichonstage.jpg'
WHERE slug = 'margaret-urlich';

-- CC BY / CC BY-SA (157) — attribution required
-- The 3Ds: photo by Ewan Munro
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/9/9a/The_3Ds%2C_at_the_Windmill%2C_Blenheim_Gardens_%28Brixton%2C_London%29.jpg',
    image_license = 'CC BY-SA 2.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:The_3Ds,_at_the_Windmill,_Blenheim_Gardens_(Brixton,_London).jpg'
WHERE slug = 'the-3ds';
-- Chris Abrahams: photo by bigiain Sydney, Australia
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/b/bd/Chris_Abrahams.jpg',
    image_license = 'CC BY 2.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Chris_Abrahams.jpg'
WHERE slug = 'chris-abrahams';
-- Adeaze: photo by The Cafe (Archive)
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/d/d5/Adeaze_on_The_Cafe.jpg',
    image_license = 'CC BY 3.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Adeaze_on_The_Cafe.jpg'
WHERE slug = 'adeaze';
-- Rudy Adrian: photo by Grutness
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/5/5a/Rudy_Adrian_240515.png',
    image_license = 'CC BY-SA 4.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Rudy_Adrian_240515.png'
WHERE slug = 'rudy-adrian';
-- Age Pryor: photo by Robigalia
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/9/92/Age_Pryor_1.jpg',
    image_license = 'CC BY 4.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Age_Pryor_1.jpg'
WHERE slug = 'age-pryor';
-- Alien Weaponry: photo by Wendy Collings from Wellington, New Zealand
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/b/b4/Alien_Weaponry_306_%2851461636504%29.jpg',
    image_license = 'CC BY-SA 2.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Alien_Weaponry_306_(51461636504).jpg'
WHERE slug = 'alien-weaponry';
-- Anika Moa: photo by Brendon & Keryn Doran
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/8/8e/Anikamoa.png',
    image_license = 'CC BY 2.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Anikamoa.png'
WHERE slug = 'anika-moa';
-- Avalanche City: photo by The Cafe (Archive)
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/8/88/Dave_Baxter_on_The_Cafe.jpg',
    image_license = 'CC BY 3.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Dave_Baxter_on_The_Cafe.jpg'
WHERE slug = 'avalanche-city';
-- The Bats: photo by Max Johns
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/4/44/New_Zealand_band_The_Bats.jpg',
    image_license = 'CC BY-SA 4.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:New_Zealand_band_The_Bats.jpg'
WHERE slug = 'the-bats';
-- Beastwars: photo by CoryHarris94
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/7/7f/Beastwars_2016.jpg',
    image_license = 'CC BY-SA 4.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Beastwars_2016.jpg'
WHERE slug = 'beastwars';
-- Daniel Bedingfield: photo by Web Summit
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/2/26/Daniel_Bedingfield_%2854137573611%29_%28cropped%29.jpg',
    image_license = 'CC BY 2.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Daniel_Bedingfield_(54137573611)_(cropped).jpg'
WHERE slug = 'daniel-bedingfield';
-- Benee: photo by Camryn Harker
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/1/1b/Benee_at_Laneway_Festival_2026_%28cropped%29.jpg',
    image_license = 'CC BY 4.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Benee_at_Laneway_Festival_2026_(cropped).jpg'
WHERE slug = 'benee';
-- Betchadupa: photo by Kris Krug at https://www.flickr.com/photos/kk
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/1/18/Liam_Finn_shot_by_Kris_Krug.jpg',
    image_license = 'CC BY-SA 2.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Liam_Finn_shot_by_Kris_Krug.jpg'
WHERE slug = 'betchadupa';
-- The Beths: photo by David Lee from Redmond, WA, USA
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/8/86/The_Beths_%2852617610120%29.jpg',
    image_license = 'CC BY 2.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:The_Beths_(52617610120).jpg'
WHERE slug = 'the-beths';
-- Birchville Cat Motel: photo by jaimelesfraises
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/d/da/Birchvillecm1.jpg',
    image_license = 'CC BY 2.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Birchvillecm1.jpg'
WHERE slug = 'birchville-cat-motel';
-- The Black Seeds: photo by Mike Higgott
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/b/b5/BlackSeeds1.jpg',
    image_license = 'CC BY-SA 2.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:BlackSeeds1.jpg'
WHERE slug = 'the-black-seeds';
-- Ginny Blackmore: photo by Lisa Kasha
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/b/be/GinnyBlackmoreProfile.png',
    image_license = 'CC BY-SA 3.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:GinnyBlackmoreProfile.png'
WHERE slug = 'ginny-blackmore';
-- Jack Body: photo by Gareth Watkins
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/b/b2/Jack_Body.jpeg',
    image_license = 'CC BY-SA 4.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Jack_Body.jpeg'
WHERE slug = 'jack-body';
-- Jonathan Bree: photo by Gareth Shute
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/7/74/Jonathan_Bree.jpg',
    image_license = 'CC BY-SA 4.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Jonathan_Bree.jpg'
WHERE slug = 'jonathan-bree';
-- Broods: photo by Justin Higuchi
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/5/57/Broods.jpg',
    image_license = 'CC BY 2.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Broods.jpg'
WHERE slug = 'broods';
-- The Brunettes: photo by Maryanne Ventrice
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/8/88/TheBrunettes.jpg',
    image_license = 'CC BY 2.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:TheBrunettes.jpg'
WHERE slug = 'the-brunettes';
-- Richard James Burgess: photo by Joe Vitale 5
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/b/b2/Richard_James_Burgess.jpg',
    image_license = 'CC BY-SA 4.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Richard_James_Burgess.jpg'
WHERE slug = 'richard-james-burgess';
-- Edwin Carr: photo by Dominique ENON
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/2/21/Edwin_Carr.jpg',
    image_license = 'CC BY-SA 3.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Edwin_Carr.jpg'
WHERE slug = 'edwin-carr';
-- Che Fu: photo by New Zealand Government, Office of the Governor-General
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/f/fb/Che_Fu_MNZM_%28cropped%29.jpg',
    image_license = 'CC BY 4.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Che_Fu_MNZM_(cropped).jpg'
WHERE slug = 'che-fu';
-- The Checks: photo by Robyn2000
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/a/a7/The_Checks_play_at_Homegrown_festival_in_Wellington%2C_NZ_Feb_2012.jpeg',
    image_license = 'CC BY-SA 2.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:The_Checks_play_at_Homegrown_festival_in_Wellington,_NZ_Feb_2012.jpeg'
WHERE slug = 'the-checks';
-- The Chills: photo by Greg Neate from Sussex, UK
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/e/e0/The_Chills_%281989%29.jpg',
    image_license = 'CC BY 2.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:The_Chills_(1989).jpg'
WHERE slug = 'the-chills';
-- Clap Clap Riot: photo by Wendy Collings from Wellington, New Zealand
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/4/4f/Clap_Clap_Riot_170_%2851477172471%29.jpg',
    image_license = 'CC BY-SA 2.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Clap_Clap_Riot_170_(51477172471).jpg'
WHERE slug = 'clap-clap-riot';
-- Jemaine Clement: photo by Bryan Berlin
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/c/cb/Jemaine_Clement_at_the_2026_Tribeca_Festival_-15_%28cropped%29.jpg',
    image_license = 'CC BY-SA 4.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Jemaine_Clement_at_the_2026_Tribeca_Festival_-15_(cropped).jpg'
WHERE slug = 'jemaine-clement';
-- The Clean: photo by Ewan Munro from London, UK
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/6/64/The_Clean_1.jpg',
    image_license = 'CC BY-SA 2.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:The_Clean_1.jpg'
WHERE slug = 'the-clean';
-- Ray Columbus: photo by Archives New Zealand from New Zealand
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/5/56/Ray_Columbus_%2827002761860%29_%28cropped%29.jpg',
    image_license = 'CC BY-SA 2.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Ray_Columbus_(27002761860)_(cropped).jpg'
WHERE slug = 'ray-columbus';
-- Crowded House: photo by Mick Muise
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/0/02/Crowded_House.jpg',
    image_license = 'CC BY 2.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Crowded_House.jpg'
WHERE slug = 'crowded-house';
-- Annie Crummer: photo by Charmed1977
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/c/ce/Annie_Crummer_in_concert.jpg',
    image_license = 'CC BY-SA 3.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Annie_Crummer_in_concert.jpg'
WHERE slug = 'annie-crummer';
-- The D4: photo by Masao Nakagami
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/a/ac/D4Band.jpg',
    image_license = 'CC BY-SA 2.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:D4Band.jpg'
WHERE slug = 'the-d4';
-- Dartz: photo by Kiwifan69
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/3/38/DARTZperformance21.jpg',
    image_license = 'CC BY-SA 4.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:DARTZperformance21.jpg'
WHERE slug = 'dartz';
-- The Datsuns: photo by THOR
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/7/70/TheDatsuns.jpg',
    image_license = 'CC BY 2.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:TheDatsuns.jpg'
WHERE slug = 'the-datsuns';
-- Mark de Clive-Lowe: photo by Prunk
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/d/d4/Mark_de_Clive-Lowe_in_Ljubljana%2C_Slovenia_by_Jan_Prunk_%282013%29.JPG',
    image_license = 'CC BY-SA 3.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Mark_de_Clive-Lowe_in_Ljubljana,_Slovenia_by_Jan_Prunk_(2013).JPG'
WHERE slug = 'mark-de-clive-lowe';
-- Julia Deans: photo by New Zealand Government, Office of the Governor-General
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/9/92/Julia_Deans_%28cropped%29.jpg',
    image_license = 'CC BY 4.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Julia_Deans_(cropped).jpg'
WHERE slug = 'julia-deans';
-- Delaney Davidson: photo by Government House (New Zealand) https://gg.govt.nz/copyright-and-licensing
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/2/25/Black_Sea%2C_Golden_Ladder_album_preview_party_DM1_3171-2_-_Delaney_Davidson.jpg',
    image_license = 'CC BY 4.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Black_Sea,_Golden_Ladder_album_preview_party_DM1_3171-2_-_Delaney_Davidson.jpg'
WHERE slug = 'delaney-davidson';
-- The Dead C: photo by ARCHIVES-LIVE Ben Lx
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/7/70/DeadC2010.png',
    image_license = 'CC BY 3.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:DeadC2010.png'
WHERE slug = 'the-dead-c';
-- Deja Voodoo: photo by Michael Coghlan from Adelaide, Australia
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/6/68/Deja_Voodoo_%2832628120784%29.jpg',
    image_license = 'CC BY-SA 2.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Deja_Voodoo_(32628120784).jpg'
WHERE slug = 'deja-voodoo';
-- Devilskin: photo by The Cafe (Archive)
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/5/52/Jennie_Skulander%2C_Tony_%22Nail%22_Vincent_on_The_Cafe.jpg',
    image_license = 'CC BY 3.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Jennie_Skulander,_Tony_%22Nail%22_Vincent_on_The_Cafe.jpg'
WHERE slug = 'devilskin';
-- Johnny Devlin: photo by New Zealand Government, Office of the Governor-General
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/1/14/Johnny_Devlin_MNZM_%28cropped%29.jpg',
    image_license = 'CC BY 4.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Johnny_Devlin_MNZM_(cropped).jpg'
WHERE slug = 'johnny-devlin';
-- Dimmer: photo by Reesec69
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/6/65/Dimmer_01.jpg',
    image_license = 'CC BY-SA 3.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Dimmer_01.jpg'
WHERE slug = 'dimmer';
-- Disasteradio: photo by Wendy Collings from Wellington, New Zealand
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/5/56/Disasteradio_031_%2851460718111%29.jpg',
    image_license = 'CC BY-SA 2.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Disasteradio_031_(51460718111).jpg'
WHERE slug = 'disasteradio';
-- Dave Dobbyn: photo by New Zealand Government, Office of the Governor-General
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/6/62/Sir_Dave_Dobbyn%2C_April_2021.jpg',
    image_license = 'CC BY 4.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Sir_Dave_Dobbyn,_April_2021.jpg'
WHERE slug = 'dave-dobbyn';
-- Graeme Downes: photo by New Zealand Government, Office of the Governor-General
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/9/97/Graeme_Downes_MNZM_%28cropped%29.jpg',
    image_license = 'CC BY 4.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Graeme_Downes_MNZM_(cropped).jpg'
WHERE slug = 'graeme-downes';
-- Dr Kevorkian & the Suicide Machine: photo by jordan reyne
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/f/f1/Jordanreyne-2013-04.jpg',
    image_license = 'CC BY-SA 3.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Jordanreyne-2013-04.jpg'
WHERE slug = 'dr-kevorkian-and-the-suicide-machine';
-- Dragon: photo by Mandy Hall
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/8/86/Dragon_at_the_ARIA_Hall_of_Fame.jpg',
    image_license = 'CC BY 2.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Dragon_at_the_ARIA_Hall_of_Fame.jpg'
WHERE slug = 'dragon';
-- Elemeno P: photo by Steffen Rusten from Auckland, New Zealand
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/d/de/Elemenop.jpg',
    image_license = 'CC BY-SA 2.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Elemenop.jpg'
WHERE slug = 'elemeno-p';
-- Evermore: photo by Flominator ( talk )
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/c/c3/Evermore_in_Freiburg_1010103.jpg',
    image_license = 'CC BY-SA 3.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Evermore_in_Freiburg_1010103.jpg'
WHERE slug = 'evermore';
-- Fat Freddy's Drop: photo by Sanellie
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/8/88/Fat_Freddys_Drop_Group_Photo.jpg',
    image_license = 'CC BY-SA 3.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Fat_Freddys_Drop_Group_Photo.jpg'
WHERE slug = 'fat-freddys-drop';
-- Fazerdaze: photo by Chensiyuan
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/1/16/1_fazerdaze_singapore_2023.jpg',
    image_license = 'CC BY-SA 4.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:1_fazerdaze_singapore_2023.jpg'
WHERE slug = 'fazerdaze';
-- The Feelers: photo by Mark
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/3/3a/The_Feelers.jpg',
    image_license = 'CC BY 2.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:The_Feelers.jpg'
WHERE slug = 'the-feelers';
-- Liam Finn: photo by Mike Walen
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/5/58/Liam_Mullane_Finn.jpg',
    image_license = 'CC BY-SA 3.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Liam_Mullane_Finn.jpg'
WHERE slug = 'liam-finn';
-- Neil Finn: photo by Raph_PH
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/2/26/FlMacWerchter080619_16_%2849921108512%29_%28cropped%29.jpg',
    image_license = 'CC BY 2.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:FlMacWerchter080619_16_(49921108512)_(cropped).jpg'
WHERE slug = 'neil-finn';
-- Tim Finn: photo by Stuart Sevastos
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/3/35/Tim_Finn_%40_Sir_Stewart_Bovell_Park_%288_1_12%29_%286693050143%29.jpg',
    image_license = 'CC BY 2.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Tim_Finn_@_Sir_Stewart_Bovell_Park_(8_1_12)_(6693050143).jpg'
WHERE slug = 'tim-finn';
-- Flight of the Conchords: photo by Raph_PH
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/2/20/Flight_Of_The_Conchords_-_Soho_Theatre_-_Sunday_25th_February_2018_ConchordsSoho250218-7_%2838761512730%29_%28cropped%29.jpg',
    image_license = 'CC BY 2.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Flight_Of_The_Conchords_-_Soho_Theatre_-_Sunday_25th_February_2018_ConchordsSoho250218-7_(38761512730)_(cropped).jpg'
WHERE slug = 'flight-of-the-conchords';
-- Fly My Pretties: photo by Kristina D.C. Hoeppner
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/9/96/Fly_My_Pretties_2013.jpg',
    image_license = 'CC BY-SA 2.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Fly_My_Pretties_2013.jpg'
WHERE slug = 'fly-my-pretties';
-- Brooke Fraser: photo by Justin Higuchi from Los Angeles, CA, USA
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/4/47/Brooke_Fraser_01_29_2015_-24_%2816237699620%29.jpg',
    image_license = 'CC BY 2.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Brooke_Fraser_01_29_2015_-24_(16237699620).jpg'
WHERE slug = 'brooke-fraser';
-- From Scratch: photo by Schwede66
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/3/31/From_Scratch_923.jpg',
    image_license = 'CC BY-SA 4.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:From_Scratch_923.jpg'
WHERE slug = 'from-scratch';
-- Fur Patrol: photo by Ratpony
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/6/61/Starrynights7.jpg',
    image_license = 'CC BY 3.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Starrynights7.jpg'
WHERE slug = 'fur-patrol';
-- Futurians: photo by Sheridan Dickson
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/f/f3/Futurians.jpg',
    image_license = 'CC BY 2.5',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Futurians.jpg'
WHERE slug = 'futurians';
-- Goldenhorse: photo by Digging For Fire
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/6/68/Goldenhorse_2005.jpg',
    image_license = 'CC BY 2.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Goldenhorse_2005.jpg'
WHERE slug = 'goldenhorse';
-- Nathan Haines: photo by Mark
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/b/b6/Nathan_Haines.jpg',
    image_license = 'CC BY 2.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Nathan_Haines.jpg'
WHERE slug = 'nathan-haines';
-- Ria Hall: photo by US Embassy from New Zealand
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/e/e1/Wahine_Toa_Leadership_Conference%2C_October_28_2016_%2829981680323%29.jpg',
    image_license = 'CC BY 2.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Wahine_Toa_Leadership_Conference,_October_28_2016_(29981680323).jpg'
WHERE slug = 'ria-hall';
-- Hammond Gamble: photo by Timothy Barnett
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/8/88/Hammond_Gamble.jpg',
    image_license = 'CC BY-SA 4.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Hammond_Gamble.jpg'
WHERE slug = 'hammond-gamble';
-- John Hanlon: photo by The original uploader was Pcaabplroa at Wikipedia .
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/c/cf/John_hanlon.jpg',
    image_license = 'CC BY-SA 3.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:John_hanlon.jpg'
WHERE slug = 'john-hanlon';
-- Aldous Harding: photo by Quejaytee
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/6/65/Aldous_Harding_at_the_2026_Montreux_Jazz_Festival_04.jpg',
    image_license = 'CC BY-SA 4.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Aldous_Harding_at_the_2026_Montreux_Jazz_Festival_04.jpg'
WHERE slug = 'aldous-harding';
-- Headless Chickens: photo by YSSYguy at English Wikipedia
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/e/e2/ChickensHomebake.JPG',
    image_license = 'CC BY-SA 3.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:ChickensHomebake.JPG'
WHERE slug = 'headless-chickens';
-- Head Like A Hole: photo by Hemi23
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/3/33/Head_Like_a_Hole_band_photo.jpg',
    image_license = 'CC BY-SA 3.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Head_Like_a_Hole_band_photo.jpg'
WHERE slug = 'head-like-a-hole';
-- Home Brew: photo by Robyn2000
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/3/35/Home_Brew%2C_Homegrown_festival%2C_Wellington%2C_2012.jpg',
    image_license = 'CC BY-SA 2.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Home_Brew,_Homegrown_festival,_Wellington,_2012.jpg'
WHERE slug = 'home-brew';
-- Calum Hood: photo by Misha Buzadji
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/a/a6/Calum_Hood_%285_Seconds_of_Summer%29_at_The_O2_Arena%2C_London%2C_2_April_2026_%2817%29.jpg',
    image_license = 'CC BY-SA 4.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Calum_Hood_(5_Seconds_of_Summer)_at_The_O2_Arena,_London,_2_April_2026_(17).jpg'
WHERE slug = 'calum-hood';
-- Horomona Horo: photo by New Zealand Government, Office of the Governor-General
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/b/b1/Horomona_Horo_%28cropped%29.jpg',
    image_license = 'CC BY 4.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Horomona_Horo_(cropped).jpg'
WHERE slug = 'horomona-horo';
-- House of Shem: photo by Mjdrysdale
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/8/80/House_of_Shem.jpg',
    image_license = 'CC BY 3.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:House_of_Shem.jpg'
WHERE slug = 'house-of-shem';
-- Howard Morrison Quartet: photo by Rykenberg Photography
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/e/e6/Howard_Morrison_Quartet_at_the_Crystal_Palace_Ballroom%2C_Mt_Eden_Road%2C_1959_%28cropped%29.jpg',
    image_license = 'CC BY 4.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Howard_Morrison_Quartet_at_the_Crystal_Palace_Ballroom,_Mt_Eden_Road,_1959_(cropped).jpg'
WHERE slug = 'howard-morrison-quartet';
-- Al Hunter: photo by Sinzt ( talk )
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/d/d5/Al_hunter.jpg',
    image_license = 'CC BY-SA 3.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Al_hunter.jpg'
WHERE slug = 'al-hunter';
-- I Am Giant: photo by 4possm
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/8/84/I_Am_Giant_2017.jpg',
    image_license = 'CC BY-SA 4.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:I_Am_Giant_2017.jpg'
WHERE slug = 'i-am-giant';
-- Greg Johnson: photo by Wendy Collings from Wellington, New Zealand
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/3/30/Greg_Johnson_200_%2851477403658%29.jpg',
    image_license = 'CC BY-SA 2.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Greg_Johnson_200_(51477403658).jpg'
WHERE slug = 'greg-johnson';
-- Katchafire: photo by Ciell
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/a/a9/ZC22_Katchafire_%284%29.jpg',
    image_license = 'CC BY-SA 4.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:ZC22_Katchafire_(4).jpg'
WHERE slug = 'katchafire';
-- Kids of 88: photo by Catherine Conroy, Online Marketing, Sony Music Entertainment
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/4/41/KIDSOF88final.jpg',
    image_license = 'CC BY-SA 3.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:KIDSOF88final.jpg'
WHERE slug = 'kids-of-88';
-- Eliza Keil: photo by Rykenberg Photography
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/b/b9/Studio_portrait_of_singer_Eliza_Keil%2C_1968_-_2_%28cropped%29.jpg',
    image_license = 'CC BY 4.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Studio_portrait_of_singer_Eliza_Keil,_1968_-_2_(cropped).jpg'
WHERE slug = 'eliza-keil';
-- Chris Knox: photo by Spmp1970
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/c/c2/Chrisknox.jpg',
    image_license = 'CC BY-SA 4.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Chrisknox.jpg'
WHERE slug = 'chris-knox';
-- Ladi6: photo by Trey Guinn , Penyulap
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/4/4e/Ladi_6tc.jpg',
    image_license = 'CC BY 2.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Ladi_6tc.jpg'
WHERE slug = 'ladi6';
-- Ladyhawke: photo by Matt Dinnery from Sunderland, United Kingdom
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/d/d6/Evolution_Festival_2009.jpg',
    image_license = 'CC BY 2.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Evolution_Festival_2009.jpg'
WHERE slug = 'ladyhawke';
-- Shona Laing: photo by Dramatic
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/9/95/Shona_Laing.jpg',
    image_license = 'CC BY-SA 3.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Shona_Laing.jpg'
WHERE slug = 'shona-laing';
-- Like A Storm: photo by AnarchistiCookie
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/b/b1/Chris_playing_the_didgeridoo_live.jpg',
    image_license = 'CC BY-SA 4.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Chris_playing_the_didgeridoo_live.jpg'
WHERE slug = 'like-a-storm';
-- Lorde: photo by Raph_PH
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/3/30/Lorde_Glasto2025-9_%28cropped%29.jpg',
    image_license = 'CC BY 4.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Lorde_Glasto2025-9_(cropped).jpg'
WHERE slug = 'lorde';
-- Eddie Low: photo by Archives New Zealand
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/b/bb/Eddie_Low_in_1970s.png',
    image_license = 'CC BY 2.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Eddie_Low_in_1970s.png'
WHERE slug = 'eddie-low';
-- Jordan Luck: photo by New Zealand Government, Office of the Governor-General
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/1/1c/Jordan_Luck_MNZM_%28cropped%29.jpg',
    image_license = 'CC BY 4.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Jordan_Luck_MNZM_(cropped).jpg'
WHERE slug = 'jordan-luck';
-- Tim Maddren: photo by Tim Navarro
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/1/11/Tim_Maddren.jpg',
    image_license = 'CC BY 4.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Tim_Maddren.jpg'
WHERE slug = 'tim-maddren';
-- Malvina Major: photo by New Zealand Government, Office of the Governor-General
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/4/46/Malvina_Major_ONZ_2018_%28cropped%29.jpg',
    image_license = 'CC BY 4.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Malvina_Major_ONZ_2018_(cropped).jpg'
WHERE slug = 'malvina-major';
-- Marlon Williams: photo by Bruce Baker
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/0/03/Marlon_Williams.jpg',
    image_license = 'CC BY 2.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Marlon_Williams.jpg'
WHERE slug = 'marlon-williams';
-- Moana Maree Maniapoto: photo by The Cafe (Archive)
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/b/bc/Moana_Maniapoto_on_The_Cafe.jpg',
    image_license = 'CC BY 3.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Moana_Maniapoto_on_The_Cafe.jpg'
WHERE slug = 'moana-maree-maniapoto';
-- Dennis Marsh: photo by New Zealand Government, Office of the Governor-General
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/6/62/Dennis_Marsh_MNZM_%28cropped%29.jpg',
    image_license = 'CC BY 4.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Dennis_Marsh_MNZM_(cropped).jpg'
WHERE slug = 'dennis-marsh';
-- Elizabeth Marvelly: photo by New Zealand Government, Office of the Governor-General
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/a/ab/Lizzie_Marvelly_2018_%28cropped%29.jpg',
    image_license = 'CC BY 4.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Lizzie_Marvelly_2018_(cropped).jpg'
WHERE slug = 'elizabeth-marvelly';
-- Ricky May: photo by Rykenberg Photography
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/e/e3/Ricky_May_at_the_Colony_Club%2C_Nelson_Street%2C_1961_%28cropped%29.jpg',
    image_license = 'CC BY 4.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Ricky_May_at_the_Colony_Club,_Nelson_Street,_1961_(cropped).jpg'
WHERE slug = 'ricky-may';
-- Jamie McDell: photo by The Cafe (Archive)
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/1/19/Jamie_McDell_on_The_Cafe.jpg',
    image_license = 'CC BY 3.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Jamie_McDell_on_The_Cafe.jpg'
WHERE slug = 'jamie-mcdell';
-- Bret McKenzie: photo by Mingle Media TV
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/9/9b/Bret_McKenzie_Muppets_Most_Wanted_Premiere_%28cropped%29.jpg',
    image_license = 'CC BY-SA 2.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Bret_McKenzie_Muppets_Most_Wanted_Premiere_(cropped).jpg'
WHERE slug = 'bret-mckenzie';
-- Ryan McPhun and the Ruby Suns: photo by rawkblog.blogspot.com
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/b/bc/TheRubySuns.jpg',
    image_license = 'CC BY 2.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:TheRubySuns.jpg'
WHERE slug = 'ryan-mcphun-and-the-ruby-suns';
-- Midnight Youth: photo by techedlive
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/f/fc/Midnight_Youth.jpg',
    image_license = 'CC BY-SA 2.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Midnight_Youth.jpg'
WHERE slug = 'midnight-youth';
-- Mild Orange: photo by OhHelloRememberMe
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/8/89/Baden2019.jpg',
    image_license = 'CC BY-SA 4.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Baden2019.jpg'
WHERE slug = 'mild-orange';
-- The Mint Chicks: photo by Flickr user pumicehead / Brent Simpson
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/7/7b/Mint_Chicks.jpg',
    image_license = 'CC BY-SA 2.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Mint_Chicks.jpg'
WHERE slug = 'the-mint-chicks';
-- Misfits of Science: photo by MisfitsofScience
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/8/89/MOS_MMMHMM.png',
    image_license = 'CC BY 4.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:MOS_MMMHMM.png'
WHERE slug = 'misfits-of-science';
-- Moana and the Moahunters: photo by The Cafe (Archive)
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/b/bc/Moana_Maniapoto_on_The_Cafe.jpg',
    image_license = 'CC BY 3.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Moana_Maniapoto_on_The_Cafe.jpg'
WHERE slug = 'moana-and-the-moahunters';
-- Connan Mockasin: photo by Paul Hudson
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/4/41/Connan_Mockasin_2011.jpg',
    image_license = 'CC BY 2.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Connan_Mockasin_2011.jpg'
WHERE slug = 'connan-mockasin';
-- The Mockers: photo by Wendy Collings from Wellington, New Zealand
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/b/b5/The_Mockers_205_%2851459312957%29.jpg',
    image_license = 'CC BY-SA 2.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:The_Mockers_205_(51459312957).jpg'
WHERE slug = 'the-mockers';
-- Willy Moon: photo by aarosenthal
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/f/fc/Willy_Moon_Midi_2012.jpg',
    image_license = 'CC BY-SA 3.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Willy_Moon_Midi_2012.jpg'
WHERE slug = 'willy-moon';
-- Jenny Morris: photo by Eva Rinaldi
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/0/01/Jenny_Morris_at_APRA_Music_Awards_2012.jpg',
    image_license = 'CC BY-SA 2.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Jenny_Morris_at_APRA_Music_Awards_2012.jpg'
WHERE slug = 'jenny-morris';
-- Mt Eden: photo by Mtedendnb08
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/7/77/Mt._Eden.jpg',
    image_license = 'CC BY-SA 4.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Mt._Eden.jpg'
WHERE slug = 'mt-eden';
-- Muroki: photo by Gwlanog
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/f/fa/Muroki_2024.jpg',
    image_license = 'CC BY 4.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Muroki_2024.jpg'
WHERE slug = 'muroki';
-- Warwick Murray: photo by Wozza1972
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/e/ea/Warwick_Murray%2C_PhD.jpg',
    image_license = 'CC BY-SA 4.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Warwick_Murray,_PhD.jpg'
WHERE slug = 'warwick-murray';
-- The Naked and Famous: photo by Jax 0677
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/b/ba/The_Naked_And_Famous_2016_003.jpg',
    image_license = 'CC BY-SA 4.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:The_Naked_And_Famous_2016_003.jpg'
WHERE slug = 'the-naked-and-famous';
-- The Narcs: photo by The Cafe (Archive)
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/b/b3/Liam_Ryan%2C_Tony_Waine_on_The_Cafe.jpg',
    image_license = 'CC BY 3.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Liam_Ryan,_Tony_Waine_on_The_Cafe.jpg'
WHERE slug = 'the-narcs';
-- Tami Neilson: photo by Andrew Lorien
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/d/d4/Tami_Neilson.jpg',
    image_license = 'CC BY-SA 2.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Tami_Neilson.jpg'
WHERE slug = 'tami-neilson';
-- Mike Nock: photo by Andrew Lorien
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/7/70/Mike_Nock.jpg',
    image_license = 'CC BY-SA 2.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Mike_Nock.jpg'
WHERE slug = 'mike-nock';
-- Simon O'Neill: photo by Siegfried1971
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/2/26/Simon_O%27Neill%2C_Tenor.jpg',
    image_license = 'CC BY 2.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Simon_O%27Neill,_Tenor.jpg'
WHERE slug = 'simon-oneill';
-- Opshop: photo by techedlive
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/d/d1/Opshop.jpg',
    image_license = 'CC BY-SA 2.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Opshop.jpg'
WHERE slug = 'opshop';
-- Rosy Parlane: photo by Sheridan Dickson
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/a/a0/Rosy_Parlane%2C_Port_Chalmers_2011.jpg',
    image_license = 'CC BY 2.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Rosy_Parlane,_Port_Chalmers_2011.jpg'
WHERE slug = 'rosy-parlane';
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/0/06/Sophia_Tupuola.jpg',
    image_license = 'CC BY-SA 3.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Sophia_Tupuola.jpg'
WHERE slug = 'payola';
-- The Phoenix Foundation: photo by Emily Walker
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/2/26/Sam%2C_Luke_%26_Conrad.jpg',
    image_license = 'CC BY-SA 2.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Sam,_Luke_%26_Conrad.jpg'
WHERE slug = 'the-phoenix-foundation';
-- Anita Prime: photo by New Zealand Government, Office of the Governor-General
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/e/e7/Anita_Prime_QSM_%28cropped%29.jpg',
    image_license = 'CC BY 4.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Anita_Prime_QSM_(cropped).jpg'
WHERE slug = 'anita-prime';
-- Push Push: photo by WikiMediaNZ
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/5/58/Push_Push_Photo_1.jpg',
    image_license = 'CC BY-SA 4.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Push_Push_Photo_1.jpg'
WHERE slug = 'push-push';
-- John Rae: photo by Jock rae
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/1/1d/John_Rae_musician-composer.jpg',
    image_license = 'CC BY-SA 4.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:John_Rae_musician-composer.jpg'
WHERE slug = 'john-rae';
-- Nadia Reid: photo by Kevin Prince
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/f/fd/Nadia_sings_%2850662622467%29.jpg',
    image_license = 'CC BY-SA 2.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Nadia_sings_(50662622467).jpg'
WHERE slug = 'nadia-reid';
-- The Renderers: photo by Smallestbeast
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/5/54/The_Renderers%2C_The_Redwood%2C_Los_Angeles_2014.jpg',
    image_license = 'CC BY-SA 4.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:The_Renderers,_The_Redwood,_Los_Angeles_2014.jpg'
WHERE slug = 'the-renderers';
-- Jordan Reyne: photo by jordan reyne
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/f/f1/Jordanreyne-2013-04.jpg',
    image_license = 'CC BY-SA 3.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Jordanreyne-2013-04.jpg'
WHERE slug = 'jordan-reyne';
-- The Ruby Suns: photo by rawkblog.blogspot.com
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/b/bc/TheRubySuns.jpg',
    image_license = 'CC BY 2.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:TheRubySuns.jpg'
WHERE slug = 'the-ruby-suns';
-- Dane Rumble: photo by Taifarious1
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/c/ce/Dane_Rumble%2C_Sky_Tower_Concert_26-3-10_.jpg',
    image_license = 'CC BY-SA 3.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Dane_Rumble,_Sky_Tower_Concert_26-3-10_.jpg'
WHERE slug = 'dane-rumble';
-- Bic Runga: photo by Nick Chappell
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/a/a4/Runga2_small.jpg',
    image_license = 'CC BY 3.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Runga2_small.jpg'
WHERE slug = 'bic-runga';
-- Savage: photo by Rishi C
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/0/06/Savage_Deceptikonz_2007_%28cropped%29.jpg',
    image_license = 'CC BY-SA 3.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Savage_Deceptikonz_2007_(cropped).jpg'
WHERE slug = 'savage';
-- Scribe: photo by GFC Films
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/b/bd/Scribe_New_Zealand_Rapper_2019_%28cropped%29.jpg',
    image_license = 'CC BY-SA 2.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Scribe_New_Zealand_Rapper_2019_(cropped).jpg'
WHERE slug = 'scribe';
-- Shepherds Reign: photo by The Cafe (Archive)
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/b/bd/Shepherds_Reign_on_The_Cafe.jpg',
    image_license = 'CC BY 3.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Shepherds_Reign_on_The_Cafe.jpg'
WHERE slug = 'shepherds-reign';
-- Shihad: photo by Que Sara Sera
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/a/a2/Shihad_-_2016.jpg',
    image_license = 'CC BY 2.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Shihad_-_2016.jpg'
WHERE slug = 'shihad';
-- Shocking Pinks: photo by Paul Hudson from United Kingdom
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/0/07/Rockaway_Beach_Day_3_Shocking_Pinks_%2822094233892%29.jpg',
    image_license = 'CC BY 2.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Rockaway_Beach_Day_3_Shocking_Pinks_(22094233892).jpg'
WHERE slug = 'shocking-pinks';
-- Six60: photo by Six60
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/5/54/Six60_homegrown_2012.JPG',
    image_license = 'CC BY-SA 3.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Six60_homegrown_2012.JPG'
WHERE slug = 'six60';
-- SJD: photo by GreekDuke2
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/d/d2/SJD_in_a_screenshot_in_his_West_Auckland_HQ%2C_2015.png',
    image_license = 'CC BY-SA 4.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:SJD_in_a_screenshot_in_his_West_Auckland_HQ,_2015.png'
WHERE slug = 'sjd';
-- Slim: photo by Chamwad
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/1/14/Slim_media_photo_Chch_bluewall.jpg',
    image_license = 'CC BY-SA 4.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Slim_media_photo_Chch_bluewall.jpg'
WHERE slug = 'slim';
-- Jon Stevens: photo by Jon Stevens
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/a/a3/Jon_Stevens.jpg',
    image_license = 'CC BY-SA 3.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Jon_Stevens.jpg'
WHERE slug = 'jon-stevens';
-- Straitjacket Fits: photo by Unknown photographer
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/9/98/Straitjacket_Fits_1991.jpg',
    image_license = 'CC BY 3.0 nz',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Straitjacket_Fits_1991.jpg'
WHERE slug = 'straitjacket-fits';
-- Tiki Taane: photo by Wiremu Stadtwald Demchick
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/3/3c/Tiki_Taane_at_Soundsplash_03.JPG',
    image_license = 'CC BY 4.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Tiki_Taane_at_Soundsplash_03.JPG'
WHERE slug = 'tiki-taane';
-- Inia Te Wiata: photo by Archives New Zealand
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/9/9c/Inia_Te_Wiata.jpg',
    image_license = 'CC BY 2.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Inia_Te_Wiata.jpg'
WHERE slug = 'inia-te-wiata';
-- Jon Toogood: photo by New Zealand Government, Office of the Governor-General
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/e/e3/Jon_Toogood_2020_%28cropped%29.jpg',
    image_license = 'CC BY 4.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Jon_Toogood_2020_(cropped).jpg'
WHERE slug = 'jon-toogood';
-- Topp Twins: photo by canmark
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/1/10/The_Topp_Twins.jpg',
    image_license = 'CC BY 2.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:The_Topp_Twins.jpg'
WHERE slug = 'topp-twins';
-- TrinityRoots: photo by Wiremu Stadtwald Demchick
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/f/ff/TrinityRoots_at_Soundsplash_12.JPG',
    image_license = 'CC BY 4.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:TrinityRoots_at_Soundsplash_12.JPG'
WHERE slug = 'trinityroots';
-- Truth: photo by Truthtristan
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/8/8b/Truth-416.jpg',
    image_license = 'CC BY 3.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Truth-416.jpg'
WHERE slug = 'truth';
-- Ulcerate: photo by Amaya & Laurent
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/f/f9/Ulcerate_2014.jpg',
    image_license = 'CC BY 2.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Ulcerate_2014.jpg'
WHERE slug = 'ulcerate';
-- Unknown Mortal Orchestra: photo by Gabri Guerrero
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/4/48/Unknown_Mortal_Orchestra_%282015%29.jpg',
    image_license = 'CC BY 2.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Unknown_Mortal_Orchestra_(2015).jpg'
WHERE slug = 'unknown-mortal-orchestra';
-- The Veils: photo by Hay Kranen
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/5/56/The_Veils_Melkweg_2023_%28Q1469861%29.jpg',
    image_license = 'CC BY 4.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:The_Veils_Melkweg_2023_(Q1469861).jpg'
WHERE slug = 'the-veils';
-- Stan Walker: photo by Champochampo
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/8/82/Stan_Walker_Wiki_Image_%28cropped%29.png',
    image_license = 'CC BY-SA 4.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Stan_Walker_Wiki_Image_(cropped).png'
WHERE slug = 'stan-walker';
-- Dean Wareham: photo by Dhpito
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/e/e1/Dean-wareham-agapito-22.jpg',
    image_license = 'CC BY-SA 4.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Dean-wareham-agapito-22.jpg'
WHERE slug = 'dean-wareham';
-- Darren Watson: photo by Darren Watson NZ
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/e/e4/Darren_Watson_2017.jpg',
    image_license = 'CC BY-SA 4.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Darren_Watson_2017.jpg'
WHERE slug = 'darren-watson';
-- Hayley Westenra: photo by The original uploader was Andrew D White at English Wikipedia .
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/7/76/HayleyWestenraWikipedia1.jpg',
    image_license = 'CC BY-SA 3.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:HayleyWestenraWikipedia1.jpg'
WHERE slug = 'hayley-westenra';
-- Gin Wigmore: photo by techedlive
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/3/37/Gin_Wigmore.jpg',
    image_license = 'CC BY-SA 2.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Gin_Wigmore.jpg'
WHERE slug = 'gin-wigmore';
-- Pixie Williams: photo by BlueSmokeRecords
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/a/af/Pixie_Williams.jpg',
    image_license = 'CC BY-SA 3.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Pixie_Williams.jpg'
WHERE slug = 'pixie-williams';
-- Martin Winch: photo by Pauline Berry
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/c/c5/Martin_Winch.jpg',
    image_license = 'CC BY-SA 3.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Martin_Winch.jpg'
WHERE slug = 'martin-winch';
-- Yulia: photo by EvilQueenAcidBurn (XenaDance on Flickr )
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/d/d1/Yulia_MacLean.jpg',
    image_license = 'CC BY-SA 3.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Yulia_MacLean.jpg'
WHERE slug = 'yulia';
-- Yumi Zouma: photo by Yumi75020
UPDATE public.musicians
SET image_url = 'https://upload.wikimedia.org/wikipedia/commons/a/a9/Yumi_Zouma.jpg',
    image_license = 'CC BY 4.0',
    image_source_url = 'https://commons.wikimedia.org/wiki/File:Yumi_Zouma.jpg'
WHERE slug = 'yumi-zouma';

COMMIT;
