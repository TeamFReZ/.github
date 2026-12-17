#!/usr/bin/env bash
# Prépare un dépôt de plugin FReZ créé depuis FReZ-Hytale-mod-Template :
#   - branche develop créée depuis main ;
#   - secrets de déploiement FREZ_{DEV,PROD}_* posés sur le dépôt.
#
# Pourquoi des secrets de dépôt : l'organisation est en GitHub Free, où les secrets
# d'organisation ne sont pas lus par les dépôts privés, et où ni la protection de branche
# ni les environnements protégés n'existent pour eux. La mise en prod est donc un
# lancement manuel (« Run workflow » sur main), filtré par l'entrée prod-actors du workflow.
#
# Les valeurs ne sont JAMAIS dans ce script : elles sont lues dans un dossier local
# (par défaut ~/.frez/secrets), un fichier par secret, nommé comme le secret :
#   FREZ_DEV_HOST  FREZ_DEV_USER  FREZ_DEV_SSH_KEY  FREZ_DEV_KNOWN_HOSTS
#   FREZ_PROD_HOST FREZ_PROD_USER FREZ_PROD_SSH_KEY FREZ_PROD_KNOWN_HOSTS
# Un fichier absent est signalé et ignoré.
#
# Usage : bash scripts/setup-plugin-repo.sh TeamFReZ/FReZ-Hytale-mod-Economy [dossier-secrets]
# Nécessite gh connecté avec un compte ayant l'administration du dépôt.
set -euo pipefail

REPO="${1:?Usage : setup-plugin-repo.sh <propriétaire/dépôt> [dossier-secrets]}"
SECRETS_DIR="${2:-${FREZ_SECRETS_DIR:-$HOME/.frez/secrets}}"
SECRET_NAMES=(
  FREZ_DEV_HOST FREZ_DEV_USER FREZ_DEV_SSH_KEY FREZ_DEV_KNOWN_HOSTS
  FREZ_PROD_HOST FREZ_PROD_USER FREZ_PROD_SSH_KEY FREZ_PROD_KNOWN_HOSTS
)

echo "→ Branche develop"
if ! gh api "repos/$REPO/branches/develop" >/dev/null 2>&1; then
  sha="$(gh api "repos/$REPO/git/ref/heads/main" --jq .object.sha)"
  gh api -X POST "repos/$REPO/git/refs" -f ref=refs/heads/develop -f sha="$sha" >/dev/null
  echo "  créée depuis main"
else
  echo "  déjà présente"
fi

echo "→ Secrets de déploiement (depuis $SECRETS_DIR)"
missing=0
for name in "${SECRET_NAMES[@]}"; do
  if [ -f "$SECRETS_DIR/$name" ]; then
    # Lecture par l'entrée standard : la valeur n'apparaît ni dans la ligne de commande ni dans l'historique
    gh secret set "$name" --repo "$REPO" < "$SECRETS_DIR/$name"
    echo "  $name posé"
  else
    echo "  ⚠️  $name absent de $SECRETS_DIR : non posé"
    missing=1
  fi
done

if [ "$missing" -eq 1 ]; then
  echo "⚠️  $REPO prêt, mais il manque des secrets : le déploiement échouera tant qu'ils ne sont pas posés"
else
  echo "✅ $REPO prêt"
fi
