-- Migration 092 : mardi = intervalles 4 × 4 min sur le tapis, zone 2 du lundi et du vendredi à 30 min
--
-- Le user (04/12/2026), par QCM : une séance plus dure par semaine, « 4x4 min sur le tapis ok », le
-- mardi ; zone 2 du lundi et du vendredi à 30 min dès lundi. Ses mots : « je préfère des séances
-- intenses et courtes que longues et boring » ; sur le tapis à 3 %, « 6 km/h et franchement c'est
-- assez facile […] pas vraiment essoufflé » → les notes de zone 2 disent de monter la vitesse.
--
-- Où vit la séance dure : un BLOC CARDIO neuf (chrono, tap, clôture de séance comme les autres), pas
-- une case à cocher. Conséquence : le compteur de la semaine additionne tous les blocs cardio, il
-- compte donc des minutes de CARDIO (libellé de l'app changé dans le même commit) :
-- 30 + 40 + 20 + 40 + 30 = 160 min, dont 120 de zone 2 et 40 de séance 4 × 4 (16 dures).
-- Ligne neuve et pas l'ancien bloc renommé : son log (40 min de zone 2) se lirait comme un 4 × 4
-- fait. Ce log rejoint le bloc du jeudi (même séance : tapis 40 min), comme la 088 l'a fait pour la
-- nage, puis l'ancien bloc part (cardio_block_logs est en ON DELETE CASCADE).
-- Même durée qu'avant (40 min) : zéro minute en plus le mardi, +10 min le lundi et le vendredi.
-- Format : 4 × 4 min à 90-95 % de la FC max, 3 min de récup active (Helgerud 2007, Med Sci Sports
-- Exerc 39:665 ; essais à 3 séances par semaine, une seule par semaine est une extrapolation).
-- Marche rapide, pas de course : zéro impact.

-- 1. Mardi : le log de l'ancien bloc rejoint le jeudi, le bloc 4 × 4 entre
UPDATE cardio_block_logs SET cardio_block_id = 'a3efa16a-ab31-4939-b6c7-eaa58475ace9'
 WHERE cardio_block_id = '47a828da-0146-470f-87eb-aa8408ddc655';
DELETE FROM cardio_blocks WHERE id = '47a828da-0146-470f-87eb-aa8408ddc655';

INSERT INTO cardio_blocks (program_day_id, name, duration_minutes, order_index, notes, duration_target_max_minutes, progression_step_minutes)
SELECT id, 'Intervalles 4 × 4 (dur)', 40, 1,
       'Le matin, sur le tapis, pente 3 %, sans te tenir aux barres. Lance le chrono en montant, les minutes se lisent sur le tapis. 0 à 10 : échauffement à 6 km/h, les 2 dernières minutes à 7. DUR de 10 à 14, de 17 à 21, de 24 à 28, de 31 à 35 : la marche la plus rapide que tu tiens 4 min SANS COURIR, départ 7,5 km/h. Le bon réglage : à la fin des 4 min tu ne peux plus dire que 2 ou 3 mots. Encore une phrase entière → +0,5 à l''intervalle suivant. Entre deux : 3 min à 5 km/h, le souffle redescend. 35 à 40 : retour au calme à 5 km/h. Dur, pas à fond : si tu ne finis pas le 3e, tu es parti trop vite. Note la vitesse tenue dans les notes du bloc, tu repars de là la semaine suivante. Si à 8 km/h tu fais encore des phrases : dis-le, on change d''outil. STOP : douleur ou serrement dans la poitrine, vertige, palpitations. Tibia, mollet ou tendon d''Achille qui tire : tu baisses la vitesse, tu ne forces pas dessus.',
       40, 1
  FROM program_days
 WHERE program_id = '0ab65b42-5e7f-4f63-9f3a-9d112fd0d8e3' AND day_of_week = 2;

UPDATE program_days SET name = 'Tapis 4 × 4 + sauna à 11h',
       notes = 'Le matin : 40 min de tapis, dont 4 intervalles de 4 min durs (la séance qui fait monter le cœur). 11h : sauna seul au centre, 2 × 15 min, douche fraîche entre les deux, un demi-litre d''eau, pas d''alcool, sortir au premier vertige. Retour vers 12h15, repas.'
 WHERE program_id = '0ab65b42-5e7f-4f63-9f3a-9d112fd0d8e3' AND day_of_week = 2;

-- 2. Zone 2 du lundi et du vendredi : 20 → 30 min
UPDATE cardio_blocks
   SET duration_minutes = 30, duration_target_max_minutes = 30,
       notes = 'Juste après la séance, 30 min d''UN SEUL bloc sur le tapis, pente 3 %. Souffle qui laisse parler en phrases mais pas chanter : si tu peux chanter, +0,5 km/h (6 km/h est devenu facile). Même chose chaque fois : tu ne réfléchis pas, tu le fais.'
 WHERE id = 'f71c9a1f-3d51-42aa-8bdd-dcc570c36438';
UPDATE cardio_blocks
   SET duration_minutes = 30, duration_target_max_minutes = 30,
       notes = 'Juste après la séance, 30 min d''UN SEUL bloc sur le tapis, pente 3 %. Souffle qui laisse parler en phrases mais pas chanter : si tu peux chanter, +0,5 km/h. Dernière dose de la semaine.'
 WHERE id = 'b2782dc7-59dd-4abf-92cd-433c6a03b046';

UPDATE program_days
   SET notes = replace(replace(notes, 'Puis 20 min de zone 2', 'Puis 30 min de zone 2'), '~60 min', '~70 min')
 WHERE program_id = '0ab65b42-5e7f-4f63-9f3a-9d112fd0d8e3' AND day_of_week = 1;
UPDATE program_days
   SET notes = replace(replace(notes, 'puis 20 min de zone 2', 'puis 30 min de zone 2'), '~55 min', '~65 min')
 WHERE program_id = '0ab65b42-5e7f-4f63-9f3a-9d112fd0d8e3' AND day_of_week = 5;

-- 3. Jeudi : les 40 min restent, la vitesse monte si c'est trop facile
UPDATE cardio_blocks
   SET notes = 'Le matin, au créneau de la muscu. 40 min d''UN SEUL bloc sur le tapis, pente 3 %. Souffle qui laisse parler en phrases mais pas chanter : si tu peux chanter, +0,5 km/h. Le plafond du programme : ne pas dépasser 40 min.'
 WHERE id = 'a3efa16a-ab31-4939-b6c7-eaa58475ace9';
