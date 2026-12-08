-- Migration 093 : la note du bloc « Intervalles 4 × 4 (dur) » en simple
--
-- Le user (08/12/2026), au moment de faire sa première séance : les explications demandent trop de
-- calcul (les plages « de 10 à 14, de 17 à 21… » à déduire). Même séance, mêmes chiffres : la forme
-- d'abord en une phrase, puis les minutes où il touche le bouton, phrases très courtes (l'app
-- affiche la note sur une seule coulée, sans retour à la ligne).

UPDATE cardio_blocks
   SET notes = 'Pente 3 %. Tu marches, tu ne cours pas. 10 min tranquille à 6 km/h. Puis 4 FOIS : 4 min VITE, 3 min lent à 5 km/h. 5 min lent pour finir. Tu changes la vitesse quand le tapis affiche 10, 14, 17, 21, 24, 28, 31, 35. Fini à 40. VITE = 7,5 km/h pour commencer. Bon réglage : à la fin des 4 min tu ne sors plus que 2 ou 3 mots. Encore une phrase entière : +0,5 au suivant. NOTE TA VITESSE ici, tu repars de là mardi prochain. STOP si ça serre dans la poitrine, vertige ou palpitations. Mollet ou tendon qui tire : tu ralentis.'
 WHERE name = 'Intervalles 4 × 4 (dur)';
