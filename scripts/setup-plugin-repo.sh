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
# Les valeurs ne sont JAMAIS dans ce script. Une entrée par secret, nommée comme lui :
#   FREZ_DEV_HOST  FREZ_DEV_USER  FREZ_DEV_SSH_KEY  FREZ_DEV_KNOWN_HOSTS
#   FREZ_PROD_HOST FREZ_PROD_USER FREZ_PROD_SSH_KEY FREZ_PROD_KNOWN_HOSTS
# Deux sources possibles :
#   - Bitwarden (par défaut si « bw » est installé et déverrouillé, BW_SESSION exporté) :
#     *_SSH_KEY = élément de type « Clé SSH » (clé privée lue), les autres = note sécurisée
#     (contenu de la note lu) ;
#   - sinon un dossier local (par défaut ~/.frez/secrets), un fichier par secret.
# Une entrée absente est signalée et ignorée.
#
# Usage : bw unlock  (puis export BW_SESSION=…)
#         bash scripts/setup-plugin-repo.sh TeamFReZ/FReZ-Hytale-mod-Economy [dossier-secrets]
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

# Bitwarden si le CLI est là et déverrouillé, sinon le dossier local
use_bw=0
if [ -z "${2:-}" ] && command -v bw >/dev/null 2>&1 && [ -n "${BW_SESSION:-}" ]; then
  use_bw=1
fi

# Lit la valeur d'un secret sur la sortie standard ; code 1 si l'entrée n'existe pas.
read_secret() {
  local name="$1" item
  if [ "$use_bw" -eq 1 ]; then
    item="$(bw get item "$name" 2>/dev/null)" || return 1
    # Type 5 = clé SSH (clé privée) ; sinon contenu de la note sécurisée
    printf '%s' "$item" | jq -er 'if .type == 5 then .sshKey.privateKey else .notes end'
  else
    [ -f "$SECRETS_DIR/$name" ] || return 1
    cat "$SECRETS_DIR/$name"
  fi
}

if [ "$use_bw" -eq 1 ]; then
  echo "→ Secrets de déploiement (depuis Bitwarden)"
  bw sync >/dev/null
else
  echo "→ Secrets de déploiement (depuis $SECRETS_DIR)"
fi
missing=0
for name in "${SECRET_NAMES[@]}"; do
  # Passage par l'entrée standard : la valeur n'apparaît ni dans la ligne de commande ni dans l'historique
  if value="$(read_secret "$name")" && [ -n "$value" ]; then
    # Sans saut de ligne final : HOST et USER sont recollés tels quels dans la commande ssh
    printf '%s' "$value" | gh secret set "$name" --repo "$REPO"
    echo "  $name posé"
  else
    echo "  ⚠️  $name introuvable : non posé"
    missing=1
  fi
done

if [ "$missing" -eq 1 ]; then
  echo "⚠️  $REPO prêt, mais il manque des secrets : le déploiement échouera tant qu'ils ne sont pas posés"
else
  echo "✅ $REPO prêt"
fi
