<p align="center">
  <img src="docs/images/icone.png" width="112" alt="Icône de SuperCapture">
</p>

<h1 align="center">SuperCapture</h1>

<p align="center">
  Captures d'écran pour macOS, à annoter ou à poser sur un beau fond.<br>
  Ouvrez le menu avec <kbd>⌥</kbd> <kbd>⇧</kbd> <kbd>4</kbd>
</p>

<p align="center">
  <a href="https://github.com/liliansev/supercapture/releases/latest/download/SuperCapture.dmg">Télécharger le DMG</a> ·
  <a href="#installer">Installer</a> ·
  <a href="#activer">Activer</a> ·
  <a href="#utiliser">Utiliser</a> ·
  <a href="#licence">Licence</a> ·
  <a href="README.en.md" lang="en">English</a>
</p>

![L'éditeur de SuperCapture, avec une capture posée sur un fond dégradé](docs/images/editeur.png)

SuperCapture est une app native (SwiftUI, AppKit, Liquid Glass), en français. Elle n'a aucune dépendance et ne se connecte pas à Internet. Vos captures restent sur votre Mac.

## Installer

**macOS 26 ou plus récent, puce Apple ou Intel.** L’app est en français. Elle fonctionne sans compte et sans abonnement, [chez vous comme au travail](#licence). Quelle que soit la méthode d’installation, vous avez 7 jours pour [l’activer en un clic](#activer), même à 0 €.

### Avec le Finder

**Déclic s’appelle désormais SuperCapture.** Si vous aviez installé Déclic avec le Finder, quittez-la et mettez uniquement `Déclic.app` à la corbeille dans Applications. Votre bibliothèque, vos réglages et votre dossier d’export restent en place.

1. **[Téléchargez SuperCapture.dmg](https://github.com/liliansev/supercapture/releases/latest/download/SuperCapture.dmg)** et ouvrez-le.
2. Faites glisser **SuperCapture** sur le dossier **Applications**. Éjectez le disque SuperCapture dans le Finder.
3. Lancez SuperCapture depuis Applications et suivez les indications de [première ouverture](#première-ouverture).

Vous préférez un fichier ZIP ? [Téléchargez SuperCapture.zip](https://github.com/liliansev/supercapture/releases/latest/download/SuperCapture.zip), ouvrez-le et glissez SuperCapture dans Applications. Les deux fichiers contiennent la même app.

### Avec Homebrew

Ajoutez le dépôt une fois, puis installez l’app et ouvrez-la depuis Applications.

```bash
brew tap liliansev/supercapture https://github.com/liliansev/supercapture
brew install --cask liliansev/supercapture/supercapture
```

### Avec le Terminal

Cette commande lance le [script d’installation](scripts/download.sh). Il télécharge le DMG, compare sa somme SHA-256, vérifie la signature locale de l’app et l’installe dans Applications avant de l’ouvrir. Aucun outil de développement n’est nécessaire.

```bash
curl -fsSL https://raw.githubusercontent.com/liliansev/supercapture/main/scripts/download.sh | /bin/bash
```

### Première ouverture

SuperCapture porte une signature locale. La version publique n’a ni certificat Developer ID ni notarisation Apple. macOS peut bloquer son ouverture, y compris après une installation avec Homebrew.

1. Si macOS indique qu’Apple ne peut pas vérifier l’app, cliquez sur **Terminé**.
2. Vérifiez que le fichier provient bien de la [version officielle](https://github.com/liliansev/supercapture/releases/latest). Vous pouvez aussi [contrôler le fichier](#vérifier-le-téléchargement).
3. Si vous faites confiance à cette copie, ouvrez **Réglages Système → Confidentialité et sécurité**. Dans **Sécurité**, cliquez sur **Ouvrir quand même** à côté de SuperCapture et confirmez. [Aide Apple](https://support.apple.com/fr-fr/102445)

Si macOS signale un logiciel malveillant ou un fichier endommagé, arrêtez l’installation.

### Autoriser la capture

Appuyez sur **⌥ ⇧ 4**, puis sur **Z**. Quand macOS demande l’accès, activez SuperCapture dans **Réglages Système → Confidentialité et sécurité → Enregistrement de l’écran et de l’audio système**. Quittez et rouvrez SuperCapture, puis refaites le raccourci et tracez une zone à la souris. La vignette apparaît par défaut en bas à gauche.

### Vérifier le téléchargement

Dans le Terminal, calculez l’empreinte du fichier. Adaptez le chemin si vous l’avez enregistré ailleurs.

```bash
shasum -a 256 ~/Downloads/SuperCapture.dmg
```

Comparez les 64 caractères avec [SuperCapture.dmg.sha256](https://github.com/liliansev/supercapture/releases/latest/download/SuperCapture.dmg.sha256) de la même version. Pour le ZIP, remplacez `SuperCapture.dmg` par `SuperCapture.zip` et utilisez [SuperCapture.zip.sha256](https://github.com/liliansev/supercapture/releases/latest/download/SuperCapture.zip.sha256). Si les valeurs diffèrent, supprimez le téléchargement.

### Mettre à jour

Quittez l’app depuis la barre des menus. Gardez la même méthode d’installation pour éviter les doublons.

- **Finder** · Suivez les [étapes d’installation](#avec-le-finder) et remplacez l’app dans Applications.
- **Homebrew** · Lancez `brew update` puis `brew upgrade --cask liliansev/supercapture/supercapture`.
- **Terminal** · Relancez la commande d’installation ci-dessus. Elle remplace aussi l’ancienne app.

**Avec Homebrew, si vous aviez installé Déclic**, lancez `brew update`. Si Homebrew demande votre accord pour le nouveau nom, vérifiez [le cask](Casks/supercapture.rb) avant de lancer `brew trust --cask liliansev/supercapture/supercapture`. Si l’ancien nom figure encore dans `brew list --cask`, lancez `brew migrate --cask liliansev/supercapture/declic`. Terminez avec la commande de mise à jour ci-dessus.

Vos captures, vos réglages et votre activation sont conservés. macOS peut redemander l’accès à l’écran après une mise à jour.

### Accès aux fichiers et confidentialité

Depuis la version 1.5.1, [App Sandbox](https://developer.apple.com/documentation/security/app-sandbox) limite les fichiers auxquels SuperCapture a accès. L’app ne demande aucun droit réseau : [l’activation](#activer) passe par votre navigateur. L’autorisation de capturer l’écran se règle séparément.

- Au premier **Enregistrer** (⌘S), choisissez ou créez le dossier d’export. SuperCapture mémorise cette autorisation sur ce Mac. Pour changer de dossier, ouvrez **Réglages → Fichiers**. **Enregistrer sous…** reste un choix ponctuel.
- macOS déplace la bibliothèque et les réglages dans le conteneur de l’app. **Un masque protège l’image exportée.** L’original non masqué et le nom de la fenêtre ou du fichier restent dans la bibliothèque pour permettre les retouches et la recherche.
- Les aperçus de Coup d’œil sont supprimés à leur fermeture. Les fichiers de partage et de glisser-déposer expirent après une heure. Les copies multiples restent disponibles tant qu’elles sont dans le presse-papiers, puis pendant dix minutes pour laisser finir un collage. SuperCapture vérifie les échéances chaque minute et reprend le nettoyage au lancement suivant. Les copies conservées par les autres apps restent sous leur contrôle.

## Activer

Toutes les fonctions marchent pendant 7 jours. Pour continuer à faire des captures ensuite, activez SuperCapture.

1. Cliquez sur **Activer SuperCapture** dans SuperCapture. Votre navigateur ouvre [liliancode.fr](https://liliancode.fr/supercapture).
2. Si vous y avez déjà choisi votre prix, il n’y a rien d’autre à faire. Sinon, choisissez-le, 0 € compris. L’e-mail est facultatif.
3. L’app s’ouvre, activée. Si le navigateur ne l’ouvre pas, copiez la clé affichée sur la page et collez-la dans la fenêtre **Activer SuperCapture**, restée ouverte. Vous la retrouvez avec **J’ai déjà une clé…**, dans la bibliothèque ou dans **Réglages → Général**.

Une clé vaut pour un Mac et n’expire pas. Sur un autre Mac, recommencez : c’est aussi possible à 0 €. Le site reçoit un code calculé à partir de l’identifiant de votre Mac, jamais l’identifiant lui-même, et ne garde ni ce code ni la clé. L’app vérifie la clé hors ligne.

Après 7 jours sans activation, SuperCapture ne fait plus de nouvelle capture. Votre bibliothèque reste entièrement utilisable : vous pouvez ouvrir, chercher, annoter, copier, enregistrer et supprimer vos captures.

## Utiliser

### 1. Choisir quoi capturer

Appuyez sur <kbd>⌥</kbd> <kbd>⇧</kbd> <kbd>4</kbd> depuis n’importe quelle app. Survolez une option pour lire la consigne, puis cliquez ou tapez sa lettre. Vous pouvez aussi utiliser les flèches et valider avec <kbd>Entrée</kbd>.

Dans SuperCapture, <kbd>⌘</kbd> <kbd>N</kbd> lance la sélection d’une zone et <kbd>⇧</kbd> <kbd>⌘</kbd> <kbd>N</kbd> celle d’une fenêtre. Dès que la croix apparaît, vous pouvez tracer la zone, même si la loupe n’est pas encore affichée.

La bibliothèque, l’éditeur et les réglages restent visibles et peuvent figurer sur l’image. Pour capturer ce qui se trouve derrière la fenêtre principale, masquez-la avec <kbd>⌘</kbd> <kbd>H</kbd> ou réduisez-la dans le Dock avec <kbd>⌘</kbd> <kbd>M</kbd>, puis utilisez le raccourci global. Le menu rapide, les vignettes et les épingles sont exclus de la capture.

Le menu **Capture** regroupe les modes de capture et le retardateur. Le délai choisi s’affiche dans le menu rapide. Pour le retirer, sélectionnez **Retardateur → Sans délai**. Les mêmes modes sont accessibles depuis l’icône de la barre des menus et par clic droit sur l’icône du Dock. Ce menu rappelle à droite de chaque action les touches à utiliser. Par exemple, <kbd>⌥</kbd> <kbd>⇧</kbd> <kbd>4</kbd> › <kbd>E</kbd> signifie : appuyez sur le raccourci, relâchez-le, puis tapez E.

![Le menu rapide explique comment sélectionner une zone](docs/images/pop-up.png)

| Touche | Action |
| --- | --- |
| <kbd>Z</kbd> | Capturer une zone |
| <kbd>F</kbd> | Capturer une fenêtre entière, même si une autre la recouvre |
| <kbd>E</kbd> ou <kbd>É</kbd> | Capturer tout l'écran |
| <kbd>T</kbd> | Copier le texte d'une zone |
| <kbd>D</kbd> | Capturer une page en la faisant défiler vers le bas |
| <kbd>P</kbd> | Activer ou désactiver « Copier sans conserver » pour la prochaine prise |
| <kbd>R</kbd> | Refaire la dernière zone (proposé après une première capture de zone) |

Pour envoyer une image sans l’ajouter à la bibliothèque, tapez <kbd>P</kbd> puis choisissez le mode de capture. Par exemple, <kbd>P</kbd> puis <kbd>Z</kbd> copie une zone en PNG, sans habillage ni vignette. Le choix se réinitialise à la fermeture du menu. L’image reste dans le presse-papiers du Mac jusqu’à la prochaine copie.

**Ajuster une zone.** Relâchez la souris pour capturer immédiatement ou maintenez <kbd>⌥</kbd> au relâchement pour corriger le cadre. Faites glisser l’intérieur ou les poignées, puis validez avec <kbd>Entrée</kbd>.

| Touche | Action |
| --- | --- |
| <kbd>⇧</kbd> maintenu | Garder un carré |
| <kbd>Espace</kbd> maintenu | Déplacer la sélection en cours |
| <kbd>Espace</kbd> avant de tracer | Passer de zone à fenêtre |
| Flèches pendant l’ajustement | Déplacer le cadre d’un pixel |
| <kbd>⇧</kbd> et une flèche pendant l’ajustement | Modifier la largeur ou la hauteur d’un pixel |
| <kbd>C</kbd> | Copier la couleur sous le pointeur |
| <kbd>Échap</kbd> | Annuler |

**Capturer une page longue.** Avec <kbd>D</kbd>, cadrez uniquement la partie qui défile, en évitant les barres fixes. Attendez la consigne, puis descendez doucement dans la page. SuperCapture raccorde les images et affiche la hauteur obtenue. Si le raccord se perd, remontez un peu puis redescendez. Cliquez sur **Terminer** pour garder la capture ou sur **Annuler** pour l’abandonner. La limite est de 30 000 pixels de haut ou 40 millions de pixels au total.

![Commandes de la capture avec défilement](docs/images/defilement.png)

### 2. Copier, enregistrer ou modifier

Par défaut, la capture apparaît telle quelle, sans fond ni marge, dans une vignette en bas à gauche de l’écran. L’app que vous utilisez reste devant. Survolez la vignette pour afficher en bas à droite les icônes qui copient, enregistrent ou modifient l’image. Seul le bouton **Modifier dans l’éditeur** (le crayon) ouvre la fenêtre de SuperCapture. Vous pouvez aussi glisser la vignette dans une autre app. La croix la ferme et laisse la capture dans la bibliothèque.

![Les vignettes en bas à gauche de l'écran](docs/images/vignette.png)

Pour changer de format une seule fois, choisissez **Fichier → Enregistrer dans un autre format**. Par exemple, vous pouvez créer un PNG transparent et garder le JPEG pour les prochains enregistrements. Le clic droit propose aussi ce choix sur une vignette, une capture de la bibliothèque ou le fond de l’éditeur.

**Enregistrer sous…** permet de choisir le nom et l’emplacement du fichier. **Ouvrir le dossier d’enregistrement** affiche le dossier par défaut dans le Finder.

**Exporter sur mesure…** (<kbd>⌘</kbd> <kbd>E</kbd>) permet de choisir les dimensions en pixels, le format et la qualité en JPEG ou HEIC. Le cadenas conserve les proportions. L’aperçu et le poids correspondent au fichier qui sera enregistré. L’original et les réglages habituels restent intacts.

![Les réglages d’export et le poids du JPEG avant enregistrement](docs/images/export.png)

**Épingler à l’écran** (<kbd>⌥</kbd> <kbd>⌘</kbd> <kbd>P</kbd>) affiche une copie flottante au-dessus des autres fenêtres. Déplacez-la, tirez sur un bord pour la redimensionner ou survolez-la pour régler l’opacité. L’épingle garde l’image telle qu’elle était au moment de l’épinglage. La croix la ferme et conserve la capture dans la bibliothèque.

### 3. Habiller et annoter

Dans le panneau de style, chaque ligne indique le réglage actuel. Cliquez dessus pour la déplier, puis sur le **?** pour comprendre ses réglages. Une seule ligne reste ouverte à la fois.

- **Styles** applique plusieurs réglages à la fois. Le bouton **+** conserve les vôtres. Un clic droit dans **Mes styles** permet de renommer ou de supprimer un style personnel.
- **Fond** propose des dégradés, une couleur, une image ou un fond tiré de la capture. Sur une capture sans décor, le premier fond ajoute aussi une marge pour le laisser voir. Choisissez **Aucun** pour garder la transparence en PNG.
- **Marge et ombre** règle l’espace autour de la capture, l’arrondi et le relief.
- **Bordure** ajoute un contour uni, en verre ou en dégradé.
- **Cadre** ajoute une barre de titre ou une barre d’adresse. Seul un titre saisi dans cette capture est exporté, y compris si l’image est masquée. Les anciens cadres repartent vides, car les versions précédentes ne distinguaient pas un titre tapé d’un titre automatique.
- **Format** permet de passer au carré, au format portrait ou au paysage sans couper la capture.

Le menu **Image → Outils d’annotation** explique le geste à faire pour chaque outil. Dans l’éditeur, les lettres suivantes sélectionnent directement l’outil.

| Touche | Outil | Touche | Outil |
| --- | --- | --- | --- |
| <kbd>V</kbd> | Sélection | <kbd>H</kbd> | Surligneur |
| <kbd>A</kbd> | Flèche | <kbd>T</kbd> | Texte |
| <kbd>L</kbd> | Ligne | <kbd>N</kbd> | Étape numérotée |
| <kbd>R</kbd> | Rectangle | <kbd>M</kbd> | Masquer |
| <kbd>O</kbd> | Ellipse | <kbd>S</kbd> | Projecteur |
| <kbd>P</kbd> | Crayon | <kbd>C</kbd> | Recadrer |
| <kbd>G</kbd> | Loupe | <kbd>Espace</kbd> maintenu | Avant / après |

Avec la **Loupe**, cliquez sur le détail à montrer ou tracez une ellipse. Maintenez <kbd>⇧</kbd> pour un cercle. Les poignées règlent la taille et le curseur règle le grossissement de 1,5× à 6×.

Sur l’image, maintenez <kbd>Espace</kbd> pour voir la capture sans décor ni annotations, puis relâchez pour retrouver les retouches. Le recadrage et les masques restent en place, y compris dans les aperçus des styles et le fond flouté.

Un clic droit sur une annotation permet de la dupliquer (<kbd>⌘</kbd> <kbd>D</kbd>), de changer son ordre ou de la supprimer.

Pendant le recadrage, appuyez sur <kbd>Entrée</kbd> pour valider ou sur <kbd>Échap</kbd> pour annuler. Copier, partager ou enregistrer l’image applique le recadrage en cours.

### Masquer les données sensibles

**Image → Masquer les données sensibles** recherche les e-mails, téléphones, IBAN, cartes bancaires, clés d’API et adresses IP. Vérifiez le résultat avant de partager. Pour cacher des informations confidentielles à la main, choisissez **Masque opaque**.

**Image → Copier le texte visible** exclut les zones masquées, y compris les zones pixellisées, et le texte en dehors du recadrage. Si l’image change ou se ferme pendant la lecture, le résultat est ignoré. Une copie plus récente reste dans le presse-papiers.

![Des e-mails et numéros de téléphone masqués automatiquement](docs/images/masquage.png)

### Retrouver ses captures

Dans le champ de recherche, saisissez un titre, une date ou des mots visibles dans l’image. Vous pouvez les combiner, par exemple « hier facture ». SuperCapture lit les images sur le Mac, à la demande, et exclut le texte recadré ou masqué. Le texte reconnu reste en mémoire pendant la session. La première recherche peut prendre du temps si la bibliothèque contient beaucoup d’images.

![La bibliothèque des captures récentes](docs/images/bibliotheque.png)

Un clic ouvre une capture. Le clic droit propose un aperçu et indique le nombre de fichiers à copier ou à enregistrer quand vous sélectionnez plusieurs captures. **Afficher l’original dans le Finder** montre la capture sans retouches ni masques. Pour partager la version modifiée, choisissez **Enregistrer**.

Vous pouvez aussi parcourir la bibliothèque au clavier.

| Touche | Action |
| --- | --- |
| <kbd>←</kbd> <kbd>→</kbd> <kbd>↑</kbd> <kbd>↓</kbd> | Choisir une capture (avec <kbd>⇧</kbd> pour en prendre plusieurs) |
| <kbd>⌘</kbd> clic, <kbd>⇧</kbd> clic | Ajouter à la sélection |
| <kbd>↩</kbd> | Ouvrir |
| <kbd>Espace</kbd> | Coup d'œil |
| <kbd>⌘</kbd> <kbd>C</kbd>, <kbd>⌘</kbd> <kbd>S</kbd> | Copier, enregistrer la sélection |
| <kbd>⌫</kbd> | Mettre à la corbeille (<kbd>⌘</kbd> <kbd>Z</kbd> pour annuler) |

Vous pouvez glisser une vignette dans une autre app. À l’inverse, déposez plusieurs images dans SuperCapture pour les importer. **Arrêter l’import** conserve celles déjà ajoutées.

### Assembler plusieurs images

Sélectionnez 2 à 32 captures avec <kbd>⌘</kbd> et un clic sur chacune, puis choisissez **Image → Assembler les captures…**. Disposez-les côte à côte ou les unes sous les autres. Réglez l’ordre et l’espace transparent entre elles. **Assembler** crée une nouvelle image dans l’éditeur avec les retouches visibles et conserve les originales. La composition et les exports sont limités à 64 millions de pixels et 32 768 pixels par côté.

![Aperçu de deux captures assemblées verticalement](docs/images/assemblage.png)

### Régler SuperCapture

Cliquez sur la roue dentée de la bibliothèque ou appuyez sur <kbd>⌘</kbd> <kbd>,</kbd>. Les changements s’appliquent immédiatement.

<p>
  <img src="docs/images/reglages.png" width="48%" alt="Options après la capture">
  <img src="docs/images/styles.png" width="48%" alt="Un style différent pour chaque type de capture">
</p>

- **Capture** permet d’ouvrir directement l’éditeur ou de garder une vignette dans le coin de votre choix. Le survol suspend sa fermeture automatique. Si vous activez la copie automatique, vous pouvez coller la capture avec <kbd>⌘</kbd> <kbd>V</kbd> dès la prise de vue. Ouvrir une image existante laisse le presse-papiers intact.
- **Styles** permet de choisir un habillage différent pour chaque type de capture et pour les images importées. Par défaut, tous restent en **Brut**, sans fond. Par exemple, choisissez **Aube** pour les fenêtres, ou **Dernier style utilisé** pour reprendre vos derniers réglages de l’éditeur.
- **Fichiers** sépare la bibliothèque, où SuperCapture garde les originaux et leurs retouches, du dossier où **Enregistrer** (<kbd>⌘</kbd> <kbd>S</kbd>) crée une copie prête à partager. À la première installation, le dossier proposé est `Images/SuperCapture`. Si vous avez déjà choisi un dossier, vous le gardez. Après un enregistrement depuis l’éditeur ou la bibliothèque, **Afficher dans le Finder** sélectionne les fichiers créés.
- **Raccourcis** permet de modifier le raccourci du menu ou d’en définir un par action. Si la combinaison est indisponible, SuperCapture conserve le raccourci précédent.
- **Général** regroupe l’apparence, le lancement discret à l’ouverture de session et l’accès à l’écran. Activez **Privilégier la précision** si SuperCapture lit mal les petits caractères. Le premier chargement du modèle de reconnaissance peut prendre plusieurs dizaines de secondes.

Pour du texte net ou un fond transparent, choisissez le **PNG**. Le **JPEG** et le **HEIC** compressent les photos et remplacent les zones transparentes par du blanc. Une image copiée seule utilise toujours le PNG.

La bibliothèque conserve par défaut les **100 captures les plus récentes**. À chaque ajout, les plus anciennes au-delà de la limite vont dans la corbeille du Mac. Une capture ouverte, épinglée ou en vignette reste protégée pendant son utilisation. La limite ne touche pas les fichiers enregistrés avec <kbd>⌘</kbd> <kbd>S</kbd>.

Le retardateur se règle aussi dans la barre en bas de la bibliothèque. Pour annuler le décompte, refaites le raccourci.

## Désinstaller

Quittez SuperCapture. Avec Homebrew, lancez `brew uninstall --cask liliansev/supercapture/supercapture`. Pour les autres installations, mettez `/Applications/SuperCapture.app` à la corbeille.

Ces opérations laissent votre bibliothèque en place. Pour supprimer aussi les originaux, les retouches et les réglages, vérifiez d’abord vos sauvegardes. Le dossier de données a gardé son ancien nom pour que l’app retrouve vos captures. Il se trouve dans `~/Library/Containers/fr.liliansevoumian.declic/Data/Library/Application Support/Declic` depuis la version 1.5.1. Avant la migration, il se trouvait dans `~/Library/Application Support/Declic`. Les fichiers exportés séparément restent dans le dossier choisi.

## Signaler un problème

Une suggestion ou un bug ? [Ouvrez une issue](https://github.com/liliansev/supercapture/issues) en précisant la version de macOS et celle de SuperCapture.

## Licence

[PolyForm Noncommercial 1.0.0 ou PolyForm Internal Use 1.0.0](LICENSE.md), au choix © 2026 Lilian Sevoumian

- **À titre personnel ou associatif** · Vous pouvez utiliser, modifier et partager SuperCapture gratuitement, sans but commercial.
- **En entreprise ou à votre compte** · Vous pouvez utiliser et modifier SuperCapture pour votre activité, sans la distribuer en dehors de votre entreprise.

**Vendre l'app, une version modifiée ou un produit qui la contient est interdit.** Le texte des licences fait foi.
