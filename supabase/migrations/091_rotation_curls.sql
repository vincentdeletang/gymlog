-- Migration 091 : rotation des curls, une prise par jour (supination lundi, hammer mercredi, reverse vendredi)
--
-- 03/12/2026, sa demande (« alterner curl normal, curl hammer et reverse curl pour faire grossir tout le
-- bras, en fonction du jour »), validée par QCM : rotation complète. Source : live Gundill du 02/12
-- (« il y a beaucoup plus à gagner sur un brachial que le biceps ») ; le reverse y est rangé dans le
-- travail des avant-bras, en séries longues.
-- Risque dit une fois : le reverse charge les extenseurs de l'avant-bras (tendinopathie d'août 2026, douleur
-- d'avant-bras au curl EZ le 16/11). Charge légère, dernière série à 1 (pas à l'échec), règle de sortie.
-- Lundi : curl haltère debout en supination, inchangé.
-- Mercredi : le curl haltère assis devient un curl hammer assis (même ligne, ses logs servent de départ :
-- en prise neutre on est au moins aussi fort qu'en supination).
-- Vendredi : le curl debout en supination sort (logs sauvegardés dans supabase/backups), un reverse curl
-- haltère entre, sans historique (pas de pré-remplissage à 18 kg). +0 min.

DO $$
DECLARE d_mer uuid; d_ven uuid; halt uuid;
BEGIN
  SELECT pd.id INTO d_mer FROM program_days pd JOIN programs p ON p.id = pd.program_id WHERE p.is_active AND pd.day_of_week = 3;
  SELECT pd.id INTO d_ven FROM program_days pd JOIN programs p ON p.id = pd.program_id WHERE p.is_active AND pd.day_of_week = 5;
  SELECT id INTO halt FROM bars WHERE name = 'Haltère';

  -- Mercredi : curl assis → curl hammer assis
  UPDATE exercises SET
    name = 'Curl hammer assis (haltère)',
    notes = 'EN ALTERNÉ avec la barre au front, sur le MÊME banc plat : assis au bout, pieds à plat, torse droit ou très légèrement penché en avant. Coude au corps, DEVANT la hanche, jamais en arrière (tendon du chef long de l''épaule G). PRISE NEUTRE (pouce en haut, comme un marteau) du début à la fin : c''est le brachial, le muscle sous le biceps, qui travaille, celui qui pousse le biceps vers le haut et élargit le bras. Un seul haltère : bras par bras, une ligne de log pour les deux. Monte sans élan, squeeze 1 s, descente lente 2-3 s, presque tendu en bas sans verrouiller. DÉPART : la charge que tu faisais en supination, elle monte vite. 15 avec 2 en réserve sur la 1re → +1 kg, retour à 10. Toutes les séries à 2 en réserve, la dernière à l''échec propre (pas d''élan, pas d''amplitude raccourcie, tu logues 0). Plafond pratique ~15 kg de disques : au plafond, les reps montent jusqu''à 20.'
  WHERE name = 'Curl haltère assis (supination)' AND program_day_id = d_mer;

  UPDATE exercises SET notes = replace(notes, 'EN ALTERNÉ avec le curl assis, même banc.', 'EN ALTERNÉ avec le curl hammer assis, même banc.')
  WHERE name = 'Barre au front' AND program_day_id = d_mer;

  UPDATE program_days SET notes = replace(notes, 'barre au front et curl assis EN ALTERNÉ', 'barre au front et curl hammer assis EN ALTERNÉ')
  WHERE id = d_mer;

  -- Lundi : le curl debout reste, sa note de départ (16/11) est périmée
  UPDATE exercises SET notes = replace(notes, ' DÉPART : la charge du curl assis du mercredi.', ' La seule séance en supination de la semaine (mercredi hammer, vendredi reverse).')
  WHERE name = 'Curl haltère debout (supination)'
    AND program_day_id = (SELECT pd.id FROM program_days pd JOIN programs p ON p.id = pd.program_id WHERE p.is_active AND pd.day_of_week = 1);

  -- Vendredi : curl debout supination → reverse curl haltère
  DELETE FROM set_logs WHERE exercise_id IN (SELECT id FROM exercises WHERE name = 'Curl haltère debout (supination)' AND program_day_id = d_ven);
  DELETE FROM exercises WHERE name = 'Curl haltère debout (supination)' AND program_day_id = d_ven;

  INSERT INTO exercises (program_day_id, name, order_index, sets_target, reps_target, is_bodyweight, section, muscle_group, is_per_side, progression_mode, bar_id, superset_group, notes)
  VALUES (d_ven, 'Reverse curl haltère (pronation)', 1, 3, '12-20/2 en réserve, dernière à 1', false, 'main', 'biceps', false, 'weight', halt, 'A',
   'EN ALTERNÉ avec l''overhead EZ. Debout, coude au corps DEVANT la hanche. PAUMES VERS LE SOL du début à la fin (pronation) : tu montes l''haltère comme un curl, le dos de la main vers le plafond. Ça travaille le brachial, le long supinateur (le gros muscle du dessus de l''avant-bras, côté pouce) et les extenseurs de l''avant-bras. Un seul haltère : bras par bras, une ligne de log pour les deux. Monte sans élan, descente lente 2-3 s. DÉPART LÉGER : 8 kg de disques, la 1re séance sert à trouver la charge (on est bien moins fort qu''en supination). 20 avec 2 en réserve sur la 1re → +1 kg, retour à 12. Dernière série à 1 en réserve, PAS à l''échec. ATTENTION AVANT-BRAS : ce sont les tendons que tu t''es faits en août. Une gêne sur le DESSUS de l''avant-bras ou à l''extérieur du coude pendant la série = stop la série. RÈGLE DE SORTIE : deux vendredis où l''avant-bras parle → le reverse sort, la supination revient. La brûlure dans le muscle n''est pas un signal d''arrêt.');

  UPDATE exercises SET notes = replace(notes, 'EN ALTERNÉ avec le curl haltère debout.', 'EN ALTERNÉ avec le reverse curl.')
  WHERE name = 'Extensions overhead barre EZ' AND program_day_id = d_ven;

  UPDATE program_days SET notes = replace(notes, '3 curls haltère ⇄ 3 overhead EZ', '3 reverse curls haltère ⇄ 3 overhead EZ')
  WHERE id = d_ven;
END $$;
