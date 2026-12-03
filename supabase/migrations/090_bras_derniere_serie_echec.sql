-- Migration 090 : bras, la dernière série va à l'échec ; à 30 kg sur l'EZ, ce sont les reps qui montent
--
-- Constat du 03/12/2026 sur 50 jours de logs : overhead EZ à 30 kg × 15 depuis le 12/11, barre au front
-- à 30 × 12 depuis le 18/11, toutes les séries identiques à 2 en réserve. La « dernière série à 1 » n'a
-- jamais été loguée (l'app pré-remplit 2 et recopie la série 1).
-- Pourquoi la charge ne monte plus (le user, QCM du 03/12) : logistique. À 30 kg il y a un disque de 10
-- et un de 5 de chaque côté ; avec la barre EZ ça passe pile entre les deux supports du rack, un disque de
-- plus et la barre ne se pose plus. Rien à acheter : au plafond du rack, la double progression continue
-- par les reps (même règle que le curl haltère à son plafond de disques).
-- Intensité (QCM du 03/12, sa reco choisie) : la dernière série des curls et de l'overhead va jusqu'à
-- l'échec propre, les autres restent à 2 en réserve ; la barre au front reste à 1 (coude). +0 min.
-- Au passage : notes du SLDL périmées depuis qu'il est passé au vendredi (083).

-- Overhead EZ, lundi et vendredi
UPDATE exercises SET
  reps_target = '10-20/2 en réserve, dernière à l''échec',
  notes = 'EN ALTERNÉ avec le curl haltère debout. Banc VERTICAL, cran 6 (~90°). Barre derrière la nuque, coudes pointés au plafond et FIXES, descente profonde. Pas un press : la charge ne monte pas, ce sont les coudes qui se déplient. Ton meilleur exo triceps (Maeo 2023). 30 kg = le plafond du rack avec la barre EZ (10 + 5 par côté, un disque de plus et elle ne se pose plus) : à 30 kg, ce sont les REPS qui montent, jusqu''à 20. Toutes les séries à 2 en réserve SAUF LA DERNIÈRE : à l''échec propre, tu t''arrêtes à la rep qui ne monte plus sans tricher (pas d''élan, pas d''amplitude raccourcie) et tu logues 0 en réserve. Normal de perdre une ou deux reps d''une série à l''autre.'
WHERE name = 'Extensions overhead barre EZ'
  AND program_day_id IN (SELECT id FROM program_days WHERE program_id = '0ab65b42-5e7f-4f63-9f3a-9d112fd0d8e3' AND day_of_week IN (1, 5));

-- Curl haltère debout, lundi et vendredi
UPDATE exercises SET
  reps_target = '10-15/2 en réserve, dernière à l''échec',
  notes = replace(replace(replace(notes,
    'Chaque série à 2 en réserve, la 4e à 1.', 'Chaque série à 2 en réserve, LA DERNIÈRE À L''ÉCHEC PROPRE : la rep qui ne monte plus sans élan ni amplitude raccourcie, tu ne la fais pas, tu logues 0.'),
    ' LE 1er LUNDI DU MOIS : la 4e série à l''échec vrai, tu logues 0 en réserve.', ''),
    '3e série à 1 en réserve.', 'Dernière série à l''échec propre, tu logues 0.')
WHERE name = 'Curl haltère debout (supination)'
  AND program_day_id IN (SELECT id FROM program_days WHERE program_id = '0ab65b42-5e7f-4f63-9f3a-9d112fd0d8e3' AND day_of_week IN (1, 5));

-- Curl haltère assis, mercredi
UPDATE exercises SET
  reps_target = '10-15/2 en réserve, dernière à l''échec',
  notes = replace(notes, 'la dernière jusqu''à 1 :', 'la dernière jusqu''à l''échec propre (pas d''élan, pas d''amplitude raccourcie, tu logues 0) :')
WHERE name = 'Curl haltère assis (supination)'
  AND program_day_id IN (SELECT id FROM program_days WHERE program_id = '0ab65b42-5e7f-4f63-9f3a-9d112fd0d8e3' AND day_of_week = 3);

-- Barre au front, mercredi : reste à 1 en réserve, la plage monte à 15 (même plafond du rack)
UPDATE exercises SET
  reps_target = '10-15/2 en réserve, dernière à 1',
  notes = notes || ' 30 kg = le plafond du rack avec la barre EZ : à 30 kg, ce sont les reps qui montent, jusqu''à 15.'
WHERE name = 'Barre au front'
  AND program_day_id IN (SELECT id FROM program_days WHERE program_id = '0ab65b42-5e7f-4f63-9f3a-9d112fd0d8e3' AND day_of_week = 3);

-- SLDL, vendredi : notes périmées depuis la 083
UPDATE exercises SET
  notes = replace(replace(notes,
    'la seule barre du jeudi', 'la seule barre qui charge ton dos'),
    'deux réveils du vendredi « cassé »', 'deux réveils du samedi « cassé »')
WHERE name = 'Soulevé de terre jambes tendues (barre)'
  AND program_day_id IN (SELECT id FROM program_days WHERE program_id = '0ab65b42-5e7f-4f63-9f3a-9d112fd0d8e3' AND day_of_week = 5);
