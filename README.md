# Tape Lab — version synchronisée (sans compte)

1. supabase.com → crée un projet (gratuit). Dans *SQL Editor*, colle `schema.sql` et clique **Run**.
2. Dans *Project Settings → API*, copie l'URL du projet et la clé « anon public » dans `config.js`.
3. Envoie `index.html`, `config.js` (et les autres fichiers) à la racine du dépôt GitHub.
4. Sur chaque appareil : ouvre le site, bouton **Sync**, entre le **même code secret** (12 caractères minimum, plus c'est long mieux c'est). Les données se synchronisent toutes seules.

Le code remplace le mot de passe : toute personne qui le connaît accède aux données. Ne le partage pas.
