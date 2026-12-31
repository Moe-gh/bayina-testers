# Bayina: Firebase Test Lab for GitHub Actions without keys (Workload Identity Federation). Run once in Google Cloud Shell.
set -e
P=bayina-9360c
gcloud config set project $P -q
gcloud services enable testing.googleapis.com toolresults.googleapis.com iamcredentials.googleapis.com sts.googleapis.com iam.googleapis.com cloudresourcemanager.googleapis.com
N=$(gcloud projects describe $P --format='value(projectNumber)')
SA=testlab-ci@$P.iam.gserviceaccount.com
gcloud iam service-accounts describe $SA >/dev/null 2>&1 || gcloud iam service-accounts create testlab-ci --display-name="Bayina Test Lab CI"
sleep 10
gcloud projects add-iam-policy-binding $P --member=serviceAccount:$SA --role=roles/editor --condition=None >/dev/null
gcloud iam workload-identity-pools describe github --location=global >/dev/null 2>&1 || gcloud iam workload-identity-pools create github --location=global --display-name="GitHub Actions"
gcloud iam workload-identity-pools providers describe erthi --location=global --workload-identity-pool=github >/dev/null 2>&1 || gcloud iam workload-identity-pools providers create-oidc erthi --location=global --workload-identity-pool=github --issuer-uri=https://token.actions.githubusercontent.com --attribute-mapping=google.subject=assertion.sub,attribute.repository=assertion.repository,attribute.ref=assertion.ref --attribute-condition="assertion.repository=='Moe-gh/ERTHI' && assertion.ref=='refs/heads/main'"
gcloud iam service-accounts add-iam-policy-binding $SA --role=roles/iam.workloadIdentityUser --member="principalSet://iam.googleapis.com/projects/$N/locations/global/workloadIdentityPools/github/attribute.repository/Moe-gh/ERTHI" >/dev/null
echo "PROVIDER=projects/$N/locations/global/workloadIdentityPools/github/providers/erthi"
echo "SA=$SA"
echo SETUP_DONE
