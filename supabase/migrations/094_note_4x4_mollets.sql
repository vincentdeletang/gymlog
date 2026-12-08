-- Migration 094 : la note du bloc « Intervalles 4 × 4 (dur) » après la première séance
--
-- Le user (08/12/2026), première séance : 3 tours à 7,5 km/h, le 4e marché à 6 parce que les
-- mollets durcissaient (le muscle, pas le tendon), le souffle n'était pas la limite (une phrase
-- courte, hachée, en fin de tour). On garde la marche rapide ; la note dit quoi faire quand les
-- mollets fatiguent avant le souffle : baisser de 0,5 et faire le tour, pas retomber à 6.

UPDATE cardio_blocks
   SET notes = 'Pente 3 %. Tu marches, tu ne cours pas. 10 min tranquille à 6 km/h. Puis 4 FOIS : 4 min VITE, 3 min lent à 5 km/h. 5 min lent pour finir. Tu changes la vitesse quand le tapis affiche 10, 14, 17, 21, 24, 28, 31, 35. Fini à 40. VITE = 7,5 km/h. Bon réglage : à la fin des 4 min tu ne sors plus que 2 ou 3 mots. Encore une phrase entière : +0,5 au suivant. Mollets qui durcissent : tu baisses de 0,5 et tu fais quand même le tour. NOTE TA VITESSE ici, tu repars de là mardi prochain. STOP si ça serre dans la poitrine, vertige ou palpitations. Tendon ou talon qui tire : tu ralentis.'
 WHERE name = 'Intervalles 4 × 4 (dur)';
