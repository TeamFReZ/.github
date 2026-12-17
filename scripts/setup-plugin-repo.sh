#!/usr/bin/env bash
# Prépare un dépôt de plugin FReZ créé depuis FReZ-Hytale-mod-Template :
#   - branche develop créée depuis main ;
#   - environnements GitHub « dev » et « prod », avec approbation obligatoire pour « prod » ;
#   - main protégée : fusion par PR uniquement, build vert obligatoire.
#
# Usage : bash scripts/setup-plugin-repo.sh TeamFReZ/FReZ-Hytale-mod-Economy [login-approbateur]
# Nécessite gh connecté avec un compte administrateur du dépôt.
set -euo pipefail

REPO="${1:?Usage : setup-plugin-repo.sh <propriétaire/dépôt> [login-approbateur]}"
APPROVER="${2:-jeanniardJ}"
# Nom du contrôle produit par le workflow réutilisable, appelé depuis le job « plugin » de ci.yml
REQUIRED_CHECK="plugin / Build et tests"

echo "→ Branche develop"
if ! gh api "repos/$REPO/branches/develop" >/dev/null 2>&1; then
  sha="$(gh api "repos/$REPO/git/ref/heads/main" --jq .object.sha)"
  gh api -X POST "repos/$REPO/git/refs" -f ref=refs/heads/develop -f sha="$sha" >/dev/null
  echo "  créée depuis main"
else
  echo "  déjà présente"
fi

echo "→ Environnement dev"
gh api -X PUT "repos/$REPO/environments/dev" >/dev/null

echo "→ Environnement prod (approbation de $APPROVER, déploiement depuis main uniquement)"
approver_id="$(gh api "users/$APPROVER" --jq .id)"
# Les règles d'approbation sur un dépôt privé dépendent de l'offre GitHub de l'organisation :
# en cas de refus, l'environnement est créé sans approbation et on le signale.
if ! gh api -X PUT "repos/$REPO/environments/prod" --input - >/dev/null 2>&1 <<JSON
{
  "reviewers": [{ "type": "User", "id": $approver_id }],
  "deployment_branch_policy": { "protected_branches": false, "custom_branch_policies": true }
}
JSON
then
  gh api -X PUT "repos/$REPO/environments/prod" >/dev/null
  echo "  ⚠️  approbation refusée par GitHub (offre de l'organisation ?) : environnement créé SANS approbation"
fi
gh api -X POST "repos/$REPO/environments/prod/deployment-branch-policies" -f name=main >/dev/null 2>&1 || true

echo "→ Protection de main"
if ! gh api -X PUT "repos/$REPO/branches/main/protection" --input - >/dev/null 2>&1 <<JSON
{
  "required_status_checks": { "strict": true, "contexts": ["$REQUIRED_CHECK"] },
  "enforce_admins": false,
  "required_pull_request_reviews": { "required_approving_review_count": 0 },
  "restrictions": null
}
JSON
then
  echo "  ⚠️  protection refusée par GitHub (offre de l'organisation ?) : main n'est pas protégée"
fi

echo "✅ $REPO prêt"
