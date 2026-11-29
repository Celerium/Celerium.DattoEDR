---
title: Tracking CSV
parent: Home
nav_order: 2
---

# Tracking CSV

When updating the documentation for this project, the tracking CSV plays a huge part in organizing of the markdown documents. Any new functions or endpoints should be added to the tracking CSV when publishing an updated module or documentation version.

{: .warning }
I recommend downloading the CSV from the link provided rather then viewing the table below.

[Tracking CSV](https://github.com/Celerium/Celerium.DattoEDR/blob/main/docs/endpoints.csv)

---

## CSV markdown table

|Category|EndpointUri|Method|Function|Example|Complete|Notes|
|--------|-----------|------|--------|-------|--------|-----|
|Internal||GET|ConvertTo-DattoEDRQueryString|N/A|Yes||
|Internal||GET|Get-DattoEDRUriParameter|N/A|Yes||
|Internal||GET|Invoke-DattoEDRRequest|N/A|Yes||
|Internal||PUT|Add-DattoEDRAPIKey|N/A|Yes||
|Internal||GET|Get-DattoEDRAPIKey|N/A|Yes||
|Internal||DELETE|Remove-DattoEDRAPIKey|N/A|Yes||
|Internal||GET|Test-DattoEDRAPIKey|N/A|Yes||
|Internal||PUT|Add-DattoEDRBaseURI|N/A|Yes||
|Internal||GET|Get-DattoEDRBaseURI|N/A|Yes||
|Internal||DELETE|Remove-DattoEDRBaseURI|N/A|Yes||
|Internal||PUT|Export-DattoEDRModuleSettings|N/A|Yes||
|Internal||GET|Get-DattoEDRModuleSettings|N/A|Yes||
|Internal||GET|Import-DattoEDRModuleSettings|N/A|Yes||
|Internal||DELETE|Remove-DattoEDRModuleSettings|N/A|Yes||
|Ada|/api/Ada/token|GET|Get-DattoEDRAdaToken||Yes|Returns sensitive data|
|AgentDetail|/api/AgentDetails/change-stream|GET|Get-DattoEDRAgentDetailsChangeStream||Yes|Streaming endpoint|
|AgentDetail|/api/AgentDetails/change-stream|POST|New-DattoEDRAgentDetailsChangeStream||Yes|Streaming endpoint; Write|
|AgentDetail|/api/AgentDetails/count|GET|Get-DattoEDRAgentDetailsCount||Yes||
|AgentDetail|/api/AgentDetails/csv|POST|New-DattoEDRAgentDetailsCsv||Yes|Write|
|AgentDetail|/api/AgentDetails/findOne|GET|Get-DattoEDRAgentDetailsFindOne||Yes||
|AgentDetail|/api/AgentDetails/replaceOrCreate|POST|New-DattoEDRAgentDetailsReplaceOrCreate||Yes|Write|
|AgentDetail|/api/AgentDetails/update|POST|New-DattoEDRAgentDetailsUpdate||Yes|Write|
|AgentDetail|/api/AgentDetails/upsertWithWhere|POST|New-DattoEDRAgentDetailsUpsertWithWhere||Yes|Write|
|AgentDetail|/api/AgentDetails/{id}/deviceGroup|GET|Get-DattoEDRAgentDetailsDeviceGroup||Yes||
|AgentDetail|/api/AgentDetails/{id}/deviceGroup|POST|New-DattoEDRAgentDetailsDeviceGroup||Yes|Write|
|AgentDetail|/api/AgentDetails/{id}/deviceGroup|PUT|Set-DattoEDRAgentDetailsDeviceGroup||Yes|Write|
|AgentDetail|/api/AgentDetails/{id}/deviceGroup|DELETE|Remove-DattoEDRAgentDetailsDeviceGroup||Yes|Write|
|AgentDetail|/api/AgentDetails/{id}/exists|GET|Get-DattoEDRAgentDetailsExists||Yes||
|AgentDetail|/api/AgentDetails/{id}/location|GET|Get-DattoEDRAgentDetailsLocation||Yes||
|AgentDetail|/api/AgentDetails/{id}/organization|GET|Get-DattoEDRAgentDetailsOrganization||Yes||
|AgentDetail|/api/AgentDetails/{id}/replace|POST|New-DattoEDRAgentDetailsReplace||Yes|Write|
|AgentDetail|/api/AgentDetails/{id}|GET|Get-DattoEDRAgentDetails||Yes|Parameter set ById|
|AgentDetail|/api/AgentDetails/{id}|PUT|Set-DattoEDRAgentDetailsPut||Yes|Parameter set ById; Write|
|AgentDetail|/api/AgentDetails/{id}|PATCH|Set-DattoEDRAgentDetailsPatch||Yes|Parameter set ById; Write|
|AgentDetail|/api/AgentDetails/{id}|DELETE|Remove-DattoEDRAgentDetails||Yes|Parameter set ById; Write|
|AgentDetail|/api/AgentDetails|GET|Get-DattoEDRAgentDetails||Yes||
|AgentDetail|/api/AgentDetails|POST|New-DattoEDRAgentDetails||Yes|Write|
|AgentDetail|/api/AgentDetails|PUT|Set-DattoEDRAgentDetailsPut||Yes|Write|
|AgentDetail|/api/AgentDetails|PATCH|Set-DattoEDRAgentDetailsPatch||Yes|Write|
|AgentDetail|/api/AgentDetails|DELETE|Remove-DattoEDRAgentDetails||Yes|Write|
|AgentJob|/api/AgentJobs/count|GET|Get-DattoEDRAgentJobsCount||Yes||
|AgentJob|/api/AgentJobs/findOne|GET|Get-DattoEDRAgentJobsFindOne||Yes||
|AgentJob|/api/AgentJobs/{id}/exists|GET|Get-DattoEDRAgentJobsExists||Yes||
|AgentJob|/api/AgentJobs/{id}|GET|Get-DattoEDRAgentJobs||Yes|Parameter set ById|
|AgentJob|/api/AgentJobs|GET|Get-DattoEDRAgentJobs||Yes||
|AgentKeyDetail|/api/AgentKeyDetails/change-stream|GET|Get-DattoEDRAgentKeyDetailsChangeStream||Yes|Streaming endpoint|
|AgentKeyDetail|/api/AgentKeyDetails/change-stream|POST|New-DattoEDRAgentKeyDetailsChangeStream||Yes|Streaming endpoint; Write|
|AgentKeyDetail|/api/AgentKeyDetails/count|GET|Get-DattoEDRAgentKeyDetailsCount||Yes||
|AgentKeyDetail|/api/AgentKeyDetails/csv|POST|New-DattoEDRAgentKeyDetailsCsv||Yes|Write|
|AgentKeyDetail|/api/AgentKeyDetails/findOne|GET|Get-DattoEDRAgentKeyDetailsFindOne||Yes||
|AgentKeyDetail|/api/AgentKeyDetails/replaceOrCreate|POST|New-DattoEDRAgentKeyDetailsReplaceOrCreate||Yes|Write|
|AgentKeyDetail|/api/AgentKeyDetails/update|POST|New-DattoEDRAgentKeyDetailsUpdate||Yes|Write|
|AgentKeyDetail|/api/AgentKeyDetails/upsertWithWhere|POST|New-DattoEDRAgentKeyDetailsUpsertWithWhere||Yes|Write|
|AgentKeyDetail|/api/AgentKeyDetails/{id}/exists|GET|Get-DattoEDRAgentKeyDetailsExists||Yes||
|AgentKeyDetail|/api/AgentKeyDetails/{id}/replace|POST|New-DattoEDRAgentKeyDetailsReplace||Yes|Write|
|AgentKeyDetail|/api/AgentKeyDetails/{id}/target|GET|Get-DattoEDRAgentKeyDetailsTarget||Yes||
|AgentKeyDetail|/api/AgentKeyDetails/{id}/user|GET|Get-DattoEDRAgentKeyDetailsUser||Yes||
|AgentKeyDetail|/api/AgentKeyDetails/{id}|GET|Get-DattoEDRAgentKeyDetails||Yes|Parameter set ById|
|AgentKeyDetail|/api/AgentKeyDetails/{id}|PUT|Set-DattoEDRAgentKeyDetailsPut||Yes|Parameter set ById; Write|
|AgentKeyDetail|/api/AgentKeyDetails/{id}|PATCH|Set-DattoEDRAgentKeyDetailsPatch||Yes|Parameter set ById; Write|
|AgentKeyDetail|/api/AgentKeyDetails/{id}|DELETE|Remove-DattoEDRAgentKeyDetails||Yes|Parameter set ById; Write|
|AgentKeyDetail|/api/AgentKeyDetails|GET|Get-DattoEDRAgentKeyDetails||Yes||
|AgentKeyDetail|/api/AgentKeyDetails|POST|New-DattoEDRAgentKeyDetails||Yes|Write|
|AgentKeyDetail|/api/AgentKeyDetails|PUT|Set-DattoEDRAgentKeyDetailsPut||Yes|Write|
|AgentKeyDetail|/api/AgentKeyDetails|PATCH|Set-DattoEDRAgentKeyDetailsPatch||Yes|Write|
|AgentKeyDetail|/api/AgentKeyDetails|DELETE|Remove-DattoEDRAgentKeyDetails||Yes|Write|
|AgentKey|/api/AgentKeys/assignTarget|POST|New-DattoEDRAgentKeysAssignTarget||Yes|Write|
|AgentKey|/api/AgentKeys/change-stream|GET|Get-DattoEDRAgentKeysChangeStream||Yes|Streaming endpoint|
|AgentKey|/api/AgentKeys/change-stream|POST|New-DattoEDRAgentKeysChangeStream||Yes|Streaming endpoint; Write|
|AgentKey|/api/AgentKeys/count|GET|Get-DattoEDRAgentKeysCount||Yes||
|AgentKey|/api/AgentKeys/csv|POST|New-DattoEDRAgentKeysCsv||Yes|Write|
|AgentKey|/api/AgentKeys/downloadLink|GET|Get-DattoEDRAgentKeysDownloadLink||Yes|Returns sensitive data|
|AgentKey|/api/AgentKeys/findOne|GET|Get-DattoEDRAgentKeysFindOne||Yes||
|AgentKey|/api/AgentKeys/replaceOrCreate|POST|New-DattoEDRAgentKeysReplaceOrCreate||Yes|Write|
|AgentKey|/api/AgentKeys/update|POST|New-DattoEDRAgentKeysUpdate||Yes|Write|
|AgentKey|/api/AgentKeys/upsertWithWhere|POST|New-DattoEDRAgentKeysUpsertWithWhere||Yes|Write|
|AgentKey|/api/AgentKeys/{id}/exists|GET|Get-DattoEDRAgentKeysExists||Yes||
|AgentKey|/api/AgentKeys/{id}/replace|POST|New-DattoEDRAgentKeysReplace||Yes|Write|
|AgentKey|/api/AgentKeys/{id}/target|GET|Get-DattoEDRAgentKeysTarget||Yes||
|AgentKey|/api/AgentKeys/{id}/user|GET|Get-DattoEDRAgentKeysUser||Yes||
|AgentKey|/api/AgentKeys/{id}|GET|Get-DattoEDRAgentKeys||Yes|Parameter set ById|
|AgentKey|/api/AgentKeys/{id}|PUT|Set-DattoEDRAgentKeysPut||Yes|Parameter set ById; Write|
|AgentKey|/api/AgentKeys/{id}|PATCH|Set-DattoEDRAgentKeysPatch||Yes|Parameter set ById; Write|
|AgentKey|/api/AgentKeys/{id}|DELETE|Remove-DattoEDRAgentKeys||Yes|Parameter set ById; Write|
|AgentKey|/api/AgentKeys|GET|Get-DattoEDRAgentKeys||Yes||
|AgentKey|/api/AgentKeys|POST|New-DattoEDRAgentKeys||Yes|Write|
|AgentKey|/api/AgentKeys|PUT|Set-DattoEDRAgentKeysPut||Yes|Write|
|AgentKey|/api/AgentKeys|PATCH|Set-DattoEDRAgentKeysPatch||Yes|Write|
|AgentKey|/api/AgentKeys|DELETE|Remove-DattoEDRAgentKeys||Yes|Write|
|AgentMetric|/api/AgentMetrics/change-stream|GET|Get-DattoEDRAgentMetricsChangeStream||Yes|Streaming endpoint|
|AgentMetric|/api/AgentMetrics/change-stream|POST|New-DattoEDRAgentMetricsChangeStream||Yes|Streaming endpoint; Write|
|AgentMetric|/api/AgentMetrics/count|GET|Get-DattoEDRAgentMetricsCount||Yes||
|AgentMetric|/api/AgentMetrics/csv|POST|New-DattoEDRAgentMetricsCsv||Yes|Write|
|AgentMetric|/api/AgentMetrics/findOne|GET|Get-DattoEDRAgentMetricsFindOne||Yes||
|AgentMetric|/api/AgentMetrics/replaceOrCreate|POST|New-DattoEDRAgentMetricsReplaceOrCreate||Yes|Write|
|AgentMetric|/api/AgentMetrics/update|POST|New-DattoEDRAgentMetricsUpdate||Yes|Write|
|AgentMetric|/api/AgentMetrics/upsertWithWhere|POST|New-DattoEDRAgentMetricsUpsertWithWhere||Yes|Write|
|AgentMetric|/api/AgentMetrics/{id}/exists|GET|Get-DattoEDRAgentMetricsExists||Yes||
|AgentMetric|/api/AgentMetrics/{id}/replace|POST|New-DattoEDRAgentMetricsReplace||Yes|Write|
|AgentMetric|/api/AgentMetrics/{id}|GET|Get-DattoEDRAgentMetrics||Yes|Parameter set ById|
|AgentMetric|/api/AgentMetrics/{id}|PUT|Set-DattoEDRAgentMetricsPut||Yes|Parameter set ById; Write|
|AgentMetric|/api/AgentMetrics/{id}|PATCH|Set-DattoEDRAgentMetricsPatch||Yes|Parameter set ById; Write|
|AgentMetric|/api/AgentMetrics/{id}|DELETE|Remove-DattoEDRAgentMetrics||Yes|Parameter set ById; Write|
|AgentMetric|/api/AgentMetrics|GET|Get-DattoEDRAgentMetrics||Yes||
|AgentMetric|/api/AgentMetrics|POST|New-DattoEDRAgentMetrics||Yes|Write|
|AgentMetric|/api/AgentMetrics|PUT|Set-DattoEDRAgentMetricsPut||Yes|Write|
|AgentMetric|/api/AgentMetrics|PATCH|Set-DattoEDRAgentMetricsPatch||Yes|Write|
|AgentMetric|/api/AgentMetrics|DELETE|Remove-DattoEDRAgentMetrics||Yes|Write|
|AgentStatusMonitoring|/api/AgentStatusMonitorings/change-stream|GET|Get-DattoEDRAgentStatusMonitoringsChangeStream||Yes|Streaming endpoint|
|AgentStatusMonitoring|/api/AgentStatusMonitorings/change-stream|POST|New-DattoEDRAgentStatusMonitoringsChangeStream||Yes|Streaming endpoint; Write|
|AgentStatusMonitoring|/api/AgentStatusMonitorings/count|GET|Get-DattoEDRAgentStatusMonitoringsCount||Yes||
|AgentStatusMonitoring|/api/AgentStatusMonitorings/csv|POST|New-DattoEDRAgentStatusMonitoringsCsv||Yes|Write|
|AgentStatusMonitoring|/api/AgentStatusMonitorings/findOne|GET|Get-DattoEDRAgentStatusMonitoringsFindOne||Yes||
|AgentStatusMonitoring|/api/AgentStatusMonitorings/replaceOrCreate|POST|New-DattoEDRAgentStatusMonitoringsReplaceOrCreate||Yes|Write|
|AgentStatusMonitoring|/api/AgentStatusMonitorings/update|POST|New-DattoEDRAgentStatusMonitoringsUpdate||Yes|Write|
|AgentStatusMonitoring|/api/AgentStatusMonitorings/upsertWithWhere|POST|New-DattoEDRAgentStatusMonitoringsUpsertWithWhere||Yes|Write|
|AgentStatusMonitoring|/api/AgentStatusMonitorings/{id}/exists|GET|Get-DattoEDRAgentStatusMonitoringsExists||Yes||
|AgentStatusMonitoring|/api/AgentStatusMonitorings/{id}/replace|POST|New-DattoEDRAgentStatusMonitoringsReplace||Yes|Write|
|AgentStatusMonitoring|/api/AgentStatusMonitorings/{id}|GET|Get-DattoEDRAgentStatusMonitorings||Yes|Parameter set ById|
|AgentStatusMonitoring|/api/AgentStatusMonitorings/{id}|PUT|Set-DattoEDRAgentStatusMonitoringsPut||Yes|Parameter set ById; Write|
|AgentStatusMonitoring|/api/AgentStatusMonitorings/{id}|PATCH|Set-DattoEDRAgentStatusMonitoringsPatch||Yes|Parameter set ById; Write|
|AgentStatusMonitoring|/api/AgentStatusMonitorings/{id}|DELETE|Remove-DattoEDRAgentStatusMonitoringsById||Yes|Write|
|AgentStatusMonitoring|/api/AgentStatusMonitorings|GET|Get-DattoEDRAgentStatusMonitorings||Yes||
|AgentStatusMonitoring|/api/AgentStatusMonitorings|POST|New-DattoEDRAgentStatusMonitorings||Yes|Write|
|AgentStatusMonitoring|/api/AgentStatusMonitorings|PUT|Set-DattoEDRAgentStatusMonitoringsPut||Yes|Write|
|AgentStatusMonitoring|/api/AgentStatusMonitorings|PATCH|Set-DattoEDRAgentStatusMonitoringsPatch||Yes|Write|
|Agent|/api/Agents/alert|POST|New-DattoEDRAgentsAlert||Yes|Write|
|Agent|/api/Agents/amsiKeywords|GET|Get-DattoEDRAgentsAmsiKeywords||Yes||
|Agent|/api/Agents/approve|POST|New-DattoEDRAgentsApprove||Yes|Write|
|Agent|/api/Agents/assignDeviceGroup|POST|New-DattoEDRAgentsAssignDeviceGroup||Yes|Write|
|Agent|/api/Agents/assignLicenses|POST|New-DattoEDRAgentsAssignLicenses||Yes|Write|
|Agent|/api/Agents/assignTarget|POST|New-DattoEDRAgentsAssignTarget||Yes|Write|
|Agent|/api/Agents/bulkSave|PATCH|Set-DattoEDRAgentsBulkSave||Yes|Write|
|Agent|/api/Agents/change-stream|GET|Get-DattoEDRAgentsChangeStream||Yes|Streaming endpoint|
|Agent|/api/Agents/change-stream|POST|New-DattoEDRAgentsChangeStream||Yes|Streaming endpoint; Write|
|Agent|/api/Agents/compatibility/{type}|GET|Get-DattoEDRAgentsCompatibilityByType||Yes||
|Agent|/api/Agents/completeJob|POST|New-DattoEDRAgentsCompleteJob||Yes|Write|
|Agent|/api/Agents/count|GET|Get-DattoEDRAgentsCount|Invoke-AgentInventoryExample|Yes||
|Agent|/api/Agents/csv|POST|New-DattoEDRAgentsCsv||Yes|Write|
|Agent|/api/Agents/deny|POST|New-DattoEDRAgentsDeny||Yes|Write|
|Agent|/api/Agents/downloadUrl|GET|Get-DattoEDRAgentsDownloadUrl||Yes|Returns sensitive data|
|Agent|/api/Agents/download|GET|Get-DattoEDRAgentsDownload||Yes||
|Agent|/api/Agents/export|GET|Get-DattoEDRAgentsExport||Yes||
|Agent|/api/Agents/failJob|POST|New-DattoEDRAgentsFailJob||Yes|Write|
|Agent|/api/Agents/finalizeTask|POST|New-DattoEDRAgentsFinalizeTask||Yes|Write|
|Agent|/api/Agents/findOne|GET|Get-DattoEDRAgentsFindOne||Yes||
|Agent|/api/Agents/heartbeat|POST|New-DattoEDRAgentsHeartbeat||Yes|Write|
|Agent|/api/Agents/logUninstall|POST|New-DattoEDRAgentsLogUninstall||Yes|Write|
|Agent|/api/Agents/message|POST|New-DattoEDRAgentsMessage||Yes|Write|
|Agent|/api/Agents/platforms|GET|Get-DattoEDRAgentsPlatforms||Yes||
|Agent|/api/Agents/policies|GET|Get-DattoEDRAgentsPolicies||Yes||
|Agent|/api/Agents/progress|POST|New-DattoEDRAgentsProgress||Yes|Write|
|Agent|/api/Agents/quarantineItem|POST|New-DattoEDRAgentsQuarantineItem||Yes|Write|
|Agent|/api/Agents/register|POST|New-DattoEDRAgentsRegister||Yes|Write|
|Agent|/api/Agents/replaceOrCreate|POST|New-DattoEDRAgentsReplaceOrCreate||Yes|Write|
|Agent|/api/Agents/rules|GET|Get-DattoEDRAgentsRules||Yes||
|Agent|/api/Agents/rwMetric|POST|New-DattoEDRAgentsRwMetric||Yes|Write|
|Agent|/api/Agents/scanHistory|GET|Get-DattoEDRAgentsScanHistory||Yes||
|Agent|/api/Agents/scan|POST|New-DattoEDRAgentsScan||Yes|Write|
|Agent|/api/Agents/suppressions|GET|Get-DattoEDRAgentsSuppressions||Yes||
|Agent|/api/Agents/tenantSummary|GET|Get-DattoEDRAgentsTenantSummary||Yes||
|Agent|/api/Agents/toggleIsolation|POST|New-DattoEDRAgentsToggleIsolation||Yes|Write|
|Agent|/api/Agents/unassignDeviceGroup|POST|New-DattoEDRAgentsUnassignDeviceGroup||Yes|Write|
|Agent|/api/Agents/unassignLicenses|POST|New-DattoEDRAgentsUnassignLicenses||Yes|Write|
|Agent|/api/Agents/uninstall|POST|New-DattoEDRAgentsUninstall||Yes|Write|
|Agent|/api/Agents/update|POST|New-DattoEDRAgentsUpdate||Yes|Write|
|Agent|/api/Agents/uploadCompleted|POST|New-DattoEDRAgentsUploadCompleted||Yes|Write|
|Agent|/api/Agents/uploadUrl|GET|Get-DattoEDRAgentsUploadUrl||Yes||
|Agent|/api/Agents/upsertWithWhere|POST|New-DattoEDRAgentsUpsertWithWhere||Yes|Write|
|Agent|/api/Agents/verifyUninstall|POST|New-DattoEDRAgentsVerifyUninstall||Yes|Write|
|Agent|/api/Agents/{id}/deviceGroup|GET|Get-DattoEDRAgentsDeviceGroup||Yes||
|Agent|/api/Agents/{id}/deviceGroup|POST|New-DattoEDRAgentsDeviceGroup||Yes|Write|
|Agent|/api/Agents/{id}/deviceGroup|PUT|Set-DattoEDRAgentsDeviceGroup||Yes|Write|
|Agent|/api/Agents/{id}/deviceGroup|DELETE|Remove-DattoEDRAgentsDeviceGroup||Yes|Write|
|Agent|/api/Agents/{id}/exists|GET|Get-DattoEDRAgentsExists||Yes||
|Agent|/api/Agents/{id}/getAgentPolicies|GET|Get-DattoEDRAgentsAgentPolicies||Yes||
|Agent|/api/Agents/{id}/isActive|GET|Get-DattoEDRAgentsIsActive||Yes||
|Agent|/api/Agents/{id}/pulsewayRemoteSessions|GET|Get-DattoEDRAgentsPulsewayRemoteSessions||Yes||
|Agent|/api/Agents/{id}/rename|PATCH|Set-DattoEDRAgentsRename||Yes|Write|
|Agent|/api/Agents/{id}/replace|POST|New-DattoEDRAgentsReplace||Yes|Write|
|Agent|/api/Agents/{id}/retrieveLogs|POST|New-DattoEDRAgentsRetrieveLogs||Yes|Write|
|Agent|/api/Agents/{id}/toggleMetricsCollection|POST|New-DattoEDRAgentsToggleMetricsCollection||Yes|Write|
|Agent|/api/Agents/{id}/toggleVerboseLogging|POST|New-DattoEDRAgentsToggleVerboseLogging||Yes|Write|
|Agent|/api/Agents/{id}/uninstall|POST|New-DattoEDRAgentsByIdUninstall||Yes|Write|
|Agent|/api/Agents/{id}/vsaRemoteSessions|GET|Get-DattoEDRAgentsVsaRemoteSessions||Yes||
|Agent|/api/Agents/{id}|GET|Get-DattoEDRAgents|Invoke-AgentInventoryExample|Yes|Parameter set ById|
|Agent|/api/Agents/{id}|PUT|Set-DattoEDRAgentsPut||Yes|Parameter set ById; Write|
|Agent|/api/Agents/{id}|PATCH|Set-DattoEDRAgentsPatch||Yes|Parameter set ById; Write|
|Agent|/api/Agents/{id}|DELETE|Remove-DattoEDRAgents||Yes|Parameter set ById; Write|
|Agent|/api/Agents|GET|Get-DattoEDRAgents|Invoke-AgentInventoryExample|Yes||
|Agent|/api/Agents|POST|New-DattoEDRAgents||Yes|Write|
|Agent|/api/Agents|PUT|Set-DattoEDRAgentsPut||Yes|Write|
|Agent|/api/Agents|PATCH|Set-DattoEDRAgentsPatch||Yes|Write|
|Agent|/api/Agents|DELETE|Remove-DattoEDRAgents||Yes|Write|
|AlertDetail|/api/AlertDetails/count|GET|Get-DattoEDRAlertDetailsCount||Yes||
|AlertDetail|/api/AlertDetails/csv|POST|New-DattoEDRAlertDetailsCsv||Yes|Write|
|AlertDetail|/api/AlertDetails/findOne|GET|Get-DattoEDRAlertDetailsFindOne||Yes||
|AlertDetail|/api/AlertDetails/{id}/comments/count|GET|Get-DattoEDRAlertDetailsCommentsCount||Yes||
|AlertDetail|/api/AlertDetails/{id}/comments/{fk}|GET|Get-DattoEDRAlertDetailsComments||Yes|Parameter set ById|
|AlertDetail|/api/AlertDetails/{id}/comments/{fk}|PUT|Set-DattoEDRAlertDetailsCommentsById||Yes|Write|
|AlertDetail|/api/AlertDetails/{id}/comments/{fk}|DELETE|Remove-DattoEDRAlertDetailsCommentsById||Yes|Write|
|AlertDetail|/api/AlertDetails/{id}/comments|GET|Get-DattoEDRAlertDetailsComments||Yes||
|AlertDetail|/api/AlertDetails/{id}/comments|POST|New-DattoEDRAlertDetailsComments||Yes|Write|
|AlertDetail|/api/AlertDetails/{id}/comments|DELETE|Remove-DattoEDRAlertDetailsComments||Yes|Write|
|AlertDetail|/api/AlertDetails/{id}/exists|GET|Get-DattoEDRAlertDetailsExists||Yes||
|AlertDetail|/api/AlertDetails/{id}/response/count|GET|Get-DattoEDRAlertDetailsResponseCount||Yes||
|AlertDetail|/api/AlertDetails/{id}/response/{fk}|GET|Get-DattoEDRAlertDetailsResponse||Yes|Parameter set ById|
|AlertDetail|/api/AlertDetails/{id}/response/{fk}|PUT|Set-DattoEDRAlertDetailsResponseById||Yes|Write|
|AlertDetail|/api/AlertDetails/{id}/response/{fk}|DELETE|Remove-DattoEDRAlertDetailsResponseById||Yes|Write|
|AlertDetail|/api/AlertDetails/{id}/response|GET|Get-DattoEDRAlertDetailsResponse||Yes||
|AlertDetail|/api/AlertDetails/{id}/response|POST|New-DattoEDRAlertDetailsResponse||Yes|Write|
|AlertDetail|/api/AlertDetails/{id}/response|DELETE|Remove-DattoEDRAlertDetailsResponse||Yes|Write|
|AlertDetail|/api/AlertDetails/{id}|GET|Get-DattoEDRAlertDetails||Yes|Parameter set ById|
|AlertDetail|/api/AlertDetails|GET|Get-DattoEDRAlertDetails||Yes||
|AlertRecommendation|/api/AlertRecommendations/count|GET|Get-DattoEDRAlertRecommendationsCount||Yes||
|AlertRecommendation|/api/AlertRecommendations/csv|POST|New-DattoEDRAlertRecommendationsCsv||Yes|Write|
|AlertRecommendation|/api/AlertRecommendations/findOne|GET|Get-DattoEDRAlertRecommendationsFindOne||Yes||
|AlertRecommendation|/api/AlertRecommendations/{id}/exists|GET|Get-DattoEDRAlertRecommendationsExists||Yes||
|AlertRecommendation|/api/AlertRecommendations/{id}|GET|Get-DattoEDRAlertRecommendations||Yes|Parameter set ById|
|AlertRecommendation|/api/AlertRecommendations|GET|Get-DattoEDRAlertRecommendations||Yes||
|Alert|/api/Alerts/archive|POST|New-DattoEDRAlertsArchive||Yes|Write|
|Alert|/api/Alerts/count|GET|Get-DattoEDRAlertsCount|Invoke-AlertOverviewExample|Yes||
|Alert|/api/Alerts/csv|POST|New-DattoEDRAlertsCsv||Yes|Write|
|Alert|/api/Alerts/findOne|GET|Get-DattoEDRAlertsFindOne||Yes||
|Alert|/api/Alerts/response|POST|New-DattoEDRAlertsResponse||Yes|Write|
|Alert|/api/Alerts/rollback|POST|New-DattoEDRAlertsRollback||Yes|Write|
|Alert|/api/Alerts/unarchive|POST|New-DattoEDRAlertsUnarchive||Yes|Write|
|Alert|/api/Alerts/{id}/agentResponse|POST|New-DattoEDRAlertsAgentResponse||Yes|Write|
|Alert|/api/Alerts/{id}/comments/count|GET|Get-DattoEDRAlertsCommentsCount||Yes||
|Alert|/api/Alerts/{id}/comments/{fk}|GET|Get-DattoEDRAlertsComments||Yes|Parameter set ById|
|Alert|/api/Alerts/{id}/comments/{fk}|PUT|Set-DattoEDRAlertsCommentsById||Yes|Write|
|Alert|/api/Alerts/{id}/comments/{fk}|DELETE|Remove-DattoEDRAlertsCommentsById||Yes|Write|
|Alert|/api/Alerts/{id}/comments|GET|Get-DattoEDRAlertsComments||Yes||
|Alert|/api/Alerts/{id}/comments|POST|New-DattoEDRAlertsComments||Yes|Write|
|Alert|/api/Alerts/{id}/comments|DELETE|Remove-DattoEDRAlertsComments||Yes|Write|
|Alert|/api/Alerts/{id}/exists|GET|Get-DattoEDRAlertsExists||Yes||
|Alert|/api/Alerts/{id}/response/count|GET|Get-DattoEDRAlertsResponseCount||Yes||
|Alert|/api/Alerts/{id}/response/{fk}|GET|Get-DattoEDRAlertsResponse||Yes|Parameter set ById|
|Alert|/api/Alerts/{id}/response/{fk}|PUT|Set-DattoEDRAlertsResponseById||Yes|Write|
|Alert|/api/Alerts/{id}/response/{fk}|DELETE|Remove-DattoEDRAlertsResponseById||Yes|Write|
|Alert|/api/Alerts/{id}/response|GET|Get-DattoEDRAlertsResponse||Yes||
|Alert|/api/Alerts/{id}/response|POST|New-DattoEDRAlertsByIdResponse||Yes|Write|
|Alert|/api/Alerts/{id}/response|DELETE|Remove-DattoEDRAlertsResponse||Yes|Write|
|Alert|/api/Alerts/{id}/rollback-ui|GET|Get-DattoEDRAlertsRollbackUi||Yes||
|Alert|/api/Alerts/{id}|GET|Get-DattoEDRAlerts|Invoke-AlertOverviewExample|Yes|Parameter set ById|
|AlertArchive|/api/AlertsArchive/count|GET|Get-DattoEDRAlertsArchiveCount||Yes||
|AlertArchive|/api/AlertsArchive/csv|POST|New-DattoEDRAlertsArchiveCsv||Yes|Write|
|AlertArchive|/api/AlertsArchive/findOne|GET|Get-DattoEDRAlertsArchiveFindOne||Yes||
|AlertArchive|/api/AlertsArchive/{id}/comments/count|GET|Get-DattoEDRAlertsArchiveCommentsCount||Yes||
|AlertArchive|/api/AlertsArchive/{id}/comments/{fk}|GET|Get-DattoEDRAlertsArchiveComments||Yes|Parameter set ById|
|AlertArchive|/api/AlertsArchive/{id}/comments/{fk}|PUT|Set-DattoEDRAlertsArchiveCommentsById||Yes|Write|
|AlertArchive|/api/AlertsArchive/{id}/comments/{fk}|DELETE|Remove-DattoEDRAlertsArchiveCommentsById||Yes|Write|
|AlertArchive|/api/AlertsArchive/{id}/comments|GET|Get-DattoEDRAlertsArchiveComments||Yes||
|AlertArchive|/api/AlertsArchive/{id}/comments|POST|New-DattoEDRAlertsArchiveComments||Yes|Write|
|AlertArchive|/api/AlertsArchive/{id}/comments|DELETE|Remove-DattoEDRAlertsArchiveComments||Yes|Write|
|AlertArchive|/api/AlertsArchive/{id}/exists|GET|Get-DattoEDRAlertsArchiveExists||Yes||
|AlertArchive|/api/AlertsArchive/{id}/response/count|GET|Get-DattoEDRAlertsArchiveResponseCount||Yes||
|AlertArchive|/api/AlertsArchive/{id}/response/{fk}|GET|Get-DattoEDRAlertsArchiveResponse||Yes|Parameter set ById|
|AlertArchive|/api/AlertsArchive/{id}/response/{fk}|PUT|Set-DattoEDRAlertsArchiveResponseById||Yes|Write|
|AlertArchive|/api/AlertsArchive/{id}/response/{fk}|DELETE|Remove-DattoEDRAlertsArchiveResponseById||Yes|Write|
|AlertArchive|/api/AlertsArchive/{id}/response|GET|Get-DattoEDRAlertsArchiveResponse||Yes||
|AlertArchive|/api/AlertsArchive/{id}/response|POST|New-DattoEDRAlertsArchiveResponse||Yes|Write|
|AlertArchive|/api/AlertsArchive/{id}/response|DELETE|Remove-DattoEDRAlertsArchiveResponse||Yes|Write|
|AlertArchive|/api/AlertsArchive/{id}|GET|Get-DattoEDRAlertsArchive||Yes|Parameter set ById|
|AlertArchive|/api/AlertsArchive|GET|Get-DattoEDRAlertsArchive||Yes||
|Alert|/api/Alerts|GET|Get-DattoEDRAlerts|Invoke-AlertOverviewExample|Yes||
|Application|/api/Applications/change-stream|GET|Get-DattoEDRApplicationsChangeStream||Yes|Streaming endpoint|
|Application|/api/Applications/change-stream|POST|New-DattoEDRApplicationsChangeStream||Yes|Streaming endpoint; Write|
|Application|/api/Applications/count|GET|Get-DattoEDRApplicationsCount||Yes||
|Application|/api/Applications/csv|POST|New-DattoEDRApplicationsCsv||Yes|Write|
|Application|/api/Applications/findOne|GET|Get-DattoEDRApplicationsFindOne||Yes||
|Application|/api/Applications/replaceOrCreate|POST|New-DattoEDRApplicationsReplaceOrCreate||Yes|Write|
|Application|/api/Applications/update|POST|New-DattoEDRApplicationsUpdate||Yes|Write|
|Application|/api/Applications/upsertWithWhere|POST|New-DattoEDRApplicationsUpsertWithWhere||Yes|Write|
|Application|/api/Applications/{applicationId}/flag|POST|New-DattoEDRApplicationsFlag||Yes|Write|
|Application|/api/Applications/{id}/exists|GET|Get-DattoEDRApplicationsExists||Yes||
|Application|/api/Applications/{id}/replace|POST|New-DattoEDRApplicationsReplace||Yes|Write|
|Application|/api/Applications/{id}|GET|Get-DattoEDRApplications||Yes|Parameter set ById|
|Application|/api/Applications/{id}|PUT|Set-DattoEDRApplicationsPut||Yes|Parameter set ById; Write|
|Application|/api/Applications/{id}|PATCH|Set-DattoEDRApplicationsPatch||Yes|Parameter set ById; Write|
|Application|/api/Applications/{id}|DELETE|Remove-DattoEDRApplicationsById||Yes|Write|
|Application|/api/Applications|GET|Get-DattoEDRApplications||Yes||
|Application|/api/Applications|POST|New-DattoEDRApplications||Yes|Write|
|Application|/api/Applications|PUT|Set-DattoEDRApplicationsPut||Yes|Write|
|Application|/api/Applications|PATCH|Set-DattoEDRApplicationsPatch||Yes|Write|
|Authentication|/api/Authentication/enableLoginWithK1|POST|New-DattoEDRAuthenticationEnableLoginWithK1||Yes|Write|
|Authentication|/api/Authentication/k1GroupMappings|GET|Get-DattoEDRAuthenticationK1GroupMappings||Yes||
|Authentication|/api/Authentication/k1GroupMapping|POST|New-DattoEDRAuthenticationK1GroupMapping||Yes|Write|
|Authentication|/api/Authentication/k1GroupMapping|DELETE|Remove-DattoEDRAuthenticationK1GroupMapping||Yes|Write|
|Authentication|/api/Authentication/k1GroupsEnabled|POST|New-DattoEDRAuthenticationK1GroupsEnabled||Yes|Write|
|Authentication|/api/Authentication/k1Groups|GET|Get-DattoEDRAuthenticationK1Groups||Yes||
|Authentication|/api/Authentication/k1LoginStatus|GET|Get-DattoEDRAuthenticationK1LoginStatus||Yes||
|Authentication|/api/Authentication/k1callback|GET|Get-DattoEDRAuthenticationK1callback||Yes||
|Authentication|/api/Authentication/removeK1Integration|POST|New-DattoEDRAuthenticationRemoveK1Integration||Yes|Write|
|Authentication|/api/Authentication/settings|GET|Get-DattoEDRAuthenticationSettings||Yes||
|AvExclusion|/api/AvExclusions/change-stream|GET|Get-DattoEDRAvExclusionsChangeStream||Yes|Streaming endpoint|
|AvExclusion|/api/AvExclusions/change-stream|POST|New-DattoEDRAvExclusionsChangeStream||Yes|Streaming endpoint; Write|
|AvExclusion|/api/AvExclusions/count|GET|Get-DattoEDRAvExclusionsCount||Yes||
|AvExclusion|/api/AvExclusions/csv|POST|New-DattoEDRAvExclusionsCsv||Yes|Write|
|AvExclusion|/api/AvExclusions/findOne|GET|Get-DattoEDRAvExclusionsFindOne||Yes||
|AvExclusion|/api/AvExclusions/replaceOrCreate|POST|New-DattoEDRAvExclusionsReplaceOrCreate||Yes|Write|
|AvExclusion|/api/AvExclusions/update|POST|New-DattoEDRAvExclusionsUpdate||Yes|Write|
|AvExclusion|/api/AvExclusions/upsertAvExclusions|POST|New-DattoEDRAvExclusionsUpsertAvExclusions||Yes|Write|
|AvExclusion|/api/AvExclusions/upsertAvExclusion|POST|New-DattoEDRAvExclusionsUpsertAvExclusion||Yes|Write|
|AvExclusion|/api/AvExclusions/upsertWithWhere|POST|New-DattoEDRAvExclusionsUpsertWithWhere||Yes|Write|
|AvExclusion|/api/AvExclusions/{id}/exists|GET|Get-DattoEDRAvExclusionsExists||Yes||
|AvExclusion|/api/AvExclusions/{id}/replace|POST|New-DattoEDRAvExclusionsReplace||Yes|Write|
|AvExclusion|/api/AvExclusions/{id}|GET|Get-DattoEDRAvExclusions||Yes|Parameter set ById|
|AvExclusion|/api/AvExclusions/{id}|PUT|Set-DattoEDRAvExclusionsPut||Yes|Parameter set ById; Write|
|AvExclusion|/api/AvExclusions/{id}|PATCH|Set-DattoEDRAvExclusionsPatch||Yes|Parameter set ById; Write|
|AvExclusion|/api/AvExclusions/{id}|DELETE|Remove-DattoEDRAvExclusionsById||Yes|Write|
|AvExclusion|/api/AvExclusions|GET|Get-DattoEDRAvExclusions||Yes||
|AvExclusion|/api/AvExclusions|POST|New-DattoEDRAvExclusions||Yes|Write|
|AvExclusion|/api/AvExclusions|PUT|Set-DattoEDRAvExclusionsPut||Yes|Write|
|AvExclusion|/api/AvExclusions|PATCH|Set-DattoEDRAvExclusionsPatch||Yes|Write|
|AvSubmission|/api/AvSubmissions/change-stream|GET|Get-DattoEDRAvSubmissionsChangeStream||Yes|Streaming endpoint|
|AvSubmission|/api/AvSubmissions/change-stream|POST|New-DattoEDRAvSubmissionsChangeStream||Yes|Streaming endpoint; Write|
|AvSubmission|/api/AvSubmissions/count|GET|Get-DattoEDRAvSubmissionsCount||Yes||
|AvSubmission|/api/AvSubmissions/csv|POST|New-DattoEDRAvSubmissionsCsv||Yes|Write|
|AvSubmission|/api/AvSubmissions/findOne|GET|Get-DattoEDRAvSubmissionsFindOne||Yes||
|AvSubmission|/api/AvSubmissions/replaceOrCreate|POST|New-DattoEDRAvSubmissionsReplaceOrCreate||Yes|Write|
|AvSubmission|/api/AvSubmissions/update|POST|New-DattoEDRAvSubmissionsUpdate||Yes|Write|
|AvSubmission|/api/AvSubmissions/uploadCompleted|POST|New-DattoEDRAvSubmissionsUploadCompleted||Yes|Write|
|AvSubmission|/api/AvSubmissions/uploadUrl|GET|Get-DattoEDRAvSubmissionsUploadUrl||Yes||
|AvSubmission|/api/AvSubmissions/upsertWithWhere|POST|New-DattoEDRAvSubmissionsUpsertWithWhere||Yes|Write|
|AvSubmission|/api/AvSubmissions/{id}/exists|GET|Get-DattoEDRAvSubmissionsExists||Yes||
|AvSubmission|/api/AvSubmissions/{id}/replace|POST|New-DattoEDRAvSubmissionsReplace||Yes|Write|
|AvSubmission|/api/AvSubmissions/{id}|GET|Get-DattoEDRAvSubmissions||Yes|Parameter set ById|
|AvSubmission|/api/AvSubmissions/{id}|PUT|Set-DattoEDRAvSubmissionsPut||Yes|Parameter set ById; Write|
|AvSubmission|/api/AvSubmissions/{id}|PATCH|Set-DattoEDRAvSubmissionsPatch||Yes|Parameter set ById; Write|
|AvSubmission|/api/AvSubmissions/{id}|DELETE|Remove-DattoEDRAvSubmissionsById||Yes|Write|
|AvSubmission|/api/AvSubmissions|GET|Get-DattoEDRAvSubmissions||Yes||
|AvSubmission|/api/AvSubmissions|POST|New-DattoEDRAvSubmissions||Yes|Write|
|AvSubmission|/api/AvSubmissions|PUT|Set-DattoEDRAvSubmissionsPut||Yes|Write|
|AvSubmission|/api/AvSubmissions|PATCH|Set-DattoEDRAvSubmissionsPatch||Yes|Write|
|BmsConfiguration|/api/BmsConfiguration/accounts|GET|Get-DattoEDRBmsConfigurationAccounts||Yes||
|BmsConfiguration|/api/BmsConfiguration/accounttypes|GET|Get-DattoEDRBmsConfigurationAccounttypes||Yes||
|BmsConfiguration|/api/BmsConfiguration/checkConfig|GET|Get-DattoEDRBmsConfigurationCheckConfig||Yes||
|BmsConfiguration|/api/BmsConfiguration/checkConnection|GET|Get-DattoEDRBmsConfigurationCheckConnection||Yes||
|BmsConfiguration|/api/BmsConfiguration/config|GET|Get-DattoEDRBmsConfigurationConfig||Yes||
|BmsConfiguration|/api/BmsConfiguration/config|POST|New-DattoEDRBmsConfigurationConfig||Yes|Write|
|BmsConfiguration|/api/BmsConfiguration/issueTypes|GET|Get-DattoEDRBmsConfigurationIssueTypes||Yes||
|BmsConfiguration|/api/BmsConfiguration/mappings/accounts/unmap|POST|New-DattoEDRBmsConfigurationMappingsAccountsUnmap||Yes|Write|
|BmsConfiguration|/api/BmsConfiguration/mappings/accounts|GET|Get-DattoEDRBmsConfigurationMappingsAccounts||Yes||
|BmsConfiguration|/api/BmsConfiguration/mappings/accounts|POST|New-DattoEDRBmsConfigurationMappingsAccounts||Yes|Write|
|BmsConfiguration|/api/BmsConfiguration/mappings/severities|GET|Get-DattoEDRBmsConfigurationMappingsSeverities||Yes||
|BmsConfiguration|/api/BmsConfiguration/mappings/severities|POST|New-DattoEDRBmsConfigurationMappingsSeverities||Yes|Write|
|BmsConfiguration|/api/BmsConfiguration/priorities|GET|Get-DattoEDRBmsConfigurationPriorities||Yes||
|BmsConfiguration|/api/BmsConfiguration/queueNames|GET|Get-DattoEDRBmsConfigurationQueueNames||Yes||
|BmsConfiguration|/api/BmsConfiguration/summaryByAccountTypeName|GET|Get-DattoEDRBmsConfigurationSummaryByAccountTypeName||Yes||
|BoxAccount|/api/BoxAccounts/count|GET|Get-DattoEDRBoxAccountsCount||Yes||
|BoxAccount|/api/BoxAccounts/csv|POST|New-DattoEDRBoxAccountsCsv||Yes|Write|
|BoxAccount|/api/BoxAccounts/findOne|GET|Get-DattoEDRBoxAccountsFindOne||Yes||
|BoxAccount|/api/BoxAccounts/{id}/comments/count|GET|Get-DattoEDRBoxAccountsCommentsCount||Yes||
|BoxAccount|/api/BoxAccounts/{id}/comments/{fk}|GET|Get-DattoEDRBoxAccountsComments||Yes|Parameter set ById|
|BoxAccount|/api/BoxAccounts/{id}/comments/{fk}|PUT|Set-DattoEDRBoxAccountsCommentsById||Yes|Write|
|BoxAccount|/api/BoxAccounts/{id}/comments/{fk}|DELETE|Remove-DattoEDRBoxAccountsCommentsById||Yes|Write|
|BoxAccount|/api/BoxAccounts/{id}/comments|GET|Get-DattoEDRBoxAccountsComments||Yes||
|BoxAccount|/api/BoxAccounts/{id}/comments|POST|New-DattoEDRBoxAccountsComments||Yes|Write|
|BoxAccount|/api/BoxAccounts/{id}/comments|DELETE|Remove-DattoEDRBoxAccountsComments||Yes|Write|
|BoxAccount|/api/BoxAccounts/{id}/exists|GET|Get-DattoEDRBoxAccountsExists||Yes||
|BoxAccount|/api/BoxAccounts/{id}|GET|Get-DattoEDRBoxAccounts||Yes|Parameter set ById|
|BoxAccount|/api/BoxAccounts|GET|Get-DattoEDRBoxAccounts||Yes||
|BoxApplication|/api/BoxApplications/count|GET|Get-DattoEDRBoxApplicationsCount||Yes||
|BoxApplication|/api/BoxApplications/csv|POST|New-DattoEDRBoxApplicationsCsv||Yes|Write|
|BoxApplication|/api/BoxApplications/findOne|GET|Get-DattoEDRBoxApplicationsFindOne||Yes||
|BoxApplication|/api/BoxApplications/{id}/exists|GET|Get-DattoEDRBoxApplicationsExists||Yes||
|BoxApplication|/api/BoxApplications/{id}|GET|Get-DattoEDRBoxApplications||Yes|Parameter set ById|
|BoxApplication|/api/BoxApplications|GET|Get-DattoEDRBoxApplications||Yes||
|BoxArtifact|/api/BoxArtifacts/analyze|POST|New-DattoEDRBoxArtifactsAnalyze||Yes|Write|
|BoxArtifact|/api/BoxArtifacts/count|GET|Get-DattoEDRBoxArtifactsCount||Yes||
|BoxArtifact|/api/BoxArtifacts/csv|POST|New-DattoEDRBoxArtifactsCsv||Yes|Write|
|BoxArtifact|/api/BoxArtifacts/findOne|GET|Get-DattoEDRBoxArtifactsFindOne||Yes||
|BoxArtifact|/api/BoxArtifacts/flag|POST|New-DattoEDRBoxArtifactsFlag||Yes|Write|
|BoxArtifact|/api/BoxArtifacts/{id}/exists|GET|Get-DattoEDRBoxArtifactsExists||Yes||
|BoxArtifact|/api/BoxArtifacts/{id}|GET|Get-DattoEDRBoxArtifacts||Yes|Parameter set ById|
|BoxArtifact|/api/BoxArtifacts|GET|Get-DattoEDRBoxArtifacts||Yes||
|BoxAutostart|/api/BoxAutostarts/analyze|POST|New-DattoEDRBoxAutostartsAnalyze||Yes|Write|
|BoxAutostart|/api/BoxAutostarts/count|GET|Get-DattoEDRBoxAutostartsCount||Yes||
|BoxAutostart|/api/BoxAutostarts/csv|POST|New-DattoEDRBoxAutostartsCsv||Yes|Write|
|BoxAutostart|/api/BoxAutostarts/findOne|GET|Get-DattoEDRBoxAutostartsFindOne||Yes||
|BoxAutostart|/api/BoxAutostarts/flag|POST|New-DattoEDRBoxAutostartsFlag||Yes|Write|
|BoxAutostart|/api/BoxAutostarts/{id}/exists|GET|Get-DattoEDRBoxAutostartsExists||Yes||
|BoxAutostart|/api/BoxAutostarts/{id}|GET|Get-DattoEDRBoxAutostarts||Yes|Parameter set ById|
|BoxAutostart|/api/BoxAutostarts|GET|Get-DattoEDRBoxAutostarts||Yes||
|BoxConnection|/api/BoxConnections/change-stream|GET|Get-DattoEDRBoxConnectionsChangeStream||Yes|Streaming endpoint|
|BoxConnection|/api/BoxConnections/change-stream|POST|New-DattoEDRBoxConnectionsChangeStream||Yes|Streaming endpoint; Write|
|BoxConnection|/api/BoxConnections/count|GET|Get-DattoEDRBoxConnectionsCount||Yes||
|BoxConnection|/api/BoxConnections/csv|POST|New-DattoEDRBoxConnectionsCsv||Yes|Write|
|BoxConnection|/api/BoxConnections/findOne|GET|Get-DattoEDRBoxConnectionsFindOne||Yes||
|BoxConnection|/api/BoxConnections/replaceOrCreate|POST|New-DattoEDRBoxConnectionsReplaceOrCreate||Yes|Write|
|BoxConnection|/api/BoxConnections/update|POST|New-DattoEDRBoxConnectionsUpdate||Yes|Write|
|BoxConnection|/api/BoxConnections/upsertWithWhere|POST|New-DattoEDRBoxConnectionsUpsertWithWhere||Yes|Write|
|BoxConnection|/api/BoxConnections/{id}/exists|GET|Get-DattoEDRBoxConnectionsExists||Yes||
|BoxConnection|/api/BoxConnections/{id}/replace|POST|New-DattoEDRBoxConnectionsReplace||Yes|Write|
|BoxConnection|/api/BoxConnections/{id}|GET|Get-DattoEDRBoxConnections||Yes|Parameter set ById|
|BoxConnection|/api/BoxConnections/{id}|PUT|Set-DattoEDRBoxConnectionsPut||Yes|Parameter set ById; Write|
|BoxConnection|/api/BoxConnections/{id}|PATCH|Set-DattoEDRBoxConnectionsPatch||Yes|Parameter set ById; Write|
|BoxConnection|/api/BoxConnections/{id}|DELETE|Remove-DattoEDRBoxConnectionsById||Yes|Write|
|BoxConnection|/api/BoxConnections|GET|Get-DattoEDRBoxConnections||Yes||
|BoxConnection|/api/BoxConnections|POST|New-DattoEDRBoxConnections||Yes|Write|
|BoxConnection|/api/BoxConnections|PUT|Set-DattoEDRBoxConnectionsPut||Yes|Write|
|BoxConnection|/api/BoxConnections|PATCH|Set-DattoEDRBoxConnectionsPatch||Yes|Write|
|BoxDriver|/api/BoxDrivers/analyze|POST|New-DattoEDRBoxDriversAnalyze||Yes|Write|
|BoxDriver|/api/BoxDrivers/count|GET|Get-DattoEDRBoxDriversCount||Yes||
|BoxDriver|/api/BoxDrivers/csv|POST|New-DattoEDRBoxDriversCsv||Yes|Write|
|BoxDriver|/api/BoxDrivers/findOne|GET|Get-DattoEDRBoxDriversFindOne||Yes||
|BoxDriver|/api/BoxDrivers/flag|POST|New-DattoEDRBoxDriversFlag||Yes|Write|
|BoxDriver|/api/BoxDrivers/{id}/exists|GET|Get-DattoEDRBoxDriversExists||Yes||
|BoxDriver|/api/BoxDrivers/{id}|GET|Get-DattoEDRBoxDrivers||Yes|Parameter set ById|
|BoxDriver|/api/BoxDrivers|GET|Get-DattoEDRBoxDrivers||Yes||
|BoxExtension|/api/BoxExtensions/count|GET|Get-DattoEDRBoxExtensionsCount||Yes||
|BoxExtension|/api/BoxExtensions/csv|POST|New-DattoEDRBoxExtensionsCsv||Yes|Write|
|BoxExtension|/api/BoxExtensions/findOne|GET|Get-DattoEDRBoxExtensionsFindOne||Yes||
|BoxExtension|/api/BoxExtensions/{id}/exists|GET|Get-DattoEDRBoxExtensionsExists||Yes||
|BoxExtension|/api/BoxExtensions/{id}|GET|Get-DattoEDRBoxExtensions||Yes|Parameter set ById|
|BoxExtension|/api/BoxExtensions|GET|Get-DattoEDRBoxExtensions||Yes||
|BoxHost|/api/BoxHosts/count|GET|Get-DattoEDRBoxHostsCount||Yes||
|BoxHost|/api/BoxHosts/csv|POST|New-DattoEDRBoxHostsCsv||Yes|Write|
|BoxHost|/api/BoxHosts/findOne|GET|Get-DattoEDRBoxHostsFindOne||Yes||
|BoxHost|/api/BoxHosts/{id}/comments/count|GET|Get-DattoEDRBoxHostsCommentsCount||Yes||
|BoxHost|/api/BoxHosts/{id}/comments/{fk}|GET|Get-DattoEDRBoxHostsComments||Yes|Parameter set ById|
|BoxHost|/api/BoxHosts/{id}/comments/{fk}|PUT|Set-DattoEDRBoxHostsCommentsById||Yes|Write|
|BoxHost|/api/BoxHosts/{id}/comments/{fk}|DELETE|Remove-DattoEDRBoxHostsCommentsById||Yes|Write|
|BoxHost|/api/BoxHosts/{id}/comments|GET|Get-DattoEDRBoxHostsComments||Yes||
|BoxHost|/api/BoxHosts/{id}/comments|POST|New-DattoEDRBoxHostsComments||Yes|Write|
|BoxHost|/api/BoxHosts/{id}/comments|DELETE|Remove-DattoEDRBoxHostsComments||Yes|Write|
|BoxHost|/api/BoxHosts/{id}/exists|GET|Get-DattoEDRBoxHostsExists||Yes||
|BoxHost|/api/BoxHosts/{id}|GET|Get-DattoEDRBoxHosts||Yes|Parameter set ById|
|BoxHost|/api/BoxHosts|GET|Get-DattoEDRBoxHosts||Yes||
|BoxMemscan|/api/BoxMemscans/change-stream|GET|Get-DattoEDRBoxMemscansChangeStream||Yes|Streaming endpoint|
|BoxMemscan|/api/BoxMemscans/change-stream|POST|New-DattoEDRBoxMemscansChangeStream||Yes|Streaming endpoint; Write|
|BoxMemscan|/api/BoxMemscans/count|GET|Get-DattoEDRBoxMemscansCount||Yes||
|BoxMemscan|/api/BoxMemscans/csv|POST|New-DattoEDRBoxMemscansCsv||Yes|Write|
|BoxMemscan|/api/BoxMemscans/findOne|GET|Get-DattoEDRBoxMemscansFindOne||Yes||
|BoxMemscan|/api/BoxMemscans/flag|POST|New-DattoEDRBoxMemscansFlag||Yes|Write|
|BoxMemscan|/api/BoxMemscans/replaceOrCreate|POST|New-DattoEDRBoxMemscansReplaceOrCreate||Yes|Write|
|BoxMemscan|/api/BoxMemscans/update|POST|New-DattoEDRBoxMemscansUpdate||Yes|Write|
|BoxMemscan|/api/BoxMemscans/upsertWithWhere|POST|New-DattoEDRBoxMemscansUpsertWithWhere||Yes|Write|
|BoxMemscan|/api/BoxMemscans/{id}/comments/count|GET|Get-DattoEDRBoxMemscansCommentsCount||Yes||
|BoxMemscan|/api/BoxMemscans/{id}/comments/{fk}|GET|Get-DattoEDRBoxMemscansComments||Yes|Parameter set ById|
|BoxMemscan|/api/BoxMemscans/{id}/comments/{fk}|PUT|Set-DattoEDRBoxMemscansCommentsById||Yes|Write|
|BoxMemscan|/api/BoxMemscans/{id}/comments/{fk}|DELETE|Remove-DattoEDRBoxMemscansCommentsById||Yes|Write|
|BoxMemscan|/api/BoxMemscans/{id}/comments|GET|Get-DattoEDRBoxMemscansComments||Yes||
|BoxMemscan|/api/BoxMemscans/{id}/comments|POST|New-DattoEDRBoxMemscansComments||Yes|Write|
|BoxMemscan|/api/BoxMemscans/{id}/comments|DELETE|Remove-DattoEDRBoxMemscansComments||Yes|Write|
|BoxMemscan|/api/BoxMemscans/{id}/exists|GET|Get-DattoEDRBoxMemscansExists||Yes||
|BoxMemscan|/api/BoxMemscans/{id}/replace|POST|New-DattoEDRBoxMemscansReplace||Yes|Write|
|BoxMemscan|/api/BoxMemscans/{id}|GET|Get-DattoEDRBoxMemscans||Yes|Parameter set ById|
|BoxMemscan|/api/BoxMemscans/{id}|PUT|Set-DattoEDRBoxMemscansPut||Yes|Parameter set ById; Write|
|BoxMemscan|/api/BoxMemscans/{id}|PATCH|Set-DattoEDRBoxMemscansPatch||Yes|Parameter set ById; Write|
|BoxMemscan|/api/BoxMemscans/{id}|DELETE|Remove-DattoEDRBoxMemscansById||Yes|Write|
|BoxMemscan|/api/BoxMemscans|GET|Get-DattoEDRBoxMemscans||Yes||
|BoxMemscan|/api/BoxMemscans|POST|New-DattoEDRBoxMemscans||Yes|Write|
|BoxMemscan|/api/BoxMemscans|PUT|Set-DattoEDRBoxMemscansPut||Yes|Write|
|BoxMemscan|/api/BoxMemscans|PATCH|Set-DattoEDRBoxMemscansPatch||Yes|Write|
|BoxModule|/api/BoxModules/analyze|POST|New-DattoEDRBoxModulesAnalyze||Yes|Write|
|BoxModule|/api/BoxModules/count|GET|Get-DattoEDRBoxModulesCount||Yes||
|BoxModule|/api/BoxModules/csv|POST|New-DattoEDRBoxModulesCsv||Yes|Write|
|BoxModule|/api/BoxModules/findOne|GET|Get-DattoEDRBoxModulesFindOne||Yes||
|BoxModule|/api/BoxModules/flag|POST|New-DattoEDRBoxModulesFlag||Yes|Write|
|BoxModule|/api/BoxModules/{id}/exists|GET|Get-DattoEDRBoxModulesExists||Yes||
|BoxModule|/api/BoxModules/{id}|GET|Get-DattoEDRBoxModules||Yes|Parameter set ById|
|BoxModule|/api/BoxModules|GET|Get-DattoEDRBoxModules||Yes||
|BoxProcess|/api/BoxProcesses/analyze|POST|New-DattoEDRBoxProcessesAnalyze||Yes|Write|
|BoxProcess|/api/BoxProcesses/count|GET|Get-DattoEDRBoxProcessesCount||Yes||
|BoxProcess|/api/BoxProcesses/csv|POST|New-DattoEDRBoxProcessesCsv||Yes|Write|
|BoxProcess|/api/BoxProcesses/findOne|GET|Get-DattoEDRBoxProcessesFindOne||Yes||
|BoxProcess|/api/BoxProcesses/flag|POST|New-DattoEDRBoxProcessesFlag||Yes|Write|
|BoxProcess|/api/BoxProcesses/{id}/exists|GET|Get-DattoEDRBoxProcessesExists||Yes||
|BoxProcess|/api/BoxProcesses/{id}|GET|Get-DattoEDRBoxProcesses||Yes|Parameter set ById|
|BoxProcess|/api/BoxProcesses|GET|Get-DattoEDRBoxProcesses||Yes||
|BoxScript|/api/BoxScripts/analyze|POST|New-DattoEDRBoxScriptsAnalyze||Yes|Write|
|BoxScript|/api/BoxScripts/count|GET|Get-DattoEDRBoxScriptsCount||Yes||
|BoxScript|/api/BoxScripts/csv|POST|New-DattoEDRBoxScriptsCsv||Yes|Write|
|BoxScript|/api/BoxScripts/findOne|GET|Get-DattoEDRBoxScriptsFindOne||Yes||
|BoxScript|/api/BoxScripts/flag|POST|New-DattoEDRBoxScriptsFlag||Yes|Write|
|BoxScript|/api/BoxScripts/{id}/exists|GET|Get-DattoEDRBoxScriptsExists||Yes||
|BoxScript|/api/BoxScripts/{id}|GET|Get-DattoEDRBoxScripts||Yes|Parameter set ById|
|BoxScript|/api/BoxScripts|GET|Get-DattoEDRBoxScripts||Yes||
|Box|/api/Boxes/change-stream|GET|Get-DattoEDRBoxesChangeStream||Yes|Streaming endpoint|
|Box|/api/Boxes/change-stream|POST|New-DattoEDRBoxesChangeStream||Yes|Streaming endpoint; Write|
|Box|/api/Boxes/count|GET|Get-DattoEDRBoxesCount||Yes||
|Box|/api/Boxes/csv|POST|New-DattoEDRBoxesCsv||Yes|Write|
|Box|/api/Boxes/findOne|GET|Get-DattoEDRBoxesFindOne||Yes||
|Box|/api/Boxes/replaceOrCreate|POST|New-DattoEDRBoxesReplaceOrCreate||Yes|Write|
|Box|/api/Boxes/update|POST|New-DattoEDRBoxesUpdate||Yes|Write|
|Box|/api/Boxes/upsertWithWhere|POST|New-DattoEDRBoxesUpsertWithWhere||Yes|Write|
|Box|/api/Boxes/{id}/exists|GET|Get-DattoEDRBoxesExists||Yes||
|Box|/api/Boxes/{id}/refresh|POST|New-DattoEDRBoxesRefresh||Yes|Write|
|Box|/api/Boxes/{id}/replace|POST|New-DattoEDRBoxesReplace||Yes|Write|
|Box|/api/Boxes/{id}/targetArchive|GET|Get-DattoEDRBoxesTargetArchive||Yes||
|Box|/api/Boxes/{id}/target|GET|Get-DattoEDRBoxesTarget||Yes||
|Box|/api/Boxes/{id}/user|GET|Get-DattoEDRBoxesUser||Yes||
|Box|/api/Boxes/{id}|GET|Get-DattoEDRBoxes||Yes|Parameter set ById|
|Box|/api/Boxes/{id}|PUT|Set-DattoEDRBoxesPut||Yes|Parameter set ById; Write|
|Box|/api/Boxes/{id}|PATCH|Set-DattoEDRBoxesPatch||Yes|Parameter set ById; Write|
|Box|/api/Boxes/{id}|DELETE|Remove-DattoEDRBoxesById||Yes|Write|
|Box|/api/Boxes|GET|Get-DattoEDRBoxes||Yes||
|Box|/api/Boxes|POST|New-DattoEDRBoxes||Yes|Write|
|Box|/api/Boxes|PUT|Set-DattoEDRBoxesPut||Yes|Write|
|Box|/api/Boxes|PATCH|Set-DattoEDRBoxesPatch||Yes|Write|
|Controller|/api/Controllers/approve|POST|New-DattoEDRControllersApprove||Yes|Write|
|Controller|/api/Controllers/change-stream|GET|Get-DattoEDRControllersChangeStream||Yes|Streaming endpoint|
|Controller|/api/Controllers/change-stream|POST|New-DattoEDRControllersChangeStream||Yes|Streaming endpoint; Write|
|Controller|/api/Controllers/count|GET|Get-DattoEDRControllersCount||Yes||
|Controller|/api/Controllers/csv|POST|New-DattoEDRControllersCsv||Yes|Write|
|Controller|/api/Controllers/deny|POST|New-DattoEDRControllersDeny||Yes|Write|
|Controller|/api/Controllers/findOne|GET|Get-DattoEDRControllersFindOne||Yes||
|Controller|/api/Controllers/heartbeat|POST|New-DattoEDRControllersHeartbeat||Yes|Write|
|Controller|/api/Controllers/replaceOrCreate|POST|New-DattoEDRControllersReplaceOrCreate||Yes|Write|
|Controller|/api/Controllers/update|POST|New-DattoEDRControllersUpdate||Yes|Write|
|Controller|/api/Controllers/upsertWithWhere|POST|New-DattoEDRControllersUpsertWithWhere||Yes|Write|
|Controller|/api/Controllers/{id}/exists|GET|Get-DattoEDRControllersExists||Yes||
|Controller|/api/Controllers/{id}/rename|PATCH|Set-DattoEDRControllersRename||Yes|Write|
|Controller|/api/Controllers/{id}/replace|POST|New-DattoEDRControllersReplace||Yes|Write|
|Controller|/api/Controllers/{id}|GET|Get-DattoEDRControllers||Yes|Parameter set ById|
|Controller|/api/Controllers/{id}|PUT|Set-DattoEDRControllersPut||Yes|Parameter set ById; Write|
|Controller|/api/Controllers/{id}|PATCH|Set-DattoEDRControllersPatch||Yes|Parameter set ById; Write|
|Controller|/api/Controllers/{id}|DELETE|Remove-DattoEDRControllers||Yes|Parameter set ById; Write|
|Controller|/api/Controllers|GET|Get-DattoEDRControllers||Yes||
|Controller|/api/Controllers|POST|New-DattoEDRControllers||Yes|Write|
|Controller|/api/Controllers|PUT|Set-DattoEDRControllersPut||Yes|Write|
|Controller|/api/Controllers|PATCH|Set-DattoEDRControllersPatch||Yes|Write|
|Controller|/api/Controllers|DELETE|Remove-DattoEDRControllers||Yes|Write|
|DashboardData|/api/DashboardData/agentStatusDailyTrackingInfo|GET|Get-DattoEDRDashboardDataAgentStatusDailyTrackingInfo||Yes||
|DashboardData|/api/DashboardData/agentStatusHourlyTrackingInfo|GET|Get-DattoEDRDashboardDataAgentStatusHourlyTrackingInfo||Yes||
|DashboardData|/api/DashboardData/alertSourceTypeDailyTrackingInfo|GET|Get-DattoEDRDashboardDataAlertSourceTypeDailyTrackingInfo||Yes||
|DashboardData|/api/DashboardData/alertSourceTypeHourlyTrackingInfo|GET|Get-DattoEDRDashboardDataAlertSourceTypeHourlyTrackingInfo||Yes||
|DashboardData|/api/DashboardData/count|GET|Get-DattoEDRDashboardDataCount||Yes||
|DashboardData|/api/DashboardData/csv|POST|New-DattoEDRDashboardDataCsv||Yes|Write|
|DashboardData|/api/DashboardData/findOne|GET|Get-DattoEDRDashboardDataFindOne||Yes||
|DashboardData|/api/DashboardData/historicalTrackingInfo|GET|Get-DattoEDRDashboardDataHistoricalTrackingInfo||Yes||
|DashboardData|/api/DashboardData/licenseStatusTrackingInfo|GET|Get-DattoEDRDashboardDataLicenseStatusTrackingInfo||Yes||
|DashboardData|/api/DashboardData/refreshDashboard|POST|New-DattoEDRDashboardDataRefreshDashboard||Yes|Write|
|DashboardData|/api/DashboardData/{id}/exists|GET|Get-DattoEDRDashboardDataExists||Yes||
|DashboardData|/api/DashboardData/{id}|GET|Get-DattoEDRDashboardData||Yes|Parameter set ById|
|DashboardData|/api/DashboardData|GET|Get-DattoEDRDashboardData||Yes||
|DeviceGroup|/api/DeviceGroups/change-stream|GET|Get-DattoEDRDeviceGroupsChangeStream||Yes|Streaming endpoint|
|DeviceGroup|/api/DeviceGroups/change-stream|POST|New-DattoEDRDeviceGroupsChangeStream||Yes|Streaming endpoint; Write|
|DeviceGroup|/api/DeviceGroups/count|GET|Get-DattoEDRDeviceGroupsCount||Yes||
|DeviceGroup|/api/DeviceGroups/csv|POST|New-DattoEDRDeviceGroupsCsv||Yes|Write|
|DeviceGroup|/api/DeviceGroups/delete|POST|New-DattoEDRDeviceGroupsDelete||Yes|Write|
|DeviceGroup|/api/DeviceGroups/findOne|GET|Get-DattoEDRDeviceGroupsFindOne||Yes||
|DeviceGroup|/api/DeviceGroups/replaceOrCreate|POST|New-DattoEDRDeviceGroupsReplaceOrCreate||Yes|Write|
|DeviceGroup|/api/DeviceGroups/update|POST|New-DattoEDRDeviceGroupsUpdate||Yes|Write|
|DeviceGroup|/api/DeviceGroups/upsertWithWhere|POST|New-DattoEDRDeviceGroupsUpsertWithWhere||Yes|Write|
|DeviceGroup|/api/DeviceGroups/{id}/exists|GET|Get-DattoEDRDeviceGroupsExists||Yes||
|DeviceGroup|/api/DeviceGroups/{id}/replace|POST|New-DattoEDRDeviceGroupsReplace||Yes|Write|
|DeviceGroup|/api/DeviceGroups/{id}|GET|Get-DattoEDRDeviceGroups||Yes|Parameter set ById|
|DeviceGroup|/api/DeviceGroups/{id}|PUT|Set-DattoEDRDeviceGroupsPut||Yes|Parameter set ById; Write|
|DeviceGroup|/api/DeviceGroups/{id}|PATCH|Set-DattoEDRDeviceGroupsPatch||Yes|Parameter set ById; Write|
|DeviceGroup|/api/DeviceGroups|GET|Get-DattoEDRDeviceGroups||Yes||
|DeviceGroup|/api/DeviceGroups|POST|New-DattoEDRDeviceGroups||Yes|Write|
|DeviceGroup|/api/DeviceGroups|PUT|Set-DattoEDRDeviceGroupsPut||Yes|Write|
|DeviceGroup|/api/DeviceGroups|PATCH|Set-DattoEDRDeviceGroupsPatch||Yes|Write|
|EdrAiAssist|/api/EdrAiAssists/change-stream|GET|Get-DattoEDREdrAiAssistsChangeStream||Yes|Streaming endpoint|
|EdrAiAssist|/api/EdrAiAssists/change-stream|POST|New-DattoEDREdrAiAssistsChangeStream||Yes|Streaming endpoint; Write|
|EdrAiAssist|/api/EdrAiAssists/count|GET|Get-DattoEDREdrAiAssistsCount||Yes||
|EdrAiAssist|/api/EdrAiAssists/csv|POST|New-DattoEDREdrAiAssistsCsv||Yes|Write|
|EdrAiAssist|/api/EdrAiAssists/findOne|GET|Get-DattoEDREdrAiAssistsFindOne||Yes||
|EdrAiAssist|/api/EdrAiAssists/getPromptsByRequiredFields|POST|New-DattoEDREdrAiAssistsPromptsByRequiredFields||Yes|Write|
|EdrAiAssist|/api/EdrAiAssists/replaceOrCreate|POST|New-DattoEDREdrAiAssistsReplaceOrCreate||Yes|Write|
|EdrAiAssist|/api/EdrAiAssists/task-result|POST|New-DattoEDREdrAiAssistsTaskResult||Yes|Write|
|EdrAiAssist|/api/EdrAiAssists/update-questions|POST|New-DattoEDREdrAiAssistsUpdateQuestions||Yes|Write|
|EdrAiAssist|/api/EdrAiAssists/update|POST|New-DattoEDREdrAiAssistsUpdate||Yes|Write|
|EdrAiAssist|/api/EdrAiAssists/upsertWithWhere|POST|New-DattoEDREdrAiAssistsUpsertWithWhere||Yes|Write|
|EdrAiAssist|/api/EdrAiAssists/{id}/exists|GET|Get-DattoEDREdrAiAssistsExists||Yes||
|EdrAiAssist|/api/EdrAiAssists/{id}/fetchAnswer|POST|New-DattoEDREdrAiAssistsFetchAnswer||Yes|Write|
|EdrAiAssist|/api/EdrAiAssists/{id}/replace|POST|New-DattoEDREdrAiAssistsReplace||Yes|Write|
|EdrAiAssist|/api/EdrAiAssists/{id}|GET|Get-DattoEDREdrAiAssists||Yes|Parameter set ById|
|EdrAiAssist|/api/EdrAiAssists/{id}|PUT|Set-DattoEDREdrAiAssistsPut||Yes|Parameter set ById; Write|
|EdrAiAssist|/api/EdrAiAssists/{id}|PATCH|Set-DattoEDREdrAiAssistsPatch||Yes|Parameter set ById; Write|
|EdrAiAssist|/api/EdrAiAssists/{id}|DELETE|Remove-DattoEDREdrAiAssistsById||Yes|Write|
|EdrAiAssist|/api/EdrAiAssists|GET|Get-DattoEDREdrAiAssists||Yes||
|EdrAiAssist|/api/EdrAiAssists|POST|New-DattoEDREdrAiAssists||Yes|Write|
|EdrAiAssist|/api/EdrAiAssists|PUT|Set-DattoEDREdrAiAssistsPut||Yes|Write|
|EdrAiAssist|/api/EdrAiAssists|PATCH|Set-DattoEDREdrAiAssistsPatch||Yes|Write|
|ExtensionGlobalVariable|/api/ExtensionGlobalVariables/change-stream|GET|Get-DattoEDRExtensionGlobalVariablesChangeStream||Yes|Streaming endpoint|
|ExtensionGlobalVariable|/api/ExtensionGlobalVariables/change-stream|POST|New-DattoEDRExtensionGlobalVariablesChangeStream||Yes|Streaming endpoint; Write|
|ExtensionGlobalVariable|/api/ExtensionGlobalVariables/count|GET|Get-DattoEDRExtensionGlobalVariablesCount||Yes||
|ExtensionGlobalVariable|/api/ExtensionGlobalVariables/csv|POST|New-DattoEDRExtensionGlobalVariablesCsv||Yes|Write|
|ExtensionGlobalVariable|/api/ExtensionGlobalVariables/findOne|GET|Get-DattoEDRExtensionGlobalVariablesFindOne||Yes||
|ExtensionGlobalVariable|/api/ExtensionGlobalVariables/replaceOrCreate|POST|New-DattoEDRExtensionGlobalVariablesReplaceOrCreate||Yes|Write|
|ExtensionGlobalVariable|/api/ExtensionGlobalVariables/update|POST|New-DattoEDRExtensionGlobalVariablesUpdate||Yes|Write|
|ExtensionGlobalVariable|/api/ExtensionGlobalVariables/upsertWithWhere|POST|New-DattoEDRExtensionGlobalVariablesUpsertWithWhere||Yes|Write|
|ExtensionGlobalVariable|/api/ExtensionGlobalVariables/{id}/exists|GET|Get-DattoEDRExtensionGlobalVariablesExists||Yes||
|ExtensionGlobalVariable|/api/ExtensionGlobalVariables/{id}/replace|POST|New-DattoEDRExtensionGlobalVariablesReplace||Yes|Write|
|ExtensionGlobalVariable|/api/ExtensionGlobalVariables/{id}|GET|Get-DattoEDRExtensionGlobalVariables||Yes|Parameter set ById|
|ExtensionGlobalVariable|/api/ExtensionGlobalVariables/{id}|PUT|Set-DattoEDRExtensionGlobalVariablesPut||Yes|Parameter set ById; Write|
|ExtensionGlobalVariable|/api/ExtensionGlobalVariables/{id}|PATCH|Set-DattoEDRExtensionGlobalVariablesPatch||Yes|Parameter set ById; Write|
|ExtensionGlobalVariable|/api/ExtensionGlobalVariables/{id}|DELETE|Remove-DattoEDRExtensionGlobalVariablesById||Yes|Write|
|ExtensionGlobalVariable|/api/ExtensionGlobalVariables|GET|Get-DattoEDRExtensionGlobalVariables||Yes|Spec path /api/ExtensionGlobalVariables/(get)?|
|ExtensionGlobalVariable|/api/ExtensionGlobalVariables|POST|New-DattoEDRExtensionGlobalVariables||Yes|Write|
|ExtensionGlobalVariable|/api/ExtensionGlobalVariables|PUT|Set-DattoEDRExtensionGlobalVariablesPut||Yes|Write|
|ExtensionGlobalVariable|/api/ExtensionGlobalVariables|PATCH|Set-DattoEDRExtensionGlobalVariablesPatch||Yes|Write|
|ExtensionResponseDetail|/api/ExtensionResponseDetails/change-stream|GET|Get-DattoEDRExtensionResponseDetailsChangeStream||Yes|Streaming endpoint|
|ExtensionResponseDetail|/api/ExtensionResponseDetails/change-stream|POST|New-DattoEDRExtensionResponseDetailsChangeStream||Yes|Streaming endpoint; Write|
|ExtensionResponseDetail|/api/ExtensionResponseDetails/count|GET|Get-DattoEDRExtensionResponseDetailsCount||Yes||
|ExtensionResponseDetail|/api/ExtensionResponseDetails/csv|POST|New-DattoEDRExtensionResponseDetailsCsv||Yes|Write|
|ExtensionResponseDetail|/api/ExtensionResponseDetails/findOne|GET|Get-DattoEDRExtensionResponseDetailsFindOne||Yes||
|ExtensionResponseDetail|/api/ExtensionResponseDetails/replaceOrCreate|POST|New-DattoEDRExtensionResponseDetailsReplaceOrCreate||Yes|Write|
|ExtensionResponseDetail|/api/ExtensionResponseDetails/update|POST|New-DattoEDRExtensionResponseDetailsUpdate||Yes|Write|
|ExtensionResponseDetail|/api/ExtensionResponseDetails/upsertWithWhere|POST|New-DattoEDRExtensionResponseDetailsUpsertWithWhere||Yes|Write|
|ExtensionResponseDetail|/api/ExtensionResponseDetails/{id}/exists|GET|Get-DattoEDRExtensionResponseDetailsExists||Yes||
|ExtensionResponseDetail|/api/ExtensionResponseDetails/{id}/extensionVersion|GET|Get-DattoEDRExtensionResponseDetailsExtensionVersion||Yes||
|ExtensionResponseDetail|/api/ExtensionResponseDetails/{id}/extension|GET|Get-DattoEDRExtensionResponseDetailsExtension||Yes||
|ExtensionResponseDetail|/api/ExtensionResponseDetails/{id}/replace|POST|New-DattoEDRExtensionResponseDetailsReplace||Yes|Write|
|ExtensionResponseDetail|/api/ExtensionResponseDetails/{id}|GET|Get-DattoEDRExtensionResponseDetails||Yes|Parameter set ById|
|ExtensionResponseDetail|/api/ExtensionResponseDetails/{id}|PUT|Set-DattoEDRExtensionResponseDetailsPut||Yes|Parameter set ById; Write|
|ExtensionResponseDetail|/api/ExtensionResponseDetails/{id}|PATCH|Set-DattoEDRExtensionResponseDetailsPatch||Yes|Parameter set ById; Write|
|ExtensionResponseDetail|/api/ExtensionResponseDetails/{id}|DELETE|Remove-DattoEDRExtensionResponseDetailsById||Yes|Write|
|ExtensionResponseDetail|/api/ExtensionResponseDetails|GET|Get-DattoEDRExtensionResponseDetails||Yes||
|ExtensionResponseDetail|/api/ExtensionResponseDetails|POST|New-DattoEDRExtensionResponseDetails||Yes|Write|
|ExtensionResponseDetail|/api/ExtensionResponseDetails|PUT|Set-DattoEDRExtensionResponseDetailsPut||Yes|Write|
|ExtensionResponseDetail|/api/ExtensionResponseDetails|PATCH|Set-DattoEDRExtensionResponseDetailsPatch||Yes|Write|
|ExtensionResponseQueueDetail|/api/ExtensionResponseQueueDetails/change-stream|GET|Get-DattoEDRExtensionResponseQueueDetailsChangeStream||Yes|Streaming endpoint|
|ExtensionResponseQueueDetail|/api/ExtensionResponseQueueDetails/change-stream|POST|New-DattoEDRExtensionResponseQueueDetailsChangeStream||Yes|Streaming endpoint; Write|
|ExtensionResponseQueueDetail|/api/ExtensionResponseQueueDetails/count|GET|Get-DattoEDRExtensionResponseQueueDetailsCount||Yes||
|ExtensionResponseQueueDetail|/api/ExtensionResponseQueueDetails/csv|POST|New-DattoEDRExtensionResponseQueueDetailsCsv||Yes|Write|
|ExtensionResponseQueueDetail|/api/ExtensionResponseQueueDetails/findOne|GET|Get-DattoEDRExtensionResponseQueueDetailsFindOne||Yes||
|ExtensionResponseQueueDetail|/api/ExtensionResponseQueueDetails/replaceOrCreate|POST|New-DattoEDRExtensionResponseQueueDetailsReplaceOrCreate||Yes|Write|
|ExtensionResponseQueueDetail|/api/ExtensionResponseQueueDetails/update|POST|New-DattoEDRExtensionResponseQueueDetailsUpdate||Yes|Write|
|ExtensionResponseQueueDetail|/api/ExtensionResponseQueueDetails/upsertWithWhere|POST|New-DattoEDRExtensionResponseQueueDetailsUpsertWithWhere||Yes|Write|
|ExtensionResponseQueueDetail|/api/ExtensionResponseQueueDetails/{id}/exists|GET|Get-DattoEDRExtensionResponseQueueDetailsExists||Yes||
|ExtensionResponseQueueDetail|/api/ExtensionResponseQueueDetails/{id}/replace|POST|New-DattoEDRExtensionResponseQueueDetailsReplace||Yes|Write|
|ExtensionResponseQueueDetail|/api/ExtensionResponseQueueDetails/{id}|GET|Get-DattoEDRExtensionResponseQueueDetails||Yes|Parameter set ById|
|ExtensionResponseQueueDetail|/api/ExtensionResponseQueueDetails/{id}|PUT|Set-DattoEDRExtensionResponseQueueDetailsPut||Yes|Parameter set ById; Write|
|ExtensionResponseQueueDetail|/api/ExtensionResponseQueueDetails/{id}|PATCH|Set-DattoEDRExtensionResponseQueueDetailsPatch||Yes|Parameter set ById; Write|
|ExtensionResponseQueueDetail|/api/ExtensionResponseQueueDetails/{id}|DELETE|Remove-DattoEDRExtensionResponseQueueDetailsById||Yes|Write|
|ExtensionResponseQueueDetail|/api/ExtensionResponseQueueDetails|GET|Get-DattoEDRExtensionResponseQueueDetails||Yes||
|ExtensionResponseQueueDetail|/api/ExtensionResponseQueueDetails|POST|New-DattoEDRExtensionResponseQueueDetails||Yes|Write|
|ExtensionResponseQueueDetail|/api/ExtensionResponseQueueDetails|PUT|Set-DattoEDRExtensionResponseQueueDetailsPut||Yes|Write|
|ExtensionResponseQueueDetail|/api/ExtensionResponseQueueDetails|PATCH|Set-DattoEDRExtensionResponseQueueDetailsPatch||Yes|Write|
|ExtensionResponseQueue|/api/ExtensionResponseQueues/change-stream|GET|Get-DattoEDRExtensionResponseQueuesChangeStream||Yes|Streaming endpoint|
|ExtensionResponseQueue|/api/ExtensionResponseQueues/change-stream|POST|New-DattoEDRExtensionResponseQueuesChangeStream||Yes|Streaming endpoint; Write|
|ExtensionResponseQueue|/api/ExtensionResponseQueues/count|GET|Get-DattoEDRExtensionResponseQueuesCount||Yes||
|ExtensionResponseQueue|/api/ExtensionResponseQueues/csv|POST|New-DattoEDRExtensionResponseQueuesCsv||Yes|Write|
|ExtensionResponseQueue|/api/ExtensionResponseQueues/findOne|GET|Get-DattoEDRExtensionResponseQueuesFindOne||Yes||
|ExtensionResponseQueue|/api/ExtensionResponseQueues/replaceOrCreate|POST|New-DattoEDRExtensionResponseQueuesReplaceOrCreate||Yes|Write|
|ExtensionResponseQueue|/api/ExtensionResponseQueues/update|POST|New-DattoEDRExtensionResponseQueuesUpdate||Yes|Write|
|ExtensionResponseQueue|/api/ExtensionResponseQueues/upsertWithWhere|POST|New-DattoEDRExtensionResponseQueuesUpsertWithWhere||Yes|Write|
|ExtensionResponseQueue|/api/ExtensionResponseQueues/{id}/exists|GET|Get-DattoEDRExtensionResponseQueuesExists||Yes||
|ExtensionResponseQueue|/api/ExtensionResponseQueues/{id}/replace|POST|New-DattoEDRExtensionResponseQueuesReplace||Yes|Write|
|ExtensionResponseQueue|/api/ExtensionResponseQueues/{id}|GET|Get-DattoEDRExtensionResponseQueues||Yes|Parameter set ById|
|ExtensionResponseQueue|/api/ExtensionResponseQueues/{id}|PUT|Set-DattoEDRExtensionResponseQueuesPut||Yes|Parameter set ById; Write|
|ExtensionResponseQueue|/api/ExtensionResponseQueues/{id}|PATCH|Set-DattoEDRExtensionResponseQueuesPatch||Yes|Parameter set ById; Write|
|ExtensionResponseQueue|/api/ExtensionResponseQueues/{id}|DELETE|Remove-DattoEDRExtensionResponseQueuesById||Yes|Write|
|ExtensionResponseQueue|/api/ExtensionResponseQueues|GET|Get-DattoEDRExtensionResponseQueues||Yes||
|ExtensionResponseQueue|/api/ExtensionResponseQueues|POST|New-DattoEDRExtensionResponseQueues||Yes|Write|
|ExtensionResponseQueue|/api/ExtensionResponseQueues|PUT|Set-DattoEDRExtensionResponseQueuesPut||Yes|Write|
|ExtensionResponseQueue|/api/ExtensionResponseQueues|PATCH|Set-DattoEDRExtensionResponseQueuesPatch||Yes|Write|
|ExtensionResponse|/api/ExtensionResponses/change-stream|GET|Get-DattoEDRExtensionResponsesChangeStream||Yes|Streaming endpoint|
|ExtensionResponse|/api/ExtensionResponses/change-stream|POST|New-DattoEDRExtensionResponsesChangeStream||Yes|Streaming endpoint; Write|
|ExtensionResponse|/api/ExtensionResponses/count|GET|Get-DattoEDRExtensionResponsesCount||Yes||
|ExtensionResponse|/api/ExtensionResponses/csv|POST|New-DattoEDRExtensionResponsesCsv||Yes|Write|
|ExtensionResponse|/api/ExtensionResponses/execute|POST|New-DattoEDRExtensionResponsesExecute||Yes|Write|
|ExtensionResponse|/api/ExtensionResponses/findOne|GET|Get-DattoEDRExtensionResponsesFindOne||Yes||
|ExtensionResponse|/api/ExtensionResponses/replaceOrCreate|POST|New-DattoEDRExtensionResponsesReplaceOrCreate||Yes|Write|
|ExtensionResponse|/api/ExtensionResponses/update|POST|New-DattoEDRExtensionResponsesUpdate||Yes|Write|
|ExtensionResponse|/api/ExtensionResponses/upsertWithWhere|POST|New-DattoEDRExtensionResponsesUpsertWithWhere||Yes|Write|
|ExtensionResponse|/api/ExtensionResponses/{id}/exists|GET|Get-DattoEDRExtensionResponsesExists||Yes||
|ExtensionResponse|/api/ExtensionResponses/{id}/extensionVersion|GET|Get-DattoEDRExtensionResponsesExtensionVersion||Yes||
|ExtensionResponse|/api/ExtensionResponses/{id}/extension|GET|Get-DattoEDRExtensionResponsesExtension||Yes||
|ExtensionResponse|/api/ExtensionResponses/{id}/replace|POST|New-DattoEDRExtensionResponsesReplace||Yes|Write|
|ExtensionResponse|/api/ExtensionResponses/{id}|GET|Get-DattoEDRExtensionResponses||Yes|Parameter set ById|
|ExtensionResponse|/api/ExtensionResponses/{id}|PUT|Set-DattoEDRExtensionResponsesPut||Yes|Parameter set ById; Write|
|ExtensionResponse|/api/ExtensionResponses/{id}|PATCH|Set-DattoEDRExtensionResponsesPatch||Yes|Parameter set ById; Write|
|ExtensionResponse|/api/ExtensionResponses/{id}|DELETE|Remove-DattoEDRExtensionResponsesById||Yes|Write|
|ExtensionResponse|/api/ExtensionResponses|GET|Get-DattoEDRExtensionResponses||Yes||
|ExtensionResponse|/api/ExtensionResponses|POST|New-DattoEDRExtensionResponses||Yes|Write|
|ExtensionResponse|/api/ExtensionResponses|PUT|Set-DattoEDRExtensionResponsesPut||Yes|Write|
|ExtensionResponse|/api/ExtensionResponses|PATCH|Set-DattoEDRExtensionResponsesPatch||Yes|Write|
|ExtensionResult|/api/ExtensionResults/count|GET|Get-DattoEDRExtensionResultsCount||Yes||
|ExtensionResult|/api/ExtensionResults/csv|POST|New-DattoEDRExtensionResultsCsv||Yes|Write|
|ExtensionResult|/api/ExtensionResults/findOne|GET|Get-DattoEDRExtensionResultsFindOne||Yes||
|ExtensionResult|/api/ExtensionResults/{id}/csv|POST|New-DattoEDRExtensionResultsByIdCsv||Yes|Write|
|ExtensionResult|/api/ExtensionResults/{id}/exists|GET|Get-DattoEDRExtensionResultsExists||Yes||
|ExtensionResult|/api/ExtensionResults/{id}/extensionVersion|GET|Get-DattoEDRExtensionResultsExtensionVersion||Yes||
|ExtensionResult|/api/ExtensionResults/{id}/extension|GET|Get-DattoEDRExtensionResultsExtension||Yes||
|ExtensionResult|/api/ExtensionResults/{id}|GET|Get-DattoEDRExtensionResults||Yes|Parameter set ById|
|ExtensionResult|/api/ExtensionResults|GET|Get-DattoEDRExtensionResults||Yes||
|ExtensionVersion|/api/ExtensionVersions/count|GET|Get-DattoEDRExtensionVersionsCount||Yes||
|ExtensionVersion|/api/ExtensionVersions/csv|POST|New-DattoEDRExtensionVersionsCsv||Yes|Write|
|ExtensionVersion|/api/ExtensionVersions/findOne|GET|Get-DattoEDRExtensionVersionsFindOne||Yes||
|ExtensionVersion|/api/ExtensionVersions/{id}/author|GET|Get-DattoEDRExtensionVersionsAuthor||Yes||
|ExtensionVersion|/api/ExtensionVersions/{id}/detail|POST|New-DattoEDRExtensionVersionsDetail||Yes|Write|
|ExtensionVersion|/api/ExtensionVersions/{id}/exists|GET|Get-DattoEDRExtensionVersionsExists||Yes||
|ExtensionVersion|/api/ExtensionVersions/{id}/extension|GET|Get-DattoEDRExtensionVersionsExtension||Yes||
|ExtensionVersion|/api/ExtensionVersions/{id}/results/count|GET|Get-DattoEDRExtensionVersionsResultsCount||Yes||
|ExtensionVersion|/api/ExtensionVersions/{id}/results/{fk}|GET|Get-DattoEDRExtensionVersionsResults||Yes|Parameter set ById|
|ExtensionVersion|/api/ExtensionVersions/{id}/results/{fk}|PUT|Set-DattoEDRExtensionVersionsResultsById||Yes|Write|
|ExtensionVersion|/api/ExtensionVersions/{id}/results/{fk}|DELETE|Remove-DattoEDRExtensionVersionsResultsById||Yes|Write|
|ExtensionVersion|/api/ExtensionVersions/{id}/results|GET|Get-DattoEDRExtensionVersionsResults||Yes||
|ExtensionVersion|/api/ExtensionVersions/{id}/results|POST|New-DattoEDRExtensionVersionsResults||Yes|Write|
|ExtensionVersion|/api/ExtensionVersions/{id}/results|DELETE|Remove-DattoEDRExtensionVersionsResults||Yes|Write|
|ExtensionVersion|/api/ExtensionVersions/{id}|GET|Get-DattoEDRExtensionVersions||Yes|Parameter set ById|
|ExtensionVersion|/api/ExtensionVersions|GET|Get-DattoEDRExtensionVersions||Yes||
|Extension|/api/Extensions/count|GET|Get-DattoEDRExtensionsCount||Yes||
|Extension|/api/Extensions/csv|POST|New-DattoEDRExtensionsCsv||Yes|Write|
|Extension|/api/Extensions/{id}/author|GET|Get-DattoEDRExtensionsAuthor||Yes||
|Extension|/api/Extensions/{id}/editor|GET|Get-DattoEDRExtensionsEditor||Yes||
|Extension|/api/Extensions/{id}/exists|GET|Get-DattoEDRExtensionsExists||Yes||
|Extension|/api/Extensions/{id}/latestVersion|POST|New-DattoEDRExtensionsLatestVersion||Yes|Write|
|Extension|/api/Extensions/{id}/versions/count|GET|Get-DattoEDRExtensionsVersionsCount||Yes||
|Extension|/api/Extensions/{id}/versions/{fk}|GET|Get-DattoEDRExtensionsVersions||Yes|Parameter set ById|
|Extension|/api/Extensions/{id}/versions/{fk}|PUT|Set-DattoEDRExtensionsVersionsById||Yes|Write|
|Extension|/api/Extensions/{id}/versions/{fk}|DELETE|Remove-DattoEDRExtensionsVersionsById||Yes|Write|
|Extension|/api/Extensions/{id}/versions|GET|Get-DattoEDRExtensionsVersions||Yes||
|Extension|/api/Extensions/{id}/versions|POST|New-DattoEDRExtensionsVersions||Yes|Write|
|Extension|/api/Extensions/{id}/versions|DELETE|Remove-DattoEDRExtensionsVersions||Yes|Write|
|Extension|/api/Extensions/{id}|GET|Get-DattoEDRExtensions||Yes|Parameter set ById|
|Extension|/api/Extensions/{id}|DELETE|Remove-DattoEDRExtensionsById||Yes|Write|
|Extension|/api/Extensions|GET|Get-DattoEDRExtensions||Yes||
|Extension|/api/Extensions|POST|New-DattoEDRExtensions||Yes|Write|
|FileDwellTime|/api/FileDwellTimes/count|GET|Get-DattoEDRFileDwellTimesCount||Yes||
|FileDwellTime|/api/FileDwellTimes/csv|POST|New-DattoEDRFileDwellTimesCsv||Yes|Write|
|FileDwellTime|/api/FileDwellTimes/findOne|GET|Get-DattoEDRFileDwellTimesFindOne||Yes||
|FileDwellTime|/api/FileDwellTimes/kpis|GET|Get-DattoEDRFileDwellTimesKpis||Yes||
|FileDwellTime|/api/FileDwellTimes/{id}/exists|GET|Get-DattoEDRFileDwellTimesExists||Yes||
|FileDwellTime|/api/FileDwellTimes/{id}|GET|Get-DattoEDRFileDwellTimes||Yes|Parameter set ById|
|FileDwellTime|/api/FileDwellTimes|GET|Get-DattoEDRFileDwellTimes||Yes||
|FileRepLocal|/api/FileRepLocals/count|GET|Get-DattoEDRFileRepLocalsCount||Yes||
|FileRepLocal|/api/FileRepLocals/csv|POST|New-DattoEDRFileRepLocalsCsv||Yes|Write|
|FileRepLocal|/api/FileRepLocals/findOne|GET|Get-DattoEDRFileRepLocalsFindOne||Yes||
|FileRepLocal|/api/FileRepLocals/{id}/analyze|POST|New-DattoEDRFileRepLocalsAnalyze||Yes|Write|
|FileRepLocal|/api/FileRepLocals/{id}/downloadUrl|GET|Get-DattoEDRFileRepLocalsDownloadUrl||Yes|Returns sensitive data|
|FileRepLocal|/api/FileRepLocals/{id}/exists|GET|Get-DattoEDRFileRepLocalsExists||Yes||
|FileRepLocal|/api/FileRepLocals/{id}/flag|POST|New-DattoEDRFileRepLocalsFlag||Yes|Write|
|FileRepLocal|/api/FileRepLocals/{id}/retrieved|GET|Get-DattoEDRFileRepLocalsRetrieved||Yes||
|FileRepLocal|/api/FileRepLocals/{id}/retrieve|POST|New-DattoEDRFileRepLocalsRetrieve||Yes|Write|
|FileRepLocal|/api/FileRepLocals/{id}|GET|Get-DattoEDRFileRepLocals||Yes|Parameter set ById|
|FileRepLocal|/api/FileRepLocals|GET|Get-DattoEDRFileRepLocals||Yes||
|FileRep|/api/FileReps/count|GET|Get-DattoEDRFileRepsCount||Yes||
|FileRep|/api/FileReps/csv|POST|New-DattoEDRFileRepsCsv||Yes|Write|
|FileRep|/api/FileReps/findOne|GET|Get-DattoEDRFileRepsFindOne||Yes||
|FileRep|/api/FileReps/{id}/exists|GET|Get-DattoEDRFileRepsExists||Yes||
|FileRep|/api/FileReps/{id}|GET|Get-DattoEDRFileReps||Yes|Parameter set ById|
|FileRep|/api/FileReps|GET|Get-DattoEDRFileReps||Yes||
|Flag|/api/Flags/change-stream|GET|Get-DattoEDRFlagsChangeStream||Yes|Streaming endpoint|
|Flag|/api/Flags/change-stream|POST|New-DattoEDRFlagsChangeStream||Yes|Streaming endpoint; Write|
|Flag|/api/Flags/count|GET|Get-DattoEDRFlagsCount||Yes||
|Flag|/api/Flags/csv|POST|New-DattoEDRFlagsCsv||Yes|Write|
|Flag|/api/Flags/findOne|GET|Get-DattoEDRFlagsFindOne||Yes||
|Flag|/api/Flags/replaceOrCreate|POST|New-DattoEDRFlagsReplaceOrCreate||Yes|Write|
|Flag|/api/Flags/update|POST|New-DattoEDRFlagsUpdate||Yes|Write|
|Flag|/api/Flags/upsertWithWhere|POST|New-DattoEDRFlagsUpsertWithWhere||Yes|Write|
|Flag|/api/Flags/{id}/exists|GET|Get-DattoEDRFlagsExists||Yes||
|Flag|/api/Flags/{id}/replace|POST|New-DattoEDRFlagsReplace||Yes|Write|
|Flag|/api/Flags/{id}|GET|Get-DattoEDRFlags||Yes|Parameter set ById|
|Flag|/api/Flags/{id}|PUT|Set-DattoEDRFlagsPut||Yes|Parameter set ById; Write|
|Flag|/api/Flags/{id}|PATCH|Set-DattoEDRFlagsPatch||Yes|Parameter set ById; Write|
|Flag|/api/Flags/{id}|DELETE|Remove-DattoEDRFlagsById||Yes|Write|
|Flag|/api/Flags|GET|Get-DattoEDRFlags||Yes||
|Flag|/api/Flags|POST|New-DattoEDRFlags||Yes|Write|
|Flag|/api/Flags|PUT|Set-DattoEDRFlagsPut||Yes|Write|
|Flag|/api/Flags|PATCH|Set-DattoEDRFlagsPatch||Yes|Write|
|Integration|/api/Integrations/change-stream|GET|Get-DattoEDRIntegrationsChangeStream||Yes|Streaming endpoint|
|Integration|/api/Integrations/change-stream|POST|New-DattoEDRIntegrationsChangeStream||Yes|Streaming endpoint; Write|
|Integration|/api/Integrations/count|GET|Get-DattoEDRIntegrationsCount||Yes||
|Integration|/api/Integrations/csv|POST|New-DattoEDRIntegrationsCsv||Yes|Write|
|Integration|/api/Integrations/findOne|GET|Get-DattoEDRIntegrationsFindOne||Yes||
|Integration|/api/Integrations/replaceOrCreate|POST|New-DattoEDRIntegrationsReplaceOrCreate||Yes|Write|
|Integration|/api/Integrations/update|POST|New-DattoEDRIntegrationsUpdate||Yes|Write|
|Integration|/api/Integrations/upsertWithWhere|POST|New-DattoEDRIntegrationsUpsertWithWhere||Yes|Write|
|Integration|/api/Integrations/{id}/exists|GET|Get-DattoEDRIntegrationsExists||Yes||
|Integration|/api/Integrations/{id}/replace|POST|New-DattoEDRIntegrationsReplace||Yes|Write|
|Integration|/api/Integrations/{id}|GET|Get-DattoEDRIntegrations||Yes|Parameter set ById|
|Integration|/api/Integrations/{id}|PUT|Set-DattoEDRIntegrationsPut||Yes|Parameter set ById; Write|
|Integration|/api/Integrations/{id}|PATCH|Set-DattoEDRIntegrationsPatch||Yes|Parameter set ById; Write|
|Integration|/api/Integrations/{id}|DELETE|Remove-DattoEDRIntegrationsById||Yes|Write|
|Integration|/api/Integrations|GET|Get-DattoEDRIntegrations||Yes||
|Integration|/api/Integrations|POST|New-DattoEDRIntegrations||Yes|Write|
|Integration|/api/Integrations|PUT|Set-DattoEDRIntegrationsPut||Yes|Write|
|Integration|/api/Integrations|PATCH|Set-DattoEDRIntegrationsPatch||Yes|Write|
|System|/api/Jobs/fetch|GET|Get-DattoEDRJobsFetch||Yes|Write|
|System|/api/Jobs/qsizesByState|GET|Get-DattoEDRJobsQsizesByState||Yes||
|System|/api/Jobs/send|POST|New-DattoEDRJobsSend||Yes|Write|
|System|/api/Jobs/{id}/complete|POST|New-DattoEDRJobsComplete||Yes|Write|
|System|/api/Jobs/{id}/delete|POST|New-DattoEDRJobsDelete||Yes|Write|
|System|/api/Jobs/{id}/fail|POST|New-DattoEDRJobsFail||Yes|Write|
|License|/api/License/rmm|GET|Get-DattoEDRLicenseRmm||Yes||
|LicenseAllocationTrackingHistory|/api/LicenseAllocationTrackingHistory/count|GET|Get-DattoEDRLicenseAllocationTrackingHistoryCount||Yes||
|LicenseAllocationTrackingHistory|/api/LicenseAllocationTrackingHistory/csv|POST|New-DattoEDRLicenseAllocationTrackingHistoryCsv||Yes|Write|
|LicenseAllocationTrackingHistory|/api/LicenseAllocationTrackingHistory/findOne|GET|Get-DattoEDRLicenseAllocationTrackingHistoryFindOne||Yes||
|LicenseAllocationTrackingHistory|/api/LicenseAllocationTrackingHistory/{id}/agent|GET|Get-DattoEDRLicenseAllocationTrackingHistoryAgent||Yes||
|LicenseAllocationTrackingHistory|/api/LicenseAllocationTrackingHistory/{id}/exists|GET|Get-DattoEDRLicenseAllocationTrackingHistoryExists||Yes||
|LicenseAllocationTrackingHistory|/api/LicenseAllocationTrackingHistory/{id}|GET|Get-DattoEDRLicenseAllocationTrackingHistory||Yes|Parameter set ById|
|LicenseAllocationTrackingHistory|/api/LicenseAllocationTrackingHistory|GET|Get-DattoEDRLicenseAllocationTrackingHistory||Yes||
|License|/api/License|GET|Get-DattoEDRLicense||Yes||
|LocationDetail|/api/LocationDetails/change-stream|GET|Get-DattoEDRLocationDetailsChangeStream||Yes|Streaming endpoint|
|LocationDetail|/api/LocationDetails/change-stream|POST|New-DattoEDRLocationDetailsChangeStream||Yes|Streaming endpoint; Write|
|LocationDetail|/api/LocationDetails/count|GET|Get-DattoEDRLocationDetailsCount||Yes||
|LocationDetail|/api/LocationDetails/csv|POST|New-DattoEDRLocationDetailsCsv||Yes|Write|
|LocationDetail|/api/LocationDetails/findOne|GET|Get-DattoEDRLocationDetailsFindOne||Yes||
|LocationDetail|/api/LocationDetails/replaceOrCreate|POST|New-DattoEDRLocationDetailsReplaceOrCreate||Yes|Write|
|LocationDetail|/api/LocationDetails/update|POST|New-DattoEDRLocationDetailsUpdate||Yes|Write|
|LocationDetail|/api/LocationDetails/upsertWithWhere|POST|New-DattoEDRLocationDetailsUpsertWithWhere||Yes|Write|
|LocationDetail|/api/LocationDetails/{id}/agents/count|GET|Get-DattoEDRLocationDetailsAgentsCount||Yes||
|LocationDetail|/api/LocationDetails/{id}/agents/{fk}|GET|Get-DattoEDRLocationDetailsAgents||Yes|Parameter set ById|
|LocationDetail|/api/LocationDetails/{id}/agents/{fk}|PUT|Set-DattoEDRLocationDetailsAgentsById||Yes|Write|
|LocationDetail|/api/LocationDetails/{id}/agents/{fk}|DELETE|Remove-DattoEDRLocationDetailsAgentsById||Yes|Write|
|LocationDetail|/api/LocationDetails/{id}/agents|GET|Get-DattoEDRLocationDetailsAgents||Yes||
|LocationDetail|/api/LocationDetails/{id}/agents|POST|New-DattoEDRLocationDetailsAgents||Yes|Write|
|LocationDetail|/api/LocationDetails/{id}/agents|DELETE|Remove-DattoEDRLocationDetailsAgents||Yes|Write|
|LocationDetail|/api/LocationDetails/{id}/exists|GET|Get-DattoEDRLocationDetailsExists||Yes||
|LocationDetail|/api/LocationDetails/{id}/organization|GET|Get-DattoEDRLocationDetailsOrganization||Yes||
|LocationDetail|/api/LocationDetails/{id}/replace|POST|New-DattoEDRLocationDetailsReplace||Yes|Write|
|LocationDetail|/api/LocationDetails/{id}|GET|Get-DattoEDRLocationDetails||Yes|Parameter set ById|
|LocationDetail|/api/LocationDetails/{id}|PUT|Set-DattoEDRLocationDetailsPut||Yes|Parameter set ById; Write|
|LocationDetail|/api/LocationDetails/{id}|PATCH|Set-DattoEDRLocationDetailsPatch||Yes|Parameter set ById; Write|
|LocationDetail|/api/LocationDetails/{id}|DELETE|Remove-DattoEDRLocationDetails||Yes|Parameter set ById; Write|
|LocationDetail|/api/LocationDetails|GET|Get-DattoEDRLocationDetails||Yes||
|LocationDetail|/api/LocationDetails|POST|New-DattoEDRLocationDetails||Yes|Write|
|LocationDetail|/api/LocationDetails|PUT|Set-DattoEDRLocationDetailsPut||Yes|Write|
|LocationDetail|/api/LocationDetails|PATCH|Set-DattoEDRLocationDetailsPatch||Yes|Write|
|LocationDetail|/api/LocationDetails|DELETE|Remove-DattoEDRLocationDetails||Yes|Write|
|Location|/api/Locations/assignPolicies|POST|New-DattoEDRLocationsAssignPolicies||Yes|Write|
|Location|/api/Locations/bulkSave|PATCH|Set-DattoEDRLocationsBulkSave||Yes|Write|
|Location|/api/Locations/change-stream|GET|Get-DattoEDRLocationsChangeStream||Yes|Streaming endpoint|
|Location|/api/Locations/change-stream|POST|New-DattoEDRLocationsChangeStream||Yes|Streaming endpoint; Write|
|Location|/api/Locations/count|GET|Get-DattoEDRLocationsCount||Yes||
|Location|/api/Locations/csv|POST|New-DattoEDRLocationsCsv||Yes|Write|
|Location|/api/Locations/deleteLocations|POST|New-DattoEDRLocationsDeleteLocations||Yes|Write|
|Location|/api/Locations/findOne|GET|Get-DattoEDRLocationsFindOne||Yes||
|Location|/api/Locations/moveLocations|POST|New-DattoEDRLocationsMoveLocations||Yes|Write|
|Location|/api/Locations/replaceOrCreate|POST|New-DattoEDRLocationsReplaceOrCreate||Yes|Write|
|Location|/api/Locations/scan|POST|New-DattoEDRLocationsScan||Yes|Write|
|Location|/api/Locations/update|POST|New-DattoEDRLocationsUpdate||Yes|Write|
|Location|/api/Locations/uploadCompleted|POST|New-DattoEDRLocationsUploadCompleted||Yes|Write|
|Location|/api/Locations/uploadUrl|GET|Get-DattoEDRLocationsUploadUrl||Yes||
|Location|/api/Locations/upsertWithWhere|POST|New-DattoEDRLocationsUpsertWithWhere||Yes|Write|
|Location|/api/Locations/{id}/agents/count|GET|Get-DattoEDRLocationsAgentsCount||Yes||
|Location|/api/Locations/{id}/agents/{fk}|GET|Get-DattoEDRLocationsAgents||Yes|Parameter set ById|
|Location|/api/Locations/{id}/agents/{fk}|PUT|Set-DattoEDRLocationsAgentsById||Yes|Write|
|Location|/api/Locations/{id}/agents/{fk}|DELETE|Remove-DattoEDRLocationsAgentsById||Yes|Write|
|Location|/api/Locations/{id}/agents|GET|Get-DattoEDRLocationsAgents||Yes||
|Location|/api/Locations/{id}/agents|POST|New-DattoEDRLocationsAgents||Yes|Write|
|Location|/api/Locations/{id}/agents|DELETE|Remove-DattoEDRLocationsAgents||Yes|Write|
|Location|/api/Locations/{id}/exists|GET|Get-DattoEDRLocationsExists||Yes||
|Location|/api/Locations/{id}/organization|GET|Get-DattoEDRLocationsOrganization||Yes||
|Location|/api/Locations/{id}/policyAssignments|GET|Get-DattoEDRLocationsPolicyAssignments||Yes||
|Location|/api/Locations/{id}/replace|POST|New-DattoEDRLocationsReplace||Yes|Write|
|Location|/api/Locations/{id}/scan|POST|New-DattoEDRLocationsByIdScan||Yes|Write|
|Location|/api/Locations/{id}/security-insights/generate|POST|New-DattoEDRLocationsSecurityInsightsGenerate||Yes|Write|
|Location|/api/Locations/{id}/security-insights/history|GET|Get-DattoEDRLocationsSecurityInsightsHistory||Yes||
|Location|/api/Locations/{id}/security-insights|GET|Get-DattoEDRLocationsSecurityInsights||Yes||
|Location|/api/Locations/{id}|GET|Get-DattoEDRLocations|Invoke-AgentInventoryExample|Yes|Parameter set ById|
|Location|/api/Locations/{id}|PUT|Set-DattoEDRLocationsPut||Yes|Parameter set ById; Write|
|Location|/api/Locations/{id}|PATCH|Set-DattoEDRLocationsPatch||Yes|Parameter set ById; Write|
|Location|/api/Locations/{id}|DELETE|Remove-DattoEDRLocations||Yes|Parameter set ById; Write|
|Location|/api/Locations|GET|Get-DattoEDRLocations|Invoke-AgentInventoryExample|Yes||
|Location|/api/Locations|POST|New-DattoEDRLocations||Yes|Write|
|Location|/api/Locations|PUT|Set-DattoEDRLocationsPut||Yes|Write|
|Location|/api/Locations|PATCH|Set-DattoEDRLocationsPatch||Yes|Write|
|Location|/api/Locations|DELETE|Remove-DattoEDRLocations||Yes|Write|
|System|/api/Logs|POST|New-DattoEDRLogs||Yes|Write|
|OrganizationDetail|/api/OrganizationDetails/change-stream|GET|Get-DattoEDROrganizationDetailsChangeStream||Yes|Streaming endpoint|
|OrganizationDetail|/api/OrganizationDetails/change-stream|POST|New-DattoEDROrganizationDetailsChangeStream||Yes|Streaming endpoint; Write|
|OrganizationDetail|/api/OrganizationDetails/count|GET|Get-DattoEDROrganizationDetailsCount||Yes||
|OrganizationDetail|/api/OrganizationDetails/csv|POST|New-DattoEDROrganizationDetailsCsv||Yes|Write|
|OrganizationDetail|/api/OrganizationDetails/findOne|GET|Get-DattoEDROrganizationDetailsFindOne||Yes||
|OrganizationDetail|/api/OrganizationDetails/replaceOrCreate|POST|New-DattoEDROrganizationDetailsReplaceOrCreate||Yes|Write|
|OrganizationDetail|/api/OrganizationDetails/update|POST|New-DattoEDROrganizationDetailsUpdate||Yes|Write|
|OrganizationDetail|/api/OrganizationDetails/upsertWithWhere|POST|New-DattoEDROrganizationDetailsUpsertWithWhere||Yes|Write|
|OrganizationDetail|/api/OrganizationDetails/{id}/exists|GET|Get-DattoEDROrganizationDetailsExists||Yes||
|OrganizationDetail|/api/OrganizationDetails/{id}/locations/count|GET|Get-DattoEDROrganizationDetailsLocationsCount||Yes||
|OrganizationDetail|/api/OrganizationDetails/{id}/locations/{fk}|GET|Get-DattoEDROrganizationDetailsLocations||Yes|Parameter set ById|
|OrganizationDetail|/api/OrganizationDetails/{id}/locations/{fk}|PUT|Set-DattoEDROrganizationDetailsLocationsById||Yes|Write|
|OrganizationDetail|/api/OrganizationDetails/{id}/locations/{fk}|DELETE|Remove-DattoEDROrganizationDetailsLocationsById||Yes|Write|
|OrganizationDetail|/api/OrganizationDetails/{id}/locations|GET|Get-DattoEDROrganizationDetailsLocations||Yes||
|OrganizationDetail|/api/OrganizationDetails/{id}/locations|POST|New-DattoEDROrganizationDetailsLocations||Yes|Write|
|OrganizationDetail|/api/OrganizationDetails/{id}/locations|DELETE|Remove-DattoEDROrganizationDetailsLocations||Yes|Write|
|OrganizationDetail|/api/OrganizationDetails/{id}/replace|POST|New-DattoEDROrganizationDetailsReplace||Yes|Write|
|OrganizationDetail|/api/OrganizationDetails/{id}|GET|Get-DattoEDROrganizationDetails||Yes|Parameter set ById|
|OrganizationDetail|/api/OrganizationDetails/{id}|PUT|Set-DattoEDROrganizationDetailsPut||Yes|Parameter set ById; Write|
|OrganizationDetail|/api/OrganizationDetails/{id}|PATCH|Set-DattoEDROrganizationDetailsPatch||Yes|Parameter set ById; Write|
|OrganizationDetail|/api/OrganizationDetails/{id}|DELETE|Remove-DattoEDROrganizationDetails||Yes|Parameter set ById; Write|
|OrganizationDetail|/api/OrganizationDetails|GET|Get-DattoEDROrganizationDetails||Yes||
|OrganizationDetail|/api/OrganizationDetails|POST|New-DattoEDROrganizationDetails||Yes|Write|
|OrganizationDetail|/api/OrganizationDetails|PUT|Set-DattoEDROrganizationDetailsPut||Yes|Write|
|OrganizationDetail|/api/OrganizationDetails|PATCH|Set-DattoEDROrganizationDetailsPatch||Yes|Write|
|OrganizationDetail|/api/OrganizationDetails|DELETE|Remove-DattoEDROrganizationDetails||Yes|Write|
|Organization|/api/Organizations/change-stream|GET|Get-DattoEDROrganizationsChangeStream||Yes|Streaming endpoint|
|Organization|/api/Organizations/change-stream|POST|New-DattoEDROrganizationsChangeStream||Yes|Streaming endpoint; Write|
|Organization|/api/Organizations/count|GET|Get-DattoEDROrganizationsCount||Yes||
|Organization|/api/Organizations/csv|POST|New-DattoEDROrganizationsCsv||Yes|Write|
|Organization|/api/Organizations/findOne|GET|Get-DattoEDROrganizationsFindOne||Yes||
|Organization|/api/Organizations/replaceOrCreate|POST|New-DattoEDROrganizationsReplaceOrCreate||Yes|Write|
|Organization|/api/Organizations/scan|POST|New-DattoEDROrganizationsScan||Yes|Write|
|Organization|/api/Organizations/sync/{platform}|GET|Get-DattoEDROrganizationsSyncByPlatform||Yes||
|Organization|/api/Organizations/updateDesktopUi|POST|New-DattoEDROrganizationsUpdateDesktopUi||Yes|Write|
|Organization|/api/Organizations/update|POST|New-DattoEDROrganizationsUpdate||Yes|Write|
|Organization|/api/Organizations/upsertWithWhere|POST|New-DattoEDROrganizationsUpsertWithWhere||Yes|Write|
|Organization|/api/Organizations/{id}/exists|GET|Get-DattoEDROrganizationsExists||Yes||
|Organization|/api/Organizations/{id}/locations/count|GET|Get-DattoEDROrganizationsLocationsCount||Yes||
|Organization|/api/Organizations/{id}/locations/{fk}|GET|Get-DattoEDROrganizationsLocations||Yes|Parameter set ById|
|Organization|/api/Organizations/{id}/locations/{fk}|PUT|Set-DattoEDROrganizationsLocationsById||Yes|Write|
|Organization|/api/Organizations/{id}/locations/{fk}|DELETE|Remove-DattoEDROrganizationsLocationsById||Yes|Write|
|Organization|/api/Organizations/{id}/locations|GET|Get-DattoEDROrganizationsLocations||Yes||
|Organization|/api/Organizations/{id}/locations|POST|New-DattoEDROrganizationsLocations||Yes|Write|
|Organization|/api/Organizations/{id}/locations|DELETE|Remove-DattoEDROrganizationsLocations||Yes|Write|
|Organization|/api/Organizations/{id}/policyAssignments|GET|Get-DattoEDROrganizationsPolicyAssignments||Yes||
|Organization|/api/Organizations/{id}/replace|POST|New-DattoEDROrganizationsReplace||Yes|Write|
|Organization|/api/Organizations/{id}|GET|Get-DattoEDROrganizations|Invoke-AgentInventoryExample|Yes|Parameter set ById|
|Organization|/api/Organizations/{id}|PUT|Set-DattoEDROrganizationsPut||Yes|Parameter set ById; Write|
|Organization|/api/Organizations/{id}|PATCH|Set-DattoEDROrganizationsPatch||Yes|Parameter set ById; Write|
|Organization|/api/Organizations/{id}|DELETE|Remove-DattoEDROrganizations||Yes|Parameter set ById; Write|
|Organization|/api/Organizations|GET|Get-DattoEDROrganizations|Invoke-AgentInventoryExample|Yes||
|Organization|/api/Organizations|POST|New-DattoEDROrganizations||Yes|Write|
|Organization|/api/Organizations|PUT|Set-DattoEDROrganizationsPut||Yes|Write|
|Organization|/api/Organizations|PATCH|Set-DattoEDROrganizationsPatch||Yes|Write|
|Organization|/api/Organizations|DELETE|Remove-DattoEDROrganizations||Yes|Write|
|PersonalAccessToken|/api/PersonalAccessTokens/CountFilteredByUserEmail|POST|New-DattoEDRPersonalAccessTokensCountFilteredByUserEmail||Yes|Returns sensitive data; Write|
|PersonalAccessToken|/api/PersonalAccessTokens/count|GET|Get-DattoEDRPersonalAccessTokensCount||Yes|Returns sensitive data|
|PersonalAccessToken|/api/PersonalAccessTokens/csv|POST|New-DattoEDRPersonalAccessTokensCsv||Yes|Returns sensitive data; Write|
|PersonalAccessToken|/api/PersonalAccessTokens/filterByUserEmail|POST|New-DattoEDRPersonalAccessTokensFilterByUserEmail||Yes|Returns sensitive data; Write|
|PersonalAccessToken|/api/PersonalAccessTokens/findOne|GET|Get-DattoEDRPersonalAccessTokensFindOne||Yes|Returns sensitive data|
|PersonalAccessToken|/api/PersonalAccessTokens/generate|POST|New-DattoEDRPersonalAccessTokensGenerate||Yes|Returns sensitive data; Write|
|PersonalAccessToken|/api/PersonalAccessTokens/{id}/exists|GET|Get-DattoEDRPersonalAccessTokensExists||Yes|Returns sensitive data|
|PersonalAccessToken|/api/PersonalAccessTokens/{id}/user|GET|Get-DattoEDRPersonalAccessTokensUser||Yes|Returns sensitive data|
|PersonalAccessToken|/api/PersonalAccessTokens/{id}|GET|Get-DattoEDRPersonalAccessTokens||Yes|Returns sensitive data; Parameter set ById|
|PersonalAccessToken|/api/PersonalAccessTokens/{id}|DELETE|Remove-DattoEDRPersonalAccessTokensById||Yes|Returns sensitive data; Write|
|PersonalAccessToken|/api/PersonalAccessTokens|GET|Get-DattoEDRPersonalAccessTokens||Yes|Returns sensitive data|
|Policy|/api/Policies/addExclusion|POST|New-DattoEDRPoliciesAddExclusion||Yes|Write|
|Policy|/api/Policies/assignToLocation|POST|New-DattoEDRPoliciesAssignToLocation||Yes|Write|
|Policy|/api/Policies/assignToOrganizations|POST|New-DattoEDRPoliciesAssignToOrganizations||Yes|Write|
|Policy|/api/Policies/assignToOrganization|POST|New-DattoEDRPoliciesAssignToOrganization||Yes|Write|
|Policy|/api/Policies/count|GET|Get-DattoEDRPoliciesCount||Yes||
|Policy|/api/Policies/csv|POST|New-DattoEDRPoliciesCsv||Yes|Write|
|Policy|/api/Policies/disableForLocation/{locationId}|POST|New-DattoEDRPoliciesDisableForLocationByLocationId||Yes|Write|
|Policy|/api/Policies/disableForOrganization/{organizationId}|POST|New-DattoEDRPoliciesDisableForOrganizationByOrganizationId||Yes|Write|
|Policy|/api/Policies/enableForLocation/{locationId}|POST|New-DattoEDRPoliciesEnableForLocationByLocationId||Yes|Write|
|Policy|/api/Policies/enableForOrganization/{organizationId}|POST|New-DattoEDRPoliciesEnableForOrganizationByOrganizationId||Yes|Write|
|Policy|/api/Policies/findOne|GET|Get-DattoEDRPoliciesFindOne||Yes||
|Policy|/api/Policies/getAvThreatCategories|GET|Get-DattoEDRPoliciesAvThreatCategories||Yes||
|Policy|/api/Policies/getDefaultData|GET|Get-DattoEDRPoliciesDefaultData||Yes||
|Policy|/api/Policies/getDnsSecureCategories|GET|Get-DattoEDRPoliciesDnsSecureCategories||Yes||
|Policy|/api/Policies/parseCsvFile|POST|New-DattoEDRPoliciesParseCsvFile||Yes|Write|
|Policy|/api/Policies/removeFromOrganizations|POST|New-DattoEDRPoliciesRemoveFromOrganizations||Yes|Write|
|Policy|/api/Policies/removePolicyAssignments|POST|New-DattoEDRPoliciesRemovePolicyAssignments||Yes|Write|
|Policy|/api/Policies/replaceOrCreate|POST|New-DattoEDRPoliciesReplaceOrCreate||Yes|Write|
|Policy|/api/Policies/setDefault|POST|New-DattoEDRPoliciesSetDefault||Yes|Write|
|Policy|/api/Policies/toggleEnabled|POST|New-DattoEDRPoliciesToggleEnabled||Yes|Write|
|Policy|/api/Policies/update|POST|New-DattoEDRPoliciesUpdate||Yes|Write|
|Policy|/api/Policies/upsertWithWhere|POST|New-DattoEDRPoliciesUpsertWithWhere||Yes|Write|
|Policy|/api/Policies/{id}/assignmentCount|GET|Get-DattoEDRPoliciesAssignmentCount||Yes||
|Policy|/api/Policies/{id}/clone|POST|New-DattoEDRPoliciesClone||Yes|Write|
|Policy|/api/Policies/{id}/exists|GET|Get-DattoEDRPoliciesExists||Yes||
|Policy|/api/Policies/{id}/replace|POST|New-DattoEDRPoliciesReplace||Yes|Write|
|Policy|/api/Policies/{id}/scheduledScanJob/count|GET|Get-DattoEDRPoliciesScheduledScanJobCount||Yes||
|Policy|/api/Policies/{id}/scheduledScanJob/{fk}|GET|Get-DattoEDRPoliciesScheduledScanJob||Yes|Parameter set ById|
|Policy|/api/Policies/{id}/scheduledScanJob/{fk}|PUT|Set-DattoEDRPoliciesScheduledScanJobById||Yes|Write|
|Policy|/api/Policies/{id}/scheduledScanJob/{fk}|DELETE|Remove-DattoEDRPoliciesScheduledScanJobById||Yes|Write|
|Policy|/api/Policies/{id}/scheduledScanJob|GET|Get-DattoEDRPoliciesScheduledScanJob||Yes||
|Policy|/api/Policies/{id}/scheduledScanJob|POST|New-DattoEDRPoliciesScheduledScanJob||Yes|Write|
|Policy|/api/Policies/{id}/scheduledScanJob|DELETE|Remove-DattoEDRPoliciesScheduledScanJob||Yes|Write|
|Policy|/api/Policies/{id}|GET|Get-DattoEDRPolicies||Yes|Parameter set ById|
|Policy|/api/Policies/{id}|PUT|Set-DattoEDRPoliciesPut||Yes|Parameter set ById; Write|
|Policy|/api/Policies/{id}|PATCH|Set-DattoEDRPoliciesPatch||Yes|Parameter set ById; Write|
|Policy|/api/Policies/{id}|DELETE|Remove-DattoEDRPoliciesById||Yes|Write|
|Policy|/api/Policies|GET|Get-DattoEDRPolicies||Yes||
|Policy|/api/Policies|POST|New-DattoEDRPolicies||Yes|Write|
|Policy|/api/Policies|PUT|Set-DattoEDRPoliciesPut||Yes|Write|
|Policy|/api/Policies|PATCH|Set-DattoEDRPoliciesPatch||Yes|Write|
|PolicyDetail|/api/PolicyDetails/change-stream|GET|Get-DattoEDRPolicyDetailsChangeStream||Yes|Streaming endpoint|
|PolicyDetail|/api/PolicyDetails/change-stream|POST|New-DattoEDRPolicyDetailsChangeStream||Yes|Streaming endpoint; Write|
|PolicyDetail|/api/PolicyDetails/count|GET|Get-DattoEDRPolicyDetailsCount||Yes||
|PolicyDetail|/api/PolicyDetails/csv|POST|New-DattoEDRPolicyDetailsCsv||Yes|Write|
|PolicyDetail|/api/PolicyDetails/findOne|GET|Get-DattoEDRPolicyDetailsFindOne||Yes||
|PolicyDetail|/api/PolicyDetails/replaceOrCreate|POST|New-DattoEDRPolicyDetailsReplaceOrCreate||Yes|Write|
|PolicyDetail|/api/PolicyDetails/update|POST|New-DattoEDRPolicyDetailsUpdate||Yes|Write|
|PolicyDetail|/api/PolicyDetails/upsertWithWhere|POST|New-DattoEDRPolicyDetailsUpsertWithWhere||Yes|Write|
|PolicyDetail|/api/PolicyDetails/{id}/exists|GET|Get-DattoEDRPolicyDetailsExists||Yes||
|PolicyDetail|/api/PolicyDetails/{id}/replace|POST|New-DattoEDRPolicyDetailsReplace||Yes|Write|
|PolicyDetail|/api/PolicyDetails/{id}/scheduledScanJob/count|GET|Get-DattoEDRPolicyDetailsScheduledScanJobCount||Yes||
|PolicyDetail|/api/PolicyDetails/{id}/scheduledScanJob/{fk}|GET|Get-DattoEDRPolicyDetailsScheduledScanJob||Yes|Parameter set ById|
|PolicyDetail|/api/PolicyDetails/{id}/scheduledScanJob/{fk}|PUT|Set-DattoEDRPolicyDetailsScheduledScanJobById||Yes|Write|
|PolicyDetail|/api/PolicyDetails/{id}/scheduledScanJob/{fk}|DELETE|Remove-DattoEDRPolicyDetailsScheduledScanJobById||Yes|Write|
|PolicyDetail|/api/PolicyDetails/{id}/scheduledScanJob|GET|Get-DattoEDRPolicyDetailsScheduledScanJob||Yes||
|PolicyDetail|/api/PolicyDetails/{id}/scheduledScanJob|POST|New-DattoEDRPolicyDetailsScheduledScanJob||Yes|Write|
|PolicyDetail|/api/PolicyDetails/{id}/scheduledScanJob|DELETE|Remove-DattoEDRPolicyDetailsScheduledScanJob||Yes|Write|
|PolicyDetail|/api/PolicyDetails/{id}|GET|Get-DattoEDRPolicyDetails||Yes|Parameter set ById|
|PolicyDetail|/api/PolicyDetails/{id}|PUT|Set-DattoEDRPolicyDetailsPut||Yes|Parameter set ById; Write|
|PolicyDetail|/api/PolicyDetails/{id}|PATCH|Set-DattoEDRPolicyDetailsPatch||Yes|Parameter set ById; Write|
|PolicyDetail|/api/PolicyDetails/{id}|DELETE|Remove-DattoEDRPolicyDetailsById||Yes|Write|
|PolicyDetail|/api/PolicyDetails|GET|Get-DattoEDRPolicyDetails||Yes||
|PolicyDetail|/api/PolicyDetails|POST|New-DattoEDRPolicyDetails||Yes|Write|
|PolicyDetail|/api/PolicyDetails|PUT|Set-DattoEDRPolicyDetailsPut||Yes|Write|
|PolicyDetail|/api/PolicyDetails|PATCH|Set-DattoEDRPolicyDetailsPatch||Yes|Write|
|PsaConfiguration|/api/PsaConfiguration/accountStatus|GET|Get-DattoEDRPsaConfigurationAccountStatus||Yes||
|PsaConfiguration|/api/PsaConfiguration/accounts|GET|Get-DattoEDRPsaConfigurationAccounts||Yes||
|PsaConfiguration|/api/PsaConfiguration/alertFields|GET|Get-DattoEDRPsaConfigurationAlertFields||Yes||
|PsaConfiguration|/api/PsaConfiguration/checkConfig|GET|Get-DattoEDRPsaConfigurationCheckConfig||Yes||
|PsaConfiguration|/api/PsaConfiguration/checkConnection|GET|Get-DattoEDRPsaConfigurationCheckConnection||Yes||
|PsaConfiguration|/api/PsaConfiguration/config|GET|Get-DattoEDRPsaConfigurationConfig||Yes||
|PsaConfiguration|/api/PsaConfiguration/config|POST|New-DattoEDRPsaConfigurationConfig||Yes|Write|
|PsaConfiguration|/api/PsaConfiguration/issueTypes|GET|Get-DattoEDRPsaConfigurationIssueTypes||Yes||
|PsaConfiguration|/api/PsaConfiguration/mappings/accounts|GET|Get-DattoEDRPsaConfigurationMappingsAccounts||Yes||
|PsaConfiguration|/api/PsaConfiguration/mappings/accounts|POST|New-DattoEDRPsaConfigurationMappingsAccounts||Yes|Write|
|PsaConfiguration|/api/PsaConfiguration/mappings/alerts|GET|Get-DattoEDRPsaConfigurationMappingsAlerts||Yes||
|PsaConfiguration|/api/PsaConfiguration/mappings/alerts|POST|New-DattoEDRPsaConfigurationMappingsAlerts||Yes|Write|
|PsaConfiguration|/api/PsaConfiguration/mappings/severities|GET|Get-DattoEDRPsaConfigurationMappingsSeverities||Yes||
|PsaConfiguration|/api/PsaConfiguration/mappings/severities|POST|New-DattoEDRPsaConfigurationMappingsSeverities||Yes|Write|
|PsaConfiguration|/api/PsaConfiguration/notePublishTypes|GET|Get-DattoEDRPsaConfigurationNotePublishTypes||Yes||
|PsaConfiguration|/api/PsaConfiguration/noteTypes|GET|Get-DattoEDRPsaConfigurationNoteTypes||Yes||
|PsaConfiguration|/api/PsaConfiguration/priorities|GET|Get-DattoEDRPsaConfigurationPriorities||Yes||
|PsaConfiguration|/api/PsaConfiguration/queueNames|GET|Get-DattoEDRPsaConfigurationQueueNames||Yes||
|PsaConfiguration|/api/PsaConfiguration/refreshAccount|POST|New-DattoEDRPsaConfigurationRefreshAccount||Yes|Write|
|PsaConfiguration|/api/PsaConfiguration/severities|GET|Get-DattoEDRPsaConfigurationSeverities||Yes||
|PsaConfiguration|/api/PsaConfiguration/ticketStatus|GET|Get-DattoEDRPsaConfigurationTicketStatus||Yes||
|PsaConfiguration|/api/PsaConfiguration/unmap|POST|New-DattoEDRPsaConfigurationUnmap||Yes|Write|
|PsaConfiguration|/api/PsaConfiguration/userDefinedFields|GET|Get-DattoEDRPsaConfigurationUserDefinedFields||Yes||
|PsaConfiguration|/api/PsaConfiguration/webhook/callback|POST|New-DattoEDRPsaConfigurationWebhookCallback||Yes|Write|
|PsaConfiguration|/api/PsaConfiguration/webhook/deactivate|POST|New-DattoEDRPsaConfigurationWebhookDeactivate||Yes|Write|
|PulsewayConfiguration|/api/PulsewayConfiguration/authcode|POST|New-DattoEDRPulsewayConfigurationAuthcode||Yes|Returns sensitive data; Write|
|PulsewayConfiguration|/api/PulsewayConfiguration/checkConnection|GET|Get-DattoEDRPulsewayConfigurationCheckConnection||Yes||
|PulsewayConfiguration|/api/PulsewayConfiguration/config/settings|POST|New-DattoEDRPulsewayConfigurationConfigSettings||Yes|Write|
|PulsewayConfiguration|/api/PulsewayConfiguration/config|GET|Get-DattoEDRPulsewayConfigurationConfig||Yes||
|PulsewayConfiguration|/api/PulsewayConfiguration/connect|POST|New-DattoEDRPulsewayConfigurationConnect||Yes|Write|
|PulsewayConfiguration|/api/PulsewayConfiguration/disconnect|GET|Get-DattoEDRPulsewayConfigurationDisconnect||Yes|Write|
|PulsewayConfiguration|/api/PulsewayConfiguration/serverUrl|GET|Get-DattoEDRPulsewayConfigurationServerUrl||Yes||
|QuarantinedFile|/api/QuarantinedFiles/change-stream|GET|Get-DattoEDRQuarantinedFilesChangeStream||Yes|Streaming endpoint|
|QuarantinedFile|/api/QuarantinedFiles/change-stream|POST|New-DattoEDRQuarantinedFilesChangeStream||Yes|Streaming endpoint; Write|
|QuarantinedFile|/api/QuarantinedFiles/count|GET|Get-DattoEDRQuarantinedFilesCount||Yes||
|QuarantinedFile|/api/QuarantinedFiles/createDeleteFileJobs|POST|New-DattoEDRQuarantinedFilesCreateDeleteFileJobs||Yes|Write|
|QuarantinedFile|/api/QuarantinedFiles/createRestoreFileJobs|POST|New-DattoEDRQuarantinedFilesCreateRestoreFileJobs||Yes|Write|
|QuarantinedFile|/api/QuarantinedFiles/csv|POST|New-DattoEDRQuarantinedFilesCsv||Yes|Write|
|QuarantinedFile|/api/QuarantinedFiles/findOne|GET|Get-DattoEDRQuarantinedFilesFindOne||Yes||
|QuarantinedFile|/api/QuarantinedFiles/replaceOrCreate|POST|New-DattoEDRQuarantinedFilesReplaceOrCreate||Yes|Write|
|QuarantinedFile|/api/QuarantinedFiles/update|POST|New-DattoEDRQuarantinedFilesUpdate||Yes|Write|
|QuarantinedFile|/api/QuarantinedFiles/upsertWithWhere|POST|New-DattoEDRQuarantinedFilesUpsertWithWhere||Yes|Write|
|QuarantinedFile|/api/QuarantinedFiles/{id}/exists|GET|Get-DattoEDRQuarantinedFilesExists||Yes||
|QuarantinedFile|/api/QuarantinedFiles/{id}/replace|POST|New-DattoEDRQuarantinedFilesReplace||Yes|Write|
|QuarantinedFile|/api/QuarantinedFiles/{id}/updateddBy|GET|Get-DattoEDRQuarantinedFilesUpdateddBy||Yes||
|QuarantinedFile|/api/QuarantinedFiles/{id}|GET|Get-DattoEDRQuarantinedFiles||Yes|Parameter set ById|
|QuarantinedFile|/api/QuarantinedFiles/{id}|PUT|Set-DattoEDRQuarantinedFilesPut||Yes|Parameter set ById; Write|
|QuarantinedFile|/api/QuarantinedFiles/{id}|PATCH|Set-DattoEDRQuarantinedFilesPatch||Yes|Parameter set ById; Write|
|QuarantinedFile|/api/QuarantinedFiles/{id}|DELETE|Remove-DattoEDRQuarantinedFilesById||Yes|Write|
|QuarantinedFile|/api/QuarantinedFiles|GET|Get-DattoEDRQuarantinedFiles||Yes||
|QuarantinedFile|/api/QuarantinedFiles|POST|New-DattoEDRQuarantinedFiles||Yes|Write|
|QuarantinedFile|/api/QuarantinedFiles|PUT|Set-DattoEDRQuarantinedFilesPut||Yes|Write|
|QuarantinedFile|/api/QuarantinedFiles|PATCH|Set-DattoEDRQuarantinedFilesPatch||Yes|Write|
|Report|/api/Reports/change-stream|GET|Get-DattoEDRReportsChangeStream||Yes|Streaming endpoint|
|Report|/api/Reports/change-stream|POST|New-DattoEDRReportsChangeStream||Yes|Streaming endpoint; Write|
|Report|/api/Reports/count|GET|Get-DattoEDRReportsCount||Yes||
|Report|/api/Reports/csv|POST|New-DattoEDRReportsCsv||Yes|Write|
|Report|/api/Reports/findOne|GET|Get-DattoEDRReportsFindOne||Yes||
|Report|/api/Reports/generate|POST|New-DattoEDRReportsGenerate||Yes|Write|
|Report|/api/Reports/render/{reportId}|GET|Get-DattoEDRReportsRenderByReportId||Yes||
|Report|/api/Reports/replaceOrCreate|POST|New-DattoEDRReportsReplaceOrCreate||Yes|Write|
|Report|/api/Reports/update|POST|New-DattoEDRReportsUpdate||Yes|Write|
|Report|/api/Reports/upsertWithWhere|POST|New-DattoEDRReportsUpsertWithWhere||Yes|Write|
|Report|/api/Reports/{id}/downloadFromS3|GET|Get-DattoEDRReportsDownloadFromS3||Yes||
|Report|/api/Reports/{id}/download|GET|Get-DattoEDRReportsDownload||Yes||
|Report|/api/Reports/{id}/exists|GET|Get-DattoEDRReportsExists||Yes||
|Report|/api/Reports/{id}/replace|POST|New-DattoEDRReportsReplace||Yes|Write|
|Report|/api/Reports/{id}|GET|Get-DattoEDRReports||Yes|Parameter set ById|
|Report|/api/Reports/{id}|PUT|Set-DattoEDRReportsPut||Yes|Parameter set ById; Write|
|Report|/api/Reports/{id}|PATCH|Set-DattoEDRReportsPatch||Yes|Parameter set ById; Write|
|Report|/api/Reports/{id}|DELETE|Remove-DattoEDRReportsById||Yes|Write|
|Report|/api/Reports|GET|Get-DattoEDRReports||Yes||
|Report|/api/Reports|POST|New-DattoEDRReports||Yes|Write|
|Report|/api/Reports|PUT|Set-DattoEDRReportsPut||Yes|Write|
|Report|/api/Reports|PATCH|Set-DattoEDRReportsPatch||Yes|Write|
|ResponseOverride|/api/ResponseOverride/add-overrides|POST|New-DattoEDRResponseOverrideAddOverrides||Yes|Write|
|ResponseOverride|/api/ResponseOverride/bulk-update|POST|New-DattoEDRResponseOverrideBulkUpdate||Yes|Write|
|ResponseOverride|/api/ResponseOverride/change-stream|GET|Get-DattoEDRResponseOverrideChangeStream||Yes|Streaming endpoint|
|ResponseOverride|/api/ResponseOverride/change-stream|POST|New-DattoEDRResponseOverrideChangeStream||Yes|Streaming endpoint; Write|
|ResponseOverride|/api/ResponseOverride/count|GET|Get-DattoEDRResponseOverrideCount||Yes||
|ResponseOverride|/api/ResponseOverride/csv|POST|New-DattoEDRResponseOverrideCsv||Yes|Write|
|ResponseOverride|/api/ResponseOverride/findOne|GET|Get-DattoEDRResponseOverrideFindOne||Yes||
|ResponseOverride|/api/ResponseOverride/replaceOrCreate|POST|New-DattoEDRResponseOverrideReplaceOrCreate||Yes|Write|
|ResponseOverride|/api/ResponseOverride/update|POST|New-DattoEDRResponseOverrideUpdate||Yes|Write|
|ResponseOverride|/api/ResponseOverride/upsertWithWhere|POST|New-DattoEDRResponseOverrideUpsertWithWhere||Yes|Write|
|ResponseOverride|/api/ResponseOverride/{id}/exists|GET|Get-DattoEDRResponseOverrideExists||Yes||
|ResponseOverride|/api/ResponseOverride/{id}/policy|GET|Get-DattoEDRResponseOverridePolicy||Yes||
|ResponseOverride|/api/ResponseOverride/{id}/replace|POST|New-DattoEDRResponseOverrideReplace||Yes|Write|
|ResponseOverride|/api/ResponseOverride/{id}/rule|GET|Get-DattoEDRResponseOverrideRule||Yes||
|ResponseOverride|/api/ResponseOverride/{id}|GET|Get-DattoEDRResponseOverride||Yes|Parameter set ById|
|ResponseOverride|/api/ResponseOverride/{id}|PUT|Set-DattoEDRResponseOverridePut||Yes|Parameter set ById; Write|
|ResponseOverride|/api/ResponseOverride/{id}|PATCH|Set-DattoEDRResponseOverrideByIdPatch||Yes|Write|
|ResponseOverride|/api/ResponseOverride/{id}|DELETE|Remove-DattoEDRResponseOverrideById||Yes|Write|
|ResponseOverrideList|/api/ResponseOverrideList/count|GET|Get-DattoEDRResponseOverrideListCount||Yes||
|ResponseOverrideList|/api/ResponseOverrideList/csv|POST|New-DattoEDRResponseOverrideListCsv||Yes|Write|
|ResponseOverrideList|/api/ResponseOverrideList/findOne|GET|Get-DattoEDRResponseOverrideListFindOne||Yes||
|ResponseOverrideList|/api/ResponseOverrideList/{id}/exists|GET|Get-DattoEDRResponseOverrideListExists||Yes||
|ResponseOverrideList|/api/ResponseOverrideList/{id}|GET|Get-DattoEDRResponseOverrideList||Yes|Parameter set ById|
|ResponseOverrideList|/api/ResponseOverrideList|GET|Get-DattoEDRResponseOverrideList||Yes||
|ResponseOverride|/api/ResponseOverride|GET|Get-DattoEDRResponseOverride||Yes||
|ResponseOverride|/api/ResponseOverride|POST|New-DattoEDRResponseOverride||Yes|Write|
|ResponseOverride|/api/ResponseOverride|PUT|Set-DattoEDRResponseOverridePut||Yes|Write|
|ResponseOverride|/api/ResponseOverride|PATCH|Set-DattoEDRResponseOverridePatch||Yes|Write|
|RollbackFromAlertTracking|/api/RollbackFromAlertTrackings/change-stream|GET|Get-DattoEDRRollbackFromAlertTrackingsChangeStream||Yes|Streaming endpoint|
|RollbackFromAlertTracking|/api/RollbackFromAlertTrackings/change-stream|POST|New-DattoEDRRollbackFromAlertTrackingsChangeStream||Yes|Streaming endpoint; Write|
|RollbackFromAlertTracking|/api/RollbackFromAlertTrackings/count|GET|Get-DattoEDRRollbackFromAlertTrackingsCount||Yes||
|RollbackFromAlertTracking|/api/RollbackFromAlertTrackings/csv|POST|New-DattoEDRRollbackFromAlertTrackingsCsv||Yes|Write|
|RollbackFromAlertTracking|/api/RollbackFromAlertTrackings/findOne|GET|Get-DattoEDRRollbackFromAlertTrackingsFindOne||Yes||
|RollbackFromAlertTracking|/api/RollbackFromAlertTrackings/replaceOrCreate|POST|New-DattoEDRRollbackFromAlertTrackingsReplaceOrCreate||Yes|Write|
|RollbackFromAlertTracking|/api/RollbackFromAlertTrackings/update|POST|New-DattoEDRRollbackFromAlertTrackingsUpdate||Yes|Write|
|RollbackFromAlertTracking|/api/RollbackFromAlertTrackings/upsertWithWhere|POST|New-DattoEDRRollbackFromAlertTrackingsUpsertWithWhere||Yes|Write|
|RollbackFromAlertTracking|/api/RollbackFromAlertTrackings/{id}/exists|GET|Get-DattoEDRRollbackFromAlertTrackingsExists||Yes||
|RollbackFromAlertTracking|/api/RollbackFromAlertTrackings/{id}/replace|POST|New-DattoEDRRollbackFromAlertTrackingsReplace||Yes|Write|
|RollbackFromAlertTracking|/api/RollbackFromAlertTrackings/{id}|GET|Get-DattoEDRRollbackFromAlertTrackings||Yes|Parameter set ById|
|RollbackFromAlertTracking|/api/RollbackFromAlertTrackings/{id}|PUT|Set-DattoEDRRollbackFromAlertTrackingsPut||Yes|Parameter set ById; Write|
|RollbackFromAlertTracking|/api/RollbackFromAlertTrackings/{id}|PATCH|Set-DattoEDRRollbackFromAlertTrackingsPatch||Yes|Parameter set ById; Write|
|RollbackFromAlertTracking|/api/RollbackFromAlertTrackings/{id}|DELETE|Remove-DattoEDRRollbackFromAlertTrackingsById||Yes|Write|
|RollbackFromAlertTracking|/api/RollbackFromAlertTrackings|GET|Get-DattoEDRRollbackFromAlertTrackings||Yes||
|RollbackFromAlertTracking|/api/RollbackFromAlertTrackings|POST|New-DattoEDRRollbackFromAlertTrackings||Yes|Write|
|RollbackFromAlertTracking|/api/RollbackFromAlertTrackings|PUT|Set-DattoEDRRollbackFromAlertTrackingsPut||Yes|Write|
|RollbackFromAlertTracking|/api/RollbackFromAlertTrackings|PATCH|Set-DattoEDRRollbackFromAlertTrackingsPatch||Yes|Write|
|RuleAction|/api/RuleActions/change-stream|GET|Get-DattoEDRRuleActionsChangeStream||Yes|Streaming endpoint|
|RuleAction|/api/RuleActions/change-stream|POST|New-DattoEDRRuleActionsChangeStream||Yes|Streaming endpoint; Write|
|RuleAction|/api/RuleActions/count|GET|Get-DattoEDRRuleActionsCount||Yes||
|RuleAction|/api/RuleActions/csv|POST|New-DattoEDRRuleActionsCsv||Yes|Write|
|RuleAction|/api/RuleActions/findOne|GET|Get-DattoEDRRuleActionsFindOne||Yes||
|RuleAction|/api/RuleActions/replaceOrCreate|POST|New-DattoEDRRuleActionsReplaceOrCreate||Yes|Write|
|RuleAction|/api/RuleActions/update|POST|New-DattoEDRRuleActionsUpdate||Yes|Write|
|RuleAction|/api/RuleActions/upsertWithWhere|POST|New-DattoEDRRuleActionsUpsertWithWhere||Yes|Write|
|RuleAction|/api/RuleActions/{id}/author|GET|Get-DattoEDRRuleActionsAuthor||Yes||
|RuleAction|/api/RuleActions/{id}/exists|GET|Get-DattoEDRRuleActionsExists||Yes||
|RuleAction|/api/RuleActions/{id}/replace|POST|New-DattoEDRRuleActionsReplace||Yes|Write|
|RuleAction|/api/RuleActions/{id}/rule|GET|Get-DattoEDRRuleActionsRule||Yes||
|RuleAction|/api/RuleActions/{id}|GET|Get-DattoEDRRuleActions||Yes|Parameter set ById|
|RuleAction|/api/RuleActions/{id}|PUT|Set-DattoEDRRuleActionsPut||Yes|Parameter set ById; Write|
|RuleAction|/api/RuleActions/{id}|PATCH|Set-DattoEDRRuleActionsPatch||Yes|Parameter set ById; Write|
|RuleAction|/api/RuleActions/{id}|DELETE|Remove-DattoEDRRuleActionsById||Yes|Write|
|RuleAction|/api/RuleActions|GET|Get-DattoEDRRuleActions||Yes||
|RuleAction|/api/RuleActions|POST|New-DattoEDRRuleActions||Yes|Write|
|RuleAction|/api/RuleActions|PUT|Set-DattoEDRRuleActionsPut||Yes|Write|
|RuleAction|/api/RuleActions|PATCH|Set-DattoEDRRuleActionsPatch||Yes|Write|
|RuleDetail|/api/RuleDetails/count|GET|Get-DattoEDRRuleDetailsCount||Yes||
|RuleDetail|/api/RuleDetails/csv|POST|New-DattoEDRRuleDetailsCsv||Yes|Write|
|RuleDetail|/api/RuleDetails/{id}/actions/count|GET|Get-DattoEDRRuleDetailsActionsCount||Yes||
|RuleDetail|/api/RuleDetails/{id}/actions/{fk}|GET|Get-DattoEDRRuleDetailsActions||Yes|Parameter set ById|
|RuleDetail|/api/RuleDetails/{id}/actions/{fk}|PUT|Set-DattoEDRRuleDetailsActionsById||Yes|Write|
|RuleDetail|/api/RuleDetails/{id}/actions/{fk}|DELETE|Remove-DattoEDRRuleDetailsActionsById||Yes|Write|
|RuleDetail|/api/RuleDetails/{id}/actions|GET|Get-DattoEDRRuleDetailsActions||Yes||
|RuleDetail|/api/RuleDetails/{id}/actions|POST|New-DattoEDRRuleDetailsActions||Yes|Write|
|RuleDetail|/api/RuleDetails/{id}/actions|DELETE|Remove-DattoEDRRuleDetailsActions||Yes|Write|
|RuleDetail|/api/RuleDetails/{id}/author|GET|Get-DattoEDRRuleDetailsAuthor||Yes||
|RuleDetail|/api/RuleDetails/{id}/editor|GET|Get-DattoEDRRuleDetailsEditor||Yes||
|RuleDetail|/api/RuleDetails/{id}/exists|GET|Get-DattoEDRRuleDetailsExists||Yes||
|RuleDetail|/api/RuleDetails/{id}/versions/count|GET|Get-DattoEDRRuleDetailsVersionsCount||Yes||
|RuleDetail|/api/RuleDetails/{id}/versions/{fk}|GET|Get-DattoEDRRuleDetailsVersions||Yes|Parameter set ById|
|RuleDetail|/api/RuleDetails/{id}/versions/{fk}|PUT|Set-DattoEDRRuleDetailsVersionsById||Yes|Write|
|RuleDetail|/api/RuleDetails/{id}/versions/{fk}|DELETE|Remove-DattoEDRRuleDetailsVersionsById||Yes|Write|
|RuleDetail|/api/RuleDetails/{id}/versions|GET|Get-DattoEDRRuleDetailsVersions||Yes||
|RuleDetail|/api/RuleDetails/{id}/versions|POST|New-DattoEDRRuleDetailsVersions||Yes|Write|
|RuleDetail|/api/RuleDetails/{id}/versions|DELETE|Remove-DattoEDRRuleDetailsVersions||Yes|Write|
|RuleDetail|/api/RuleDetails|GET|Get-DattoEDRRuleDetails||Yes||
|RuleOverride|/api/RuleOverrides/count|GET|Get-DattoEDRRuleOverridesCount||Yes||
|RuleOverride|/api/RuleOverrides/csv|POST|New-DattoEDRRuleOverridesCsv||Yes|Write|
|RuleOverride|/api/RuleOverrides/findOne|GET|Get-DattoEDRRuleOverridesFindOne||Yes||
|RuleOverride|/api/RuleOverrides/{id}/author|GET|Get-DattoEDRRuleOverridesAuthor||Yes||
|RuleOverride|/api/RuleOverrides/{id}/exists|GET|Get-DattoEDRRuleOverridesExists||Yes||
|RuleOverride|/api/RuleOverrides/{id}/rule|GET|Get-DattoEDRRuleOverridesRule||Yes||
|RuleOverride|/api/RuleOverrides/{id}|GET|Get-DattoEDRRuleOverrides||Yes|Parameter set ById|
|RuleOverride|/api/RuleOverrides/{id}|DELETE|Remove-DattoEDRRuleOverridesById||Yes|Write|
|RuleOverride|/api/RuleOverrides|GET|Get-DattoEDRRuleOverrides||Yes||
|RuleOverride|/api/RuleOverrides|POST|New-DattoEDRRuleOverrides||Yes|Write|
|RulePublishHistory|/api/RulePublishHistory/change-stream|GET|Get-DattoEDRRulePublishHistoryChangeStream||Yes|Streaming endpoint|
|RulePublishHistory|/api/RulePublishHistory/change-stream|POST|New-DattoEDRRulePublishHistoryChangeStream||Yes|Streaming endpoint; Write|
|RulePublishHistory|/api/RulePublishHistory/count|GET|Get-DattoEDRRulePublishHistoryCount||Yes||
|RulePublishHistory|/api/RulePublishHistory/csv|POST|New-DattoEDRRulePublishHistoryCsv||Yes|Write|
|RulePublishHistory|/api/RulePublishHistory/findOne|GET|Get-DattoEDRRulePublishHistoryFindOne||Yes||
|RulePublishHistory|/api/RulePublishHistory/replaceOrCreate|POST|New-DattoEDRRulePublishHistoryReplaceOrCreate||Yes|Write|
|RulePublishHistory|/api/RulePublishHistory/update|POST|New-DattoEDRRulePublishHistoryUpdate||Yes|Write|
|RulePublishHistory|/api/RulePublishHistory/upsertWithWhere|POST|New-DattoEDRRulePublishHistoryUpsertWithWhere||Yes|Write|
|RulePublishHistory|/api/RulePublishHistory/{id}/author|GET|Get-DattoEDRRulePublishHistoryAuthor||Yes||
|RulePublishHistory|/api/RulePublishHistory/{id}/exists|GET|Get-DattoEDRRulePublishHistoryExists||Yes||
|RulePublishHistory|/api/RulePublishHistory/{id}/getManifest|GET|Get-DattoEDRRulePublishHistoryManifest||Yes||
|RulePublishHistory|/api/RulePublishHistory/{id}/replace|POST|New-DattoEDRRulePublishHistoryReplace||Yes|Write|
|RulePublishHistory|/api/RulePublishHistory/{id}|GET|Get-DattoEDRRulePublishHistory||Yes|Parameter set ById|
|RulePublishHistory|/api/RulePublishHistory/{id}|PUT|Set-DattoEDRRulePublishHistoryPut||Yes|Parameter set ById; Write|
|RulePublishHistory|/api/RulePublishHistory/{id}|PATCH|Set-DattoEDRRulePublishHistoryPatch||Yes|Parameter set ById; Write|
|RulePublishHistory|/api/RulePublishHistory/{id}|DELETE|Remove-DattoEDRRulePublishHistoryById||Yes|Write|
|RulePublishHistory|/api/RulePublishHistory|GET|Get-DattoEDRRulePublishHistory||Yes||
|RulePublishHistory|/api/RulePublishHistory|POST|New-DattoEDRRulePublishHistory||Yes|Write|
|RulePublishHistory|/api/RulePublishHistory|PUT|Set-DattoEDRRulePublishHistoryPut||Yes|Write|
|RulePublishHistory|/api/RulePublishHistory|PATCH|Set-DattoEDRRulePublishHistoryPatch||Yes|Write|
|RuleResponse|/api/RuleResponse/change-stream|GET|Get-DattoEDRRuleResponseChangeStream||Yes|Streaming endpoint|
|RuleResponse|/api/RuleResponse/change-stream|POST|New-DattoEDRRuleResponseChangeStream||Yes|Streaming endpoint; Write|
|RuleResponse|/api/RuleResponse/count|GET|Get-DattoEDRRuleResponseCount||Yes||
|RuleResponse|/api/RuleResponse/csv|POST|New-DattoEDRRuleResponseCsv||Yes|Write|
|RuleResponse|/api/RuleResponse/findOne|GET|Get-DattoEDRRuleResponseFindOne||Yes||
|RuleResponse|/api/RuleResponse/replaceOrCreate|POST|New-DattoEDRRuleResponseReplaceOrCreate||Yes|Write|
|RuleResponse|/api/RuleResponse/update|POST|New-DattoEDRRuleResponseUpdate||Yes|Write|
|RuleResponse|/api/RuleResponse/upsertWithWhere|POST|New-DattoEDRRuleResponseUpsertWithWhere||Yes|Write|
|RuleResponse|/api/RuleResponse/{id}/exists|GET|Get-DattoEDRRuleResponseExists||Yes||
|RuleResponse|/api/RuleResponse/{id}/replace|POST|New-DattoEDRRuleResponseReplace||Yes|Write|
|RuleResponse|/api/RuleResponse/{id}/rule|GET|Get-DattoEDRRuleResponseRule||Yes||
|RuleResponse|/api/RuleResponse/{id}|GET|Get-DattoEDRRuleResponse||Yes|Parameter set ById|
|RuleResponse|/api/RuleResponse/{id}|PUT|Set-DattoEDRRuleResponsePut||Yes|Parameter set ById; Write|
|RuleResponse|/api/RuleResponse/{id}|PATCH|Set-DattoEDRRuleResponsePatch||Yes|Parameter set ById; Write|
|RuleResponse|/api/RuleResponse/{id}|DELETE|Remove-DattoEDRRuleResponseById||Yes|Write|
|RuleResponse|/api/RuleResponse|GET|Get-DattoEDRRuleResponse||Yes||
|RuleResponse|/api/RuleResponse|POST|New-DattoEDRRuleResponse||Yes|Write|
|RuleResponse|/api/RuleResponse|PUT|Set-DattoEDRRuleResponsePut||Yes|Write|
|RuleResponse|/api/RuleResponse|PATCH|Set-DattoEDRRuleResponsePatch||Yes|Write|
|RuleVersion|/api/RuleVersions/count|GET|Get-DattoEDRRuleVersionsCount||Yes||
|RuleVersion|/api/RuleVersions/csv|POST|New-DattoEDRRuleVersionsCsv||Yes|Write|
|RuleVersion|/api/RuleVersions/{id}/author|GET|Get-DattoEDRRuleVersionsAuthor||Yes||
|RuleVersion|/api/RuleVersions/{id}/detail|POST|New-DattoEDRRuleVersionsDetail||Yes|Write|
|RuleVersion|/api/RuleVersions/{id}/exists|GET|Get-DattoEDRRuleVersionsExists||Yes||
|RuleVersion|/api/RuleVersions/{id}/rule|GET|Get-DattoEDRRuleVersionsRule||Yes||
|RuleVersion|/api/RuleVersions/{id}|DELETE|Remove-DattoEDRRuleVersionsById||Yes|Write|
|RuleVersion|/api/RuleVersions|POST|New-DattoEDRRuleVersions||Yes|Write|
|Rule|/api/Rules/count|GET|Get-DattoEDRRulesCount||Yes||
|Rule|/api/Rules/csv|POST|New-DattoEDRRulesCsv||Yes|Write|
|Rule|/api/Rules/getRulesExportPayload|POST|New-DattoEDRRulesRulesExportPayload||Yes|Write|
|Rule|/api/Rules/loadFiles|POST|New-DattoEDRRulesLoadFiles||Yes|Write|
|Rule|/api/Rules/publish|POST|New-DattoEDRRulesPublish||Yes|Write|
|Rule|/api/Rules/toggleEnabled|POST|New-DattoEDRRulesToggleEnabled||Yes|Write|
|Rule|/api/Rules/{id}/actions/count|GET|Get-DattoEDRRulesActionsCount||Yes||
|Rule|/api/Rules/{id}/actions/{fk}|GET|Get-DattoEDRRulesActions||Yes|Parameter set ById|
|Rule|/api/Rules/{id}/actions/{fk}|PUT|Set-DattoEDRRulesActionsById||Yes|Write|
|Rule|/api/Rules/{id}/actions/{fk}|DELETE|Remove-DattoEDRRulesActionsById||Yes|Write|
|Rule|/api/Rules/{id}/actions|GET|Get-DattoEDRRulesActions||Yes||
|Rule|/api/Rules/{id}/actions|POST|New-DattoEDRRulesActions||Yes|Write|
|Rule|/api/Rules/{id}/actions|DELETE|Remove-DattoEDRRulesActions||Yes|Write|
|Rule|/api/Rules/{id}/author|GET|Get-DattoEDRRulesAuthor||Yes||
|Rule|/api/Rules/{id}/editor|GET|Get-DattoEDRRulesEditor||Yes||
|Rule|/api/Rules/{id}/exists|GET|Get-DattoEDRRulesExists||Yes||
|Rule|/api/Rules/{id}/latestVersion|POST|New-DattoEDRRulesLatestVersion||Yes|Write|
|Rule|/api/Rules/{id}/versions/count|GET|Get-DattoEDRRulesVersionsCount||Yes||
|Rule|/api/Rules/{id}/versions/{fk}|GET|Get-DattoEDRRulesVersions||Yes|Parameter set ById|
|Rule|/api/Rules/{id}/versions/{fk}|PUT|Set-DattoEDRRulesVersionsById||Yes|Write|
|Rule|/api/Rules/{id}/versions/{fk}|DELETE|Remove-DattoEDRRulesVersionsById||Yes|Write|
|Rule|/api/Rules/{id}/versions|GET|Get-DattoEDRRulesVersions||Yes||
|Rule|/api/Rules/{id}/versions|POST|New-DattoEDRRulesVersions||Yes|Write|
|Rule|/api/Rules/{id}/versions|DELETE|Remove-DattoEDRRulesVersions||Yes|Write|
|Rule|/api/Rules/{id}|GET|Get-DattoEDRRules||Yes|Parameter set ById|
|Rule|/api/Rules/{id}|DELETE|Remove-DattoEDRRulesById||Yes|Write|
|Rule|/api/Rules|GET|Get-DattoEDRRules||Yes||
|Rule|/api/Rules|POST|New-DattoEDRRules||Yes|Write|
|ScanExtensionInstance|/api/ScanExtensionInstances/count|GET|Get-DattoEDRScanExtensionInstancesCount||Yes||
|ScanExtensionInstance|/api/ScanExtensionInstances/csv|POST|New-DattoEDRScanExtensionInstancesCsv||Yes|Write|
|ScanExtensionInstance|/api/ScanExtensionInstances/findOne|GET|Get-DattoEDRScanExtensionInstancesFindOne||Yes||
|ScanExtensionInstance|/api/ScanExtensionInstances/{id}/exists|GET|Get-DattoEDRScanExtensionInstancesExists||Yes||
|ScanExtensionInstance|/api/ScanExtensionInstances/{id}|GET|Get-DattoEDRScanExtensionInstances||Yes|Parameter set ById|
|ScanExtensionInstance|/api/ScanExtensionInstances|GET|Get-DattoEDRScanExtensionInstances||Yes||
|ScanHistoryTracking|/api/ScanHistoryTrackings/change-stream|GET|Get-DattoEDRScanHistoryTrackingsChangeStream||Yes|Streaming endpoint|
|ScanHistoryTracking|/api/ScanHistoryTrackings/change-stream|POST|New-DattoEDRScanHistoryTrackingsChangeStream||Yes|Streaming endpoint; Write|
|ScanHistoryTracking|/api/ScanHistoryTrackings/count|GET|Get-DattoEDRScanHistoryTrackingsCount||Yes||
|ScanHistoryTracking|/api/ScanHistoryTrackings/csv|POST|New-DattoEDRScanHistoryTrackingsCsv||Yes|Write|
|ScanHistoryTracking|/api/ScanHistoryTrackings/exportReport|POST|New-DattoEDRScanHistoryTrackingsExportReport||Yes|Write|
|ScanHistoryTracking|/api/ScanHistoryTrackings/findOne|GET|Get-DattoEDRScanHistoryTrackingsFindOne||Yes||
|ScanHistoryTracking|/api/ScanHistoryTrackings/replaceOrCreate|POST|New-DattoEDRScanHistoryTrackingsReplaceOrCreate||Yes|Write|
|ScanHistoryTracking|/api/ScanHistoryTrackings/update|POST|New-DattoEDRScanHistoryTrackingsUpdate||Yes|Write|
|ScanHistoryTracking|/api/ScanHistoryTrackings/upsertWithWhere|POST|New-DattoEDRScanHistoryTrackingsUpsertWithWhere||Yes|Write|
|ScanHistoryTracking|/api/ScanHistoryTrackings/{id}/exists|GET|Get-DattoEDRScanHistoryTrackingsExists||Yes||
|ScanHistoryTracking|/api/ScanHistoryTrackings/{id}/replace|POST|New-DattoEDRScanHistoryTrackingsReplace||Yes|Write|
|ScanHistoryTracking|/api/ScanHistoryTrackings/{id}|GET|Get-DattoEDRScanHistoryTrackings||Yes|Parameter set ById|
|ScanHistoryTracking|/api/ScanHistoryTrackings/{id}|PUT|Set-DattoEDRScanHistoryTrackingsPut||Yes|Parameter set ById; Write|
|ScanHistoryTracking|/api/ScanHistoryTrackings/{id}|PATCH|Set-DattoEDRScanHistoryTrackingsPatch||Yes|Parameter set ById; Write|
|ScanHistoryTracking|/api/ScanHistoryTrackings/{id}|DELETE|Remove-DattoEDRScanHistoryTrackingsById||Yes|Write|
|ScanHistoryTracking|/api/ScanHistoryTrackings|GET|Get-DattoEDRScanHistoryTrackings||Yes||
|ScanHistoryTracking|/api/ScanHistoryTrackings|POST|New-DattoEDRScanHistoryTrackings||Yes|Write|
|ScanHistoryTracking|/api/ScanHistoryTrackings|PUT|Set-DattoEDRScanHistoryTrackingsPut||Yes|Write|
|ScanHistoryTracking|/api/ScanHistoryTrackings|PATCH|Set-DattoEDRScanHistoryTrackingsPatch||Yes|Write|
|ScheduledAdminNotification|/api/ScheduledAdminNotifications/change-stream|GET|Get-DattoEDRScheduledAdminNotificationsChangeStream||Yes|Streaming endpoint|
|ScheduledAdminNotification|/api/ScheduledAdminNotifications/change-stream|POST|New-DattoEDRScheduledAdminNotificationsChangeStream||Yes|Streaming endpoint; Write|
|ScheduledAdminNotification|/api/ScheduledAdminNotifications/count|GET|Get-DattoEDRScheduledAdminNotificationsCount||Yes||
|ScheduledAdminNotification|/api/ScheduledAdminNotifications/csv|POST|New-DattoEDRScheduledAdminNotificationsCsv||Yes|Write|
|ScheduledAdminNotification|/api/ScheduledAdminNotifications/findOne|GET|Get-DattoEDRScheduledAdminNotificationsFindOne||Yes||
|ScheduledAdminNotification|/api/ScheduledAdminNotifications/replaceOrCreate|POST|New-DattoEDRScheduledAdminNotificationsReplaceOrCreate||Yes|Write|
|ScheduledAdminNotification|/api/ScheduledAdminNotifications/toggleEnabled|POST|New-DattoEDRScheduledAdminNotificationsToggleEnabled||Yes|Write|
|ScheduledAdminNotification|/api/ScheduledAdminNotifications/update|POST|New-DattoEDRScheduledAdminNotificationsUpdate||Yes|Write|
|ScheduledAdminNotification|/api/ScheduledAdminNotifications/upsertWithWhere|POST|New-DattoEDRScheduledAdminNotificationsUpsertWithWhere||Yes|Write|
|ScheduledAdminNotification|/api/ScheduledAdminNotifications/{id}/author|GET|Get-DattoEDRScheduledAdminNotificationsAuthor||Yes||
|ScheduledAdminNotification|/api/ScheduledAdminNotifications/{id}/editor|GET|Get-DattoEDRScheduledAdminNotificationsEditor||Yes||
|ScheduledAdminNotification|/api/ScheduledAdminNotifications/{id}/exists|GET|Get-DattoEDRScheduledAdminNotificationsExists||Yes||
|ScheduledAdminNotification|/api/ScheduledAdminNotifications/{id}/location|GET|Get-DattoEDRScheduledAdminNotificationsLocation||Yes||
|ScheduledAdminNotification|/api/ScheduledAdminNotifications/{id}/organization|GET|Get-DattoEDRScheduledAdminNotificationsOrganization||Yes||
|ScheduledAdminNotification|/api/ScheduledAdminNotifications/{id}/replace|POST|New-DattoEDRScheduledAdminNotificationsReplace||Yes|Write|
|ScheduledAdminNotification|/api/ScheduledAdminNotifications/{id}|GET|Get-DattoEDRScheduledAdminNotifications||Yes|Parameter set ById|
|ScheduledAdminNotification|/api/ScheduledAdminNotifications/{id}|PUT|Set-DattoEDRScheduledAdminNotificationsPut||Yes|Parameter set ById; Write|
|ScheduledAdminNotification|/api/ScheduledAdminNotifications/{id}|PATCH|Set-DattoEDRScheduledAdminNotificationsPatch||Yes|Parameter set ById; Write|
|ScheduledAdminNotification|/api/ScheduledAdminNotifications/{id}|DELETE|Remove-DattoEDRScheduledAdminNotifications||Yes|Parameter set ById; Write|
|ScheduledAdminNotification|/api/ScheduledAdminNotifications|GET|Get-DattoEDRScheduledAdminNotifications||Yes||
|ScheduledAdminNotification|/api/ScheduledAdminNotifications|POST|New-DattoEDRScheduledAdminNotifications||Yes|Write|
|ScheduledAdminNotification|/api/ScheduledAdminNotifications|PUT|Set-DattoEDRScheduledAdminNotificationsPut||Yes|Write|
|ScheduledAdminNotification|/api/ScheduledAdminNotifications|PATCH|Set-DattoEDRScheduledAdminNotificationsPatch||Yes|Write|
|ScheduledAdminNotification|/api/ScheduledAdminNotifications|DELETE|Remove-DattoEDRScheduledAdminNotifications||Yes|Write|
|ScheduledNotification|/api/ScheduledNotifications/change-stream|GET|Get-DattoEDRScheduledNotificationsChangeStream||Yes|Streaming endpoint|
|ScheduledNotification|/api/ScheduledNotifications/change-stream|POST|New-DattoEDRScheduledNotificationsChangeStream||Yes|Streaming endpoint; Write|
|ScheduledNotification|/api/ScheduledNotifications/count|GET|Get-DattoEDRScheduledNotificationsCount||Yes||
|ScheduledNotification|/api/ScheduledNotifications/csv|POST|New-DattoEDRScheduledNotificationsCsv||Yes|Write|
|ScheduledNotification|/api/ScheduledNotifications/findOne|GET|Get-DattoEDRScheduledNotificationsFindOne||Yes||
|ScheduledNotification|/api/ScheduledNotifications/replaceOrCreate|POST|New-DattoEDRScheduledNotificationsReplaceOrCreate||Yes|Write|
|ScheduledNotification|/api/ScheduledNotifications/update|POST|New-DattoEDRScheduledNotificationsUpdate||Yes|Write|
|ScheduledNotification|/api/ScheduledNotifications/upsertWithWhere|POST|New-DattoEDRScheduledNotificationsUpsertWithWhere||Yes|Write|
|ScheduledNotification|/api/ScheduledNotifications/{id}/exists|GET|Get-DattoEDRScheduledNotificationsExists||Yes||
|ScheduledNotification|/api/ScheduledNotifications/{id}/replace|POST|New-DattoEDRScheduledNotificationsReplace||Yes|Write|
|ScheduledNotification|/api/ScheduledNotifications/{id}/user|GET|Get-DattoEDRScheduledNotificationsUser||Yes||
|ScheduledNotification|/api/ScheduledNotifications/{id}|GET|Get-DattoEDRScheduledNotifications||Yes|Parameter set ById|
|ScheduledNotification|/api/ScheduledNotifications/{id}|PUT|Set-DattoEDRScheduledNotificationsPut||Yes|Parameter set ById; Write|
|ScheduledNotification|/api/ScheduledNotifications/{id}|PATCH|Set-DattoEDRScheduledNotificationsPatch||Yes|Parameter set ById; Write|
|ScheduledNotification|/api/ScheduledNotifications/{id}|DELETE|Remove-DattoEDRScheduledNotificationsById||Yes|Write|
|ScheduledNotification|/api/ScheduledNotifications|GET|Get-DattoEDRScheduledNotifications||Yes||
|ScheduledNotification|/api/ScheduledNotifications|POST|New-DattoEDRScheduledNotifications||Yes|Write|
|ScheduledNotification|/api/ScheduledNotifications|PUT|Set-DattoEDRScheduledNotificationsPut||Yes|Write|
|ScheduledNotification|/api/ScheduledNotifications|PATCH|Set-DattoEDRScheduledNotificationsPatch||Yes|Write|
|ScheduledReport|/api/ScheduledReports/change-stream|GET|Get-DattoEDRScheduledReportsChangeStream||Yes|Streaming endpoint|
|ScheduledReport|/api/ScheduledReports/change-stream|POST|New-DattoEDRScheduledReportsChangeStream||Yes|Streaming endpoint; Write|
|ScheduledReport|/api/ScheduledReports/count|GET|Get-DattoEDRScheduledReportsCount||Yes||
|ScheduledReport|/api/ScheduledReports/csv|POST|New-DattoEDRScheduledReportsCsv||Yes|Write|
|ScheduledReport|/api/ScheduledReports/findOne|GET|Get-DattoEDRScheduledReportsFindOne||Yes||
|ScheduledReport|/api/ScheduledReports/replaceOrCreate|POST|New-DattoEDRScheduledReportsReplaceOrCreate||Yes|Write|
|ScheduledReport|/api/ScheduledReports/update|POST|New-DattoEDRScheduledReportsUpdate||Yes|Write|
|ScheduledReport|/api/ScheduledReports/upsertWithWhere|POST|New-DattoEDRScheduledReportsUpsertWithWhere||Yes|Write|
|ScheduledReport|/api/ScheduledReports/{id}/exists|GET|Get-DattoEDRScheduledReportsExists||Yes||
|ScheduledReport|/api/ScheduledReports/{id}/replace|POST|New-DattoEDRScheduledReportsReplace||Yes|Write|
|ScheduledReport|/api/ScheduledReports/{id}|GET|Get-DattoEDRScheduledReports||Yes|Parameter set ById|
|ScheduledReport|/api/ScheduledReports/{id}|PUT|Set-DattoEDRScheduledReportsPut||Yes|Parameter set ById; Write|
|ScheduledReport|/api/ScheduledReports/{id}|PATCH|Set-DattoEDRScheduledReportsPatch||Yes|Parameter set ById; Write|
|ScheduledReport|/api/ScheduledReports/{id}|DELETE|Remove-DattoEDRScheduledReportsById||Yes|Write|
|ScheduledReport|/api/ScheduledReports|GET|Get-DattoEDRScheduledReports||Yes||
|ScheduledReport|/api/ScheduledReports|POST|New-DattoEDRScheduledReports||Yes|Write|
|ScheduledReport|/api/ScheduledReports|PUT|Set-DattoEDRScheduledReportsPut||Yes|Write|
|ScheduledReport|/api/ScheduledReports|PATCH|Set-DattoEDRScheduledReportsPatch||Yes|Write|
|SearchRequest|/api/SearchRequests/change-stream|GET|Get-DattoEDRSearchRequestsChangeStream||Yes|Streaming endpoint|
|SearchRequest|/api/SearchRequests/change-stream|POST|New-DattoEDRSearchRequestsChangeStream||Yes|Streaming endpoint; Write|
|SearchRequest|/api/SearchRequests/count|GET|Get-DattoEDRSearchRequestsCount||Yes||
|SearchRequest|/api/SearchRequests/csv|POST|New-DattoEDRSearchRequestsCsv||Yes|Write|
|SearchRequest|/api/SearchRequests/findOne|GET|Get-DattoEDRSearchRequestsFindOne||Yes||
|SearchRequest|/api/SearchRequests/replaceOrCreate|POST|New-DattoEDRSearchRequestsReplaceOrCreate||Yes|Write|
|SearchRequest|/api/SearchRequests/update|POST|New-DattoEDRSearchRequestsUpdate||Yes|Write|
|SearchRequest|/api/SearchRequests/upsertWithWhere|POST|New-DattoEDRSearchRequestsUpsertWithWhere||Yes|Write|
|SearchRequest|/api/SearchRequests/{id}/exists|GET|Get-DattoEDRSearchRequestsExists||Yes||
|SearchRequest|/api/SearchRequests/{id}/replace|POST|New-DattoEDRSearchRequestsReplace||Yes|Write|
|SearchRequest|/api/SearchRequests/{id}|GET|Get-DattoEDRSearchRequests||Yes|Parameter set ById|
|SearchRequest|/api/SearchRequests/{id}|PUT|Set-DattoEDRSearchRequestsPut||Yes|Parameter set ById; Write|
|SearchRequest|/api/SearchRequests/{id}|PATCH|Set-DattoEDRSearchRequestsPatch||Yes|Parameter set ById; Write|
|SearchRequest|/api/SearchRequests/{id}|DELETE|Remove-DattoEDRSearchRequestsById||Yes|Write|
|SearchRequest|/api/SearchRequests|GET|Get-DattoEDRSearchRequests||Yes||
|SearchRequest|/api/SearchRequests|POST|New-DattoEDRSearchRequests||Yes|Write|
|SearchRequest|/api/SearchRequests|PUT|Set-DattoEDRSearchRequestsPut||Yes|Write|
|SearchRequest|/api/SearchRequests|PATCH|Set-DattoEDRSearchRequestsPatch||Yes|Write|
|SearchResult|/api/SearchResults/change-stream|GET|Get-DattoEDRSearchResultsChangeStream||Yes|Streaming endpoint|
|SearchResult|/api/SearchResults/change-stream|POST|New-DattoEDRSearchResultsChangeStream||Yes|Streaming endpoint; Write|
|SearchResult|/api/SearchResults/count|GET|Get-DattoEDRSearchResultsCount||Yes||
|SearchResult|/api/SearchResults/csv|POST|New-DattoEDRSearchResultsCsv||Yes|Write|
|SearchResult|/api/SearchResults/exportReport|POST|New-DattoEDRSearchResultsExportReport||Yes|Write|
|SearchResult|/api/SearchResults/findOne|GET|Get-DattoEDRSearchResultsFindOne||Yes||
|SearchResult|/api/SearchResults/replaceOrCreate|POST|New-DattoEDRSearchResultsReplaceOrCreate||Yes|Write|
|SearchResult|/api/SearchResults/results|GET|Get-DattoEDRSearchResultsResults||Yes||
|SearchResult|/api/SearchResults/update|POST|New-DattoEDRSearchResultsUpdate||Yes|Write|
|SearchResult|/api/SearchResults/upsertWithWhere|POST|New-DattoEDRSearchResultsUpsertWithWhere||Yes|Write|
|SearchResult|/api/SearchResults/{id}/exists|GET|Get-DattoEDRSearchResultsExists||Yes||
|SearchResult|/api/SearchResults/{id}/replace|POST|New-DattoEDRSearchResultsReplace||Yes|Write|
|SearchResult|/api/SearchResults/{id}|GET|Get-DattoEDRSearchResults||Yes|Parameter set ById|
|SearchResult|/api/SearchResults/{id}|PUT|Set-DattoEDRSearchResultsPut||Yes|Parameter set ById; Write|
|SearchResult|/api/SearchResults/{id}|PATCH|Set-DattoEDRSearchResultsPatch||Yes|Parameter set ById; Write|
|SearchResult|/api/SearchResults/{id}|DELETE|Remove-DattoEDRSearchResultsById||Yes|Write|
|SearchResult|/api/SearchResults|GET|Get-DattoEDRSearchResults||Yes||
|SearchResult|/api/SearchResults|POST|New-DattoEDRSearchResults||Yes|Write|
|SearchResult|/api/SearchResults|PUT|Set-DattoEDRSearchResultsPut||Yes|Write|
|SearchResult|/api/SearchResults|PATCH|Set-DattoEDRSearchResultsPatch||Yes|Write|
|Settings|/api/Settings/change-stream|GET|Get-DattoEDRSettingsChangeStream||Yes|Streaming endpoint|
|Settings|/api/Settings/change-stream|POST|New-DattoEDRSettingsChangeStream||Yes|Streaming endpoint; Write|
|Settings|/api/Settings/count|GET|Get-DattoEDRSettingsCount||Yes||
|Settings|/api/Settings/csv|POST|New-DattoEDRSettingsCsv||Yes|Write|
|Settings|/api/Settings/findOne|GET|Get-DattoEDRSettingsFindOne||Yes||
|Settings|/api/Settings/getApiTokenExpiredEnabledSetting|GET|Get-DattoEDRSettingsApiTokenExpiredEnabledSetting||Yes||
|Settings|/api/Settings/getAutomaticFileAnalysisSettings|GET|Get-DattoEDRSettingsAutomaticFileAnalysisSettings||Yes||
|Settings|/api/Settings/getAvFileSubmissionEnabledSetting|GET|Get-DattoEDRSettingsAvFileSubmissionEnabledSetting||Yes||
|Settings|/api/Settings/getDashboardLastUpdated|GET|Get-DattoEDRSettingsDashboardLastUpdated||Yes||
|Settings|/api/Settings/getDashboardMinRefreshInterval|GET|Get-DattoEDRSettingsDashboardMinRefreshInterval||Yes||
|Settings|/api/Settings/getDashboardUpdateStatus|GET|Get-DattoEDRSettingsDashboardUpdateStatus||Yes||
|Settings|/api/Settings/getDesktopUiSettings|GET|Get-DattoEDRSettingsDesktopUiSettings||Yes||
|Settings|/api/Settings/getDeviceDisabledSetting|GET|Get-DattoEDRSettingsDeviceDisabledSetting||Yes||
|Settings|/api/Settings/getDeviceIsolatedEnabledSetting|GET|Get-DattoEDRSettingsDeviceIsolatedEnabledSetting||Yes||
|Settings|/api/Settings/getDeviceOfflineEnabledSetting|GET|Get-DattoEDRSettingsDeviceOfflineEnabledSetting||Yes||
|Settings|/api/Settings/getEnforceK1Sso|GET|Get-DattoEDRSettingsEnforceK1Sso||Yes||
|Settings|/api/Settings/getRemoveInactiveAgents|GET|Get-DattoEDRSettingsRemoveInactiveAgents||Yes||
|Settings|/api/Settings/getRestrictNonUsPersonnel|GET|Get-DattoEDRSettingsRestrictNonUsPersonnel||Yes||
|Settings|/api/Settings/getRulePublishDate|GET|Get-DattoEDRSettingsRulePublishDate||Yes||
|Settings|/api/Settings/getSuppressionRulePublishDate|GET|Get-DattoEDRSettingsSuppressionRulePublishDate||Yes||
|Settings|/api/Settings/getSystemNotificationSettings|GET|Get-DattoEDRSettingsSystemNotificationSettings||Yes||
|Settings|/api/Settings/getUninstallProtectionSettings|GET|Get-DattoEDRSettingsUninstallProtectionSettings||Yes||
|Settings|/api/Settings/getverboseLoggingEnabled|GET|Get-DattoEDRSettingsGetverboseLoggingEnabled||Yes||
|Settings|/api/Settings/replaceOrCreate|POST|New-DattoEDRSettingsReplaceOrCreate||Yes|Write|
|Settings|/api/Settings/setApiTokenExpiredEnabledSetting|POST|New-DattoEDRSettingsSetApiTokenExpiredEnabledSetting||Yes|Write|
|Settings|/api/Settings/setAvFileSubmissionEnabledSetting|POST|New-DattoEDRSettingsSetAvFileSubmissionEnabledSetting||Yes|Write|
|Settings|/api/Settings/setDashboardUpdateStatus|POST|New-DattoEDRSettingsSetDashboardUpdateStatus||Yes|Write|
|Settings|/api/Settings/setDeviceDisabledSetting|POST|New-DattoEDRSettingsSetDeviceDisabledSetting||Yes|Write|
|Settings|/api/Settings/setDeviceIsolatedEnabledSetting|POST|New-DattoEDRSettingsSetDeviceIsolatedEnabledSetting||Yes|Write|
|Settings|/api/Settings/setDeviceOfflineEnabledSetting|POST|New-DattoEDRSettingsSetDeviceOfflineEnabledSetting||Yes|Write|
|Settings|/api/Settings/setEnforceK1Sso|POST|New-DattoEDRSettingsSetEnforceK1Sso||Yes|Write|
|Settings|/api/Settings/updateAutomaticFileAnalysis|POST|New-DattoEDRSettingsUpdateAutomaticFileAnalysis||Yes|Write|
|Settings|/api/Settings/updateDesktopUiSettings|POST|New-DattoEDRSettingsUpdateDesktopUiSettings||Yes|Write|
|Settings|/api/Settings/updateRemoveInactiveAgents|POST|New-DattoEDRSettingsUpdateRemoveInactiveAgents||Yes|Write|
|Settings|/api/Settings/updateRestrictNonUsPersonnel|POST|New-DattoEDRSettingsUpdateRestrictNonUsPersonnel||Yes|Write|
|Settings|/api/Settings/updateUninstallProtection|POST|New-DattoEDRSettingsUpdateUninstallProtection||Yes|Write|
|Settings|/api/Settings/update|POST|New-DattoEDRSettingsUpdate||Yes|Write|
|Settings|/api/Settings/upsertWithWhere|POST|New-DattoEDRSettingsUpsertWithWhere||Yes|Write|
|Settings|/api/Settings/{id}/exists|GET|Get-DattoEDRSettingsExists||Yes||
|Settings|/api/Settings/{id}/replace|POST|New-DattoEDRSettingsReplace||Yes|Write|
|Settings|/api/Settings/{id}|GET|Get-DattoEDRSettings||Yes|Parameter set ById|
|Settings|/api/Settings/{id}|PUT|Set-DattoEDRSettingsPut||Yes|Parameter set ById; Write|
|Settings|/api/Settings/{id}|PATCH|Set-DattoEDRSettingsPatch||Yes|Parameter set ById; Write|
|Settings|/api/Settings/{id}|DELETE|Remove-DattoEDRSettingsById||Yes|Write|
|Settings|/api/Settings|GET|Get-DattoEDRSettings||Yes||
|Settings|/api/Settings|POST|New-DattoEDRSettings||Yes|Write|
|Settings|/api/Settings|PUT|Set-DattoEDRSettingsPut||Yes|Write|
|Settings|/api/Settings|PATCH|Set-DattoEDRSettingsPatch||Yes|Write|
|SuppressionRulePublishHistory|/api/SuppressionRulePublishHistory/change-stream|GET|Get-DattoEDRSuppressionRulePublishHistoryChangeStream||Yes|Streaming endpoint|
|SuppressionRulePublishHistory|/api/SuppressionRulePublishHistory/change-stream|POST|New-DattoEDRSuppressionRulePublishHistoryChangeStream||Yes|Streaming endpoint; Write|
|SuppressionRulePublishHistory|/api/SuppressionRulePublishHistory/count|GET|Get-DattoEDRSuppressionRulePublishHistoryCount||Yes||
|SuppressionRulePublishHistory|/api/SuppressionRulePublishHistory/csv|POST|New-DattoEDRSuppressionRulePublishHistoryCsv||Yes|Write|
|SuppressionRulePublishHistory|/api/SuppressionRulePublishHistory/findOne|GET|Get-DattoEDRSuppressionRulePublishHistoryFindOne||Yes||
|SuppressionRulePublishHistory|/api/SuppressionRulePublishHistory/replaceOrCreate|POST|New-DattoEDRSuppressionRulePublishHistoryReplaceOrCreate||Yes|Write|
|SuppressionRulePublishHistory|/api/SuppressionRulePublishHistory/update|POST|New-DattoEDRSuppressionRulePublishHistoryUpdate||Yes|Write|
|SuppressionRulePublishHistory|/api/SuppressionRulePublishHistory/upsertWithWhere|POST|New-DattoEDRSuppressionRulePublishHistoryUpsertWithWhere||Yes|Write|
|SuppressionRulePublishHistory|/api/SuppressionRulePublishHistory/{id}/author|GET|Get-DattoEDRSuppressionRulePublishHistoryAuthor||Yes||
|SuppressionRulePublishHistory|/api/SuppressionRulePublishHistory/{id}/exists|GET|Get-DattoEDRSuppressionRulePublishHistoryExists||Yes||
|SuppressionRulePublishHistory|/api/SuppressionRulePublishHistory/{id}/getManifest|GET|Get-DattoEDRSuppressionRulePublishHistoryManifest||Yes||
|SuppressionRulePublishHistory|/api/SuppressionRulePublishHistory/{id}/replace|POST|New-DattoEDRSuppressionRulePublishHistoryReplace||Yes|Write|
|SuppressionRulePublishHistory|/api/SuppressionRulePublishHistory/{id}|GET|Get-DattoEDRSuppressionRulePublishHistory||Yes|Parameter set ById|
|SuppressionRulePublishHistory|/api/SuppressionRulePublishHistory/{id}|PUT|Set-DattoEDRSuppressionRulePublishHistoryPut||Yes|Parameter set ById; Write|
|SuppressionRulePublishHistory|/api/SuppressionRulePublishHistory/{id}|PATCH|Set-DattoEDRSuppressionRulePublishHistoryPatch||Yes|Parameter set ById; Write|
|SuppressionRulePublishHistory|/api/SuppressionRulePublishHistory/{id}|DELETE|Remove-DattoEDRSuppressionRulePublishHistoryById||Yes|Write|
|SuppressionRulePublishHistory|/api/SuppressionRulePublishHistory|GET|Get-DattoEDRSuppressionRulePublishHistory||Yes||
|SuppressionRulePublishHistory|/api/SuppressionRulePublishHistory|POST|New-DattoEDRSuppressionRulePublishHistory||Yes|Write|
|SuppressionRulePublishHistory|/api/SuppressionRulePublishHistory|PUT|Set-DattoEDRSuppressionRulePublishHistoryPut||Yes|Write|
|SuppressionRulePublishHistory|/api/SuppressionRulePublishHistory|PATCH|Set-DattoEDRSuppressionRulePublishHistoryPatch||Yes|Write|
|SuppressionRuleVersion|/api/SuppressionRuleVersions/count|GET|Get-DattoEDRSuppressionRuleVersionsCount||Yes||
|SuppressionRuleVersion|/api/SuppressionRuleVersions/csv|POST|New-DattoEDRSuppressionRuleVersionsCsv||Yes|Write|
|SuppressionRuleVersion|/api/SuppressionRuleVersions/{id}/author|GET|Get-DattoEDRSuppressionRuleVersionsAuthor||Yes||
|SuppressionRuleVersion|/api/SuppressionRuleVersions/{id}/detail|POST|New-DattoEDRSuppressionRuleVersionsDetail||Yes|Write|
|SuppressionRuleVersion|/api/SuppressionRuleVersions/{id}/exists|GET|Get-DattoEDRSuppressionRuleVersionsExists||Yes||
|SuppressionRuleVersion|/api/SuppressionRuleVersions/{id}/suppression_rule|GET|Get-DattoEDRSuppressionRuleVersionsSuppressionRule||Yes||
|SuppressionRuleVersion|/api/SuppressionRuleVersions/{id}|DELETE|Remove-DattoEDRSuppressionRuleVersionsById||Yes|Write|
|SuppressionRuleVersion|/api/SuppressionRuleVersions|POST|New-DattoEDRSuppressionRuleVersions||Yes|Write|
|SuppressionRule|/api/SuppressionRules/count|GET|Get-DattoEDRSuppressionRulesCount||Yes||
|SuppressionRule|/api/SuppressionRules/csv|POST|New-DattoEDRSuppressionRulesCsv||Yes|Write|
|SuppressionRule|/api/SuppressionRules/publish|POST|New-DattoEDRSuppressionRulesPublish||Yes|Write|
|SuppressionRule|/api/SuppressionRules/toggleEnabled|POST|New-DattoEDRSuppressionRulesToggleEnabled||Yes|Write|
|SuppressionRule|/api/SuppressionRules/{id}/author|GET|Get-DattoEDRSuppressionRulesAuthor||Yes||
|SuppressionRule|/api/SuppressionRules/{id}/editor|GET|Get-DattoEDRSuppressionRulesEditor||Yes||
|SuppressionRule|/api/SuppressionRules/{id}/exists|GET|Get-DattoEDRSuppressionRulesExists||Yes||
|SuppressionRule|/api/SuppressionRules/{id}/latestVersion|POST|New-DattoEDRSuppressionRulesLatestVersion||Yes|Write|
|SuppressionRule|/api/SuppressionRules/{id}/location|GET|Get-DattoEDRSuppressionRulesLocation||Yes||
|SuppressionRule|/api/SuppressionRules/{id}/organization|GET|Get-DattoEDRSuppressionRulesOrganization||Yes||
|SuppressionRule|/api/SuppressionRules/{id}/versions/count|GET|Get-DattoEDRSuppressionRulesVersionsCount||Yes||
|SuppressionRule|/api/SuppressionRules/{id}/versions/{fk}|GET|Get-DattoEDRSuppressionRulesVersions||Yes|Parameter set ById|
|SuppressionRule|/api/SuppressionRules/{id}/versions/{fk}|PUT|Set-DattoEDRSuppressionRulesVersionsById||Yes|Write|
|SuppressionRule|/api/SuppressionRules/{id}/versions/{fk}|DELETE|Remove-DattoEDRSuppressionRulesVersionsById||Yes|Write|
|SuppressionRule|/api/SuppressionRules/{id}/versions|GET|Get-DattoEDRSuppressionRulesVersions||Yes||
|SuppressionRule|/api/SuppressionRules/{id}/versions|POST|New-DattoEDRSuppressionRulesVersions||Yes|Write|
|SuppressionRule|/api/SuppressionRules/{id}/versions|DELETE|Remove-DattoEDRSuppressionRulesVersions||Yes|Write|
|SuppressionRule|/api/SuppressionRules/{id}|GET|Get-DattoEDRSuppressionRules||Yes|Parameter set ById|
|SuppressionRule|/api/SuppressionRules/{id}|DELETE|Remove-DattoEDRSuppressionRulesById||Yes|Write|
|SuppressionRule|/api/SuppressionRules|GET|Get-DattoEDRSuppressionRules||Yes||
|SuppressionRule|/api/SuppressionRules|POST|New-DattoEDRSuppressionRules||Yes|Write|
|SystemNotification|/api/SystemNotifications/archive|POST|New-DattoEDRSystemNotificationsArchive||Yes|Write|
|SystemNotification|/api/SystemNotifications/count|GET|Get-DattoEDRSystemNotificationsCount||Yes||
|SystemNotification|/api/SystemNotifications/csv|POST|New-DattoEDRSystemNotificationsCsv||Yes|Write|
|SystemNotification|/api/SystemNotifications/findOne|GET|Get-DattoEDRSystemNotificationsFindOne||Yes||
|SystemNotification|/api/SystemNotifications/unarchive|POST|New-DattoEDRSystemNotificationsUnarchive||Yes|Write|
|SystemNotification|/api/SystemNotifications/{id}/exists|GET|Get-DattoEDRSystemNotificationsExists||Yes||
|SystemNotification|/api/SystemNotifications/{id}|GET|Get-DattoEDRSystemNotifications||Yes|Parameter set ById|
|SystemNotification|/api/SystemNotifications|GET|Get-DattoEDRSystemNotifications||Yes||
|TableView|/api/TableView/change-stream|GET|Get-DattoEDRTableViewChangeStream||Yes|Streaming endpoint|
|TableView|/api/TableView/change-stream|POST|New-DattoEDRTableViewChangeStream||Yes|Streaming endpoint; Write|
|TableView|/api/TableView/count|GET|Get-DattoEDRTableViewCount||Yes||
|TableView|/api/TableView/findOne|GET|Get-DattoEDRTableViewFindOne||Yes||
|TableView|/api/TableView/replaceOrCreate|POST|New-DattoEDRTableViewReplaceOrCreate||Yes|Write|
|TableView|/api/TableView/update|POST|New-DattoEDRTableViewUpdate||Yes|Write|
|TableView|/api/TableView/upsertWithWhere|POST|New-DattoEDRTableViewUpsertWithWhere||Yes|Write|
|TableView|/api/TableView/{id}/exists|GET|Get-DattoEDRTableViewExists||Yes||
|TableView|/api/TableView/{id}/replace|POST|New-DattoEDRTableViewReplace||Yes|Write|
|TableView|/api/TableView/{id}|GET|Get-DattoEDRTableView||Yes|Parameter set ById|
|TableView|/api/TableView/{id}|PUT|Set-DattoEDRTableViewPut||Yes|Parameter set ById; Write|
|TableView|/api/TableView/{id}|PATCH|Set-DattoEDRTableViewPatch||Yes|Parameter set ById; Write|
|TableView|/api/TableView/{id}|DELETE|Remove-DattoEDRTableViewById||Yes|Write|
|TableView|/api/TableView|GET|Get-DattoEDRTableView||Yes||
|TableView|/api/TableView|POST|New-DattoEDRTableView||Yes|Write|
|TableView|/api/TableView|PUT|Set-DattoEDRTableViewPut||Yes|Write|
|TableView|/api/TableView|PATCH|Set-DattoEDRTableViewPatch||Yes|Write|
|Target|/api/Targets/change-stream|GET|Get-DattoEDRTargetsChangeStream||Yes|Streaming endpoint|
|Target|/api/Targets/change-stream|POST|New-DattoEDRTargetsChangeStream||Yes|Streaming endpoint; Write|
|Target|/api/Targets/count|GET|Get-DattoEDRTargetsCount||Yes||
|Target|/api/Targets/csv|POST|New-DattoEDRTargetsCsv||Yes|Write|
|Target|/api/Targets/findOne|GET|Get-DattoEDRTargetsFindOne||Yes||
|Target|/api/Targets/replaceOrCreate|POST|New-DattoEDRTargetsReplaceOrCreate||Yes|Write|
|Target|/api/Targets/update|POST|New-DattoEDRTargetsUpdate||Yes|Write|
|Target|/api/Targets/upsertWithWhere|POST|New-DattoEDRTargetsUpsertWithWhere||Yes|Write|
|Target|/api/Targets/{id}/agents/count|GET|Get-DattoEDRTargetsAgentsCount||Yes||
|Target|/api/Targets/{id}/agents/{fk}|GET|Get-DattoEDRTargetsAgents||Yes|Parameter set ById|
|Target|/api/Targets/{id}/agents/{fk}|PUT|Set-DattoEDRTargetsAgentsById||Yes|Write|
|Target|/api/Targets/{id}/agents/{fk}|DELETE|Remove-DattoEDRTargetsAgentsById||Yes|Write|
|Target|/api/Targets/{id}/agents|GET|Get-DattoEDRTargetsAgents||Yes||
|Target|/api/Targets/{id}/agents|POST|New-DattoEDRTargetsAgents||Yes|Write|
|Target|/api/Targets/{id}/agents|DELETE|Remove-DattoEDRTargetsAgents||Yes|Write|
|Target|/api/Targets/{id}/exists|GET|Get-DattoEDRTargetsExists||Yes||
|Target|/api/Targets/{id}/organization|GET|Get-DattoEDRTargetsOrganization||Yes||
|Target|/api/Targets/{id}/replace|POST|New-DattoEDRTargetsReplace||Yes|Write|
|Target|/api/Targets/{id}|GET|Get-DattoEDRTargets||Yes|Parameter set ById|
|Target|/api/Targets/{id}|PUT|Set-DattoEDRTargetsPut||Yes|Parameter set ById; Write|
|Target|/api/Targets/{id}|PATCH|Set-DattoEDRTargetsPatch||Yes|Parameter set ById; Write|
|Target|/api/Targets/{id}|DELETE|Remove-DattoEDRTargets||Yes|Parameter set ById; Write|
|TargetArchive|/api/TargetsArchive/change-stream|GET|Get-DattoEDRTargetsArchiveChangeStream||Yes|Streaming endpoint|
|TargetArchive|/api/TargetsArchive/change-stream|POST|New-DattoEDRTargetsArchiveChangeStream||Yes|Streaming endpoint; Write|
|TargetArchive|/api/TargetsArchive/count|GET|Get-DattoEDRTargetsArchiveCount||Yes||
|TargetArchive|/api/TargetsArchive/csv|POST|New-DattoEDRTargetsArchiveCsv||Yes|Write|
|TargetArchive|/api/TargetsArchive/findOne|GET|Get-DattoEDRTargetsArchiveFindOne||Yes||
|TargetArchive|/api/TargetsArchive/replaceOrCreate|POST|New-DattoEDRTargetsArchiveReplaceOrCreate||Yes|Write|
|TargetArchive|/api/TargetsArchive/update|POST|New-DattoEDRTargetsArchiveUpdate||Yes|Write|
|TargetArchive|/api/TargetsArchive/upsertWithWhere|POST|New-DattoEDRTargetsArchiveUpsertWithWhere||Yes|Write|
|TargetArchive|/api/TargetsArchive/{id}/agents/count|GET|Get-DattoEDRTargetsArchiveAgentsCount||Yes||
|TargetArchive|/api/TargetsArchive/{id}/agents/{fk}|GET|Get-DattoEDRTargetsArchiveAgents||Yes|Parameter set ById|
|TargetArchive|/api/TargetsArchive/{id}/agents/{fk}|PUT|Set-DattoEDRTargetsArchiveAgentsById||Yes|Write|
|TargetArchive|/api/TargetsArchive/{id}/agents/{fk}|DELETE|Remove-DattoEDRTargetsArchiveAgentsById||Yes|Write|
|TargetArchive|/api/TargetsArchive/{id}/agents|GET|Get-DattoEDRTargetsArchiveAgents||Yes||
|TargetArchive|/api/TargetsArchive/{id}/agents|POST|New-DattoEDRTargetsArchiveAgents||Yes|Write|
|TargetArchive|/api/TargetsArchive/{id}/agents|DELETE|Remove-DattoEDRTargetsArchiveAgents||Yes|Write|
|TargetArchive|/api/TargetsArchive/{id}/exists|GET|Get-DattoEDRTargetsArchiveExists||Yes||
|TargetArchive|/api/TargetsArchive/{id}/organization|GET|Get-DattoEDRTargetsArchiveOrganization||Yes||
|TargetArchive|/api/TargetsArchive/{id}/replace|POST|New-DattoEDRTargetsArchiveReplace||Yes|Write|
|TargetArchive|/api/TargetsArchive/{id}|GET|Get-DattoEDRTargetsArchive||Yes|Parameter set ById|
|TargetArchive|/api/TargetsArchive/{id}|PUT|Set-DattoEDRTargetsArchivePut||Yes|Parameter set ById; Write|
|TargetArchive|/api/TargetsArchive/{id}|PATCH|Set-DattoEDRTargetsArchivePatch||Yes|Parameter set ById; Write|
|TargetArchive|/api/TargetsArchive/{id}|DELETE|Remove-DattoEDRTargetsArchive||Yes|Parameter set ById; Write|
|TargetArchive|/api/TargetsArchive|GET|Get-DattoEDRTargetsArchive||Yes||
|TargetArchive|/api/TargetsArchive|POST|New-DattoEDRTargetsArchive||Yes|Write|
|TargetArchive|/api/TargetsArchive|PUT|Set-DattoEDRTargetsArchivePut||Yes|Write|
|TargetArchive|/api/TargetsArchive|PATCH|Set-DattoEDRTargetsArchivePatch||Yes|Write|
|TargetArchive|/api/TargetsArchive|DELETE|Remove-DattoEDRTargetsArchive||Yes|Write|
|Target|/api/Targets|GET|Get-DattoEDRTargets||Yes||
|Target|/api/Targets|POST|New-DattoEDRTargets||Yes|Write|
|Target|/api/Targets|PUT|Set-DattoEDRTargetsPut||Yes|Write|
|Target|/api/Targets|PATCH|Set-DattoEDRTargetsPatch||Yes|Write|
|Target|/api/Targets|DELETE|Remove-DattoEDRTargets||Yes|Write|
|TenantInfo|/api/TenantInfo/change-stream|GET|Get-DattoEDRTenantInfoChangeStream||Yes|Streaming endpoint|
|TenantInfo|/api/TenantInfo/change-stream|POST|New-DattoEDRTenantInfoChangeStream||Yes|Streaming endpoint; Write|
|TenantInfo|/api/TenantInfo/count|GET|Get-DattoEDRTenantInfoCount||Yes||
|TenantInfo|/api/TenantInfo/csv|POST|New-DattoEDRTenantInfoCsv||Yes|Write|
|TenantInfo|/api/TenantInfo/deleteLogo|POST|New-DattoEDRTenantInfoDeleteLogo||Yes|Write|
|TenantInfo|/api/TenantInfo/findOne|GET|Get-DattoEDRTenantInfoFindOne||Yes||
|TenantInfo|/api/TenantInfo/getClientLogoDownloadUrl|GET|Get-DattoEDRTenantInfoClientLogoDownloadUrl||Yes|Returns sensitive data|
|TenantInfo|/api/TenantInfo/logoUpload|POST|New-DattoEDRTenantInfoLogoUpload||Yes|Write|
|TenantInfo|/api/TenantInfo/replaceOrCreate|POST|New-DattoEDRTenantInfoReplaceOrCreate||Yes|Write|
|TenantInfo|/api/TenantInfo/update|POST|New-DattoEDRTenantInfoUpdate||Yes|Write|
|TenantInfo|/api/TenantInfo/upsertWithWhere|POST|New-DattoEDRTenantInfoUpsertWithWhere||Yes|Write|
|TenantInfo|/api/TenantInfo/{id}/exists|GET|Get-DattoEDRTenantInfoExists||Yes||
|TenantInfo|/api/TenantInfo/{id}/replace|POST|New-DattoEDRTenantInfoReplace||Yes|Write|
|TenantInfo|/api/TenantInfo/{id}|GET|Get-DattoEDRTenantInfo||Yes|Parameter set ById|
|TenantInfo|/api/TenantInfo/{id}|PUT|Set-DattoEDRTenantInfoPut||Yes|Parameter set ById; Write|
|TenantInfo|/api/TenantInfo/{id}|PATCH|Set-DattoEDRTenantInfoPatch||Yes|Parameter set ById; Write|
|TenantInfo|/api/TenantInfo/{id}|DELETE|Remove-DattoEDRTenantInfoById||Yes|Write|
|TenantInfo|/api/TenantInfo|GET|Get-DattoEDRTenantInfo||Yes||
|TenantInfo|/api/TenantInfo|POST|New-DattoEDRTenantInfo||Yes|Write|
|TenantInfo|/api/TenantInfo|PUT|Set-DattoEDRTenantInfoPut||Yes|Write|
|TenantInfo|/api/TenantInfo|PATCH|Set-DattoEDRTenantInfoPatch||Yes|Write|
|UninstallTokensTracking|/api/UninstallTokensTrackings/change-stream|GET|Get-DattoEDRUninstallTokensTrackingsChangeStream||Yes|Returns sensitive data; Streaming endpoint|
|UninstallTokensTracking|/api/UninstallTokensTrackings/change-stream|POST|New-DattoEDRUninstallTokensTrackingsChangeStream||Yes|Returns sensitive data; Streaming endpoint; Write|
|UninstallTokensTracking|/api/UninstallTokensTrackings/count|GET|Get-DattoEDRUninstallTokensTrackingsCount||Yes|Returns sensitive data|
|UninstallTokensTracking|/api/UninstallTokensTrackings/csv|POST|New-DattoEDRUninstallTokensTrackingsCsv||Yes|Returns sensitive data; Write|
|UninstallTokensTracking|/api/UninstallTokensTrackings/findOne|GET|Get-DattoEDRUninstallTokensTrackingsFindOne||Yes|Returns sensitive data|
|UninstallTokensTracking|/api/UninstallTokensTrackings/generateUninstallToken|POST|New-DattoEDRUninstallTokensTrackingsGenerateUninstallToken||Yes|Returns sensitive data; Write|
|UninstallTokensTracking|/api/UninstallTokensTrackings/replaceOrCreate|POST|New-DattoEDRUninstallTokensTrackingsReplaceOrCreate||Yes|Returns sensitive data; Write|
|UninstallTokensTracking|/api/UninstallTokensTrackings/updateUninstallProtection|POST|New-DattoEDRUninstallTokensTrackingsUpdateUninstallProtection||Yes|Returns sensitive data; Write|
|UninstallTokensTracking|/api/UninstallTokensTrackings/update|POST|New-DattoEDRUninstallTokensTrackingsUpdate||Yes|Returns sensitive data; Write|
|UninstallTokensTracking|/api/UninstallTokensTrackings/upsertWithWhere|POST|New-DattoEDRUninstallTokensTrackingsUpsertWithWhere||Yes|Returns sensitive data; Write|
|UninstallTokensTracking|/api/UninstallTokensTrackings/{id}/exists|GET|Get-DattoEDRUninstallTokensTrackingsExists||Yes|Returns sensitive data|
|UninstallTokensTracking|/api/UninstallTokensTrackings/{id}/replace|POST|New-DattoEDRUninstallTokensTrackingsReplace||Yes|Returns sensitive data; Write|
|UninstallTokensTracking|/api/UninstallTokensTrackings/{id}|GET|Get-DattoEDRUninstallTokensTrackings||Yes|Returns sensitive data; Parameter set ById|
|UninstallTokensTracking|/api/UninstallTokensTrackings/{id}|PUT|Set-DattoEDRUninstallTokensTrackingsPut||Yes|Returns sensitive data; Parameter set ById; Write|
|UninstallTokensTracking|/api/UninstallTokensTrackings/{id}|PATCH|Set-DattoEDRUninstallTokensTrackingsPatch||Yes|Returns sensitive data; Parameter set ById; Write|
|UninstallTokensTracking|/api/UninstallTokensTrackings/{id}|DELETE|Remove-DattoEDRUninstallTokensTrackingsById||Yes|Returns sensitive data; Write|
|UninstallTokensTracking|/api/UninstallTokensTrackings|GET|Get-DattoEDRUninstallTokensTrackings||Yes|Returns sensitive data|
|UninstallTokensTracking|/api/UninstallTokensTrackings|POST|New-DattoEDRUninstallTokensTrackings||Yes|Returns sensitive data; Write|
|UninstallTokensTracking|/api/UninstallTokensTrackings|PUT|Set-DattoEDRUninstallTokensTrackingsPut||Yes|Returns sensitive data; Write|
|UninstallTokensTracking|/api/UninstallTokensTrackings|PATCH|Set-DattoEDRUninstallTokensTrackingsPatch||Yes|Returns sensitive data; Write|
|UserActionLogs|/api/UserActionLogs/change-stream|GET|Get-DattoEDRUserActionLogsChangeStream||Yes|Streaming endpoint|
|UserActionLogs|/api/UserActionLogs/change-stream|POST|New-DattoEDRUserActionLogsChangeStream||Yes|Streaming endpoint; Write|
|UserActionLogs|/api/UserActionLogs/count|GET|Get-DattoEDRUserActionLogsCount||Yes||
|UserActionLogs|/api/UserActionLogs/csv|POST|New-DattoEDRUserActionLogsCsv||Yes|Write|
|UserActionLogs|/api/UserActionLogs/findOne|GET|Get-DattoEDRUserActionLogsFindOne||Yes||
|UserActionLogs|/api/UserActionLogs/insertRecord|POST|New-DattoEDRUserActionLogsInsertRecord||Yes|Write|
|UserActionLogs|/api/UserActionLogs/replaceOrCreate|POST|New-DattoEDRUserActionLogsReplaceOrCreate||Yes|Write|
|UserActionLogs|/api/UserActionLogs/update|POST|New-DattoEDRUserActionLogsUpdate||Yes|Write|
|UserActionLogs|/api/UserActionLogs/upsertWithWhere|POST|New-DattoEDRUserActionLogsUpsertWithWhere||Yes|Write|
|UserActionLogs|/api/UserActionLogs/{id}/exists|GET|Get-DattoEDRUserActionLogsExists||Yes||
|UserActionLogs|/api/UserActionLogs/{id}/replace|POST|New-DattoEDRUserActionLogsReplace||Yes|Write|
|UserActionLogs|/api/UserActionLogs/{id}|GET|Get-DattoEDRUserActionLogs||Yes|Parameter set ById|
|UserActionLogs|/api/UserActionLogs/{id}|PUT|Set-DattoEDRUserActionLogsPut||Yes|Parameter set ById; Write|
|UserActionLogs|/api/UserActionLogs/{id}|PATCH|Set-DattoEDRUserActionLogsPatch||Yes|Parameter set ById; Write|
|UserActionLogs|/api/UserActionLogs/{id}|DELETE|Remove-DattoEDRUserActionLogsById||Yes|Write|
|UserActionLogs|/api/UserActionLogs|GET|Get-DattoEDRUserActionLogs||Yes||
|UserActionLogs|/api/UserActionLogs|POST|New-DattoEDRUserActionLogs||Yes|Write|
|UserActionLogs|/api/UserActionLogs|PUT|Set-DattoEDRUserActionLogsPut||Yes|Write|
|UserActionLogs|/api/UserActionLogs|PATCH|Set-DattoEDRUserActionLogsPatch||Yes|Write|
|UserActivity|/api/UserActivities/activity|GET|Get-DattoEDRUserActivitiesActivity||Yes||
|UserActivity|/api/UserActivities/change-stream|GET|Get-DattoEDRUserActivitiesChangeStream||Yes|Streaming endpoint|
|UserActivity|/api/UserActivities/change-stream|POST|New-DattoEDRUserActivitiesChangeStream||Yes|Streaming endpoint; Write|
|UserActivity|/api/UserActivities/count|GET|Get-DattoEDRUserActivitiesCount||Yes||
|UserActivity|/api/UserActivities/csv|POST|New-DattoEDRUserActivitiesCsv||Yes|Write|
|UserActivity|/api/UserActivities/findOne|GET|Get-DattoEDRUserActivitiesFindOne||Yes||
|UserActivity|/api/UserActivities/replaceOrCreate|POST|New-DattoEDRUserActivitiesReplaceOrCreate||Yes|Write|
|UserActivity|/api/UserActivities/update|POST|New-DattoEDRUserActivitiesUpdate||Yes|Write|
|UserActivity|/api/UserActivities/upsertWithWhere|POST|New-DattoEDRUserActivitiesUpsertWithWhere||Yes|Write|
|UserActivity|/api/UserActivities/{id}/exists|GET|Get-DattoEDRUserActivitiesExists||Yes||
|UserActivity|/api/UserActivities/{id}/replace|POST|New-DattoEDRUserActivitiesReplace||Yes|Write|
|UserActivity|/api/UserActivities/{id}/userIdentity|GET|Get-DattoEDRUserActivitiesUserIdentity||Yes||
|UserActivity|/api/UserActivities/{id}|GET|Get-DattoEDRUserActivities||Yes|Parameter set ById|
|UserActivity|/api/UserActivities/{id}|PUT|Set-DattoEDRUserActivitiesPut||Yes|Parameter set ById; Write|
|UserActivity|/api/UserActivities/{id}|PATCH|Set-DattoEDRUserActivitiesPatch||Yes|Parameter set ById; Write|
|UserActivity|/api/UserActivities/{id}|DELETE|Remove-DattoEDRUserActivitiesById||Yes|Write|
|UserActivity|/api/UserActivities|GET|Get-DattoEDRUserActivities||Yes||
|UserActivity|/api/UserActivities|POST|New-DattoEDRUserActivities||Yes|Write|
|UserActivity|/api/UserActivities|PUT|Set-DattoEDRUserActivitiesPut||Yes|Write|
|UserActivity|/api/UserActivities|PATCH|Set-DattoEDRUserActivitiesPatch||Yes|Write|
|UserCommentMetadata|/api/UserCommentMetadata/change-stream|GET|Get-DattoEDRUserCommentMetadataChangeStream||Yes|Streaming endpoint|
|UserCommentMetadata|/api/UserCommentMetadata/change-stream|POST|New-DattoEDRUserCommentMetadataChangeStream||Yes|Streaming endpoint; Write|
|UserCommentMetadata|/api/UserCommentMetadata/count|GET|Get-DattoEDRUserCommentMetadataCount||Yes||
|UserCommentMetadata|/api/UserCommentMetadata/csv|POST|New-DattoEDRUserCommentMetadataCsv||Yes|Write|
|UserCommentMetadata|/api/UserCommentMetadata/findOne|GET|Get-DattoEDRUserCommentMetadataFindOne||Yes||
|UserCommentMetadata|/api/UserCommentMetadata/replaceOrCreate|POST|New-DattoEDRUserCommentMetadataReplaceOrCreate||Yes|Write|
|UserCommentMetadata|/api/UserCommentMetadata/update|POST|New-DattoEDRUserCommentMetadataUpdate||Yes|Write|
|UserCommentMetadata|/api/UserCommentMetadata/upsertWithWhere|POST|New-DattoEDRUserCommentMetadataUpsertWithWhere||Yes|Write|
|UserCommentMetadata|/api/UserCommentMetadata/{id}/exists|GET|Get-DattoEDRUserCommentMetadataExists||Yes||
|UserCommentMetadata|/api/UserCommentMetadata/{id}/replace|POST|New-DattoEDRUserCommentMetadataReplace||Yes|Write|
|UserCommentMetadata|/api/UserCommentMetadata/{id}|GET|Get-DattoEDRUserCommentMetadata||Yes|Parameter set ById|
|UserCommentMetadata|/api/UserCommentMetadata/{id}|PUT|Set-DattoEDRUserCommentMetadataPut||Yes|Parameter set ById; Write|
|UserCommentMetadata|/api/UserCommentMetadata/{id}|PATCH|Set-DattoEDRUserCommentMetadataPatch||Yes|Parameter set ById; Write|
|UserCommentMetadata|/api/UserCommentMetadata/{id}|DELETE|Remove-DattoEDRUserCommentMetadataById||Yes|Write|
|UserCommentMetadata|/api/UserCommentMetadata|GET|Get-DattoEDRUserCommentMetadata||Yes||
|UserCommentMetadata|/api/UserCommentMetadata|POST|New-DattoEDRUserCommentMetadata||Yes|Write|
|UserCommentMetadata|/api/UserCommentMetadata|PUT|Set-DattoEDRUserCommentMetadataPut||Yes|Write|
|UserCommentMetadata|/api/UserCommentMetadata|PATCH|Set-DattoEDRUserCommentMetadataPatch||Yes|Write|
|UserComment|/api/UserComments/change-stream|GET|Get-DattoEDRUserCommentsChangeStream||Yes|Streaming endpoint|
|UserComment|/api/UserComments/change-stream|POST|New-DattoEDRUserCommentsChangeStream||Yes|Streaming endpoint; Write|
|UserComment|/api/UserComments/count|GET|Get-DattoEDRUserCommentsCount||Yes||
|UserComment|/api/UserComments/csv|POST|New-DattoEDRUserCommentsCsv||Yes|Write|
|UserComment|/api/UserComments/findOne|GET|Get-DattoEDRUserCommentsFindOne||Yes||
|UserComment|/api/UserComments/replaceOrCreate|POST|New-DattoEDRUserCommentsReplaceOrCreate||Yes|Write|
|UserComment|/api/UserComments/update|POST|New-DattoEDRUserCommentsUpdate||Yes|Write|
|UserComment|/api/UserComments/upsertWithWhere|POST|New-DattoEDRUserCommentsUpsertWithWhere||Yes|Write|
|UserComment|/api/UserComments/{id}/author|GET|Get-DattoEDRUserCommentsAuthor||Yes||
|UserComment|/api/UserComments/{id}/exists|GET|Get-DattoEDRUserCommentsExists||Yes||
|UserComment|/api/UserComments/{id}/replace|POST|New-DattoEDRUserCommentsReplace||Yes|Write|
|UserComment|/api/UserComments/{id}|GET|Get-DattoEDRUserComments||Yes|Parameter set ById|
|UserComment|/api/UserComments/{id}|PUT|Set-DattoEDRUserCommentsPut||Yes|Parameter set ById; Write|
|UserComment|/api/UserComments/{id}|PATCH|Set-DattoEDRUserCommentsPatch||Yes|Parameter set ById; Write|
|UserComment|/api/UserComments/{id}|DELETE|Remove-DattoEDRUserCommentsById||Yes|Write|
|UserComment|/api/UserComments|GET|Get-DattoEDRUserComments||Yes||
|UserComment|/api/UserComments|POST|New-DattoEDRUserComments||Yes|Write|
|UserComment|/api/UserComments|PUT|Set-DattoEDRUserCommentsPut||Yes|Write|
|UserComment|/api/UserComments|PATCH|Set-DattoEDRUserCommentsPatch||Yes|Write|
|UserTaskItemProgress|/api/UserTaskItemProgresses/change-stream|GET|Get-DattoEDRUserTaskItemProgressesChangeStream||Yes|Streaming endpoint|
|UserTaskItemProgress|/api/UserTaskItemProgresses/change-stream|POST|New-DattoEDRUserTaskItemProgressesChangeStream||Yes|Streaming endpoint; Write|
|UserTaskItemProgress|/api/UserTaskItemProgresses/count|GET|Get-DattoEDRUserTaskItemProgressesCount||Yes||
|UserTaskItemProgress|/api/UserTaskItemProgresses/csv|POST|New-DattoEDRUserTaskItemProgressesCsv||Yes|Write|
|UserTaskItemProgress|/api/UserTaskItemProgresses/findOne|GET|Get-DattoEDRUserTaskItemProgressesFindOne||Yes||
|UserTaskItemProgress|/api/UserTaskItemProgresses/replaceOrCreate|POST|New-DattoEDRUserTaskItemProgressesReplaceOrCreate||Yes|Write|
|UserTaskItemProgress|/api/UserTaskItemProgresses/update|POST|New-DattoEDRUserTaskItemProgressesUpdate||Yes|Write|
|UserTaskItemProgress|/api/UserTaskItemProgresses/upsertWithWhere|POST|New-DattoEDRUserTaskItemProgressesUpsertWithWhere||Yes|Write|
|UserTaskItemProgress|/api/UserTaskItemProgresses/{id}/exists|GET|Get-DattoEDRUserTaskItemProgressesExists||Yes||
|UserTaskItemProgress|/api/UserTaskItemProgresses/{id}/replace|POST|New-DattoEDRUserTaskItemProgressesReplace||Yes|Write|
|UserTaskItemProgress|/api/UserTaskItemProgresses/{id}|GET|Get-DattoEDRUserTaskItemProgresses||Yes|Parameter set ById|
|UserTaskItemProgress|/api/UserTaskItemProgresses/{id}|PUT|Set-DattoEDRUserTaskItemProgressesPut||Yes|Parameter set ById; Write|
|UserTaskItemProgress|/api/UserTaskItemProgresses/{id}|PATCH|Set-DattoEDRUserTaskItemProgressesPatch||Yes|Parameter set ById; Write|
|UserTaskItemProgress|/api/UserTaskItemProgresses/{id}|DELETE|Remove-DattoEDRUserTaskItemProgressesById||Yes|Write|
|UserTaskItemProgress|/api/UserTaskItemProgresses|GET|Get-DattoEDRUserTaskItemProgresses||Yes||
|UserTaskItemProgress|/api/UserTaskItemProgresses|POST|New-DattoEDRUserTaskItemProgresses||Yes|Write|
|UserTaskItemProgress|/api/UserTaskItemProgresses|PUT|Set-DattoEDRUserTaskItemProgressesPut||Yes|Write|
|UserTaskItemProgress|/api/UserTaskItemProgresses|PATCH|Set-DattoEDRUserTaskItemProgressesPatch||Yes|Write|
|UserTaskItem|/api/UserTaskItems/cancel|POST|New-DattoEDRUserTaskItemsCancel||Yes|Write|
|UserTaskItem|/api/UserTaskItems/change-stream|GET|Get-DattoEDRUserTaskItemsChangeStream||Yes|Streaming endpoint|
|UserTaskItem|/api/UserTaskItems/change-stream|POST|New-DattoEDRUserTaskItemsChangeStream||Yes|Streaming endpoint; Write|
|UserTaskItem|/api/UserTaskItems/count|GET|Get-DattoEDRUserTaskItemsCount||Yes||
|UserTaskItem|/api/UserTaskItems/csv|POST|New-DattoEDRUserTaskItemsCsv||Yes|Write|
|UserTaskItem|/api/UserTaskItems/findOne|GET|Get-DattoEDRUserTaskItemsFindOne||Yes||
|UserTaskItem|/api/UserTaskItems/replaceOrCreate|POST|New-DattoEDRUserTaskItemsReplaceOrCreate||Yes|Write|
|UserTaskItem|/api/UserTaskItems/update|POST|New-DattoEDRUserTaskItemsUpdate||Yes|Write|
|UserTaskItem|/api/UserTaskItems/upsertWithWhere|POST|New-DattoEDRUserTaskItemsUpsertWithWhere||Yes|Write|
|UserTaskItem|/api/UserTaskItems/{id}/cancel|POST|New-DattoEDRUserTaskItemsByIdCancel||Yes|Write|
|UserTaskItem|/api/UserTaskItems/{id}/exists|GET|Get-DattoEDRUserTaskItemsExists||Yes||
|UserTaskItem|/api/UserTaskItems/{id}/replace|POST|New-DattoEDRUserTaskItemsReplace||Yes|Write|
|UserTaskItem|/api/UserTaskItems/{id}|GET|Get-DattoEDRUserTaskItems||Yes|Parameter set ById|
|UserTaskItem|/api/UserTaskItems/{id}|PUT|Set-DattoEDRUserTaskItemsPut||Yes|Parameter set ById; Write|
|UserTaskItem|/api/UserTaskItems/{id}|PATCH|Set-DattoEDRUserTaskItemsPatch||Yes|Parameter set ById; Write|
|UserTaskItem|/api/UserTaskItems/{id}|DELETE|Remove-DattoEDRUserTaskItemsById||Yes|Write|
|UserTaskItem|/api/UserTaskItems|GET|Get-DattoEDRUserTaskItems||Yes||
|UserTaskItem|/api/UserTaskItems|POST|New-DattoEDRUserTaskItems||Yes|Write|
|UserTaskItem|/api/UserTaskItems|PUT|Set-DattoEDRUserTaskItemsPut||Yes|Write|
|UserTaskItem|/api/UserTaskItems|PATCH|Set-DattoEDRUserTaskItemsPatch||Yes|Write|
|UserTask|/api/UserTasks/active|GET|Get-DattoEDRUserTasksActive||Yes||
|UserTask|/api/UserTasks/archiveAll|POST|New-DattoEDRUserTasksArchiveAll||Yes|Write|
|UserTask|/api/UserTasks/cancelAll|POST|New-DattoEDRUserTasksCancelAll||Yes|Write|
|UserTask|/api/UserTasks/change-stream|GET|Get-DattoEDRUserTasksChangeStream||Yes|Streaming endpoint|
|UserTask|/api/UserTasks/change-stream|POST|New-DattoEDRUserTasksChangeStream||Yes|Streaming endpoint; Write|
|UserTask|/api/UserTasks/count|GET|Get-DattoEDRUserTasksCount||Yes||
|UserTask|/api/UserTasks/csv|POST|New-DattoEDRUserTasksCsv||Yes|Write|
|UserTask|/api/UserTasks/findOne|GET|Get-DattoEDRUserTasksFindOne||Yes||
|UserTask|/api/UserTasks/replaceOrCreate|POST|New-DattoEDRUserTasksReplaceOrCreate||Yes|Write|
|UserTask|/api/UserTasks/update|POST|New-DattoEDRUserTasksUpdate||Yes|Write|
|UserTask|/api/UserTasks/upsertWithWhere|POST|New-DattoEDRUserTasksUpsertWithWhere||Yes|Write|
|UserTask|/api/UserTasks/{id}/archive|POST|New-DattoEDRUserTasksArchive||Yes|Write|
|UserTask|/api/UserTasks/{id}/cancel|POST|New-DattoEDRUserTasksCancel||Yes|Write|
|UserTask|/api/UserTasks/{id}/exists|GET|Get-DattoEDRUserTasksExists||Yes||
|UserTask|/api/UserTasks/{id}/progress|GET|Get-DattoEDRUserTasksProgress||Yes||
|UserTask|/api/UserTasks/{id}/replace|POST|New-DattoEDRUserTasksReplace||Yes|Write|
|UserTask|/api/UserTasks/{id}/user|GET|Get-DattoEDRUserTasksUser||Yes||
|UserTask|/api/UserTasks/{id}|GET|Get-DattoEDRUserTasks||Yes|Parameter set ById|
|UserTask|/api/UserTasks/{id}|PUT|Set-DattoEDRUserTasksPut||Yes|Parameter set ById; Write|
|UserTask|/api/UserTasks/{id}|PATCH|Set-DattoEDRUserTasksPatch||Yes|Parameter set ById; Write|
|UserTask|/api/UserTasks/{id}|DELETE|Remove-DattoEDRUserTasksById||Yes|Write|
|UserTask|/api/UserTasks|GET|Get-DattoEDRUserTasks||Yes||
|UserTask|/api/UserTasks|POST|New-DattoEDRUserTasks||Yes|Write|
|UserTask|/api/UserTasks|PUT|Set-DattoEDRUserTasksPut||Yes|Write|
|UserTask|/api/UserTasks|PATCH|Set-DattoEDRUserTasksPatch||Yes|Write|
|VsaConfiguration|/api/VsaConfiguration/authcode|POST|New-DattoEDRVsaConfigurationAuthcode||Yes|Returns sensitive data; Write|
|VsaConfiguration|/api/VsaConfiguration/checkConnection|GET|Get-DattoEDRVsaConfigurationCheckConnection||Yes||
|VsaConfiguration|/api/VsaConfiguration/config/settings|POST|New-DattoEDRVsaConfigurationConfigSettings||Yes|Write|
|VsaConfiguration|/api/VsaConfiguration/config|GET|Get-DattoEDRVsaConfigurationConfig||Yes||
|VsaConfiguration|/api/VsaConfiguration/connect|POST|New-DattoEDRVsaConfigurationConnect||Yes|Write|
|VsaConfiguration|/api/VsaConfiguration/disconnect|GET|Get-DattoEDRVsaConfigurationDisconnect||Yes|Write|
|VsaConfiguration|/api/VsaConfiguration/serverUrl|GET|Get-DattoEDRVsaConfigurationServerUrl||Yes||
|WebhookError|/api/WebhookErrors/change-stream|GET|Get-DattoEDRWebhookErrorsChangeStream||Yes|Streaming endpoint|
|WebhookError|/api/WebhookErrors/change-stream|POST|New-DattoEDRWebhookErrorsChangeStream||Yes|Streaming endpoint; Write|
|WebhookError|/api/WebhookErrors/count|GET|Get-DattoEDRWebhookErrorsCount||Yes||
|WebhookError|/api/WebhookErrors/csv|POST|New-DattoEDRWebhookErrorsCsv||Yes|Write|
|WebhookError|/api/WebhookErrors/findOne|GET|Get-DattoEDRWebhookErrorsFindOne||Yes||
|WebhookError|/api/WebhookErrors/replaceOrCreate|POST|New-DattoEDRWebhookErrorsReplaceOrCreate||Yes|Write|
|WebhookError|/api/WebhookErrors/update|POST|New-DattoEDRWebhookErrorsUpdate||Yes|Write|
|WebhookError|/api/WebhookErrors/upsertWithWhere|POST|New-DattoEDRWebhookErrorsUpsertWithWhere||Yes|Write|
|WebhookError|/api/WebhookErrors/{id}/exists|GET|Get-DattoEDRWebhookErrorsExists||Yes||
|WebhookError|/api/WebhookErrors/{id}/extension|GET|Get-DattoEDRWebhookErrorsExtension||Yes||
|WebhookError|/api/WebhookErrors/{id}/replace|POST|New-DattoEDRWebhookErrorsReplace||Yes|Write|
|WebhookError|/api/WebhookErrors/{id}|GET|Get-DattoEDRWebhookErrors||Yes|Parameter set ById|
|WebhookError|/api/WebhookErrors/{id}|PUT|Set-DattoEDRWebhookErrorsPut||Yes|Parameter set ById; Write|
|WebhookError|/api/WebhookErrors/{id}|PATCH|Set-DattoEDRWebhookErrorsPatch||Yes|Parameter set ById; Write|
|WebhookError|/api/WebhookErrors/{id}|DELETE|Remove-DattoEDRWebhookErrorsById||Yes|Write|
|WebhookError|/api/WebhookErrors|GET|Get-DattoEDRWebhookErrors||Yes||
|WebhookError|/api/WebhookErrors|POST|New-DattoEDRWebhookErrors||Yes|Write|
|WebhookError|/api/WebhookErrors|PUT|Set-DattoEDRWebhookErrorsPut||Yes|Write|
|WebhookError|/api/WebhookErrors|PATCH|Set-DattoEDRWebhookErrorsPatch||Yes|Write|
|Webhook|/api/Webhooks/change-stream|GET|Get-DattoEDRWebhooksChangeStream||Yes|Streaming endpoint|
|Webhook|/api/Webhooks/change-stream|POST|New-DattoEDRWebhooksChangeStream||Yes|Streaming endpoint; Write|
|Webhook|/api/Webhooks/count|GET|Get-DattoEDRWebhooksCount||Yes||
|Webhook|/api/Webhooks/csv|POST|New-DattoEDRWebhooksCsv||Yes|Write|
|Webhook|/api/Webhooks/findOne|GET|Get-DattoEDRWebhooksFindOne||Yes||
|Webhook|/api/Webhooks/replaceOrCreate|POST|New-DattoEDRWebhooksReplaceOrCreate||Yes|Write|
|Webhook|/api/Webhooks/update|POST|New-DattoEDRWebhooksUpdate||Yes|Write|
|Webhook|/api/Webhooks/upsertWithWhere|POST|New-DattoEDRWebhooksUpsertWithWhere||Yes|Write|
|Webhook|/api/Webhooks/{id}/decrypted|GET|Get-DattoEDRWebhooksDecrypted||Yes||
|Webhook|/api/Webhooks/{id}/exists|GET|Get-DattoEDRWebhooksExists||Yes||
|Webhook|/api/Webhooks/{id}/replace|POST|New-DattoEDRWebhooksReplace||Yes|Write|
|Webhook|/api/Webhooks/{id}|GET|Get-DattoEDRWebhooks||Yes|Parameter set ById|
|Webhook|/api/Webhooks/{id}|PUT|Set-DattoEDRWebhooksPut||Yes|Parameter set ById; Write|
|Webhook|/api/Webhooks/{id}|PATCH|Set-DattoEDRWebhooksPatch||Yes|Parameter set ById; Write|
|Webhook|/api/Webhooks/{id}|DELETE|Remove-DattoEDRWebhooksById||Yes|Write|
|Webhook|/api/Webhooks|GET|Get-DattoEDRWebhooks||Yes||
|Webhook|/api/Webhooks|POST|New-DattoEDRWebhooks||Yes|Write|
|Webhook|/api/Webhooks|PUT|Set-DattoEDRWebhooksPut||Yes|Write|
|Webhook|/api/Webhooks|PATCH|Set-DattoEDRWebhooksPatch||Yes|Write|
|AlertSource|/api/alertSources|GET|Get-DattoEDRAlertSources||Yes||
|AlertAll|/api/alertsAll/count|GET|Get-DattoEDRAlertsAllCount||Yes||
|AlertAll|/api/alertsAll/csv|POST|New-DattoEDRAlertsAllCsv||Yes|Write|
|AlertAll|/api/alertsAll/findOne|GET|Get-DattoEDRAlertsAllFindOne||Yes||
|AlertAll|/api/alertsAll/{id}/agentpolicyassignments/count|GET|Get-DattoEDRAlertsAllAgentpolicyassignmentsCount||Yes||
|AlertAll|/api/alertsAll/{id}/agentpolicyassignments/{fk}|GET|Get-DattoEDRAlertsAllAgentpolicyassignments||Yes|Parameter set ById|
|AlertAll|/api/alertsAll/{id}/agentpolicyassignments/{fk}|PUT|Set-DattoEDRAlertsAllAgentpolicyassignmentsById||Yes|Write|
|AlertAll|/api/alertsAll/{id}/agentpolicyassignments/{fk}|DELETE|Remove-DattoEDRAlertsAllAgentpolicyassignmentsById||Yes|Write|
|AlertAll|/api/alertsAll/{id}/agentpolicyassignments|GET|Get-DattoEDRAlertsAllAgentpolicyassignments||Yes||
|AlertAll|/api/alertsAll/{id}/agentpolicyassignments|POST|New-DattoEDRAlertsAllAgentpolicyassignments||Yes|Write|
|AlertAll|/api/alertsAll/{id}/agentpolicyassignments|DELETE|Remove-DattoEDRAlertsAllAgentpolicyassignments||Yes|Write|
|AlertAll|/api/alertsAll/{id}/agent|GET|Get-DattoEDRAlertsAllAgent||Yes||
|AlertAll|/api/alertsAll/{id}/agent|POST|New-DattoEDRAlertsAllAgent||Yes|Write|
|AlertAll|/api/alertsAll/{id}/agent|PUT|Set-DattoEDRAlertsAllAgent||Yes|Write|
|AlertAll|/api/alertsAll/{id}/agent|DELETE|Remove-DattoEDRAlertsAllAgent||Yes|Write|
|AlertAll|/api/alertsAll/{id}/comments/count|GET|Get-DattoEDRAlertsAllCommentsCount||Yes||
|AlertAll|/api/alertsAll/{id}/comments/{fk}|GET|Get-DattoEDRAlertsAllComments||Yes|Parameter set ById|
|AlertAll|/api/alertsAll/{id}/comments/{fk}|PUT|Set-DattoEDRAlertsAllCommentsById||Yes|Write|
|AlertAll|/api/alertsAll/{id}/comments/{fk}|DELETE|Remove-DattoEDRAlertsAllCommentsById||Yes|Write|
|AlertAll|/api/alertsAll/{id}/comments|GET|Get-DattoEDRAlertsAllComments||Yes||
|AlertAll|/api/alertsAll/{id}/comments|POST|New-DattoEDRAlertsAllComments||Yes|Write|
|AlertAll|/api/alertsAll/{id}/comments|DELETE|Remove-DattoEDRAlertsAllComments||Yes|Write|
|AlertAll|/api/alertsAll/{id}/exists|GET|Get-DattoEDRAlertsAllExists||Yes||
|AlertAll|/api/alertsAll/{id}/response/count|GET|Get-DattoEDRAlertsAllResponseCount||Yes||
|AlertAll|/api/alertsAll/{id}/response/{fk}|GET|Get-DattoEDRAlertsAllResponse||Yes|Parameter set ById|
|AlertAll|/api/alertsAll/{id}/response/{fk}|PUT|Set-DattoEDRAlertsAllResponseById||Yes|Write|
|AlertAll|/api/alertsAll/{id}/response/{fk}|DELETE|Remove-DattoEDRAlertsAllResponseById||Yes|Write|
|AlertAll|/api/alertsAll/{id}/response|GET|Get-DattoEDRAlertsAllResponse||Yes||
|AlertAll|/api/alertsAll/{id}/response|POST|New-DattoEDRAlertsAllResponse||Yes|Write|
|AlertAll|/api/alertsAll/{id}/response|DELETE|Remove-DattoEDRAlertsAllResponse||Yes|Write|
|AlertAll|/api/alertsAll/{id}|GET|Get-DattoEDRAlertsAll||Yes|Parameter set ById|
|AlertAll|/api/alertsAll|GET|Get-DattoEDRAlertsAll||Yes||
|System|/api/headers/authorization|GET|Get-DattoEDRHeadersAuthorization||Yes||
|System|/api/headers/example|GET|Get-DattoEDRHeadersExample||Yes||
|Role|/api/roles/change-stream|GET|Get-DattoEDRRolesChangeStream||Yes|Streaming endpoint|
|Role|/api/roles/change-stream|POST|New-DattoEDRRolesChangeStream||Yes|Streaming endpoint; Write|
|Role|/api/roles/count|GET|Get-DattoEDRRolesCount||Yes||
|Role|/api/roles/findOne|GET|Get-DattoEDRRolesFindOne||Yes||
|Role|/api/roles/replaceOrCreate|POST|New-DattoEDRRolesReplaceOrCreate||Yes|Write|
|Role|/api/roles/update|POST|New-DattoEDRRolesUpdate||Yes|Write|
|Role|/api/roles/upsertWithWhere|POST|New-DattoEDRRolesUpsertWithWhere||Yes|Write|
|Role|/api/roles/{id}/exists|GET|Get-DattoEDRRolesExists||Yes||
|Role|/api/roles/{id}/principals/count|GET|Get-DattoEDRRolesPrincipalsCount||Yes||
|Role|/api/roles/{id}/principals/{fk}|GET|Get-DattoEDRRolesPrincipals||Yes|Parameter set ById|
|Role|/api/roles/{id}/principals/{fk}|PUT|Set-DattoEDRRolesPrincipalsById||Yes|Write|
|Role|/api/roles/{id}/principals/{fk}|DELETE|Remove-DattoEDRRolesPrincipalsById||Yes|Write|
|Role|/api/roles/{id}/principals|GET|Get-DattoEDRRolesPrincipals||Yes||
|Role|/api/roles/{id}/principals|POST|New-DattoEDRRolesPrincipals||Yes|Write|
|Role|/api/roles/{id}/principals|DELETE|Remove-DattoEDRRolesPrincipals||Yes|Write|
|Role|/api/roles/{id}/replace|POST|New-DattoEDRRolesReplace||Yes|Write|
|Role|/api/roles/{id}|GET|Get-DattoEDRRoles||Yes|Parameter set ById|
|Role|/api/roles/{id}|PUT|Set-DattoEDRRolesPut||Yes|Parameter set ById; Write|
|Role|/api/roles/{id}|PATCH|Set-DattoEDRRolesPatch||Yes|Parameter set ById; Write|
|Role|/api/roles/{id}|DELETE|Remove-DattoEDRRolesById||Yes|Write|
|Role|/api/roles|GET|Get-DattoEDRRoles||Yes||
|Role|/api/roles|POST|New-DattoEDRRoles||Yes|Write|
|Role|/api/roles|PUT|Set-DattoEDRRolesPut||Yes|Write|
|Role|/api/roles|PATCH|Set-DattoEDRRolesPatch||Yes|Write|
|System|/api/status|GET|Get-DattoEDRStatus||Yes||
|User|/api/users/change-password|POST|New-DattoEDRUsersChangePassword||Yes|Write|
|User|/api/users/change-stream|GET|Get-DattoEDRUsersChangeStream||Yes|Streaming endpoint|
|User|/api/users/change-stream|POST|New-DattoEDRUsersChangeStream||Yes|Streaming endpoint; Write|
|User|/api/users/confirm|GET|Get-DattoEDRUsersConfirm||Yes|Write|
|User|/api/users/count|GET|Get-DattoEDRUsersCount||Yes||
|User|/api/users/findOne|GET|Get-DattoEDRUsersFindOne||Yes||
|User|/api/users/login|POST|New-DattoEDRUsersLogin||Yes|Returns sensitive data; Write|
|User|/api/users/logout|POST|New-DattoEDRUsersLogout||Yes|Write|
|User|/api/users/replaceOrCreate|POST|New-DattoEDRUsersReplaceOrCreate||Yes|Write|
|User|/api/users/reset-password|POST|New-DattoEDRUsersResetPassword||Yes|Write|
|User|/api/users/reset|POST|New-DattoEDRUsersReset||Yes|Write|
|User|/api/users/update|POST|New-DattoEDRUsersUpdate||Yes|Write|
|User|/api/users/upsertWithWhere|POST|New-DattoEDRUsersUpsertWithWhere||Yes|Write|
|User|/api/users/{id}/accessTokens/count|GET|Get-DattoEDRUsersAccessTokensCount||Yes|Returns sensitive data|
|User|/api/users/{id}/accessTokens/{fk}|GET|Get-DattoEDRUsersAccessTokens||Yes|Returns sensitive data; Parameter set ById|
|User|/api/users/{id}/accessTokens/{fk}|PUT|Set-DattoEDRUsersAccessTokensById||Yes|Returns sensitive data; Write|
|User|/api/users/{id}/accessTokens/{fk}|DELETE|Remove-DattoEDRUsersAccessTokensById||Yes|Returns sensitive data; Write|
|User|/api/users/{id}/accessTokens|GET|Get-DattoEDRUsersAccessTokens||Yes|Returns sensitive data|
|User|/api/users/{id}/accessTokens|POST|New-DattoEDRUsersAccessTokens||Yes|Returns sensitive data; Write|
|User|/api/users/{id}/accessTokens|DELETE|Remove-DattoEDRUsersAccessTokens||Yes|Returns sensitive data; Write|
|User|/api/users/{id}/downloadToken|POST|New-DattoEDRUsersDownloadToken||Yes|Returns sensitive data; Write|
|User|/api/users/{id}/exists|GET|Get-DattoEDRUsersExists||Yes||
|User|/api/users/{id}/logout|POST|New-DattoEDRUsersByIdLogout||Yes|Write|
|User|/api/users/{id}/metadata|GET|Get-DattoEDRUsersMetadata||Yes||
|User|/api/users/{id}/password|POST|New-DattoEDRUsersPassword||Yes|Write|
|User|/api/users/{id}/personalAccessTokens/count|GET|Get-DattoEDRUsersPersonalAccessTokensCount||Yes|Returns sensitive data|
|User|/api/users/{id}/personalAccessTokens/{fk}|GET|Get-DattoEDRUsersPersonalAccessTokens||Yes|Returns sensitive data; Parameter set ById|
|User|/api/users/{id}/personalAccessTokens/{fk}|PUT|Set-DattoEDRUsersPersonalAccessTokensById||Yes|Returns sensitive data; Write|
|User|/api/users/{id}/personalAccessTokens/{fk}|DELETE|Remove-DattoEDRUsersPersonalAccessTokensById||Yes|Returns sensitive data; Write|
|User|/api/users/{id}/personalAccessTokens|GET|Get-DattoEDRUsersPersonalAccessTokens||Yes|Returns sensitive data|
|User|/api/users/{id}/personalAccessTokens|POST|New-DattoEDRUsersPersonalAccessTokens||Yes|Returns sensitive data; Write|
|User|/api/users/{id}/personalAccessTokens|DELETE|Remove-DattoEDRUsersPersonalAccessTokens||Yes|Returns sensitive data; Write|
|User|/api/users/{id}/refreshAccessToken|GET|Get-DattoEDRUsersRefreshAccessToken||Yes|Returns sensitive data; Write|
|User|/api/users/{id}/reloadMetadata|GET|Get-DattoEDRUsersReloadMetadata||Yes|Write|
|User|/api/users/{id}/replace|POST|New-DattoEDRUsersReplace||Yes|Write|
|User|/api/users/{id}/roleMappings/count|GET|Get-DattoEDRUsersRoleMappingsCount||Yes||
|User|/api/users/{id}/roleMappings/{fk}|GET|Get-DattoEDRUsersRoleMappings||Yes|Parameter set ById|
|User|/api/users/{id}/roleMappings|GET|Get-DattoEDRUsersRoleMappings||Yes||
|User|/api/users/{id}/tenants|GET|Get-DattoEDRUsersTenants||Yes||
|User|/api/users/{id}/userActivity/count|GET|Get-DattoEDRUsersUserActivityCount||Yes||
|User|/api/users/{id}/userActivity/{fk}|GET|Get-DattoEDRUsersUserActivity||Yes|Parameter set ById|
|User|/api/users/{id}/userActivity/{fk}|PUT|Set-DattoEDRUsersUserActivityById||Yes|Write|
|User|/api/users/{id}/userActivity/{fk}|DELETE|Remove-DattoEDRUsersUserActivityById||Yes|Write|
|User|/api/users/{id}/userActivity|GET|Get-DattoEDRUsersUserActivity||Yes||
|User|/api/users/{id}/userActivity|POST|New-DattoEDRUsersUserActivity||Yes|Write|
|User|/api/users/{id}/userActivity|DELETE|Remove-DattoEDRUsersUserActivity||Yes|Write|
|User|/api/users/{id}/userPermissions/count|GET|Get-DattoEDRUsersUserPermissionsCount||Yes||
|User|/api/users/{id}/userPermissions/{fk}|GET|Get-DattoEDRUsersUserPermissions||Yes|Parameter set ById|
|User|/api/users/{id}/userPermissions/{fk}|PUT|Set-DattoEDRUsersUserPermissionsById||Yes|Write|
|User|/api/users/{id}/userPermissions/{fk}|DELETE|Remove-DattoEDRUsersUserPermissionsById||Yes|Write|
|User|/api/users/{id}/userPermissions|GET|Get-DattoEDRUsersUserPermissions||Yes||
|User|/api/users/{id}/userPermissions|POST|New-DattoEDRUsersUserPermissions||Yes|Write|
|User|/api/users/{id}/userPermissions|DELETE|Remove-DattoEDRUsersUserPermissions||Yes|Write|
|User|/api/users/{id}/verify|POST|New-DattoEDRUsersVerify||Yes|Write|
|User|/api/users/{id}|GET|Get-DattoEDRUsers||Yes|Parameter set ById|
|User|/api/users/{id}|PUT|Set-DattoEDRUsersPut||Yes|Parameter set ById; Write|
|User|/api/users/{id}|DELETE|Remove-DattoEDRUsersById||Yes|Write|
|User|/api/users|GET|Get-DattoEDRUsers||Yes||
|User|/api/users|POST|New-DattoEDRUsers||Yes|Write|
|User|/api/users|PUT|Set-DattoEDRUsersPut||Yes|Write|
|User|/api/users|PATCH|Set-DattoEDRUsersPatch||Yes|Write|
|System|/api/version|GET|Get-DattoEDRVersion||Yes||
|System|/ping|GET|Get-DattoEDRPing||Yes||
|AgentDetail|/api/AgentDetails/{id}|HEAD|||No|Not generated, use Get-DattoEDRAgentDetailsExists|
|AgentJob|/api/AgentJobs/{id}|HEAD|||No|Not generated, use Get-DattoEDRAgentJobsExists|
|AgentKeyDetail|/api/AgentKeyDetails/{id}|HEAD|||No|Not generated, use Get-DattoEDRAgentKeyDetailsExists|
|AgentKey|/api/AgentKeys/{id}|HEAD|||No|Not generated, use Get-DattoEDRAgentKeysExists|
|AgentMetric|/api/AgentMetrics/{id}|HEAD|||No|Not generated, use Get-DattoEDRAgentMetricsExists|
|AgentStatusMonitoring|/api/AgentStatusMonitorings/{id}|HEAD|||No|Not generated, use Get-DattoEDRAgentStatusMonitoringsExists|
|Agent|/api/Agents/{id}|HEAD|||No|Not generated, use Get-DattoEDRAgentsExists|
|AlertDetail|/api/AlertDetails/{id}|HEAD|||No|Not generated, use Get-DattoEDRAlertDetailsExists|
|AlertRecommendation|/api/AlertRecommendations/{id}|HEAD|||No|Not generated, use Get-DattoEDRAlertRecommendationsExists|
|Alert|/api/Alerts/{id}|HEAD|||No|Not generated, use Get-DattoEDRAlertsExists|
|AlertArchive|/api/AlertsArchive/{id}|HEAD|||No|Not generated, use Get-DattoEDRAlertsArchiveExists|
|Application|/api/Applications/{id}|HEAD|||No|Not generated, use Get-DattoEDRApplicationsExists|
|AvExclusion|/api/AvExclusions/{id}|HEAD|||No|Not generated, use Get-DattoEDRAvExclusionsExists|
|AvSubmission|/api/AvSubmissions/{id}|HEAD|||No|Not generated, use Get-DattoEDRAvSubmissionsExists|
|BoxAccount|/api/BoxAccounts/{id}|HEAD|||No|Not generated, use Get-DattoEDRBoxAccountsExists|
|BoxApplication|/api/BoxApplications/{id}|HEAD|||No|Not generated, use Get-DattoEDRBoxApplicationsExists|
|BoxArtifact|/api/BoxArtifacts/{id}|HEAD|||No|Not generated, use Get-DattoEDRBoxArtifactsExists|
|BoxAutostart|/api/BoxAutostarts/{id}|HEAD|||No|Not generated, use Get-DattoEDRBoxAutostartsExists|
|BoxConnection|/api/BoxConnections/{id}|HEAD|||No|Not generated, use Get-DattoEDRBoxConnectionsExists|
|BoxDriver|/api/BoxDrivers/{id}|HEAD|||No|Not generated, use Get-DattoEDRBoxDriversExists|
|BoxExtension|/api/BoxExtensions/{id}|HEAD|||No|Not generated, use Get-DattoEDRBoxExtensionsExists|
|BoxHost|/api/BoxHosts/{id}|HEAD|||No|Not generated, use Get-DattoEDRBoxHostsExists|
|BoxMemscan|/api/BoxMemscans/{id}|HEAD|||No|Not generated, use Get-DattoEDRBoxMemscansExists|
|BoxModule|/api/BoxModules/{id}|HEAD|||No|Not generated, use Get-DattoEDRBoxModulesExists|
|BoxProcess|/api/BoxProcesses/{id}|HEAD|||No|Not generated, use Get-DattoEDRBoxProcessesExists|
|BoxScript|/api/BoxScripts/{id}|HEAD|||No|Not generated, use Get-DattoEDRBoxScriptsExists|
|Box|/api/Boxes/{id}|HEAD|||No|Not generated, use Get-DattoEDRBoxesExists|
|Controller|/api/Controllers/{id}|HEAD|||No|Not generated, use Get-DattoEDRControllersExists|
|DashboardData|/api/DashboardData/{id}|HEAD|||No|Not generated, use Get-DattoEDRDashboardDataExists|
|DeviceGroup|/api/DeviceGroups/{id}|HEAD|||No|Not generated, use Get-DattoEDRDeviceGroupsExists|
|EdrAiAssist|/api/EdrAiAssists/{id}|HEAD|||No|Not generated, use Get-DattoEDREdrAiAssistsExists|
|ExtensionGlobalVariable|/api/ExtensionGlobalVariables/{id}|HEAD|||No|Not generated, use Get-DattoEDRExtensionGlobalVariablesExists|
|ExtensionResponseDetail|/api/ExtensionResponseDetails/{id}|HEAD|||No|Not generated, use Get-DattoEDRExtensionResponseDetailsExists|
|ExtensionResponseQueueDetail|/api/ExtensionResponseQueueDetails/{id}|HEAD|||No|Not generated, use Get-DattoEDRExtensionResponseQueueDetailsExists|
|ExtensionResponseQueue|/api/ExtensionResponseQueues/{id}|HEAD|||No|Not generated, use Get-DattoEDRExtensionResponseQueuesExists|
|ExtensionResponse|/api/ExtensionResponses/{id}|HEAD|||No|Not generated, use Get-DattoEDRExtensionResponsesExists|
|ExtensionResult|/api/ExtensionResults/{id}|HEAD|||No|Not generated, use Get-DattoEDRExtensionResultsExists|
|ExtensionVersion|/api/ExtensionVersions/{id}|HEAD|||No|Not generated, use Get-DattoEDRExtensionVersionsExists|
|Extension|/api/Extensions/{id}|HEAD|||No|Not generated, use Get-DattoEDRExtensionsExists|
|FileDwellTime|/api/FileDwellTimes/{id}|HEAD|||No|Not generated, use Get-DattoEDRFileDwellTimesExists|
|FileRepLocal|/api/FileRepLocals/{id}|HEAD|||No|Not generated, use Get-DattoEDRFileRepLocalsExists|
|FileRep|/api/FileReps/{id}|HEAD|||No|Not generated, use Get-DattoEDRFileRepsExists|
|Flag|/api/Flags/{id}|HEAD|||No|Not generated, use Get-DattoEDRFlagsExists|
|Integration|/api/Integrations/{id}|HEAD|||No|Not generated, use Get-DattoEDRIntegrationsExists|
|LicenseAllocationTrackingHistory|/api/LicenseAllocationTrackingHistory/{id}|HEAD|||No|Not generated, use Get-DattoEDRLicenseAllocationTrackingHistoryExists|
|LocationDetail|/api/LocationDetails/{id}|HEAD|||No|Not generated, use Get-DattoEDRLocationDetailsExists|
|Location|/api/Locations/{id}|HEAD|||No|Not generated, use Get-DattoEDRLocationsExists|
|OrganizationDetail|/api/OrganizationDetails/{id}|HEAD|||No|Not generated, use Get-DattoEDROrganizationDetailsExists|
|Organization|/api/Organizations/{id}|HEAD|||No|Not generated, use Get-DattoEDROrganizationsExists|
|PersonalAccessToken|/api/PersonalAccessTokens/{id}|HEAD|||No|Not generated, use Get-DattoEDRPersonalAccessTokensExists|
|Policy|/api/Policies/{id}|HEAD|||No|Not generated, use Get-DattoEDRPoliciesExists|
|PolicyDetail|/api/PolicyDetails/{id}|HEAD|||No|Not generated, use Get-DattoEDRPolicyDetailsExists|
|QuarantinedFile|/api/QuarantinedFiles/{id}|HEAD|||No|Not generated, use Get-DattoEDRQuarantinedFilesExists|
|Report|/api/Reports/{id}|HEAD|||No|Not generated, use Get-DattoEDRReportsExists|
|ResponseOverride|/api/ResponseOverride/{id}|HEAD|||No|Not generated, use Get-DattoEDRResponseOverrideExists|
|ResponseOverrideList|/api/ResponseOverrideList/{id}|HEAD|||No|Not generated, use Get-DattoEDRResponseOverrideListExists|
|RollbackFromAlertTracking|/api/RollbackFromAlertTrackings/{id}|HEAD|||No|Not generated, use Get-DattoEDRRollbackFromAlertTrackingsExists|
|RuleAction|/api/RuleActions/{id}|HEAD|||No|Not generated, use Get-DattoEDRRuleActionsExists|
|RuleDetail|/api/RuleDetails/{id}|HEAD|||No|Not generated, use Get-DattoEDRRuleDetailsExists|
|RuleOverride|/api/RuleOverrides/{id}|HEAD|||No|Not generated, use Get-DattoEDRRuleOverridesExists|
|RulePublishHistory|/api/RulePublishHistory/{id}|HEAD|||No|Not generated, use Get-DattoEDRRulePublishHistoryExists|
|RuleResponse|/api/RuleResponse/{id}|HEAD|||No|Not generated, use Get-DattoEDRRuleResponseExists|
|RuleVersion|/api/RuleVersions/{id}|HEAD|||No|Not generated, use Get-DattoEDRRuleVersionsExists|
|Rule|/api/Rules/{id}|HEAD|||No|Not generated, use Get-DattoEDRRulesExists|
|ScanExtensionInstance|/api/ScanExtensionInstances/{id}|HEAD|||No|Not generated, use Get-DattoEDRScanExtensionInstancesExists|
|ScanHistoryTracking|/api/ScanHistoryTrackings/{id}|HEAD|||No|Not generated, use Get-DattoEDRScanHistoryTrackingsExists|
|ScheduledAdminNotification|/api/ScheduledAdminNotifications/{id}|HEAD|||No|Not generated, use Get-DattoEDRScheduledAdminNotificationsExists|
|ScheduledNotification|/api/ScheduledNotifications/{id}|HEAD|||No|Not generated, use Get-DattoEDRScheduledNotificationsExists|
|ScheduledReport|/api/ScheduledReports/{id}|HEAD|||No|Not generated, use Get-DattoEDRScheduledReportsExists|
|SearchRequest|/api/SearchRequests/{id}|HEAD|||No|Not generated, use Get-DattoEDRSearchRequestsExists|
|SearchResult|/api/SearchResults/{id}|HEAD|||No|Not generated, use Get-DattoEDRSearchResultsExists|
|Settings|/api/Settings/{id}|HEAD|||No|Not generated, use Get-DattoEDRSettingsExists|
|SuppressionRulePublishHistory|/api/SuppressionRulePublishHistory/{id}|HEAD|||No|Not generated, use Get-DattoEDRSuppressionRulePublishHistoryExists|
|SuppressionRuleVersion|/api/SuppressionRuleVersions/{id}|HEAD|||No|Not generated, use Get-DattoEDRSuppressionRuleVersionsExists|
|SuppressionRule|/api/SuppressionRules/{id}|HEAD|||No|Not generated, use Get-DattoEDRSuppressionRulesExists|
|SystemNotification|/api/SystemNotifications/{id}|HEAD|||No|Not generated, use Get-DattoEDRSystemNotificationsExists|
|TableView|/api/TableView/{id}|HEAD|||No|Not generated, use Get-DattoEDRTableViewExists|
|Target|/api/Targets/{id}|HEAD|||No|Not generated, use Get-DattoEDRTargetsExists|
|TargetArchive|/api/TargetsArchive/{id}|HEAD|||No|Not generated, use Get-DattoEDRTargetsArchiveExists|
|TenantInfo|/api/TenantInfo/{id}|HEAD|||No|Not generated, use Get-DattoEDRTenantInfoExists|
|UninstallTokensTracking|/api/UninstallTokensTrackings/{id}|HEAD|||No|Not generated, use Get-DattoEDRUninstallTokensTrackingsExists|
|UserActionLogs|/api/UserActionLogs/{id}|HEAD|||No|Not generated, use Get-DattoEDRUserActionLogsExists|
|UserActivity|/api/UserActivities/{id}|HEAD|||No|Not generated, use Get-DattoEDRUserActivitiesExists|
|UserCommentMetadata|/api/UserCommentMetadata/{id}|HEAD|||No|Not generated, use Get-DattoEDRUserCommentMetadataExists|
|UserComment|/api/UserComments/{id}|HEAD|||No|Not generated, use Get-DattoEDRUserCommentsExists|
|UserTaskItemProgress|/api/UserTaskItemProgresses/{id}|HEAD|||No|Not generated, use Get-DattoEDRUserTaskItemProgressesExists|
|UserTaskItem|/api/UserTaskItems/{id}|HEAD|||No|Not generated, use Get-DattoEDRUserTaskItemsExists|
|UserTask|/api/UserTasks/{id}|HEAD|||No|Not generated, use Get-DattoEDRUserTasksExists|
|WebhookError|/api/WebhookErrors/{id}|HEAD|||No|Not generated, use Get-DattoEDRWebhookErrorsExists|
|Webhook|/api/Webhooks/{id}|HEAD|||No|Not generated, use Get-DattoEDRWebhooksExists|
|AlertAll|/api/alertsAll/{id}|HEAD|||No|Not generated, use Get-DattoEDRAlertsAllExists|
|Role|/api/roles/{id}|HEAD|||No|Not generated, use Get-DattoEDRRolesExists|
|User|/api/users/{id}|HEAD|||No|Not generated, use Get-DattoEDRUsersExists|
