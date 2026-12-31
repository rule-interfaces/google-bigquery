#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import Google_Bigquery
    import HTTP
    import HTTP_Router
    import HTTP_Router_Interface
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Testing

    extension Allocations {
        static func path() -> Google.Bigquery.Path {
            let content = "{}".utf8.map(Byte.init(bitPattern:))
            let api = Google.Bigquery.API(sending: { (_: HTTP.Router.Request) async throws(Never) -> HTTP.Router.Response in
                HTTP.Router.Response(status: .ok, headers: [], content: content)
            })
            return Google.Bigquery.Path(api)
        }

        @Test
        func `Steps of the chain of calls`() {
            let api = Google.Bigquery.API(sending: { _ in HTTP.Router.Response(status: .ok) })
            let path = Google.Bigquery.Path(api)
            Self.record("Google.Bigquery.Path.init(_:)", expected: 0) {
                Benchmark.consume(Google.Bigquery.Path(api))
            }
            Self.record("Google.Bigquery.Path.projects", expected: 0) {
                Benchmark.consume(path.projects)
            }
            Self.record("Google.Bigquery.Path.Projects.resumable", expected: 0) {
                Benchmark.consume(path.projects.resumable)
            }
            Self.record("Google.Bigquery.Path.Projects.Resumable.jobs", expected: 0) {
                Benchmark.consume(path.projects.resumable.jobs)
            }
            Self.record("Google.Bigquery.Path.project(_:)", expected: 0) {
                Benchmark.consume(path.project("x"))
            }
            Self.record("Google.Bigquery.Path.Project.datasets", expected: 0) {
                Benchmark.consume(path.project("x").datasets)
            }
            Self.record("Google.Bigquery.Path.Project.jobs", expected: 0) {
                Benchmark.consume(path.project("x").jobs)
            }
            Self.record("Google.Bigquery.Path.Project.Jobs.upload", expected: 0) {
                Benchmark.consume(path.project("x").jobs.upload)
            }
            Self.record("Google.Bigquery.Path.Project.Jobs.resumable", expected: 0) {
                Benchmark.consume(path.project("x").jobs.resumable)
            }
            Self.record("Google.Bigquery.Path.Project.queries", expected: 0) {
                Benchmark.consume(path.project("x").queries)
            }
            Self.record("Google.Bigquery.Path.Project.serviceAccount", expected: 0) {
                Benchmark.consume(path.project("x").serviceAccount)
            }
            Self.record("Google.Bigquery.Path.Project.dataset(_:)", expected: 0) {
                Benchmark.consume(path.project("x").dataset("x"))
            }
            Self.record("Google.Bigquery.Path.Project.Dataset.models", expected: 0) {
                Benchmark.consume(path.project("x").dataset("x").models)
            }
            Self.record("Google.Bigquery.Path.Project.Dataset.routines", expected: 0) {
                Benchmark.consume(path.project("x").dataset("x").routines)
            }
            Self.record("Google.Bigquery.Path.Project.Dataset.tables", expected: 0) {
                Benchmark.consume(path.project("x").dataset("x").tables)
            }
            Self.record("Google.Bigquery.Path.Project.Dataset.model(_:)", expected: 0) {
                Benchmark.consume(path.project("x").dataset("x").model("x"))
            }
            Self.record("Google.Bigquery.Path.Project.Dataset.routine(_:)", expected: 0) {
                Benchmark.consume(path.project("x").dataset("x").routine("x"))
            }
            Self.record("Google.Bigquery.Path.Project.Dataset.table(_:)", expected: 0) {
                Benchmark.consume(path.project("x").dataset("x").table("x"))
            }
            Self.record("Google.Bigquery.Path.Project.Dataset.Table.rowAccessPolicies", expected: 0) {
                Benchmark.consume(path.project("x").dataset("x").table("x").rowAccessPolicies)
            }
            Self.record("Google.Bigquery.Path.Project.Dataset.Table.data", expected: 0) {
                Benchmark.consume(path.project("x").dataset("x").table("x").data)
            }
            Self.record("Google.Bigquery.Path.Project.Dataset.Table.policy(_:)", expected: 0) {
                Benchmark.consume(path.project("x").dataset("x").table("x").policy("x"))
            }
            Self.record("Google.Bigquery.Path.Project.job(_:)", expected: 0) {
                Benchmark.consume(path.project("x").job("x"))
            }
            Self.record("Google.Bigquery.Path.Project.Job.metadata", expected: 0) {
                Benchmark.consume(path.project("x").job("x").metadata)
            }
            Self.record("Google.Bigquery.Path.Project.queryResults(_:)", expected: 0) {
                Benchmark.consume(path.project("x").queryResults("x"))
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Projects.list of the chain`() async {
            let path = Self.path()
            Self.record("Google.Bigquery.Path.Projects.list(maxResults:pageToken:)", expected: 4) {
                do { Benchmark.consume(try await path.projects.list()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Projects.Resumable.Jobs.send of the chain`() async {
            let path = Self.path()
            Self.record("Google.Bigquery.Path.Projects.Resumable.Jobs.send(url:_:_:)", expected: 14) {
                do { Benchmark.consume(try await path.projects.resumable.jobs.send(url: IETF.RFC.`3986`.URI(unchecked: "https://bigquery.googleapis.com/upload"), .init(), .init([]))) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Projects.Resumable.Jobs.sendReply of the chain`() async {
            let path = Self.path()
            Self.record("Google.Bigquery.Path.Projects.Resumable.Jobs.sendReply(url:_:_:)", expected: 14) {
                do { Benchmark.consume(try await path.projects.resumable.jobs.sendReply(url: IETF.RFC.`3986`.URI(unchecked: "https://bigquery.googleapis.com/upload"), .init(), .init([]))) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Project.Datasets.list of the chain`() async {
            let path = Self.path()
            Self.record("Google.Bigquery.Path.Project.Datasets.list(all:filter:maxResults:pageToken:)", expected: 7) {
                do { Benchmark.consume(try await path.project("x").datasets.list()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Project.Datasets.create of the chain`() async {
            let path = Self.path()
            Self.record(
                "Google.Bigquery.Path.Project.Datasets.create(accessPolicyVersion:access:catalogSource:creationTime:datasetReference:defaultCollation:defaultEncryptionConfiguration:defaultPartitionExpirationMs:defaultRoundingMode:defaultTableExpirationMs:description:etag:externalCatalogDatasetOptions:externalDatasetReference:failoverReservationId:friendlyName:id:isCaseInsensitive:kind:labels:lastModifiedTime:linkedDatasetMetadata:linkedDatasetSource:location:maxTimeTravelHours:replicas:resourceTags:restrictions:satisfiesPzi:satisfiesPzs:selfLink:storageBillingModel:tags:type:)",
                expected: 18
            ) {
                do { Benchmark.consume(try await path.project("x").datasets.create()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Project.Jobs.list of the chain`() async {
            let path = Self.path()
            Self.record("Google.Bigquery.Path.Project.Jobs.list(allUsers:maxCreationTime:maxResults:minCreationTime:pageToken:parentJobId:projection:stateFilter:)", expected: 10) {
                do { Benchmark.consume(try await path.project("x").jobs.list()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Project.Jobs.create of the chain`() async {
            let path = Self.path()
            Self.record("Google.Bigquery.Path.Project.Jobs.create(configuration:etag:id:jobCreationReason:jobReference:kind:principalSubject:selfLink:statistics:status:userEmail:)", expected: 19) {
                do { Benchmark.consume(try await path.project("x").jobs.create()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Project.Jobs.Upload.create of the chain`() async {
            let path = Self.path()
            Self.record("Google.Bigquery.Path.Project.Jobs.Upload.create(_:_:)", expected: 17) {
                do { Benchmark.consume(try await path.project("x").jobs.upload.create(.init(), .init([]))) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Project.Jobs.Resumable.create of the chain`() async {
            let path = Self.path()
            Self.record(
                "Google.Bigquery.Path.Project.Jobs.Resumable.create(configuration:etag:id:jobCreationReason:jobReference:kind:principalSubject:selfLink:statistics:status:userEmail:xUploadContentType:xUploadContentLength:)",
                expected: 18
            ) {
                do { Benchmark.consume(try await path.project("x").jobs.resumable.create()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Project.Jobs.Resumable.createReply of the chain`() async {
            let path = Self.path()
            Self.record(
                "Google.Bigquery.Path.Project.Jobs.Resumable.createReply(configuration:etag:id:jobCreationReason:jobReference:kind:principalSubject:selfLink:statistics:status:userEmail:xUploadContentType:xUploadContentLength:)",
                expected: 18
            ) {
                do { Benchmark.consume(try await path.project("x").jobs.resumable.createReply()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Project.Queries.create of the chain`() async {
            let path = Self.path()
            Self.record(
                "Google.Bigquery.Path.Project.Queries.create(query:arrowSerializationOptions:connectionProperties:continuous:createSession:defaultDataset:destinationEncryptionConfiguration:dryRun:formatOptions:jobCreationMode:jobTimeoutMs:kind:labels:location:maxResults:maxSlots:maximumBytesBilled:parameterMode:preserveNulls:queryParameters:queryResultsFormat:requestId:reservation:secureContext:timeoutMs:useLegacySql:useQueryCache:writeIncrementalResults:)",
                expected: 20
            ) {
                do { Benchmark.consume(try await path.project("x").queries.create(query: "x")) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Project.ServiceAccount.get of the chain`() async {
            let path = Self.path()
            Self.record("Google.Bigquery.Path.Project.ServiceAccount.get()", expected: 7) {
                do { Benchmark.consume(try await path.project("x").serviceAccount.get()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Project.Dataset.get of the chain`() async {
            let path = Self.path()
            Self.record("Google.Bigquery.Path.Project.Dataset.get(accessPolicyVersion:datasetView:)", expected: 12) {
                do { Benchmark.consume(try await path.project("x").dataset("x").get()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Project.Dataset.replace of the chain`() async {
            let path = Self.path()
            Self.record(
                "Google.Bigquery.Path.Project.Dataset.replace(accessPolicyVersion:updateMode:access:catalogSource:creationTime:datasetReference:defaultCollation:defaultEncryptionConfiguration:defaultPartitionExpirationMs:defaultRoundingMode:defaultTableExpirationMs:description:etag:externalCatalogDatasetOptions:externalDatasetReference:failoverReservationId:friendlyName:id:isCaseInsensitive:kind:labels:lastModifiedTime:linkedDatasetMetadata:linkedDatasetSource:location:maxTimeTravelHours:replicas:resourceTags:restrictions:satisfiesPzi:satisfiesPzs:selfLink:storageBillingModel:tags:type:)",
                expected: 19
            ) {
                do { Benchmark.consume(try await path.project("x").dataset("x").replace()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Project.Dataset.update of the chain`() async {
            let path = Self.path()
            Self.record(
                "Google.Bigquery.Path.Project.Dataset.update(accessPolicyVersion:updateMode:access:catalogSource:creationTime:datasetReference:defaultCollation:defaultEncryptionConfiguration:defaultPartitionExpirationMs:defaultRoundingMode:defaultTableExpirationMs:description:etag:externalCatalogDatasetOptions:externalDatasetReference:failoverReservationId:friendlyName:id:isCaseInsensitive:kind:labels:lastModifiedTime:linkedDatasetMetadata:linkedDatasetSource:location:maxTimeTravelHours:replicas:resourceTags:restrictions:satisfiesPzi:satisfiesPzs:selfLink:storageBillingModel:tags:type:)",
                expected: 19
            ) {
                do { Benchmark.consume(try await path.project("x").dataset("x").update()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Project.Dataset.delete of the chain`() async {
            let path = Self.path()
            Self.record("Google.Bigquery.Path.Project.Dataset.delete(deleteContents:)", expected: 8) {
                do { Benchmark.consume(try await path.project("x").dataset("x").delete()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Project.Dataset.undelete of the chain`() async {
            let path = Self.path()
            Self.record("Google.Bigquery.Path.Project.Dataset.undelete(deletionTime:)", expected: 17) {
                do { Benchmark.consume(try await path.project("x").dataset("x").undelete()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Project.Dataset.Models.list of the chain`() async {
            let path = Self.path()
            Self.record("Google.Bigquery.Path.Project.Dataset.Models.list(maxResults:pageToken:)", expected: 10) {
                do { Benchmark.consume(try await path.project("x").dataset("x").models.list()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Project.Dataset.Routines.list of the chain`() async {
            let path = Self.path()
            Self.record("Google.Bigquery.Path.Project.Dataset.Routines.list(filter:maxResults:pageToken:readMask:)", expected: 12) {
                do { Benchmark.consume(try await path.project("x").dataset("x").routines.list()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Project.Dataset.Routines.create of the chain`() async {
            let path = Self.path()
            Self.record(
                "Google.Bigquery.Path.Project.Dataset.Routines.create(arguments:buildStatus:creationTime:dataGovernanceType:definitionBody:description:determinismLevel:etag:externalRuntimeOptions:importedLibraries:language:lastModifiedTime:pythonOptions:remoteFunctionOptions:returnTableType:returnType:routineReference:routineType:securityMode:sparkOptions:strictMode:)",
                expected: 22
            ) {
                do { Benchmark.consume(try await path.project("x").dataset("x").routines.create()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Project.Dataset.Tables.list of the chain`() async {
            let path = Self.path()
            Self.record("Google.Bigquery.Path.Project.Dataset.Tables.list(maxResults:pageToken:)", expected: 10) {
                do { Benchmark.consume(try await path.project("x").dataset("x").tables.list()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Project.Dataset.Tables.create of the chain`() async {
            let path = Self.path()
            Self.record(
                "Google.Bigquery.Path.Project.Dataset.Tables.create(biglakeConfiguration:cloneDefinition:clustering:creationTime:defaultCollation:defaultRoundingMode:description:encryptionConfiguration:etag:expirationTime:externalCatalogTableOptions:externalDataConfiguration:friendlyName:id:kind:labels:lastModifiedTime:location:managedTableType:materializedView:materializedViewStatus:maxStaleness:model:numActiveLogicalBytes:numActivePhysicalBytes:numBytes:numCurrentPhysicalBytes:numLongTermBytes:numLongTermLogicalBytes:numLongTermPhysicalBytes:numPartitions:numPhysicalBytes:numRows:numTimeTravelPhysicalBytes:numTotalLogicalBytes:numTotalPhysicalBytes:partitionDefinition:policyMember:rangePartitioning:replicas:requirePartitionFilter:resourceTags:restrictions:schema:selfLink:snapshotDefinition:streamingBuffer:tableConstraints:tableReference:tableReplicationInfo:timePartitioning:type:view:)",
                expected: 22
            ) {
                do { Benchmark.consume(try await path.project("x").dataset("x").tables.create()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Project.Dataset.Model.get of the chain`() async {
            let path = Self.path()
            Self.record("Google.Bigquery.Path.Project.Dataset.Model.get()", expected: 17) {
                do { Benchmark.consume(try await path.project("x").dataset("x").model("x").get()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Project.Dataset.Model.update of the chain`() async {
            let path = Self.path()
            Self.record(
                "Google.Bigquery.Path.Project.Dataset.Model.update(bestTrialId:creationTime:defaultTrialId:description:encryptionConfiguration:etag:expirationTime:featureColumns:friendlyName:hparamSearchSpaces:hparamTrials:labelColumns:labels:lastModifiedTime:location:modelReference:modelType:optimalTrialIds:remoteModelInfo:trainingRuns:transformColumns:)",
                expected: 23
            ) {
                do { Benchmark.consume(try await path.project("x").dataset("x").model("x").update()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Project.Dataset.Model.delete of the chain`() async {
            let path = Self.path()
            Self.record("Google.Bigquery.Path.Project.Dataset.Model.delete()", expected: 11) {
                do { Benchmark.consume(try await path.project("x").dataset("x").model("x").delete()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Project.Dataset.Routine.get of the chain`() async {
            let path = Self.path()
            Self.record("Google.Bigquery.Path.Project.Dataset.Routine.get(readMask:)", expected: 17) {
                do { Benchmark.consume(try await path.project("x").dataset("x").routine("x").get()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Project.Dataset.Routine.replace of the chain`() async {
            let path = Self.path()
            Self.record(
                "Google.Bigquery.Path.Project.Dataset.Routine.replace(arguments:buildStatus:creationTime:dataGovernanceType:definitionBody:description:determinismLevel:etag:externalRuntimeOptions:importedLibraries:language:lastModifiedTime:pythonOptions:remoteFunctionOptions:returnTableType:returnType:routineReference:routineType:securityMode:sparkOptions:strictMode:)",
                expected: 23
            ) {
                do { Benchmark.consume(try await path.project("x").dataset("x").routine("x").replace()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Project.Dataset.Routine.delete of the chain`() async {
            let path = Self.path()
            Self.record("Google.Bigquery.Path.Project.Dataset.Routine.delete()", expected: 11) {
                do { Benchmark.consume(try await path.project("x").dataset("x").routine("x").delete()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Project.Dataset.Routine.getIamPolicy of the chain`() async {
            let path = Self.path()
            Self.record("Google.Bigquery.Path.Project.Dataset.Routine.getIamPolicy(options:)", expected: 16) {
                do { Benchmark.consume(try await path.project("x").dataset("x").routine("x").getIamPolicy()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Project.Dataset.Routine.setIamPolicy of the chain`() async {
            let path = Self.path()
            Self.record("Google.Bigquery.Path.Project.Dataset.Routine.setIamPolicy(policy:updateMask:)", expected: 19) {
                do { Benchmark.consume(try await path.project("x").dataset("x").routine("x").setIamPolicy(policy: .init())) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Project.Dataset.Routine.testIamPermissions of the chain`() async {
            let path = Self.path()
            Self.record("Google.Bigquery.Path.Project.Dataset.Routine.testIamPermissions(permissions:)", expected: 17) {
                do { Benchmark.consume(try await path.project("x").dataset("x").routine("x").testIamPermissions()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Project.Dataset.Table.insertAll of the chain`() async {
            let path = Self.path()
            Self.record("Google.Bigquery.Path.Project.Dataset.Table.insertAll(ignoreUnknownValues:kind:rows:skipInvalidRows:templateSuffix:traceId:)", expected: 20) {
                do { Benchmark.consume(try await path.project("x").dataset("x").table("x").insertAll()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Project.Dataset.Table.get of the chain`() async {
            let path = Self.path()
            Self.record("Google.Bigquery.Path.Project.Dataset.Table.get(selectedFields:view:)", expected: 17) {
                do { Benchmark.consume(try await path.project("x").dataset("x").table("x").get()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Project.Dataset.Table.replace of the chain`() async {
            let path = Self.path()
            Self.record(
                "Google.Bigquery.Path.Project.Dataset.Table.replace(autodetectSchema:biglakeConfiguration:cloneDefinition:clustering:creationTime:defaultCollation:defaultRoundingMode:description:encryptionConfiguration:etag:expirationTime:externalCatalogTableOptions:externalDataConfiguration:friendlyName:id:kind:labels:lastModifiedTime:location:managedTableType:materializedView:materializedViewStatus:maxStaleness:model:numActiveLogicalBytes:numActivePhysicalBytes:numBytes:numCurrentPhysicalBytes:numLongTermBytes:numLongTermLogicalBytes:numLongTermPhysicalBytes:numPartitions:numPhysicalBytes:numRows:numTimeTravelPhysicalBytes:numTotalLogicalBytes:numTotalPhysicalBytes:partitionDefinition:policyMember:rangePartitioning:replicas:requirePartitionFilter:resourceTags:restrictions:schema:selfLink:snapshotDefinition:streamingBuffer:tableConstraints:tableReference:tableReplicationInfo:timePartitioning:type:view:)",
                expected: 22
            ) {
                do { Benchmark.consume(try await path.project("x").dataset("x").table("x").replace()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Project.Dataset.Table.update of the chain`() async {
            let path = Self.path()
            Self.record(
                "Google.Bigquery.Path.Project.Dataset.Table.update(autodetectSchema:biglakeConfiguration:cloneDefinition:clustering:creationTime:defaultCollation:defaultRoundingMode:description:encryptionConfiguration:etag:expirationTime:externalCatalogTableOptions:externalDataConfiguration:friendlyName:id:kind:labels:lastModifiedTime:location:managedTableType:materializedView:materializedViewStatus:maxStaleness:model:numActiveLogicalBytes:numActivePhysicalBytes:numBytes:numCurrentPhysicalBytes:numLongTermBytes:numLongTermLogicalBytes:numLongTermPhysicalBytes:numPartitions:numPhysicalBytes:numRows:numTimeTravelPhysicalBytes:numTotalLogicalBytes:numTotalPhysicalBytes:partitionDefinition:policyMember:rangePartitioning:replicas:requirePartitionFilter:resourceTags:restrictions:schema:selfLink:snapshotDefinition:streamingBuffer:tableConstraints:tableReference:tableReplicationInfo:timePartitioning:type:view:)",
                expected: 22
            ) {
                do { Benchmark.consume(try await path.project("x").dataset("x").table("x").update()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Project.Dataset.Table.delete of the chain`() async {
            let path = Self.path()
            Self.record("Google.Bigquery.Path.Project.Dataset.Table.delete()", expected: 11) {
                do { Benchmark.consume(try await path.project("x").dataset("x").table("x").delete()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Project.Dataset.Table.getIamPolicy of the chain`() async {
            let path = Self.path()
            Self.record("Google.Bigquery.Path.Project.Dataset.Table.getIamPolicy(options:)", expected: 16) {
                do { Benchmark.consume(try await path.project("x").dataset("x").table("x").getIamPolicy()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Project.Dataset.Table.setIamPolicy of the chain`() async {
            let path = Self.path()
            Self.record("Google.Bigquery.Path.Project.Dataset.Table.setIamPolicy(policy:updateMask:)", expected: 19) {
                do { Benchmark.consume(try await path.project("x").dataset("x").table("x").setIamPolicy(policy: .init())) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Project.Dataset.Table.testIamPermissions of the chain`() async {
            let path = Self.path()
            Self.record("Google.Bigquery.Path.Project.Dataset.Table.testIamPermissions(permissions:)", expected: 17) {
                do { Benchmark.consume(try await path.project("x").dataset("x").table("x").testIamPermissions()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Project.Dataset.Table.RowAccessPolicies.batchDelete of the chain`() async {
            let path = Self.path()
            Self.record("Google.Bigquery.Path.Project.Dataset.Table.RowAccessPolicies.batchDelete(policyIds:force:)", expected: 19) {
                do { Benchmark.consume(try await path.project("x").dataset("x").table("x").rowAccessPolicies.batchDelete(policyIds: ["x"])) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Project.Dataset.Table.RowAccessPolicies.list of the chain`() async {
            let path = Self.path()
            Self.record("Google.Bigquery.Path.Project.Dataset.Table.RowAccessPolicies.list(pageSize:pageToken:)", expected: 13) {
                do { Benchmark.consume(try await path.project("x").dataset("x").table("x").rowAccessPolicies.list()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Project.Dataset.Table.RowAccessPolicies.create of the chain`() async {
            let path = Self.path()
            Self.record("Google.Bigquery.Path.Project.Dataset.Table.RowAccessPolicies.create(creationTime:etag:filterPredicate:grantees:lastModifiedTime:rowAccessPolicyReference:)", expected: 22) {
                do { Benchmark.consume(try await path.project("x").dataset("x").table("x").rowAccessPolicies.create()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Project.Dataset.Table.Data.list of the chain`() async {
            let path = Self.path()
            Self.record(
                "Google.Bigquery.Path.Project.Dataset.Table.Data.list(formatOptionsTimestampOutputFormat:formatOptionsUseInt64Timestamp:maxResults:pageToken:selectedFields:startIndex:)",
                expected: 16
            ) {
                do { Benchmark.consume(try await path.project("x").dataset("x").table("x").data.list()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Project.Dataset.Table.Policy.get of the chain`() async {
            let path = Self.path()
            Self.record("Google.Bigquery.Path.Project.Dataset.Table.Policy.get()", expected: 16) {
                do { Benchmark.consume(try await path.project("x").dataset("x").table("x").policy("x").get()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Project.Dataset.Table.Policy.replace of the chain`() async {
            let path = Self.path()
            Self.record("Google.Bigquery.Path.Project.Dataset.Table.Policy.replace(creationTime:etag:filterPredicate:grantees:lastModifiedTime:rowAccessPolicyReference:)", expected: 23) {
                do { Benchmark.consume(try await path.project("x").dataset("x").table("x").policy("x").replace()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Project.Dataset.Table.Policy.delete of the chain`() async {
            let path = Self.path()
            Self.record("Google.Bigquery.Path.Project.Dataset.Table.Policy.delete(force:)", expected: 14) {
                do { Benchmark.consume(try await path.project("x").dataset("x").table("x").policy("x").delete()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Project.Dataset.Table.Policy.getIamPolicy of the chain`() async {
            let path = Self.path()
            Self.record("Google.Bigquery.Path.Project.Dataset.Table.Policy.getIamPolicy(options:)", expected: 19) {
                do { Benchmark.consume(try await path.project("x").dataset("x").table("x").policy("x").getIamPolicy()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Project.Dataset.Table.Policy.testIamPermissions of the chain`() async {
            let path = Self.path()
            Self.record("Google.Bigquery.Path.Project.Dataset.Table.Policy.testIamPermissions(permissions:)", expected: 20) {
                do { Benchmark.consume(try await path.project("x").dataset("x").table("x").policy("x").testIamPermissions()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Project.Job.cancel of the chain`() async {
            let path = Self.path()
            Self.record("Google.Bigquery.Path.Project.Job.cancel(location:)", expected: 16) {
                do { Benchmark.consume(try await path.project("x").job("x").cancel()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Project.Job.get of the chain`() async {
            let path = Self.path()
            Self.record("Google.Bigquery.Path.Project.Job.get(location:)", expected: 14) {
                do { Benchmark.consume(try await path.project("x").job("x").get()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Project.Job.Metadata.delete of the chain`() async {
            let path = Self.path()
            Self.record("Google.Bigquery.Path.Project.Job.Metadata.delete(location:)", expected: 10) {
                do { Benchmark.consume(try await path.project("x").job("x").metadata.delete()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Project.QueryResults.get of the chain`() async {
            let path = Self.path()
            Self.record(
                "Google.Bigquery.Path.Project.QueryResults.get(formatOptionsTimestampOutputFormat:formatOptionsUseInt64Timestamp:location:maxResults:pageToken:startIndex:timeoutMs:)",
                expected: 11
            ) {
                do { Benchmark.consume(try await path.project("x").queryResults("x").get()) } catch {}
            }
        }
    }
#endif
