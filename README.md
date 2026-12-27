# google-bigquery

An unofficial interface for the Google API. Not affiliated with or endorsed by Google.

Google's BigQuery API in Swift, generated from Google's discovery document.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/google-bigquery", branch: "main")`
- `.product(name: "Google Bigquery", package: "google-bigquery")`
- `.product(name: "Google Bigquery HTTP Client", package: "google-bigquery")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Google Bigquery Test Support", package: "google-bigquery")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Lazy` here has the same name as the one of guillermomuntaner/Burritos; to use both, write:

`.product(name: "Burritos", package: "Burritos", moduleAliases: ["Lazy": "BurritosLazy"])`

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Google Bigquery` (library)
- `Google Bigquery HTTP Client` (library)
- `Google Bigquery Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Operations

### `GoogleBigqueryContracts.API.Projects`

- `list(_:)`: `GET /bigquery/v2/projects`

### `GoogleBigqueryContracts.API.Projects.Datasets`

- `undelete(projectId:datasetId:_:)`: `POST /bigquery/v2/projects/{projectId}/datasets/{datasetId}:undelete`
- `get(projectId:datasetId:_:)`: `GET /bigquery/v2/projects/{projectId}/datasets/{datasetId}`
- `replace(projectId:datasetId:_:_:)`: `PUT /bigquery/v2/projects/{projectId}/datasets/{datasetId}`
- `update(projectId:datasetId:_:_:)`: `PATCH /bigquery/v2/projects/{projectId}/datasets/{datasetId}`
- `delete(projectId:datasetId:_:)`: `DELETE /bigquery/v2/projects/{projectId}/datasets/{datasetId}`
- `list(projectId:_:)`: `GET /bigquery/v2/projects/{projectId}/datasets`
- `create(projectId:_:_:)`: `POST /bigquery/v2/projects/{projectId}/datasets`

### `GoogleBigqueryContracts.API.Projects.Datasets.Models`

- `get(projectId:datasetId:modelId:)`: `GET /bigquery/v2/projects/{projectId}/datasets/{datasetId}/models/{modelId}`
- `update(projectId:datasetId:modelId:_:)`: `PATCH /bigquery/v2/projects/{projectId}/datasets/{datasetId}/models/{modelId}`
- `delete(projectId:datasetId:modelId:)`: `DELETE /bigquery/v2/projects/{projectId}/datasets/{datasetId}/models/{modelId}`
- `list(projectId:datasetId:_:)`: `GET /bigquery/v2/projects/{projectId}/datasets/{datasetId}/models`

### `GoogleBigqueryContracts.API.Projects.Datasets.Routines`

- `getIamPolicy(projectId:datasetId:routineId:_:)`: `POST /bigquery/v2/projects/{projectId}/datasets/{datasetId}/routines/{routineId}:getIamPolicy`
- `setIamPolicy(projectId:datasetId:routineId:_:)`: `POST /bigquery/v2/projects/{projectId}/datasets/{datasetId}/routines/{routineId}:setIamPolicy`
- `testIamPermissions(projectId:datasetId:routineId:_:)`: `POST /bigquery/v2/projects/{projectId}/datasets/{datasetId}/routines/{routineId}:testIamPermissions`
- `get(projectId:datasetId:routineId:_:)`: `GET /bigquery/v2/projects/{projectId}/datasets/{datasetId}/routines/{routineId}`
- `replace(projectId:datasetId:routineId:_:)`: `PUT /bigquery/v2/projects/{projectId}/datasets/{datasetId}/routines/{routineId}`
- `delete(projectId:datasetId:routineId:)`: `DELETE /bigquery/v2/projects/{projectId}/datasets/{datasetId}/routines/{routineId}`
- `list(projectId:datasetId:_:)`: `GET /bigquery/v2/projects/{projectId}/datasets/{datasetId}/routines`
- `create(projectId:datasetId:_:)`: `POST /bigquery/v2/projects/{projectId}/datasets/{datasetId}/routines`

### `GoogleBigqueryContracts.API.Projects.Datasets.Tables`

- `getIamPolicy(projectId:datasetId:tableId:_:)`: `POST /bigquery/v2/projects/{projectId}/datasets/{datasetId}/tables/{tableId}:getIamPolicy`
- `setIamPolicy(projectId:datasetId:tableId:_:)`: `POST /bigquery/v2/projects/{projectId}/datasets/{datasetId}/tables/{tableId}:setIamPolicy`
- `testIamPermissions(projectId:datasetId:tableId:_:)`: `POST /bigquery/v2/projects/{projectId}/datasets/{datasetId}/tables/{tableId}:testIamPermissions`
- `insertAll(projectId:datasetId:tableId:_:)`: `POST /bigquery/v2/projects/{projectId}/datasets/{datasetId}/tables/{tableId}/insertAll`
- `get(projectId:datasetId:tableId:_:)`: `GET /bigquery/v2/projects/{projectId}/datasets/{datasetId}/tables/{tableId}`
- `replace(projectId:datasetId:tableId:_:_:)`: `PUT /bigquery/v2/projects/{projectId}/datasets/{datasetId}/tables/{tableId}`
- `update(projectId:datasetId:tableId:_:_:)`: `PATCH /bigquery/v2/projects/{projectId}/datasets/{datasetId}/tables/{tableId}`
- `delete(projectId:datasetId:tableId:)`: `DELETE /bigquery/v2/projects/{projectId}/datasets/{datasetId}/tables/{tableId}`
- `list(projectId:datasetId:_:)`: `GET /bigquery/v2/projects/{projectId}/datasets/{datasetId}/tables`
- `create(projectId:datasetId:_:)`: `POST /bigquery/v2/projects/{projectId}/datasets/{datasetId}/tables`

### `GoogleBigqueryContracts.API.Projects.Datasets.Tables.Data`

- `list(projectId:datasetId:tableId:_:)`: `GET /bigquery/v2/projects/{projectId}/datasets/{datasetId}/tables/{tableId}/data`

### `GoogleBigqueryContracts.API.Projects.Datasets.Tables.RowAccessPolicies`

- `getIamPolicy(projectId:datasetId:tableId:policyId:_:)`: `POST /bigquery/v2/projects/{projectId}/datasets/{datasetId}/tables/{tableId}/rowAccessPolicies/{policyId}:getIamPolicy`
- `testIamPermissions(projectId:datasetId:tableId:policyId:_:)`: `POST /bigquery/v2/projects/{projectId}/datasets/{datasetId}/tables/{tableId}/rowAccessPolicies/{policyId}:testIamPermissions`
- `batchDelete(projectId:datasetId:tableId:_:)`: `POST /bigquery/v2/projects/{projectId}/datasets/{datasetId}/tables/{tableId}/rowAccessPolicies:batchDelete`
- `get(projectId:datasetId:tableId:policyId:)`: `GET /bigquery/v2/projects/{projectId}/datasets/{datasetId}/tables/{tableId}/rowAccessPolicies/{policyId}`
- `replace(projectId:datasetId:tableId:policyId:_:)`: `PUT /bigquery/v2/projects/{projectId}/datasets/{datasetId}/tables/{tableId}/rowAccessPolicies/{policyId}`
- `delete(projectId:datasetId:tableId:policyId:_:)`: `DELETE /bigquery/v2/projects/{projectId}/datasets/{datasetId}/tables/{tableId}/rowAccessPolicies/{policyId}`
- `list(projectId:datasetId:tableId:_:)`: `GET /bigquery/v2/projects/{projectId}/datasets/{datasetId}/tables/{tableId}/rowAccessPolicies`
- `create(projectId:datasetId:tableId:_:)`: `POST /bigquery/v2/projects/{projectId}/datasets/{datasetId}/tables/{tableId}/rowAccessPolicies`

### `GoogleBigqueryContracts.API.Projects.Jobs`

- `cancel(projectId:jobId:_:)`: `POST /bigquery/v2/projects/{projectId}/jobs/{jobId}/cancel`
- `get(projectId:jobId:_:)`: `GET /bigquery/v2/projects/{projectId}/jobs/{jobId}`
- `list(projectId:_:)`: `GET /bigquery/v2/projects/{projectId}/jobs`
- `create(projectId:_:)`: `POST /bigquery/v2/projects/{projectId}/jobs`

### `GoogleBigqueryContracts.API.Projects.Jobs.Metadata`

- `delete(projectId:jobId:_:)`: `DELETE /bigquery/v2/projects/{projectId}/jobs/{jobId}/delete`

### `GoogleBigqueryContracts.API.Projects.Jobs.Resumable`

- `create(projectId:_:_:)`: `POST /resumable/upload/bigquery/v2/projects/{projectId}/jobs?uploadType=resumable`

### `GoogleBigqueryContracts.API.Projects.Jobs.Upload`

- `create(projectId:_:)`: `POST /upload/bigquery/v2/projects/{projectId}/jobs?uploadType=media`

### `GoogleBigqueryContracts.API.Projects.Queries`

- `get(projectId:jobId:_:)`: `GET /bigquery/v2/projects/{projectId}/queries/{jobId}`
- `create(projectId:_:)`: `POST /bigquery/v2/projects/{projectId}/queries`

### `GoogleBigqueryContracts.API.Projects.Resumable.Jobs`

- `send(url:_:_:)`: `PUT`, route not read

### `GoogleBigqueryContracts.API.Projects.ServiceAccount`

- `get(projectId:)`: `GET /bigquery/v2/projects/{projectId}/serviceAccount`

## Laws

- `Google.Bigquery.API.Laws.reads(_:)`

## Left out

- The one-request upload of a load job (`uploadType=multipart`, the job and its data as two parts): the generated `jobs.upload.create` sends the bytes alone, without a job configuration. Upload a load job with its configuration by the resumable upload: `jobs.resumable.createReply` starts a session, and `projects.resumable.jobs.send` sends the data to the address it gives.
- The BigQuery Storage Read and Write APIs: Google offers them over gRPC, and this description does not hold them.
- Signing in: the client takes an access token, and [google-identity](https://github.com/rule-interfaces/google-identity) gives one.

## Notice

This package is independent of Google: it is not made, checked or endorsed by the company.

The files in the `Generated` folders are written by [rule-codes/openapi](https://github.com/rule-codes/openapi) from `Tests/Fixtures/openapi.json`, which [rule-codes/google-discovery](https://github.com/rule-codes/google-discovery) makes from Google's own description of the API. That description, `Tests/Fixtures/discovery.json`, is [`discoveries/bigquery.v2.json`](https://github.com/googleapis/discovery-artifact-manager/blob/74974bffca749de796f2156a42beba36873053a6/discoveries/bigquery.v2.json) of googleapis/discovery-artifact-manager, revision 20261130, unchanged. It keeps its own licence, Apache 2.0 (`Tests/Fixtures/LICENSE`); the AGPL and the commercial licence cover only what we add.

`swift run --traits Generator "Google Bigquery Generator" generate` writes the files again, and `coverage` in its place lists what is missing.
