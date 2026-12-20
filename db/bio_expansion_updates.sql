-- Aotearoa Music Makers - bio_short expansion for all seeded acts
-- SAFE version (recommended): conditional overwrite that never clobbers manual admin edits
--
-- HOW TO RUN IN SUPABASE SQL EDITOR:
--   1. Open the project in https://supabase.com/dashboard, go to SQL Editor, click New query.
--   2. Paste the whole contents of this file (from BEGIN; to COMMIT;) and click Run.
--   3. Check the result with:
--        SELECT slug, length(bio_short) FROM public.musicians ORDER BY slug;
--
-- 435 of 437 seeded acts are updated. KERI (keri) and Metal Fusion (metal-fusion) are intentionally
-- left unchanged: their linked Wikipedia pages are a Bakersfield radio station and the Beyblade manga,
-- and no reliable public information identifying an NZ musician under those names was found.
-- Bios are original rewrites based on Wikipedia and NZ sources (e.g. AudioCulture); see reports/bio_expansion_report.md.

BEGIN;

-- 1814 (lesser_known)
UPDATE public.musicians
SET bio_short = '1814 are a New Zealand roots reggae band that grew from a family trio started in 2004 by Patu Colbert together with Shaun and Jimmy, his sons, later expanding to a larger line-up with Darren Katene singing lead. The name honours the year missionary Samuel Marsden preached the first Christian sermon in New Zealand. Albums include Jah Rydem (2008) and Relax (2012).'
WHERE slug = '1814' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Associated with Aotearoa New Zealand, 1814 works in the reggae tradition as a band.');

-- 3 The Hard Way (lesser_known)
UPDATE public.musicians
SET bio_short = '3 The Hard Way, formed in 1994, were among the first New Zealand hip hop acts to top the local charts. Debut single "Hip Hop Holiday" spent three weeks at number one and reached number 17 in Australia. After a long hiatus, "It''s On (Move to This)", featuring Clement Karauti, gave them a second chart-topper in 2003.'
WHERE slug = '3-the-hard-way' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Aotearoa New Zealand in the 1990s, 3 The Hard Way built a signature sound in hip hop as a band.');

-- The 3Ds (moderate)
UPDATE public.musicians
SET bio_short = 'The 3Ds were a noise pop band from Dunedin, active from 1988 to 1997 and formed by Dominic Stones, David Saunders and Denise Roughan; the band''s name refers to all three founders'' names starting with D. David Mitchell joined in 1989 and brought the twin-guitar attack that became the band''s trademark, and he also created most of their record artwork. Signed to Flying Nun, they released Hellzapoppin'' and The Venus Trail (1993), and toured the United States and Australia between 1992 and 1995, including an Australian tour with the Lemonheads.'
WHERE slug = 'the-3ds' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Dunedin, Otago, noise pop band The 3Ds first began releasing music in 1988. Recording alongside imprints such as Flying Nun Records, The 3Ds carved out a lasting local following.');

-- 48May (lesser_known)
UPDATE public.musicians
SET bio_short = '48May were a Hamilton pop rock band, including Shannon Brown of Tadpole, named after the house at 48 May Street where they lived as university students. Their debut album The Mad Love went gold in New Zealand, and Streetlights and Shadows came out through Triple Vision in Japan, leading to a Japanese tour.'
WHERE slug = '48may' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Hamilton, Waikato in the 2000s, 48May built a signature sound in pop rock as a band.');

-- 8 Foot Sativa (moderate)
UPDATE public.musicians
SET bio_short = '8 Foot Sativa are an extreme metal band from Auckland, formed in 1998 by school friends Brent Fox and Gary Smith, who met while at Massey High School. In their early days they played covers of bands such as Pantera, Metallica and Slayer before turning to original material. Their self-titled single sat at number one on the chart of the late-night music show M2 for 12 weeks, remaining on that chart for seven months. The band has toured and released albums overseas, sharing stages with acts including Korn, Motörhead, Slipknot and Shihad.'
WHERE slug = '8-foot-sativa' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Auckland, death metal band 8 Foot Sativa first began releasing music in 1998. Recording alongside imprints such as Intergalactic Records and Roadrunner Records, 8 Foot Sativa carved out a lasting local following.');

-- Aaradhna (moderate)
UPDATE public.musicians
SET bio_short = 'Aaradhna Patel, a New Zealand singer with Samoan and Indian heritage, started writing her own songs at the age of 11. Her breakthrough came in 2004 when she featured on "Getting Stronger" by the group Adeaze, which went to number one. Her debut album, I Love You, made the top 20, and "They Don''t Know", a duet with Savage, became a top five hit and appeared in the film Sione''s Wedding. In later years she has recorded under the name Rotrang.'
WHERE slug = 'aaradhna' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Wellington, Aaradhna stepped onto the R&B stage in 2004 as a songwriter and vocalist. Weaving together R&B and soul, Aaradhna drew wide attention with tracks such as "Getting Stronger".');

-- Able Tasmans (moderate)
UPDATE public.musicians
SET bio_short = 'Able Tasmans were an indie pop band from Auckland, started in 1983 by Graeme Humphreys and Craig Baxter, taking their name from the Dutch explorer Abel Tasman. Their records came out on Flying Nun, among them the 1987 debut A Cuppa Tea and a Lie Down, which Trouser Press praised as one of the finest New Zealand albums. With former Verlaines bassist Jane Dodd in the line-up they recorded Hey Spinner! (1990) and The Shape of Dolls (1993), and the band split up after releasing Store in a Cool Place in 1996.'
WHERE slug = 'able-tasmans' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Auckland in the 1980s, Able Tasmans built a signature sound in indie pop as a duo. Recording alongside imprints such as Flying Nun Records, Able Tasmans carved out a lasting local following.');

-- Chris Abrahams (well_known)
UPDATE public.musicians
SET bio_short = 'Born in Ōamaru in 1961, Chris Abrahams is a pianist and keyboard player from New Zealand who has built his career in Australia. In 1980 he co-founded the Sydney jazz group Benders with saxophonist Dale Barlow, bassist Lloyd Swanton and drummer Louis Burdett, playing on all three of their albums before the group ended in 1985, and he contributed piano to Laughing Clowns'' Law of Nature. After a spell in the dance pop group The Sparklers, he formed The Necks in 1987 with Swanton and drummer Tony Buck, an experimental jazz trio whose long, slowly evolving improvisations became internationally admired across 16 studio albums. With the group he won APRA Awards for Most Performed Jazz Work for "Drive By" and "Mosquito". He also recorded moody soul pop as a duo with singer Melanie Oxley between 1989 and 2003, and has released ten albums under his own name.'
WHERE slug = 'chris-abrahams' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Aotearoa New Zealand, Chris Abrahams stepped onto the jazz stage in 1980 as a musician. Recording alongside imprints such as Hot/Making Waves and Vegetable/Vitamin, Chris Abrahams carved out a lasting local following.');

-- Richard Adams (moderate)
UPDATE public.musicians
SET bio_short = 'Richard Adams (born 1957 in London) is a jazz violinist and abstract artist based in Wellington. He learned the violin from his mother and played in the Wellington Symphonia while still a teenager. He earned acclaim with the group Neon Quaver, and in 1989 he formed the Nairobi Trio with guitarist John Quigley and bassist Aaron Coddel. He also co-directed the 1979 feature film Artman.'
WHERE slug = 'richard-adams' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Out of Wellington, jazz violinist Richard Adams has shaped a distinct corner of the local scene. Working in jazz, Richard Adams earned a dedicated audience across Aotearoa.');

-- Adeaze (lesser_known)
UPDATE public.musicians
SET bio_short = 'Adeaze are an Auckland R&B and soul duo, the brothers Viiz and Nainz Tupai, raised singing in church. Brotha D of Dawn Raid brought them onto the 1999 compilation Southside Story. Their 2004 debut Always and for Real topped the New Zealand album chart, led by the number one single "Getting Stronger", featuring Aaradhna.'
WHERE slug = 'adeaze' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Auckland in the 2000s, Adeaze built a signature sound in R&B as a duo.');

-- Rudy Adrian (lesser_known)
UPDATE public.musicians
SET bio_short = 'Rudy Adrian, born Rudy Hueting in 1965, is a Dunedin ambient musician and sound engineer who has created music and sound effects for television, advertisements and short films. His first mini-album, SubAntarctica, grew from a multimedia arts project in the subantarctic islands. He co-hosts an ambient show on Dunedin''s Radio One and has performed in venues from concert halls to planetaria.'
WHERE slug = 'rudy-adrian' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Associated with Dunedin, Otago, Rudy Adrian works in the ambient tradition as a musician.');

-- Age Pryor (lesser_known)
UPDATE public.musicians
SET bio_short = 'Age Pryor is a Wellington multi-instrumentalist and songwriter who helped found the Wellington International Ukulele Orchestra and contributes to the collective Fly My Pretties. His solo albums include City Chorus (2003), Shanks'' Pony (2007) and Invisible Lines (2021). Two of his songs appeared in Taika Waititi''s film Eagle Versus Shark, and he has played in the band backing Flight of the Conchords.'
WHERE slug = 'age-pryor' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Representing Wellington, Age Pryor contributes to Aotearoa New Zealand''s music landscape as a songwriter and vocalist.');

-- The Fan Club (moderate)
UPDATE public.musicians
SET bio_short = 'Aishah and the Fan Club, usually shortened to the Fan Club, were a pop and dance group active in New Zealand in the late 1980s and early 1990s. Debut album Sensation (1988) produced three top 20 singles in New Zealand and Malaysia, including "Paradise" and a remake of Spagna''s "Call Me". Respect the Beat followed with further hits, and a remix of "Don''t Let Me Fall Alone" earned US Top 40 airplay. The group took out the 1991 New Zealand Music Award for International Artist.'
WHERE slug = 'the-fan-club' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Aotearoa New Zealand in the 1980s, The Fan Club built a signature sound in pop as a band. Listeners know The Fan Club for standout singles such as "Sensation".');

-- Alien Weaponry (well_known)
UPDATE public.musicians
SET bio_short = 'Alien Weaponry are a heavy metal band from Waipū who started out in Auckland in 2010, when brothers Henry and Lewis de Jong were only 10 and 8, taking their name from the film District 9. They have iwi ties to Ngāti Pikiao and Ngāti Raukawa, and every member of the current trio, bassist Tūranga Morgan-Edmonds included, is of Māori descent; several of their songs are written and performed in te reo Māori. Their musician father Niel manages the group, which supported Devilskin on tour in 2014 and opened for Shihad at the Powerstation in Auckland the next year. Runners-up in the 2015 Smokefree Rockquest, they won the national finals of both Rockquest and Smokefree Pacifica Beats in 2016. They are thought to be the youngest recipients of NZ On Air funding, for "Rū Ana Te Whenua". In 2018 they toured Europe and North America, opening for Ministry and appearing at festivals such as Wacken Open Air.'
WHERE slug = 'alien-weaponry' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Waipū, Northland in the 2010s, Alien Weaponry built a signature sound in groove metal as a band. Recording alongside imprints such as Napalm Records, Alien Weaponry carved out a lasting local following. The story intersects with wider Aotearoa music circles including Wyatt Channings and Ethan Trembath.');

-- Steve Allen (lesser_known)
UPDATE public.musicians
SET bio_short = 'Born Alan Stephenson, Steve Allen is a singer who was one of New Zealand''s popular male vocalists during the 1970s. He began with the Wellington group the Lost Souls and left in 1968 to go solo. His peak came in 1973, when he was named Best Male Vocalist at the RATA awards, took "Top of the World" to number one, and had a hit with his own song "Join Together", later used as the theme for the 1974 Commonwealth Games.'
WHERE slug = 'steve-allen' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Out of Aotearoa New Zealand, pop vocalist Steve Allen has shaped a distinct corner of the local scene.');

-- Anderson and Wise (moderate)
UPDATE public.musicians
SET bio_short = 'Anderson and Wise were a Wellington pop duo of Ted Taptiklis and Tony Kaye whose songs were recorded by other New Zealand and Australian artists. In 1972 they were among seven finalists, alongside Shona Laing and Steve Gilpin, in a national talent contest, and in 1973 they won a songwriting section with "The Boy From Dundee". That song, performed by Kamahl, and "A Quiet Song", performed by The Rumour, featured in the contest tied to the 1974 Commonwealth Games.'
WHERE slug = 'anderson-and-wise' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Representing Wellington, Anderson and Wise brings a pop voice to Aotearoa music as a duo. Recording alongside imprints such as Ode Records, Anderson and Wise carved out a lasting local following.');

-- Annah Mac (lesser_known)
UPDATE public.musicians
SET bio_short = 'Annah Mac is a singer-songwriter and producer from New Zealand who moved to Auckland at 17 and signed with the New Zealand arm of Sony Music late in 2009. Her debut album, Little Stranger (2011), spent seven weeks on the album chart, and its single "Girl in Stilettos" was certified double platinum. In 2012 she opened for One Direction''s New Zealand shows and won an International Songwriting Award for the song "Celia".'
WHERE slug = 'annah-mac' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Representing Aotearoa New Zealand, Annah Mac contributes to Aotearoa New Zealand''s music landscape as a singer-songwriter.');

-- Antagonist A.D. (moderate)
UPDATE public.musicians
SET bio_short = 'Antagonist A.D. are an Auckland metalcore band started in 2005 by singer Sam Crocker together with Joshua Moffitt on bass, drawing on fast American and European hardcore such as Maroon. Their first demo was recorded with Ulcerate drummer Jamie Saint Merat. Debut album These Cities, Our Graves was tracked in 2006 by David Baxter, later known as Avalanche City, and released on 1157 Records. The band toured Australia and signed to Melbourne''s Trial & Error Records.'
WHERE slug = 'antagonist-ad' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Auckland, Antagonist A.D. stepped onto the metalcore stage in 2005 as a band. Recording alongside imprints such as Greyscale Records and UNFD, Antagonist A.D. carved out a lasting local following.');

-- Ardijah (moderate)
UPDATE public.musicians
SET bio_short = 'Ardijah are an Auckland group formed in 1979 who describe their blend of funk, Polynesian influences and R&B as "Polyfonk". After years as a covers band, they released the revamped debut album Take a Chance (1988), which went platinum in New Zealand. Singer Betty-Anne and bassist and producer Ryan Monga led a move to Sydney in 1990, and "Gimme Time" reached a wider audience through the 1994 film Once Were Warriors.'
WHERE slug = 'ardijah' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Auckland in the 1970s, Ardijah built a signature sound in R&B as a band. Recording alongside imprints such as PolyFonk Productions, Ardijah carved out a lasting local following.');

-- Atlas (lesser_known)
UPDATE public.musicians
SET bio_short = 'Atlas were a rock band associated with Christchurch, formed in 2005 and split up in late 2008. The group came together in Hollywood, California, pairing former Zed guitarist Ben Campbell and his sister Beth with American singer Sean Cunningham. Based in Auckland, they had a number one hit in 2007 with "Crawl", which stayed at the top for seven weeks.'
WHERE slug = 'atlas' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Christchurch, Canterbury, Atlas stepped onto the alternative rock stage in 2005 as a band.');

-- Autozamm (lesser_known)
UPDATE public.musicians
SET bio_short = 'Autozamm are an Auckland rock band featuring Nick Major on lead vocals and guitar, alongside Mike Carpinter, Stephen Small, Ollie Gordon and Richard Orr. They have supported international acts such as INXS, Silverchair and the Black Crowes, and played festivals including Homegrown and the Big Day Out. In 2012 they released "The Review", a reply to blogger Simon Sweetman''s criticism of the band.'
WHERE slug = 'autozamm' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Auckland, Autozamm stepped onto the rock and roll stage in 2004 as a band.');

-- Anika Moa (well_known)
UPDATE public.musicians
SET bio_short = 'Anika Moa, born in Papakura in 1980 and raised in Christchurch, is a singer-songwriter and television presenter. Awards at the 1998 Smokefreerockquest led to deals with Warner Music and Atlantic, and she recorded her debut Thinking Room (2001) in New York with producer Victor Van Vugt. The album reached number one in New Zealand, carried by the top five singles "Youthful" and "Falling in Love Again". Film-maker Justin Pemberton documented her early career in a 2003 documentary, 3 Chords and the Truth, and her later work in In Bed with Anika Moa (2010).'
WHERE slug = 'anika-moa' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Christchurch, Canterbury, pop musician Anika Moa first began releasing music in 1998. Standout entries in the catalogue include the album Thinking Room and the track "Youthful". Critical and commercial highlights encompass chart-topping releases.');

-- Avalanche City (moderate)
UPDATE public.musicians
SET bio_short = 'Avalanche City is the indie folk project of Auckland musician Dave Baxter, who spent his teens in The Chase and One Must Fall. After leaving a job as a music writer in 2009, he offered his first album, Our New Life Above the Ground, as a free download. "Love, Love, Love" went to number one in New Zealand in 2011, the year Baxter won the APRA Silver Scroll, and "Inside Out" gave him a second chart-topper in 2015.'
WHERE slug = 'avalanche-city' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Auckland, indie folk musician Avalanche City first began releasing music in 2009. Listeners know Avalanche City for standout singles such as "Love, Love, Love".');

-- Bailter Space (moderate)
UPDATE public.musicians
SET bio_short = 'Bailter Space are a Christchurch shoegaze and noise rock band whose members Alister Parker, John Halvorsen and Brent McLachlan had played together as the Gordons. The group began in 1987 with Hamish Kilgour, formerly drummer for The Clean, and McLachlan later joined on drums, reuniting the Gordons line-up. Known for dense, driving guitar textures across seven studio albums, they took an extended break in 2004 and returned in 2008 for a show at New York''s Bowery Ballroom.'
WHERE slug = 'bailter-space' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Christchurch, Canterbury, Bailter Space stepped onto the noise rock stage in 1987 as a band. Recording alongside imprints such as Flying Nun Records and Matador Records, Bailter Space carved out a lasting local following.');

-- Balu Brigada (moderate)
UPDATE public.musicians
SET bio_short = 'Balu Brigada are an indie rock band from Auckland, formed in 2016 and led by brothers Henry and Pierre Beasley. They first performed as Baloo, a nod to the character in Disney''s The Jungle Book, before changing the name to avoid legal trouble with Disney. In 2022 they signed with Atlantic Records and Warner Music Australia, their first joint deal, and released the EP I Should Be Home, after which they relocated to New York City. Further releases, the EP Find a Way (2023) and the compilation Balu from 2024, led up to their debut album Portal in August 2025.'
WHERE slug = 'balu-brigada' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Auckland in the 2010s, Balu Brigada built a signature sound in indie rock as a band. Moving across indie rock and alt-pop, Balu Brigada anchored their catalogue with releases including I Should Be Home.');

-- Bang Bang Eche (moderate)
UPDATE public.musicians
SET bio_short = 'Bang! Bang! Eche! were a Christchurch alternative rock band active from 2007 to 2013. Their self-titled demo EP found an audience on American college radio and Seattle station KEXP, while "4 to the Floor" and "Nikee" topped the alternative b.net chart at home. Through 2008 and 2009 they toured the United States, Europe and Australia, appearing at South by Southwest, CMJ and the Big Day Out, and released a second EP in November 2009 led by "Fist Full of Dollars".'
WHERE slug = 'bang-bang-eche' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Christchurch, Canterbury in the 2000s, Bang Bang Eche built a signature sound in indie as a band. Working between indie and alternative rock, Bang Bang Eche earned a dedicated audience across Aotearoa.');

-- Christopher Banks (moderate)
UPDATE public.musicians
SET bio_short = 'Born Christopher Rainbow in 1977, Christopher Banks is a New Zealand songwriter, producer, journalist and film-maker. With producer Michael Lloyd he formed the pop group Deep Obsession in 1997 alongside singers Zara Clark and Vanessa Kelly, and the group''s first three singles, "Lost in Love", "Cold" and "One & Only", all reached number one. He later co-produced Nicolette Kenny''s top 20 hit "Blue Day" and co-wrote her single "Harden Up", part of a run of eight top 30 hits for three acts between 1998 and 2002.'
WHERE slug = 'christopher-banks' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Representing Aotearoa New Zealand, Christopher Banks contributes to Aotearoa New Zealand''s music landscape as a songwriter and vocalist.');

-- The Bats (moderate)
UPDATE public.musicians
SET bio_short = 'The Bats are a Christchurch band formed in 1982 by Robert Scott, Kaye Woodward, bassist Paul Kean and drummer Malcolm Grant, and closely tied to the Dunedin sound. Scott, then playing with The Clean, first jammed with Woodward and Kean as The Percy Taiwan Band before Grant joined. Flying Nun released their debut EP By Night in 1984, and the same four members have stayed together ever since, making them one of the most enduring groups of their generation.'
WHERE slug = 'the-bats' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Christchurch, Canterbury, The Bats stepped onto the Dunedin sound stage in 1982 as a band. Recording alongside imprints such as Flying Nun Records and Little Teddy Recordings, The Bats carved out a lasting local following.');

-- Beastwars (moderate)
UPDATE public.musicians
SET bio_short = 'Beastwars are a sludge metal band from Wellington, formed in 2006, whose roots go back to Microwave Babies, a teenage group that singer Matt Hyde played in while living in Lower Hutt. Their first show as a four-piece came in 2009, and their self-titled debut album of 2011 drew comparisons with Mastodon, Soundgarden and Unsane. Nick Keller''s cover design earned the record Best Album Artwork at the 2011 New Zealand Music Awards, and in 2012 it made the shortlist for the Taite Music Prize.'
WHERE slug = 'beastwars' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Wellington in the 2000s, Beastwars built a signature sound in sludge metal as a band. Working between sludge metal and stoner metal, Beastwars earned a dedicated audience across Aotearoa.');

-- Beat Rhythm Fashion (lesser_known)
UPDATE public.musicians
SET bio_short = 'Beat Rhythm Fashion are a post-punk band from Wellington, formed in 1980 by brothers Nino and Dan Birch, with Caroline Easther taking over on drums in 1981. They released three singles across 1981 and 1982, including "Turn of the Century", before stopping in 1982. A 2007 compilation, Bring Real Freedom, revived interest abroad, and the surviving members reunited for Tenterhook (2019).'
WHERE slug = 'beat-rhythm-fashion' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Associated with Wellington, Beat Rhythm Fashion works in the post-punk tradition as a band.');

-- Daniel Bedingfield (iconic)
UPDATE public.musicians
SET bio_short = 'Born in Auckland, Daniel Bedingfield is a singer, songwriter, producer and actor who holds both New Zealand and British citizenship; his younger siblings include the singers Natasha Bedingfield and Nikola Rachelle. His debut single, "Gotta Get thru This" (November 2001), circulated on white labels around London''s UK garage scene before climbing to number one on the British singles chart. He recorded the album of the same name at home; it peaked at number two in Britain, sold over four million copies worldwide and yielded two further UK chart-toppers, "If You''re Not the One" and the follow-up "Never Gonna Leave Your Side". He received the 2004 BRIT Award for Best British Male and moved to Polydor for Second First Impression, his second album. Later he collaborated as a writer and recording artist with acts such as David Archuleta and Pixie Lott, judged The X Factor New Zealand in 2013, and has performed on the West End stage in London.'
WHERE slug = 'daniel-bedingfield' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Aotearoa New Zealand, Daniel Bedingfield stepped onto the contemporary R&B stage in 2000 as a songwriter and vocalist. Weaving together contemporary R&B and pop, Daniel Bedingfield drew wide attention with tracks such as "Gotta Get thru This". Career milestones along the way include chart-topping releases. Celebrated both locally and overseas, Daniel Bedingfield remains a defining name in modern New Zealand music.');

-- Benee (iconic)
UPDATE public.musicians
SET bio_short = 'Benee is the stage name of Auckland-born singer, songwriter and producer Stella Rose Bennett (born 2000), who grew up in Grey Lynn and began sharing songs online as Bene. Her early single "Soaked" (2018), made with producer Josh Fountain, earned a Silver Scroll nomination and led to a deal with Republic Records. Worldwide attention followed in 2019 when "Supalonely" took off through TikTok dance trends. At the Aotearoa Music Awards she won three categories in 2019 and repeated all three in 2020: Single of the Year plus the best solo and pop artist awards. "Glitter" brought home the 2020 APRA Silver Scroll, and several of her tracks have featured in the Triple J Hottest 100. Her first album, Hey U X, came out in November 2020; the EP Lychee followed in 2022, and a second album, Ur an Angel I''m Just Particles, arrived five years after the debut.'
WHERE slug = 'benee' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Auckland, Benee stepped onto the pop stage in 2017 as a songwriter and vocalist. Standout entries in the catalogue include the album Hey U X and the track "Glitter". Critical and commercial highlights encompass Aotearoa Music Awards honours. Celebrated both locally and overseas, Benee remains a defining name in modern New Zealand music.');

-- Betchadupa (lesser_known)
UPDATE public.musicians
SET bio_short = 'Betchadupa were a rock band from Auckland, formed in 1997 by Liam Finn, Matt Eccles, Chris Garland and Joe Bramley, who took the name from a slogan on a T-shirt. They supported Queens of the Stone Age, Foo Fighters and Jane''s Addiction, and were named Top New Act at the New Zealand Music Awards in 2001. After spells in Melbourne and London, the band went on hiatus while Finn pursued solo work.'
WHERE slug = 'betchadupa' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Auckland in the 1990s, Betchadupa built a signature sound in pop as a band.');

-- The Beths (well_known)
UPDATE public.musicians
SET bio_short = 'The Beths are an indie rock band from Auckland, formed in 2014 by Elizabeth Stokes, Jonathan Pearce and Benjamin Sinclair, with Ivan Luketina-Johnston on drums, who had studied jazz together at the University of Auckland. After putting out the EP Warm Blood themselves in 2016, they signed with Carpark Records and released Future Me Hates Me (2018), then Jump Rope Gazers two years later and Expert in a Dying Field in 2022. Tristan Deck later took over the drum kit. Straight Line Was a Lie followed in 2025, and the band has toured internationally alongside Death Cab for Cutie, Spoon and the National.'
WHERE slug = 'the-beths' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Auckland, The Beths stepped onto the indie rock stage in 2014 as a band. Moving across indie rock and indie pop, The Beths anchored their catalogue with releases including Future Me Hates Me. Releases through Carpark Records and Ivy League Records helped carry The Beths''s work to wider audiences.');

-- Carly Binding (moderate)
UPDATE public.musicians
SET bio_short = 'Carly Binding, born in 1978, is a pop singer-songwriter from the Bay of Plenty who rose to fame as a member of TrueBliss, the girl group formed on the 1999 television series Popstars. The group''s debut single "Tonight" entered the chart at number one and went platinum. She left in 2000 to go solo, and her first solo single, "Alright With Me (Taking It Easy)", reached number 10 in 2002.'
WHERE slug = 'carly-binding' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Representing Bay of Plenty, Carly Binding brings a pop voice to Aotearoa music as a singer-songwriter. Working in pop, Carly Binding earned a dedicated audience across Aotearoa.');

-- Birchville Cat Motel (lesser_known)
UPDATE public.musicians
SET bio_short = 'Birchville Cat Motel is the experimental drone project of Wellington musician Campbell Kneale, who has toured Japan, Europe, Australia and America despite receiving little mainstream attention at home. His first vinyl release was Jewelled Wings, and he runs the labels Celebrate Psi Phenomenon and Battlecruiser. He has collaborated with Lee Ranaldo and Bruce Russell.'
WHERE slug = 'birchville-cat-motel' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Representing Wellington, Birchville Cat Motel brings a drone ambient voice to Aotearoa music as a musician.');

-- Bird Nest Roys (lesser_known)
UPDATE public.musicians
SET bio_short = 'The Bird Nest Roys were a six-piece rock group formed during the mid-1980s in the hills to the west of Auckland. They were fronted by Big Ross and Little Ross and featured Dominic Stones, later a guitarist with The 3Ds. Although from Auckland, they are often linked with the Dunedin sound. Flying Nun released their EP Whack It All Down, the single "Jaffa Boy" and a self-titled album.'
WHERE slug = 'bird-nest-roys' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Representing Auckland, Bird Nest Roys brings a rock voice to Aotearoa music as a band.');

-- Black River Drive (lesser_known)
UPDATE public.musicians
SET bio_short = 'Black River Drive are a rock band from Auckland led by singer and guitarist Sam Browne, alongside Rusty McNaughton, Matt Stone, Mike Tan and Davie Wong. Their debut album, Perfect Flaws, came out in October 2010 through Rhythm Method, and was followed by extensive touring around New Zealand in 2010 and 2011. A second album arrived in November 2014.'
WHERE slug = 'black-river-drive' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Auckland in the 2000s, Black River Drive built a signature sound in rock as a band.');

-- The Black Seeds (moderate)
UPDATE public.musicians
SET bio_short = 'The Black Seeds are an eight-piece Wellington band formed in 1998, mixing roots reggae and rocksteady with funk, dub and soul, and led by singer Barnaby Weir. Their debut Keep On Pushing came out in 2001, and Into the Dojo (2007) introduced them internationally, with European releases through Germany''s Sonar Kollektiv. They have two double-platinum albums in New Zealand, and Rolling Stone described them in 2011 as the best reggae band in the world. Their song "One by One" reached a global audience through the television series Breaking Bad.'
WHERE slug = 'the-black-seeds' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Wellington, The Black Seeds stepped onto the reggae stage in 1998 as a band. Weaving together reggae and funk, The Black Seeds drew wide attention with tracks such as "One by One".');

-- Blacklistt (moderate)
UPDATE public.musicians
SET bio_short = 'Blacklistt are an Auckland rock band formed by four original members of Blindspott: singer Damian Alexander, guitarist Marcus Powell, bassist Gareth Fleming and keyboardist and DJ Karl Vilisini. In 2010 they regrouped with new drummer Tristan Reilly, but a legal dispute with former drummer Shelton Woolright over the Blindspott name led them to perform and record as Blacklistt. They debuted the single "From the Blind Spot" at the 2011 Homegrown festival alongside songs from the Blindspott albums.'
WHERE slug = 'blacklistt' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Auckland, Blacklistt stepped onto the alternative metal stage in 2010 as a band. Working between alternative metal and alternative rock, Blacklistt earned a dedicated audience across Aotearoa.');

-- Ginny Blackmore (moderate)
UPDATE public.musicians
SET bio_short = 'Ginny Blackmore, born Virginia Blackmore in Auckland in 1986, is a singer-songwriter who left school at 16 to pursue music and began her career in London with a publishing deal. She wrote songs for Christina Aguilera and Adam Lambert before deciding to perform her own material, and signed with Epic Records. Her song "Bones" reached number one in New Zealand in July 2013 and went platinum, and also charted on Billboard''s Adult Pop Songs list in the United States.'
WHERE slug = 'ginny-blackmore' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Auckland, Ginny Blackmore stepped onto the pop stage in 2010 as a songwriter and vocalist. Moving across pop and rock, Ginny Blackmore anchored their catalogue with releases including Bones.');

-- Blam Blam Blam (lesser_known)
UPDATE public.musicians
SET bio_short = 'Blam Blam Blam were a post-punk pop trio from Auckland. Tim Mahon played bass and Mark Bell guitar and vocals, and they were joined by multi-instrumentalist Don McGlashan, who took over the drums and sang many of the lead vocals, after their drummer Ian Gilroy left for The Swingers in 1980. In 1981 they charted with the satirical "There Is No Depression in New Zealand" and with the quirky "Don''t Fight It Marsha, It''s Bigger Than Both of Us"; McGlashan later re-recorded the second of those songs with The Mutton Birds. The album Luxury Length reached number four in 1982, the year a car accident seriously injured Mahon. The band briefly reunited in 1984 to record a live album.'
WHERE slug = 'blam-blam-blam' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Aotearoa New Zealand in the 1980s, Blam Blam Blam built a signature sound in rock as a band.');

-- Bleeders (lesser_known)
UPDATE public.musicians
SET bio_short = 'The Bleeders are a hardcore punk band from West Auckland, formed in 2002 and fronted by singer Angelo Munro. Their 2003 debut, A Bleeding Heart EP, built a following that led to a deal with Universal Music NZ. The debut album As Sweet as Sin, recorded in the United States and released in 2006, entered the chart at number two, went gold, and won Best Rock Album at the 2007 New Zealand Music Awards.'
WHERE slug = 'bleeders' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Auckland in the 2000s, Bleeders built a signature sound in hardcore punk as a band.');

-- Blerta (lesser_known)
UPDATE public.musicians
SET bio_short = 'Blerta took its name from an acronym: Bruno Lawrence''s Electric Revelation and Travelling Apparition. It was a New Zealand co-operative mixing music and theatre that ran from 1971 to 1975. Lawrence gathered musicians, actors and friends to tour the country in a distinctive red bus, and the group performed at the Great Ngaruawahia Music Festival in January 1973. In 1972 their recording of "Dance All Around the World" reached number 13 on the chart.'
WHERE slug = 'blerta' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Tracing roots to Aotearoa New Zealand, band Blerta first came to notice in 1971.');

-- Blindspott (moderate)
UPDATE public.musicians
SET bio_short = 'Blindspott are a West Auckland alternative metal band formed in 1997 by singer Damian Alexander, guitarist Marcus Powell, drummer Shelton Woolright, bassist Gareth Fleming and DJ Dlay, Karl Vilisini. Breakthrough single "Nil By Mouth" arrived in 2001, followed by hits including "Phlex", which reached number two. Their self-titled 2002 debut album topped the chart and is now certified triple platinum. After several years performing as Blacklistt, the original line-up reunited in 2018.'
WHERE slug = 'blindspott' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Auckland, Blindspott stepped onto the alternative metal stage in 1997 as a band. Recording alongside imprints such as EMI and Capitol Records, Blindspott carved out a lasting local following.');

-- Jack Body (well_known)
UPDATE public.musicians
SET bio_short = 'Born in Te Aroha, Jack Body (1944–2015) worked in New Zealand as a composer and ethnomusicologist, as well as a photographer, teacher and arts producer. His work spanned concert music, music theatre and electronic pieces, as well as scores for film and dance and audio-visual installations for galleries. As a child he began composing by reworking his piano exercises, and he later boarded at King''s College in Auckland. A long fascination with the music of South-East Asia led him to transcribe field recordings, and through his organising work he did a great deal to bring Asian music to New Zealand audiences and New Zealand music to listeners abroad. In 2015 he was the first composer to be named a New Zealand Arts Icon, though in 2022 the Arts Foundation withdrew its recognition of the honour after allegations that he sexually abused male students at Victoria University.'
WHERE slug = 'jack-body' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Representing Aotearoa New Zealand, Jack Body brings an electronic voice to Aotearoa music as a composer. Recording alongside imprints such as Atoll Records, Jack Body carved out a lasting local following.');

-- Kevin Borich (well_known)
UPDATE public.musicians
SET bio_short = 'Kevin Borich, born in Huapai near Auckland in 1948, is a New Zealand-born guitarist, singer and songwriter who became a leading figure in Australian rock. At 12 he recorded a private single with the Donaldson sisters, later The Chicks, and formed the instrumental band The Mergers as a schoolboy. With singer Phil Key the group became The La De Da''s, and Borich''s song "Gonna See My Baby Tonight" was a top ten Australian hit in 1971. He later founded the Kevin Borich Express, which his son Lucius joined on drums, and co-founded The Party Boys. He played major festivals such as Sunbury in 1972 and supported acts including Elton John and Jeff Beck, and historian Ian McFarlane has called him one of the most celebrated guitarists in Australian rock.'
WHERE slug = 'kevin-borich' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Aotearoa New Zealand in the 1960s, Kevin Borich built a signature sound in blues as a singer-songwriter. Weaving together blues and rock, Kevin Borich drew wide attention with tracks such as "Gonna See My Baby Tonight". Releases through Astor Records and Zodiac helped carry Kevin Borich''s work to wider audiences.');

-- Boyband (lesser_known)
UPDATE public.musicians
SET bio_short = 'Boyband were a short-lived New Zealand pop group put together in September 2006 through a nationwide talent search run by the radio station The Edge. The five winners were Rob Arnold from Wellington, Gerard Clark from Auckland, Jay Coote from Bluff, Chris Murray from Whakatāne and Pieter T from Hamilton. The station billed them as the country''s first manufactured novelty boy band.'
WHERE slug = 'boyband' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Wellington, pop band Boyband first began releasing music in 2006.');

-- John Christopher Bradshaw (lesser_known)
UPDATE public.musicians
SET bio_short = 'John Christopher Bradshaw (1876–1950) was an organist, conductor and teacher born in England, who studied under James Kendrick Pyne while at the Royal Manchester College of Music. He moved to Christchurch, where in 1902 he took up the post of organist at the city''s Anglican cathedral and founded a male voice choir in the city, the Christchurch Male Voice Choir. He also lectured at Canterbury College and served as dean of its Faculty of Music.'
WHERE slug = 'john-christopher-bradshaw' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Representing Aotearoa New Zealand, John Christopher Bradshaw contributes to Aotearoa New Zealand''s music landscape as a conductor.');

-- Graham Brazier (moderate)
UPDATE public.musicians
SET bio_short = 'Graham Brazier (1952–2015) was an Auckland musician and songwriter who grew up above his mother''s Dominion Road bookshop among visiting writers. He came to prominence fronting Hello Sailor, whose "Blue Lady" is counted among New Zealand''s top 100 songs, as is his solo recording "Billy Bold". After Hello Sailor he formed the Legionnaires. He died in Auckland in September 2015, and his solo album Left Turn at Midnite was released posthumously.'
WHERE slug = 'graham-brazier' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Representing Auckland, Graham Brazier brings a rock voice to Aotearoa music as a songwriter and vocalist. Working between rock and pop, Graham Brazier earned a dedicated audience across Aotearoa.');

-- Breaks Co-Op (moderate)
UPDATE public.musicians
SET bio_short = 'Breaks Co-Op are a New Zealand duo formed in 1997 by Zane Lowe, then a member of the hip hop group Urban Disturbance, and Hamish Clark, mixing hip hop with downbeat electronica. Their first album, Roofers, was released on Deepgrooves before both moved to Britain, where Lowe became a well-known radio DJ and television presenter. When they reunited in 2004 with singer Andy Lovegrove of The Away Team, they recorded The Sound Inside (2005), which went double platinum in New Zealand; its lead single "The Otherside" was named Song of the Year at the New Zealand Music Awards. Parlophone issued the album internationally, and Sound Familiar followed in 2014.'
WHERE slug = 'breaks-co-op' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Aotearoa New Zealand, Breaks Co-Op stepped onto the electronica stage in 1997 as a band. Key recordings in Breaks Co-Op''s discography include Roofers and The Sound Inside.');

-- Breathe (lesser_known)
UPDATE public.musicians
SET bio_short = 'Breathe were a rock band from Wellington, formed in the mid-1990s by Hutt Valley school friends Andrew Tilby, Richard Small, Guy Fisher and Steve Gallagher, together with bassist Pet Johnson. They signed to the Auckland label Felix and released the Smiley Hands EP in 1996 and the album Pop Life. A seven-month national tour in 1998 led to a deal with Sony Music NZ, and the title track of Don''t Stop the Revolution (2000) reached number six.'
WHERE slug = 'breathe' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Wellington in the 1990s, Breathe built a signature sound in rock as a band.');

-- Jonathan Bree (well_known)
UPDATE public.musicians
SET bio_short = 'Auckland singer-songwriter and producer Jonathan Bree (born 1979) is best known as a co-founder of the indie pop group The Brunettes, formed in 1998 with Heather Mansfield, and of the label Lil'' Chief Records, set up in 2002 with Scott Mannion of The Tokey Tones. His cousin Mark Lyons of The Nudie Suits mentored him, and at 12 he made his first live appearance as drummer in Lyons'' band The Plaster Saints. Holding Hands, Feeding Ducks, the Brunettes album, was the first release on Lil'' Chief; Bree produced it along with several later records for the label, which grew into a hub for Auckland indie pop. The Primrose Path (2013), his debut solo album, received a Taite Music Prize nomination, and he reached a wider audience with "You''re So Cool", a song whose video, featuring a masked band styled after the 1960s, attracted millions of views on YouTube. With Sleepwalking (2018) he was again named a Taite Prize finalist.'
WHERE slug = 'jonathan-bree' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Representing Aotearoa New Zealand, Jonathan Bree brings a new wave voice to Aotearoa music as a singer-songwriter. Recording alongside imprints such as Lil'' Chief Records, Jonathan Bree carved out a lasting local following.');

-- Bressa Creeting Cake (lesser_known)
UPDATE public.musicians
SET bio_short = 'Bressa Creeting Cake are an alternative rock band from Auckland, formed around 1991 by school friends Edmund Cake, Geoff Maddock and Joel Wilton. By 1994 their home recordings were being played on the student station bFM, and they became known for irregular gigs with ever-changing set lists, often performed dressed as monks. At the request of Mushroom Records they adopted their current name.'
WHERE slug = 'bressa-creeting-cake' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Aotearoa New Zealand, alternative band Bressa Creeting Cake first began releasing music in 1991.');

-- Bridgette Allen (moderate)
UPDATE public.musicians
SET bio_short = 'Bridgette Allen is a New Zealand-born jazz and cabaret singer of Māori descent whose career dates back to the 1960s, with television appearances in New Zealand and Australia. By 1970 she was based in Auckland, and in 1971 she worked in Tahiti, turning down a contract to support Howard Morrison in Honolulu because of commitments at home. In 1973 she travelled to the United States as a guest of singer Carmen McRae. She also starred in Hooks and Feelers, adapted from a story by Keri Hulme, and was a cousin of singer Abe Phillips.'
WHERE slug = 'bridgette-allen' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Associated with Aotearoa New Zealand, Bridgette Allen works in the jazz tradition as a vocalist. Working in jazz, Bridgette Allen earned a dedicated audience across Aotearoa.');

-- Broods (iconic)
UPDATE public.musicians
SET bio_short = 'Broods are a Nelson-born indie pop duo of singer Georgia Nott and her older brother Caleb, a multi-instrumentalist who handles production and backing vocals. The siblings performed together from childhood and, while at Garin College, played in the band The Peasants, winners of Smokefreerockquest in 2011. They formed Broods in Auckland in 2013 and worked with producer Joel Little, whom they had met as a Rockquest judge. Their debut single "Bridges" reached number eight in New Zealand and led to deals with Capitol and Polydor. The debut album Evergreen (2014) topped the New Zealand album chart and earned them Breakthrough Artist of the Year. Conscious (2016), Don''t Feed the Pop Monster (2019) and Space Island (2022) followed. They have toured with Taylor Swift, Haim, Sam Smith and Ellie Goulding, and have won ten New Zealand Music Awards.'
WHERE slug = 'broods' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Nelson, indie pop duo Broods first began releasing music in 2013. Weaving together indie pop and electronica, Broods drew wide attention with tracks such as "Bridges". Career milestones along the way include Aotearoa Music Awards honours. Celebrated both locally and overseas, Broods remains a defining name in modern New Zealand music.');

-- The Brunettes (moderate)
UPDATE public.musicians
SET bio_short = 'The Brunettes were an Auckland indie pop group, started in 1998 by Jonathan Bree and Heather Mansfield and active until 2009, with occasional contributions from Ryan McPhun and Chelsea Nikkel. Bree sought out Mansfield after hearing her sing with her band Yoko, because he wanted a partner for duets he had written. Their albums included Holding Hands, Feeding Ducks (2002), which AllMusic rated highly, and they were signed to Lil'' Chief Records, the label Bree co-founded. They opened for acts such as Rilo Kiley and Beirut.'
WHERE slug = 'the-brunettes' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Auckland, The Brunettes stepped onto the indie pop stage in 1998 as a band. Moving across indie pop and twee pop, The Brunettes anchored their catalogue with releases including Holding Hands, Feeding Ducks.');

-- Rosina Buckman (well_known)
UPDATE public.musicians
SET bio_short = 'Rosina Buckman (1881–1948) was a New Zealand soprano who became a leading opera singer during the First World War and later taught singing as a professor at the Royal Academy of Music. Born in Blenheim and brought up mainly in the North Island, she travelled to England as a teenager to study with Charles Swinnerton Heap and graduated from the Birmingham School of Music in 1903. Illness forced her home, where she made her operatic debut in 1905; she also sang in Australia for Nellie Melba, who urged her to go back to England in 1912 and dubbed her New Zealand''s "Queen of Song". Her breakthrough came in 1915 with the Beecham Opera Company, and she was particularly admired in the title role of Madama Butterfly and in Tristan und Isolde. In 1922 she toured New Zealand and Australia with her husband, the tenor Maurice d''Oisly, giving 110 performances over ten months, and she made many recordings.'
WHERE slug = 'rosina-buckman' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Blenheim, Marlborough, Rosina Buckman stepped onto the country stage in 1903 as an operatic soprano. Listeners know Rosina Buckman for standout singles such as "Queen of Song".');

-- Richard James Burgess (well_known)
UPDATE public.musicians
SET bio_short = 'Richard James Burgess, born in London in 1949, is a musician, producer and executive whose family moved to Christchurch in 1959. He took up drums at 14, played in local bands and began making home recordings on a portable tape machine, later studying at Berklee in Boston and the Guildhall in London. In the mid-1970s he played in the soft rock trio Easy Street, then co-founded the synth-pop band Landscape, writing much of its music and sharing lead vocals; their 1981 single "Einstein a Go-Go" reached the UK top five. As a producer he helmed Spandau Ballet''s first hit, "To Cut a Long Story Short", an early commercial success for the New Romantic movement, and released a solo mini-album in 1984. He later became president and chief executive of A2IM, the American Association of Independent Music.'
WHERE slug = 'richard-james-burgess' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Aotearoa New Zealand in the 1970s, Richard James Burgess built a signature sound in synth-pop as a songwriter and vocalist. Weaving together synth-pop and new wave, Richard James Burgess drew wide attention with tracks such as "Einstein a Go-Go". Releases through Event Horizon and RCA Records helped carry Richard James Burgess''s work to wider audiences.');

-- Bulldogs Allstar Goodtime Band (lesser_known)
UPDATE public.musicians
SET bio_short = 'The Bulldogs Allstar Goodtime Band were a novelty pop group from Wellington, formed in 1972 by students at the Wellington Teachers Training College. In 1973 they reached the finals of the television talent show New Faces, finishing ahead of Split Enz on that band''s first television appearance. Their songs "Miss September" and "Everyone Knows" both made the top five, and they split up in 1975.'
WHERE slug = 'bulldogs-allstar-goodtime-band' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Wellington, pop band Bulldogs Allstar Goodtime Band first began releasing music in 1972.');

-- The Cakekitchen (lesser_known)
UPDATE public.musicians
SET bio_short = 'The Cakekitchen is a New Zealand band formed in 1991 by Graeme Jefferies, previously of Nocturnal Projections and This Kind of Punishment, initially together with Robert Key and Rachael King. It later became largely Jefferies'' own project, with him playing most of the instruments alongside collaborators such as Keith McLean. Releases include Time Flowing Backwards (1991), Far from the Sun (1993) and Trouble Again in This Town (2020).'
WHERE slug = 'the-cakekitchen' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Representing Aotearoa New Zealand, The Cakekitchen contributes to Aotearoa New Zealand''s music landscape as a band.');

-- Edwin Carr (well_known)
UPDATE public.musicians
SET bio_short = 'Auckland-born Edwin Carr (1926–2003) was a New Zealand classical composer who went to Otago Boys'' High School. At the first Cambridge Summer Music School in 1946 he studied composition with Douglas Lilburn, then travelled to London on a government bursary to work at the Guildhall School with Benjamin Frankel. With British Council scholarships he went to Rome in 1954 to study under Petrassi, also directing music for a ballet company there, and in 1957 to Munich to learn from Carl Orff. He came home to teach and compose between 1958 and 1960, was Mozart Fellow at the University of Otago in 1973–74 and later taught at the Sydney Conservatorium. He made his home in Taupō in 1984 and on Waiheke Island from 1991, and in 1999 was made a Member of the New Zealand Order of Merit.'
WHERE slug = 'edwin-carr' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Representing Aotearoa New Zealand, Edwin Carr brings a classical voice to Aotearoa music as a composer. Working in classical, Edwin Carr earned a dedicated audience across Aotearoa.');

-- Shayne Carter (moderate)
UPDATE public.musicians
SET bio_short = 'Shayne Carter is a musician from Dunedin who led Straitjacket Fits between 1986 and 1994 and was the only constant member of Dimmer between 1995 and 2012. With both bands he won several music awards, including prizes for best band, best album and best male vocalist, and in 2008 he shared the Legacy Award given by the New Zealand Herald with Straitjacket Fits. He is a member of New Zealand''s Music Hall of Fame, and critic Nick Bollinger has described him as standing above much of the Dunedin scene as a natural rock star. His autobiography, titled Dead People I Have Known, was published in 2019.'
WHERE slug = 'shayne-carter' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Tracing roots to Dunedin, Otago, musician Shayne Carter first came to notice in 1979.');

-- Cassandra's Ears (moderate)
UPDATE public.musicians
SET bio_short = 'Cassandra''s Ears were an all-woman band formed in Dunedin in 1985, when Jan Hellriegel, then a singer with Working With Walt, gathered friends to perform with her at the Dunedin Women''s Festival. Drummer Venessa Anich and bassist Felicity ''Flick'' Rhind were part of the line-up, and in 1986 Leanne Ibell took over from Megan Miller on guitar. They contributed "Replacements" to the 1986 compilation Weird Culture Weird Custom, relocated to Auckland late in 1987, and released two EPs on Jayrem Records: Private Wasteland (1988) and Your Estimation (1990). After a national tour that included dates with Straitjacket Fits, Hellriegel left to pursue a solo career, and in 2010 the EPs were compiled on The Cassandra''s Ears Story.'
WHERE slug = 'cassandras-ears' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Auckland, Cassandra''s Ears stepped onto the pop stage in 1985 as a singer-songwriter. Recording alongside imprints such as Warner Music and Blind Date Records, Cassandra''s Ears carved out a lasting local following.');

-- Che Fu (well_known)
UPDATE public.musicians
SET bio_short = 'Che Fu, born Che Ness in Auckland in 1974, is a singer, songwriter and producer regarded as a pioneer of New Zealand hip hop and Pasifika music. His parents, Tigilau Ness and Miriama Rauhihi Ness, were prominent activists with the Polynesian Panthers. While at Western Springs College he formed the group that became Supergroove, whose 1994 debut Traction went triple platinum and won five Tuis. Leaving before the second album was finished, he recorded "Chains" with DJ DLT, a protest against French nuclear testing that topped the chart in 1996 and won three Tuis, including Single of the Year. His debut solo album 2b S.Pacific followed in 1998, and he has continued to record and perform with his band The Krates.'
WHERE slug = 'che-fu' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Auckland, Che Fu stepped onto the hip hop stage in 1989 as a rapper. Recording alongside imprints such as Sony/BMG, Che Fu carved out a lasting local following. The story intersects with wider Aotearoa music circles including Supergroove and DLT.');

-- The Checks (moderate)
UPDATE public.musicians
SET bio_short = 'The Checks were a rock band from Auckland, formed in 2002 by five friends from Takapuna Grammar, with Ed Knowles joined by Sven Pettersen, Karel Chabera, Jacob Moore and Callum Martin. They won the Auckland regional final of Smokefreerockquest and were named Most Promising New Act at the bNet Music Awards in 2004. When they had released only one single, R.E.M. chose them to open the New Zealand leg of their 2005 tour, and the band also joined the NME''s New Music Tour around Britain. Before splitting up in 2012 they released three albums, starting with Hunting Whales, then Alice by the Moon and finally Deadly Summer Sway.'
WHERE slug = 'the-checks' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Auckland, The Checks stepped onto the rock stage in 2002 as a band. Key recordings in The Checks''s discography include Hunting Whales and Deadly Summer Sway.');

-- The Chicks (lesser_known)
UPDATE public.musicians
SET bio_short = 'The Chicks were a singing duo from New Zealand made up of sisters Judy and Sue Donaldson, active during the 1960s. They had several local hits, including "Miss You Baby", and performed at Redwood 70, the country''s first major modern music festival. After the duo split, Sue built a successful solo career under the name Suzanne Lynch. In 2020 the American band formerly known as the Dixie Chicks adopted the name The Chicks, with the sisters'' blessing.'
WHERE slug = 'the-chicks' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Out of Aotearoa New Zealand, country duo The Chicks has shaped a distinct corner of the local scene.');

-- The Chills (well_known)
UPDATE public.musicians
SET bio_short = 'The Chills are an indie rock band from Dunedin, formed in 1980 by Martin Phillipps (1963–2024) after his punk group The Same broke up, and they became one of the earliest and best-loved champions of the Dunedin sound. The first line-up featured his sister Rachel on keyboards along with Peter Gutteridge, and during an early break Phillipps played keyboards for The Clean. Their top 20 singles include "Pink Frost" and "Doledrums", both from 1984, along with "I Love My Leather Jacket" (1986) and the later "Heavenly Pop Hit" (1990). Albums such as Submarine Bells (1990), Soft Bomb (1992), and much later Snow Bound (2018) and Scatterbrain (2021), reached the top ten in New Zealand, and overseas they built a devoted cult following.'
WHERE slug = 'the-chills' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Dunedin, Otago in the 1980s, The Chills built a signature sound in Dunedin sound as a band. Weaving together Dunedin sound and jangle pop, The Chills drew wide attention with tracks such as "Pink Frost". Releases through Flying Nun Records and Homestead Records helped carry The Chills''s work to wider audiences.');

-- Clap Clap Riot (lesser_known)
UPDATE public.musicians
SET bio_short = 'Clap Clap Riot are a five-piece indie rock band now based in Auckland, originally from Canterbury and first known as Band Theft Auto. The line-up features singer and guitarist Stephen Heard, guitarist Dave Rowlands, bassist Tristan Colenso, drummer Alex Freer and keyboardist Anthony Metcalf.'
WHERE slug = 'clap-clap-riot' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Out of Auckland, indie rock band Clap Clap Riot has shaped a distinct corner of the local scene.');

-- Jemaine Clement (iconic)
UPDATE public.musicians
SET bio_short = 'Jemaine Clement, born in Masterton in 1974 and of Ngāti Kahungunu descent, is an actor, comedian, musician and film-maker. Studying drama and film at Victoria University of Wellington, he met Taika Waititi, with whom he formed the comedy duo The Humourbeasts, winners of the Billy T Award, and Bret McKenzie, his partner in Flight of the Conchords. With McKenzie he has released several albums, including The Distant Future, which won the Grammy for Best Comedy Album in 2008, and co-created the HBO and BBC series Flight of the Conchords (2007–2009), earning six Primetime Emmy nominations. In 2014 he made his directing debut co-writing, co-directing and starring alongside Waititi in the vampire mockumentary What We Do in the Shadows, later adapted into an FX series that ran from 2019 to 2024. His screen work also includes Men in Black 3, The BFG, A Minecraft Movie and voice roles in Rio, Moana and The Lego Batman Movie.'
WHERE slug = 'jemaine-clement' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Masterton, Wellington, musical comedy producer Jemaine Clement first began releasing music in 1994. Working in musical comedy, Jemaine Clement earned a dedicated audience across Aotearoa. Celebrated both locally and overseas, Jemaine Clement remains a defining name in modern New Zealand music.');

-- Darcy Clay (lesser_known)
UPDATE public.musicians
SET bio_short = 'Darcy Clay, born Daniel Bolton (1972–1998), was an Auckland singer-songwriter who grew up in Birkenhead. In 1997 his song "Jesus I Was Evil", which he wrote, played, recorded and produced alone on a four-track recorder in his bedroom, reached number five in New Zealand. Signed to Antenna Records, he died in March 1998.'
WHERE slug = 'darcy-clay' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Tracing roots to Aotearoa New Zealand, songwriter and vocalist Darcy Clay first came to notice in 1997.');

-- The Clean (moderate)
UPDATE public.musicians
SET bio_short = 'The Clean were a Dunedin indie rock band formed in 1978 by brothers Hamish and David Kilgour, later joined by Robert Scott, and are often described as the most influential group on the Flying Nun label and the Dunedin sound. Drawing on 1960s garage rock, punk and psychedelia, they were among the first bands labelled indie rock. Their songs became touchstones for generations of New Zealand guitar bands.'
WHERE slug = 'the-clean' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Dunedin, Otago, indie rock band The Clean first began releasing music in 1978. Recording alongside imprints such as Flying Nun Records and Merge Records, The Clean carved out a lasting local following.');

-- Chanel Cole (iconic)
UPDATE public.musicians
SET bio_short = 'Born Chanel Cole Whalley in Hamilton in 1977, Chanel Cole is a singer who later moved to Bega in New South Wales. In Australia she is best known for singing with the trip hop group Spook. Her profile grew in 2004 when she made the final five of Australian Idol''s second season, standing out for her jazz-tinged vocals and elaborate hairpieces, often decorated with feathers and flowers. She released the album The Dusk Sessions in 2005 and recorded the live set Cracked but Intact that same year.'
WHERE slug = 'chanel-cole' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Representing Aotearoa New Zealand, Chanel Cole brings a pop voice to Aotearoa music as a musician. Working in pop, Chanel Cole earned a dedicated audience across Aotearoa. Celebrated both locally and overseas, Chanel Cole remains a defining name in modern New Zealand music.');

-- Coconut Rough (lesser_known)
UPDATE public.musicians
SET bio_short = 'Coconut Rough were a short-lived pop and new wave band, formed in 1982 by singer Andrew Snoid, formerly of The Swingers, together with guitarist Mark Bell; the line-up later included bassist Bones Hillman. In 1983 their first single, "Sierra Leone", reached number five, helped by one of the earliest New Zealand music videos to use special effects, and the band was named Most Promising Group at the RIANZ Awards that year. They split in 1984, and in 2001 APRA members voted "Sierra Leone" into 94th place among the best New Zealand songs of all time.'
WHERE slug = 'coconut-rough' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Aotearoa New Zealand in the 1980s, Coconut Rough built a signature sound in pop as a band.');

-- Ray Columbus (moderate)
UPDATE public.musicians
SET bio_short = 'Ray Columbus (1942–2016) was a Christchurch-born singer, television host and entertainer whose career spanned six decades. After forming his first band, The Dominoes, in 1959, he moved to Auckland to host the TV show Club Columbus and renamed his group Ray Columbus & the Invaders. Their 1964 hit "She''s a Mod" topped the Australian chart, and the band became known for Fender guitars, dance moves and sharp matching outfits.'
WHERE slug = 'ray-columbus' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Aotearoa New Zealand, Ray Columbus stepped onto the pop stage in 1959 as a songwriter and vocalist. Weaving together pop and surf, Ray Columbus drew wide attention with tracks such as "She''s A Mod".');

-- Concord Dawn (moderate)
UPDATE public.musicians
SET bio_short = 'Concord Dawn were an Auckland drum and bass act begun in 1999 by Matt Harvey, known as Matty C, with Evan Short as his partner until 2010. Signed to Kog Transmissions, they released a self-titled debut in 2000, and Disturbance (2001) won Best Electronic Album at the bNet Music Awards. Uprising (2003) went platinum in New Zealand, and the group toured the United States, Europe, Asia and Australia before winding up in 2023.'
WHERE slug = 'concord-dawn' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Auckland in the 1990s, Concord Dawn built a signature sound in drum and bass as a band. Key recordings in Concord Dawn''s discography include Concord Dawn.');

-- Ashley Cooper (lesser_known)
UPDATE public.musicians
SET bio_short = 'Ashley Cooper (born 1988 in Cambridge) is a New Zealand country singer who competed on the second series of New Zealand Idol. Her debut single, "I Want You", reached number nine. From 2007 she worked with songwriter Michael Tipping in a duo later named Cooper''s Run, which won Rising Stars at the 2009 New Zealand National Country Music Awards.'
WHERE slug = 'ashley-cooper' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Cambridge, Waikato, country vocalist Ashley Cooper first began releasing music in 2005.');

-- Crowded House (iconic)
UPDATE public.musicians
SET bio_short = 'Crowded House grew out of the final days of Split Enz, forming in Melbourne in 1985 around New Zealand singer and songwriter Neil Finn, drummer Paul Hester and Australian bassist Nick Seymour, initially under the name The Mullanes. Their self-titled 1986 debut carried "Don''t Dream It''s Over", which reached number two on the Billboard Hot 100, and "Something So Strong" into the American Top Ten, and at the first ARIA Awards they won Best New Talent. Temple of Low Men (1988) topped the Australian chart. Woodface (1991), built from songs Neil had written with his brother Tim, who joined the band, and Together Alone (1993) extended their success across Britain and Europe, with "Weather with You" among their best-known songs. Both Finn brothers were appointed OBEs in 1993. After farewell concerts in 1996 the band regrouped in 2006 and again in 2020 with Neil''s sons Liam and Elroy, releasing Gravity Stairs in 2024. They entered the ARIA Hall of Fame in 2016, and Finn and Seymour remain the constant members.'
WHERE slug = 'crowded-house' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Aotearoa New Zealand in the 1980s, Crowded House built a signature sound in pop rock as a band. Weaving together pop rock and jangle pop, Crowded House drew wide attention with tracks such as "Don''t Dream It''s Over". Critical and commercial highlights encompass induction into the New Zealand Music Hall of Fame and chart-topping releases. Celebrated both locally and overseas, Crowded House remains a defining name in modern New Zealand music.');

-- Annie Crummer (moderate)
UPDATE public.musicians
SET bio_short = 'Annie Crummer, born in 1966, is a pop singer and songwriter of Cook Islands and Tahitian descent who grew up in West Auckland, strongly influenced by her father, musician Will Crummer. She left Avondale College at 15 to sing, won the television talent show Opportunity Knocks and released her first single at 16. At 18 she sang on Netherworld Dancing Toys'' "For Today", named Single of the Year in 1985, and in 1987 she placed third representing New Zealand at the ABU Popular Song Contest.'
WHERE slug = 'annie-crummer' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Aotearoa New Zealand, pop songwriter and vocalist Annie Crummer first began releasing music in 1982. Listeners know Annie Crummer for standout singles such as "It''s That What Friends Are For".');

-- Cut Off Your Hands (moderate)
UPDATE public.musicians
SET bio_short = 'Cut Off Your Hands were a post-punk band from Auckland, formed in 2006 by former members of Nova Echo. The line-up centred on singer Nick Johnston, with Michael Ramirez on guitar, Philip Hadfield on bass and Brent Harris on drums. They started out calling themselves Shaky Hands and changed the name when a band from Portland claimed it. Their debut album You I (2008) reached number 21 in New Zealand, and their records appeared on Speak N Spell and, in the United States, Frenchkiss Records. In 2020 they announced farewell shows along with their third album, HLLH.'
WHERE slug = 'cut-off-your-hands' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Auckland, Cut Off Your Hands stepped onto the indie rock stage in 2006 as a band. Moving across indie rock and post-punk, Cut Off Your Hands anchored their catalogue with releases including HLLH.');

-- The D4 (moderate)
UPDATE public.musicians
SET bio_short = 'The D4 were an Auckland garage rock band put together in late 1998 by singers and guitarists Dion Palmer and Jimmy Christmas, starting out at parties along Symonds Street. Flying Nun released their debut EP in 1999, and they went on to release music through Infectious in Britain and Hollywood Records in America. They toured Britain supporting The Hives and played the Big Day Out and South by Southwest before announcing an indefinite break in 2006.'
WHERE slug = 'the-d4' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Auckland in the 1990s, The D4 built a signature sound in garage rock as a band. Weaving together garage rock and garage punk, The D4 drew wide attention with tracks such as "Girl".');

-- David Dallas (well_known)
UPDATE public.musicians
SET bio_short = 'David Dallas is a rapper and songwriter from Papatoetoe in Auckland, of Samoan and European heritage, who grew up listening to the hip hop his older brother played. Performing as Con Psy, he was part of Frontline, a hip hop duo, and he appeared on Scribe''s hit "Not Many – The Remix" with Savage and P-Money before starting to put out solo material in 2008. His albums include the 2009 release Something Awesome, The Rose Tint (2011), Falling into Place two years later and Hood Country Club (2017). Released in 2013, "Runnin''" climbed to number seven in New Zealand and reached listeners abroad through sports broadcasts, video games and film. He has collected several New Zealand Music Awards, among them two wins for Best Urban/Hip Hop Album, and set up Red Bull 64 Bars, a platform for up-and-coming local rappers.'
WHERE slug = 'david-dallas' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Auckland, David Dallas stepped onto the hip hop stage in 2001 as a rapper. Weaving together hip hop and rap, David Dallas drew wide attention with tracks such as "Stand Up". Critical and commercial highlights encompass Aotearoa Music Awards honours and chart-topping releases.');

-- Maria Dallas (lesser_known)
UPDATE public.musicians
SET bio_short = 'Maria Dallas, born Marina Devcich in 1946, is a country singer who was discovered at a talent contest in Morrinsville. Her first single, "Tumblin'' Down" (1966), written by Jay Epae, reached number 11 and won a Loxene Golden Disc award, and she starred in the television series Golden Girl before moving to Australia in 1967. Back in New Zealand, she had a number one hit in 1970 with "Pinocchio".'
WHERE slug = 'maria-dallas' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Out of Morrinsville, Waikato, country vocalist Maria Dallas has shaped a distinct corner of the local scene.');

-- Dam Native (lesser_known)
UPDATE public.musicians
SET bio_short = 'Dam Native are a New Zealand hip hop group formed in 1992 by Danny Haimona and Bennett Pomana, at first under the name Native Bass, at a time when local hip hop was rarely recorded. Their lyrics focus on Māori and political issues. They supported Public Enemy, the Fugees and the Red Hot Chili Peppers, and in 1997 won Most Promising Group at the New Zealand Music Awards.'
WHERE slug = 'dam-native' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Aotearoa New Zealand in the 1990s, Dam Native built a signature sound in hip hop as a band.');

-- Dance Exponents (well_known)
UPDATE public.musicians
SET bio_short = 'The Dance Exponents, who later shortened their name to The Exponents, are a rock band from Christchurch fronted by singer and songwriter Jordan Luck. Once their earlier group Basement had finished, Luck and guitarist Brian Jones relocated from Timaru to Christchurch in 1981 together with Steve "Fingers" Cowan, where bassist David Gent and drummer Michael Harallambi of the punk outfit Channel 4 joined them; the band''s debut gig came that October. A residency at the Aranui Tavern established their reputation as a live act, and in 1982 Mike Chunn signed them to Mushroom Records. "Victoria", their first single, reached the top ten, and in 1983 they recorded a live album for a TVNZ simulcast. Their signature songs include the debut hit "Victoria" and the much-loved "Why Does Love Do This to Me".'
WHERE slug = 'dance-exponents' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Timaru, Canterbury, Dance Exponents stepped onto the rock stage in 1981 as a band. Listeners know Dance Exponents for standout singles such as "Victoria". The story intersects with wider Aotearoa music circles including Steve Cowan and Martin Morris.');

-- Dartz (moderate)
UPDATE public.musicians
SET bio_short = 'DARTZ are a punk band from Wellington, formed in 2019 by Daniel Vernon and Christan Pianta. They submitted the invented name as a joke application to support The Chats, and once it was accepted they recruited Clark Mathews on bass and Hakopa Kuka-Larsen on drums. Flying Nun signed them in 2022, and they released The Band From Wellington, New Zealand. In 2024 their album Dangerous Day To Be A Cold One entered the chart at number one, and it was a finalist for the Taite Music Prize the following year, when they also won the Best Rock Artist award at the Aotearoa Music Awards.'
WHERE slug = 'dartz' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Wellington, Dartz stepped onto the punk rock stage in 2019 as a band. Moving across punk rock and garage punk, Dartz anchored their catalogue with releases including The Band From Wellington, New Zealand.');

-- The Datsuns (well_known)
UPDATE public.musicians
SET bio_short = 'The Datsuns are a hard rock band from Cambridge, formed in 1998 around singer and bassist Dolf de Borst and guitarists Christian Livingstone and Phil Somervell, growing out of the school band Trinket. Early on they supported The Hellacopters and The White Stripes and released the vinyl single "Super Gyration" in 2000. They moved to London in 2002, and their self-titled debut that year topped the New Zealand chart and reached the UK top 20, with "In Love" and "Harmonic Generator" making the UK top 40. Outta Sight/Outta Mind (2004) and Smoke & Mirrors (2006) followed, the latter featuring their highest-charting New Zealand single, "Stuck Here for Days". They have released seven albums.'
WHERE slug = 'the-datsuns' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Cambridge, Waikato in the 1990s, The Datsuns built a signature sound in hard rock as a band. Weaving together hard rock and garage rock, The Datsuns drew wide attention with tracks such as "In Love". Career milestones along the way include chart-topping releases.');

-- Mark de Clive-Lowe (moderate)
UPDATE public.musicians
SET bio_short = 'Mark de Clive-Lowe, born in Auckland in 1974, is a pianist, composer, DJ and producer of Japanese and New Zealand heritage, now based in Tokyo. Raised bilingually by a Japanese mother and a New Zealand father, he began piano lessons at four and absorbed jazz from his father''s records while training mainly in classical music. He has built an international career fusing jazz, soul and electronic dance music.'
WHERE slug = 'mark-de-clive-lowe' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Auckland in the 1990s, Mark de Clive-Lowe built a signature sound in jazz as a composer. Working between jazz and R&B, Mark de Clive-Lowe earned a dedicated audience across Aotearoa.');

-- Julia Deans (moderate)
UPDATE public.musicians
SET bio_short = 'Julia Deans (born 1974) is a singer-songwriter, best known as the lead vocalist of Fur Patrol. In the early 1990s she joined Banshee Reel, a Celtic rock band from Wellington, and appeared on their albums Culture Vulture (1993) and, two years later, An Orchestrated Litany of Lies (1995). In 1996 she and guitarist Steve Wells formed Fur Patrol, whose single "Lydia" went to number one in 2000, and the band released the albums Pet, Collider and Local Kid before going on hiatus. She later recorded solo material drawn from songs she felt did not suit the band.'
WHERE slug = 'julia-deans' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Christchurch, Canterbury, rock singer-songwriter Julia Deans first began releasing music in 1993. Recording alongside imprints such as Wishbone Music and Universal Music Australia, Julia Deans carved out a lasting local following.');

-- Delaney Davidson (well_known)
UPDATE public.musicians
SET bio_short = 'Delaney Davidson (born 1972 in Auckland), now based in Lyttelton, is a singer-songwriter and producer whose gothic Americana mixes country, blues and European folk. He spent most of his childhood in Christchurch and played in punk and blues bands before relocating to Melbourne, where he drummed for several groups; he then spent seven years in Switzerland touring with The Dead Brothers. On stage he usually performs alone as a multi-instrumentalist, and he has worked with Marlon Williams and Tami Neilson. Three times he has won the APRA award for Best Country Music Song, he was named winner of Country Album of the Year at the New Zealand Music Awards in 2013, and in 2015 he was named an Arts Foundation Laureate.'
WHERE slug = 'delaney-davidson' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Out of Auckland, americana singer-songwriter Delaney Davidson has shaped a distinct corner of the local scene. Working between americana and country, Delaney Davidson earned a dedicated audience across Aotearoa. Critical and commercial highlights encompass Aotearoa Music Awards honours.');

-- Dawn of Azazel (moderate)
UPDATE public.musicians
SET bio_short = 'Dawn of Azazel are a New Zealand death metal band who have toured widely across Europe, North America, Asia and Australia. In 2008 guitarist Martin Cavanagh left and was replaced by Jeremy Suckling of the Wellington band Scoria, and the album Relentless was recorded at Mana Studios in Florida with producer Brian Elliott for Unique Leader Records. In 2005 media reports noted that vocalist Rigel Walshe was a serving police constable, though no action was taken.'
WHERE slug = 'dawn-of-azazel' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Auckland, death metal band Dawn of Azazel first began releasing music in 1997. Recording alongside imprints such as Ibex Moon Records, Dawn of Azazel carved out a lasting local following.');

-- DD Smash (moderate)
UPDATE public.musicians
SET bio_short = 'DD Smash were a pop rock band. Dave Dobbyn formed them in 1980 after the break-up of Th'' Dudes, and they were briefly known as Dave Dobbyn''s Divers until drummer Peter Warren suggested the new name. Their debut album, Cool Bananas, entered the chart at number one in 1982 and went triple gold. The band split in the mid-1980s as Dobbyn began recording solo, and in 2015 Recorded Music NZ honoured Cool Bananas as the first album by a homegrown artist to enter the New Zealand chart at number one.'
WHERE slug = 'dd-smash' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Aotearoa New Zealand, DD Smash stepped onto the rock stage in 1981 as a band. Working between rock and pop, DD Smash earned a dedicated audience across Aotearoa.');

-- Leo De Castro (well_known)
UPDATE public.musicians
SET bio_short = 'Leo de Castro (c. 1948–2019) was a funk and soul singer and guitarist born in Benneydale in the King Country, named after the doctor who delivered him. After moving to Auckland in 1966 he sang in local clubs and fronted Dallas Four, then spent 1969 to 1995 working in Australia. He sang on King Harvest''s 1971 version of "Wichita Lineman" and recorded with the Johnny Rocco Band, later releasing live albums including Long White Clouds (2007). Australian musicologist Ian McFarlane praised him as one of the finest soul singers on the pub and festival circuit. He later lived in Hobart, where his farewell show was recorded in 2008, before retiring to New Zealand.'
WHERE slug = 'leo-de-castro' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Auckland, Leo De Castro stepped onto the funk stage in 1968 as a vocalist. Weaving together funk and soul, Leo De Castro drew wide attention with tracks such as "Wichita Lineman". Releases through Big Beat helped carry Leo De Castro''s work to wider audiences.');

-- The Dead C (moderate)
UPDATE public.musicians
SET bio_short = 'The Dead C are a Dunedin experimental rock trio of Bruce Russell, Michael Morley and drummer Robbie Yeats, formerly of The Verlaines. Russell and Morley began playing together in 1984, and after Morley''s project Wreck Small Speakers on Expensive Stereos ended they formed the band, releasing two albums on Flying Nun. Unhappy with that label''s major-label ties, Russell founded Xpressway, which issued around 40 releases, mostly cassettes, between 1988 and 1992.'
WHERE slug = 'the-dead-c' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Dunedin, Otago, experimental rock trio The Dead C first began releasing music in 1986. Working between experimental rock and post-rock, The Dead C earned a dedicated audience across Aotearoa.');

-- Dead Famous People (lesser_known)
UPDATE public.musicians
SET bio_short = 'Dead Famous People are an Auckland indie pop band formed in 1986 and led by Donna Savage. After a long break while Savage raised her son Harry, the band returned with singles on Britain''s Fire Records and the album Harry (2020), followed by Ballet Boy in 2023. Wild Young Ways (2025) collected previously unreleased tracks from their time in the UK.'
WHERE slug = 'dead-famous-people' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Associated with Auckland, Dead Famous People works in the indie pop tradition as a band.');

-- Deep Obsession (moderate)
UPDATE public.musicians
SET bio_short = 'Deep Obsession were a pop and Eurodance group from Auckland, and the only New Zealand act to have three number one singles in a row: a cover of Air Supply''s "Lost in Love", followed by "Cold" and "One & Only". They signed with Universal Music in 1998, and their debut album Infinity, released in 1999, went platinum. After "Cold", producer Christopher Banks left to work with other artists, and Steve Peach and Adam Goodyear finished the album in Australia.'
WHERE slug = 'deep-obsession' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Auckland in the 1990s, Deep Obsession built a signature sound in eurodance as a band. Recording alongside imprints such as Universal Music NZ, Deep Obsession carved out a lasting local following.');

-- Dei Hamo (moderate)
UPDATE public.musicians
SET bio_short = 'Dei Hamo, born Sanerivi Sagala in 1974, is a rapper, producer and director from Māngere, Auckland, whose stage name translates as "The Samoan". He discovered hip hop at Aorere College and has worked with artists including Boh Runga and Tha Feelstyle, supporting international acts such as Busta Rhymes and the Black Eyed Peas. His debut album First Edition (2005) brought chart success and awards, and since 2010 he has directed music videos.'
WHERE slug = 'dei-hamo' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Auckland, Dei Hamo stepped onto the hip hop stage in 2003 as a rapper. Standout entries in the catalogue include the album First Edition and the track "The Samoan".');

-- Deja Voodoo (lesser_known)
UPDATE public.musicians
SET bio_short = 'Formed in 2002, Deja Voodoo are a rock band based in Auckland. They started out as the fictional house band miming at the beginning of Back of the Y Masterpiece Television, a television show, and that exposure led to a national tour. The band later signed to Liberation Music and recorded a debut album called Brown Sabbath.'
WHERE slug = 'deja-voodoo' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Auckland, rock band Deja Voodoo first began releasing music in 2002.');

-- Demoniac (well_known)
UPDATE public.musicians
SET bio_short = 'Demoniac were a heavy metal band from Wellington, started in 1993 by singer and bassist Lindsay Dawson, guitarist Sam Totman and drummer Steve Francis, who later moved to London. At first they played black metal, wearing corpse paint and with Dawson and Totman going by the stage names Behemoth and Heimdall, and they recorded Prepare for War (1994) followed by the more melodic Stormblade (1996). After signing with the French label Osmose Productions they toured western Europe alongside acts such as Dark Tranquillity and Enslaved. Once settled in England they brought in guitarist Herman Li and drummer Matej Setinc and shifted toward fast, melodic power metal on The Fire and the Wind (1999), a combination described as blackened power metal. Totman and Li went on to form DragonHeart, which later became DragonForce, and other former members played on that band''s early recordings.'
WHERE slug = 'demoniac' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Wellington, black metal band Demoniac first began releasing music in 1993. Recording alongside imprints such as Osmose Productions, Demoniac carved out a lasting local following. The story intersects with wider Aotearoa music circles including Mark "Adramolech" Hamill and The Magus.');

-- Devilskin (well_known)
UPDATE public.musicians
SET bio_short = 'Devilskin are an alternative metal band from Hamilton, started in 2010. Its founding line-up brought together singer Jennie Skulander with Tony "Nail" Vincent on guitar, Paul Martin on bass and Nic Martin on drums. Paul, who hosts the radio programme The Axe Attack, talked Skulander, previously of the Rotorua group Slipping Tongue, into forming the band; his son Nic took over the drum kit when the original drummer was injured in a motorbike crash. In 2012 their track "Little Pills" finished runner-up in The Rock 1000 countdown. We Rise, the debut album from 2014, went to number one in New Zealand, held the top spot for 47 weeks and achieved platinum status, while Be Like the River (2016) likewise reached the summit.'
WHERE slug = 'devilskin' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Hamilton, Waikato, Devilskin stepped onto the alternative metal stage in 2010 as a band. Moving across alternative metal and heavy metal, Devilskin anchored their catalogue with releases including We Rise. Critical and commercial highlights encompass chart-topping releases and platinum-certified sales.');

-- Johnny Devlin (well_known)
UPDATE public.musicians
SET bio_short = 'Born in 1938, Johnny Devlin is a singer, songwriter and musician remembered for his part in New Zealand''s early rock and roll years and frequently likened to Elvis Presley. A railway worker''s son, he grew up in towns such as Raetihi, Ohakune and Whanganui. Given a guitar for his eleventh birthday, he sang country songs with his family as the Devlin Family and later with his brothers as the River City Ramblers. His 1958 recording of "Lawdy Miss Clawdy" went to number one locally and sold over 100,000 copies, launching his career. From 1959 he spent much of his time in Australia, opening for the Everly Brothers and appearing on television programmes such as Bandstand, and in 1964 he was the support act for the Beatles on their tour of Australia and New Zealand.'
WHERE slug = 'johnny-devlin' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Aotearoa New Zealand, Johnny Devlin stepped onto the rock and roll stage in 1958 as a songwriter and vocalist. Listeners know Johnny Devlin for standout singles such as "Lawdy Miss Clawdy". Critical and commercial highlights encompass chart-topping releases.');

-- Lynette Diaz (moderate)
UPDATE public.musicians
SET bio_short = 'Lynette Diaz (born 1969 in Colorado) is an American-born singer-songwriter of Mexican descent who is based in Wellington. Her debut album, Lyrics in My Head (2008), received good reviews and radio airplay, and she promoted it in both New Zealand and the United States. One of its songs, "Living Before Dying", earned honourable mentions at the 2008 Peacedriven Songwriting Contest and at the Unisong Songwriting Competition.'
WHERE slug = 'lynette-diaz' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Wellington, Lynette Diaz stepped onto the folk rock stage in 2008 as a singer-songwriter. Weaving together folk rock and acoustic, Lynette Diaz drew wide attention with tracks such as "Living Before Dying".');

-- Die! Die! Die! (well_known)
UPDATE public.musicians
SET bio_short = 'Die! Die! Die! are a New Zealand noise punk trio formed in late 2003 around guitarist and singer Andrew Wilson and drummer Michael Prain, with several bassists over the years, including Lachlan Anderson. Wilson and Prain met at Logan Park High School in Dunedin and won the national Rockquest in 2001 with their band Carriage H, later playing in the short-lived Wellington group Rawer. Moving to Auckland, they formed Die! Die! Die! with bassist Kane Goulter, inspired by the local scene. The group has released seven albums, each backed by extensive international touring.'
WHERE slug = 'die-die-die' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Aotearoa New Zealand in the 2000s, Die! Die! Die! built a signature sound in punk rock as a band. Recording alongside imprints such as OK!Relax and Etch N Sketch, Die! Die! Die! carved out a lasting local following. The story intersects with wider Aotearoa music circles including Michael Logie and Henry Oliver.');

-- Dimmer (well_known)
UPDATE public.musicians
SET bio_short = 'From 1994, Dimmer was the recording name used by Shayne Carter, earlier a member of Straitjacket Fits, The DoubleHappys and Bored Games. What started as a loose label for jam sessions and home recordings gradually became a four-piece rock band; at least 41 musicians passed through it over the years, with Carter the one constant. Singles appeared in 1995 and 1996, and the first album followed in 2001 under the title I Believe You Are a Star. At the New Zealand Music Awards, You''ve Got to Hear the Music (2004) took Best Rock Album and the band was named Best Group. Two further widely praised albums, There My Dear (2006) and Degrees of Existence (2009), brought the total to four. After a farewell tour in 2012, reassembled line-ups have played since 2018.'
WHERE slug = 'dimmer' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Aotearoa New Zealand, alternative rock band Dimmer first began releasing music in 1994. Key recordings in Dimmer''s discography include I Believe You Are A Star and There My Dear. Releases through Flying Nun Records and Sony Music Entertainment helped carry Dimmer''s work to wider audiences.');

-- Bill Direen (Bilderine) (moderate)
UPDATE public.musicians
SET bio_short = 'Bill Direen, born in 1957, is a New Zealand musician and poet who leads the group Bilders and has published many books of poetry, fiction and criticism. In the mid-1980s he ran the alternative Blue Ladder Theatre in Christchurch and later staged experimental musical theatre in Wellington. He has toured New Zealand, Australia, Europe and America, was the subject of the 2017 documentary A Memory of Others, and became an Arts Foundation laureate in 2025.'
WHERE slug = 'bill-direen-bilderine' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Christchurch, Canterbury, Bill Direen (Bilderine) stepped onto the alternative rock stage in 1975 as a musician. Recording alongside imprints such as Grapefruit and Carbon Records, Bill Direen (Bilderine) carved out a lasting local following.');

-- Disasteradio (moderate)
UPDATE public.musicians
SET bio_short = 'Disasteradio is the project of Luke Rowell, born in 1983 in Lower Hutt, who has blended chiptune and synth-pop since 1999. He first released albums free online, played his earliest shows supporting punk and hardcore bands, and went on to release eight albums and tour New Zealand, Europe and the United States. In 2012 he created the alias Eyeliner to explore vaporwave, releasing five albums under that name.'
WHERE slug = 'disasteradio' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Lower Hutt, Wellington, Disasteradio stepped onto the electronica stage in 1999 as a musician. Recording alongside imprints such as A Low Hum, Disasteradio carved out a lasting local following.');

-- DLT (Darryl Thomson) (lesser_known)
UPDATE public.musicians
SET bio_short = 'DLT, or Darryl Thomson, born in Maraenui, is a Wellington hip hop DJ, producer and visual artist. As a teenager he was inspired by rap, and after moving to Wellington he became known as the graffiti artist Slick before co-founding Upper Hutt Posse, whose 1988 single "E Tū" was New Zealand''s first hip hop recording. His solo albums The True School (1996) and Altruism (2000) both reached the top 20.'
WHERE slug = 'dlt-darryl-thomson' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Wellington in the 1980s, DLT (Darryl Thomson) built a signature sound in pop as a hip-hop artist.');

-- Dave Dobbyn (well_known)
UPDATE public.musicians
SET bio_short = 'Sir Dave Dobbyn, born in Glen Innes, Auckland, in 1957, is one of New Zealand''s best-loved singer-songwriters and producers. Joining former Sacred Heart College friends in the rock group Th'' Dudes, he sang lead on "Be Mine Tonight", winner of Single of the Year in 1979, and was later the main creative force behind DD Smash, whose debut album Cool Bananas topped the chart in 1982 and which left hits such as "Outlook for Thursday" and "Whaling". Going solo, he wrote the soundtrack for the 1986 film Footrot Flats: The Dog''s Tale, which produced the chart-topping "Slice of Heaven" with Herbs. His solo albums include Loyal (1988), Lament for the Numb (1993), Twist (1994), made with Neil Finn, and The Islander, which reached number one. In 1999 he co-wrote "Read About It", the theme of the Duffy Books in Homes programme.'
WHERE slug = 'dave-dobbyn' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Auckland, pop songwriter and vocalist Dave Dobbyn first began releasing music in 1979. Recording alongside imprints such as Warner Records and Epic Records, Dave Dobbyn carved out a lasting local following. The story intersects with wider Aotearoa music circles including Th'' Dudes and DD Smash.');

-- The DoubleHappys (lesser_known)
UPDATE public.musicians
SET bio_short = 'The DoubleHappys were a short-lived but influential band from Dunedin, formed in 1983 by former Bored Games members Shayne Carter and Wayne Elsey, who were later joined by drummer John Collie. They took part in Flying Nun''s 1984 Looney Tour and released the single "The Other''s Way". The band ended in 1985 when Elsey died in an accident while travelling by train during a tour.'
WHERE slug = 'the-doublehappys' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Dunedin, Otago, rock band The DoubleHappys first began releasing music in 1983.');

-- Graeme Downes (moderate)
UPDATE public.musicians
SET bio_short = 'Graeme Downes is a Dunedin songwriter, singer and academic who founded The Verlaines in 1981 and became one of the central figures of the Dunedin sound. A trained musician and Mahler scholar, he brought classical harmony and literary lyrics to the band, which debuted on Flying Nun''s 1982 Dunedin Double EP and later signed to Slash Records in America for Ready to Fly (1991). His solo album Hammers and Anvils appeared on Matador in 2001. He taught at the University of Otago and was appointed MNZM for services to music in 2021.'
WHERE slug = 'graeme-downes' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Dunedin, Otago, Graeme Downes stepped onto the post-punk stage in 1981 as a band. Working between post-punk and Dunedin sound, Graeme Downes earned a dedicated audience across Aotearoa.');

-- Dr Kevorkian & the Suicide Machine (moderate)
UPDATE public.musicians
SET bio_short = 'Dr Kevorkian & the Suicide Machine was the name used between 1999 and 2005 by experimental musician Jordan Reyne, who grew up on the South Island''s West Coast. Under it she released albums including The Ironman (2000) on Universal and built a following in the international darkwave and steampunk scenes, leading to a move to Germany in 2006. Her music combines folk melody and historical storytelling with industrial found sounds. Reyne has also contributed to New Zealand electronic projects including Strawpeople and Breaks Co-Op.'
WHERE slug = 'dr-kevorkian-and-the-suicide-machine' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Aotearoa New Zealand, Dr Kevorkian & the Suicide Machine stepped onto the industrial-tinged alternative folk stage in 1997 as a musician. Working in industrial-tinged alternative folk, Dr Kevorkian & the Suicide Machine earned a dedicated audience across Aotearoa.');

-- Dragon (well_known)
UPDATE public.musicians
SET bio_short = 'Dragon is a rock band that began in Auckland in January 1972 with Graeme Collins as its first frontman; he picked the name after a reading of I Ching cards. The group relocated to Sydney in 1975 and found fame with singer Marc Hunter, and today it is led by his brother Todd Hunter, the bassist and co-founder. Keyboardist Paul Hewson wrote or co-wrote most of the band''s hits of the 1970s, among them "April Sun in Cuba" and "Are You Old Enough?", the latter going to number one in Australia in 1978. Tragedy struck repeatedly: drummer Neil Storey died in 1976 and Hewson in 1985, both from drug overdoses, and Marc Hunter succumbed to throat cancer in 1998. The band regrouped during the 1980s, reaching number two with "Rain" in 1983, and in 1987 toured Europe and America under the name Hunter.'
WHERE slug = 'dragon' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Auckland, pop rock band Dragon first began releasing music in 1972. Weaving together pop rock and new wave, Dragon drew wide attention with tracks such as "April Sun in Cuba". Critical and commercial highlights encompass chart-topping releases.');

-- Drax Project (well_known)
UPDATE public.musicians
SET bio_short = 'Drax Project are a Wellington pop and R&B band formed in Te Aro in 2014 by singer and saxophonist Shaan Singh, guitarist Ben O''Leary, bassist Sam Thomson and drummer Matt Beachen, with the name combining "drums" and "sax". Singh and Beachen met through a youth jazz programme and busked pop covers on Courtenay Place, and most members studied jazz at the New Zealand School of Music. Their 2016 EP T/W/OO was produced by Shapeshifter''s Devin Abrams, and in 2017 they opened for Lorde in Auckland. They broke through that year with "Woke Up Late", certified triple platinum, and a 2019 version featuring Hailee Steinfeld went triple platinum in Australia.'
WHERE slug = 'drax-project' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Wellington, pop band Drax Project first began releasing music in 2014. Weaving together pop and R&B, Drax Project drew wide attention with tracks such as "Woke Up Late". Career milestones along the way include Aotearoa Music Awards honours and platinum-certified sales.');

-- Dribbling Darts (lesser_known)
UPDATE public.musicians
SET bio_short = 'Dribbling Darts, originally called Dribbling Darts of Love, were an Auckland band active from 1989 to 1993, formed by Matthew Bannister after his move from Dunedin brought his former band Sneaky Feelings to an end. The name is a quotation from Shakespeare''s Measure for Measure. With Alice Bulmer, Ross Burge and Alan Gregg, they had a top 40 hit with the offbeat song "Hey Judith".'
WHERE slug = 'dribbling-darts' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Tracing roots to Auckland, band Dribbling Darts first came to notice in 1989.');

-- Brooke Duff (moderate)
UPDATE public.musicians
SET bio_short = 'Brooke Duff (born 1991 in Christchurch) is a pop singer and songwriter who began singing in church at the age of ten. She later sang in school musical productions in Melbourne, taking the lead in Patsi and playing Wendy in Peter Pan, and in 2003 was chosen for the Australian Youth Choir. Illegal Musik and Warner Music signed her, and her debut single "Till the End" (2012) reached number nine in New Zealand.'
WHERE slug = 'brooke-duff' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Auckland in the 2000s, Brooke Duff built a signature sound in pop as a singer-songwriter. Listeners know Brooke Duff for standout singles such as "Till the End".');

-- The Dukes (moderate)
UPDATE public.musicians
SET bio_short = 'The Dukes are a Christchurch rock band formed in 2003 when the group formerly called Deluxeboy changed its name, drawing on the television show The Dukes of Hazzard. Brothers Matt and Jo Barus were among the founding members. Their debut album Lil Sunshine came out in 2005, and Still Life (2010) produced the top ten single "Vampires", which was certified gold. They have toured the university orientation circuit and opened for INXS.'
WHERE slug = 'the-dukes' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Christchurch, Canterbury, The Dukes stepped onto the rock stage in 2003 as a band. Standout entries in the catalogue include the album Lil Sunshine and the track "Vampires".');

-- Electric Confectionaires (lesser_known)
UPDATE public.musicians
SET bio_short = 'The Electric Confectionaires were an Auckland band formed in 2005 by Takapuna Grammar classmates including Jaisi Sheehan, Haddon Smith, Rob Fenton and Calum Gunn, blending rock, garage, blues, surf and jazz. They gained national recognition by winning the 2005 Smokefree Rockquest.'
WHERE slug = 'electric-confectionaires' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Auckland, pop band Electric Confectionaires first began releasing music in 2005.');

-- Elemeno P (moderate)
UPDATE public.musicians
SET bio_short = 'Elemeno P are a New Zealand rock band featuring singer Dave Gibson, guitarist Justyn Pilbrow, bassist Lani Purkis and drummer Scotty Pearson. Their debut album Love & Disrespect (2003) topped the national chart, followed by Trouble in Paradise (2005) and a self-titled third album in 2008. Often described as the country''s biggest-selling rock band, they won Best Group at the 2006 New Zealand Music Awards.'
WHERE slug = 'elemeno-p' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Aotearoa New Zealand, rock band Elemeno P first began releasing music in 2003. Weaving together rock and pop punk, Elemeno P drew wide attention with tracks such as "11:57".');

-- The Enemy (lesser_known)
UPDATE public.musicians
SET bio_short = 'The Enemy were a punk band from Dunedin, formed in September 1977 and often seen as where the Dunedin sound began. Fronted by Chris Knox, with Mick Dawson, Mike Dooley and guitarist Alec Bathgate, they mixed punk with glam, hard rock and 1960s pop. Former Split Enz member Phil Judd joined briefly in 1978, and tensions within the band, including discomfort with the punk label, brought it to an end soon afterwards.'
WHERE slug = 'the-enemy' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Dunedin, Otago, punk rock band The Enemy first began releasing music in 1977.');

-- The Enright House (lesser_known)
UPDATE public.musicians
SET bio_short = 'The Enright House was the post-rock project of songwriter Mark Roberts, begun in Chicago in 2001 and based in Christchurch from 2004 to 2009. In New Zealand he performed solo and with collaborators including drummer Simon Gemmill and guitarist Thomas Lambert. After moving back to America he retired the name in 2011 to focus on We Are Temporary.'
WHERE slug = 'the-enright-house' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Christchurch, Canterbury, The Enright House stepped onto the post-rock stage in 2000 as a band.');

-- Evermore (well_known)
UPDATE public.musicians
SET bio_short = 'Evermore was a rock band started in Feilding in 1999, first under the name Electro, by brothers Jon, Peter and Dann Hume; from 2004 they were based in Sydney and later Melbourne, before going inactive in 2014. Their four studio albums were Dreams (2004), Real Life (2006), then the 2009 record Truth of the World: Welcome to the Show, and finally Follow the Sun (2012), and the first two were certified platinum in Australia. Among their biggest singles were "Running", "Light Surrounding You", which topped the Australian chart, and "Hey Boys and Girls". The group collected seven ARIA Award nominations and two New Zealand Music Awards, and each of the brothers has since gone on to solo work.'
WHERE slug = 'evermore' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Feilding, Manawatū-Whanganui, Evermore stepped onto the pop rock stage in 1999 as a band. Weaving together pop rock and indie rock, Evermore drew wide attention with tracks such as "Running". Critical and commercial highlights encompass APRA Silver Scroll recognition and Aotearoa Music Awards honours.');

-- The Exponents (well_known)
UPDATE public.musicians
SET bio_short = 'The Exponents are a rock band from Christchurch fronted by singer and songwriter Jordan Luck, and until the mid-1980s they were known as The Dance Exponents. The group formed in 1981 after Luck and guitarist Brian Jones moved from Timaru, and their first gig took place on Luck''s 20th birthday. Relying on a strong live reputation and constant touring, they scored a run of hits written by Luck, beginning with the top ten single "Victoria" in 1982. Besides that song, they are best remembered for "Why Does Love Do This to Me", which has become a staple of New Zealand rock radio.'
WHERE slug = 'the-exponents' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Timaru, Canterbury, The Exponents stepped onto the rock stage in 1981 as a band. Listeners know The Exponents for standout singles such as "Victoria". The story intersects with wider Aotearoa music circles including Steve Cowan and Martin Morris.');

-- Eye TV (moderate)
UPDATE public.musicians
SET bio_short = 'Eye TV, first known as Nixons, were an alternative rock band from Auckland active between 1990 and 2001, who began by playing rock with an electronic edge. The band was founded by Sean Sturm, who sang and played guitar, with drummer Mark Pollard and bassist Mike Scott. In 1991 their track "Song To" appeared on the Flying Nun compilation Freak the Sheep, but they surprised fans by signing to Pagan Records. Over their career they released four albums, two compilations and ten singles, the last album being Fire Down Below (2000).'
WHERE slug = 'eye-tv' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Auckland, alternative rock band Eye TV first began releasing music in 1990. Recording alongside imprints such as Pagan Records and Antenna Records, Eye TV carved out a lasting local following.');

-- Andrew Fagan (moderate)
UPDATE public.musicians
SET bio_short = 'Andrew Fagan, born in Wellington in 1962, is a singer-songwriter, writer and solo sailor. He became known in the 1980s fronting the pop group The Mockers, and after their hit "Forever Tuesday Morning" he was named Top Male Vocalist at the 1985 RIANZ awards. He has since recorded solo as Fagan, releasing Blisters in 1994, and written books about his voyages aboard the yacht Swirly World, including Swirly World: Lost at Sea (2024).'
WHERE slug = 'andrew-fagan' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Out of Wellington, pop singer-songwriter Andrew Fagan has shaped a distinct corner of the local scene. Standout entries in the catalogue include the album Blisters and the track "Forever Tuesday Morning".');

-- David Farquhar (moderate)
UPDATE public.musicians
SET bio_short = 'David Farquhar (1928–2007), born in Cambridge, was a New Zealand composer who spent much of his childhood in Fiji. He studied with Douglas Lilburn at Victoria University College, then earned a master''s degree at Cambridge and studied composition with Benjamin Frankel at the Guildhall School in London. On his return in 1953 he joined the music department at Victoria University, where he went on to become a professor of music.'
WHERE slug = 'david-farquhar' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Representing Cambridge, Waikato, David Farquhar contributes to Aotearoa New Zealand''s music landscape as a composer.');

-- Fast Crew (moderate)
UPDATE public.musicians
SET bio_short = 'Fast Crew were a hip hop group from Auckland formed in 1999, with members Dane Rumble (Kid Deft), Jeremy Kent-Johnston, Brad Devcich, Gemma Copas and DJ Alias, Josh Thorne. Their debut single "Mr Radio" (2002) received heavy radio play, and their first album, Set the Record Straight, was certified gold. They opened for international acts such as Missy Elliott, Busta Rhymes and DMX and appeared at the Big Day Out, before splitting by mutual agreement in late 2008 once their second album, Truth, Lies & Red Tape, was finished.'
WHERE slug = 'fast-crew' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Auckland, Fast Crew stepped onto the hip hop stage in 1999 as a band. Key recordings in Fast Crew''s discography include Set the Record Straight and Truth, Lies & Red Tape.');

-- Fat Freddy's Drop (well_known)
UPDATE public.musicians
SET bio_short = 'Fat Freddy''s Drop is a seven-piece band from Wellington that grew out of jam sessions led by founder Chris "Mu" Faiumu in 1999, drawing on musicians from groups such as The Black Seeds and TrinityRoots. Their music mixes dub, reggae, soul and jazz, and they are celebrated for improvised live performances; their studio tracks are versions of songs honed over years of playing them on stage. International attention arrived in 2003 when German labels and DJs picked up "Midnight Marauders", and since then they have toured Europe almost every year. Based on a True Story (2005) was the first independently distributed album ever to enter the New Zealand chart at number one, and it won Best Album at the New Zealand Music Awards. Faiumu died in July 2025.'
WHERE slug = 'fat-freddys-drop' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Wellington in the 1990s, Fat Freddy''s Drop built a signature sound in dub as a band. Weaving together dub and jazz, Fat Freddy''s Drop drew wide attention with tracks such as "Midnight Marauders". Career milestones along the way include Aotearoa Music Awards honours.');

-- Annabel Fay (moderate)
UPDATE public.musicians
SET bio_short = 'Annabel Fay (born 1987 in Auckland) is a pop singer and the daughter of merchant banker Sir Michael Fay. She attended school in Switzerland and Virginia and intended to study music in Chicago, but a promoter who heard her perform at a Christmas party persuaded her to make a demo. That recording reached Tracy Magan of Siren Records, who signed her, and she put her college plans on hold. Her first single, "Lovin'' You Baby", reached number nine in late 2006 and stayed in the New Zealand top 40 for eight weeks, and her self-titled debut album followed on Siren Records.'
WHERE slug = 'annabel-fay' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Auckland in the 2000s, Annabel Fay built a signature sound in pop as a songwriter and vocalist. Weaving together pop and soul, Annabel Fay drew wide attention with tracks such as "Lovin'' You Baby".');

-- Fazerdaze (well_known)
UPDATE public.musicians
SET bio_short = 'Fazerdaze is the dream pop project of Amelia Murray (born 1993), a singer, producer and multi-instrumentalist raised in Wellington, where she played in The Tangle, the school band at Onslow College. She moved to Auckland to study pop music, took a job at the Flying Nun record store and began recording songs of her own. Critical praise first came with a self-titled EP in 2014, and her debut album Morningside (2017) yielded the viral single "Lucky Girl". After stepping away from music for several years because of burnout, she returned with the EP Break! in 2022, and her second album, Soft Power, released in November 2024, was widely praised by critics. Introspective lyrics and dreamy, echo-heavy production are hallmarks of her sound.'
WHERE slug = 'fazerdaze' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Wellington, dream pop singer-songwriter Fazerdaze first began releasing music in 2014. Weaving together dream pop and shoegaze, Fazerdaze drew wide attention with tracks such as "Lucky Girl". Releases through Flying Nun Records and section1 helped carry Fazerdaze''s work to wider audiences.');

-- The Feelers (moderate)
UPDATE public.musicians
SET bio_short = 'The Feelers are a pop rock band from Christchurch, formed in the early 1990s by singer and guitarist James Reid, bassist Mathew Thomas and drummer Hamish Gee. Signed to Warner Music, they released Supersystem, which topped the chart in 1998 and became the second biggest-selling album in New Zealand that year. At the 1999 New Zealand Music Awards it won Album, Band, Songwriter and Producer of the Year, and for two years running the band had the most-played song on local radio.'
WHERE slug = 'the-feelers' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Christchurch, Canterbury in the 1990s, The Feelers built a signature sound in soft rock as a band. Recording alongside imprints such as Warner Music Group, The Feelers carved out a lasting local following.');

-- Liam Finn (well_known)
UPDATE public.musicians
SET bio_short = 'Liam Finn (born 1983 in Melbourne) is a singer-songwriter raised in New Zealand and the son of Neil and Sharon Finn; before his birth, his father wrote the Split Enz song "Our Day" about him. He was a co-founder of the band Betchadupa, active from 1997 to 2006, and went on to a solo career as a multi-instrumentalist, building songs live from loops of drums, guitar and keys. During 2008 and 2009 he supported Eddie Vedder''s solo tour of America and toured Britain and Europe with The Black Keys, and Dutch instrument maker Yuri Landman built him a 24-string electric cymbalum to play on stage. In 2020 he became a member of his father''s band, Crowded House,, together with his brother Elroy.'
WHERE slug = 'liam-finn' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Auckland in the 2000s, Liam Finn built a signature sound in indie rock as a singer-songwriter. Recording alongside imprints such as Liberation Music and Yep Roc Records, Liam Finn carved out a lasting local following.');

-- Neil Finn (iconic)
UPDATE public.musicians
SET bio_short = 'Neil Finn (born 1958 in Te Awamutu) is a singer-songwriter recognised as a key member of Split Enz and as the leader of Crowded House. The youngest of four children in a musical household, he taught himself guitar on an instrument his older brother Tim had left behind and decided at the age of 12 that he would be a musician. He joined Split Enz in 1977 following Phil Judd''s departure, helping move the band from art rock toward new wave pop, and wrote most of its hits in the 1980s, among them "I Got You", "History Never Repeats" and the ballad "Message to My Girl". When the band finished in 1984 he started Crowded House with drummer Paul Hester, and in 1987 his song "Don''t Dream It''s Over" became a worldwide hit. He has made two albums with Tim as the Finn Brothers, put out several solo records and assembled musicians for a series of concerts called 7 Worlds Collide. Between 2018 and 2022 he played in Fleetwood Mac, and Radiohead''s Ed O''Brien has described him as the most prolific writer of great songs in popular music.'
WHERE slug = 'neil-finn' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Te Awamutu, Waikato, Neil Finn stepped onto the rock stage in 1976 as a singer-songwriter. Weaving together rock and new wave, Neil Finn drew wide attention with tracks such as "I Got You". Releases through Columbia Records and Lester Records helped carry Neil Finn''s work to wider audiences. Celebrated both locally and overseas, Neil Finn remains a defining name in modern New Zealand music.');

-- Tim Finn (well_known)
UPDATE public.musicians
SET bio_short = 'Tim Finn (born 1952 in Te Awamutu) is a singer and songwriter who started Split Enz in 1972 alongside Phil Judd, sharing lead vocals and songwriting duties. When Judd left in 1977, Tim''s younger brother Neil joined, and Tim wrote or co-wrote songs such as "I See Red" and "Dirty Creature", as well as the wistful "Six Months in a Leaky Boat". While still with Split Enz he put out a solo debut, Escapade, in 1983; it yielded the hits "Fraction Too Much Friction" and, later, "Made My Day", and he departed the band in 1984. In 1989 he joined his brother''s band Crowded House for the album Woodface, co-writing hits including "Weather with You" and the sweeping "Four Seasons in One Day", and later the brothers recorded together as the Finn Brothers. He has also composed for films and musicals, and in 1993 he and Neil were both appointed OBEs.'
WHERE slug = 'tim-finn' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Te Awamutu, Waikato, pop songwriter and vocalist Tim Finn first began releasing music in 1972. Weaving together pop and new wave, Tim Finn drew wide attention with tracks such as "I See Red". Releases through Mushroom Records and Warner Music Group helped carry Tim Finn''s work to wider audiences.');

-- Flight of the Conchords (iconic)
UPDATE public.musicians
SET bio_short = 'Flight of the Conchords is the musical comedy duo that Bret McKenzie and Jemaine Clement, flatmates studying film and theatre at Victoria University, formed in Wellington in 1998. Their earliest shows came as part of So You''re a Man, a five-member group that included Taika Waititi, and the mix of sketches, audience banter and songs soon made them a favourite live draw in the early 2000s. In 2003 they earned a Perrier Award nomination at the Edinburgh Fringe and took the Best Newcomer prize at the Melbourne International Comedy Festival. A largely improvised six-part run on BBC Radio 2 in 2005 paved the way for the HBO television series Flight of the Conchords (2007–2009), while the EP The Distant Future picked up the 2008 Grammy for Best Comedy Album. The pair released the comedy special Live in London in 2018 and still tour from time to time.'
WHERE slug = 'flight-of-the-conchords' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Wellington in the 1990s, Flight of the Conchords built a signature sound in comedy rock as a duo. Recording alongside imprints such as Sub Pop and Flight of the Conchords Music, Flight of the Conchords carved out a lasting local following. Critical and commercial highlights encompass Grammy recognition. Celebrated both locally and overseas, Flight of the Conchords remains a defining name in modern New Zealand music.');

-- Fly My Pretties (moderate)
UPDATE public.musicians
SET bio_short = 'Fly My Pretties is a musical collective from Wellington, founded in 2004 by Barnaby Weir, frontman of The Black Seeds, and Mikee Tucker of Loop Recordings. It brings together players from bands such as Fat Freddy''s Drop and The Phoenix Foundation. Rather than operating as a fixed band, it gathers musicians to write, perform and record together, and it usually releases live albums recorded around New Zealand.'
WHERE slug = 'fly-my-pretties' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Tracing roots to Wellington, band Fly My Pretties first came to notice in 2004. Recording alongside imprints such as Loop, Fly My Pretties carved out a lasting local following.');

-- Foamy Ed (lesser_known)
UPDATE public.musicians
SET bio_short = 'Foamy Ed are a New Zealand pop punk girl band formed at high school in 1996. They released the EPs Go Where U Know (2000) and A Moment''s Need, played the Big Day Out, and supported international acts including Blink-182, Pennywise and The Vandals. Bassist Lani Purkis also plays in Elemeno P.'
WHERE slug = 'foamy-ed' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Aotearoa New Zealand, Foamy Ed stepped onto the rock stage in 1996 as a band.');

-- The Fourmyula (moderate)
UPDATE public.musicians
SET bio_short = 'The Fourmyula were an Upper Hutt rock group formed in 1967 by Wayne Mason, Martin Hope, Ali Richardson and drummer Chris Parry, later founder of Britain''s Fiction Records, with Carl Evensen joining as lead singer in 1968. Nine of their thirteen singles reached the top 20, starting with "Come With Me" at number two, and they were named Entertainers of the Year in 1970. Their best-known song, "Nature", written by Mason, topped the chart in December 1969.'
WHERE slug = 'the-fourmyula' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Upper Hutt, Wellington in the 1960s, The Fourmyula built a signature sound in rock as a band. Recording alongside imprints such as EMI, The Fourmyula carved out a lasting local following.');

-- Brooke Fraser (iconic)
UPDATE public.musicians
SET bio_short = 'Brooke Fraser, born in 1983 and also recording as Brooke Ligertwood since her marriage, is a singer-songwriter raised in Naenae, Lower Hutt, whose father is former rugby player Bernie Fraser. Labels competed to sign her, and she joined Sony at 18. Her first album, What to Do with Daylight (2003), reached the top of the New Zealand chart and was certified seven times platinum. She went on tour with John Mayer and David Bowie, and her next two albums, Albertine (2006) and Flags (2010), also went to number one in New Zealand; the Flags single "Something in the Water" found an audience across Europe. With Brutal Romantic (2014) her sound moved in a more electronic direction. She has also recorded with Hillsong Worship and won a Grammy in 2018 for Best Contemporary Christian Music Performance with "What a Beautiful Name", later issuing Seven, Eight and Eat under her married name.'
WHERE slug = 'brooke-fraser' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Wellington in the 2000s, Brooke Fraser built a signature sound in contemporary Christian as a songwriter and vocalist. Weaving together contemporary Christian and CCM, Brooke Fraser drew wide attention with tracks such as "Something in the Water". Career milestones along the way include Grammy recognition and chart-topping releases. Celebrated both locally and overseas, Brooke Fraser remains a defining name in modern New Zealand music.');

-- Fred Dagg (John Clarke) (moderate)
UPDATE public.musicians
SET bio_short = 'Fred Dagg was a comic character created by satirist John Clarke, a black-singleted, gumboot-wearing farmer from Taihape surrounded by sons all called Trev. After segments on Nationwide in 1974, Dagg became a household name in 1975 through television sketches and records. The single "We Don''t Know How Lucky We Are" reached number 17, and Fred Dagg''s Greatest Hits became one of New Zealand''s biggest-selling albums. Clarke moved to Australia in 1977 and became a leading political satirist there before his death in 2017.'
WHERE slug = 'fred-dagg-john-clarke' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Representing Taihape, Manawatū-Whanganui, Fred Dagg (John Clarke) contributes to Aotearoa New Zealand''s music landscape as a musician.');

-- From Scratch (well_known)
UPDATE public.musicians
SET bio_short = 'From Scratch are an Auckland experimental music and performance group formed in 1974 by Philip Dadson with Bruce Barber, Gray Nichol and Geoff Chapple, growing out of Dadson''s NZ Scratch Orchestra. They sought a more structured, rhythm-focused approach than the earlier group''s improvisations, debuting at Jack Body''s Wellington Sonic Circus with pieces from their Variable Occasion Music series. They are best known for large sculptural invented instruments, especially racks of long plastic pipes struck with rubber paddles, and for interlocking, hocket-style rhythms. Their line-up has changed constantly over the decades, with Dadson the principal leader.'
WHERE slug = 'from-scratch' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Aotearoa New Zealand in the 1970s, From Scratch built a signature sound in experimental as a band. Recording alongside imprints such as Hit Singles and Flying Nun Records, From Scratch carved out a lasting local following. The story intersects with wider Aotearoa music circles including Bruce Barber and Gray Nichol.');

-- The Front Lawn (moderate)
UPDATE public.musicians
SET bio_short = 'The Front Lawn were a musical theatre duo formed in 1985 by Don McGlashan and Harry Sinclair, and joined by actor Jennifer Ward-Lealand in 1989 and 1990. Known for inventive live shows, they toured New Zealand, Australia, Europe and America, released two albums and made three short films. McGlashan went on to The Mutton Birds, while Sinclair turned to directing films such as The Price of Milk. The pair reunited for the children''s series Kiri and Lou from 2019.'
WHERE slug = 'the-front-lawn' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Auckland, pop duo The Front Lawn first began releasing music in 1985. Recording alongside imprints such as Front Lawn Records and Virgin Records, The Front Lawn carved out a lasting local following.');

-- Frontline (lesser_known)
UPDATE public.musicians
SET bio_short = 'Frontline are a hip hop duo from Auckland, formed in 2001 by MC David Dallas, then known as Con Psy, and producer and DJ Nick Maclaren, who went by DJ 41:30. Their mixtape What You Expect? sold more than a thousand copies without formal distribution, and P-Money signed them to Dirty Records. Dallas went on to appear on Scribe''s hit "Not Many – The Remix".'
WHERE slug = 'frontline' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Auckland, hip hop band Frontline first began releasing music in 2001.');

-- Ruby Frost (moderate)
UPDATE public.musicians
SET bio_short = 'Ruby Frost is the stage name of Auckland singer-songwriter Jane de Jong, born in 1987. In 2009 she won the MTV 42Unheard competition, earning a contract with Universal Music New Zealand. Her debut single "Moonlight" (2011) topped the bFM chart, and she has toured with Cut Copy and Evermore and opened for Garbage and Diplo. She was a judge on the first season of The X Factor NZ.'
WHERE slug = 'ruby-frost' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Auckland in the 2000s, Ruby Frost built a signature sound in indie pop as a singer-songwriter. Recording alongside imprints such as Universal Music, Ruby Frost carved out a lasting local following.');

-- Fur Patrol (moderate)
UPDATE public.musicians
SET bio_short = 'Fur Patrol were a Wellington rock band formed in May 1996 by singer and guitarist Julia Deans, guitarist Steve Wells, bassist Andrew Bain and drummer Simon Braxton. Debut album Pet (2000) reached number seven and included the number one single "Lydia". They moved to Melbourne in 2001 and released Collider (2003), and after Wells left, the remaining trio made Local Kid (2008) before disbanding. The group reunited for a tour in 2016.'
WHERE slug = 'fur-patrol' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Wellington, rock band Fur Patrol first began releasing music in 1996. Standout entries in the catalogue include the album Pet and the track "Lydia".');

-- Futurians (well_known)
UPDATE public.musicians
SET bio_short = 'Futurians are a sci-fi punk band from Dunedin, formed in 2001 when drummer Pat Kraus joined the duo BC and gave the group its name. With Beth Dawson, Clayton Noone, Jason Aldridge and Sean Norling among those who have played in the band, they developed a retro-futuristic look and a lo-fi sound that borrows from krautrock, disco, riot grrrl, drone and more. Critics have reached for wildly inventive descriptions of their music, and Foxy Digitalis magazine once rated them the finest punk band on the planet. Their Power/Reactor single was released inside a 16-page book of the band''s artwork, accompanied by a DVD of their videos.'
WHERE slug = 'futurians' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Dunedin, Otago, noise rock band Futurians first began releasing music in 2001. Recording alongside imprints such as Heavy Space Records, Futurians carved out a lasting local following. The story intersects with wider Aotearoa music circles including It Hurts and Uniform.');

-- Garageland (lesser_known)
UPDATE public.musicians
SET bio_short = 'Garageland are an indie rock band from Auckland, formed in 1992 and signed to Flying Nun, who took their name from a song by The Clash. Influenced by Pixies, Pavement and The Clean, they won critical acclaim in Britain and America for catchy, well-crafted pop songs. Their 1998 single "Feel Alright" featured John Cale, a former member of the Velvet Underground, on piano.'
WHERE slug = 'garageland' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Auckland in the 1990s, Garageland built a signature sound in indie rock as a band.');

-- David and Dale Garratt (moderate)
UPDATE public.musicians
SET bio_short = 'David and Dale Garratt were an Auckland husband-and-wife team who created the Christian music brand Scripture in Song in 1968, despite neither being able to read or play music at first. They set Bible verses to soft rock in albums and song books, becoming leading figures in the international charismatic movement of the 1970s and 1980s. The brand produced 41 records, thirteen of them gold or platinum, and sold more than three million song books.'
WHERE slug = 'david-and-dale-garratt' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Associated with Auckland, David and Dale Garratt works in the contemporary worship tradition as a musician. Working between contemporary worship and contemporary Christian, David and Dale Garratt earned a dedicated audience across Aotearoa.');

-- Steve Gilpin (moderate)
UPDATE public.musicians
SET bio_short = 'Steve Gilpin (1949–1992) was a New Zealand singer, born in Wellington, who began his music career singing cabaret in hotels. He won the national final of the television talent show New Faces in 1972, ahead of Shona Laing. In 1977 he co-founded the new wave band Mi-Sex, who moved to Australia in 1978 and topped the Australian chart with "Computer Games" in 1979. He was badly hurt in a car accident in November 1991 and died from those injuries in January 1992, aged 42.'
WHERE slug = 'steve-gilpin' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Wellington in the 1970s, Steve Gilpin built a signature sound in progressive rock as a vocalist. Weaving together progressive rock and new wave, Steve Gilpin drew wide attention with tracks such as "Computer Games".');

-- Golden Harvest (lesser_known)
UPDATE public.musicians
SET bio_short = 'Golden Harvest were a band formed in Morrinsville who relocated to Auckland in the mid-1970s. Singer Karl Gordon led the group, together with the brothers Gavin, Mervyn, Eru and Kevin Kaukau. They are best known for "I Need Your Love" (1977), their only top ten hit, which won the Single of the Year award at the 1978 New Zealand Music Awards. The group had split up by 1980.'
WHERE slug = 'golden-harvest' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Representing Morrinsville, Waikato, Golden Harvest contributes to Aotearoa New Zealand''s music landscape as a band.');

-- Goldenhorse (moderate)
UPDATE public.musicians
SET bio_short = 'Goldenhorse are a New Zealand pop and folk pop band formed in 1999 when singer Kirsten Morrell and guitarist Geoff Maddock recruited Joel Wilton and Ben King, who had been playing in other projects. Their debut album Riverhead (2002) climbed slowly to number one in 2004 and was certified triple platinum, producing "Maybe Tomorrow", which was the most played local song on New Zealand radio during 2003. Their next album, Out of the Moon (2005), also went platinum. After a European tour they released Reporter in 2007, and the band later took a long hiatus, reuniting for one-off shows in 2011 and 2016.'
WHERE slug = 'goldenhorse' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Aotearoa New Zealand in the 1990s, Goldenhorse built a signature sound in pop as a band. Standout entries in the catalogue include the album Riverhead and the track "Maybe Tomorrow".');

-- Goodnight Nurse (moderate)
UPDATE public.musicians
SET bio_short = 'Goodnight Nurse were a pop punk band from Auckland formed in 2001, led by singer Joel Little alongside guitarist Sam McCarthy, bassist Rowan Crowe and drummer Jaden Parkes. Both of their albums, Always and Never (2006) and, later, Keep Me On Your Side (2008), reached number five, and every year from 2004 to 2009 the band had a single in the top 40. Little went on to become a prominent producer, working with Lorde.'
WHERE slug = 'goodnight-nurse' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Auckland, pop punk band Goodnight Nurse first began releasing music in 2001. Moving across pop punk and alternative rock, Goodnight Nurse anchored their catalogue with releases including Always and Never.');

-- Goodshirt (moderate)
UPDATE public.musicians
SET bio_short = 'Goodshirt are an Auckland rock band built around brothers Rodney and Murray Fisher and keyboardist Gareth Thomas, who had left his recording gear with them for safekeeping. After entering a radio competition with "Green", they gained station manager Grant Hislop as manager and added drummer Mike Beehre. Thomas''s song "Sophie" topped the New Zealand chart, and debut album Good was released in Australia, Canada and Japan. Fiji Baby (2004) also reached number five, before the band went on hiatus in 2005.'
WHERE slug = 'goodshirt' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Auckland in the 2000s, Goodshirt built a signature sound in indie rock as a band. Weaving together indie rock and alternative rock, Goodshirt drew wide attention with tracks such as "Green".');

-- GST (moderate)
UPDATE public.musicians
SET bio_short = 'GST, short for Goldfish Shopping Trolley, was the original name of the Auckland rock band that soon became known as Opshop. The group formed in 2002 around singer and songwriter Jason Kerrison, and under the Opshop name released You Are Here (2004), Second Hand Planet (2007) and Until the End of Time (2010), which debuted at number one. Their song "One Day" won the APRA Silver Scroll in 2008.'
WHERE slug = 'gst' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Auckland in the 2000s, GST built a signature sound in alternative rock as a band. Key recordings in GST''s discography include You Are Here and Second Hand Planet.');

-- Nathan Haines (lesser_known)
UPDATE public.musicians
SET bio_short = 'Nathan Haines (born 1972 in Takapuna) is a saxophonist, producer and singer based between London and Auckland. The son of jazz bassist Kevin Haines, he played festivals as a teenager alongside his brother Joel, a guitarist, and from 1991 he studied jazz in New York. His debut album Shift Left (1995) was released in Britain on Verve, and after moving to London he recorded drum and bass with DJ A-Sides for Metalheadz.'
WHERE slug = 'nathan-haines' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Auckland, jazz saxophonist Nathan Haines first began releasing music in 1992.');

-- Ria Hall (well_known)
UPDATE public.musicians
SET bio_short = 'Ria Hall (born around 1982) is a Māori singer-songwriter and television presenter from Tauranga with deep roots in kapa haka. In her early twenties she moved to Wellington, where she became the singer of the reggae band Hope Road, and she came to wide attention performing the national anthem at the opening of the 2011 Rugby World Cup. An EP bearing her own name won the Best Māori Album prize at the 2012 New Zealand Music Awards. Her debut album, Rules of Engagement (2017), is a concept record about the Battle of Gate Pā, featuring Tiki Taane and Che Fu, and it went to number one, while Manawa Wera (2020) peaked at number ten. In 2021 her song "Te Ahi Kā Pō" won the APRA Silver Scroll, and in 2024 she ran for Mayor of Tauranga.'
WHERE slug = 'ria-hall' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Bay of Plenty in the 2010s, Ria Hall built a signature sound in New Zealand hip hop as a singer-songwriter. Moving across New Zealand hip hop and New Zealand reggae, Ria Hall anchored their catalogue with releases including Rules of Engagement. Career milestones along the way include APRA Silver Scroll recognition and Aotearoa Music Awards honours.');

-- Mika Haka (well_known)
UPDATE public.musicians
SET bio_short = 'Mika (born 1962 in Timaru and adopted at birth) is a Māori singer, performance artist, actor, film-maker and comedian, also known by the names Mika Haka and Mika X. He worked as a hairdresser in Christchurch, won the New Zealand Flash Dance Championships and set up his own dance studio, and in 1990 took the name Mika on the suggestion of Dalvanius Prime. He has taken cabaret shows around the world, including ten performances at the Edinburgh Festival Fringe, and has acted in Shark in the Park, The Piano and the soap Shortland Street. Among his albums are Do U Like What U See and Mika Versus Fashion.'
WHERE slug = 'mika-haka' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Representing Timaru, Canterbury, Mika Haka contributes to Aotearoa New Zealand''s music landscape as a producer. Key recordings in Mika Haka''s discography include Do U Like What U See and Mika Haka.');

-- Hallelujah Picassos (moderate)
UPDATE public.musicians
SET bio_short = 'Hallelujah Picassos are an Auckland band that started in 1988 as the garage punk group The Rattlesnakes and took their current name in 1989. Their music mixed reggae, ska, rap, thrash and jazz, a blend that Rip It Up said kept both the band and its audiences engaged. After putting out cassettes themselves, they released their first single, "No More", on Pagan Records, with later records appearing on Wildside.'
WHERE slug = 'hallelujah-picassos' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Associated with Auckland, Hallelujah Picassos works in the reggae tradition as a band. Recording alongside imprints such as Wildside Records, Hallelujah Picassos carved out a lasting local following.');

-- Joan Hammond (moderate)
UPDATE public.musicians
SET bio_short = 'Dame Joan Hammond (1912–1996) was an operatic soprano, singing teacher and golfer. She was born in Christchurch, where she was also baptised, and her family moved to Sydney when she was six months old. She studied violin and singing at Sydney''s New South Wales State Conservatorium of Music, played violin with the Sydney Philharmonic Orchestra for three years, and went to Vienna to study singing in 1936. She was also a champion golfer, winning the women''s amateur title for New South Wales in 1932, 1934 and 1935, and she became one of Australia''s best-known sopranos.'
WHERE slug = 'joan-hammond' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Tracing roots to Christchurch, Canterbury, operatic soprano Joan Hammond first came to notice in 1936. Active between 1936 and 1965, Joan Hammond left a memorable imprint on the local scene.');

-- Hammond Gamble (moderate)
UPDATE public.musicians
SET bio_short = 'Hammond Gamble was born in Lancashire in 1951 and moved to Whangārei with his family at the age of 12, going on to become one of New Zealand''s leading blues singers and guitarists. After a job as a shipping clerk he relocated to Auckland in 1974 and formed Street Talk, a popular band that recorded for WEA, before leading the Hammond Gamble Band. He was named Top Male Vocalist at the 1981 music awards and won the APRA Silver Scroll in 1984 for "Look What Midnight''s Done to Me"; in 1992 his Red Nose Day song "You Make the Whole World Smile" reached number one. His song "If You''ve Got Love, Give Me Some" was recorded by Joe Cocker.'
WHERE slug = 'hammond-gamble' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Associated with Aotearoa New Zealand, Hammond Gamble works in the gospel tradition as a musician. Working between gospel and blues, Hammond Gamble earned a dedicated audience across Aotearoa.');

-- John Hanlon (lesser_known)
UPDATE public.musicians
SET bio_short = 'John Hanlon, born in Malaya in 1949, moved to New Zealand in the 1960s and became a successful singer-songwriter. From 1974 to 1976 he won Album of the Year and Songwriter of the Year three years in a row, and he took the APRA Silver Scroll two years running. He moved to Australia in 1978 to run an advertising agency in Sydney, later returned to New Zealand, and received a Variety Artists Club Scroll of Honour in 2024.'
WHERE slug = 'john-hanlon' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Representing Aotearoa New Zealand, John Hanlon contributes to Aotearoa New Zealand''s music landscape as a songwriter and vocalist.');

-- Aldous Harding (well_known)
UPDATE public.musicians
SET bio_short = 'Aldous Harding is the performing name of Hannah Sian Topp (born 1990), an indie folk singer-songwriter based in Lyttelton whose shifting voice, cryptic lyrics and unusual stage manner have drawn wide acclaim. Born to musical parents, she first appeared on record aged 13 alongside her mother, the Canadian folk singer Lorina Harding, and later sang with her friend Nadia Reid while both were pupils at Logan Park High School in Dunedin. A folk-leaning debut album bearing her own name came out in 2014 and brought a contract with the label 4AD as well as sessions with producer John Parish. Reviewing Party (2017), The Guardian ranked her among the most original songwriters working, while Designer (2019) earned widespread praise and saw its track "The Barrel" take the APRA Silver Scroll. Warm Chris, her fourth album, arrived in 2022.'
WHERE slug = 'aldous-harding' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Out of Lyttelton, Canterbury, indie folk singer-songwriter Aldous Harding has shaped a distinct corner of the local scene. Standout entries in the catalogue include the album Party and the track "The Barrel". Critical and commercial highlights encompass APRA Silver Scroll recognition.');

-- Headband (moderate)
UPDATE public.musicians
SET bio_short = 'Formed in Adelaide, Australia, in 1971, Headband were a progressive blues rock band. The founding members were bassist Chris Bailey, drummer Joff Bateman, keyboardist Peter Beagley and guitarist Mauri Berg. They supported Elton John and the Rolling Stones in Sydney and finished third in Hoadley''s Battle of the Sounds in 1972. Before splitting up in 1974 they released the album A Song for Tooley (1973), and afterwards Bailey joined The Angels.'
WHERE slug = 'headband' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Aotearoa New Zealand, progressive rock band Headband first began releasing music in 1971. Moving across progressive rock and psychedelic rock, Headband anchored their catalogue with releases including A Song for Tooley.');

-- Headless Chickens (moderate)
UPDATE public.musicians
SET bio_short = 'Headless Chickens were a New Zealand band who stood apart from the guitar-driven Dunedin sound associated with Flying Nun by making heavy use of electronic instruments and sampling. They first came to attention by winning the 1987 Rheineck Beer Rock award, and used the prize money to fund their debut album, Stunt Clown (1988). Body Blow (1991), featuring singer Fiona McDonald, followed, and a revised and expanded 1993 version went double platinum in New Zealand, spawning the hit single "Cruise Control". Their third album, Greedy, came out in 1997.'
WHERE slug = 'headless-chickens' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Dunedin, Otago in the 1980s, Headless Chickens built a signature sound in rock as a band. Key recordings in Headless Chickens''s discography include Stunt Clown and Body Blow.');

-- Hello Sailor (moderate)
UPDATE public.musicians
SET bio_short = 'Hello Sailor were a New Zealand rock band formed in 1975, whose guitarists and singers Dave McArtney and Harry Lyon had been playing together since the 1960s. Their self-titled debut from 1977, featuring singer Graham Brazier, became the first record made in New Zealand to be certified gold. Pacifica Amour followed in 1978, and although the band formally split in 1980, they have reunited from time to time and recorded four more albums.'
WHERE slug = 'hello-sailor' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Aotearoa New Zealand in the 1970s, Hello Sailor built a signature sound in rock as a band. Working in rock, Hello Sailor earned a dedicated audience across Aotearoa.');

-- Jan Hellriegel (moderate)
UPDATE public.musicians
SET bio_short = 'Jan Hellriegel is an Auckland singer-songwriter who grew up in West Auckland. While studying at the University of Otago she recorded with Working With Walt, the Dunedin band of her brother Rob, and she later formed the all-woman group Cassandra''s Ears. She went solo in the early 1990s and released It''s My Sin (1992) and Tremble (1995), followed by All Grown Up (2009) and Sportsman of the Year (2019), and later became a leading figure in New Zealand music publishing.'
WHERE slug = 'jan-hellriegel' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Auckland, Jan Hellriegel stepped onto the pop stage in 1985 as a singer-songwriter. Recording alongside imprints such as Warner Music and Blind Date Records, Jan Hellriegel carved out a lasting local following.');

-- George D. Henderson (moderate)
UPDATE public.musicians
SET bio_short = 'George D. Henderson is a Dunedin musician who founded the rock band The Puddle in 1983. Before that he was a key member of the Wellington experimental punk groups The Amps and The Spies, and formed The And Band in Christchurch in 1980. The Puddle released records on Flying Nun between 1986 and 1993, and since 2006 have issued four albums on Dunedin''s Fishrider Records.'
WHERE slug = 'george-d-henderson' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Dunedin, Otago, alternative rock band George D. Henderson first began releasing music in 1983. Recording alongside imprints such as Flying Nun Records and Fishrider Records, George D. Henderson carved out a lasting local following.');

-- Herbs (well_known)
UPDATE public.musicians
SET bio_short = 'Herbs are a reggae group from Auckland, founded in 1978, whose multi-ethnic line-up brought together Samoan, Tongan, Cook Islands, Māori and European members. Singer and guitarist Dilworth Karaka led the band until his death in March 2026. Their first EP, What''s Be Happen? (1981), came out during the Springbok Tour with a cover depicting police action at Bastion Point and is regarded as a high point of Pacific reggae. Politics has always run through the band''s work, including ties to the Polynesian Panthers, and their anti-nuclear song "French Letter" (1982) stayed on the chart for 11 weeks. Between the 1980s and the mid-1990s they placed ten singles in the top 20, shared stages with artists such as UB40, Tina Turner and Stevie Wonder, and became the 11th act inducted into the New Zealand Music Hall of Fame.'
WHERE slug = 'herbs' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Auckland, Pacific reggae band Herbs first began releasing music in 1978. Working in Pacific reggae, Herbs earned a dedicated audience across Aotearoa. Critical and commercial highlights encompass induction into the New Zealand Music Hall of Fame.');

-- Herriot Row (moderate)
UPDATE public.musicians
SET bio_short = 'Herriot Row is the name used by songwriter Simon Comber, who performs solo and with an Auckland band featuring drummer Stuart Harwood and bassist David Flyger. The name nods to Heriot Row in Dunedin, itself named after the Edinburgh street. His music combines alternate tunings, folk rock arrangements and narrative lyrics, drawing on John Fahey, Neutral Milk Hotel and Joni Mitchell, and he has collaborated with John Vanderslice and Graeme Downes.'
WHERE slug = 'herriot-row' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Auckland, indie songwriter and vocalist Herriot Row first began releasing music in 2000. Working between indie and folk, Herriot Row earned a dedicated audience across Aotearoa.');

-- High Dependency Unit (lesser_known)
UPDATE public.musicians
SET bio_short = 'High Dependency Unit are a Dunedin psychedelic rock band formed in 1994 by Tristan Dingemans, Neil Phillips and Constantine Karlis. BBC DJ John Peel described them as one of the ten best bands in the world nobody had heard of. They supported Mogwai and Shellac, and Steve Albini hosted them at his Chicago studio for the 2001 album Fire Works.'
WHERE slug = 'high-dependency-unit' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Dunedin, Otago in the 1990s, High Dependency Unit built a signature sound in post-rock as a band.');

-- Head Like A Hole (moderate)
UPDATE public.musicians
SET bio_short = 'Head Like a Hole, often shortened to HLAH, are a rock band from Wellington who took their name from a Nine Inch Nails song. The group grew out of informal jamming by Nigel Regan and drummer Mark ''Hiddee Beast'' Hamill. In 1989 Nigel ''Booga'' Beazley was recruited as singer, even though he had never before sung in a band. They became known for a heavy, guitar-driven rock sound.'
WHERE slug = 'head-like-a-hole' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Wellington in the 1990s, Head Like A Hole built a signature sound in rock as a band. Recording alongside imprints such as Wildside Records, Head Like A Hole carved out a lasting local following.');

-- Hogsnort Rupert (moderate)
UPDATE public.musicians
SET bio_short = 'Hogsnort Rupert are a New Zealand pop rock band who formed in 1968 under the longer name Hogsnort Rupert''s Original Flagon Band, which they shortened in 1970. Known for light-hearted, humorous songs, they went on to become one of the longest-running bands in New Zealand music. Their number one hit "Pretty Girl" was their biggest-selling record of 1970. Singers Alec Wishart and Dave Luther, who wrote all of the band''s hits, have been its constant members.'
WHERE slug = 'hogsnort-rupert' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Aotearoa New Zealand in the 1960s, Hogsnort Rupert built a signature sound in pop rock as a band. Key recordings in Hogsnort Rupert''s discography include Pretty Girl.');

-- Home Brew (moderate)
UPDATE public.musicians
SET bio_short = 'Home Brew are a hip hop group from Auckland whose self-titled debut album of 2012 went to the top of the chart in its first week, the first time a New Zealand hip hop album had done so since Scribe''s The Crusader in 2003. Known for a fun, satirical take on hip hop, they won Best Urban/Hip Hop Album at the 2012 New Zealand Music Awards and were shortlisted for the Taite Music Prize in 2013.'
WHERE slug = 'home-brew' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Auckland in the 2000s, Home Brew built a signature sound in conscious rap as a band. Key recordings in Home Brew''s discography include The Crusader.');

-- Calum Hood (well_known)
UPDATE public.musicians
SET bio_short = 'Born in 1996 and brought up in Mount Druitt, Sydney, Calum Hood is an Australian musician with Scottish and Māori heritage who plays bass and sings in the pop rock band 5 Seconds of Summer. He first met future bandmate Michael Clifford at primary school and Luke Hemmings at high school, and set aside a promising career in football when the group relocated to London in 2012. Worldwide album sales for the band have passed ten million since 2014. In June 2025 he released Order Chaos Order, his first album as a solo artist.'
WHERE slug = 'calum-hood' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Aotearoa New Zealand in the 2010s, Calum Hood built a signature sound in pop rock as a vocalist. Moving across pop rock and power pop, Calum Hood anchored their catalogue with releases including Order Chaos Order.');

-- Horomona Horo (lesser_known)
UPDATE public.musicians
SET bio_short = 'Born in 1978, Horomona Horo is a Māori musician and composer who plays taonga pūoro, the traditional Māori instruments such as flutes, trumpets and percussion. Mentored by Hirini Melbourne and Richard Nunns, he won the first edition of the Dynasty Heritage Concerto Competition in 2001. He has performed internationally, including with the Weimar Staatskapelle, and in 2009 Mana magazine described him as the leading player of his generation.'
WHERE slug = 'horomona-horo' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Aotearoa New Zealand in the 2000s, Horomona Horo built a signature sound in Māori as a composer.');

-- House of Downtown (lesser_known)
UPDATE public.musicians
SET bio_short = 'House of Downtown were an electronic duo made up of DJs and producers Christiaan Ercolano and Emerson Todd. They were active from 1999 to 2003 and again in 2021. Their debut album, Release, was issued on their own State House label through Universal and was delayed by samples that had not been cleared, but it reached number 35 in 2001. Critics saw them as a group that could put New Zealand house music on the world stage.'
WHERE slug = 'house-of-downtown' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Representing Aotearoa New Zealand, House of Downtown brings an electronic voice to Aotearoa music as a musician.');

-- House of Shem (lesser_known)
UPDATE public.musicians
SET bio_short = 'House of Shem are a New Zealand roots reggae band whose songs have appeared on the Conscious Roots compilations. Their debut album, Keep Rising, came out in 2008, and for their second, Island Vibration (2011), they worked with Jamaican producer Errol Brown, known for recording Bob Marley and the Wailers. Singer and producer Carl Perkins died of bowel cancer in May 2018.'
WHERE slug = 'house-of-shem' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Aotearoa New Zealand, House of Shem stepped onto the Aotearoa roots reggae stage in 2000 as a band.');

-- Howard Morrison Quartet (moderate)
UPDATE public.musicians
SET bio_short = 'The Howard Morrison Quartet, first called the Ohinemutu Quartet, were a vocal group from Rotorua active in the 1950s and early 1960s. Sir Howard Morrison led the group, which also included Gerry Merito, Wi Wharekura and Noel Kingi. Morrison began organising singing groups for rugby club socials in 1955, and after a family group won the 1956 Rotorua Soundshell Talent Quest he toured Australia and settled on a career in music. On his return he formed the quartet, which became one of the most popular entertainment acts in New Zealand at the time.'
WHERE slug = 'howard-morrison-quartet' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Rotorua, Bay of Plenty, Howard Morrison Quartet stepped onto the easy listening stage in 1956 as a band. Weaving together easy listening and tangatawhenua, Howard Morrison Quartet drew wide attention with tracks such as "The Battle of the Waikato".');

-- Fanny Howie (moderate)
UPDATE public.musicians
SET bio_short = 'Fanny Howie (1868–1916), who performed under the stage name Te Rangi Pai, was a singer and composer of Māori descent, born in Tokomaru Bay, with Ngāti Porou and Te Whānau-ā-Apanui ancestry. She was the eldest of nine children, and through her mother she inherited the title of ariki tapairu. She and her sisters went to Mrs Sheppard''s Ladies'' School in Napier and received a musical education at home. From 1901 to 1905 she became well known in Britain for singing opera and popular songs, and her best-known composition is the lullaby "Hine E Hine".'
WHERE slug = 'fanny-howie' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Aotearoa New Zealand in the 1890s, Fanny Howie built a signature sound in opera as a composer. Working in opera, Fanny Howie earned a dedicated audience across Aotearoa.');

-- Al Hunter (lesser_known)
UPDATE public.musicians
SET bio_short = 'Al Hunter is a country singer-songwriter from Auckland who sang soul with bands such as Killing Floor and the Hunter McCallum Band in the late 1960s and 1970s before turning to country music. His debut album Neon Cowboy, recorded in Australia in 1987 with contributions from Dave Dobbyn, was credited with making country music hip. Pagan released his album The Singer in 1993, and historian John Dix called him Auckland''s answer to Wellington''s Warratahs.'
WHERE slug = 'al-hunter' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Associated with Auckland, Al Hunter works in the country tradition as a singer-songwriter.');

-- Marc Hunter (well_known)
UPDATE public.musicians
SET bio_short = 'Marc Hunter (1953–1998) was a New Zealand rock and pop singer, songwriter and producer, remembered above all as the lead singer of Dragon, the band his older brother Todd started in Auckland in 1972. He took over as frontman in 1973, moved to Sydney with the group in 1975 and sang on its biggest hits of the late 1970s. Noted for a volatile presence on stage, he was sacked by his brother in 1979 while struggling with heroin and alcohol, and that year launched a solo career with the album Fiji Bitter. He returned to Dragon in 1982, sang with The Party Boys in 1985 and made five solo albums altogether. The band came to an end in 1997 after he was diagnosed with throat cancer, and in 2008 Dragon was inducted into the ARIA Hall of Fame.'
WHERE slug = 'marc-hunter' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Auckland, rock songwriter and vocalist Marc Hunter first began releasing music in 1970. Moving across rock and pop, Marc Hunter anchored their catalogue with releases including Fiji Bitter. Critical and commercial highlights encompass induction into the New Zealand Music Hall of Fame.');

-- Human (lesser_known)
UPDATE public.musicians
SET bio_short = 'Human are a death metal band from Christchurch, formed in March 1992 by brothers Paul and Scott Harrison together with singer and guitarist Nathan Ballard. Their three-track demo cassette, Organ Splatters, circulated through underground tape-trading networks, and later that year the band appeared in a TV3 60 Minutes documentary about heavy metal and youth suicide. They continue to record and tour.'
WHERE slug = 'human' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Out of Christchurch, Canterbury, death metal band Human has shaped a distinct corner of the local scene.');

-- Human Instinct (moderate)
UPDATE public.musicians
SET bio_short = 'Human Instinct are a rock band from New Zealand who have been active since the late 1960s under the leadership of singer and standing drummer Maurice Greer, with more than 25 musicians passing through the line-up over the years. They are best known for the single "Black Sally" and for the album Stoned Guitar, which featured the Hendrix-inspired guitar playing of Billy TK. They have released seven albums and thirty singles, and their most recent album is Midnight Sun (2010).'
WHERE slug = 'human-instinct' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Aotearoa New Zealand, hard rock band Human Instinct first began releasing music in 1969. Weaving together hard rock and psychedelic rock, Human Instinct drew wide attention with tracks such as "Black Sally".');

-- Luke Hurley (lesser_known)
UPDATE public.musicians
SET bio_short = 'Luke Hurley, born in Kenya in 1957, moved to Gore in Southland at the age of 12 and became an independent guitarist and singer-songwriter working largely outside the music industry. Growing up in Kenya and Zanzibar exposed him to Arabic, African and Indian music, and while studying at the University of Otago he found early success on student radio with "Mona Lisa".'
WHERE slug = 'luke-hurley' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Representing Southland, Luke Hurley contributes to Aotearoa New Zealand''s music landscape as a singer-songwriter.');

-- I Am Giant (moderate)
UPDATE public.musicians
SET bio_short = 'I Am Giant are a rock band formed in West Auckland in late 2008 by drummer Shelton Woolright, formerly of Blindspott, and bassist Paul Matthews, formerly of Tadpole, together with British guitarist Ed Martin; the band is now based in London. Their debut album, The Horrifying Truth (2011), was certified gold in New Zealand and produced four number one singles on the rock chart, and it was later released in Asia, Europe and the United States. Matthews is also a producer and engineer who has worked with high-profile New Zealand artists.'
WHERE slug = 'i-am-giant' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Auckland in the 2000s, I Am Giant built a signature sound in rock as a band. Weaving together rock and post-grunge, I Am Giant drew wide attention with tracks such as "Rise Up 2.0".');

-- In Dread Response (lesser_known)
UPDATE public.musicians
SET bio_short = 'In Dread Response, often called In Dread, are an Auckland metal band formed in 2005, blending melodic death metal and thrash. The video for "Cannons At Dawn" won Best Metal Video at the 2010 Juice TV Awards, and they played GTaranaki that year alongside Slash. Their third album, Heavenshore (2016), was released in Japan on Grind House Records, followed by a Japanese tour.'
WHERE slug = 'in-dread-response' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Auckland in the 2000s, In Dread Response built a signature sound in melodic death metal as a band.');

-- Ivy Lies (lesser_known)
UPDATE public.musicians
SET bio_short = 'Ivy Lies are an all-female rock band formed in Christchurch in 2001 as Starlett by 14-year-olds Emla Palmer, Lisa Blatchford and Rosie O''Connell. A Rockquest performance led to a deal with Sony BMG, and their single "What I Had" became a top five radio hit. After moving to Auckland in 2008 they renamed themselves Ivy Lies, and are best known for the hit "Addicted".'
WHERE slug = 'ivy-lies' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Aotearoa New Zealand, Ivy Lies stepped onto the alternative rock stage in 2006 as a band.');

-- J.Williams (moderate)
UPDATE public.musicians
SET bio_short = 'J Williams, born Joshua Williams in Auckland in 1986, is an R&B singer and hip hop dancer. His father has Samoan heritage and his mother Fijian, and his older sisters Emily and Lavinia both competed on Australian Idol, in 2005 and 2006. Before going solo he danced with the hip hop group Dziah, which represented New Zealand at the 2006 World Hip Hop Dance Championships in Los Angeles and finished runner-up. His debut single "Blow Your Mind" (2008) reached number 13, and his first album, Young Love (2009), included "You Got Me" featuring Scribe, which went platinum and became New Zealand''s best-selling single of 2010.'
WHERE slug = 'jwilliams' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Auckland, J.Williams stepped onto the R&B stage in 2008 as a musician. Weaving together R&B and hip hop, J.Williams drew wide attention with tracks such as "Blow Your Mind".');

-- Jakob (moderate)
UPDATE public.musicians
SET bio_short = 'Jakob are a post-rock trio from Napier, formed in July 1998, with Jeff Boyle on guitar, Maurice Beckett on bass and Jason Johnston on drums. Their music is largely instrumental and has drawn comparisons with Mogwai, Sonic Youth and High Dependency Unit. They got their start opening for Salmonella Dub and Pitch Black at a local pub, and in 1999 they released a self-titled EP recorded with David Holmes. Their debut album, Subsets of Sets, came out in April 2002 on Midium Records to good reviews, and the band played the 2002 Big Day Out.'
WHERE slug = 'jakob' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Napier, Hawke''s Bay, post-rock band Jakob first began releasing music in 1998. Recording alongside imprints such as The Mylene Sheath, Jakob carved out a lasting local following.');

-- Billy T. James (well_known)
UPDATE public.musicians
SET bio_short = 'Entertainer, comedian, musician and actor Billy T. James (1948–1991), born William James Te Wehi Taitoko and of Waikato Tainui and Clan Campbell descent, became a household name in New Zealand and helped shape the country''s home-grown comedy. He grew up in Cambridge and Whangārei, played in a school band and trained as a signwriter. In his mid-twenties he signed on with the Māori Volcanics showband, travelling the world and displaying his talents as an impressionist, guitarist and saxophonist, until Prince Tui Teka urged him to strike out alone. After appearing on the variety programme Radio Times in 1980, he was given his own sketch show the following year, when he was also voted New Zealand Entertainer of the Year.'
WHERE slug = 'billy-t-james' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Representing Cambridge, Waikato, Billy T. James contributes to Aotearoa New Zealand''s music landscape as a musician.');

-- Mitch James (moderate)
UPDATE public.musicians
SET bio_short = 'Mitch James (born 1995 in Auckland) is a singer-songwriter and guitarist who taught himself to play guitar at the age of 14 with the help of YouTube tutorials. He is known for songs such as "Bright Blue Skies", "Sunday Morning" and "21", and his self-titled debut album reached number two and was certified platinum. After releasing his third album in 2024, he announced that he was retiring from music.'
WHERE slug = 'mitch-james' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Auckland in the 2010s, Mitch James built a signature sound in pop as a songwriter and vocalist. Weaving together pop and acoustic, Mitch James drew wide attention with tracks such as "Bright Blue Skies".');

-- Jean-Paul Sartre Experience (moderate)
UPDATE public.musicians
SET bio_short = 'The Jean-Paul Sartre Experience, later shortened to JPS Experience after the philosopher''s estate threatened legal action, were a Flying Nun indie rock band formed in 1984 by Dave Yetton, Gary Sullivan and Dave Mulcahy, later joined by Jim Laing. Their first demo circulated to student radio stations in a can, and in 1986 they contributed "Let That Good Thing Grow" to the compilation Weird Culture, Weird Custom.'
WHERE slug = 'jean-paul-sartre-experience' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Aotearoa New Zealand, Jean-Paul Sartre Experience stepped onto the indie rock stage in 1984 as a band. Recording alongside imprints such as Flying Nun Records, Jean-Paul Sartre Experience carved out a lasting local following.');

-- Peter Jefferies (lesser_known)
UPDATE public.musicians
SET bio_short = 'Peter Jefferies is a New Zealand musician known for the post-punk bands Nocturnal Projections, formed with his brother Graeme in 1981, and This Kind of Punishment, which made three albums after 1983. His solo and collaborative work includes the 1985 recordings Randolph''s Going Home and "Fish Out of Water" with Shayne Carter, and At Swim 2 Birds (1987) on Flying Nun.'
WHERE slug = 'peter-jefferies' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Representing Aotearoa New Zealand, Peter Jefferies contributes to Aotearoa New Zealand''s music landscape as a musician.');

-- Jennie (iconic)
UPDATE public.musicians
SET bio_short = 'Jennie Kim (born 1996 in South Korea) is a singer, rapper, songwriter and actress. In 2004 her family relocated to New Zealand, where she attended Waikowhai Intermediate and ACG Parnell College in Auckland and her interest in K-pop began. In 2010 she went back to Korea to join YG Entertainment, and she became a global star with Blackpink, who debuted in 2016. Her first solo single, "Solo" (2018), reached number one on Korea''s Circle Digital Chart and on Billboard''s World Digital Song Sales, and its video became the first by a Korean female solo artist to pass a billion views on YouTube. She set up her own label, Odd Atelier, in 2023 and joined Columbia Records a year later. Ruby, her debut album, sold a million copies in 2025 and delivered the hits "Mantra" and "Like Jennie". She first acted on screen in HBO''s The Idol (2023) and holds two Grammy nominations. Fashion houses Chanel and Calvin Klein have both appointed her as a global ambassador.'
WHERE slug = 'jennie' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Representing Aotearoa New Zealand, Jennie contributes to Aotearoa New Zealand''s music landscape as a rapper. Standout entries in the catalogue include the album Ruby and the track "Solo". Critical and commercial highlights encompass Grammy recognition and chart-topping releases. Celebrated both locally and overseas, Jennie remains a defining name in modern New Zealand music.');

-- Greg Johnson (moderate)
UPDATE public.musicians
SET bio_short = 'Greg Johnson (born 1966 in Auckland) is a singer-songwriter who joined the new wave scene at the age of 15, playing venues such as Mainstreet. After signing with Pagan Records in 1987 he formed The Greg Johnson Set with Nigel Russell, recording the albums The Watertable (1989) and Everyday Distortions (1991), and the single "Isabelle" reached number four. In 1995 he signed with EMI and released Vine Street Stories, an album recorded at his home in Auckland, and that year he was named Top Male Vocalist at the New Zealand Music Awards. In 1997 he won the APRA Silver Scroll.'
WHERE slug = 'greg-johnson' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Auckland, Greg Johnson stepped onto the alternative stage in 1987 as a songwriter and vocalist. Working in alternative, Greg Johnson earned a dedicated audience across Aotearoa.');

-- Phil Joel (moderate)
UPDATE public.musicians
SET bio_short = 'Phil Joel, born Philip Urry in Auckland in 1973, is a musician best known as the former bassist and singer of the Christian rock band Newsboys. He led the band Drinkwater, and after they supported Newsboys in Auckland in 1994 he was recruited into Newsboys and moved to the United States, where he began using his middle name. His first solo album, Watching Over You, was released in 2000.'
WHERE slug = 'phil-joel' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Associated with Auckland, Phil Joel works in the Christian pop tradition as a singer-songwriter. Recording alongside imprints such as Inpop Records and Curb, Phil Joel carved out a lasting local following.');

-- K'Lee (lesser_known)
UPDATE public.musicians
SET bio_short = 'K''Lee, born Kaleena McNabb in 1984, is a pop singer from West Auckland who released her first single at 16 while still at Waitakere College. Her 2001 cover of Mr. Mister''s "Broken Wings" reached number two, as did "Can You Feel Me?", and her self-titled debut album peaked at number four in 2002.'
WHERE slug = 'klee' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Auckland, pop vocalist K''Lee first began releasing music in 2001.');

-- K.One (lesser_known)
UPDATE public.musicians
SET bio_short = 'K.One, born Kaleb Vitale, is a rapper from Masterton who previously worked in forestry and is signed to Illegal Musik. His biggest hit was "Night of Your Life" with J. Williams, which reached number four in 2010 and went gold. "Walking Away", featuring Opshop''s Jason Kerrison, reached number 38.'
WHERE slug = 'kone' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Tracing roots to Aotearoa New Zealand, rapper K.One first came to notice in 2010.');

-- Katchafire (moderate)
UPDATE public.musicians
SET bio_short = 'Katchafire are an all-Māori roots reggae band formed in Hamilton in 1997, beginning as a Bob Marley tribute act and taking their name from The Wailers'' album Catch a Fire. Their debut Revival (2003) featured "Giddy Up", the best-selling New Zealand single of 2002, and On the Road Again (2010) reached number three on the Billboard reggae chart. They have toured worldwide, sharing bills with The Wailers, UB40 and Steel Pulse.'
WHERE slug = 'katchafire' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Hamilton, Waikato, Katchafire stepped onto the roots reggae stage in 1997 as a band. Recording alongside imprints such as Lion House Records and VP Records/Greensleeves Records, Katchafire carved out a lasting local following.');

-- Kerretta (lesser_known)
UPDATE public.musicians
SET bio_short = 'Kerretta are an experimental rock trio from Auckland made up of bassist William Waters, drummer H.Walker and guitarist David Holmes, formed in mid-2005 and mostly recording instrumental music. Their first single, released on Midium Records in 2007, drew unexpected support from college radio, and they went on to support The Breeders and ...And You Will Know Us by the Trail of Dead.'
WHERE slug = 'kerretta' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Representing Auckland, Kerretta brings an experimental voice to Aotearoa music as a band.');

-- Kids of 88 (moderate)
UPDATE public.musicians
SET bio_short = 'Kids of 88 were a synth-pop duo from Auckland made up of singer Sam McCarthy and programmer Jordan Arts, best friends who formed the band Incursa while at St Peter''s College and won the 2004 Smokefreerockquest. They are best known for their 2009 single "My House", and they signed with Sony Music before releasing the album Sugarpills in 2010. In 2014 the duo announced that the project had come to an end.'
WHERE slug = 'kids-of-88' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Auckland in the 2000s, Kids of 88 built a signature sound in indie pop as a duo. Weaving together indie pop and synthpop, Kids of 88 drew wide attention with tracks such as "My House".');

-- Kidz in Space (lesser_known)
UPDATE public.musicians
SET bio_short = 'Kidz in Space are a New Zealand pop and hip hop trio made up of Josh Fountain, Ashley Hughes and Mat ''Neesh'' Neshat, whose costumed public appearances have drawn comparisons with Split Enz. Hughes and Neshat had known each other for a decade before they met Fountain, and the trio cite N.E.R.D as a key influence.'
WHERE slug = 'kidz-in-space' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Associated with Auckland, Kidz in Space works in the hip house tradition as a band.');

-- Alphonso Keil (lesser_known)
UPDATE public.musicians
SET bio_short = 'Alphonso Keil (died 2008) was a Samoan-born musician who played rhythm guitar in The Zodiacs, a band fronted by his older brother Freddie Keil that included lead guitarist Jimmy Murphy. When a planned deal with the La Gloria label fell through, the group recorded for Zodiac Records and, to avoid confusion, renamed itself The Kavaliers in the early 1960s. Freddie Keil and the Kavaliers released eleven singles and an album between 1960 and 1965. In the 2000s Alphonso brought the Kavaliers name back.'
WHERE slug = 'alphonso-keil' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Representing Aotearoa New Zealand, Alphonso Keil brings a rock and roll voice to Aotearoa music as a band.');

-- Eliza Keil (lesser_known)
UPDATE public.musicians
SET bio_short = 'Eliza Keil, born in Samoa, began singing with her brothers in the popular rock and roll group The Keil Isles before becoming a solo artist. Between 1967 and 1973 she released at least five singles and three albums, and she appeared regularly on the television show C''mon around 1967. With her brother Herma she featured in the 1966 film Don''t Let It Get to You.'
WHERE slug = 'eliza-keil' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Aotearoa New Zealand, Eliza Keil stepped onto the pop stage in 1956 as a musician.');

-- Freddie Keil (lesser_known)
UPDATE public.musicians
SET bio_short = 'Freddie Keil was a Samoan-born singer and former dry cleaner who joined his cousins Olaf, Rudolf, Klaus and Herma Keil in The Keil Isles, one of the most successful New Zealand groups of the 1950s and 1960s. After falling out with Herma he formed The Zodiacs, later known as Freddie Keil and the Kavaliers, and released eleven singles on Zodiac Records.'
WHERE slug = 'freddie-keil' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Aotearoa New Zealand in the 1950s, Freddie Keil built a signature sound in pop as a musician.');

-- Herma Keil (lesser_known)
UPDATE public.musicians
SET bio_short = 'Herma Keil was a Samoan-born rock and roll singer who, together with his brothers Olaf, Klaus and Rudolf and his cousin Freddie, formed The Keil Isles in the 1950s. He was the band''s lead singer from 1960 until 1966, when he and his sister Eliza left to pursue solo careers. He appeared alongside Eliza in the musical film Don''t Let It Get to You.'
WHERE slug = 'herma-keil' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Aotearoa New Zealand in the 1950s, Herma Keil built a signature sound in pop as a vocalist.');

-- Olaf Keil (lesser_known)
UPDATE public.musicians
SET bio_short = 'Olaf Keil (1934–2022), born in Apia, Samoa, founded The Keil Isles and played lead guitar on their recordings for the TANZA and Viking labels before 1963. He arrived in New Zealand in 1952 after studying photography in Fiji, having made ukuleles from coconut shells as a child. He later built custom guitars and banjos for Fender and invented the Keil Midi.'
WHERE slug = 'olaf-keil' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Representing Aotearoa New Zealand, Olaf Keil brings a pop voice to Aotearoa music as a guitarist.');

-- David Kilgour (moderate)
UPDATE public.musicians
SET bio_short = 'David Kilgour, born in Ranfurly, is a songwriter and guitarist from Dunedin who, with his brother Hamish, co-founded The Clean in 1980, one of the bands that defined the Dunedin sound. When The Clean broke up in the mid-1980s he played with Stephen and The Great Unwashed, and the band reunited in 1989 for the album Vehicle. Since then he has released records as a solo artist.'
WHERE slug = 'david-kilgour' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Out of Dunedin, Otago, indie rock songwriter and vocalist David Kilgour has shaped a distinct corner of the local scene. Recording alongside imprints such as Flying Nun Records and Arch Hill Recordings, David Kilgour carved out a lasting local following.');

-- Kimbra (iconic)
UPDATE public.musicians
SET bio_short = 'Hamilton-born Kimbra Lee Johnson (1990), who performs as Kimbra, is a singer-songwriter whose pop songs draw on jazz, R&B and rock. She started writing songs at ten, performed the national anthem in front of 27,000 spectators at the 2002 NPC rugby final, and came second in Rockquest in 2004. Her debut album Vows (2011), released through the Melbourne label Forum 5, made the top five in both New Zealand and Australia, led by singles such as "Settle Down" and "Cameo Lover". The same year she sang on Gotye''s "Somebody That I Used to Know", a duet that gave her a first US number one; the pair won two Grammy Awards, including Record of the Year, and she became the third singer from New Zealand to receive a Grammy. Her later albums are The Golden Echo (2014), then Primal Heart four years on, A Reckoning (2023) and Idols & Vices (Vol. 1) (2024), and her awards tally includes four ARIAs and seven New Zealand Music Awards.'
WHERE slug = 'kimbra' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Hamilton, Waikato, pop songwriter and vocalist Kimbra first began releasing music in 2000. Weaving together pop and R&B, Kimbra drew wide attention with tracks such as "Settle Down". Critical and commercial highlights encompass Grammy recognition and Aotearoa Music Awards honours. Backed by further acclaim including chart-topping releases, Kimbra stands among Aotearoa New Zealand''s most internationally recognised musical exports.');

-- Kimo (lesser_known)
UPDATE public.musicians
SET bio_short = 'Kimo, formerly called Eskimo, are a New Zealand alternative duo of David Mulcahy, formerly of JPS Experience and Superette, and Rob Mayes of Failsafe Records. They released loverbatim as Eskimo in 2004, renamed themselves in 2007 to avoid confusion with other artists, and issued Surrender on Failsafe in 2008.'
WHERE slug = 'kimo' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Associated with Aotearoa New Zealand, Kimo works in the electronic tradition as a band.');

-- Ken Kincaid (moderate)
UPDATE public.musicians
SET bio_short = 'Ken Kincaid is a Māori singer who appeared on the 1981 various-artists album The Mauri Hikitia, recorded at Auckland''s Mandrill Studios to support the Mount Smart Stadium project alongside Rhonda, Deane Waretini and the Lightwood family. The album reached number four. His CBS single "Easy" featured "Song for Home", a version of "Now Is the Hour", taken from the compilation, and he released another CBS single the following year.'
WHERE slug = 'ken-kincaid' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Out of Aotearoa New Zealand, pop musician Ken Kincaid has shaped a distinct corner of the local scene. Recording alongside imprints such as Epic Records, Ken Kincaid carved out a lasting local following.');

-- King Kapisi (moderate)
UPDATE public.musicians
SET bio_short = 'King Kapisi, born Bill Urale in 1974, is a hip hop artist from Wellington. With his 1999 single "Reverse Resistance" he became the first New Zealand hip hop act to win the APRA Silver Scroll. After signing with Festival Mushroom he released the acclaimed debut album Savage Thoughts (2000) and then 2nd Round Testament (2003), both of which went gold, and he has performed alongside the Beastie Boys, Moby and Afrika Bambaataa.'
WHERE slug = 'king-kapisi' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Wellington in the 1990s, King Kapisi built a signature sound in rap as a hip-hop artist. Moving across rap and reggae, King Kapisi anchored their catalogue with releases including Reverse Resistance.');

-- Knightshade (lesser_known)
UPDATE public.musicians
SET bio_short = 'Knightshade are a hard rock band formed in Te Puke in 1982 and based in Hamilton from the mid-1980s. Fronted by singer Wayne Elliott, they had several top 20 singles and supported acts such as Deep Purple, ZZ Top, Bon Jovi, Guns N'' Roses and Iggy Pop. They split up in 1997 and reunited after 14 years.'
WHERE slug = 'knightshade' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Hamilton, Waikato, rock band Knightshade first began releasing music in 1982.');

-- The Knobz (lesser_known)
UPDATE public.musicians
SET bio_short = 'The Knobz were a pop band from Dunedin who became famous in 1980 with "Culture?", a political song mocking Prime Minister Robert Muldoon after he said that New Zealand pop music was not culture while refusing to lift a 40 percent sales tax on records. They became the first band to take a self-funded single into the top five, released on the independent label Bunk Records.'
WHERE slug = 'the-knobz' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Dunedin, Otago, pop band The Knobz first began releasing music in 1979.');

-- Chris Knox (moderate)
UPDATE public.musicians
SET bio_short = 'Chris Knox (born 1952) is a musician, cartoonist and film reviewer from Dunedin who fronted the punk bands The Enemy and Toy Love, beginning in 1977. When Toy Love split up he formed the duo Tall Dwarfs with Alec Bathgate, and his four-track recorder was used to make most of the early Flying Nun singles. He has also put out a number of solo albums that he produced himself, featuring his Casiotone, and he built a reputation for a sometimes confrontational live style while touring widely.'
WHERE slug = 'chris-knox' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Dunedin, Otago, indie rock songwriter and vocalist Chris Knox first began releasing music in 1977. Recording alongside imprints such as Flying Nun Records, Chris Knox carved out a lasting local following.');

-- Kora (lesser_known)
UPDATE public.musicians
SET bio_short = 'Kora are a band formed in Whakatāne in the early 1990s by the brothers Laughton, Francis, Stuart and Brad Kora. They blend reggae, dub, rock and funk and are regarded as one of the most dynamic live acts in New Zealand. Their Volume EP (2004) went platinum, and their self-titled debut album of 2007 topped the chart and was certified double platinum.'
WHERE slug = 'kora' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Whakatāne, Bay of Plenty, reggae band Kora first began releasing music in 1991.');

-- Kraus (moderate)
UPDATE public.musicians
SET bio_short = 'Kraus, also known as Pat Kraus, is an experimental musician and composer from New Zealand whose music crosses between electronic music, post-rock, noise pop and what he calls martian stomp. The New Zealand Listener has described him as a national treasure. He releases most of his music under a Creative Commons licence with a non-commercial clause, and in 2014 he received the Audio Foundation Winter Residency.'
WHERE slug = 'kraus' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Aotearoa New Zealand in the 1990s, Kraus built a signature sound in pop as a composer. Working between pop and experimental, Kraus earned a dedicated audience across Aotearoa.');

-- L.A.B. (well_known)
UPDATE public.musicians
SET bio_short = 'L.A.B. are a reggae band started in Whakatāne in 2016 by brothers Brad and Stuart Kora of the group Kora, soon joined by singer and guitarist Joel Shadbolt, Ara Adams-Tamatea, formerly bassist with Katchafire, and keyboardist Miharo Gregory. Their sound blends reggae with electronic, blues, rock and funk elements. In March 2020 "In the Air" went to number one on the New Zealand singles chart, was judged the country''s best-performing single of the year, and has since become the best-selling single in New Zealand history at 15 times platinum, logging 73 weeks inside the top ten. "Why Oh Why" also topped the chart in December 2020 and picked up listeners on Hawaiian island reggae radio.'
WHERE slug = 'lab' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Associated with Bay of Plenty, L.A.B. works in the reggae tradition as a band. Weaving together reggae and funk, L.A.B. drew wide attention with tracks such as "In the Air". Critical and commercial highlights encompass chart-topping releases and platinum-certified sales.');

-- The La De Da's (well_known)
UPDATE public.musicians
SET bio_short = 'The La De Da''s were a rock band from New Zealand, active between 1963 and 1975, started as the mod-inspired Mergers by Rutherford High School students in Te Atatū; long-serving members included Kevin Borich, singer Phil Key and bassist Trevor Wilson. They scored a string of New Zealand hits, among them "How Is the Air Up There?" (1966) and "Rosalie" (1967), before relocating to Australia in 1968. There they released The Happy Prince (1969), one of Australasia''s first concept albums, and charted with the 1971 single "Gonna See My Baby Tonight". Their sound moved from garage-flavoured R&B through psychedelia to blues rock, and they toured Britain and Europe. Borich later formed the Kevin Borich Express.'
WHERE slug = 'the-la-de-das' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Auckland, garage rock band The La De Da''s first began releasing music in 1963. Weaving together garage rock and rhythm and blues, The La De Da''s drew wide attention with tracks such as "How Is the Air Up There?". Releases through Zodiac Records and Philips Records helped carry The La De Da''s'' work to wider audiences.');

-- Ladi6 (well_known)
UPDATE public.musicians
SET bio_short = 'Ladi6, the stage name of Karoline Park-Tamati (born 1982), is a singer of Samoan descent raised in Aranui, Christchurch, whose music blends hip hop, soul and funk. She began writing songs while her family was living in Africa and started out as a break dancer; at 16 she formed the crew that grew into Sheelahroc, the first all-female hip hop group in New Zealand. Her debut album, Time Is Not Much, peaked at number four, and The Liberation Of... (2010) was certified gold, with its single "Like Water" reaching platinum. She won the 2011 Taite Music Prize and several New Zealand Music Awards, performs alongside her partner Parks and Julien Dyne, and in 2021 was made a Member of the New Zealand Order of Merit.'
WHERE slug = 'ladi6' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Christchurch, Canterbury, Ladi6 stepped onto the hip hop stage in 1999 as a rapper. Weaving together hip hop and neo soul, Ladi6 drew wide attention with tracks such as "Like Water". Critical and commercial highlights encompass Aotearoa Music Awards honours and platinum-certified sales.');

-- Ladyhawke (iconic)
UPDATE public.musicians
SET bio_short = 'Ladyhawke is the stage name of Pip Brown, born in Masterton in 1979, a singer-songwriter and multi-instrumentalist who took her name from a 1985 film. From a musical family, she played in grunge bands at school, then moved to Wellington, where she played lead guitar in Two Lane Blacktop from 2001 to 2003. When that band split she flew on to Australia, and in 2004 she joined Nick Littlemore of Pnau in the art rock band Teenager. She moved to London in 2007, and her self-titled debut album, released through Modular in 2008, topped the New Zealand chart, led by the single "My Delirium". At the 2009 ARIA Awards she won Breakthrough Artist for both album and single. Later albums are Anxiety (2012), Wild Things (2016) and Time Flies (2021), and she has since returned to live in New Zealand.'
WHERE slug = 'ladyhawke' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Masterton, Wellington in the 2000s, Ladyhawke built a signature sound in new wave as a singer-songwriter. Weaving together new wave and indie rock, Ladyhawke drew wide attention with tracks such as "My Delirium". Career milestones along the way include Aotearoa Music Awards honours and chart-topping releases. Celebrated both locally and overseas, Ladyhawke remains a defining name in modern New Zealand music.');

-- Shona Laing (moderate)
UPDATE public.musicians
SET bio_short = 'Shona Laing, born in 1955 and raised in Eastbourne near Lower Hutt, first came to notice in 1972 as a 17-year-old runner-up on a television talent show. After scoring folk hits in New Zealand, she gained international attention in the 1980s with "(Glad I''m) Not a Kennedy" and "Soviet Snow", a song inspired by Chernobyl, both of which were played on American alternative radio. She also contributed to recordings by Manfred Mann''s Earth Band and to the 1985 film Shaker Run.'
WHERE slug = 'shona-laing' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Lower Hutt, Wellington, Shona Laing stepped onto the rock stage in 1972 as a musician. Weaving together rock and new wave, Shona Laing drew wide attention with tracks such as "South".');

-- Larry's Rebels (moderate)
UPDATE public.musicians
SET bio_short = 'Larry''s Rebels were a garage rock band from Auckland, formed in Ponsonby in 1964 out of an earlier group called the Young Ones, which classmates at Seddon Tech had started in 1962. Fronted by singer Larry Morris, who had a versatile vocal range, they moved from blues rock towards psychedelic pop and had several singles that charted in New Zealand and Australia. Later they blended British Invasion and American influences into their repertoire, and the line-up stayed relatively stable.'
WHERE slug = 'larrys-rebels' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Auckland in the 1960s, Larry''s Rebels built a signature sound in garage rock as a band. Recording alongside imprints such as Philips Records and Impact, Larry''s Rebels carved out a lasting local following.');

-- Dinah Lee (well_known)
UPDATE public.musicians
SET bio_short = 'Dinah Lee, born Diane Jacobs in Waimate in 1943, is a singer who became a leading pop star of the 1960s. Fostered near Christchurch, she began singing on Saturdays at the teen dance club run by her father, a saxophonist. Her 1964 debut "Don''t You Know Yockomo?" topped the charts in New Zealand, Brisbane and Melbourne, backed by Max Merritt & His Meteors, and her version of "Reet Petite" also reached number one at home. She appeared regularly on New Zealand and Australian television variety shows such as Bandstand and toured supporting Johnny O''Keefe and P.J. Proby. Journalist Ed Nimmervoll described her as the most successful female singer in both New Zealand and Australia during the decade.'
WHERE slug = 'dinah-lee' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Christchurch, Canterbury in the 1950s, Dinah Lee built a signature sound in pop as a vocalist. Weaving together pop and adult contemporary, Dinah Lee drew wide attention with tracks such as "Don''t You Know Yockomo?". Career milestones along the way include chart-topping releases.');

-- Leisure (moderate)
UPDATE public.musicians
SET bio_short = 'Leisure are an electronic group from Auckland, put together in Muriwai in 2015 by established musicians and producers who had been active on the Auckland scene since the early 2000s, including Djeisan Suskov and Jaden Parkes alongside Josh Fountain and Jordan Arts. Signed to the label Nettwerk, they have produced five studio albums themselves, beginning with a self-titled record in 2016 and continuing through Twister, Sunsetter and Leisurevision to Welcome to the Mood in 2025.'
WHERE slug = 'leisure' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Auckland, Leisure stepped onto the dance stage in 2015 as a band. Moving across dance and synth-pop, Leisure anchored their catalogue with releases including Leisure.');

-- Like A Storm (well_known)
UPDATE public.musicians
SET bio_short = 'Like a Storm, a hard rock band from Auckland led by the Brooks brothers, is known for combining heavy baritone guitar riffs with the sound of the didgeridoo. They relocated to North America and started touring the United States in 2009 as guests on Creed''s reunion tour, where the response from fans helped their debut album, The End of the Beginning, reach the Billboard 200 on tour sales alone. Both of their studio albums, that debut and Awaken the Fire, charted on the Billboard 200, making them the highest-charting New Zealand hard rock band in the history of American radio, and in 2011 they put out an unplugged album. They have played alongside Korn, Godsmack, Alter Bridge and Shinedown.'
WHERE slug = 'like-a-storm' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Auckland, hard rock band Like A Storm first began releasing music in 2005. Weaving together hard rock and alternative metal, Like A Storm drew wide attention with tracks such as "The End of the Beginning". Releases through Century Media Records and Warner Music helped carry Like A Storm''s work to wider audiences.');

-- Douglas Lilburn (well_known)
UPDATE public.musicians
SET bio_short = 'Composer Douglas Lilburn (1915–2001) was born in Whanganui, spending his childhood on the family''s sheep farm in the Turakina valley. He studied journalism and music at Canterbury University College, and in 1936 his tone poem Forest won the national composition competition run by Percy Grainger. He then went to London to study at the Royal College of Music with Ralph Vaughan Williams. Back in New Zealand from 1940, he worked freelance as a composer and teacher in Christchurch and served as composer-in-residence for the Cambridge Summer Music Schools. In 1947 he took up a post at Victoria University, where in 1966 he set up an electronic music studio, the first of its kind in Australasia. He is widely seen as a key figure in the country''s classical music.'
WHERE slug = 'douglas-lilburn' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Representing Whanganui, Manawatū-Whanganui, Douglas Lilburn contributes to Aotearoa New Zealand''s music landscape as a composer.');

-- Jody Lloyd (lesser_known)
UPDATE public.musicians
SET bio_short = 'Jody Lloyd is a Christchurch electronica and hip hop producer, brother of Cloudboy singer Demarnia Lloyd. In 1993 he formed the duo Dark Tower with Axel Foley, releasing Real Zealmen (1995) and the acclaimed Shadows on a Flat Land (1998), the first release on his own She''ll Be Right label.'
WHERE slug = 'jody-lloyd' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Out of Christchurch, Canterbury, electronica producer Jody Lloyd has shaped a distinct corner of the local scene.');

-- Look Blue Go Purple (moderate)
UPDATE public.musicians
SET bio_short = 'Look Blue Go Purple were an all-female band from Dunedin. They were active between 1983 and 1987 and are counted among the second wave of bands associated with the Dunedin sound, playing their first official show at the Broome Valley Festival in March 1983. The members were Kathy Bull, Norma O''Malley, Lesley Paris, Denise Roughan and Kath Webster. After the band split, Roughan joined The 3Ds, and Paris later became station manager of Otago Access Radio.'
WHERE slug = 'look-blue-go-purple' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Dunedin, Otago, Look Blue Go Purple stepped onto the alternative rock stage in 1983 as a band. Recording alongside imprints such as Flying Nun Records, Look Blue Go Purple carved out a lasting local following.');

-- Lorde (iconic)
UPDATE public.musicians
SET bio_short = 'Known for spare production and candid, introspective lyrics, Lorde is the Auckland-born singer-songwriter Ella Yelich-O''Connor. She first drew attention as a teenager, and her 2012 EP The Love Club, made with producer Joel Little, carried "Royals" to the top of the Billboard Hot 100. At 16 she became the youngest artist since 1987 to lead that chart, and the song later earned two Grammy Awards. Pure Heroine (2013) turned her portrait of suburban teenage disillusionment into a global debut and won the Taite Music Prize. Working largely with Jack Antonoff, she delivered Melodrama (2017), her first chart-topping album in the US and a Grammy Album of the Year nominee. Solar Power (2021) surprised listeners with acoustic, folk-leaning writing, while Virgin (2025) brought back electronic textures and topped the album charts at home, in Australia and in Britain. Her tally includes 20 Aotearoa Music Awards and two Brit Awards.'
WHERE slug = 'lorde' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Auckland, pop singer-songwriter Lorde first began releasing music in 2009. Standout entries in the catalogue include the album The Love Club EP and the track "Royals". Career milestones along the way include Grammy recognition and Brit Award honours. Backed by further acclaim including Aotearoa Music Awards honours, Lorde stands among Aotearoa New Zealand''s most internationally recognised musical exports.');

-- Eddie Low (well_known)
UPDATE public.musicians
SET bio_short = 'Country singer Eddie Low (1943–2024) had a career lasting more than six decades. In the early 1960s he played with his brother in The Chevronaires, an Auckland group, where he met John Rowles; the two later moved to Australia. By the mid-1960s he was a member of The Quin Tikis and appeared on the Miss New Zealand tours run by Joe Brown, who called him "the voice in a million" and urged him to perform on his own. His first solo album appeared in 1970, and he worked with John Hore and toured North America, putting out many country records across the 1970s and 1980s. In 2006 he became a Member of the New Zealand Order of Merit, and The Voice in a Million, a 2011 collection spanning his career, reached platinum.'
WHERE slug = 'eddie-low' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Rotorua, Bay of Plenty, Eddie Low stepped onto the country stage in 1964 as a vocalist. Key recordings in Eddie Low''s discography include The Voice In A Million and We Should Be Together. Career milestones along the way include platinum-certified sales.');

-- Low Profile (lesser_known)
UPDATE public.musicians
SET bio_short = 'Low Profile were an alternative rock band active during the 1980s, formed by Phil Bowering and Steve Garden and recording for the Jayrem label, with members including Mike Farrell and Stuart Pearce. They released the albums Quiet Streets in 1982 and Elephunkin'' in 1987, but are best remembered for the quirky 1984 single "Elephunk in My Soup", which became a favourite on student radio.'
WHERE slug = 'low-profile' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Aotearoa New Zealand, alternative rock band Low Profile first began releasing music in 1982.');

-- Jordan Luck (lesser_known)
UPDATE public.musicians
SET bio_short = 'Jordan Luck, born in British Columbia in 1961 and raised in Geraldine, was the lead singer and main songwriter of the rock band The Exponents. In 2007 he became the first person inducted into New Zealand''s Music Hall of Fame, and in 2012 he was made an MNZM, a Member of the New Zealand Order of Merit. He now performs with The Jordan Luck Band.'
WHERE slug = 'jordan-luck' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Out of Canterbury, rock songwriter and vocalist Jordan Luck has shaped a distinct corner of the local scene.');

-- Luger Boa (lesser_known)
UPDATE public.musicians
SET bio_short = 'Luger Boa are a rock band led by Jimmy Christmas, formerly of The D4, who formed the group after The D4 went on an indefinite break, aiming to write pop songs with the intensity of his old band. Their album Mutate or Die (2009) brought them wider attention, and "On My Mind" won Best Local Rock Song at the 2009 Rock Awards. They opened for Kings of Leon and Meat Loaf, and released New Hot Nights in 2011.'
WHERE slug = 'luger-boa' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Auckland, Luger Boa stepped onto the rock stage in 2008 as a band.');

-- Ben Lummis (moderate)
UPDATE public.musicians
SET bio_short = 'Ben Lummis, born Isileli Brown in 1978, is an R&B, pop and gospel singer who won New Zealand Idol''s first season in 2004. He landed in the bottom three on three separate occasions, yet on 10 May 2004 he was named the winner, beating Michael Murphy. He then signed with Sony BMG, and his debut single, "They Can''t Take That Away", entered the New Zealand singles chart at number one, held the top spot for seven weeks and earned four-times-platinum certification. His first album, One Road, followed four weeks after his Idol victory and went triple platinum.'
WHERE slug = 'ben-lummis' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Wellington, Ben Lummis stepped onto the pop stage in 2004 as a vocalist. Recording alongside imprints such as Sony BMG and Soul''d Out, Ben Lummis carved out a lasting local following.');

-- Bruce Lynch (moderate)
UPDATE public.musicians
SET bio_short = 'Born in 1948, Bruce Lynch is a bassist, producer and arranger who became an in-demand session musician in Britain during the mid-1970s. He toured with Cat Stevens and appeared on six of his albums, and he played on Kate Bush''s debut record as well as albums by Richard Thompson and Rick Wakeman. After moving back to New Zealand in 1981, he focused on arranging and producing.'
WHERE slug = 'bruce-lynch' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Representing Aotearoa New Zealand, Bruce Lynch brings a pop voice to Aotearoa music as a producer. Working between pop and rock, Bruce Lynch earned a dedicated audience across Aotearoa.');

-- Suzanne Lynch (moderate)
UPDATE public.musicians
SET bio_short = 'Suzanne Lynch, born Suzanne Donaldson in 1950, first became known in the 1960s as one half of the duo The Chicks, alongside her sister Judy, on the television series C''mon. She went solo in 1969 and was named Entertainer of the Year in 1970. After marrying bassist Bruce Lynch she moved to London, where she sang in Cat Stevens'' vocal group on several of his albums.'
WHERE slug = 'suzanne-lynch' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Aotearoa New Zealand, pop vocalist Suzanne Lynch first began releasing music in 1967. Working in pop, Suzanne Lynch earned a dedicated audience across Aotearoa.');

-- Tim Maddren (moderate)
UPDATE public.musicians
SET bio_short = 'Tim Maddren (born 1984 in Blenheim) is a musician and performer best known for being part of the Australian children''s group Hi-5 from 2009 to 2013, appearing in three seasons and 135 episodes. Raised in a musical family, he plays guitar, piano, trumpet and drums. In 2003 he moved to Perth to train at the Western Australian Academy of Performing Arts, graduating in 2005, and he has appeared in musicals including Les Misérables, Fiddler on the Roof, Guys and Dolls and My Fair Lady. In 2008 he played Luke in the original Australian cast of the musical comedy Altar Boyz.'
WHERE slug = 'tim-maddren' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Blenheim, Marlborough in the 2000s, Tim Maddren built a signature sound in pop as a vocalist. Working between pop and rock, Tim Maddren earned a dedicated audience across Aotearoa.');

-- Malvina Major (well_known)
UPDATE public.musicians
SET bio_short = 'Dame Malvina Major (born 1943 in Hamilton) is an operatic soprano from New Zealand, raised in a large family where music was central. Her classical training began in 1955 with nuns in Ngāruawāhia, and she later went to Auckland for lessons with Dame Sister Mary Leo, who also taught Kiri Te Kanawa. She won the Mobil Song Quest in 1963, with Te Kanawa placing second, followed by the Melbourne Sun Aria in 1965 and, in 1966, the Kathleen Ferrier Award in London, where she had moved to study opera at the London Opera Centre. Her repertoire spans more than 30 opera roles, sung in their original languages, and she appeared around the world, including at an outdoor concert beside the Egyptian pyramids, and in later years became a respected teacher of young singers.'
WHERE slug = 'malvina-major' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Tracing roots to Hamilton, Waikato, operatic soprano Malvina Major first came to notice in 1965.');

-- Marlon Williams (well_known)
UPDATE public.musicians
SET bio_short = 'Marlon Williams (born 1990 in Christchurch) is a singer-songwriter, guitarist and actor with Ngāi Tahu and Ngāi Tai whakapapa who grew up in Lyttelton. He sang in the choir of Christchurch''s Catholic cathedral, the Cathedral of the Blessed Sacrament, a choir that toured Europe, and at 17 formed The Unfaithful Ways, a band that played the Big Day Out. From 2011 he performed as a duo with Delaney Davidson, and together they released three volumes exploring country music history under the title Sad But True. As a solo performer he tours with The Yarra Benders as his backing band, and his awards include several Aotearoa Music Awards, the APRA Silver Scroll and the Taite Music Prize for 2026.'
WHERE slug = 'marlon-williams' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Lyttelton, Canterbury in the 2000s, Marlon Williams built a signature sound in alt-country as a singer-songwriter. Recording alongside imprints such as Caroline Australia and Universal NZ, Marlon Williams carved out a lasting local following. Critical and commercial highlights encompass APRA Silver Scroll recognition and Aotearoa Music Awards honours.');

-- Moana Maree Maniapoto (well_known)
UPDATE public.musicians
SET bio_short = 'Born in Invercargill in 1961, Moana Maniapoto is a singer, songwriter and documentary maker with Ngāti Tūwharetoa and Te Arawa whakapapa, widely seen as one of the most successful indigenous artists to come out of New Zealand. Her music combines haka, chant and traditional Māori instruments with soul, reggae and classical influences. She made her debut in 1986 with "Kua Makona", produced by Dalvanius Prime, and three years later formed Moana and the Moahunters alongside Teremoana Rapley and Mina Ripia. In 2016 she was inducted into the New Zealand Music Hall of Fame.'
WHERE slug = 'moana-maree-maniapoto' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Representing Aotearoa New Zealand, Moana Maree Maniapoto brings a pop voice to Aotearoa music as a songwriter and vocalist. Working in pop, Moana Maree Maniapoto earned a dedicated audience across Aotearoa. Critical and commercial highlights encompass induction into the New Zealand Music Hall of Fame.');

-- Midge Marsden (lesser_known)
UPDATE public.musicians
SET bio_short = 'Midge Marsden (born 1945) is a blues and R&B musician who plays guitar and harmonica and sings, and who grew up in Moturoa, New Plymouth. He started on piano and sang in church, though rock and roll was his first musical love. As a teenager he took guitar lessons from Leo Davies, a local musician who also ran a recording studio in New Plymouth, and later had further lessons with Johnny Williams. Over a career spanning four decades he has played thousands of concerts and helped introduce the blues to several generations of New Zealand listeners. In 1990 he was named New Zealand Entertainer of the Year, and Burning Rain, his album from 1991, later went gold. He has toured the United States four times.'
WHERE slug = 'midge-marsden' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Out of New Plymouth, Taranaki, blues guitarist Midge Marsden has shaped a distinct corner of the local scene.');

-- Dennis Marsh (moderate)
UPDATE public.musicians
SET bio_short = 'Dennis Marsh, born in Te Kūiti in 1951, is a country singer and television presenter of Ngāpuhi and Ngāti Hine descent, and New Zealand''s best-selling country artist. After working as a carpenter and leading a Christian youth ministry, he turned to country music in 1984 and released his debut For You in 1989. He has since released 29 albums, including two chart-toppers, and hosted the TV show My Country Song.'
WHERE slug = 'dennis-marsh' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Auckland, country guitarist Dennis Marsh first began releasing music in 1984. Working between country and gospel, Dennis Marsh earned a dedicated audience across Aotearoa.');

-- Elizabeth Marvelly (well_known)
UPDATE public.musicians
SET bio_short = 'Elizabeth Marvelly (born 1989 in Rotorua) is a singer, songwriter and social commentator of Ngāti Whakaue descent who was raised in the historic Prince''s Gate Hotel, which her parents owned. She first made her name as a classical crossover singer through a debut album carrying her own name, released in 2007 and produced by Carl Doy, before turning to pop. Until 2021 she ran the website Villainesse, and she has written about feminist issues for the New Zealand Herald. She directed the Rotorua Museum from 2020 until 2021, and since 2024 has been chief executive of Girl Guiding New Zealand.'
WHERE slug = 'elizabeth-marvelly' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Auckland, Elizabeth Marvelly stepped onto the classical crossover stage in 2006 as a songwriter and vocalist. Working between classical crossover and operatic pop, Elizabeth Marvelly earned a dedicated audience across Aotearoa.');

-- Massad (moderate)
UPDATE public.musicians
SET bio_short = 'Massad, born Massad Barakat-Devine in 1993, is a pop musician from Auckland who released his debut album, Long Story Short, in 2009 and performed at Christmas in the Park in front of more than 200,000 people. He co-hosted TV2''s The 4.30 Show alongside Eve Palmer and Michael Lee, and while a student at Sacred Heart College he won several songwriting awards, including the Auckland University Secondary Schools'' Songwriter of the Year. He has shared bills with New Zealand artists such as Hollie Smith, Stan Walker, Dave Dobbyn and Tim Finn.'
WHERE slug = 'massad' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Auckland, Massad stepped onto the pop stage in 2009 as a songwriter and vocalist. Working between pop and soul, Massad earned a dedicated audience across Aotearoa.');

-- Ma-V-Elle (moderate)
UPDATE public.musicians
SET bio_short = 'Ma-V-Elle were a girl group formed at James Cook High School in Manurewa by Marina Davis, Lavina Williams and Maybelle Galuvao, their name combining the first letters of their names. They had several top 40 singles in the mid-1990s and released the album Spoken To (1997), touring internationally and playing Ronnie Scott''s in London. Davis left in 1998, and the remaining duo released Angel (1999) with a drum and bass-influenced sound.'
WHERE slug = 'ma-v-elle' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Auckland, pop band Ma-V-Elle first began releasing music in 1996. Recording alongside imprints such as Birthday Records/Festival Records, Ma-V-Elle carved out a lasting local following.');

-- Ricky May (moderate)
UPDATE public.musicians
SET bio_short = 'Ricky May (1943–1988), born Richard Ernest May in Onehunga, Auckland, was a jazz singer and entertainer of Māori descent and the son of bandleader Keith May, who played alto saxophone. He began performing at 15 at Auckland''s Picasso nightclub, and besides singing he played drums and piano. In 1962 he moved to Australia, working mostly in theatre and cabaret and appearing on television shows such as The Don Lane Show and Hey Hey It''s Saturday. He was best known for cover versions of pop songs and jazz standards.'
WHERE slug = 'ricky-may' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Auckland, jazz vocalist Ricky May first began releasing music in 1959. Recording alongside imprints such as La Gloria and RCE, Ricky May carved out a lasting local following.');

-- Dave McArtney (moderate)
UPDATE public.musicians
SET bio_short = 'Dave McArtney (1951–2013), born in Oamaru, was a musician and songwriter best known for his work with Hello Sailor and with his own band, Dave McArtney & The Pink Flamingos. He produced other artists, including The Narcs, and wrote music for films such as Queen City Rocker (1986). Later in life he completed degrees in English literature and music, and from 2003 he taught at MAINZ.'
WHERE slug = 'dave-mcartney' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Representing Oamaru, Otago, Dave McArtney contributes to Aotearoa New Zealand''s music landscape as a songwriter and vocalist.');

-- Jamie McDell (well_known)
UPDATE public.musicians
SET bio_short = 'Jamie McDell, born in Auckland in 1992, is a singer-songwriter from a musical family who spent part of her childhood living aboard a yacht in the Mediterranean with her father, sailing champion Terry McDell. She built a following through YouTube and was discovered at 16 by EMI after sending in a demo of acoustic originals. Her 2012 debut single "You''ll Never Take That Away" went gold, and her debut album Six Strings and a Sailboat, also gold, followed that November. Later albums include Ask Me Anything (2015) and Extraordinary Girl (2018), recorded in Nashville with guests including Kasey Chambers and Tami Neilson.'
WHERE slug = 'jamie-mcdell' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Auckland, Jamie McDell stepped onto the alt-country stage in 2012 as a singer-songwriter. Weaving together alt-country and country-pop, Jamie McDell drew wide attention with tracks such as "You''ll Never Take That Away".');

-- John McGough (moderate)
UPDATE public.musicians
SET bio_short = 'Born in 1966, John McGough is a trumpeter and entertainer from Auckland who started playing at the age of nine. In 1987, at the opening ceremony of the first Rugby World Cup, held at Eden Park, he appeared as a soloist alongside the Continental Airlines Auckland Brass, and he closed the broadcast with "Now Is the Hour" in front of an estimated television audience of 300 million.'
WHERE slug = 'john-mcgough' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Representing Auckland, John McGough contributes to Aotearoa New Zealand''s music landscape as a DJ and producer.');

-- Bret McKenzie (iconic)
UPDATE public.musicians
SET bio_short = 'Wellington-born Bret McKenzie (1976) works as a musician, comedian, actor and film music supervisor, and is most widely known as half of the comic musical duo Flight of the Conchords alongside Jemaine Clement. As a Wellington College student he took out the regional Smokefree Rockquest heats with The Blue Samanthas, a jazz and funk outfit, and he later crossed paths with Clement during his studies at Victoria University. With the Conchords he has released several recordings, among them The Distant Future, which received the Grammy for Best Comedy Album, and he starred in their HBO series. From the 2010s he turned to writing and overseeing film music, handling the soundtracks for The Muppets (2011), for which "Man or Muppet" won him the Academy Award for Best Original Song, and Muppets Most Wanted (2014). He has also played with The Black Seeds and the Wellington International Ukulele Orchestra, put out his first solo record, Songs Without Jokes, in 2022, and appeared as an elf in Peter Jackson''s Lord of the Rings and Hobbit films.'
WHERE slug = 'bret-mckenzie' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Wellington in the 1990s, Bret McKenzie built a signature sound in comedy as a songwriter and vocalist. Weaving together comedy and folk, Bret McKenzie drew wide attention with tracks such as "Man or Muppet". Releases through Sub Pop helped carry Bret McKenzie''s work to wider audiences. Celebrated both locally and overseas, Bret McKenzie remains a defining name in modern New Zealand music.');

-- Ryan McPhun and the Ruby Suns (lesser_known)
UPDATE public.musicians
SET bio_short = 'The Ruby Suns are an indie pop group formed in Auckland in 2004 by Californian musician Ryan McPhun, who had previously played with The Brunettes and The Tokey Tones. Signed to Lil'' Chief Records and Memphis Industries, they toured Europe in 2007 and supported The Shins in Australia, and later signed with Sub Pop for America. Their second album, Sea Lion, came out in 2008.'
WHERE slug = 'ryan-mcphun-and-the-ruby-suns' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Auckland, indie pop band Ryan McPhun and the Ruby Suns first began releasing music in 2003.');

-- Merekotia Amohau (lesser_known)
UPDATE public.musicians
SET bio_short = 'Merekotia Amohau (1898–1978), born in Ohinemutu, Rotorua, was a Māori singer, entertainer and composer, the youngest child of Te Arawa leader Hēnare Mete Amohau. Guided early on by F. A. Bennett, she appeared in his Māori Opera Company''s Hinemoa in 1915 and took the lead in the comic opera Mārama in 1920 to great success.'
WHERE slug = 'merekotia-amohau' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Representing Aotearoa New Zealand, Merekotia Amohau contributes to Aotearoa New Zealand''s music landscape as a composer.');

-- Max Merritt (well_known)
UPDATE public.musicians
SET bio_short = 'Max Merritt (1941–2020) was a Christchurch singer, songwriter and guitarist renowned for soul and R&B. He started guitar lessons at 12 and formed his first band after leaving school at 15. Leading Max Merritt & the Meteors, he rose to prominence in New Zealand from 1958 before moving to Sydney in December 1964. His best-known hits were "Hey, Western Union Man" (1969) and "Slippin'' Away" (1975), which reached number two in Australia, and he is regarded as a pioneer of rock in Australasia. A 2007 Concert for Max supported him after he was diagnosed with a rare illness, and he entered the ARIA Hall of Fame in 2008 and the New Zealand Music Hall of Fame in 2020.'
WHERE slug = 'max-merritt' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Christchurch, Canterbury, Max Merritt stepped onto the soul stage in 1956 as a singer-songwriter. Weaving together soul and R&B, Max Merritt drew wide attention with tracks such as "Slippin'' Away". Career milestones along the way include induction into the New Zealand Music Hall of Fame and chart-topping releases.');

-- Bruno Merz (lesser_known)
UPDATE public.musicians
SET bio_short = 'Bruno Merz is a folk singer-songwriter who was raised in New Zealand by Dutch parents and is now based in Peterborough, Canada. At around 20 he moved to France and then on to Amsterdam, recording his first album, Through Darkness into Day, there. His song "For You Now" featured in the film Life as We Know It, and in 2014 he came back to New Zealand to record the album Highways.'
WHERE slug = 'bruno-merz' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Waikato in the 2000s, Bruno Merz built a signature sound in acoustic as a singer-songwriter.');

-- Midnight Youth (moderate)
UPDATE public.musicians
SET bio_short = 'Midnight Youth were a rock band from Auckland, formed in 2006 by students at Rangitoto College, with Jeremy Redmore and Nick Campbell completing the line-up. In 2007 they opened for Incubus, OK Go and INXS, and they released their debut album, The Brave Don''t Run, in 2009, touring Australasia, America and Asia. Their second album, World Comes Calling, followed in 2011, and they played their final show in March 2013.'
WHERE slug = 'midnight-youth' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Auckland in the 2000s, Midnight Youth built a signature sound in rock as a band. Key recordings in Midnight Youth''s discography include World Comes Calling.');

-- The Midnights (lesser_known)
UPDATE public.musicians
SET bio_short = 'The Midnights were a reggae band from Auckland''s Grey Lynn formed in 2002 by singer and guitarist Leo Horgan with Chris Varnham, Tobias Wright and Berin Hunter. Unusual among local reggae groups for their rocksteady and roots influences, they released the EP Hot Country (2005) and their only album, Outside, in December 2010.'
WHERE slug = 'the-midnights' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Auckland in the 2000s, The Midnights built a signature sound in reggae as a band.');

-- Mild Orange (moderate)
UPDATE public.musicians
SET bio_short = 'Mild Orange are a dream pop band formed in Dunedin in 2016 by four friends who met while studying at the University of Otago: Josh Mehrtens, Josh Reid, Tom Kelk and Jack Ferguson. They have released four albums, beginning with the independently released debut Foreplay in April 2018, which was well received by critics, followed by a self-titled second album in 2020 and Looking For Space in 2022. Their single "Some Feeling" has attracted more than 27 million views on YouTube, and the album The//Glow came out in August 2025.'
WHERE slug = 'mild-orange' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Dunedin, Otago in the 2010s, Mild Orange built a signature sound in dream pop as a band. Weaving together dream pop and indie rock, Mild Orange drew wide attention with tracks such as "Some Feeling".');

-- Minuit (moderate)
UPDATE public.musicians
SET bio_short = 'Minuit were an electronic band from Nelson featuring singer Ruth Carr, with Paul Dodge and Ryan Beehre playing machines. They started out as a guitar band with Carr on drums, until Beehre bought a sampler that turned their sound electronic and moved Carr out front as vocalist. They released four EPs themselves between 1998 and 2002. Their breakthrough came in 2002, after the television show Queer Nation used their single "Species II" in its opening titles. They then signed with Tardus and put out their debut album The 88 in 2003, which was certified gold.'
WHERE slug = 'minuit' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Nelson, electronic band Minuit first began releasing music in 1998. Recording alongside imprints such as Tardus and Dollhouse, Minuit carved out a lasting local following.');

-- The Mint Chicks (moderate)
UPDATE public.musicians
SET bio_short = 'The Mint Chicks were a noise rock and art punk band from Auckland, formed in 2001 by high school friends whose early gigs were punk house parties and low-key shows until Flying Nun signed them. On that label they put out two EPs and a trio of studio albums: Fuck the Golden Youth in 2005, then Crazy? Yes! Dumb? No! a year later, and Screens in 2009. In 2007 the band moved to Portland, Oregon. With tongue in cheek, they called their sound troublegum. The Nielson brothers, Ruban and Kody, were at the centre of the band and handled production and recording for most of the catalogue.'
WHERE slug = 'the-mint-chicks' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Auckland in the 2000s, The Mint Chicks built a signature sound in pop punk as a band. Recording alongside imprints such as Flying Nun Records and Warner Music Group, The Mint Chicks carved out a lasting local following.');

-- Mi-Sex (well_known)
UPDATE public.musicians
SET bio_short = 'Mi-Sex were a New Zealand new wave band active from 1978 to 1986, formed by former members of Fragments of Time and led by singer Steve Gilpin, a former New Faces talent quest winner, with guitarist Kevin Stanton, keyboardist Murray Burns and bassist Don Martin. Their name was adapted from the Ultravox track "My Sex". "Computer Games" topped the Australian chart in 1979, and "People" followed in 1980. Both early albums reached the New Zealand top ten, with Space Race at number one. Known for polished production and energetic live shows, they have periodically reformed, including in 2011 with Steve Balbi on vocals. Gilpin died in 1992 after a car accident.'
WHERE slug = 'mi-sex' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Wellington in the 1970s, Mi-Sex built a signature sound in new wave as a band. Standout entries in the catalogue include the album Graffiti Crimes and the track "Computer Games". Critical and commercial highlights encompass chart-topping releases.');

-- Misfits of Science (lesser_known)
UPDATE public.musicians
SET bio_short = 'Misfits of Science are a hip hop duo of South African-born Yudhi Moodley, known as Ruckus Garvey, and Stephen McQuinn, formed in 2000 after they met in a clothing store. With NZ On Air funding, they signed to Hoof and released "Fools Love", which spent four weeks at number one in 2004 and went multi-platinum.'
WHERE slug = 'misfits-of-science' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Aotearoa New Zealand in the 2000s, Misfits of Science built a signature sound in rap as a band.');

-- Moana and the Moahunters (well_known)
UPDATE public.musicians
SET bio_short = 'Moana and the Moahunters were a group that singer Moana Maniapoto formed in 1989 together with Teremoana Rapley and Mina Ripia. In 1991 "Black Pearl" climbed to number two, while "AEIOU (Akona Te Reo)" blended rap with traditional Māori song to urge young Māori to learn te reo. The trio helped pioneer a distinctly Māori style of popular music, often drawing on haka, and in 2019 their debut album Tahi received an Independent Music NZ Classic Record award. They retired from performing after appearing at the 1998 Vancouver Folk Festival.'
WHERE slug = 'moana-and-the-moahunters' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Out of Aotearoa New Zealand, pop songwriter and vocalist Moana and the Moahunters has shaped a distinct corner of the local scene. Working in pop, Moana and the Moahunters earned a dedicated audience across Aotearoa. Critical and commercial highlights encompass induction into the New Zealand Music Hall of Fame.');

-- Connan Mockasin (well_known)
UPDATE public.musicians
SET bio_short = 'Connan Mockasin, born Connan Hosford in Napier in 1983, is a psychedelic pop singer, composer and producer raised in Te Awanga, whose nickname came from childhood shoes he made from sheepskin and old motorbike tyres. After moving to Wellington at 20 he formed Connan and The Mockasins in 2006 and relocated to Britain, where record labels pursued him. His debut solo album Forever Dolphin Love (2011) was acclaimed, particularly in Europe, and Caramel followed in 2013. Later releases include Jassbusters (2018) and its sequel Jassbusters Two (2021), and he has scored his own films and worked with artists such as Liam Finn, Dev Hynes and MGMT.'
WHERE slug = 'connan-mockasin' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Hawke''s Bay, psychedelic pop singer-songwriter Connan Mockasin first began releasing music in 2003. Moving across psychedelic pop and neo-psychedelia, Connan Mockasin anchored their catalogue with releases including Caramel. Releases through Phantasy Sound and Because Music helped carry Connan Mockasin''s work to wider audiences.');

-- The Mockers (moderate)
UPDATE public.musicians
SET bio_short = 'The Mockers were a pop band from Wellington, formed in 1979 by singer Andrew Fagan, mostly with classmates from Rongotai College; Fagan was the only member present throughout the band''s history. Drawing on British punk and new wave, and built around Fagan''s flamboyant stage presence, they are best known for "Forever Tuesday Morning" and "One Black Friday". The band split in 1988 and Fagan began a solo career, and they have reunited from time to time for concert tours, most recently in 2024.'
WHERE slug = 'the-mockers' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Wellington, pop band The Mockers first began releasing music in 1979. Listeners know The Mockers for standout singles such as "One Black Friday".');

-- Monte Video and the Cassettes (lesser_known)
UPDATE public.musicians
SET bio_short = 'Monte Video and the Cassettes was a New Zealand act built around Murray Grindlay, formerly of the 1960s band The Underdogs, who wrote and performed their hit single "Shoop Shoop Diddy Wop Cumma Cumma Wang Dang". Grindlay is also well known for writing and voicing advertising jingles, most notably the train robbery advertisement for Crunchie, which became a familiar part of New Zealand television.'
WHERE slug = 'monte-video-and-the-cassettes' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Representing Aotearoa New Zealand, Monte Video and the Cassettes contributes to Aotearoa New Zealand''s music landscape as a band.');

-- Roy Montgomery (moderate)
UPDATE public.musicians
SET bio_short = 'Roy Montgomery (born 1959) is a guitarist, composer and academic from Christchurch who now heads environmental management at Lincoln University. Since the late 1970s he has played in several bands, among them The Pin Group, Dadamah and Dissolve, as well as Hash Jar Tempo. His largely instrumental solo records, issued by labels such as Kranky and Drunken Fish, draw on post-rock, lo-fi and folk, layering chiming, echoing guitar into atmospheric, cinematic soundscapes. He has collaborated with Flying Saucer Attack and Grouper.'
WHERE slug = 'roy-montgomery' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Christchurch, Canterbury in the 1980s, Roy Montgomery built a signature sound in neo-psychedelia as a composer. Recording alongside imprints such as Drunken Fish and Kranky, Roy Montgomery carved out a lasting local following.');

-- Willy Moon (well_known)
UPDATE public.musicians
SET bio_short = 'Willy Moon, born William Sinclair in Wellington in 1989, is a singer, songwriter and producer known for his retro-styled 2012 single "Yeah Yeah", which featured in an Apple iPod advertisement and reached number 26 in Britain. He left school at 16 and New Zealand at 18, living in Berlin and London before settling in New York in 2014. After posting "I Wanna Be Your Man" on Myspace in 2010 he signed with Island Records, and his odd mix of 1950s rock and roll and hip hop production earned him spots as a one to watch in The Guardian and Q. In 2015 he and his wife Natalia Kills were dismissed as judges on The X Factor New Zealand.'
WHERE slug = 'willy-moon' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Wellington, alternative songwriter and vocalist Willy Moon first began releasing music in 2010. Weaving together alternative and indie pop, Willy Moon drew wide attention with tracks such as "Yeah Yeah". Releases through Island Records and Luv Luv Luv Records helped carry Willy Moon''s work to wider audiences.');

-- Moorhouse (moderate)
UPDATE public.musicians
SET bio_short = 'Moorhouse were a boy band from Christchurch, formed in mid-2012 by Jason Aileone, Brock Ashby, Rory McKenna and Rameka Uitime-Paraki, and made a quintet by the arrival of Marley Sola Wilcox-Nanai. They appeared on the first New Zealand series of The X Factor in the Groups category, mentored by Melanie Blatt, and were the tenth contestant eliminated. Their debut single "Mama Said", released in August 2013, reached number eight, and in February 2015 the band announced that it had split up.'
WHERE slug = 'moorhouse' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Christchurch, Canterbury in the 2010s, Moorhouse built a signature sound in pop as a band. Weaving together pop and R&B, Moorhouse drew wide attention with tracks such as "Mama Said".');

-- Jenny Morris (well_known)
UPDATE public.musicians
SET bio_short = 'Jenny Morris (born 1956 in Hamilton) is a New Zealand-Australian singer-songwriter who first tasted success with the New Zealand band The Crocodiles, whose song "Tears" reached the top 20. After moving to Sydney in 1981 she worked as a backing singer and formed the trio QED, then contributed vocals to the INXS album The Swing (1984) and duetted with Michael Hutchence on "Jackson". As a solo artist she reached the Australian top five with the albums Shiver (1989) and Honeychild (1991), while "She Has to Be Loved" and, later, "Break in the Weather" were top five singles. She was named Best Female Artist at the ARIA Awards in both 1987 and 1988, took Australian citizenship in 2003, received the Medal of the Order of Australia in 2010 and later chaired the APRA board.'
WHERE slug = 'jenny-morris' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Hamilton, Waikato, Jenny Morris stepped onto the pop stage in 1976 as a singer-songwriter. Standout entries in the catalogue include the album The Swing and the track "Tears". Critical and commercial highlights encompass induction into the New Zealand Music Hall of Fame and Aotearoa Music Awards honours.');

-- Sir Howard Morrison (well_known)
UPDATE public.musicians
SET bio_short = 'Sir Howard Morrison (1935–2009), of Te Arawa, Irish and Scottish descent, was a Rotorua entertainer who from the 1960s became one of the most loved television and concert performers in New Zealand, helping bring Māori culture into the mainstream. The son of a Māori All Black, he put together vocal groups for rugby club socials, and a win in a 1956 talent quest set him on a musical career. With Gerry Merito he formed the Howard Morrison Quartet, whose 1960 parody "My Old Man''s an All Black" mocked South Africa''s exclusion of Māori players from the All Blacks tour and sold around 60,000 copies. Once the quartet broke up in 1965 he developed a solo career, and after a Royal Command Performance in 1981 his rendition of "How Great Thou Art" became closely linked with him. He was known for championing Māori youth.'
WHERE slug = 'sir-howard-morrison' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Representing Rotorua, Bay of Plenty, Sir Howard Morrison contributes to Aotearoa New Zealand''s music landscape as a musician.');

-- Mother Goose (moderate)
UPDATE public.musicians
SET bio_short = 'Mother Goose were a rock band from Dunedin, formed in 1975, whose novelty song "Baked Beans" became a substantial hit, although rock audiences did not fully embrace their later material. After a successful concert in Albert Park, Auckland, they moved to Australia in late 1976, playing in Brisbane and on the Gold Coast. They were managed by Garry Spry and signed with Mushroom Records, releasing the album Stuffed in 1977, and bands such as Cold Chisel, Men at Work and Midnight Oil began by opening for them.'
WHERE slug = 'mother-goose' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Dunedin, Otago, Mother Goose stepped onto the rock stage in 1975 as a band. Listeners know Mother Goose for standout singles such as "Baked Beans".');

-- Motocade (lesser_known)
UPDATE public.musicians
SET bio_short = 'Motocade are an Auckland rock band formed in 2003 by singer and guitarist Eden Mulholland, his brother Will on drums, Scott Sutherland and Geordie McCallum. Their videos for "My Friends" and "Soap Opera" received heavy rotation on C4, and the EP Into the Fall reached number nine on the independent chart in 2007. "Holy Moly" (2010) became a theme for Hamish & Andy specials.'
WHERE slug = 'motocade' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Auckland, rock band Motocade first began releasing music in 2003.');

-- Mt Eden (moderate)
UPDATE public.musicians
SET bio_short = 'Mt Eden is the electronic project of Auckland musician Jesse Cooper, who was formerly known as Mt Eden Dubstep. He first made hip hop mixtapes under the name Jay Fresh at weekends, often with friends including Harley Rayner, son of former Split Enz keyboardist Eddie Rayner, and in 2008 he decided to make dubstep. He became popular when his 2009 track "Sierra Leone", a remix of Freshlyground''s "I''d Like", went viral on YouTube, and he has also released remixes of Delerium''s "Silence".'
WHERE slug = 'mt-eden' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Auckland, Mt Eden stepped onto the dubstep stage in 2008 as a musician. Weaving together dubstep and EDM, Mt Eden drew wide attention with tracks such as "Sierra Leone".');

-- Mumsdollar (lesser_known)
UPDATE public.musicians
SET bio_short = 'Mumsdollar were a New Zealand rock band formed in 1998 to enter a youth band competition, with singer Ben Claxton, guitarists Dave Barr and Pete Wood, bassist Steve Wood and drummer Tim Beale. They took their name from the single dollar of his mother''s that Claxton had to put in the offering at a Hillsong conference. They became one of the bigger bands on the local scene and released the album A Beautiful Life in Japan.'
WHERE slug = 'mumsdollar' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Auckland in the 1990s, Mumsdollar built a signature sound in alternative as a band.');

-- Muroki (moderate)
UPDATE public.musicians
SET bio_short = 'Muroki, born Muroki Mbote Wa Githinji in 2001, is a soul-pop musician of Kenyan and New Zealand heritage who grew up in Raglan. Together with Lennox Reynolds he formed the group Cloak Bay, which in 2017 released the EP Digi Town and the Boogie Boys, and he played bass in the band Masaya. His solo debut "For Better or Worse" (2019) was championed by Benee, and in 2021 "Wavy" became a New Zealand hit.'
WHERE slug = 'muroki' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Aotearoa New Zealand in the 2010s, Muroki built a signature sound in reggae as a songwriter and vocalist. Weaving together reggae and pop, Muroki drew wide attention with tracks such as "Wavy".');

-- Michael Murphy (moderate)
UPDATE public.musicians
SET bio_short = 'Michael Murphy (born 1986) is a singer from Taupō who finished as runner-up to Ben Lummis on New Zealand Idol in 2004. He signed with BMG, and his first single entered the chart at number one while his debut album, No Place to Land, went gold. In 2006 he joined former bandmates from Deadset in the group 5star Fallout, and he now sings with the rock band Written By Wolves.'
WHERE slug = 'michael-murphy' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Taupō, Waikato, Michael Murphy stepped onto the pop rock stage in 2004 as a vocalist. Moving across pop rock and cinematic rock, Michael Murphy anchored their catalogue with releases including No Place to Land.');

-- Warwick Murray (moderate)
UPDATE public.musicians
SET bio_short = 'Warwick Murray (born 1972 in Birmingham) is a British New Zealand geographer, singer-songwriter and multi-instrumentalist who grew up in Hereford, England. After a degree at Birmingham, he taught in the South Pacific and at Brunel University, before moving to Victoria University of Wellington in 2001. There he became a professor specialising in human geography and development studies in 2010. He retired in 2023 and now teaches that subject at Durham University in England. Musically, he records under his own name and has played with the Fabulous Murray Brothers and Funky Jandal.'
WHERE slug = 'warwick-murray' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Representing Aotearoa New Zealand, Warwick Murray contributes to Aotearoa New Zealand''s music landscape as a singer-songwriter.');

-- The Mutton Birds (moderate)
UPDATE public.musicians
SET bio_short = 'The Mutton Birds were an Auckland rock band formed in 1991 by singer and bassist Don McGlashan, guitarist David Long and drummer Ross Burge, with Alan Gregg joining in 1992. Four albums reached the top ten, including Salty (1994) and Envy of Angels (1996), and "The Heater" gave them a number one hit in 1994. Based in England from 1996 to 2000, they disbanded in 2002 after returning home.'
WHERE slug = 'the-mutton-birds' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Auckland in the 1990s, The Mutton Birds built a signature sound in rock as a band. Standout entries in the catalogue include the album Salty and the track "The Heater".');

-- MOKOTRON (lesser_known)
UPDATE public.musicians
SET bio_short = 'Mokotron, whose real name is Tiopira McDowell, is an electronic musician from Auckland of Ngāti Hine descent. His home-recorded music is described as "Māori bass", blending drum and bass and dubstep beats with taonga pūoro, the traditional instruments such as wooden flutes, alongside vocals chanted in te reo Māori. He returned to making music in 2020, and Rolling Stone ranked his debut album WAEREA as New Zealand''s second-best album of 2024; it also won the Taite Music Prize in 2025.'
WHERE slug = 'mokotron' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Associated with Aotearoa New Zealand, MOKOTRON works in the electronic tradition as a musician.');

-- The Naked and Famous (well_known)
UPDATE public.musicians
SET bio_short = 'The Naked and Famous are an indie electronic band from Auckland. Alisa Xayalith and Thom Powers formed them in 2007; the pair studied together at the Music and Audio Institute of New Zealand and recorded early EPs that came out on Round Trip Mars. The band now revolves around Xayalith, who sings and plays keyboards, and Powers on vocals and guitar, and since 2012 they have been based in Los Angeles. Their albums are Passive Me, Aggressive You (2010), followed by In Rolling Waves (2013), then Simple Forms (2016) and Recover (2020).'
WHERE slug = 'the-naked-and-famous' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Auckland, The Naked and Famous stepped onto the indie electronic stage in 2007 as a band. Moving across indie electronic and post-punk revival, The Naked and Famous anchored their catalogue with releases including Passive Me, Aggressive You. Releases through Somewhat Damaged and Fiction Records helped carry The Naked and Famous''s work to wider audiences.');

-- The Narcs (lesser_known)
UPDATE public.musicians
SET bio_short = 'The Narcs are a band from Christchurch, formed in 1980 by Tony Waine on bass, Bob Ogilvie on drums and Garth Sinclair on guitar; Sinclair was later replaced by Andrew Dickson. Signed to CBS, they wrote much of their debut album, Great Divide, during a retreat at a commune, and the single "Heart and Soul" reached number four on the chart.'
WHERE slug = 'the-narcs' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Tracing roots to Christchurch, Canterbury, band The Narcs first came to notice in 1980.');

-- Nash Chase (moderate)
UPDATE public.musicians
SET bio_short = 'Nash Chase, a former pop singer from Taihape, came from a family of at least 18 children, and in the early 1970s he made records for the Ode label and for His Master''s Voice. In 1970 he was one of 15 finalists picked from more than a thousand entries for the talent show New Faces. He is remembered for songs including "What Greater Love" and "Anderson and Wise", as well as "Today I Killed a Man I Didn''t Know".'
WHERE slug = 'nash-chase' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Associated with Taihape, Manawatū-Whanganui, Nash Chase works in the pop tradition as a vocalist. Recording alongside imprints such as Ode Records and His Master''s Voice, Nash Chase carved out a lasting local following.');

-- Oscar Natzka (lesser_known)
UPDATE public.musicians
SET bio_short = 'Oscar Natzka (1912–1951) was a New Zealand bass singer born at Wharepūhunga in the Waikato, trained by his mother, a singer. As a teenager he was apprenticed to a blacksmith in Auckland. He went on to an international operatic career before his early death.'
WHERE slug = 'oscar-natzka' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Representing Aotearoa New Zealand, Oscar Natzka contributes to Aotearoa New Zealand''s music landscape as a vocalist.');

-- Tami Neilson (well_known)
UPDATE public.musicians
SET bio_short = 'Tami Neilson is a country and soul singer born in Canada and now based in New Zealand, who grew up performing across North America with her family''s band, The Neilsons. She co-writes much of her material with her brother Jay, who produced her early albums Red Dirt Angel (2008) and the Kitchen Table Sessions, and the two siblings composed the score for the second season of the television series The Brokenwood Mysteries. The Guardian listed Dynamite! (2014) among the best country albums of its year, and Don''t Be Afraid (2015) peaked at number three. She has won Best Country Album at the New Zealand Music Awards four times, shared the 2014 APRA Silver Scroll, and in 2020 received APRA''s Best Country Song award for "Hey, Bus Driver".'
WHERE slug = 'tami-neilson' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Aotearoa New Zealand, Tami Neilson stepped onto the country rock stage in 2008 as a songwriter and vocalist. Working between country rock and rockabilly, Tami Neilson earned a dedicated audience across Aotearoa. Career milestones along the way include APRA Silver Scroll recognition and Aotearoa Music Awards honours.');

-- Nesian Mystik (moderate)
UPDATE public.musicians
SET bio_short = 'Nesian Mystik were a hip hop and R&B group from Auckland, formed in 1999 in the music room of Western Springs College and bringing together members of Cook Islands, Tongan, Samoan and Māori heritage. The group was originally called Tropical Penguins for a school talent competition. They scored a record number of top ten singles, opened for international acts including Robbie Williams and Missy Elliott as well as Shaggy and the Black Eyed Peas, and released four commercially successful albums before officially disbanding in 2011.'
WHERE slug = 'nesian-mystik' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Auckland in the 1990s, Nesian Mystik built a signature sound in hip hop as a band. Recording alongside imprints such as Bounce Records and Arch Dynasty Records, Nesian Mystik carved out a lasting local following.');

-- Netherworld Dancing Toys (lesser_known)
UPDATE public.musicians
SET bio_short = 'Netherworld Dancing Toys were a Dunedin band formed at the University of Otago in 1982, named after a line in a Roxy Music song. With a brass section and singers including Annie Crummer, they were known for "For Today", which reached number three in 1985.'
WHERE slug = 'netherworld-dancing-toys' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Tracing roots to Dunedin, Otago, band Netherworld Dancing Toys first came to notice in 1982.');

-- Ngaire (lesser_known)
UPDATE public.musicians
SET bio_short = 'Ngaire, born Ngaire Fuata in England and raised in Whakatāne, is a singer of Rotuman and Dutch descent and later a TVNZ television producer. She is best known for her version of "To Sir, with Love", which spent five weeks at number one in 1990, and released a self-titled debut album in 1991.'
WHERE slug = 'ngaire' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Representing Aotearoa New Zealand, Ngaire brings a pop voice to Aotearoa music as a producer.');

-- Mike Nock (moderate)
UPDATE public.musicians
SET bio_short = 'Mike Nock (born 1940 in Christchurch) is a jazz pianist who grew up in Ngāruawāhia and was already performing in Australia by the age of 18. He studied at Berklee and played with Yusef Lateef, and in 1965 he joined Art Blakey''s Jazz Messengers, taking over from Keith Jarrett. He led the fusion band The Fourth Way, worked as a studio musician in New York, and later settled in Australia.'
WHERE slug = 'mike-nock' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Out of Christchurch, Canterbury, jazz composer Mike Nock has shaped a distinct corner of the local scene. Working in jazz, Mike Nock earned a dedicated audience across Aotearoa.');

-- Nocturnal Projections (lesser_known)
UPDATE public.musicians
SET bio_short = 'Nocturnal Projections were a post-punk band from Stratford in Taranaki who recorded between 1981 and 1983, with brothers Peter and Graeme Jefferies, bassist Brett Jones and drummer Gordon Rutherford. They were often compared with Joy Division because of their moody, bass-driven sound, and the brothers went on to form their next band, This Kind of Punishment.'
WHERE slug = 'nocturnal-projections' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Stratford, Taranaki, Nocturnal Projections stepped onto the post-punk stage in 1981 as a band.');

-- OMC (well_known)
UPDATE public.musicians
SET bio_short = 'OMC, short for Otara Millionaires Club, was an Auckland group started in 1992 by Phil Fuemana, with his brother Pauly Fuemana on vocals; the name was an ironic reference to Ōtara being one of Auckland''s poorest suburbs. Once the group had split, Pauly joined forces with producer Alan Jansson in 1994 and shortened the name to OMC. Released late in 1995, "How Bizarre" spent three weeks at number one in New Zealand and five in Australia, reached number five in Britain and topped charts across Europe. In 1997 it went to the top of Billboard''s Mainstream Top 40 chart, making OMC the first New Zealand act to reach number one on any Billboard chart. Later singles included "Land of Plenty" and "Right On", and APRA has listed "How Bizarre" among the greatest songs New Zealand has produced.'
WHERE slug = 'omc' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Auckland in the 1990s, OMC built a signature sound in pop-rap as a duo. Weaving together pop-rap and acoustic rock, OMC drew wide attention with tracks such as "How Bizarre". Releases through Huh! and PolyGram helped carry OMC''s work to wider audiences.');

-- Sharon O'Neill (moderate)
UPDATE public.musicians
SET bio_short = 'Sharon O''Neill (born 1952) is a singer-songwriter and pianist from Nelson who taught herself guitar by ear and began composing early by setting her own poetry to chords. She recorded with Robin Winch and Nancy Richman under the name Suitewater, and with Nancy reached the finals of the 1970 Mobil Song Quest. In 1972 another of her songs took her to the finals of the talent show New Faces. In 1983 she had an Australasian hit with "Maxine", which reached number 16 in both New Zealand and Australia.'
WHERE slug = 'sharon-oneill' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Nelson, Sharon O''Neill stepped onto the rock stage in 1970 as a singer-songwriter. Weaving together rock and pop, Sharon O''Neill drew wide attention with tracks such as "Maxine".');

-- Simon O'Neill (well_known)
UPDATE public.musicians
SET bio_short = 'Simon O''Neill, born in Ashburton in 1971, is an operatic tenor internationally recognised for the heroic tenor roles of Wagner. He began on piano at seven and played in brass bands, including the St Kilda Brass Band, New Zealand A Grade champions in 1992, and sang in the national secondary students'' and youth choirs. He studied music at Otago and Victoria universities and made his operatic debut in 1995 as Turiddu in Cavalleria rusticana, later earning a master''s degree at the Manhattan School of Music on a Fulbright scholarship. He has sung at the Metropolitan Opera, Covent Garden, La Scala, Vienna and Bayreuth, and his image appeared on a New Zealand postage stamp in 1998.'
WHERE slug = 'simon-oneill' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Out of Ashburton, Canterbury, opera operatic tenor Simon O''Neill has shaped a distinct corner of the local scene. Working in opera, Simon O''Neill earned a dedicated audience across Aotearoa.');

-- Openside (well_known)
UPDATE public.musicians
SET bio_short = 'Openside were an indie pop band from Auckland who began in 2013 under the name Maybe Rave, with Jen Newton, PJ Shepherd, Harry Carter and George Powell posting covers such as Lorde''s "Royals" online. In 2014 Possum Plows took over from Newton as singer, and the following year the band adopted the Openside name, inspired by a Quidditch position in the Harry Potter books. After signing with Warner Music NZ they released their first EP, Push Back (2016), which reached number two on the New Zealand albums chart. When Plows departed in 2020 the band became Cellarr, and it has since put out two EPs.'
WHERE slug = 'openside' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Auckland, Openside stepped onto the indie pop stage in 2012 as a band. Key recordings in Openside''s discography include Push Back. Releases through Warner Music NZ helped carry Openside''s work to wider audiences.');

-- Opensouls (lesser_known)
UPDATE public.musicians
SET bio_short = 'Opensouls were a New Zealand band formed in 2001, led by singers Bjorn Petersen and Tyra Hammond and featuring a horn section and turntables. Their acclaimed debut album Kaleidoscope drew on soul, reggae and jazz, while Standing in the Rain evoked the R&B of the early 1960s. Kaleidoscope was nominated for Best Urban/Hip Hop Album in 2006, and the band split up in 2011.'
WHERE slug = 'opensouls' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Aotearoa New Zealand, reggae band Opensouls first began releasing music in 2001.');

-- Opshop (moderate)
UPDATE public.musicians
SET bio_short = 'Opshop are a rock band from Auckland, formed in 2002 and originally called GST, led by singer and songwriter Jason Kerrison. Their albums include You Are Here (2004), Second Hand Planet (2007) and Until the End of Time (2010), which entered the chart at number one. Their song "One Day" won the APRA Silver Scroll in 2008, and Kerrison later won the first season of The Masked Singer NZ.'
WHERE slug = 'opshop' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Auckland in the 2000s, Opshop built a signature sound in alternative rock as a band. Key recordings in Opshop''s discography include You Are Here and Second Hand Planet.');

-- Emma Paki (lesser_known)
UPDATE public.musicians
SET bio_short = 'Emma Paki (born 1968) is a singer-songwriter. Her first single, "System Virtue", produced by Jaz Coleman, won the best songwriter award at the 1993 New Zealand Music Awards, while its video was named best video. Her song "Greenstone" reached the top ten, and her first album, Oxygen of Love, came out in 1996 and was certified gold.'
WHERE slug = 'emma-paki' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Representing Whakatāne, Bay of Plenty, Emma Paki contributes to Aotearoa New Zealand''s music landscape as a singer-songwriter.');

-- Parachute Band (moderate)
UPDATE public.musicians
SET bio_short = 'Parachute Band were a Christian worship group from Auckland, formed out of the organisation Parachute Music in 1995 to lead the worship at the Parachute Festival. They recorded contemporary worship songs written in New Zealand and performed them at home and overseas. The original line-up was led by Wayne and Libby Huirua together with Chris de Jong; it made seven studio albums, toured widely across the United States and won several Best Gospel/Christian Album awards, as well as the International Achievement award from the Gospel Music Association. In 2006 the founding members stepped back and a new generation took over.'
WHERE slug = 'parachute-band' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Auckland, worship band Parachute Band first began releasing music in 1995. Recording alongside imprints such as Parachute and Integrity, Parachute Band carved out a lasting local following.');

-- Rosy Parlane (moderate)
UPDATE public.musicians
SET bio_short = 'Rosy Parlane is the recording name of Paul Douglas, an electronic musician from Auckland who co-founded the avant-garde trio Thela in 1992. Thela released two LPs before disbanding four years later, after which Parlane moved to Melbourne and began making solo recordings of abstract electronic soundscapes. With fellow former Thela member Dion Workman he was part of the duo Parmentier, and in 1998 the pair founded the label Sigma Editions. He has also played in projects including Empirical, Plains and Codhaven.'
WHERE slug = 'rosy-parlane' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Representing Auckland, Rosy Parlane brings an electronic voice to Aotearoa music as a composer. Recording alongside imprints such as Touch Music, Rosy Parlane carved out a lasting local following.');

-- Parmentier (lesser_known)
UPDATE public.musicians
SET bio_short = 'Parmentier were a short-lived electronic duo of New Zealand musicians based in Australia. Rosy Parlane and Dion Workman, both former members of the Auckland trio Thela, founded it in 1996. After touring, they released two albums in 1998, and the pair also founded the record label Sigma Editions.'
WHERE slug = 'parmentier' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Aotearoa New Zealand, Parmentier stepped onto the electronic stage in 1996 as a band.');

-- Pātea Māori Club (well_known)
UPDATE public.musicians
SET bio_short = 'Pātea Māori Club is a cultural performance group started in 1967 in the South Taranaki town of Pātea by members of Pariroa Pā, and later known as the Pātea Methodist Māori Club. The group travelled the country performing kapa haka and took part in the Polynesian Festival from its inaugural year, 1972. In 1983, together with producer Dalvanius Prime and lyricist Ngoi Pēwhairangi, they began recording pop and hip hop in the Māori language, and their debut single, "Poi E", went to number one in New Zealand in 1984. More singles followed, such as "Aku Raukura", along with tours of Britain in 1984 and 1985, and the album Poi E was released in 1987. The song enjoyed a revival after appearing in Taika Waititi''s 2010 film Boy, and the 2016 documentary Poi E: The Story of Our Song traced its history.'
WHERE slug = 'patea-maori-club' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Taranaki, Pātea Māori Club stepped onto the Māori stage in 1967 as a band. Weaving together Māori and pop, Pātea Māori Club drew wide attention with tracks such as "Aku Raukura". Career milestones along the way include chart-topping releases.');

-- Payola (lesser_known)
UPDATE public.musicians
SET bio_short = 'Payola are an Auckland six-piece mixing folk, rock and soul, formed around singer Solomon Cole, a former Rootskonductor member who planned a solo album under the name Payola. Drummer Adrian Bergman, keyboardist Timothy William, English bassist Lee Catlin and Manchester percussionist Nick Wood joined, rehearsing in Māmāku near Rotorua, and the group''s first album, Gone to Ground, appeared in 2005.'
WHERE slug = 'payola' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Auckland, folk band Payola first began releasing music in 2005.');

-- Peking Man (lesser_known)
UPDATE public.musicians
SET bio_short = 'Peking Man were an Auckland new wave band of the 1980s that grew out of the group The Corners, with drummer John Fearon, saxophonist Neville Hall and bassist Tim Calder, later joined by singer Pat Urlich and guitarist Perry Marshall. By 1984 the line-up had grown to seven, including Pat''s sister Margaret Urlich. "Room That Echoes", written by Hall, spent two weeks at number one in late 1985, and in 1986 the band won eight New Zealand Music Awards, including Album of the Year.'
WHERE slug = 'peking-man' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Auckland, Peking Man stepped onto the new wave stage in 1985 as a band.');

-- Abe Phillips (moderate)
UPDATE public.musicians
SET bio_short = 'Abe Phillips was a singer from Hastings who joined the band The Shadracks in 1968, giving the group fresh energy. In 1971 producer Tony McCarthy recorded him with the band in Wellington, and that July Phillips left to pursue a solo career, later cutting the single "Don''t Think You Remember Me". He won the Schweppes talent contest in November 1971 and looked set for stardom, but on 18 December 1971 he died in a head-on car crash while driving back from a concert in Wellington. At his funeral, performances were given by Prince Tui Teka and his former bandmates in The Shadracks.'
WHERE slug = 'abe-phillips' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Representing Aotearoa New Zealand, Abe Phillips contributes to Aotearoa New Zealand''s music landscape as a producer.');

-- The Phoenix Foundation (well_known)
UPDATE public.musicians
SET bio_short = 'The Phoenix Foundation are a Wellington indie rock band begun in 1994 by Wellington High School friends Samuel Flynn Scott, Luke Buda and Conrad Wedde, who share vocals, guitars, keyboards and songwriting, and named after a fictional organisation in the TV series MacGyver. After a hiatus and a debut EP, China Cove (2000), the trio reunited in 2002 with a rhythm section, and their acclaimed debut album Horse Power (2003) blended folk, psychedelia and electronica, recorded with producer Lee Prebble. Pegasus (2005) moved toward a darker, cinematic sound, and the band have composed soundtracks, working with directors including Taika Waititi. They are known for their expansive, genre-blending style.'
WHERE slug = 'the-phoenix-foundation' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Wellington in the 1990s, The Phoenix Foundation built a signature sound in pop rock as a band. Working in pop rock, The Phoenix Foundation earned a dedicated audience across Aotearoa. The story intersects with wider Aotearoa music circles including Richie Singleton and Warner Emery.');

-- Pitch Black (moderate)
UPDATE public.musicians
SET bio_short = 'Pitch Black are an Auckland electronica duo formed by Mike and Paddy after they met in 1996. Their debut album Futureproof (1998) topped the New Zealand electronic charts without any marketing, and Electronomicon followed in 2000. Their third album, Ape to Angel (2004), was critically acclaimed and led to a 42-show world tour. In all they have released six albums and completed six world tours.'
WHERE slug = 'pitch-black' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Auckland in the 1990s, Pitch Black built a signature sound in electronica as a duo. Recording alongside imprints such as Kog Transmissions and Dubmission, Pitch Black carved out a lasting local following.');

-- Pluto (lesser_known)
UPDATE public.musicians
SET bio_short = 'Pluto are an Auckland alternative rock band led by singer and guitarist Milan Borich, who broke through in 2001. Their album Pipeline Under the Ocean (2005) went double platinum. They split in 2009 while recording a fourth album, but regrouped in 2015 after a backup of the unfinished sessions was found, releasing IV in 2019.'
WHERE slug = 'pluto' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Auckland, alternative rock band Pluto first began releasing music in 1994.');

-- P-Money (well_known)
UPDATE public.musicians
SET bio_short = 'P-Money, born Peter Wadams, is an Auckland DJ, producer and songwriter who grew up in Papakura and came out of the local hip hop and turntablism scene to become one of New Zealand''s leading hip hop producers of the 2000s. He produced much of Scribe''s The Crusader, including "Stand Up" and "Not Many". His debut album Big Things (2002) reached number seven, and Magic City reached number two, with "Stop the Music", featuring Scribe, topping the chart. "Everything", with Vince Harder, was another number one in 2008. He later collaborated with American rapper Buckshot on Backpack Travels (2014) and co-wrote and produced Starley''s "Call on Me", which passed a billion streams.'
WHERE slug = 'p-money' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Out of Auckland, hip hop songwriter and vocalist P-Money has shaped a distinct corner of the local scene. Weaving together hip hop and R&B, P-Money drew wide attention with tracks such as "Stand Up". Career milestones along the way include chart-topping releases.');

-- The Politicians (lesser_known)
UPDATE public.musicians
SET bio_short = 'The Politicians were a band from Tokoroa mixing rock, new wave and reggae, formed in March 1981 and writing their own songs such as "Shift Worker" and "Teacher Teacher". Two of their singles were played on television shows including Radio with Pictures. They toured the hotel circuit for five years and later held a long residency at a nightclub in Hamilton.'
WHERE slug = 'the-politicians' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Tokoroa, Waikato in the 1980s, The Politicians built a signature sound in rock as a band.');

-- Pop Mechanix (lesser_known)
UPDATE public.musicians
SET bio_short = 'Pop Mechanix were a New Zealand pop band active in New Zealand and Australia from 1979 to 1988, with members including drummer Kevin Emmett, guitarist Paul "Ace" Mason and bassist Paul Scott. Their song "Jumping Out a Window" was later ranked among APRA''s all-time top 100 New Zealand singles. In Australia the band Popular Mechanics sued them over the similarity of their names, and for a time they performed as NZ Pop and then as Zoo.'
WHERE slug = 'pop-mechanix' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Out of Aotearoa New Zealand, pop musician Pop Mechanix has shaped a distinct corner of the local scene.');

-- Peter Posa (moderate)
UPDATE public.musicians
SET bio_short = 'Peter Posa (1941–2019) was a guitarist from West Auckland and the son of Croatian migrants. He learned the ukulele at seven and formed his first band at 18. He is best known for the 1963 instrumental "The White Rabbit", which sold 100,000 copies. In 2008 he was made a Member of the New Zealand Order of Merit, and in 2012 the compilation White Rabbit spent six weeks at number one.'
WHERE slug = 'peter-posa' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Tracing roots to Auckland, guitarist Peter Posa first came to notice in 1961. Listeners know Peter Posa for standout singles such as "The White Rabbit".');

-- Suzanne Prentice (moderate)
UPDATE public.musicians
SET bio_short = 'Suzanne Prentice (born 1958 in Invercargill) is a country singer who later became a politician. After appearing on the talent show New Faces she signed with Music World, and her first single, "There''s Dust on Mother''s Bible", became a hit on both sides of the Tasman. She recorded the album Country Girl in Christchurch with Murray Charteris and the band The Last Exit. Her biggest single, "When I Dream", reached number 11 in 1982.'
WHERE slug = 'suzanne-prentice' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Representing Invercargill, Southland, Suzanne Prentice brings a country voice to Aotearoa music as a vocalist. Weaving together country and pop, Suzanne Prentice drew wide attention with tracks such as "When I Dream".');

-- Anita Prime (lesser_known)
UPDATE public.musicians
SET bio_short = 'Anita Prime is a New Zealand singer-songwriter who grew up in a musical family in Palmerston North and learned piano from the age of five. She worked the club circuit and played charity events, and in 2010 drummer Ron Thaler reworked her album Destiny. In 2011 she won Best Music Video at the Los Angeles Music Awards for "La La La", becoming the first New Zealander to win an award there, and she toured internationally.'
WHERE slug = 'anita-prime' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Representing Aotearoa New Zealand, Anita Prime contributes to Aotearoa New Zealand''s music landscape as a singer-songwriter.');

-- Dalvanius Prime (moderate)
UPDATE public.musicians
SET bio_short = 'Dalvanius Prime (1948–2002) was an entertainer, songwriter and producer born and raised in Pātea, the sixth of eleven children in a musical household, whose career stretched across three decades. A passionate advocate for Māori culture, he mentored many Māori performers. Moving to Wellington in the late 1960s, he worked as a cook by day and played music at night, and his links with the Shevelles, a Porirua vocal trio, took him to Australia, where he performed at the 1973 opening of the Sydney Opera House. After setting up Maui Records in 1983, he produced "Poi E" for the Pātea Māori Club, with lyrics by Ngoi Pēwhairangi; the song topped the New Zealand chart in 1984 and later went triple platinum.'
WHERE slug = 'dalvanius-prime' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Tracing roots to Taranaki, songwriter and vocalist Dalvanius Prime first came to notice in 1975. Active between 1975 and 2002, Dalvanius Prime left a memorable imprint on the local scene.');

-- Prince Tui Teka (moderate)
UPDATE public.musicians
SET bio_short = 'Prince Tui Teka (1937–1985), born Tumanako Teka in Ruatāhuna, was a singer and actor of Māori descent who learned to play guitar and saxophone as a child from his parents, who were musicians. He moved to Sydney in the 1950s and performed with showbands, and from 1968 he toured the Pacific with the Maori Volcanics. He went solo in 1972 and returned to New Zealand, releasing the albums Real Love and Oh Mum. He is also remembered for the Māori love song "E Ipo".'
WHERE slug = 'prince-tui-teka' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Aotearoa New Zealand, folk singer-songwriter Prince Tui Teka first began releasing music in 1951. Working between folk and contemporary, Prince Tui Teka earned a dedicated audience across Aotearoa.');

-- Princess Chelsea (well_known)
UPDATE public.musicians
SET bio_short = 'Princess Chelsea is the stage name of Chelsea Nikkel (born 1985), an Auckland musician, producer and visual artist who was previously in the Brunettes and Teenwolf and belongs to the Lil'' Chief Records collective. Her classically tinged baroque pop is best known through "The Cigarette Duet", whose homemade video went viral in 2012 and has since passed 100 million views, earning her a spot as The Guardian''s New Band of the Day. She has put out four albums of original songs plus one of covers, and her low-budget videos have a distinctive look, often combining VHS footage with long, voyeuristic shots. She also directs and edits music videos for other artists, among them Jonathan Bree.'
WHERE slug = 'princess-chelsea' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Auckland in the 2000s, Princess Chelsea built a signature sound in indie pop as a producer. Recording alongside imprints such as Lil'' Chief Records, Princess Chelsea carved out a lasting local following.');

-- The Puddle (moderate)
UPDATE public.musicians
SET bio_short = 'The Puddle are a rock band from Dunedin. George D. Henderson, formerly of the Wellington groups The Amps and The Spies, formed them in 1983, and early line-ups included Shayne Carter on drums. Between 1986 and 1993 Flying Nun put out four releases by the band, comprising a mini-album and a live album, plus a studio album and a single. Since 2006 they have released four albums on Fishrider Records.'
WHERE slug = 'the-puddle' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Dunedin, Otago in the 1980s, The Puddle built a signature sound in alternative rock as a band. Recording alongside imprints such as Flying Nun Records and Fishrider Records, The Puddle carved out a lasting local following.');

-- Push Push (moderate)
UPDATE public.musicians
SET bio_short = 'Push Push are a rock band from Auckland, started around 1985 or 1986 by former students of Rangitoto College, among them singer Mikey Havoc, guitarist Andy Kane and bassist Steve Abplanalp, with drummer Scott Cortese joining later. Their best-known song, "Trippin''", was cut at Auckland''s Airforce Studios and topped the New Zealand chart in 1991. That November they opened for AC/DC at the band''s Mount Smart Stadium show before roughly 40,000 people. Their only album, A Trillion Shades of Happy (1992), produced two more top ten singles, "Song 27" and its follow-up "What My Baby Likes".'
WHERE slug = 'push-push' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Auckland in the 1980s, Push Push built a signature sound in rock as a band. Listeners know Push Push for standout singles such as "Trippin''".');

-- The Rabble (moderate)
UPDATE public.musicians
SET bio_short = 'The Rabble are a punk band from Auckland with a street punk style, formed in 2000 by brothers Charles and Rupert Hill-Hayr while they were students at Orewa College. They collaborated with Mark Unseen of the Boston band The Unseen on the song "This World Is Dead", toured Britain and Europe from 2009 to 2010, and played the Punk & Disorderly festival in Berlin in 2010.'
WHERE slug = 'the-rabble' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Auckland in the 2000s, The Rabble built a signature sound in punk rock as a band. Weaving together punk rock and hardcore punk, The Rabble drew wide attention with tracks such as "This World is Dead".');

-- The Radars (moderate)
UPDATE public.musicians
SET bio_short = 'The Radars were an Auckland group made up mainly of visually impaired musicians. Niuean-born drummer Feau Halatau started it around 1962 with fellow students he knew from the Parnell Institute for the Blind. They held residencies in Ōtāhuhu and at the Picasso club, backing Ricky May and John Rowles, and in 1967 they released "Don''t Get Around Much Anymore". They played behind Deane Waretini on his 1981 number one "The Bridge", and in 1983 they won the Best Polynesian Album award at the New Zealand Music Awards.'
WHERE slug = 'the-radars' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Tracing roots to Auckland, band The Radars first came to notice in 1962. Listeners know The Radars for standout singles such as "The Bridge".');

-- John Rae (moderate)
UPDATE public.musicians
SET bio_short = 'John Rae (born 1966 in Edinburgh) is a Scottish-born jazz drummer, composer and bandleader who moved to New Zealand in 2008 and later became a citizen. In 2010 he became the first jazz composer-in-residence at Victoria University. He leads the jazz group The Troubles and serves as musical director of the Aotearoa Jazz Orchestra, and his commissions include a work for the New Zealand Symphony Orchestra.'
WHERE slug = 'john-rae' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Aotearoa New Zealand, jazz composer John Rae first began releasing music in 1966. Recording alongside imprints such as Thick Records NZ and Rattle Records, John Rae carved out a lasting local following.');

-- Randa (moderate)
UPDATE public.musicians
SET bio_short = 'Randa, also known as Larz Randa, is a New Zealand rapper best known for "Heatwave" and "Rangers". The latter was co-written with producer Josh Fountain and used in a health campaign encouraging moderate drinking. His early breakthrough came when he won the Critics'' Choice Award at the New Zealand Music Awards in 2014, the same year he performed at the Big Day Out in Auckland.'
WHERE slug = 'randa' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Aotearoa New Zealand, Randa stepped onto the rap stage in 2012 as a rapper. Weaving together rap and hip hop, Randa drew wide attention with tracks such as "Heatwave".');

-- Rapture Ruckus (moderate)
UPDATE public.musicians
SET bio_short = 'Rapture Ruckus were a Christian band from Wellington combining hip hop and rock, formed in 2001 and led by Brad Dring. Their album I Believe (2006) won the Best Gospel/Christian Album prize at the New Zealand Music Awards, and the live album Live at World''s End entered the chart at number seven. After signing with BEC Recordings, their 2010 album received a Dove Award nomination, and they headlined festivals in New Zealand and the United States.'
WHERE slug = 'rapture-ruckus' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Wellington, Rapture Ruckus stepped onto the Christian hip hop stage in 2001 as a band. Moving across Christian hip hop and rap rock, Rapture Ruckus anchored their catalogue with releases including Rapture Ruckus.');

-- Nadia Reid (moderate)
UPDATE public.musicians
SET bio_short = 'Nadia Reid (born 1991) is a folk singer and guitar-playing songwriter from Port Chalmers, near Dunedin, who went to school at Logan Park High and Queen''s High. She took up the guitar at 14 and was named best female musician at Smokefreerockquest, the national youth music event. At 18 she moved to Christchurch, released EPs of original songs, and later lived in Auckland and Wellington. Her albums include the debut Listen to Formation, Look for the Signs (2015), Preservation (2017), Out of My Province (2020) and Enter Now Brightness (2025), and she has toured internationally; The Guardian called her an understated and wise guide through uncertain musical territory.'
WHERE slug = 'nadia-reid' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Port Chalmers, Otago, Nadia Reid stepped onto the folk stage in 2015 as a singer-songwriter. Recording alongside imprints such as Chrysalis Records and Spacebomb Records, Nadia Reid carved out a lasting local following.');

-- The Renderers (lesser_known)
UPDATE public.musicians
SET bio_short = 'The Renderers are a band from Christchurch blending experimental, psychedelic folk and country influences. Maryrose Crook formed them in 1989 with her husband Brian, a member of The Terminals. Their debut album, Trail of Tears, came out on Flying Nun in 1991, followed by singles including "Touch of Evil" and "Million Lights", the latter released on the American label Merge. In 2016 they released their eighth album, titled In the Sodium Light.'
WHERE slug = 'the-renderers' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Christchurch, Canterbury, The Renderers stepped onto the experimental stage in 1989 as a band.');

-- Jordan Reyne (moderate)
UPDATE public.musicians
SET bio_short = 'Jordan Reyne is an experimental musician born in England and raised on an isolated stretch of the South Island''s West Coast, south of Westport, and now based in Toruń, Poland. She blends folk with industrial sounds, using Celtic-style melodies, historical storytelling and factory noises. Her debut Birds of Prey (1997) earned a nomination for most promising female at the New Zealand Music Awards, and she has since released eleven more albums. How the Dead Live, commissioned with arts council support, follows pioneer woman Susannah Hawes through her archived letters.'
WHERE slug = 'jordan-reyne' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Aotearoa New Zealand, Jordan Reyne stepped onto the industrial-tinged alternative folk stage in 1997 as a musician. Working in industrial-tinged alternative folk, Jordan Reyne earned a dedicated audience across Aotearoa.');

-- Don Richardson (lesser_known)
UPDATE public.musicians
SET bio_short = 'Don Richardson (1928–2008) was a Wellington arranger, producer, bandleader, songwriter and promoter. A saxophone prodigy as a boy, he played with the Kiwi Review as a teenager and became a leading arranger in the 1960s, with his arrangements heard on hits by singers including Allison Durbin and Craig Scott. As a songwriter he wrote "Saint Paul", a hit for Shane.'
WHERE slug = 'don-richardson' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Representing Aotearoa New Zealand, Don Richardson contributes to Aotearoa New Zealand''s music landscape as a producer.');

-- The Rising Stars (moderate)
UPDATE public.musicians
SET bio_short = 'The Rising Stars were an Auckland group related to The Radars, the band of mainly visually impaired musicians formed in the early 1960s. Their line-up in 1975 consisted of Suva Huch and Neville Toura, along with Bobby Payne and Allan Witana, and as of May that year they were the resident group at the Ellerslie Motor Inn. Toura had been an original member of The Radars, and Witana produced Deane Waretini''s 1981 number one "The Bridge", on which the Rising Stars played.'
WHERE slug = 'the-rising-stars' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Tracing roots to Auckland, band The Rising Stars first came to notice in 1962. Listeners know The Rising Stars for standout singles such as "The Bridge".');

-- Dean Roberts (moderate)
UPDATE public.musicians
SET bio_short = 'Dean Roberts (1975–2024) was a musician and composer from New Zealand whose work ranged across electroacoustic music, minimalism, free improvisation and prog rock. In the mid-1990s he played with Thela, a trio from Auckland, and he then released three solo albums under the alias White Winged Moth. While living in Italy he joined the experimental trio Autistic Daughters, and he also recorded with Eugene Chadbourne as well as Thurston Moore. A graduate of the Elam School of Fine Arts, he later taught there.'
WHERE slug = 'dean-roberts' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Out of Aotearoa New Zealand, rock composer Dean Roberts has shaped a distinct corner of the local scene. Working in rock, Dean Roberts earned a dedicated audience across Aotearoa.');

-- Rosé (iconic)
UPDATE public.musicians
SET bio_short = 'Rosé is the stage name of Roseanne Park, who was born in Auckland in 1997 to South Korean parents and holds both New Zealand and South Korean nationality. Her family relocated to Melbourne when she was seven, and in 2012 she auditioned successfully for YG Entertainment. She became a global star as a member of Blackpink, the group that launched in 2016 and went on to rank among the best-selling girl groups in history. Released in 2021, her single album R had a bigger first-week sale than any earlier record by a Korean female solo artist, while "On the Ground" went to number one on the Billboard Global 200; she was the first act to achieve that both as a soloist and with a group. In 2024 she joined The Black Label and Atlantic Records and put out "APT." with Bruno Mars, which became the biggest-selling global single during 2025, before her first album, Rosie. She is the first Korean artist to receive a Brit Award, holds three Grammy nominations, and in 2023 was included in Rolling Stone Australia and New Zealand''s list of 50 living icons.'
WHERE slug = 'rose' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Tracing roots to Auckland, vocalist Rosé first came to notice in 2012. Standout entries in the catalogue include the album R and the track "On the Ground". Career milestones along the way include Grammy recognition and Brit Award honours. Backed by further acclaim including chart-topping releases, Rosé stands among Aotearoa New Zealand''s most internationally recognised musical exports.');

-- John Rowles (moderate)
UPDATE public.musicians
SET bio_short = 'Sir John Rowles (born 1947 in Whakatāne), of Māori descent, is a singer raised in Kawerau and West Auckland whose popularity peaked between the late 1960s and the early 1980s. His father, Eddie Hohapata Rowles, was a rugby union player in the 1938 Māori All Blacks side. In New Zealand he is best remembered for "If I Only Had Time", an English version of a French song by Michel Fugain that reached number three in the United Kingdom in 1968, and for "Cheryl Moana Marie" (1970), written as a tribute to his younger sibling. He has also performed widely in Australia, Hawaii and Las Vegas.'
WHERE slug = 'john-rowles' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Whakatāne, Bay of Plenty in the 1960s, John Rowles built a signature sound in pop as a vocalist. Listeners know John Rowles for standout singles such as "If I Only Had Time".');

-- Rubicon (lesser_known)
UPDATE public.musicians
SET bio_short = 'Rubicon were an Auckland pop punk trio formed in 1999 by Paul Reid, formerly of the D4 and an actor on Shortland Street, with school friends Gene Bennett and Jon Corker. They first gained notice when "California" came second in a radio demo competition, leading to a deal with Wildside Records. They are best known for the singles "Funny Boy" (2001) and "Bruce".'
WHERE slug = 'rubicon' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Auckland, Rubicon stepped onto the pop punk stage in 1999 as a band.');

-- The Ruby Suns (lesser_known)
UPDATE public.musicians
SET bio_short = 'The Ruby Suns are an Auckland indie pop group formed in 2004 after Californian Ryan McPhun moved to the city and played in bands including the Brunettes. Signed to Lil'' Chief Records at home and later Sub Pop in America, they toured Europe in 2007 for their self-titled debut and supported the Shins in Australia. Their second album, Sea Lion, followed in 2008.'
WHERE slug = 'the-ruby-suns' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Auckland in the 2000s, The Ruby Suns built a signature sound in indie pop as a band.');

-- Mike Rudd (moderate)
UPDATE public.musicians
SET bio_short = 'Mike Rudd (born 1945 in Christchurch) is a musician and composer from New Zealand who has lived in Australia since the mid-1960s. He moved to Melbourne with the band Chants R&B in 1966 and then played with The Party Machine, a group led by Ross Wilson. In 1969 he formed Spectrum, among the earliest progressive rock bands in Australia, starting a long partnership with bassist Bill Putt; Spectrum''s "I''ll Be Gone" became a national number one, and the group also made Milesago, a pioneering double album in Australian rock. After Spectrum ended in 1973, Rudd and Putt formed Ariel.'
WHERE slug = 'mike-rudd' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Associated with Christchurch, Canterbury, Mike Rudd works in the progressive rock tradition as a songwriter and vocalist. Recording alongside imprints such as Harvest Records and EMI, Mike Rudd carved out a lasting local following.');

-- Dane Rumble (moderate)
UPDATE public.musicians
SET bio_short = 'Dane Rumble (born 1982) is a singer from Auckland, educated at St Peter''s College, who got his start in 1999 helping to found the hip hop group Fast Crew, for which he wrote and co-produced. The group''s debut single, "I Got", reached number four, and their album Set the Record Straight peaked at number 11, with two further singles, "It''s the Incredible" and "Suburbia Streets", also making the top ten. After Fast Crew amicably disbanded in 2009, he went solo; his debut solo single, "Always Be Here", earned gold certification, "Don''t Know What to Do" reached number ten, and "Cruel" climbed as high as number three.'
WHERE slug = 'dane-rumble' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Aotearoa New Zealand, pop rock musician Dane Rumble first began releasing music in 1999. Recording alongside imprints such as Rumble/Warner Bros. Records, Dane Rumble carved out a lasting local following.');

-- The Rumour (moderate)
UPDATE public.musicians
SET bio_short = 'The Rumour were a New Zealand pop and rock band active in the late 1960s and early 1970s. They came together in 1966 around the twin brothers Shade and Gerard Smith, together with Jacques Koolen and Ross Hindman, who had first sung together as schoolmates in the Waikato town of Huntly. The group ranged in size from a duo to a quintet. Their biggest hit, "L''amour Est L''enfant de la Liberté", topped the New Zealand chart for four weeks, and "Holy Morning" was another chart-topper.'
WHERE slug = 'the-rumour' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Auckland in the 1960s, The Rumour built a signature sound in pop as a band. Weaving together pop and rock, The Rumour drew wide attention with tracks such as "L''amour Est L''enfant de la Liberte".');

-- Bic Runga (well_known)
UPDATE public.musicians
SET bio_short = 'Bic Runga, born in Christchurch in 1976 to a Chinese Malaysian mother and a Māori father of Ngāti Kahungunu descent, is a singer-songwriter and multi-instrumentalist who grew up in Hornby recording songs with her sisters from the age of four. As Love Soup she placed third in the 1993 Rockquest, winning a contract with Pagan Records, and moved to Auckland in 1994. Her debut album Drive (1997) launched "Sway", which brought her international success in Australia, Ireland and Britain, and her first three albums each debuted at number one in New Zealand.'
WHERE slug = 'bic-runga' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Associated with Christchurch, Canterbury, Bic Runga works in the pop tradition as a singer-songwriter. Listeners know Bic Runga for standout singles such as "Sway". Career milestones along the way include chart-topping releases.');

-- Bruce Russell (moderate)
UPDATE public.musicians
SET bio_short = 'Bruce Russell (born 1960) is an experimental musician and writer from New Zealand. He was a founding guitarist of The Dead C, a noise rock trio, and of A Handful of Dust, a project with Alastair Galbraith. His solo albums explore guitar and tape manipulation, and he has written for the magazine The Wire. From 1985 he ran the Xpressway label, which mostly issued cassettes by New Zealand musicians, and later he founded Corpus Hermeticum, a label devoted to free-form experimental music.'
WHERE slug = 'bruce-russell' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Associated with Russell, Northland, Bruce Russell works in the experimental tradition as a musician. Working in experimental, Bruce Russell earned a dedicated audience across Aotearoa.');

-- Salmonella Dub (moderate)
UPDATE public.musicians
SET bio_short = 'Salmonella Dub are a New Zealand band. Andrew Penman, Dave Deakins and Mark Tyler formed them in 1992, mixing dub, drum and bass, reggae and groove-based rock with Pacific influences. Along with contemporaries such as Supergroove, they are seen as pioneers of a distinctly Pacific dub sound. They toured widely through Australasia, Britain and Ireland, and helped nurture acts including Fat Freddy''s Drop, Shapeshifter and TrinityRoots.'
WHERE slug = 'salmonella-dub' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Aotearoa New Zealand, Salmonella Dub stepped onto the hip hop stage in 1992 as a musician. Working between hip hop and reggae, Salmonella Dub earned a dedicated audience across Aotearoa.');

-- Satellite Spies (lesser_known)
UPDATE public.musicians
SET bio_short = 'Satellite Spies were a New Zealand band. Deane Sutherland and Mark Loveys formed them in 1984. Their song "Destiny in Motion" reached number 14 in 1985, and that year they were voted Most Promising Group at the New Zealand Music Awards. They supported Dire Straits on their 1986 New Zealand tour. After the band split in 1987 the name was disputed, and a version led by Sutherland had a number nine hit in 1994 with "It Must Be Love".'
WHERE slug = 'satellite-spies' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Tracing roots to Aotearoa New Zealand, band Satellite Spies first came to notice in 1984.');

-- Savage (well_known)
UPDATE public.musicians
SET bio_short = 'Savage, born Demetrius Savelio in 1981, is a hip hop artist and producer raised in Samoa and South Auckland. In 1997 he formed the Deceptikonz with friends, and the group signed to the Papatoetoe label Dawn Raid Entertainment in 1999, releasing the album Elimination (2002). His first solo single, "Swing" (2005), topped the New Zealand chart, and his debut album Moonshine reached number two. He became the first New Zealand hip hop artist to have a single certified platinum in the United States, and the Pacific Music Awards created an International Breakthrough award in his honour. He has also had major dance hits, including the five-times platinum "Freaks" with Timmy Trumpet.'
WHERE slug = 'savage' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Auckland, hip hop rapper Savage first began releasing music in 1997. Key recordings in Savage''s discography include Freaks and Swing. Critical and commercial highlights encompass platinum-certified sales.');

-- Craig Scott (lesser_known)
UPDATE public.musicians
SET bio_short = 'Craig Scott (born 1950) is a pop singer from Dunedin who had several successful singles during the 1970s. He began singing with the Dunedin band Klap in the late 1960s, joined The Fantasy in 1968, a group that became resident at a Christchurch dance hall, and then sang with Revival, who won a Battle of the Bands contest in 1969.'
WHERE slug = 'craig-scott' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Associated with Aotearoa New Zealand, Craig Scott works in the pop tradition as a vocalist.');

-- Screaming Meemees (lesser_known)
UPDATE public.musicians
SET bio_short = 'The Screaming Meemees were a post-punk and new wave band from Auckland, formed in 1979 by Rosmini College students Tony Drumm, Michael O''Neill, Peter van der Fluit and Laurence Landwer-Johan. Their single "All Dressed Up" appeared on the Propeller Records compilation Class of 81, and they led what became known as the North Shore Invasion. At the 1981 New Zealand Music Awards they were named Most Promising Group.'
WHERE slug = 'screaming-meemees' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Auckland, Screaming Meemees stepped onto the new wave stage in 1980 as a band.');

-- Scribe (well_known)
UPDATE public.musicians
SET bio_short = 'Scribe, born Malo Luafutu in 1979, is a Christchurch rapper of Samoan descent who grew up in Philipstown. His debut single "Stand Up" spent 12 weeks at number one, and his debut album The Crusader (2003), produced largely by P-Money, went gold within hours of release and eventually four times platinum. "Dreaming" was another number one in 2004, and the remix of "Not Many", featuring Savage and Con Psy, reached number two. He also topped the chart as a featured artist on P-Money''s "Stop the Music" (2004) and J. Williams'' "You Got Me" (2010).'
WHERE slug = 'scribe' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Christchurch, Canterbury, Scribe stepped onto the NZ hip hop stage in 1995 as a rapper. Standout entries in the catalogue include the album The Crusader and the track "Stop the Music". Career milestones along the way include chart-topping releases and platinum-certified sales.');

-- The Shadracks (moderate)
UPDATE public.musicians
SET bio_short = 'The Shadracks were a band from Hastings formed by drummer and singer Tom Greening in 1964. Singer Abe Phillips joined in 1968, giving the band a boost, and in 1971 producer Tony McCarthy recorded them with Phillips in Wellington. After Phillips left that July to go solo, he was killed in a car crash that December, and the band performed with Prince Tui Teka at his funeral. Forty years later they were the subject of a tribute documentary by Dean Mardon.'
WHERE slug = 'the-shadracks' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Representing Aotearoa New Zealand, The Shadracks contributes to Aotearoa New Zealand''s music landscape as a producer.');

-- Shapeshifter (well_known)
UPDATE public.musicians
SET bio_short = 'Shapeshifter are a New Zealand live electronic band formed in 1999 by four musicians who met at jazz school in Christchurch, combining dub, jazz, funk and metal into live drum and bass with a heavy soul feel. Their debut album Realtime (2001), featuring Ladi6 on "Move With Me", won Best Electronic Release at the 2002 bNet awards. They moved to Melbourne in 2002 and toured widely in Australia, and singer Paora Apera joined the live line-up in 2003. Known for their energetic shows, they have played Glastonbury, The Big Chill, the Big Day Out and Parklife, and sold-out concerts across Europe and Australasia.'
WHERE slug = 'shapeshifter' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Christchurch, Canterbury in the 1990s, Shapeshifter built a signature sound in drum and bass as a band. Recording alongside imprints such as Truetone Recordings and Hospital Records, Shapeshifter carved out a lasting local following. The story intersects with wider Aotearoa music circles including Redford Grenell and Johnny Hooves.');

-- Rhian Sheehan (well_known)
UPDATE public.musicians
SET bio_short = 'Rhian Sheehan is a composer and producer born in Nelson and now based in Wellington, known for combining orchestral chamber music with ambient electronica and cinematic post-rock. His first album, Paradigm Shift (2001), was well received in Britain, where in 2004 Future Music picked him as a rising star of ambient music. Later records, among them Standing in Silence (2009), Stories from Elsewhere (2013) and A Quiet Divide (2018), moved further away from electronica. He has also composed for films, television, games, exhibitions, advertisements and planetarium dome shows.'
WHERE slug = 'rhian-sheehan' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Representing Wellington, Rhian Sheehan brings an electronic voice to Aotearoa music as a composer. Working between electronic and post-rock, Rhian Sheehan earned a dedicated audience across Aotearoa.');

-- Shepherds Reign (lesser_known)
UPDATE public.musicians
SET bio_short = 'Shepherds Reign are a heavy metal band from New Zealand that began in 2013 as a trio, with Oliver Leupolu on guitar, Shaymen Rameka on drums and Filiva''a James singing and playing keyboards. Both James and Leupolu trained on classical piano, and they cite composers such as Bach and Chopin among their influences. They have released a self-titled album (2018) and Ala Mai (2023).'
WHERE slug = 'shepherds-reign' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Auckland, Shepherds Reign stepped onto the alternative metal stage in 2013 as a band.');

-- Shihad (well_known)
UPDATE public.musicians
SET bio_short = 'Shihad were a Wellington rock band formed in 1988 by drummer Tom Larkin and singer Jon Toogood, school friends who had played together since 1985, with guitarist Phil Knight, joined by bassist Karl Kippenberger in 1991. They were known as Pacifier from 2002 to 2004. Six of their albums topped the New Zealand chart, from The General Electric (1999) to Old Gods (2021), a record for any New Zealand artist, and by 2014 they held the most top 40 singles of any local act, with 25. "Home Again", "Pacifier" and "Bitter" all appear in APRA''s top 100 New Zealand songs.'
WHERE slug = 'shihad' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Wellington in the 1980s, Shihad built a signature sound in alternative rock as a band. Weaving together alternative rock and alternative metal, Shihad drew wide attention with tracks such as "Home Again". Career milestones along the way include chart-topping releases.');

-- Shocking Pinks (moderate)
UPDATE public.musicians
SET bio_short = 'Shocking Pinks is the project of Nick Harte, a singer-songwriter and multi-instrumentalist from Christchurch who has played in many local bands, including the Brunettes and The Aesthetics. He also produces demos for groups such as Die! Die! Die! and Street Chant. After a December 2003 gig at Christchurch''s Media Club, label owner Tim Baird funded the debut album Dance the Dance Electric, released in February 2004, which drew on bands such as The Gordons and Snapper as well as shoegaze and earned an 8.2 rating from Pitchfork. The music blends indie, electronic and shoegaze styles.'
WHERE slug = 'shocking-pinks' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Christchurch, Canterbury, indie band Shocking Pinks first began releasing music in 2002. Recording alongside imprints such as Pinacolada and Stars & Letters, Shocking Pinks carved out a lasting local following.');

-- Shoes This High (lesser_known)
UPDATE public.musicians
SET bio_short = 'Shoes This High were a post-punk band from Wellington, formed in November 1979 and evolving from earlier groups including The Amps and The Lunks, with guitarist Kevin Hawkins the one constant member. Bassist Jessica Walker came up with the name after shopgirls wearing high shoes heckled her on a bus. They released a limited EP themselves in 1981, drawing on Captain Beefheart, Public Image Ltd and The Fall, and split up that same year. A live album, Straight to Hell, appeared in 2014.'
WHERE slug = 'shoes-this-high' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Wellington in the 1970s, Shoes This High built a signature sound in post-punk as a band.');

-- The Simple Image (lesser_known)
UPDATE public.musicians
SET bio_short = 'The Simple Image were a rock band from Wellington, formed in 1967 by three Hutt Valley workmates, Barry Leef, Ron "Cass" Gascoigne and Harry Leki, with a drummer completing the line-up. Signed to HMV, they had four top ten hits, including the number one "Spinning, Spinning, Spinning" in 1968. After Leef left for Sydney in 1969, the band followed with a new singer, Doug Smith, and took up a residency at the Whiskey A Go Go.'
WHERE slug = 'the-simple-image' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Representing Aotearoa New Zealand, The Simple Image brings a rock voice to Aotearoa music as a band.');

-- Sinate (lesser_known)
UPDATE public.musicians
SET bio_short = 'Sinate are an Auckland death and thrash metal band formed in 2001 as Desecrator. They split in 2003 when Sam and Matt Sheppard joined 8 Foot Sativa, then reformed in 2005 and released the debut album Beyond Human that year. Violent Ambitions (2006) was recorded in Sweden, and the band played the Big Day Out in 2007.'
WHERE slug = 'sinate' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Auckland in the 2000s, Sinate built a signature sound in death metal as a band.');

-- Sisters Underground (lesser_known)
UPDATE public.musicians
SET bio_short = 'Sisters Underground were an Auckland hip hop and R&B duo of Brenda Makamoeafi and Hassanah Iroegbu, who met at 13 at Hillary College in Ōtara. By 1990 they were performing around the city, and producer Alan Jansson recorded them for his compilation Proud. Their single "In the Neighbourhood" (1994) reached number six.'
WHERE slug = 'sisters-underground' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Auckland, Sisters Underground stepped onto the hip hop stage in 1990 as a duo.');

-- Six60 (well_known)
UPDATE public.musicians
SET bio_short = 'Six60 are a band from Dunedin, started in 2008 by University of Otago students Matiu Walters, Ji Fraser, Chris Mac and Marlon Gerbes. Their name comes from the number on the Castle Street house they shared, and their music blends pop rock with soul, electronica and drum and bass. Their self-titled debut (2011), produced by Tiki Taane and put out on their own label, entered the chart at number one and went gold within a week. The singles "Rise Up 2.0" and "Don''t Forget Your Roots" reached numbers one and two respectively. They collected five New Zealand Music Awards in 2018, and in 2019 they were the first band from New Zealand to sell out Western Springs Stadium, performing for 50,000 fans, before wrapping up their 2021 tour at Eden Park.'
WHERE slug = 'six60' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Dunedin, Otago in the 2000s, Six60 built a signature sound in soul as a band. Weaving together soul and electronica, Six60 drew wide attention with tracks such as "Rise Up 2.0". Career milestones along the way include Aotearoa Music Awards honours and chart-topping releases.');

-- SJD (lesser_known)
UPDATE public.musicians
SET bio_short = 'SJD is Auckland musician Sean James Donnelly, whose music mixes pop rock, soul and electronica, drawing on synth-pop acts such as Gary Numan and Soft Cell. His debut album 3 was first self-released as 120 CD-Rs in 1999, followed by Lost Soul Music (2001) and Southern Lights (2004).'
WHERE slug = 'sjd' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Auckland, SJD stepped onto the indie rock stage in 1999 as a songwriter and vocalist.');

-- Skallander (lesser_known)
UPDATE public.musicians
SET bio_short = 'Skallander are a New Zealand duo, pairing electronic musician Bevan Smith with jazz composer Matthew Mitchell, and they have worked together since 2000. Their songs are recorded in an unconventional way: guitars and vocals are captured in a single take, and Mitchell then improvises the instrumental parts and much of the lyrics.'
WHERE slug = 'skallander' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Representing Aotearoa New Zealand, Skallander brings an indie folk voice to Aotearoa music as a band.');

-- The Skeptics (lesser_known)
UPDATE public.musicians
SET bio_short = 'The Skeptics were an industrial post-punk band from New Zealand, active from 1979 to 1990. Their first recording appeared on a compilation EP in 1982, and a planned follow-up EP was abandoned after its master tape was stolen. In 1983 Flying Nun released their EP Chowder Over Wisconsin, and in 1987 they became notorious for the graphic video for their song "AFFCO".'
WHERE slug = 'the-skeptics' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Out of Aotearoa New Zealand, post-punk band The Skeptics has shaped a distinct corner of the local scene.');

-- Slim (lesser_known)
UPDATE public.musicians
SET bio_short = 'Slim were a rock band from Christchurch formed by Aaron Hogg after his previous band, Gluefist, changed its name at the suggestion of Wildside Records. With Donald McClure, Scott Mason and Simon Meehan, they released the Bullet in My Hand EP in 1999 and the well-reviewed album Drive Thru in 2001. They supported Tool, Korn, Live and Shihad, and reunited in 2025 with Hogg''s son Theo Tudor.'
WHERE slug = 'slim' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Associated with Christchurch, Canterbury, Slim works in the rock tradition as a band.');

-- Smashproof (lesser_known)
UPDATE public.musicians
SET bio_short = 'Smashproof are a hip hop group from Auckland made up of Sid Diamond, Tyree and Deach, best known for "Brother", featuring Gin Wigmore. The song, a portrait of life in South Auckland, spent eleven weeks in a row at number one in 2009. Their debut album, The Weekend, was released that March.'
WHERE slug = 'smashproof' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Auckland in the 2000s, Smashproof built a signature sound in New Zealand hip hop as a band.');

-- Snapper (lesser_known)
UPDATE public.musicians
SET bio_short = 'Snapper were a band from Dunedin formed in 1988 around Peter Gutteridge, a co-founder of The Clean who wrote "Point That Thing Somewhere Else" and later played with The Great Unwashed and The Puddle. With drummer Alan Haig, Dominic Stones and singer Christine Voice, they built a stark sound of driving, repetitive rhythms and heavy distortion. They released two studio albums.'
WHERE slug = 'snapper' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Dunedin, Otago, Snapper stepped onto the indie rock stage in 1988 as a band.');

-- Sneaky Feelings (moderate)
UPDATE public.musicians
SET bio_short = 'Sneaky Feelings are a pop rock band from Dunedin, formed in 1980 by Matthew Bannister, David Pine, Kat Tyrie and Martin Durrant, and released their records on Flying Nun. Unusually for bands of the Dunedin sound, all four members sang and wrote songs. Their jangling guitars and layered harmonies drew on the Byrds and the Beatles. They were among the four Dunedin bands featured on the 1982 Dunedin Double EP, and their biggest hit, "Husband House" (1985), reached number 16. The band took its name from a song on Elvis Costello''s My Aim Is True and broke up in 1989.'
WHERE slug = 'sneaky-feelings' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Dunedin, Otago, Dunedin rock band Sneaky Feelings first began releasing music in 1980. Key recordings in Sneaky Feelings''s discography include Dunedin Double and My Aim Is True.');

-- Southside of Bombay (lesser_known)
UPDATE public.musicians
SET bio_short = 'Southside of Bombay are a Māori band formed in Wellington in the late 1980s, inspired by Bob Marley and the Māori cultural renaissance, with Kevin Hotu among the founding members. Blending reggae, brass and songs in both English and te reo, they became a favourite live act. Their song "What''s the Time, Mr Wolf?" reached number three after featuring in the 1994 film Once Were Warriors. They returned to festival stages in 2018.'
WHERE slug = 'southside-of-bombay' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Tracing roots to Auckland, band Southside of Bombay first came to notice in 1989.');

-- Space Waltz (lesser_known)
UPDATE public.musicians
SET bio_short = 'Space Waltz were an Auckland glam rock band formed in 1974 by singer and guitarist Alastair Riddell, with Greg Clark, keyboardist Eddie Rayner, Peter Cuddihy and drummer Brent Eccles. Previously a covers band, they entered the talent quest New Faces as Space Waltz, causing a stir with Riddell''s androgynous, Bowie-inspired image. "Out on the Street" became a number one hit that year.'
WHERE slug = 'space-waltz' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Auckland, Space Waltz stepped onto the glam rock stage in 1974 as a band.');

-- Spacifix (lesser_known)
UPDATE public.musicians
SET bio_short = 'Spacifix are a funk, soul and reggae group from West Auckland, formed in April 2003 by teenagers aged 13 to 18 to enter the Smokefree Pacifica Beats competition, which they won at their first attempt. They signed with Ocean Entertainment in 2006 and were commissioned to record music for a famine-relief soundtrack.'
WHERE slug = 'spacifix' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Auckland, funk band Spacifix first began releasing music in 2003.');

-- Split Enz (well_known)
UPDATE public.musicians
SET bio_short = 'Split Enz were an Auckland band that songwriters Tim Finn and Phil Judd formed in 1972, at first calling themselves Split Ends, and they are regarded as the first New Zealand group to achieve major recognition outside Australasia. They began with a folksy, chamber-like sound before becoming known for art rock, flamboyant costumes and theatrical performances. Later they moved toward new wave pop, with hits including "I See Red" (1978), "I Got You" (1980), and later "History Never Repeats" and "Message to My Girl", and acclaimed albums such as True Colours (1980) and Waiata (1981). The band split up in 1984, played reunion shows between 1986 and 2009, and came back together again in 2026 for the Electric Avenue festival and a tour of New Zealand and Australia.'
WHERE slug = 'split-enz' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Auckland in the 1970s, Split Enz built a signature sound in new wave as a band. Weaving together new wave and art rock, Split Enz drew wide attention with tracks such as "I See Red". Releases through Mushroom Records and Chrysalis Records helped carry Split Enz''s work to wider audiences.');

-- Nigel Stanford (lesser_known)
UPDATE public.musicians
SET bio_short = 'Nigel Stanford is a Wellington composer best known for scoring the 2012 nature documentary TimeScapes, directed by Tom Lowe, and for his music videos "Cymatics" (2014) and "Automatica" (2017). His albums include Solar Echoes (2014) and Automatica (2017). In 2019 a Huawei advertisement was accused of copying the Cymatics video, and the company removed it.'
WHERE slug = 'nigel-stanford' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Representing Wellington, Nigel Stanford contributes to Aotearoa New Zealand''s music landscape as a composer.');

-- Stellar* (moderate)
UPDATE public.musicians
SET bio_short = 'Stellar, stylised stellar*, are an Auckland pop rock band led by singer Boh Runga, formed after she and Andrew Maclaren moved to Auckland in 1992. They had four top ten singles, including "Every Girl" at number three, and two number one albums. Their signature song "Violent" won Single of the Year at the 2000 New Zealand Music Awards, where the band won seven awards, including Best Album for Mix. They disbanded in 2010 and reformed in 2017.'
WHERE slug = 'stellar' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Auckland, pop rock band Stellar* first began releasing music in 1994. Weaving together pop rock and alternative rock, Stellar* drew wide attention with tracks such as "Every Girl".');

-- The Stereo Bus (lesser_known)
UPDATE public.musicians
SET bio_short = 'The Stereo Bus are a band from Christchurch formed by David Yetton, who had previously played with the Jean-Paul Sartre Experience. They recorded two albums, The Stereo Bus (1997) and Brand New (1999), and were active until 2000. In 2011 Yetton announced a new line-up that would return to recording and playing live.'
WHERE slug = 'the-stereo-bus' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Tracing roots to Christchurch, Canterbury, band The Stereo Bus first came to notice in 1997.');

-- Steriogram (well_known)
UPDATE public.musicians
SET bio_short = 'Steriogram were a punk rock band from Auckland, formed in June 1999 by Whangārei friends Brad Carter and Jake Adams together with Auckland friends Tyson Kennedy and Tim Youngson. When the video for "White Trash" drew attention to Kennedy''s rapping, he swapped the drums for the front of the stage, and drummer Jared Wrennall came in, turning them into a five-piece with a hip hop edge. "Walkie Talkie Man", their 2004 single, became an international hit and featured in an iPod advertisement as well as films and video games. They made three albums, beginning with Schmack! (2004), followed by This Is Not the Target Market (2007) and then Taping the Radio (2010).'
WHERE slug = 'steriogram' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Auckland in the 1990s, Steriogram built a signature sound in punk rock as a band. Weaving together punk rock and alternative rock, Steriogram drew wide attention with tracks such as "Walkie Talkie Man". Releases through Capitol Records and Toshiba EMI helped carry Steriogram''s work to wider audiences.');

-- Frankie Stevens (lesser_known)
UPDATE public.musicians
SET bio_short = 'Frankie Stevens, born Francis Stevenson in Wellington in 1950 and of Scottish and Māori descent, is an entertainer and singer, the brother of Jon Stevens. At 16 he moved to Sydney to join Peter Nelson and the Castaways, then went solo, with "My Elusive Dreams" (1969) a major New Zealand hit. He later judged all three seasons of New Zealand Idol.'
WHERE slug = 'frankie-stevens' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Representing Aotearoa New Zealand, Frankie Stevens contributes to Aotearoa New Zealand''s music landscape as a vocalist.');

-- Jon Stevens (moderate)
UPDATE public.musicians
SET bio_short = 'Jon Stevens (born 1961 in Upper Hutt), of Scottish and Māori descent, is a singer and the brother of Frankie Stevens. His debut album, Jezebel (1980), reached number seven and was certified gold. From 1986 to 1992 he sang with the Australian band Noiseworks, in 1992 he played Judas in an Australian production of Jesus Christ Superstar, and from 2000 to 2003 he was the lead singer of INXS.'
WHERE slug = 'jon-stevens' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Upper Hutt, Wellington, rock vocalist Jon Stevens first began releasing music in 1980. Working in rock, Jon Stevens earned a dedicated audience across Aotearoa.');

-- Straitjacket Fits (moderate)
UPDATE public.musicians
SET bio_short = 'Straitjacket Fits were an alternative rock band from Dunedin, formed in 1986 and disbanded in 1994, and a leading act of the second wave of bands associated with the Dunedin sound on Flying Nun. The line-up featured Shayne Carter, John Collie, David Wood and Andrew Brough, and they released the albums Hail (1988), Melt (1990) and Blow (1993). In 2008 they were inducted into New Zealand''s Music Hall of Fame, and "She Speeds" is one of three of their songs included in APRA''s top 100 New Zealand songs.'
WHERE slug = 'straitjacket-fits' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Dunedin, Otago, Straitjacket Fits stepped onto the rock stage in 1986 as a band. Weaving together rock and Dunedin sound, Straitjacket Fits drew wide attention with tracks such as "She Speeds".');

-- Strawpeople (moderate)
UPDATE public.musicians
SET bio_short = 'Strawpeople are an Auckland band created in 1985 by Paul Casserly and Mark Tierney, who met while working at the university radio station now known as 95bFM, and who brought together a range of New Zealand singers and musicians. Their 1990 single "One Good Reason", a cover of a song by the Swingers, was followed by the debut album Hemisphere, and a cover of "Have a Little Faith" from the album Worldservice (1992) gave them their first chart entries.'
WHERE slug = 'strawpeople' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Tracing roots to Auckland, band Strawpeople first came to notice in 1985. Recording alongside imprints such as Sony BMG and Bigpop, Strawpeople carved out a lasting local following.');

-- Strike (lesser_known)
UPDATE public.musicians
SET bio_short = 'Strike is a New Zealand percussion ensemble formed in 1993, known for energetic, theatrical shows that combine drumming with movement and dance. They have performed works by New Zealand composers including Gareth Farr, John Psathas, Ross Harris and Miriama Young, and in 2014 toured Psathas''s Between Zero and One to arts festivals in Dunedin, Christchurch and Wellington. They also run workshops and school visits.'
WHERE slug = 'strike' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Tracing roots to Christchurch, Canterbury, band Strike first came to notice in 1993.');

-- Suburban Reptiles (moderate)
UPDATE public.musicians
SET bio_short = 'The Suburban Reptiles were one of New Zealand''s first two punk bands, alongside the Scavengers. The band was conceived in Auckland in late 1976 by students Simon Grigg and Brett Salter, after filmmaker David Blyth steered them away from jazz by showing them a review of the Sex Pistols. The early line-up included bassist William Pendergrast, singers Clare Elliot and Kim Smith, and drummer Des Edwards, an apprentice butcher. Their only show with that line-up, a late-night set in the University of Auckland''s student quadrangle, ended when a custodian cut the power after one song.'
WHERE slug = 'suburban-reptiles' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Auckland, Suburban Reptiles stepped onto the punk stage in 1976 as a band. Recording alongside imprints such as Vertigo Records, Suburban Reptiles carved out a lasting local following.');

-- Superette (lesser_known)
UPDATE public.musicians
SET bio_short = 'Superette were an indie rock band from Auckland, formed in 1993 by Ben Howe and Dave Mulcahy together with Greta Anderson, who had been members of the Jean-Paul Sartre Experience and of Fang, and signed to Flying Nun. After the Rosepig EP (1994) they released their only album, Tiger, in 1996, and were often compared to the Pixies. Howe later founded Arch Hill Recordings.'
WHERE slug = 'superette' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Auckland, Superette stepped onto the indie rock stage in 1993 as a band.');

-- Supergroove (moderate)
UPDATE public.musicians
SET bio_short = 'Supergroove are a funk rock group from Auckland, founded on New Year''s Eve 1989 and previously known as the Low-Down Dirty Blues Band. Their debut album, Traction, came out in 1994. Singer Che Fu and trumpeter Tim Stewart were dismissed before the second album, Backspacer, and the band split in 1997 before reforming in 2007. Che Fu went on to have a successful solo career.'
WHERE slug = 'supergroove' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Auckland, Supergroove stepped onto the funk rock stage in 1989 as a band. Moving across funk rock and rap rock, Supergroove anchored their catalogue with releases including Traction.');

-- Surf City (lesser_known)
UPDATE public.musicians
SET bio_short = 'Surf City are an indie band from Auckland, formed in Mt Roskill in 2004, blending shoegaze, space rock and melodic pop. They gained attention overseas and were signed by the German label Morr Music for release in America and Germany. After a self-titled EP (2008) they released albums in 2010 and 2013, and their final album, Jekyll Island, came out in 2015.'
WHERE slug = 'surf-city' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Auckland in the 2000s, Surf City built a signature sound in indie rock as a band.');

-- The Swingers (lesser_known)
UPDATE public.musicians
SET bio_short = 'The Swingers were a New Zealand rock and new wave band active from 1979 to 1982, formed from what remained of the Suburban Reptiles by Split Enz co-founder Phil Judd, together with bassist Wayne Stevens (Bones Hillman) and drummer Mark Hough. After "One Good Reason" reached the top 20, they moved to Australia in 1980. "Counting the Beat" topped the charts in both Australia and New Zealand, and they split up in 1982.'
WHERE slug = 'the-swingers' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Auckland, The Swingers stepped onto the rock stage in 1979 as a band.');

-- Tiki Taane (well_known)
UPDATE public.musicians
SET bio_short = 'Tiki Taane, born Nathan Tinorau in 1976, is a Christchurch musician, producer and live engineer who played in local metal bands while studying audio engineering. He became Salmonella Dub''s live sound engineer in 1996 and later a band member, writing "For the Love of It", a top 20 single, before going solo in 2007 after eleven years. His debut album Past, Present, Future went double platinum, and its single "Always on My Mind" reached number one, becoming the first digital single to go platinum and staying in the top 40 for 55 weeks. He has been Shapeshifter''s live sound engineer since their first gig in 1999, and has produced multi-platinum albums for Six60 and others.'
WHERE slug = 'tiki-taane' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Christchurch, Canterbury, Tiki Taane stepped onto the experimental music stage in 1991 as a producer. Weaving together experimental music and dub, Tiki Taane drew wide attention with tracks such as "Always on My Mind". Career milestones along the way include chart-topping releases and platinum-certified sales.');

-- Tadpole (moderate)
UPDATE public.musicians
SET bio_short = 'Tadpole are a rock band from Auckland. Guitarist Taisia Huckle and drummer Mareea Paterson formed them in June 1994, and the line-up changed many times along the way. Singer Renée Brennan and drummer Dean Lawton became stable members in the late 1990s, when the band released "For Me" and "Backdoor" (1999). Their debut album, The Buddhafinger (2000), was a hit, entering the New Zealand album chart at number two. They split up in late 2006 and reformed in March 2024.'
WHERE slug = 'tadpole' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Auckland, alternative rock band Tadpole first began releasing music in 1994. Recording alongside imprints such as Precise Digital, Tadpole carved out a lasting local following.');

-- Tahuna Breaks (lesser_known)
UPDATE public.musicians
SET bio_short = 'Tahuna Breaks were an Auckland band formed in January 2005, named after Tahuna Street where they first jammed, mixing reggae, soul and electro funk. They began as an instrumental group with Marty Greentree, Tim Gemmell, Jimi Winkle and saxophonist Kelsey Serjeant, gigging at a local bar.'
WHERE slug = 'tahuna-breaks' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Auckland, funk band Tahuna Breaks first began releasing music in 2005.');

-- Tall Dwarfs (moderate)
UPDATE public.musicians
SET bio_short = 'Tall Dwarfs are a New Zealand duo. Chris Knox and Alec Bathgate, both former members of Toy Love, formed them in 1981, and they were pioneers of lo-fi rock. Without a drummer, they used household objects and handclaps for percussion, alongside guitars, organs and a Casiotone. For years they released mostly EPs, starting with Three Songs (1981), and their first full-length album, Weeville, came out in 1990. Bands citing their influence include Guided by Voices, Superchunk and Neutral Milk Hotel.'
WHERE slug = 'tall-dwarfs' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Aotearoa New Zealand in the 1980s, Tall Dwarfs built a signature sound in lo-fi as a band. Moving across lo-fi and indie rock, Tall Dwarfs anchored their catalogue with releases including Three Songs.');

-- Dame Kiri Te Kanawa (iconic)
UPDATE public.musicians
SET bio_short = 'Dame Kiri Te Kanawa, a lyric soprano born in Gisborne in 1944, became one of New Zealand''s most celebrated opera singers. Adopted by Thomas and Nell Te Kanawa, she trained in Auckland under Sister Mary Leo, took the Mobil Song Quest in 1965 and went to London to study at the London Opera Centre. International recognition arrived in December 1971 with her Countess in Mozart''s Le nozze di Figaro at Covent Garden. Her career took her to the Metropolitan Opera, La Scala, Vienna and Sydney, with Mozart, Strauss, Verdi and Puccini at its centre. In 1981 she performed Handel at the royal wedding of Prince Charles and Lady Diana Spencer before a global television audience estimated at 600 million. She recorded Maria on Leonard Bernstein''s Grammy-winning 1984 West Side Story. After retiring from the stage in 2017 she moved home in 2021, and her foundation supports young New Zealand singers.'
WHERE slug = 'dame-kiri-te-kanawa' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Gisborne, Dame Kiri Te Kanawa stepped onto the opera stage in 1968 as an operatic soprano. Key recordings in Dame Kiri Te Kanawa''s discography include Le nozze di Figaro. Celebrated both locally and overseas, Dame Kiri Te Kanawa remains a defining name in modern New Zealand music.');

-- Inia Te Wiata (moderate)
UPDATE public.musicians
SET bio_short = 'Inia Te Wiata (1915–1971) was a Māori bass-baritone, film actor, carver and artist, born in Ōtaki and of Ngāti Raukawa ki te Tonga. His father died during the 1918 influenza epidemic, after which relatives raised him, and his first stage appearance came when he was seven. He went on to become one of the first Māori singers to build an operatic career on the international stage.'
WHERE slug = 'inia-te-wiata' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Representing Ōtaki, Wellington, Inia Te Wiata brings an opera voice to Aotearoa music as an operatic vocalist. Working in opera, Inia Te Wiata earned a dedicated audience across Aotearoa.');

-- Th' Dudes (moderate)
UPDATE public.musicians
SET bio_short = 'Th'' Dudes are a rock band from Auckland, formed in the late 1970s by students of Sacred Heart College, among them Dave Dobbyn, who took the band''s name from a comic strip in the NME. Their hits include "Walking in Light", "Be Mine Tonight", "Right First Time" and "Bliss". In 2006 they toured New Zealand again to mark Radio Hauraki''s 40th anniversary, selling a tour-only CD of demos and alternate versions. A royalties dispute with Stebbing Studios was settled in November 2008, and guitarist Ian Morris died in 2010.'
WHERE slug = 'th-dudes' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Auckland, Th'' Dudes stepped onto the rock stage in 1975 as a band. Listeners know Th'' Dudes for standout singles such as "Walking in Light".');

-- This Kind of Punishment (lesser_known)
UPDATE public.musicians
SET bio_short = 'This Kind of Punishment were a post-punk band formed in Stratford, Taranaki, in 1983 by brothers Peter and Graeme Jefferies after their earlier band, Nocturnal Projections, broke up. Their self-titled debut was recorded on a four-track borrowed from Chris Knox and released by Flying Nun in an edition of 1,000. A Beard of Bees (1984) was released by the band themselves with a larger line-up, and In the Same Room followed on Flying Nun in 1987.'
WHERE slug = 'this-kind-of-punishment' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Stratford, Taranaki, post-punk band This Kind of Punishment first began releasing music in 1983.');

-- Theia (moderate)
UPDATE public.musicians
SET bio_short = 'Theia, born Em-Haley Kukutai Walker in Christchurch and of Ngāti Tīpā and Waikato-Tainui descent, is an alt-pop artist. Her first major-label single, "Roam", came in 2016, and the EP Theia (2017) reached number three on the New Zealand album chart. She released the EP Not Your Princess in 2019 and the mixtape 99% Angel in 2020, and was nominated for three New Zealand Music Awards in 2017.'
WHERE slug = 'theia' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Christchurch, Canterbury, Theia stepped onto the pop stage in 2015 as a songwriter and vocalist. Key recordings in Theia''s discography include Theia and Not Your Princess.');

-- The Tigers (lesser_known)
UPDATE public.musicians
SET bio_short = 'The Tigers were a Wellington rock band formed in 1980, with Barry Saunders, keyboardist Wayne Mason, bassist Nick Theobald and drummer Mike Knapp. They toured the North Island in 1980 and 1981 and played the Sweetwaters festival. Their single "Heart Don''t Stop" was remembered for its provocative cover showing a naked breast.'
WHERE slug = 'the-tigers' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Wellington in the 1980s, The Tigers built a signature sound in rock as a band.');

-- Tiny Ruins (moderate)
UPDATE public.musicians
SET bio_short = 'Tiny Ruins began as the solo project of Auckland singer-songwriter Hollie Fullbrook, who recorded an EP with Lieven Scheerlink in 2010 and toured Europe. Her album Some Were Meant for Sea (2011) led to opening slots for Fleet Foxes and tours with Calexico and Beach House. With Cass Basil and Alexander Freer added to the line-up, the band released Brightly Painted One in 2014, which won Best Alternative Album at that year''s New Zealand Music Awards. All four of the band''s albums have been shortlisted for the Taite Music Prize.'
WHERE slug = 'tiny-ruins' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Auckland, indie folk band Tiny Ruins first began releasing music in 2009. Recording alongside imprints such as Spunk Records and Own Records, Tiny Ruins carved out a lasting local following.');

-- Benny Tipene (moderate)
UPDATE public.musicians
SET bio_short = 'Benny Tipene (born 1990 in Auckland) is a singer-songwriter who in 2007 formed the Palmerston North indie band The Nerines with classmates from Freyberg High School; at Smokefree Rockquest the band won a Future Recording Artist award. While travelling in Europe he switched to acoustic guitar, and after returning home he began performing acoustic songs. On New Zealand''s first series of The X Factor he was the last contestant to be eliminated, and his first single, "Walking on Water" (2013), entered the chart at number two and was certified platinum.'
WHERE slug = 'benny-tipene' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Manawatū-Whanganui, indie folk singer-songwriter Benny Tipene first began releasing music in 2009. Weaving together indie folk and pop, Benny Tipene drew wide attention with tracks such as "Walking on Water".');

-- Aaron Tokona (lesser_known)
UPDATE public.musicians
SET bio_short = 'Aaron Tokona (1975–2020) was a guitarist and singer of Ngāi Te Rangi and Ngāti Maniapoto descent, raised in Naenae, Lower Hutt, where performing in the Smokefree Rockquest launched his career. He recorded as AHoriBuzz and played with Weta, Cairo Knife Fight and Fly My Pretties.'
WHERE slug = 'aaron-tokona' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Tauranga, Bay of Plenty in the 2020s, Aaron Tokona built a signature sound in rock as a songwriter and vocalist.');

-- Tomorrow People (well_known)
UPDATE public.musicians
SET bio_short = 'Tomorrow People are a seven-piece reggae band from Wellington that began in 2010 as a studio project by four friends from the covers band Terakey, among them singer Liam Va''ai, bassist Lio Fili, keyboardist Tana Tupai and producer Avina Kelekolio. Once they posted original songs on YouTube, requests for live performances prompted them to bring in more members. Their first album, One (2012), went to number one in New Zealand and was certified gold; Bass & Bassinets followed in 2015, and in 2018 the EP BBQ Reggae also entered the chart at the top.'
WHERE slug = 'tomorrow-people' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Wellington, reggae band Tomorrow People first began releasing music in 2010. Standout entries in the catalogue include the album One and the track "BBQ". Critical and commercial highlights encompass chart-topping releases.');

-- Jon Toogood (moderate)
UPDATE public.musicians
SET bio_short = 'Jon Toogood (born 1971) is a singer and guitarist from Wellington who fronted Shihad, the band he formed in 1988 with his school friend Tom Larkin. In the mid-1990s he, Larkin and Nigel Regan of Head Like a Hole recorded two albums together as the side project SML, Is That It? (1995) and Mixdown (1996). From 2009 he led The Adults, a collaborative project with artists such as Tiki Taane, Julia Deans, Anika Moa, Shayne Carter and Ladi6, whose first album came out in 2011.'
WHERE slug = 'jon-toogood' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Associated with Wellington, Jon Toogood works in the alternative rock tradition as a songwriter and vocalist. Working between alternative rock and hard rock, Jon Toogood earned a dedicated audience across Aotearoa.');

-- Topp Twins (well_known)
UPDATE public.musicians
SET bio_short = 'The Topp Twins, Jools and Lynda Topp, born in 1958, were a sister duo of folk and country singers, comedians and activists who performed together from childhood and have worked as a comedy duo since the 1970s. Busking on Queen Street in Auckland in the 1980s, singing protest songs about issues such as Māori land rights at Bastion Point and a nuclear-free New Zealand, shaped their act. Openly lesbian since the 1970s, they advocated for homosexual law reform. They became famous for comic characters including Ken and Ken and Camp Mother and Camp Leader, and said they made themselves look ridiculous so audiences would laugh at them rather than at others.'
WHERE slug = 'topp-twins' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Huntly, Waikato in the 1980s, Topp Twins built a signature sound in comedy as a duo. Moving across comedy and country, Topp Twins anchored their catalogue with releases including Untouchable Girls.');

-- Toy Love (moderate)
UPDATE public.musicians
SET bio_short = 'Toy Love were a new wave and punk band from Dunedin, active from 1978 to 1980 and growing out of the punk group The Enemy. The line-up featured singer Chris Knox, guitarist Alec Bathgate, bassist Paul Kean, drummer Mike Dooley and keyboardist Jane Walker. They had three top 30 singles and an album that reached number four, and they are often regarded as forerunners of the Dunedin sound.'
WHERE slug = 'toy-love' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Dunedin, Otago, Toy Love stepped onto the alternative rock stage in 1978 as a band. Working between alternative rock and punk rock, Toy Love earned a dedicated audience across Aotearoa.');

-- TrinityRoots (lesser_known)
UPDATE public.musicians
SET bio_short = 'TrinityRoots are a Wellington band whose stripped-back, soul and jazz-influenced grooves build to emotional crescendos, though they are often grouped with New Zealand reggae. Like Fat Freddy''s Drop, they built a loyal following through live shows, playing with Ben Harper, Lee Scratch Perry and local acts such as Salmonella Dub. Their song "Little Things" featured in an episode of the cartoon bro''Town.'
WHERE slug = 'trinityroots' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Wellington, rock band TrinityRoots first began releasing music in 1998.');

-- TrueBliss (moderate)
UPDATE public.musicians
SET bio_short = 'TrueBliss were a pop girl group from New Zealand, put together in April 1999 on the TVNZ television show Popstars. They were the first act created through the Popstars format, which later spread to other countries. The five members became overnight stars with their number one single "Tonight". The group was made up of Megan Alatini, Carly Binding, Erika Takacs, Keri Harper and Joe Cotton.'
WHERE slug = 'truebliss' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Aotearoa New Zealand, pop band TrueBliss first began releasing music in 1999. Recording alongside imprints such as Sony BMG, TrueBliss carved out a lasting local following.');

-- Truth (moderate)
UPDATE public.musicians
SET bio_short = 'Truth are a dubstep duo from Christchurch made up of Andre Fernandez and Tristan Roake, formed in 2007 and known for a deep, dark, heavy sound built on basslines and drops, drawing on dub, reggae, drum and bass and hip hop. They have toured North America, Europe, Latin America and Australasia, playing festivals such as Shambhala and Outlook, and are now based between Portland, Oregon, and Christchurch.'
WHERE slug = 'truth' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Christchurch, Canterbury, dubstep duo Truth first began releasing music in 2007. Recording alongside imprints such as Deep Medi and Deep Dark & Dangerous, Truth carved out a lasting local following.');

-- The Tutts (lesser_known)
UPDATE public.musicians
SET bio_short = 'The Tutts were a five-piece rock band from Auckland led by singer and synth player Scott Allen. Their first single, "K" (2006), was used as a promo song by the music channel C4 and was nominated for Single of the Year at the 2007 New Zealand Music Awards. They supported The Strokes in New Zealand, played the Auckland Big Day Out in 2007 and 2009, and released their only album, Get in the Club, in 2008.'
WHERE slug = 'the-tutts' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Auckland in the 2000s, The Tutts built a signature sound in rock as a band.');

-- Two Lane Blacktop (lesser_known)
UPDATE public.musicians
SET bio_short = 'Two Lane Blacktop were a Wellington hard rock band active from 2001 to 2003, named after the 1971 film and writing all their songs about movies. With Matt Harrop, Luke Hutching, Phil Smiley and Pip Brown, they drew on proto-punk bands like The Stooges and were often compared with The Datsuns.'
WHERE slug = 'two-lane-blacktop' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Wellington in the 2000s, Two Lane Blacktop built a signature sound in hard rock as a band.');

-- Ulcerate (well_known)
UPDATE public.musicians
SET bio_short = 'Ulcerate are a New Zealand technical death metal band formed in 2000 by Michael Hoggard on guitar and Jamie Saint Merat on drums, at first called Bloodwreath, and they have released seven studio albums. Their music is known for dissonance, shifting time signatures and intricate structures, and they are regarded as one of the country''s leading extreme metal acts, having toured widely across North America and Europe and drawn comparisons with Neurosis and Gorguts. Following early demo recordings, they signed to Neurotic Records in 2006.'
WHERE slug = 'ulcerate' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Auckland, Ulcerate stepped onto the technical death metal stage in 2000 as a band. Recording alongside imprints such as Neurotic Records and Deepsend, Ulcerate carved out a lasting local following. The story intersects with wider Aotearoa music circles including Mark Seeney and Jared Commerer.');

-- Unity Pacific (lesser_known)
UPDATE public.musicians
SET bio_short = 'Unity Pacific is the performing name of Tigilau Ness (born 1955), a Niuean New Zealand reggae musician and activist. In 1971 he was expelled from Mt Albert Grammar for refusing to cut off his afro, and he helped found the Polynesian Panthers, taking part in protests against the 1981 Springbok Tour and at Bastion Point. In 1985 he formed the Unity Reggae Band, and his first album, From Street to Sky, came out in 2003. At the 2009 Pacific Music Awards he received a lifetime achievement award, and he is the father of Che Fu.'
WHERE slug = 'unity-pacific' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Representing Aotearoa New Zealand, Unity Pacific brings a reggae voice to Aotearoa music as a musician.');

-- Unknown Mortal Orchestra (well_known)
UPDATE public.musicians
SET bio_short = 'Unknown Mortal Orchestra are a psychedelic rock band from Auckland, now based in Portland, Oregon. They are led by multi-instrumentalist Ruban Nielson, formerly of The Mint Chicks, alongside his brother Kody Nielson and bassist Jacob Portrait. After moving to America, Nielson started the project in 2009, and in 2010 he anonymously uploaded "Ffunny Ffrends" to Bandcamp, where blogs such as Pitchfork quickly picked it up. Fat Possum Records released the band''s acclaimed debut album in 2011, and it won the Taite Music Prize the following year. Since then the band has become one of New Zealand''s best-known psychedelic rock exports.'
WHERE slug = 'unknown-mortal-orchestra' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Auckland in the 2000s, Unknown Mortal Orchestra built a signature sound in psychedelic rock as a band. Recording alongside imprints such as Fat Possum Records and Jagjaguwar, Unknown Mortal Orchestra carved out a lasting local following. The story intersects with wider Aotearoa music circles including Julien Ehrlich and Greg Rogove.');

-- Upper Hutt Posse (moderate)
UPDATE public.musicians
SET bio_short = 'Upper Hutt Posse are a hip hop group formed in the town of Upper Hutt in 1985, among the earliest in New Zealand, and known for fusing rap and reggae sung in both English and Māori. Members have included DLT, Dean "Te Kupu" Hapeta and Teremoana Rapley. Signed to Jayrem, they released "E Tū" in 1988 and their debut album, Against the Flow, the following year. "Ragga Girl" featured on the soundtrack of Once Were Warriors, and later albums such as Mā Te Wā (2000) drew increasingly on te reo Māori, with Te Reo Māori Remixes winning a Tui Award.'
WHERE slug = 'upper-hutt-posse' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Wellington, reggae band Upper Hutt Posse first began releasing music in 1985. Moving across reggae and rap fusion, Upper Hutt Posse anchored their catalogue with releases including Against The Flow.');

-- Margaret Urlich (well_known)
UPDATE public.musicians
SET bio_short = 'Margaret Urlich (1965–2022) was a New Zealand singer who started out fronting the new wave band Peking Man, winners of the Shazam! Battle of the Bands in 1984 and responsible for the number one hit "Room That Echoes"; she later sang with When the Cat''s Away. She moved to Australia in 1988 and recorded her first solo album, Safety in Numbers, in Sydney. Released in 1989, it earned her the Breakthrough Artist award at the 1991 ARIA Awards, and Chameleon Dreams followed in 1992. With more than 400,000 albums sold, she ranks among the most successful recording artists New Zealand has produced.'
WHERE slug = 'margaret-urlich' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Auckland, rock vocalist Margaret Urlich first began releasing music in 1985. Moving across rock and pop, Margaret Urlich anchored their catalogue with releases including Chameleon Dreams. Releases through Columbia Records and CBS helped carry Margaret Urlich''s work to wider audiences.');

-- Rosita Vai (moderate)
UPDATE public.musicians
SET bio_short = 'Rosita Vai (born 1981 in Wellington) is a pop and soul singer who won New Zealand Idol''s second season in 2005, the only contestant in the show''s history never to land in the bottom three. Partly raised by her grandmother, she sang at church as a child and learned to play piano at seven. At 13 she won a scholarship that allowed her to study classical singing at Westlake Girls High School on Auckland''s North Shore, and she later studied performing arts at the University of Auckland before leaving to pursue songwriting.'
WHERE slug = 'rosita-vai' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Wellington, pop vocalist Rosita Vai first began releasing music in 2005. Working between pop and soul, Rosita Vai earned a dedicated audience across Aotearoa.');

-- Peter van der Fluit (moderate)
UPDATE public.musicians
SET bio_short = 'Peter van der Fluit (born 1963) is an Auckland musician, composer and producer who co-founded the band Screaming Meemees while at Rosmini College, alongside classmates Tony Drumm, Michael O''Neill and Laurence Landwer-Johan. The band''s song "See Me Go" became the first single by a New Zealand artist to enter the chart at number one, and the group closed the 1983 Sweetwaters Music Festival before disbanding. He later earned a master''s degree in music from the University of Auckland, formed the indie pop band Magik Roundabout in London, and is now creative director at Liquid Studios.'
WHERE slug = 'peter-van-der-fluit' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Auckland, Peter van der Fluit stepped onto the post-punk stage in 1980 as a composer. Working between post-punk and new wave, Peter van der Fluit earned a dedicated audience across Aotearoa.');

-- The Veils (moderate)
UPDATE public.musicians
SET bio_short = 'The Veils are a New Zealand and English indie rock band led by singer and songwriter Finn Andrews, who was born in London and raised in Auckland, and is the son of Barry Andrews, a musician with XTC and Shriekback. Demos he sent to record companies when he was 16 led to invitations to return to London, and the band''s debut album was The Runaway Found.'
WHERE slug = 'the-veils' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Auckland, alternative rock band The Veils first began releasing music in 2001. Recording alongside imprints such as Rough Trade Records and Blanco y Negro Music, The Veils carved out a lasting local following.');

-- The Verlaines (moderate)
UPDATE public.musicians
SET bio_short = 'The Verlaines are a rock band from Dunedin. Graeme Downes formed them in 1981, alongside Craig Easton and Anita Pillai, with Phillip Higham and Greg Kerr also in the early line-up, and the band took its name from the French poet Paul Verlaine. A key early act for Flying Nun Records and the Dunedin sound, their debut came on the Dunedin Double EP, and over the following decades they released ten albums.'
WHERE slug = 'the-verlaines' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Dunedin, Otago in the 1980s, The Verlaines built a signature sound in post-punk as a band. Working between post-punk and Dunedin sound, The Verlaines earned a dedicated audience across Aotearoa.');

-- Villainy (moderate)
UPDATE public.musicians
SET bio_short = 'Villainy are a rock band from Auckland, formed in 2010 out of the group Inverse Order, with singer and guitarist Neill Fraser, Thom Watts on lead guitar, bassist James Dylan and drummer Dave Johnston. Their debut single, "Alligator Skin" (2011), topped the Radioscope rock chart, as did "Gather Yourselves" the following year, and in 2012 they were the sole support act for Incubus on its New Zealand arena shows. Their first album, Mode. Set. Clear., was produced by Tom Larkin. They have won the New Zealand Music Award for Best Rock Album or Artist three times, and have shared stages with AC/DC and The Offspring.'
WHERE slug = 'villainy' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Auckland in the 2010s, Villainy built a signature sound in rock as a band. Working in rock, Villainy earned a dedicated audience across Aotearoa.');

-- Voom (lesser_known)
UPDATE public.musicians
SET bio_short = 'Voom are an Auckland indie pop band formed in 1993, led by singer and guitarist Buzz Moller, the only remaining original member. They have long been favourites on Auckland student radio with songs such as "Beth" and "Relax", and are signed to Lil'' Chief Records.'
WHERE slug = 'voom' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Auckland in the 1990s, Voom built a signature sound in indie pop as a band.');

-- Miho Wada (moderate)
UPDATE public.musicians
SET bio_short = 'Miho Wada is a Japanese-born jazz flautist and saxophonist who began piano lessons at four and moved to Burnside, Christchurch, with her family in 1995, when her rugby- and yachting-loving father chose New Zealand. She took up the flute after her new piano teacher introduced her to the instrument. She studied at Trinity College of Music in London and founded Miho''s Jazz Orchestra, which has toured internationally. Her rapid playing earned her the nickname "the flute ninja".'
WHERE slug = 'miho-wada' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Associated with Aotearoa New Zealand, Miho Wada works in the jazz tradition as a musician. Working in jazz, Miho Wada earned a dedicated audience across Aotearoa.');

-- Stan Walker (iconic)
UPDATE public.musicians
SET bio_short = 'Stan Walker (born 1990) is a singer, actor and television personality with Australian and New Zealand roots, whose whakapapa is Tūhoe, Ngāi Te Rangi and Ngāti Porou and who was raised on a marae in Mount Maunganui. In 2009 he won the seventh season of Australian Idol and signed with Sony Music Australia. Featuring the hit "Black Box", his debut album Introducing Stan Walker peaked at number three in Australia and number two in New Zealand, where it achieved triple platinum status. His follow-up, From the Inside Out (2010), carried the singles "Unbroken" and "Choose You" and went to the top of the album chart at home, with Let the Music Play following in 2011. He has collected five New Zealand Music Awards, sat on the judging panel for the first two seasons of The X Factor NZ, and appeared in the films Mt Zion (2013) and Born to Dance (2015). Te Arohanui, released in 2021, was his first album performed entirely in te reo Māori.'
WHERE slug = 'stan-walker' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Aotearoa New Zealand, pop vocalist Stan Walker first began releasing music in 2009. Weaving together pop and contemporary R&B, Stan Walker drew wide attention with tracks such as "Black Box". Critical and commercial highlights encompass Aotearoa Music Awards honours and chart-topping releases. Backed by further acclaim including platinum-certified sales, Stan Walker stands among Aotearoa New Zealand''s most internationally recognised musical exports.');

-- Bunny Walters (well_known)
UPDATE public.musicians
SET bio_short = 'Bunny Walters (1953–2016), a singer of Ngāi Te Rangi descent from Katikati, scored a string of New Zealand hits during the 1970s, the best remembered being "Brandy" and, alongside it, "Take the Money and Run". At a 1969 talent contest held at the Rotorua Soundshell he finished runner-up behind Tui Fox, and his debut single, "Just Out of Reach", appeared that same year. He sang at Expo 70 in Osaka and was invited to go back to Japan afterwards. In 1986 he was New Zealand''s entrant in the ABU Popular Song Contest, taking the title with "Taken by Love".'
WHERE slug = 'bunny-walters' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Katikati, Bay of Plenty, pop vocalist Bunny Walters first began releasing music in 1969. Listeners know Bunny Walters for standout singles such as "Brandy". Releases through Impact helped carry Bunny Walters''s work to wider audiences.');

-- Dean Wareham (moderate)
UPDATE public.musicians
SET bio_short = 'Dean Wareham (born 1963 in Wellington) is a musician and actor who co-founded the American band Galaxie 500 in 1987. He left that band in 1991 and formed Luna, and later recorded with his wife Britta Phillips, also of Luna, under the name Dean & Britta, writing scores for Noah Baumbach films such as The Squid and the Whale. He put out a solo album in 2014 and brought Luna back together in 2015.'
WHERE slug = 'dean-wareham' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Aotearoa New Zealand, Dean Wareham stepped onto the dream pop stage in 1987 as a songwriter and vocalist. Working between dream pop and slowcore, Dean Wareham earned a dedicated audience across Aotearoa.');

-- The Warratahs (lesser_known)
UPDATE public.musicians
SET bio_short = 'The Warratahs are a long-running Wellington band playing country rock and Americana. They are led by singer and guitarist Barry Saunders, and early members included keyboardist Wayne Mason and fiddler Nik Brown. They have toured with artists such as Bob Dylan and Lucinda Williams, won Best Country Album at the 2016 New Zealand Music Awards for Runaway Days, and in 2025 were inducted into New Zealand''s Music Hall of Fame.'
WHERE slug = 'the-warratahs' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Wellington in the 1980s, The Warratahs built a signature sound in rock as a band.');

-- Darren Watson (well_known)
UPDATE public.musicians
SET bio_short = 'Whanganui-born Darren Watson is a blues singer, songwriter and guitarist who started out playing drums and trumpet before taking up the guitar, performing in bars while still a student at Hutt Valley High School. Together with harmonica player Terry Casey he formed Chicago Smoke Shop in 1985, a band that made two albums which charted, and from 1987 to 1990 it opened New Zealand shows for Robert Cray, Koko Taylor and George Thorogood. His debut solo blues record, King Size (2002), earned a Best Roots Album nomination, and "All Going Wrong" won the blues category of the International Songwriting Competition in 2009.'
WHERE slug = 'darren-watson' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Whanganui, Manawatū-Whanganui, Darren Watson stepped onto the blues stage in 1985 as a songwriter and vocalist. Recording alongside imprints such as Pagan Records NZ and Red Rocks Records, Darren Watson carved out a lasting local following.');

-- Waves (moderate)
UPDATE public.musicians
SET bio_short = 'Waves were an Auckland folk rock band that grew out of the acoustic trio Rosewood, once including Geoff Chunn, later of Split Enz. Their self-titled 1975 album reached number seven and became a collector''s item. A second album recorded in 1976 was rejected by their label, which later erased the tapes, and the band split in 1977. A surviving rough mix was released in 2013 as Misfit.'
WHERE slug = 'waves' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Auckland, folk rock band Waves first began releasing music in 1974. Key recordings in Waves''s discography include Waves and Misfit.');

-- Hayley Westenra (iconic)
UPDATE public.musicians
SET bio_short = 'Classical crossover singer Hayley Westenra was born in Christchurch in 1987 into a musical family: her grandmother sang and her grandfather played piano and accordion. She started performing at the age of six, took up violin, piano and guitar, and had more than 40 stage appearances behind her by the time she was 11. After she recorded a demo album at 12, Universal New Zealand signed her and arranged lessons with Dame Malvina Major. International fame came with Pure (2003), made for Decca, which went to number one on the UK classical chart and sold over two million copies worldwide, ranking among the quickest-selling albums ever released in New Zealand. She is among the youngest people to serve as a UNICEF ambassador and sings in more than a dozen languages, among them Māori, Irish, Welsh and Japanese.'
WHERE slug = 'hayley-westenra' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Christchurch, Canterbury, classical vocalist Hayley Westenra first began releasing music in 1998. Moving across classical and country, Hayley Westenra anchored their catalogue with releases including Pure. Career milestones along the way include chart-topping releases. Celebrated both locally and overseas, Hayley Westenra remains a defining name in modern New Zealand music.');

-- Weta (lesser_known)
UPDATE public.musicians
SET bio_short = 'Weta were a Wellington rock band formed in 1995, supporting touring acts including Everclear, Foo Fighters and Soundgarden. In 1997 guitarist Aaron Tokona filled in for The Superjesus in Adelaide but turned down a full-time place to stay with Weta.'
WHERE slug = 'weta' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Wellington, rock band Weta first began releasing music in 1995.');

-- When the Cat's Away (moderate)
UPDATE public.musicians
SET bio_short = 'When the Cat''s Away are a female vocal group from New Zealand, formed in 1985 at the New Zealand Music Awards by Annie Crummer and Debbie Harwood together with Kim Willoughby, Dianne Swann and Margaret Urlich, who wanted to sing songs they loved together in harmony. They are remembered above all for their version of "Melting Pot", which was a number one hit in 1988, and in 2021 the group was inducted into New Zealand''s Music Hall of Fame.'
WHERE slug = 'when-the-cats-away' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Auckland, pop band When the Cat''s Away first began releasing music in 1985. Listeners know When the Cat''s Away for standout singles such as "Melting Pot".');

-- Annie Whittle (lesser_known)
UPDATE public.musicians
SET bio_short = 'Annie Whittle (born around 1947) is a singer and actress, born in Britain and based in New Zealand, whose singing career lasted three decades. She played Barbara Heywood on the soap Shortland Street for four years, and her film roles include The World''s Fastest Indian (2005) and, later, Bellbird (2019).'
WHERE slug = 'annie-whittle' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Representing Aotearoa New Zealand, Annie Whittle contributes to Aotearoa New Zealand''s music landscape as a vocalist.');

-- Gin Wigmore (iconic)
UPDATE public.musicians
SET bio_short = 'Gin Wigmore, born Virginia Wigmore in 1986, is an Auckland singer and songwriter known for her high, raspy voice and a blend of blues, soul and rock. Inspired by David Gray, she wrote her first song at 14. Her hit "Under My Skin" featured in an Air New Zealand advertising campaign, and in 2009 she sang on Smashproof''s number one "Brother". She has released five albums. Holy Smoke (2009), recorded with Ryan Adams''s band The Cardinals, was followed by Gravel & Wine (2011), made with producer Butch Walker after a trip through the American South, and Blood to Bone (2015), then Ivory (2018) and Beautiful Mess (2026). The first three topped the New Zealand album chart, and "Oh My" reached number four and became the theme of the TV series The Almighty Johnsons. Songs such as "Black Sheep" and "Kill of the Night" have been widely used in American television shows and commercials.'
WHERE slug = 'gin-wigmore' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Auckland, Gin Wigmore stepped onto the blues rock stage in 2008 as a singer-songwriter. Weaving together blues rock and pop rock, Gin Wigmore drew wide attention with tracks such as "Brother". Releases through Island Records and Dangerbird Records helped carry Gin Wigmore''s work to wider audiences. Celebrated both locally and overseas, Gin Wigmore remains a defining name in modern New Zealand music.');

-- Pere Wihongi (moderate)
UPDATE public.musicians
SET bio_short = 'Pere Wihongi, born in 1993 or 1994 and sometimes known simply as PERE, is a musician, voice actor, choreographer and kapa haka performer, and a member of the award-winning groups Maimoa and Te Kākano. Raised in Herekino, she moved to Auckland at the age of nine and attended a Māori immersion school in Māngere, where she won the Ngā Manu Kōrero speech competition. She later trained at South Seas Film and Television School and worked as a television reporter.'
WHERE slug = 'pere-wihongi' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Out of Aotearoa New Zealand, kapa haka musician Pere Wihongi has shaped a distinct corner of the local scene. Working in kapa haka, Pere Wihongi earned a dedicated audience across Aotearoa.');

-- Pixie Williams (moderate)
UPDATE public.musicians
SET bio_short = 'Pixie Williams (1928–2013), born Pikiteora Williams at Mohaka in Hawke''s Bay and of Ngāti Kahungunu descent, was a singer best known for "Blue Smoke". Recorded in 1949, it was the first single produced locally in New Zealand. At 17 she moved to Wellington, where she worked in a factory and lived at the YWCA hostel. In 2019 she was inducted into New Zealand''s Music Hall of Fame.'
WHERE slug = 'pixie-williams' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Representing Aotearoa New Zealand, Pixie Williams contributes to Aotearoa New Zealand''s music landscape as a vocalist. Listeners know Pixie Williams for standout singles such as "Blue Smoke".');

-- Martin Winch (moderate)
UPDATE public.musicians
SET bio_short = 'Martin Winch (1949–2011) was a guitarist and composer born in Nottingham, England, who moved with his family to Auckland''s North Shore in 1963. He played in Auckland club bands such as The Crypt, and in the late 1970s he worked in Wellington with the 1860 Band and the Rodger Fox Big Band. Over the following decades he became a sought-after session and backing musician, supporting visiting stars such as Randy Crawford and Shirley Bassey. His best-known album, Espresso Guitar, arranged and produced by pianist Carl Doy, sold more than 80,000 copies in New Zealand and spent several weeks at number one.'
WHERE slug = 'martin-winch' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Representing Aotearoa New Zealand, Martin Winch contributes to Aotearoa New Zealand''s music landscape as a composer.');

-- Working With Walt (lesser_known)
UPDATE public.musicians
SET bio_short = 'Working With Walt were a Dunedin band of the 1980s featuring Rob Hellriegel on guitar, Jan Hellriegel on piano, Mark Petersen on guitar, David Wood on bass and Neil Moorhouse on drums. The group had disbanded by the late 1980s, after which Jan Hellriegel pursued a solo career and David Wood helped form Straitjacket Fits.'
WHERE slug = 'working-with-walt' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Tracing roots to Dunedin, Otago, band Working With Walt first came to notice in 1983.');

-- Dion Workman (lesser_known)
UPDATE public.musicians
SET bio_short = 'Dion Workman is a New Zealand musician who played in the mid-1990s Auckland trio Thela alongside Rosy Parlane and Dean Roberts. When Thela ended, he and Parlane moved to Melbourne and recorded together as Parmentier, also founding the label Sigma Editions. Later based in New York, he won the Max Brand Prize in 2003 for his composition Ching.'
WHERE slug = 'dion-workman' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Representing Aotearoa New Zealand, Dion Workman contributes to Aotearoa New Zealand''s music landscape as a musician.');

-- Wreck Small Speakers On Expensive Stereos (lesser_known)
UPDATE public.musicians
SET bio_short = 'Wreck Small Speakers on Expensive Stereos were a duo from Dunedin made up of singer-guitarists Michael Morley and Richard Ram, who released numerous cassettes on their own labels, Wrecked Music and Every Secret Thing, in the early 1980s. Flying Nun issued their River Falling Love EP in 1986, and it was reissued in 1993 with bonus tracks, some featuring Denise Roughan of Look Blue Go Purple.'
WHERE slug = 'wreck-small-speakers-on-expensive-stereos' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Dunedin, Otago, noise rock band Wreck Small Speakers On Expensive Stereos first began releasing music in 1980.');

-- The Yandall Sisters (lesser_known)
UPDATE public.musicians
SET bio_short = 'The Yandall Sisters were a popular vocal group of New Zealand-born Samoan sisters active in the 1970s, made up of Caroline, Mary and Adele Yandall, who were later joined by Pauline. Their father, who came from Samoa in 1946, shared his love of gospel music with his daughters, and singing competitions held through Sunday school led to their first recordings in 1966.'
WHERE slug = 'the-yandall-sisters' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Representing Aotearoa New Zealand, The Yandall Sisters contributes to Aotearoa New Zealand''s music landscape as a musician.');

-- Yulia (moderate)
UPDATE public.musicians
SET bio_short = 'Yulia is a Russian-born classical crossover singer based in New Zealand. Her first solo album, Into the West, was certified platinum within a week of release, and she became the first female vocalist in the country to have two number one albums in a row. She won two New Zealand Music Awards, including Best Female Solo Artist, and was the support act for Amici Forever and Russell Watson on sold-out tours in Tokyo.'
WHERE slug = 'yulia' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Emerging out of Russell, Northland in the 2000s, Yulia built a signature sound in classical crossover as a vocalist. Standout entries in the catalogue include the album Into The West and the track "Into the West".');

-- Yumi Zouma (well_known)
UPDATE public.musicians
SET bio_short = 'Yumi Zouma are a Christchurch alternative pop band of Christie Simpson, Josh Burgess, Charlie Ryder and Olivia Campion, named after two friends who encouraged them to write together. They had played concerts together in Christchurch but only began writing as a group after several members moved overseas, collaborating by email following the Christchurch earthquake. The early material drew blog attention, and the American label Cascine signed them before they had played a live show. They released two EPs in 2014 and 2015, then the albums Yoncalla (2016), Willowbank (2017) and Truth or Consequences (2020), the last after signing to Polyvinyl.'
WHERE slug = 'yumi-zouma' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Rooted in Christchurch, Canterbury, Yumi Zouma stepped onto the alternative pop stage in 2014 as a band. Weaving together alternative pop and dream pop, Yumi Zouma drew wide attention with tracks such as "Keep It Close To Me". Releases through Polyvinyl Record Co and PIAS Group helped carry Yumi Zouma''s work to wider audiences.');

-- Zed (moderate)
UPDATE public.musicians
SET bio_short = 'Zed are a Christchurch rock band formed in 1996 as Supra by Cashmere High School students Ben Campbell, Nathan King and Adrian Palmer, adding guitarist Andrew Lynch in 2000. Their debut album Silencer (2000) topped the New Zealand chart, and This Little Empire (2003) reached number three, with top ten singles including "Glorafilia" and "Renegade Fighter". They toured Australasia and America before splitting in 2004, and have reunited periodically since.'
WHERE slug = 'zed' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Christchurch, Canterbury, rock band Zed first began releasing music in 1996. Standout entries in the catalogue include the album Silencer and the track "Glorafilia".');

-- Zowie (moderate)
UPDATE public.musicians
SET bio_short = 'Zowie, born Zoe Fleury around 1986, is an Auckland-raised singer, songwriter and drummer whose father, Johnny Fleury, is a musician. She started on drums at 11, later studying music and audio at MAI, the institute in New Zealand, where she and Maeve Munro formed the punk rock duo The Bengal Lights. Until 2010 she performed as Bionic Pixie. Her debut single "Broken Machine" reached the top ten, and her first album, Love Demolition (2012), reached number 31. She has supported Katy Perry, The Kills and Peaches at their shows.'
WHERE slug = 'zowie' AND (bio_short IS NULL OR btrim(bio_short) = '' OR bio_short = 'Hailing from Auckland, synthpop singer-songwriter Zowie first began releasing music in 2007. Weaving together synthpop and new wave, Zowie drew wide attention with tracks such as "Broken Machine".');

COMMIT;
