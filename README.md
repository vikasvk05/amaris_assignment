# amaris_assignment

This is a dbt project built for a BigQuery data warehouse. It includes a raw source definition, a staging model, hub/link/satellite models, and schema tests.

## Project overview

- `models/sources.yaml`: defines the raw source `amaris_task_raw_layer` and maps it to the BigQuery database `learning-gcp-self-test`.
- `models/staging/stg_sales.sql`: loads the raw `sales_raw` source into a staging table.
- `models/hubs/`: contains hub models for customers and products.
- `models/links/`: contains link models for relationships.
- `models/satellites/`: contains satellite models for additional descriptive attributes.
- `models/schema.yml`: declares model metadata and schema tests.
- `macros/generate_schema_name.sql`: overrides dbt schema naming to use the configured model schema directly.

## How to run

Activate the project environment and run models:

```bash
source /home/vikas/dbt/dbt-operations/bin/activate
cd /home/vikas/dbt/amaris_assignment
dbt run --models stg_sales
```

Run tests:

```bash
dbt test
```

Generate documentation:

```bash
dbt docs generate
dbt docs serve
```

## Notes

- `schema.yml` files should stay in the `models/` directory because dbt reads model metadata from model paths.
- The BigQuery dataset name is managed in the dbt profile, and model-level `schema` configs control the target dataset for each model.
- If you see auth warnings, set your GCP project before running dbt:

```bash
gcloud config set project learning-gcp-self-test
export GOOGLE_CLOUD_PROJECT=learning-gcp-self-test
```

## Git setup

This project has been initialized as a local Git repository. To push to a remote repository, add the remote and use:

```bash
git branch -M main
git remote add origin <repo-url>
git push -u origin main
```
## Execution Example

Below is an example of a successful `dbt run` execution:

![dbt run success](docs/hub_customer.PNG)

And an example of `dbt test` output:

![dbt test results](docs/execution_logs.PNG)

And an example of `dbt docs generate` output:

![dbt docs generate results](docs/dbt_project_docs.PNG)