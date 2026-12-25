# Mettre le serveur en ligne : Render + Supabase

Ce guide met le serveur de TOEFL MASTER (`backend/`) sur internet, pour que
l'app fonctionne sur n'importe quel téléphone :

- **Supabase** héberge la base de données PostgreSQL ;
- **Render** fait tourner le serveur, à partir du fichier
  [`render.yaml`](../render.yaml) ;
- **Google Cloud** fournit les identifiants de la connexion Google.

Compte environ 30 minutes. Tout se fait dans le navigateur, avec tes propres
comptes. Ne donne jamais ton mot de passe à personne : chaque secret se colle
directement dans le site qui en a besoin.

Les noms des menus de ces sites changent parfois un peu. Si un bouton n'a pas
exactement le nom indiqué, cherche le plus proche.

## Les offres gratuites et leurs limites

Elles suffisent pour tester, pas pour de vrais utilisateurs. Vérifie les
conditions actuelles sur chaque site, elles changent souvent.

- **Render gratuit** : le serveur s'endort après environ 15 minutes sans
  visite. La première visite suivante attend près d'une minute, et l'app
  peut alors afficher une erreur de réseau : il suffit de réessayer.
- **Supabase gratuit** : le projet est mis en pause après environ une
  semaine sans activité. On le réactive depuis le tableau de bord.
- **La correction Writing et Speaking par le serveur** n'est pas activée :
  l'app corrige alors sur le téléphone. La section 5 explique comment
  l'activer.

## 1. Google Cloud : l'identifiant « Web »

1. Va sur <https://console.cloud.google.com> et crée un projet, par exemple
   « TOEFL MASTER ».
2. Ouvre « API et services », puis « Écran de consentement OAuth » (ou
   « Google Auth Platform ») :
   - type d'utilisateurs : **Externe** ;
   - nom de l'application : TOEFL MASTER, avec ton e-mail d'assistance ;
   - laisse l'application en mode **Test** et ajoute, dans « Utilisateurs
     test », les adresses Gmail des personnes qui vont essayer l'app. En
     mode Test, seules ces adresses peuvent se connecter.
3. Ouvre « Identifiants » (ou « Clients »), puis « Créer des identifiants »
   et « ID client OAuth » :
   - type d'application : **Application Web** ;
   - nom : TOEFL MASTER serveur ;
   - laisse les URL vides.
4. Copie l'**ID client**. Il ressemble à
   `123456789-abc….apps.googleusercontent.com`. Il n'est pas secret.

Google affiche aussi un « code secret du client » : le serveur ne s'en sert
pas, ne le donne à personne.

L'identifiant **Android** se crée à l'étape 4, avec l'empreinte de la clé qui
signe l'APK.

## 2. Supabase : la base de données

1. Va sur <https://supabase.com>, crée un compte puis un nouveau projet :
   - nom : toeflmaster ;
   - région : **Central EU (Frankfurt)**, la même que le serveur sur Render ;
   - mot de passe de la base : clique sur « Generate a password » et garde-le
     dans un endroit sûr. Un mot de passe fait de lettres et de chiffres évite
     les problèmes à l'étape 2.4.
2. **Sécurité, à ne pas sauter.** Si le formulaire demande quelles connexions
   tu vas utiliser, choisis **« Only Connection String »** (et non « Data
   API + Connection String »).
   - Le serveur se connecte directement à la base. La « Data API » de
     Supabase rendrait au contraire les tables (comptes, progrès) lisibles
     par internet avec la clé publique du projet.
   - Si le formulaire ne pose pas la question, fais l'étape 2.6 après la
     création du projet.
3. Quand le projet est prêt, clique sur **« Connect »** en haut de la page,
   puis choisis **« Session pooler »**. Le port affiché doit être **5432**.
   - Pas « Direct connection » : Render ne peut pas la joindre.
   - Pas « Transaction pooler » (port 6543) : le serveur ne serait plus
     prévenu en direct des nouveaux contenus.
4. Copie l'adresse et remplace `[YOUR-PASSWORD]` par le mot de passe de
   l'étape 2.1, sans les crochets. Elle ressemble à :

   ```
   postgresql://postgres.abcdefgh:MOTDEPASSE@aws-0-eu-central-1.pooler.supabase.com:5432/postgres
   ```

   Cette adresse contient le mot de passe : c'est un secret. Colle-la
   seulement dans Render, à l'étape 3.
5. Tu n'as rien d'autre à faire dans Supabase : le serveur crée lui-même ses
   tables au premier démarrage.
6. **Seulement si l'étape 2.2 n'a pas eu lieu** : dans les réglages du
   projet, rubrique « Data API », désactive la Data API (ou retire `public`
   des schémas exposés). Si tu ne trouves pas l'option, ouvre le « SQL
   Editor » après le premier démarrage du serveur (étape 3) et exécute :

   ```sql
   revoke all on all tables in schema public from anon, authenticated;
   revoke all on all sequences in schema public from anon, authenticated;
   alter default privileges for role postgres in schema public
     revoke all on tables from anon, authenticated;
   alter default privileges for role postgres in schema public
     revoke all on sequences from anon, authenticated;
   ```

## 3. Render : le serveur

1. Va sur <https://render.com> et connecte-toi avec le compte **GitHub** qui
   a accès au dépôt `devMehdi485/toeflmaster`.
2. Clique sur **« New »**, puis **« Blueprint »**. Choisis le dépôt
   `toeflmaster`, branche `main`. Render lit le fichier `render.yaml` et
   propose un service web `toeflmaster-api`.
3. Render demande deux valeurs :
   - `DATABASE_URL` : l'adresse Supabase de l'étape 2.4 ;
   - `GOOGLE_CLIENT_IDS` : l'ID client Web de l'étape 1.4.

   Render crée seul les autres réglages : `JWT_SECRET` (signature des
   sessions) et `ADMIN_API_KEY` (publication de contenu, voir
   `backend/README.md`, section 4). Tu peux les lire dans l'onglet
   « Environment » du service.
4. Valide. Le premier déploiement prend quelques minutes. Au démarrage, le
   serveur crée les tables et charge la banque d'exercices.
5. Vérifie : l'adresse du service est affichée en haut de sa page, par
   exemple `https://toeflmaster-api.onrender.com`. Ouvre cette adresse
   suivie de `/health` : la page doit afficher `{"status":"ok"}`.

Ensuite, chaque push sur `main` qui modifie `backend/` ou
`assets/content/` met le serveur à jour tout seul.

## 4. L'APK

Envoie à la personne qui compile l'APK ces deux informations, qui ne sont pas
secrètes :

- l'adresse du serveur, `https://….onrender.com` ;
- l'ID client Web de l'étape 1.4.

Elle te donne en retour l'**empreinte SHA-1** de la clé qui signe l'APK.
Dans Google Cloud, crée alors un second ID client OAuth :

- type d'application : **Android** ;
- nom du package : `com.toeflmaster.app` ;
- empreinte du certificat SHA-1 : celle qu'on t'a donnée.

La compilation se fait avec :

```sh
flutter build apk --release --target-platform android-arm64 \
  --dart-define=API_BASE_URL=https://toeflmaster-api.onrender.com \
  --dart-define=GOOGLE_SERVER_CLIENT_ID=123456789-abc….apps.googleusercontent.com
```

L'APK doit toujours être signé avec la même clé : avec une autre clé, la
connexion Google échoue et le téléphone refuse la mise à jour.

- La clé tient dans deux fichiers, hors du dépôt Git :
  `android/app/upload-keystore.jks` et `android/key.properties` (ses mots de
  passe). Garde-en une copie en lieu sûr, et ne les publie jamais.
- Pour compiler sur un autre ordinateur, copie ces deux fichiers aux mêmes
  emplacements. Sans eux, l'APK est signé avec la clé de débogage de cet
  ordinateur, et la connexion Google ne marche pas.

## 5. Plus tard

- **Correction Writing et Speaking par le serveur.** Render n'a pas la
  puissance pour faire tourner Gemma lui-même. On peut passer par un site qui
  héberge des modèles ouverts avec une API compatible OpenAI (par exemple
  OpenRouter, Groq, DeepInfra ou Together, payants à l'usage). Dans l'onglet
  « Environment » du service Render, ajoute :
  - `ANALYSIS_ENGINE_URL` : l'adresse de l'API du site, par exemple
    `https://openrouter.ai/api/v1` ;
  - `ANALYSIS_ENGINE_MODEL` : le nom exact d'un modèle Gemma sur ce site ;
  - `ANALYSIS_ENGINE_KEY` : la clé du site (secrète) ;
  - `ANALYSIS_JSON_SCHEMA` : `false`, seulement si le site refuse le format
    de réponse imposé.

  Les réponses des apprenants sont alors envoyées à ce site.
- **Notifications push** : suis `backend/README.md`, section 6. Sur Render,
  ajoute le fichier du compte de service Firebase comme « Secret File », puis
  `FCM_CREDENTIALS_FILE=/etc/secrets/firebase-service-account.json` et
  `FCM_PROJECT_ID`.
- **Pour de vrais utilisateurs** : prends une offre payante chez Render (pas
  de mise en veille) et chez Supabase (pas de pause), puis passe l'écran de
  consentement Google en production.

## En cas de problème

La page du service Render a un onglet « Logs » : l'erreur y est écrite.

| Message dans les logs | Cause |
|---|---|
| `password authentication failed` | Le mot de passe dans `DATABASE_URL` est faux, ou `[YOUR-PASSWORD]` n'a pas été remplacé. |
| `Network is unreachable` ou un délai dépassé vers Supabase | L'adresse est celle de la « Direct connection » : prends celle du « Session pooler ». |
| `Set a long random JWT_SECRET in production` | `JWT_SECRET` a été effacé : remets une valeur aléatoire d'au moins 32 caractères. |

Si la connexion Google échoue dans l'app, vérifie que `GOOGLE_CLIENT_IDS`
sur Render est bien l'ID client **Web** utilisé pour compiler l'APK, que
l'ID client Android a la bonne empreinte SHA-1, et que ton adresse Gmail est
dans les utilisateurs test.
