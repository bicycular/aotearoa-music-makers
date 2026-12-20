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
