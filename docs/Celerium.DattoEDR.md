---
document type: module
Help Version: 1.0.0.0
HelpInfoUri: 
Locale: en-US
Module Guid: c121eb02-9d6a-4410-8fe6-007cb608f5a9
Module Name: Celerium.DattoEDR
PlatyPS schema version: 2024-05-01
title: Celerium.DattoEDR Module
parent: Home
---

# Celerium.DattoEDR Module

## Description

This module provides a PowerShell wrapper for the DattoEDR (Infocyte Pulse) REST API (v1). Every endpoint has a function: GET = Get-DattoEDR*, POST = New-DattoEDR*, PUT & PATCH = Set-DattoEDR*, DELETE = Remove-DattoEDR*. Read (GET) requests work as normal. Write (POST, PUT, PATCH, DELETE) functions support -WhatIf & ask for confirmation before a request is sent

## Celerium.DattoEDR

### [Add-DattoEDRAPIKey](site/Internal/Add-DattoEDRAPIKey.md)

Sets your API token used to authenticate all API calls

### [Add-DattoEDRBaseURI](site/Internal/Add-DattoEDRBaseURI.md)

Sets the base URI for the DattoEDR API connection

### [ConvertTo-DattoEDRQueryString](site/Internal/ConvertTo-DattoEDRQueryString.md)

Converts uri filter parameters into a query string

### [Export-DattoEDRModuleSettings](site/Internal/Export-DattoEDRModuleSettings.md)

Exports the DattoEDR BaseURI, API, & JSON configuration information to file

### [Get-DattoEDRAdaToken](site/Ada/Get-DattoEDRAdaToken.md)

Issues a signed JWT for the Ada chatbot sensitiveMetaFields

### [Get-DattoEDRAgentDetails](site/AgentDetail/Get-DattoEDRAgentDetails.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRAgentDetailsChangeStream](site/AgentDetail/Get-DattoEDRAgentDetailsChangeStream.md)

Create a change stream

### [Get-DattoEDRAgentDetailsCount](site/AgentDetail/Get-DattoEDRAgentDetailsCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRAgentDetailsDeviceGroup](site/AgentDetail/Get-DattoEDRAgentDetailsDeviceGroup.md)

Fetches hasOne relation deviceGroup

### [Get-DattoEDRAgentDetailsExists](site/AgentDetail/Get-DattoEDRAgentDetailsExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRAgentDetailsFindOne](site/AgentDetail/Get-DattoEDRAgentDetailsFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRAgentDetailsLocation](site/AgentDetail/Get-DattoEDRAgentDetailsLocation.md)

Fetches belongsTo relation location

### [Get-DattoEDRAgentDetailsOrganization](site/AgentDetail/Get-DattoEDRAgentDetailsOrganization.md)

Fetches belongsTo relation organization

### [Get-DattoEDRAgentJobs](site/AgentJob/Get-DattoEDRAgentJobs.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRAgentJobsCount](site/AgentJob/Get-DattoEDRAgentJobsCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRAgentJobsExists](site/AgentJob/Get-DattoEDRAgentJobsExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRAgentJobsFindOne](site/AgentJob/Get-DattoEDRAgentJobsFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRAgentKeyDetails](site/AgentKeyDetail/Get-DattoEDRAgentKeyDetails.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRAgentKeyDetailsChangeStream](site/AgentKeyDetail/Get-DattoEDRAgentKeyDetailsChangeStream.md)

Create a change stream

### [Get-DattoEDRAgentKeyDetailsCount](site/AgentKeyDetail/Get-DattoEDRAgentKeyDetailsCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRAgentKeyDetailsExists](site/AgentKeyDetail/Get-DattoEDRAgentKeyDetailsExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRAgentKeyDetailsFindOne](site/AgentKeyDetail/Get-DattoEDRAgentKeyDetailsFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRAgentKeyDetailsTarget](site/AgentKeyDetail/Get-DattoEDRAgentKeyDetailsTarget.md)

Fetches belongsTo relation target

### [Get-DattoEDRAgentKeyDetailsUser](site/AgentKeyDetail/Get-DattoEDRAgentKeyDetailsUser.md)

Fetches belongsTo relation user

### [Get-DattoEDRAgentKeys](site/AgentKey/Get-DattoEDRAgentKeys.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRAgentKeysChangeStream](site/AgentKey/Get-DattoEDRAgentKeysChangeStream.md)

Create a change stream

### [Get-DattoEDRAgentKeysCount](site/AgentKey/Get-DattoEDRAgentKeysCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRAgentKeysDownloadLink](site/AgentKey/Get-DattoEDRAgentKeysDownloadLink.md)

Get link for agent download

### [Get-DattoEDRAgentKeysExists](site/AgentKey/Get-DattoEDRAgentKeysExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRAgentKeysFindOne](site/AgentKey/Get-DattoEDRAgentKeysFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRAgentKeysTarget](site/AgentKey/Get-DattoEDRAgentKeysTarget.md)

Fetches belongsTo relation target

### [Get-DattoEDRAgentKeysUser](site/AgentKey/Get-DattoEDRAgentKeysUser.md)

Fetches belongsTo relation user

### [Get-DattoEDRAgentMetrics](site/AgentMetric/Get-DattoEDRAgentMetrics.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRAgentMetricsChangeStream](site/AgentMetric/Get-DattoEDRAgentMetricsChangeStream.md)

Create a change stream

### [Get-DattoEDRAgentMetricsCount](site/AgentMetric/Get-DattoEDRAgentMetricsCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRAgentMetricsExists](site/AgentMetric/Get-DattoEDRAgentMetricsExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRAgentMetricsFindOne](site/AgentMetric/Get-DattoEDRAgentMetricsFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRAgents](site/Agent/Get-DattoEDRAgents.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRAgentsAgentPolicies](site/Agent/Get-DattoEDRAgentsAgentPolicies.md)

retrieves policies for agent

### [Get-DattoEDRAgentsAmsiKeywords](site/Agent/Get-DattoEDRAgentsAmsiKeywords.md)

retrieves AMSI keywords for agent

### [Get-DattoEDRAgentsChangeStream](site/Agent/Get-DattoEDRAgentsChangeStream.md)

Create a change stream

### [Get-DattoEDRAgentsCompatibilityByType](site/Agent/Get-DattoEDRAgentsCompatibilityByType.md)

retrieves compatibility for agent by type

### [Get-DattoEDRAgentsCount](site/Agent/Get-DattoEDRAgentsCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRAgentsDeviceGroup](site/Agent/Get-DattoEDRAgentsDeviceGroup.md)

Fetches hasOne relation deviceGroup

### [Get-DattoEDRAgentsDownload](site/Agent/Get-DattoEDRAgentsDownload.md)

404 - REMOVED

### [Get-DattoEDRAgentsDownloadUrl](site/Agent/Get-DattoEDRAgentsDownloadUrl.md)

Returns a download url for the specified type and platform

### [Get-DattoEDRAgentsExists](site/Agent/Get-DattoEDRAgentsExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRAgentsExport](site/Agent/Get-DattoEDRAgentsExport.md)

Export device list

### [Get-DattoEDRAgentsFindOne](site/Agent/Get-DattoEDRAgentsFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRAgentsIsActive](site/Agent/Get-DattoEDRAgentsIsActive.md)

Check if agent is alive

### [Get-DattoEDRAgentsPlatforms](site/Agent/Get-DattoEDRAgentsPlatforms.md)

List of agent platforms

### [Get-DattoEDRAgentsPolicies](site/Agent/Get-DattoEDRAgentsPolicies.md)

retrieves policies for agent

### [Get-DattoEDRAgentsPulsewayRemoteSessions](site/Agent/Get-DattoEDRAgentsPulsewayRemoteSessions.md)

Get remote sessions for Pulseway agent

### [Get-DattoEDRAgentsRules](site/Agent/Get-DattoEDRAgentsRules.md)

retrieves rules for agent

### [Get-DattoEDRAgentsScanHistory](site/Agent/Get-DattoEDRAgentsScanHistory.md)

Returns scan history records in an array

### [Get-DattoEDRAgentsSuppressions](site/Agent/Get-DattoEDRAgentsSuppressions.md)

retrieves suppressions for agent

### [Get-DattoEDRAgentStatusMonitorings](site/AgentStatusMonitoring/Get-DattoEDRAgentStatusMonitorings.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRAgentStatusMonitoringsChangeStream](site/AgentStatusMonitoring/Get-DattoEDRAgentStatusMonitoringsChangeStream.md)

Create a change stream

### [Get-DattoEDRAgentStatusMonitoringsCount](site/AgentStatusMonitoring/Get-DattoEDRAgentStatusMonitoringsCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRAgentStatusMonitoringsExists](site/AgentStatusMonitoring/Get-DattoEDRAgentStatusMonitoringsExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRAgentStatusMonitoringsFindOne](site/AgentStatusMonitoring/Get-DattoEDRAgentStatusMonitoringsFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRAgentsTenantSummary](site/Agent/Get-DattoEDRAgentsTenantSummary.md)

Returns tenant summary records in an array

### [Get-DattoEDRAgentsUploadUrl](site/Agent/Get-DattoEDRAgentsUploadUrl.md)

Returns upload urls in an array

### [Get-DattoEDRAgentsVsaRemoteSessions](site/Agent/Get-DattoEDRAgentsVsaRemoteSessions.md)

Get remote sessions for VSA agent

### [Get-DattoEDRAlertDetails](site/AlertDetail/Get-DattoEDRAlertDetails.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRAlertDetailsComments](site/AlertDetail/Get-DattoEDRAlertDetailsComments.md)

Queries comments of AlertDetail / Find a related item by id for comments

### [Get-DattoEDRAlertDetailsCommentsCount](site/AlertDetail/Get-DattoEDRAlertDetailsCommentsCount.md)

Counts comments of AlertDetail

### [Get-DattoEDRAlertDetailsCount](site/AlertDetail/Get-DattoEDRAlertDetailsCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRAlertDetailsExists](site/AlertDetail/Get-DattoEDRAlertDetailsExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRAlertDetailsFindOne](site/AlertDetail/Get-DattoEDRAlertDetailsFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRAlertDetailsResponse](site/AlertDetail/Get-DattoEDRAlertDetailsResponse.md)

Queries response of AlertDetail / Find a related item by id for response

### [Get-DattoEDRAlertDetailsResponseCount](site/AlertDetail/Get-DattoEDRAlertDetailsResponseCount.md)

Counts response of AlertDetail

### [Get-DattoEDRAlertRecommendations](site/AlertRecommendation/Get-DattoEDRAlertRecommendations.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRAlertRecommendationsCount](site/AlertRecommendation/Get-DattoEDRAlertRecommendationsCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRAlertRecommendationsExists](site/AlertRecommendation/Get-DattoEDRAlertRecommendationsExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRAlertRecommendationsFindOne](site/AlertRecommendation/Get-DattoEDRAlertRecommendationsFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRAlerts](site/Alert/Get-DattoEDRAlerts.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRAlertsAll](site/AlertAll/Get-DattoEDRAlertsAll.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRAlertsAllAgent](site/AlertAll/Get-DattoEDRAlertsAllAgent.md)

Fetches hasOne relation agent

### [Get-DattoEDRAlertsAllAgentpolicyassignments](site/AlertAll/Get-DattoEDRAlertsAllAgentpolicyassignments.md)

Queries agentpolicyassignments of AlertAll / Find a related item by id for agentpolicyassignments

### [Get-DattoEDRAlertsAllAgentpolicyassignmentsCount](site/AlertAll/Get-DattoEDRAlertsAllAgentpolicyassignmentsCount.md)

Counts agentpolicyassignments of AlertAll

### [Get-DattoEDRAlertsAllComments](site/AlertAll/Get-DattoEDRAlertsAllComments.md)

Queries comments of AlertAll / Find a related item by id for comments

### [Get-DattoEDRAlertsAllCommentsCount](site/AlertAll/Get-DattoEDRAlertsAllCommentsCount.md)

Counts comments of AlertAll

### [Get-DattoEDRAlertsAllCount](site/AlertAll/Get-DattoEDRAlertsAllCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRAlertsAllExists](site/AlertAll/Get-DattoEDRAlertsAllExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRAlertsAllFindOne](site/AlertAll/Get-DattoEDRAlertsAllFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRAlertsAllResponse](site/AlertAll/Get-DattoEDRAlertsAllResponse.md)

Queries response of AlertAll / Find a related item by id for response

### [Get-DattoEDRAlertsAllResponseCount](site/AlertAll/Get-DattoEDRAlertsAllResponseCount.md)

Counts response of AlertAll

### [Get-DattoEDRAlertsArchive](site/AlertArchive/Get-DattoEDRAlertsArchive.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRAlertsArchiveComments](site/AlertArchive/Get-DattoEDRAlertsArchiveComments.md)

Queries comments of AlertArchive / Find a related item by id for comments

### [Get-DattoEDRAlertsArchiveCommentsCount](site/AlertArchive/Get-DattoEDRAlertsArchiveCommentsCount.md)

Counts comments of AlertArchive

### [Get-DattoEDRAlertsArchiveCount](site/AlertArchive/Get-DattoEDRAlertsArchiveCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRAlertsArchiveExists](site/AlertArchive/Get-DattoEDRAlertsArchiveExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRAlertsArchiveFindOne](site/AlertArchive/Get-DattoEDRAlertsArchiveFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRAlertsArchiveResponse](site/AlertArchive/Get-DattoEDRAlertsArchiveResponse.md)

Queries response of AlertArchive / Find a related item by id for response

### [Get-DattoEDRAlertsArchiveResponseCount](site/AlertArchive/Get-DattoEDRAlertsArchiveResponseCount.md)

Counts response of AlertArchive

### [Get-DattoEDRAlertsComments](site/Alert/Get-DattoEDRAlertsComments.md)

Queries comments of Alert / Find a related item by id for comments

### [Get-DattoEDRAlertsCommentsCount](site/Alert/Get-DattoEDRAlertsCommentsCount.md)

Counts comments of Alert

### [Get-DattoEDRAlertsCount](site/Alert/Get-DattoEDRAlertsCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRAlertsExists](site/Alert/Get-DattoEDRAlertsExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRAlertsFindOne](site/Alert/Get-DattoEDRAlertsFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRAlertSources](site/AlertSource/Get-DattoEDRAlertSources.md)

Fetches alert source list

### [Get-DattoEDRAlertsResponse](site/Alert/Get-DattoEDRAlertsResponse.md)

Queries response of Alert / Find a related item by id for response

### [Get-DattoEDRAlertsResponseCount](site/Alert/Get-DattoEDRAlertsResponseCount.md)

Counts response of Alert

### [Get-DattoEDRAlertsRollbackUi](site/Alert/Get-DattoEDRAlertsRollbackUi.md)

Returns server-computed rollback UI state for a ransomware alert

### [Get-DattoEDRAPIKey](site/Internal/Get-DattoEDRAPIKey.md)

Gets the DattoEDR API token

### [Get-DattoEDRApplications](site/Application/Get-DattoEDRApplications.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRApplicationsChangeStream](site/Application/Get-DattoEDRApplicationsChangeStream.md)

Create a change stream

### [Get-DattoEDRApplicationsCount](site/Application/Get-DattoEDRApplicationsCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRApplicationsExists](site/Application/Get-DattoEDRApplicationsExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRApplicationsFindOne](site/Application/Get-DattoEDRApplicationsFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRAuthenticationK1callback](site/Authentication/Get-DattoEDRAuthenticationK1callback.md)

K1 OAuth callback endpoint

### [Get-DattoEDRAuthenticationK1GroupMappings](site/Authentication/Get-DattoEDRAuthenticationK1GroupMappings.md)

returns k1 group mappings

### [Get-DattoEDRAuthenticationK1Groups](site/Authentication/Get-DattoEDRAuthenticationK1Groups.md)

returns k1 groups

### [Get-DattoEDRAuthenticationK1LoginStatus](site/Authentication/Get-DattoEDRAuthenticationK1LoginStatus.md)

returns true if login with itc is enabled

### [Get-DattoEDRAuthenticationSettings](site/Authentication/Get-DattoEDRAuthenticationSettings.md)

retrieves auth client settings

### [Get-DattoEDRAvExclusions](site/AvExclusion/Get-DattoEDRAvExclusions.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRAvExclusionsChangeStream](site/AvExclusion/Get-DattoEDRAvExclusionsChangeStream.md)

Create a change stream

### [Get-DattoEDRAvExclusionsCount](site/AvExclusion/Get-DattoEDRAvExclusionsCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRAvExclusionsExists](site/AvExclusion/Get-DattoEDRAvExclusionsExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRAvExclusionsFindOne](site/AvExclusion/Get-DattoEDRAvExclusionsFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRAvSubmissions](site/AvSubmission/Get-DattoEDRAvSubmissions.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRAvSubmissionsChangeStream](site/AvSubmission/Get-DattoEDRAvSubmissionsChangeStream.md)

Create a change stream

### [Get-DattoEDRAvSubmissionsCount](site/AvSubmission/Get-DattoEDRAvSubmissionsCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRAvSubmissionsExists](site/AvSubmission/Get-DattoEDRAvSubmissionsExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRAvSubmissionsFindOne](site/AvSubmission/Get-DattoEDRAvSubmissionsFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRAvSubmissionsUploadUrl](site/AvSubmission/Get-DattoEDRAvSubmissionsUploadUrl.md)

Returns a file upload url

### [Get-DattoEDRBaseURI](site/Internal/Get-DattoEDRBaseURI.md)

Shows the DattoEDR base URI

### [Get-DattoEDRBmsConfigurationAccounts](site/BmsConfiguration/Get-DattoEDRBmsConfigurationAccounts.md)

Calls the GET method of the /api/BmsConfiguration/accounts endpoint

### [Get-DattoEDRBmsConfigurationAccounttypes](site/BmsConfiguration/Get-DattoEDRBmsConfigurationAccounttypes.md)

Calls the GET method of the /api/BmsConfiguration/accounttypes endpoint

### [Get-DattoEDRBmsConfigurationCheckConfig](site/BmsConfiguration/Get-DattoEDRBmsConfigurationCheckConfig.md)

Checks current BMI configuration whether it is complete

### [Get-DattoEDRBmsConfigurationCheckConnection](site/BmsConfiguration/Get-DattoEDRBmsConfigurationCheckConnection.md)

Test BMI connection with current configuration

### [Get-DattoEDRBmsConfigurationConfig](site/BmsConfiguration/Get-DattoEDRBmsConfigurationConfig.md)

Fetches BMI configuration

### [Get-DattoEDRBmsConfigurationIssueTypes](site/BmsConfiguration/Get-DattoEDRBmsConfigurationIssueTypes.md)

Calls the GET method of the /api/BmsConfiguration/issueTypes endpoint

### [Get-DattoEDRBmsConfigurationMappingsAccounts](site/BmsConfiguration/Get-DattoEDRBmsConfigurationMappingsAccounts.md)

Calls the GET method of the /api/BmsConfiguration/mappings/accounts endpoint

### [Get-DattoEDRBmsConfigurationMappingsSeverities](site/BmsConfiguration/Get-DattoEDRBmsConfigurationMappingsSeverities.md)

Calls the GET method of the /api/BmsConfiguration/mappings/severities endpoint

### [Get-DattoEDRBmsConfigurationPriorities](site/BmsConfiguration/Get-DattoEDRBmsConfigurationPriorities.md)

Returns list of BMS priorities

### [Get-DattoEDRBmsConfigurationQueueNames](site/BmsConfiguration/Get-DattoEDRBmsConfigurationQueueNames.md)

Calls the GET method of the /api/BmsConfiguration/queueNames endpoint

### [Get-DattoEDRBmsConfigurationSummaryByAccountTypeName](site/BmsConfiguration/Get-DattoEDRBmsConfigurationSummaryByAccountTypeName.md)

Calls the GET method of the /api/BmsConfiguration/summaryByAccountTypeName endpoint

### [Get-DattoEDRBoxAccounts](site/BoxAccount/Get-DattoEDRBoxAccounts.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRBoxAccountsComments](site/BoxAccount/Get-DattoEDRBoxAccountsComments.md)

Queries comments of BoxAccount / Find a related item by id for comments

### [Get-DattoEDRBoxAccountsCommentsCount](site/BoxAccount/Get-DattoEDRBoxAccountsCommentsCount.md)

Counts comments of BoxAccount

### [Get-DattoEDRBoxAccountsCount](site/BoxAccount/Get-DattoEDRBoxAccountsCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRBoxAccountsExists](site/BoxAccount/Get-DattoEDRBoxAccountsExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRBoxAccountsFindOne](site/BoxAccount/Get-DattoEDRBoxAccountsFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRBoxApplications](site/BoxApplication/Get-DattoEDRBoxApplications.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRBoxApplicationsCount](site/BoxApplication/Get-DattoEDRBoxApplicationsCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRBoxApplicationsExists](site/BoxApplication/Get-DattoEDRBoxApplicationsExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRBoxApplicationsFindOne](site/BoxApplication/Get-DattoEDRBoxApplicationsFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRBoxArtifacts](site/BoxArtifact/Get-DattoEDRBoxArtifacts.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRBoxArtifactsCount](site/BoxArtifact/Get-DattoEDRBoxArtifactsCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRBoxArtifactsExists](site/BoxArtifact/Get-DattoEDRBoxArtifactsExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRBoxArtifactsFindOne](site/BoxArtifact/Get-DattoEDRBoxArtifactsFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRBoxAutostarts](site/BoxAutostart/Get-DattoEDRBoxAutostarts.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRBoxAutostartsCount](site/BoxAutostart/Get-DattoEDRBoxAutostartsCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRBoxAutostartsExists](site/BoxAutostart/Get-DattoEDRBoxAutostartsExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRBoxAutostartsFindOne](site/BoxAutostart/Get-DattoEDRBoxAutostartsFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRBoxConnections](site/BoxConnection/Get-DattoEDRBoxConnections.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRBoxConnectionsChangeStream](site/BoxConnection/Get-DattoEDRBoxConnectionsChangeStream.md)

Create a change stream

### [Get-DattoEDRBoxConnectionsCount](site/BoxConnection/Get-DattoEDRBoxConnectionsCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRBoxConnectionsExists](site/BoxConnection/Get-DattoEDRBoxConnectionsExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRBoxConnectionsFindOne](site/BoxConnection/Get-DattoEDRBoxConnectionsFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRBoxDrivers](site/BoxDriver/Get-DattoEDRBoxDrivers.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRBoxDriversCount](site/BoxDriver/Get-DattoEDRBoxDriversCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRBoxDriversExists](site/BoxDriver/Get-DattoEDRBoxDriversExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRBoxDriversFindOne](site/BoxDriver/Get-DattoEDRBoxDriversFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRBoxes](site/Box/Get-DattoEDRBoxes.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRBoxesChangeStream](site/Box/Get-DattoEDRBoxesChangeStream.md)

Create a change stream

### [Get-DattoEDRBoxesCount](site/Box/Get-DattoEDRBoxesCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRBoxesExists](site/Box/Get-DattoEDRBoxesExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRBoxesFindOne](site/Box/Get-DattoEDRBoxesFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRBoxesTarget](site/Box/Get-DattoEDRBoxesTarget.md)

Fetches belongsTo relation target

### [Get-DattoEDRBoxesTargetArchive](site/Box/Get-DattoEDRBoxesTargetArchive.md)

Fetches belongsTo relation targetArchive

### [Get-DattoEDRBoxesUser](site/Box/Get-DattoEDRBoxesUser.md)

Fetches belongsTo relation user

### [Get-DattoEDRBoxExtensions](site/BoxExtension/Get-DattoEDRBoxExtensions.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRBoxExtensionsCount](site/BoxExtension/Get-DattoEDRBoxExtensionsCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRBoxExtensionsExists](site/BoxExtension/Get-DattoEDRBoxExtensionsExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRBoxExtensionsFindOne](site/BoxExtension/Get-DattoEDRBoxExtensionsFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRBoxHosts](site/BoxHost/Get-DattoEDRBoxHosts.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRBoxHostsComments](site/BoxHost/Get-DattoEDRBoxHostsComments.md)

Queries comments of BoxHost / Find a related item by id for comments

### [Get-DattoEDRBoxHostsCommentsCount](site/BoxHost/Get-DattoEDRBoxHostsCommentsCount.md)

Counts comments of BoxHost

### [Get-DattoEDRBoxHostsCount](site/BoxHost/Get-DattoEDRBoxHostsCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRBoxHostsExists](site/BoxHost/Get-DattoEDRBoxHostsExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRBoxHostsFindOne](site/BoxHost/Get-DattoEDRBoxHostsFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRBoxMemscans](site/BoxMemscan/Get-DattoEDRBoxMemscans.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRBoxMemscansChangeStream](site/BoxMemscan/Get-DattoEDRBoxMemscansChangeStream.md)

Create a change stream

### [Get-DattoEDRBoxMemscansComments](site/BoxMemscan/Get-DattoEDRBoxMemscansComments.md)

Queries comments of BoxMemscan / Find a related item by id for comments

### [Get-DattoEDRBoxMemscansCommentsCount](site/BoxMemscan/Get-DattoEDRBoxMemscansCommentsCount.md)

Counts comments of BoxMemscan

### [Get-DattoEDRBoxMemscansCount](site/BoxMemscan/Get-DattoEDRBoxMemscansCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRBoxMemscansExists](site/BoxMemscan/Get-DattoEDRBoxMemscansExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRBoxMemscansFindOne](site/BoxMemscan/Get-DattoEDRBoxMemscansFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRBoxModules](site/BoxModule/Get-DattoEDRBoxModules.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRBoxModulesCount](site/BoxModule/Get-DattoEDRBoxModulesCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRBoxModulesExists](site/BoxModule/Get-DattoEDRBoxModulesExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRBoxModulesFindOne](site/BoxModule/Get-DattoEDRBoxModulesFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRBoxProcesses](site/BoxProcess/Get-DattoEDRBoxProcesses.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRBoxProcessesCount](site/BoxProcess/Get-DattoEDRBoxProcessesCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRBoxProcessesExists](site/BoxProcess/Get-DattoEDRBoxProcessesExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRBoxProcessesFindOne](site/BoxProcess/Get-DattoEDRBoxProcessesFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRBoxScripts](site/BoxScript/Get-DattoEDRBoxScripts.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRBoxScriptsCount](site/BoxScript/Get-DattoEDRBoxScriptsCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRBoxScriptsExists](site/BoxScript/Get-DattoEDRBoxScriptsExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRBoxScriptsFindOne](site/BoxScript/Get-DattoEDRBoxScriptsFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRControllers](site/Controller/Get-DattoEDRControllers.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRControllersChangeStream](site/Controller/Get-DattoEDRControllersChangeStream.md)

Create a change stream

### [Get-DattoEDRControllersCount](site/Controller/Get-DattoEDRControllersCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRControllersExists](site/Controller/Get-DattoEDRControllersExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRControllersFindOne](site/Controller/Get-DattoEDRControllersFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRDashboardData](site/DashboardData/Get-DattoEDRDashboardData.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRDashboardDataAgentStatusDailyTrackingInfo](site/DashboardData/Get-DattoEDRDashboardDataAgentStatusDailyTrackingInfo.md)

get agent status daily tracking info

### [Get-DattoEDRDashboardDataAgentStatusHourlyTrackingInfo](site/DashboardData/Get-DattoEDRDashboardDataAgentStatusHourlyTrackingInfo.md)

get agent status tracking info

### [Get-DattoEDRDashboardDataAlertSourceTypeDailyTrackingInfo](site/DashboardData/Get-DattoEDRDashboardDataAlertSourceTypeDailyTrackingInfo.md)

get alert source type daily tracking info

### [Get-DattoEDRDashboardDataAlertSourceTypeHourlyTrackingInfo](site/DashboardData/Get-DattoEDRDashboardDataAlertSourceTypeHourlyTrackingInfo.md)

get alert source type tracking info

### [Get-DattoEDRDashboardDataCount](site/DashboardData/Get-DattoEDRDashboardDataCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRDashboardDataExists](site/DashboardData/Get-DattoEDRDashboardDataExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRDashboardDataFindOne](site/DashboardData/Get-DattoEDRDashboardDataFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRDashboardDataHistoricalTrackingInfo](site/DashboardData/Get-DattoEDRDashboardDataHistoricalTrackingInfo.md)

get historical tracking info

### [Get-DattoEDRDashboardDataLicenseStatusTrackingInfo](site/DashboardData/Get-DattoEDRDashboardDataLicenseStatusTrackingInfo.md)

get license status tracking info

### [Get-DattoEDRDeviceGroups](site/DeviceGroup/Get-DattoEDRDeviceGroups.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRDeviceGroupsChangeStream](site/DeviceGroup/Get-DattoEDRDeviceGroupsChangeStream.md)

Create a change stream

### [Get-DattoEDRDeviceGroupsCount](site/DeviceGroup/Get-DattoEDRDeviceGroupsCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRDeviceGroupsExists](site/DeviceGroup/Get-DattoEDRDeviceGroupsExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRDeviceGroupsFindOne](site/DeviceGroup/Get-DattoEDRDeviceGroupsFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDREdrAiAssists](site/EdrAiAssist/Get-DattoEDREdrAiAssists.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDREdrAiAssistsChangeStream](site/EdrAiAssist/Get-DattoEDREdrAiAssistsChangeStream.md)

Create a change stream

### [Get-DattoEDREdrAiAssistsCount](site/EdrAiAssist/Get-DattoEDREdrAiAssistsCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDREdrAiAssistsExists](site/EdrAiAssist/Get-DattoEDREdrAiAssistsExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDREdrAiAssistsFindOne](site/EdrAiAssist/Get-DattoEDREdrAiAssistsFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRExtensionGlobalVariables](site/ExtensionGlobalVariable/Get-DattoEDRExtensionGlobalVariables.md)

Find all instances of global variables with value columns decrypted / Find a model instance by {{id}} from the data source

### [Get-DattoEDRExtensionGlobalVariablesChangeStream](site/ExtensionGlobalVariable/Get-DattoEDRExtensionGlobalVariablesChangeStream.md)

Create a change stream

### [Get-DattoEDRExtensionGlobalVariablesCount](site/ExtensionGlobalVariable/Get-DattoEDRExtensionGlobalVariablesCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRExtensionGlobalVariablesExists](site/ExtensionGlobalVariable/Get-DattoEDRExtensionGlobalVariablesExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRExtensionGlobalVariablesFindOne](site/ExtensionGlobalVariable/Get-DattoEDRExtensionGlobalVariablesFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRExtensionResponseDetails](site/ExtensionResponseDetail/Get-DattoEDRExtensionResponseDetails.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRExtensionResponseDetailsChangeStream](site/ExtensionResponseDetail/Get-DattoEDRExtensionResponseDetailsChangeStream.md)

Create a change stream

### [Get-DattoEDRExtensionResponseDetailsCount](site/ExtensionResponseDetail/Get-DattoEDRExtensionResponseDetailsCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRExtensionResponseDetailsExists](site/ExtensionResponseDetail/Get-DattoEDRExtensionResponseDetailsExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRExtensionResponseDetailsExtension](site/ExtensionResponseDetail/Get-DattoEDRExtensionResponseDetailsExtension.md)

Fetches belongsTo relation extension

### [Get-DattoEDRExtensionResponseDetailsExtensionVersion](site/ExtensionResponseDetail/Get-DattoEDRExtensionResponseDetailsExtensionVersion.md)

Fetches belongsTo relation extensionVersion

### [Get-DattoEDRExtensionResponseDetailsFindOne](site/ExtensionResponseDetail/Get-DattoEDRExtensionResponseDetailsFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRExtensionResponseQueueDetails](site/ExtensionResponseQueueDetail/Get-DattoEDRExtensionResponseQueueDetails.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRExtensionResponseQueueDetailsChangeStream](site/ExtensionResponseQueueDetail/Get-DattoEDRExtensionResponseQueueDetailsChangeStream.md)

Create a change stream

### [Get-DattoEDRExtensionResponseQueueDetailsCount](site/ExtensionResponseQueueDetail/Get-DattoEDRExtensionResponseQueueDetailsCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRExtensionResponseQueueDetailsExists](site/ExtensionResponseQueueDetail/Get-DattoEDRExtensionResponseQueueDetailsExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRExtensionResponseQueueDetailsFindOne](site/ExtensionResponseQueueDetail/Get-DattoEDRExtensionResponseQueueDetailsFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRExtensionResponseQueues](site/ExtensionResponseQueue/Get-DattoEDRExtensionResponseQueues.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRExtensionResponseQueuesChangeStream](site/ExtensionResponseQueue/Get-DattoEDRExtensionResponseQueuesChangeStream.md)

Create a change stream

### [Get-DattoEDRExtensionResponseQueuesCount](site/ExtensionResponseQueue/Get-DattoEDRExtensionResponseQueuesCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRExtensionResponseQueuesExists](site/ExtensionResponseQueue/Get-DattoEDRExtensionResponseQueuesExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRExtensionResponseQueuesFindOne](site/ExtensionResponseQueue/Get-DattoEDRExtensionResponseQueuesFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRExtensionResponses](site/ExtensionResponse/Get-DattoEDRExtensionResponses.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRExtensionResponsesChangeStream](site/ExtensionResponse/Get-DattoEDRExtensionResponsesChangeStream.md)

Create a change stream

### [Get-DattoEDRExtensionResponsesCount](site/ExtensionResponse/Get-DattoEDRExtensionResponsesCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRExtensionResponsesExists](site/ExtensionResponse/Get-DattoEDRExtensionResponsesExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRExtensionResponsesExtension](site/ExtensionResponse/Get-DattoEDRExtensionResponsesExtension.md)

Fetches belongsTo relation extension

### [Get-DattoEDRExtensionResponsesExtensionVersion](site/ExtensionResponse/Get-DattoEDRExtensionResponsesExtensionVersion.md)

Fetches belongsTo relation extensionVersion

### [Get-DattoEDRExtensionResponsesFindOne](site/ExtensionResponse/Get-DattoEDRExtensionResponsesFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRExtensionResults](site/ExtensionResult/Get-DattoEDRExtensionResults.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRExtensionResultsCount](site/ExtensionResult/Get-DattoEDRExtensionResultsCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRExtensionResultsExists](site/ExtensionResult/Get-DattoEDRExtensionResultsExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRExtensionResultsExtension](site/ExtensionResult/Get-DattoEDRExtensionResultsExtension.md)

Fetches belongsTo relation extension

### [Get-DattoEDRExtensionResultsExtensionVersion](site/ExtensionResult/Get-DattoEDRExtensionResultsExtensionVersion.md)

Fetches belongsTo relation extensionVersion

### [Get-DattoEDRExtensionResultsFindOne](site/ExtensionResult/Get-DattoEDRExtensionResultsFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRExtensions](site/Extension/Get-DattoEDRExtensions.md)

Calls the GET method of the /api/Extensions endpoint / Calls the GET method of the /api/Extensions/{id} endpoint

### [Get-DattoEDRExtensionsAuthor](site/Extension/Get-DattoEDRExtensionsAuthor.md)

Fetches belongsTo relation author

### [Get-DattoEDRExtensionsCount](site/Extension/Get-DattoEDRExtensionsCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRExtensionsEditor](site/Extension/Get-DattoEDRExtensionsEditor.md)

Fetches belongsTo relation editor

### [Get-DattoEDRExtensionsExists](site/Extension/Get-DattoEDRExtensionsExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRExtensionsVersions](site/Extension/Get-DattoEDRExtensionsVersions.md)

Queries versions of Extension / Find a related item by id for versions

### [Get-DattoEDRExtensionsVersionsCount](site/Extension/Get-DattoEDRExtensionsVersionsCount.md)

Counts versions of Extension

### [Get-DattoEDRExtensionVersions](site/ExtensionVersion/Get-DattoEDRExtensionVersions.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRExtensionVersionsAuthor](site/ExtensionVersion/Get-DattoEDRExtensionVersionsAuthor.md)

Fetches belongsTo relation author

### [Get-DattoEDRExtensionVersionsCount](site/ExtensionVersion/Get-DattoEDRExtensionVersionsCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRExtensionVersionsExists](site/ExtensionVersion/Get-DattoEDRExtensionVersionsExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRExtensionVersionsExtension](site/ExtensionVersion/Get-DattoEDRExtensionVersionsExtension.md)

Fetches belongsTo relation extension

### [Get-DattoEDRExtensionVersionsFindOne](site/ExtensionVersion/Get-DattoEDRExtensionVersionsFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRExtensionVersionsResults](site/ExtensionVersion/Get-DattoEDRExtensionVersionsResults.md)

Queries results of ExtensionVersion / Find a related item by id for results

### [Get-DattoEDRExtensionVersionsResultsCount](site/ExtensionVersion/Get-DattoEDRExtensionVersionsResultsCount.md)

Counts results of ExtensionVersion

### [Get-DattoEDRFileDwellTimes](site/FileDwellTime/Get-DattoEDRFileDwellTimes.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRFileDwellTimesCount](site/FileDwellTime/Get-DattoEDRFileDwellTimesCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRFileDwellTimesExists](site/FileDwellTime/Get-DattoEDRFileDwellTimesExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRFileDwellTimesFindOne](site/FileDwellTime/Get-DattoEDRFileDwellTimesFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRFileDwellTimesKpis](site/FileDwellTime/Get-DattoEDRFileDwellTimesKpis.md)

Fetches Dwell Time KPIs

### [Get-DattoEDRFileRepLocals](site/FileRepLocal/Get-DattoEDRFileRepLocals.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRFileRepLocalsCount](site/FileRepLocal/Get-DattoEDRFileRepLocalsCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRFileRepLocalsDownloadUrl](site/FileRepLocal/Get-DattoEDRFileRepLocalsDownloadUrl.md)

Returns a download url for the file

### [Get-DattoEDRFileRepLocalsExists](site/FileRepLocal/Get-DattoEDRFileRepLocalsExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRFileRepLocalsFindOne](site/FileRepLocal/Get-DattoEDRFileRepLocalsFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRFileRepLocalsRetrieved](site/FileRepLocal/Get-DattoEDRFileRepLocalsRetrieved.md)

Checks if a file has been retrieved

### [Get-DattoEDRFileReps](site/FileRep/Get-DattoEDRFileReps.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRFileRepsCount](site/FileRep/Get-DattoEDRFileRepsCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRFileRepsExists](site/FileRep/Get-DattoEDRFileRepsExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRFileRepsFindOne](site/FileRep/Get-DattoEDRFileRepsFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRFlags](site/Flag/Get-DattoEDRFlags.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRFlagsChangeStream](site/Flag/Get-DattoEDRFlagsChangeStream.md)

Create a change stream

### [Get-DattoEDRFlagsCount](site/Flag/Get-DattoEDRFlagsCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRFlagsExists](site/Flag/Get-DattoEDRFlagsExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRFlagsFindOne](site/Flag/Get-DattoEDRFlagsFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRHeadersAuthorization](site/System/Get-DattoEDRHeadersAuthorization.md)

Calls the GET method of the /api/headers/authorization endpoint

### [Get-DattoEDRHeadersExample](site/System/Get-DattoEDRHeadersExample.md)

Calls the GET method of the /api/headers/example endpoint

### [Get-DattoEDRIntegrations](site/Integration/Get-DattoEDRIntegrations.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRIntegrationsChangeStream](site/Integration/Get-DattoEDRIntegrationsChangeStream.md)

Create a change stream

### [Get-DattoEDRIntegrationsCount](site/Integration/Get-DattoEDRIntegrationsCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRIntegrationsExists](site/Integration/Get-DattoEDRIntegrationsExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRIntegrationsFindOne](site/Integration/Get-DattoEDRIntegrationsFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRJobsFetch](site/System/Get-DattoEDRJobsFetch.md)

Fetches a job by name

### [Get-DattoEDRJobsQsizesByState](site/System/Get-DattoEDRJobsQsizesByState.md)

Gets job queue sizes by state

### [Get-DattoEDRLicense](site/License/Get-DattoEDRLicense.md)

Retrieves license information

### [Get-DattoEDRLicenseAllocationTrackingHistory](site/LicenseAllocationTrackingHistory/Get-DattoEDRLicenseAllocationTrackingHistory.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRLicenseAllocationTrackingHistoryAgent](site/LicenseAllocationTrackingHistory/Get-DattoEDRLicenseAllocationTrackingHistoryAgent.md)

Fetches belongsTo relation agent

### [Get-DattoEDRLicenseAllocationTrackingHistoryCount](site/LicenseAllocationTrackingHistory/Get-DattoEDRLicenseAllocationTrackingHistoryCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRLicenseAllocationTrackingHistoryExists](site/LicenseAllocationTrackingHistory/Get-DattoEDRLicenseAllocationTrackingHistoryExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRLicenseAllocationTrackingHistoryFindOne](site/LicenseAllocationTrackingHistory/Get-DattoEDRLicenseAllocationTrackingHistoryFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRLicenseRmm](site/License/Get-DattoEDRLicenseRmm.md)

Retrieves RMM metadata

### [Get-DattoEDRLocationDetails](site/LocationDetail/Get-DattoEDRLocationDetails.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRLocationDetailsAgents](site/LocationDetail/Get-DattoEDRLocationDetailsAgents.md)

Queries agents of LocationDetail / Find a related item by id for agents

### [Get-DattoEDRLocationDetailsAgentsCount](site/LocationDetail/Get-DattoEDRLocationDetailsAgentsCount.md)

Counts agents of LocationDetail

### [Get-DattoEDRLocationDetailsChangeStream](site/LocationDetail/Get-DattoEDRLocationDetailsChangeStream.md)

Create a change stream

### [Get-DattoEDRLocationDetailsCount](site/LocationDetail/Get-DattoEDRLocationDetailsCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRLocationDetailsExists](site/LocationDetail/Get-DattoEDRLocationDetailsExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRLocationDetailsFindOne](site/LocationDetail/Get-DattoEDRLocationDetailsFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRLocationDetailsOrganization](site/LocationDetail/Get-DattoEDRLocationDetailsOrganization.md)

Fetches belongsTo relation organization

### [Get-DattoEDRLocations](site/Location/Get-DattoEDRLocations.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRLocationsAgents](site/Location/Get-DattoEDRLocationsAgents.md)

Queries agents of Location / Find a related item by id for agents

### [Get-DattoEDRLocationsAgentsCount](site/Location/Get-DattoEDRLocationsAgentsCount.md)

Counts agents of Location

### [Get-DattoEDRLocationsChangeStream](site/Location/Get-DattoEDRLocationsChangeStream.md)

Create a change stream

### [Get-DattoEDRLocationsCount](site/Location/Get-DattoEDRLocationsCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRLocationsExists](site/Location/Get-DattoEDRLocationsExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRLocationsFindOne](site/Location/Get-DattoEDRLocationsFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRLocationsOrganization](site/Location/Get-DattoEDRLocationsOrganization.md)

Fetches belongsTo relation organization

### [Get-DattoEDRLocationsPolicyAssignments](site/Location/Get-DattoEDRLocationsPolicyAssignments.md)

Calls the GET method of the /api/Locations/{id}/policyAssignments endpoint

### [Get-DattoEDRLocationsSecurityInsights](site/Location/Get-DattoEDRLocationsSecurityInsights.md)

Get latest security insights for a location

### [Get-DattoEDRLocationsSecurityInsightsHistory](site/Location/Get-DattoEDRLocationsSecurityInsightsHistory.md)

Get security insights history for a location

### [Get-DattoEDRLocationsUploadUrl](site/Location/Get-DattoEDRLocationsUploadUrl.md)

Returns survey upload urls in an array

### [Get-DattoEDRModuleSettings](site/Internal/Get-DattoEDRModuleSettings.md)

Gets the saved DattoEDR configuration settings

### [Get-DattoEDROrganizationDetails](site/OrganizationDetail/Get-DattoEDROrganizationDetails.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDROrganizationDetailsChangeStream](site/OrganizationDetail/Get-DattoEDROrganizationDetailsChangeStream.md)

Create a change stream

### [Get-DattoEDROrganizationDetailsCount](site/OrganizationDetail/Get-DattoEDROrganizationDetailsCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDROrganizationDetailsExists](site/OrganizationDetail/Get-DattoEDROrganizationDetailsExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDROrganizationDetailsFindOne](site/OrganizationDetail/Get-DattoEDROrganizationDetailsFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDROrganizationDetailsLocations](site/OrganizationDetail/Get-DattoEDROrganizationDetailsLocations.md)

Queries locations of OrganizationDetail / Find a related item by id for locations

### [Get-DattoEDROrganizationDetailsLocationsCount](site/OrganizationDetail/Get-DattoEDROrganizationDetailsLocationsCount.md)

Counts locations of OrganizationDetail

### [Get-DattoEDROrganizations](site/Organization/Get-DattoEDROrganizations.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDROrganizationsChangeStream](site/Organization/Get-DattoEDROrganizationsChangeStream.md)

Create a change stream

### [Get-DattoEDROrganizationsCount](site/Organization/Get-DattoEDROrganizationsCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDROrganizationsExists](site/Organization/Get-DattoEDROrganizationsExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDROrganizationsFindOne](site/Organization/Get-DattoEDROrganizationsFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDROrganizationsLocations](site/Organization/Get-DattoEDROrganizationsLocations.md)

Queries locations of Organization / Find a related item by id for locations

### [Get-DattoEDROrganizationsLocationsCount](site/Organization/Get-DattoEDROrganizationsLocationsCount.md)

Counts locations of Organization

### [Get-DattoEDROrganizationsPolicyAssignments](site/Organization/Get-DattoEDROrganizationsPolicyAssignments.md)

Calls the GET method of the /api/Organizations/{id}/policyAssignments endpoint

### [Get-DattoEDROrganizationsSyncByPlatform](site/Organization/Get-DattoEDROrganizationsSyncByPlatform.md)

Platform enum values: rmm, vsa

### [Get-DattoEDRPersonalAccessTokens](site/PersonalAccessToken/Get-DattoEDRPersonalAccessTokens.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRPersonalAccessTokensCount](site/PersonalAccessToken/Get-DattoEDRPersonalAccessTokensCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRPersonalAccessTokensExists](site/PersonalAccessToken/Get-DattoEDRPersonalAccessTokensExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRPersonalAccessTokensFindOne](site/PersonalAccessToken/Get-DattoEDRPersonalAccessTokensFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRPersonalAccessTokensUser](site/PersonalAccessToken/Get-DattoEDRPersonalAccessTokensUser.md)

Fetches belongsTo relation user

### [Get-DattoEDRPing](site/System/Get-DattoEDRPing.md)

Calls the GET method of the /ping endpoint

### [Get-DattoEDRPolicies](site/Policy/Get-DattoEDRPolicies.md)

Calls the GET method of the /api/Policies endpoint / Calls the GET method of the /api/Policies/{id} endpoint

### [Get-DattoEDRPoliciesAssignmentCount](site/Policy/Get-DattoEDRPoliciesAssignmentCount.md)

Calls the GET method of the /api/Policies/{id}/assignmentCount endpoint

### [Get-DattoEDRPoliciesAvThreatCategories](site/Policy/Get-DattoEDRPoliciesAvThreatCategories.md)

Calls the GET method of the /api/Policies/getAvThreatCategories endpoint

### [Get-DattoEDRPoliciesCount](site/Policy/Get-DattoEDRPoliciesCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRPoliciesDefaultData](site/Policy/Get-DattoEDRPoliciesDefaultData.md)

Calls the GET method of the /api/Policies/getDefaultData endpoint

### [Get-DattoEDRPoliciesDnsSecureCategories](site/Policy/Get-DattoEDRPoliciesDnsSecureCategories.md)

Calls the GET method of the /api/Policies/getDnsSecureCategories endpoint

### [Get-DattoEDRPoliciesExists](site/Policy/Get-DattoEDRPoliciesExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRPoliciesFindOne](site/Policy/Get-DattoEDRPoliciesFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRPoliciesScheduledScanJob](site/Policy/Get-DattoEDRPoliciesScheduledScanJob.md)

Queries scheduledScanJob of Policy / Find a related item by id for scheduledScanJob

### [Get-DattoEDRPoliciesScheduledScanJobCount](site/Policy/Get-DattoEDRPoliciesScheduledScanJobCount.md)

Counts scheduledScanJob of Policy

### [Get-DattoEDRPolicyDetails](site/PolicyDetail/Get-DattoEDRPolicyDetails.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRPolicyDetailsChangeStream](site/PolicyDetail/Get-DattoEDRPolicyDetailsChangeStream.md)

Create a change stream

### [Get-DattoEDRPolicyDetailsCount](site/PolicyDetail/Get-DattoEDRPolicyDetailsCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRPolicyDetailsExists](site/PolicyDetail/Get-DattoEDRPolicyDetailsExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRPolicyDetailsFindOne](site/PolicyDetail/Get-DattoEDRPolicyDetailsFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRPolicyDetailsScheduledScanJob](site/PolicyDetail/Get-DattoEDRPolicyDetailsScheduledScanJob.md)

Queries scheduledScanJob of PolicyDetail / Find a related item by id for scheduledScanJob

### [Get-DattoEDRPolicyDetailsScheduledScanJobCount](site/PolicyDetail/Get-DattoEDRPolicyDetailsScheduledScanJobCount.md)

Counts scheduledScanJob of PolicyDetail

### [Get-DattoEDRPsaConfigurationAccounts](site/PsaConfiguration/Get-DattoEDRPsaConfigurationAccounts.md)

Calls the GET method of the /api/PsaConfiguration/accounts endpoint

### [Get-DattoEDRPsaConfigurationAccountStatus](site/PsaConfiguration/Get-DattoEDRPsaConfigurationAccountStatus.md)

Calls the GET method of the /api/PsaConfiguration/accountStatus endpoint

### [Get-DattoEDRPsaConfigurationAlertFields](site/PsaConfiguration/Get-DattoEDRPsaConfigurationAlertFields.md)

Calls the GET method of the /api/PsaConfiguration/alertFields endpoint

### [Get-DattoEDRPsaConfigurationCheckConfig](site/PsaConfiguration/Get-DattoEDRPsaConfigurationCheckConfig.md)

Checks current PSA configuration whether it is complete

### [Get-DattoEDRPsaConfigurationCheckConnection](site/PsaConfiguration/Get-DattoEDRPsaConfigurationCheckConnection.md)

Test PSA connection with current configuration

### [Get-DattoEDRPsaConfigurationConfig](site/PsaConfiguration/Get-DattoEDRPsaConfigurationConfig.md)

Fetches PSA configuration

### [Get-DattoEDRPsaConfigurationIssueTypes](site/PsaConfiguration/Get-DattoEDRPsaConfigurationIssueTypes.md)

Calls the GET method of the /api/PsaConfiguration/issueTypes endpoint

### [Get-DattoEDRPsaConfigurationMappingsAccounts](site/PsaConfiguration/Get-DattoEDRPsaConfigurationMappingsAccounts.md)

Calls the GET method of the /api/PsaConfiguration/mappings/accounts endpoint

### [Get-DattoEDRPsaConfigurationMappingsAlerts](site/PsaConfiguration/Get-DattoEDRPsaConfigurationMappingsAlerts.md)

Calls the GET method of the /api/PsaConfiguration/mappings/alerts endpoint

### [Get-DattoEDRPsaConfigurationMappingsSeverities](site/PsaConfiguration/Get-DattoEDRPsaConfigurationMappingsSeverities.md)

Calls the GET method of the /api/PsaConfiguration/mappings/severities endpoint

### [Get-DattoEDRPsaConfigurationNotePublishTypes](site/PsaConfiguration/Get-DattoEDRPsaConfigurationNotePublishTypes.md)

Calls the GET method of the /api/PsaConfiguration/notePublishTypes endpoint

### [Get-DattoEDRPsaConfigurationNoteTypes](site/PsaConfiguration/Get-DattoEDRPsaConfigurationNoteTypes.md)

Calls the GET method of the /api/PsaConfiguration/noteTypes endpoint

### [Get-DattoEDRPsaConfigurationPriorities](site/PsaConfiguration/Get-DattoEDRPsaConfigurationPriorities.md)

Returns list of PSA priorities

### [Get-DattoEDRPsaConfigurationQueueNames](site/PsaConfiguration/Get-DattoEDRPsaConfigurationQueueNames.md)

Calls the GET method of the /api/PsaConfiguration/queueNames endpoint

### [Get-DattoEDRPsaConfigurationSeverities](site/PsaConfiguration/Get-DattoEDRPsaConfigurationSeverities.md)

Returns list of EDR severities

### [Get-DattoEDRPsaConfigurationTicketStatus](site/PsaConfiguration/Get-DattoEDRPsaConfigurationTicketStatus.md)

Calls the GET method of the /api/PsaConfiguration/ticketStatus endpoint

### [Get-DattoEDRPsaConfigurationUserDefinedFields](site/PsaConfiguration/Get-DattoEDRPsaConfigurationUserDefinedFields.md)

Calls the GET method of the /api/PsaConfiguration/userDefinedFields endpoint

### [Get-DattoEDRPulsewayConfigurationCheckConnection](site/PulsewayConfiguration/Get-DattoEDRPulsewayConfigurationCheckConnection.md)

Test PSA connection with current configuration

### [Get-DattoEDRPulsewayConfigurationConfig](site/PulsewayConfiguration/Get-DattoEDRPulsewayConfigurationConfig.md)

Fetches PULSEWAY configuration

### [Get-DattoEDRPulsewayConfigurationDisconnect](site/PulsewayConfiguration/Get-DattoEDRPulsewayConfigurationDisconnect.md)

Disconnects PULSEWAY integration

### [Get-DattoEDRPulsewayConfigurationServerUrl](site/PulsewayConfiguration/Get-DattoEDRPulsewayConfigurationServerUrl.md)

Fetches PULSEWAY server domain

### [Get-DattoEDRQuarantinedFiles](site/QuarantinedFile/Get-DattoEDRQuarantinedFiles.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRQuarantinedFilesChangeStream](site/QuarantinedFile/Get-DattoEDRQuarantinedFilesChangeStream.md)

Create a change stream

### [Get-DattoEDRQuarantinedFilesCount](site/QuarantinedFile/Get-DattoEDRQuarantinedFilesCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRQuarantinedFilesExists](site/QuarantinedFile/Get-DattoEDRQuarantinedFilesExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRQuarantinedFilesFindOne](site/QuarantinedFile/Get-DattoEDRQuarantinedFilesFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRQuarantinedFilesUpdateddBy](site/QuarantinedFile/Get-DattoEDRQuarantinedFilesUpdateddBy.md)

Fetches belongsTo relation updateddBy

### [Get-DattoEDRReports](site/Report/Get-DattoEDRReports.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRReportsChangeStream](site/Report/Get-DattoEDRReportsChangeStream.md)

Create a change stream

### [Get-DattoEDRReportsCount](site/Report/Get-DattoEDRReportsCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRReportsDownload](site/Report/Get-DattoEDRReportsDownload.md)

downloads CSV data for a report

### [Get-DattoEDRReportsDownloadFromS3](site/Report/Get-DattoEDRReportsDownloadFromS3.md)

downloads CSV data for a report

### [Get-DattoEDRReportsExists](site/Report/Get-DattoEDRReportsExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRReportsFindOne](site/Report/Get-DattoEDRReportsFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRReportsRenderByReportId](site/Report/Get-DattoEDRReportsRenderByReportId.md)

renders report

### [Get-DattoEDRResponseOverride](site/ResponseOverride/Get-DattoEDRResponseOverride.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRResponseOverrideChangeStream](site/ResponseOverride/Get-DattoEDRResponseOverrideChangeStream.md)

Create a change stream

### [Get-DattoEDRResponseOverrideCount](site/ResponseOverride/Get-DattoEDRResponseOverrideCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRResponseOverrideExists](site/ResponseOverride/Get-DattoEDRResponseOverrideExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRResponseOverrideFindOne](site/ResponseOverride/Get-DattoEDRResponseOverrideFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRResponseOverrideList](site/ResponseOverrideList/Get-DattoEDRResponseOverrideList.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRResponseOverrideListCount](site/ResponseOverrideList/Get-DattoEDRResponseOverrideListCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRResponseOverrideListExists](site/ResponseOverrideList/Get-DattoEDRResponseOverrideListExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRResponseOverrideListFindOne](site/ResponseOverrideList/Get-DattoEDRResponseOverrideListFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRResponseOverridePolicy](site/ResponseOverride/Get-DattoEDRResponseOverridePolicy.md)

Fetches belongsTo relation policy

### [Get-DattoEDRResponseOverrideRule](site/ResponseOverride/Get-DattoEDRResponseOverrideRule.md)

Fetches belongsTo relation rule

### [Get-DattoEDRRoles](site/Role/Get-DattoEDRRoles.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRRolesChangeStream](site/Role/Get-DattoEDRRolesChangeStream.md)

Create a change stream

### [Get-DattoEDRRolesCount](site/Role/Get-DattoEDRRolesCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRRolesExists](site/Role/Get-DattoEDRRolesExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRRolesFindOne](site/Role/Get-DattoEDRRolesFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRRolesPrincipals](site/Role/Get-DattoEDRRolesPrincipals.md)

Queries principals of role / Find a related item by id for principals

### [Get-DattoEDRRolesPrincipalsCount](site/Role/Get-DattoEDRRolesPrincipalsCount.md)

Counts principals of role

### [Get-DattoEDRRollbackFromAlertTrackings](site/RollbackFromAlertTracking/Get-DattoEDRRollbackFromAlertTrackings.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRRollbackFromAlertTrackingsChangeStream](site/RollbackFromAlertTracking/Get-DattoEDRRollbackFromAlertTrackingsChangeStream.md)

Create a change stream

### [Get-DattoEDRRollbackFromAlertTrackingsCount](site/RollbackFromAlertTracking/Get-DattoEDRRollbackFromAlertTrackingsCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRRollbackFromAlertTrackingsExists](site/RollbackFromAlertTracking/Get-DattoEDRRollbackFromAlertTrackingsExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRRollbackFromAlertTrackingsFindOne](site/RollbackFromAlertTracking/Get-DattoEDRRollbackFromAlertTrackingsFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRRuleActions](site/RuleAction/Get-DattoEDRRuleActions.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRRuleActionsAuthor](site/RuleAction/Get-DattoEDRRuleActionsAuthor.md)

Fetches belongsTo relation author

### [Get-DattoEDRRuleActionsChangeStream](site/RuleAction/Get-DattoEDRRuleActionsChangeStream.md)

Create a change stream

### [Get-DattoEDRRuleActionsCount](site/RuleAction/Get-DattoEDRRuleActionsCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRRuleActionsExists](site/RuleAction/Get-DattoEDRRuleActionsExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRRuleActionsFindOne](site/RuleAction/Get-DattoEDRRuleActionsFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRRuleActionsRule](site/RuleAction/Get-DattoEDRRuleActionsRule.md)

Fetches belongsTo relation rule

### [Get-DattoEDRRuleDetails](site/RuleDetail/Get-DattoEDRRuleDetails.md)

Calls the GET method of the /api/RuleDetails endpoint

### [Get-DattoEDRRuleDetailsActions](site/RuleDetail/Get-DattoEDRRuleDetailsActions.md)

Queries actions of RuleDetail / Find a related item by id for actions

### [Get-DattoEDRRuleDetailsActionsCount](site/RuleDetail/Get-DattoEDRRuleDetailsActionsCount.md)

Counts actions of RuleDetail

### [Get-DattoEDRRuleDetailsAuthor](site/RuleDetail/Get-DattoEDRRuleDetailsAuthor.md)

Fetches belongsTo relation author

### [Get-DattoEDRRuleDetailsCount](site/RuleDetail/Get-DattoEDRRuleDetailsCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRRuleDetailsEditor](site/RuleDetail/Get-DattoEDRRuleDetailsEditor.md)

Fetches belongsTo relation editor

### [Get-DattoEDRRuleDetailsExists](site/RuleDetail/Get-DattoEDRRuleDetailsExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRRuleDetailsVersions](site/RuleDetail/Get-DattoEDRRuleDetailsVersions.md)

Queries versions of RuleDetail / Find a related item by id for versions

### [Get-DattoEDRRuleDetailsVersionsCount](site/RuleDetail/Get-DattoEDRRuleDetailsVersionsCount.md)

Counts versions of RuleDetail

### [Get-DattoEDRRuleOverrides](site/RuleOverride/Get-DattoEDRRuleOverrides.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRRuleOverridesAuthor](site/RuleOverride/Get-DattoEDRRuleOverridesAuthor.md)

Fetches belongsTo relation author

### [Get-DattoEDRRuleOverridesCount](site/RuleOverride/Get-DattoEDRRuleOverridesCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRRuleOverridesExists](site/RuleOverride/Get-DattoEDRRuleOverridesExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRRuleOverridesFindOne](site/RuleOverride/Get-DattoEDRRuleOverridesFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRRuleOverridesRule](site/RuleOverride/Get-DattoEDRRuleOverridesRule.md)

Fetches belongsTo relation rule

### [Get-DattoEDRRulePublishHistory](site/RulePublishHistory/Get-DattoEDRRulePublishHistory.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRRulePublishHistoryAuthor](site/RulePublishHistory/Get-DattoEDRRulePublishHistoryAuthor.md)

Fetches belongsTo relation author

### [Get-DattoEDRRulePublishHistoryChangeStream](site/RulePublishHistory/Get-DattoEDRRulePublishHistoryChangeStream.md)

Create a change stream

### [Get-DattoEDRRulePublishHistoryCount](site/RulePublishHistory/Get-DattoEDRRulePublishHistoryCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRRulePublishHistoryExists](site/RulePublishHistory/Get-DattoEDRRulePublishHistoryExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRRulePublishHistoryFindOne](site/RulePublishHistory/Get-DattoEDRRulePublishHistoryFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRRulePublishHistoryManifest](site/RulePublishHistory/Get-DattoEDRRulePublishHistoryManifest.md)

Calls the GET method of the /api/RulePublishHistory/{id}/getManifest endpoint

### [Get-DattoEDRRuleResponse](site/RuleResponse/Get-DattoEDRRuleResponse.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRRuleResponseChangeStream](site/RuleResponse/Get-DattoEDRRuleResponseChangeStream.md)

Create a change stream

### [Get-DattoEDRRuleResponseCount](site/RuleResponse/Get-DattoEDRRuleResponseCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRRuleResponseExists](site/RuleResponse/Get-DattoEDRRuleResponseExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRRuleResponseFindOne](site/RuleResponse/Get-DattoEDRRuleResponseFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRRuleResponseRule](site/RuleResponse/Get-DattoEDRRuleResponseRule.md)

Fetches belongsTo relation rule

### [Get-DattoEDRRules](site/Rule/Get-DattoEDRRules.md)

Calls the GET method of the /api/Rules endpoint / Calls the GET method of the /api/Rules/{id} endpoint

### [Get-DattoEDRRulesActions](site/Rule/Get-DattoEDRRulesActions.md)

Queries actions of Rule / Find a related item by id for actions

### [Get-DattoEDRRulesActionsCount](site/Rule/Get-DattoEDRRulesActionsCount.md)

Counts actions of Rule

### [Get-DattoEDRRulesAuthor](site/Rule/Get-DattoEDRRulesAuthor.md)

Fetches belongsTo relation author

### [Get-DattoEDRRulesCount](site/Rule/Get-DattoEDRRulesCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRRulesEditor](site/Rule/Get-DattoEDRRulesEditor.md)

Fetches belongsTo relation editor

### [Get-DattoEDRRulesExists](site/Rule/Get-DattoEDRRulesExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRRulesVersions](site/Rule/Get-DattoEDRRulesVersions.md)

Queries versions of Rule / Find a related item by id for versions

### [Get-DattoEDRRulesVersionsCount](site/Rule/Get-DattoEDRRulesVersionsCount.md)

Counts versions of Rule

### [Get-DattoEDRRuleVersionsAuthor](site/RuleVersion/Get-DattoEDRRuleVersionsAuthor.md)

Fetches belongsTo relation author

### [Get-DattoEDRRuleVersionsCount](site/RuleVersion/Get-DattoEDRRuleVersionsCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRRuleVersionsExists](site/RuleVersion/Get-DattoEDRRuleVersionsExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRRuleVersionsRule](site/RuleVersion/Get-DattoEDRRuleVersionsRule.md)

Fetches belongsTo relation rule

### [Get-DattoEDRScanExtensionInstances](site/ScanExtensionInstance/Get-DattoEDRScanExtensionInstances.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRScanExtensionInstancesCount](site/ScanExtensionInstance/Get-DattoEDRScanExtensionInstancesCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRScanExtensionInstancesExists](site/ScanExtensionInstance/Get-DattoEDRScanExtensionInstancesExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRScanExtensionInstancesFindOne](site/ScanExtensionInstance/Get-DattoEDRScanExtensionInstancesFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRScanHistoryTrackings](site/ScanHistoryTracking/Get-DattoEDRScanHistoryTrackings.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRScanHistoryTrackingsChangeStream](site/ScanHistoryTracking/Get-DattoEDRScanHistoryTrackingsChangeStream.md)

Create a change stream

### [Get-DattoEDRScanHistoryTrackingsCount](site/ScanHistoryTracking/Get-DattoEDRScanHistoryTrackingsCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRScanHistoryTrackingsExists](site/ScanHistoryTracking/Get-DattoEDRScanHistoryTrackingsExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRScanHistoryTrackingsFindOne](site/ScanHistoryTracking/Get-DattoEDRScanHistoryTrackingsFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRScheduledAdminNotifications](site/ScheduledAdminNotification/Get-DattoEDRScheduledAdminNotifications.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRScheduledAdminNotificationsAuthor](site/ScheduledAdminNotification/Get-DattoEDRScheduledAdminNotificationsAuthor.md)

Fetches belongsTo relation author

### [Get-DattoEDRScheduledAdminNotificationsChangeStream](site/ScheduledAdminNotification/Get-DattoEDRScheduledAdminNotificationsChangeStream.md)

Create a change stream

### [Get-DattoEDRScheduledAdminNotificationsCount](site/ScheduledAdminNotification/Get-DattoEDRScheduledAdminNotificationsCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRScheduledAdminNotificationsEditor](site/ScheduledAdminNotification/Get-DattoEDRScheduledAdminNotificationsEditor.md)

Fetches belongsTo relation editor

### [Get-DattoEDRScheduledAdminNotificationsExists](site/ScheduledAdminNotification/Get-DattoEDRScheduledAdminNotificationsExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRScheduledAdminNotificationsFindOne](site/ScheduledAdminNotification/Get-DattoEDRScheduledAdminNotificationsFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRScheduledAdminNotificationsLocation](site/ScheduledAdminNotification/Get-DattoEDRScheduledAdminNotificationsLocation.md)

Fetches belongsTo relation location

### [Get-DattoEDRScheduledAdminNotificationsOrganization](site/ScheduledAdminNotification/Get-DattoEDRScheduledAdminNotificationsOrganization.md)

Fetches belongsTo relation organization

### [Get-DattoEDRScheduledNotifications](site/ScheduledNotification/Get-DattoEDRScheduledNotifications.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRScheduledNotificationsChangeStream](site/ScheduledNotification/Get-DattoEDRScheduledNotificationsChangeStream.md)

Create a change stream

### [Get-DattoEDRScheduledNotificationsCount](site/ScheduledNotification/Get-DattoEDRScheduledNotificationsCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRScheduledNotificationsExists](site/ScheduledNotification/Get-DattoEDRScheduledNotificationsExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRScheduledNotificationsFindOne](site/ScheduledNotification/Get-DattoEDRScheduledNotificationsFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRScheduledNotificationsUser](site/ScheduledNotification/Get-DattoEDRScheduledNotificationsUser.md)

Fetches belongsTo relation user

### [Get-DattoEDRScheduledReports](site/ScheduledReport/Get-DattoEDRScheduledReports.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRScheduledReportsChangeStream](site/ScheduledReport/Get-DattoEDRScheduledReportsChangeStream.md)

Create a change stream

### [Get-DattoEDRScheduledReportsCount](site/ScheduledReport/Get-DattoEDRScheduledReportsCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRScheduledReportsExists](site/ScheduledReport/Get-DattoEDRScheduledReportsExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRScheduledReportsFindOne](site/ScheduledReport/Get-DattoEDRScheduledReportsFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRSearchRequests](site/SearchRequest/Get-DattoEDRSearchRequests.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRSearchRequestsChangeStream](site/SearchRequest/Get-DattoEDRSearchRequestsChangeStream.md)

Create a change stream

### [Get-DattoEDRSearchRequestsCount](site/SearchRequest/Get-DattoEDRSearchRequestsCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRSearchRequestsExists](site/SearchRequest/Get-DattoEDRSearchRequestsExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRSearchRequestsFindOne](site/SearchRequest/Get-DattoEDRSearchRequestsFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRSearchResults](site/SearchResult/Get-DattoEDRSearchResults.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRSearchResultsChangeStream](site/SearchResult/Get-DattoEDRSearchResultsChangeStream.md)

Create a change stream

### [Get-DattoEDRSearchResultsCount](site/SearchResult/Get-DattoEDRSearchResultsCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRSearchResultsExists](site/SearchResult/Get-DattoEDRSearchResultsExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRSearchResultsFindOne](site/SearchResult/Get-DattoEDRSearchResultsFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRSearchResultsResults](site/SearchResult/Get-DattoEDRSearchResultsResults.md)

Returns search results

### [Get-DattoEDRSettings](site/Settings/Get-DattoEDRSettings.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRSettingsApiTokenExpiredEnabledSetting](site/Settings/Get-DattoEDRSettingsApiTokenExpiredEnabledSetting.md)

Calls the GET method of the /api/Settings/getApiTokenExpiredEnabledSetting endpoint

### [Get-DattoEDRSettingsAutomaticFileAnalysisSettings](site/Settings/Get-DattoEDRSettingsAutomaticFileAnalysisSettings.md)

retrieves automatic file analysis settings

### [Get-DattoEDRSettingsAvFileSubmissionEnabledSetting](site/Settings/Get-DattoEDRSettingsAvFileSubmissionEnabledSetting.md)

Calls the GET method of the /api/Settings/getAvFileSubmissionEnabledSetting endpoint

### [Get-DattoEDRSettingsChangeStream](site/Settings/Get-DattoEDRSettingsChangeStream.md)

Create a change stream

### [Get-DattoEDRSettingsCount](site/Settings/Get-DattoEDRSettingsCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRSettingsDashboardLastUpdated](site/Settings/Get-DattoEDRSettingsDashboardLastUpdated.md)

returns dashboardLastUpdated

### [Get-DattoEDRSettingsDashboardMinRefreshInterval](site/Settings/Get-DattoEDRSettingsDashboardMinRefreshInterval.md)

returns dashboardMinRefreshInterval

### [Get-DattoEDRSettingsDashboardUpdateStatus](site/Settings/Get-DattoEDRSettingsDashboardUpdateStatus.md)

returns dashboardUpdateStatus

### [Get-DattoEDRSettingsDesktopUiSettings](site/Settings/Get-DattoEDRSettingsDesktopUiSettings.md)

retrieves desktop interface settings

### [Get-DattoEDRSettingsDeviceDisabledSetting](site/Settings/Get-DattoEDRSettingsDeviceDisabledSetting.md)

Calls the GET method of the /api/Settings/getDeviceDisabledSetting endpoint

### [Get-DattoEDRSettingsDeviceIsolatedEnabledSetting](site/Settings/Get-DattoEDRSettingsDeviceIsolatedEnabledSetting.md)

Calls the GET method of the /api/Settings/getDeviceIsolatedEnabledSetting endpoint

### [Get-DattoEDRSettingsDeviceOfflineEnabledSetting](site/Settings/Get-DattoEDRSettingsDeviceOfflineEnabledSetting.md)

Calls the GET method of the /api/Settings/getDeviceOfflineEnabledSetting endpoint

### [Get-DattoEDRSettingsEnforceK1Sso](site/Settings/Get-DattoEDRSettingsEnforceK1Sso.md)

retrieves K1 SSO enforcement setting

### [Get-DattoEDRSettingsExists](site/Settings/Get-DattoEDRSettingsExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRSettingsFindOne](site/Settings/Get-DattoEDRSettingsFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRSettingsGetverboseLoggingEnabled](site/Settings/Get-DattoEDRSettingsGetverboseLoggingEnabled.md)

returns if verbose logging feature is enabled or not

### [Get-DattoEDRSettingsRemoveInactiveAgents](site/Settings/Get-DattoEDRSettingsRemoveInactiveAgents.md)

retrieves RemoveInactiveAgents setting

### [Get-DattoEDRSettingsRestrictNonUsPersonnel](site/Settings/Get-DattoEDRSettingsRestrictNonUsPersonnel.md)

retrieves RestrictNonUsPersonnel setting

### [Get-DattoEDRSettingsRulePublishDate](site/Settings/Get-DattoEDRSettingsRulePublishDate.md)

retrieves the timestamp for when rules were last published

### [Get-DattoEDRSettingsSuppressionRulePublishDate](site/Settings/Get-DattoEDRSettingsSuppressionRulePublishDate.md)

retrieves the timestamp for when rules were last published

### [Get-DattoEDRSettingsSystemNotificationSettings](site/Settings/Get-DattoEDRSettingsSystemNotificationSettings.md)

Calls the GET method of the /api/Settings/getSystemNotificationSettings endpoint

### [Get-DattoEDRSettingsUninstallProtectionSettings](site/Settings/Get-DattoEDRSettingsUninstallProtectionSettings.md)

retrieves uninstall protection settings

### [Get-DattoEDRStatus](site/System/Get-DattoEDRStatus.md)

Calls the GET method of the /api/status endpoint

### [Get-DattoEDRSuppressionRulePublishHistory](site/SuppressionRulePublishHistory/Get-DattoEDRSuppressionRulePublishHistory.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRSuppressionRulePublishHistoryAuthor](site/SuppressionRulePublishHistory/Get-DattoEDRSuppressionRulePublishHistoryAuthor.md)

Fetches belongsTo relation author

### [Get-DattoEDRSuppressionRulePublishHistoryChangeStream](site/SuppressionRulePublishHistory/Get-DattoEDRSuppressionRulePublishHistoryChangeStream.md)

Create a change stream

### [Get-DattoEDRSuppressionRulePublishHistoryCount](site/SuppressionRulePublishHistory/Get-DattoEDRSuppressionRulePublishHistoryCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRSuppressionRulePublishHistoryExists](site/SuppressionRulePublishHistory/Get-DattoEDRSuppressionRulePublishHistoryExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRSuppressionRulePublishHistoryFindOne](site/SuppressionRulePublishHistory/Get-DattoEDRSuppressionRulePublishHistoryFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRSuppressionRulePublishHistoryManifest](site/SuppressionRulePublishHistory/Get-DattoEDRSuppressionRulePublishHistoryManifest.md)

Calls the GET method of the /api/SuppressionRulePublishHistory/{id}/getManifest endpoint

### [Get-DattoEDRSuppressionRules](site/SuppressionRule/Get-DattoEDRSuppressionRules.md)

Calls the GET method of the /api/SuppressionRules endpoint / Calls the GET method of the /api/SuppressionRules/{id} endpoint

### [Get-DattoEDRSuppressionRulesAuthor](site/SuppressionRule/Get-DattoEDRSuppressionRulesAuthor.md)

Fetches belongsTo relation author

### [Get-DattoEDRSuppressionRulesCount](site/SuppressionRule/Get-DattoEDRSuppressionRulesCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRSuppressionRulesEditor](site/SuppressionRule/Get-DattoEDRSuppressionRulesEditor.md)

Fetches belongsTo relation editor

### [Get-DattoEDRSuppressionRulesExists](site/SuppressionRule/Get-DattoEDRSuppressionRulesExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRSuppressionRulesLocation](site/SuppressionRule/Get-DattoEDRSuppressionRulesLocation.md)

Fetches belongsTo relation location

### [Get-DattoEDRSuppressionRulesOrganization](site/SuppressionRule/Get-DattoEDRSuppressionRulesOrganization.md)

Fetches belongsTo relation organization

### [Get-DattoEDRSuppressionRulesVersions](site/SuppressionRule/Get-DattoEDRSuppressionRulesVersions.md)

Queries versions of SuppressionRule / Find a related item by id for versions

### [Get-DattoEDRSuppressionRulesVersionsCount](site/SuppressionRule/Get-DattoEDRSuppressionRulesVersionsCount.md)

Counts versions of SuppressionRule

### [Get-DattoEDRSuppressionRuleVersionsAuthor](site/SuppressionRuleVersion/Get-DattoEDRSuppressionRuleVersionsAuthor.md)

Fetches belongsTo relation author

### [Get-DattoEDRSuppressionRuleVersionsCount](site/SuppressionRuleVersion/Get-DattoEDRSuppressionRuleVersionsCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRSuppressionRuleVersionsExists](site/SuppressionRuleVersion/Get-DattoEDRSuppressionRuleVersionsExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRSuppressionRuleVersionsSuppressionRule](site/SuppressionRuleVersion/Get-DattoEDRSuppressionRuleVersionsSuppressionRule.md)

Fetches belongsTo relation suppression_rule

### [Get-DattoEDRSystemNotifications](site/SystemNotification/Get-DattoEDRSystemNotifications.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRSystemNotificationsCount](site/SystemNotification/Get-DattoEDRSystemNotificationsCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRSystemNotificationsExists](site/SystemNotification/Get-DattoEDRSystemNotificationsExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRSystemNotificationsFindOne](site/SystemNotification/Get-DattoEDRSystemNotificationsFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRTableView](site/TableView/Get-DattoEDRTableView.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRTableViewChangeStream](site/TableView/Get-DattoEDRTableViewChangeStream.md)

Create a change stream

### [Get-DattoEDRTableViewCount](site/TableView/Get-DattoEDRTableViewCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRTableViewExists](site/TableView/Get-DattoEDRTableViewExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRTableViewFindOne](site/TableView/Get-DattoEDRTableViewFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRTargets](site/Target/Get-DattoEDRTargets.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRTargetsAgents](site/Target/Get-DattoEDRTargetsAgents.md)

Queries agents of Target / Find a related item by id for agents

### [Get-DattoEDRTargetsAgentsCount](site/Target/Get-DattoEDRTargetsAgentsCount.md)

Counts agents of Target

### [Get-DattoEDRTargetsArchive](site/TargetArchive/Get-DattoEDRTargetsArchive.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRTargetsArchiveAgents](site/TargetArchive/Get-DattoEDRTargetsArchiveAgents.md)

Queries agents of TargetArchive / Find a related item by id for agents

### [Get-DattoEDRTargetsArchiveAgentsCount](site/TargetArchive/Get-DattoEDRTargetsArchiveAgentsCount.md)

Counts agents of TargetArchive

### [Get-DattoEDRTargetsArchiveChangeStream](site/TargetArchive/Get-DattoEDRTargetsArchiveChangeStream.md)

Create a change stream

### [Get-DattoEDRTargetsArchiveCount](site/TargetArchive/Get-DattoEDRTargetsArchiveCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRTargetsArchiveExists](site/TargetArchive/Get-DattoEDRTargetsArchiveExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRTargetsArchiveFindOne](site/TargetArchive/Get-DattoEDRTargetsArchiveFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRTargetsArchiveOrganization](site/TargetArchive/Get-DattoEDRTargetsArchiveOrganization.md)

Fetches belongsTo relation organization

### [Get-DattoEDRTargetsChangeStream](site/Target/Get-DattoEDRTargetsChangeStream.md)

Create a change stream

### [Get-DattoEDRTargetsCount](site/Target/Get-DattoEDRTargetsCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRTargetsExists](site/Target/Get-DattoEDRTargetsExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRTargetsFindOne](site/Target/Get-DattoEDRTargetsFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRTargetsOrganization](site/Target/Get-DattoEDRTargetsOrganization.md)

Fetches belongsTo relation organization

### [Get-DattoEDRTenantInfo](site/TenantInfo/Get-DattoEDRTenantInfo.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRTenantInfoChangeStream](site/TenantInfo/Get-DattoEDRTenantInfoChangeStream.md)

Create a change stream

### [Get-DattoEDRTenantInfoClientLogoDownloadUrl](site/TenantInfo/Get-DattoEDRTenantInfoClientLogoDownloadUrl.md)

retrieves client logo download url

### [Get-DattoEDRTenantInfoCount](site/TenantInfo/Get-DattoEDRTenantInfoCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRTenantInfoExists](site/TenantInfo/Get-DattoEDRTenantInfoExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRTenantInfoFindOne](site/TenantInfo/Get-DattoEDRTenantInfoFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRUninstallTokensTrackings](site/UninstallTokensTracking/Get-DattoEDRUninstallTokensTrackings.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRUninstallTokensTrackingsChangeStream](site/UninstallTokensTracking/Get-DattoEDRUninstallTokensTrackingsChangeStream.md)

Create a change stream

### [Get-DattoEDRUninstallTokensTrackingsCount](site/UninstallTokensTracking/Get-DattoEDRUninstallTokensTrackingsCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRUninstallTokensTrackingsExists](site/UninstallTokensTracking/Get-DattoEDRUninstallTokensTrackingsExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRUninstallTokensTrackingsFindOne](site/UninstallTokensTracking/Get-DattoEDRUninstallTokensTrackingsFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRUriParameter](site/Internal/Get-DattoEDRUriParameter.md)

Gets the query string parameters from a public function

### [Get-DattoEDRUserActionLogs](site/UserActionLogs/Get-DattoEDRUserActionLogs.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRUserActionLogsChangeStream](site/UserActionLogs/Get-DattoEDRUserActionLogsChangeStream.md)

Create a change stream

### [Get-DattoEDRUserActionLogsCount](site/UserActionLogs/Get-DattoEDRUserActionLogsCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRUserActionLogsExists](site/UserActionLogs/Get-DattoEDRUserActionLogsExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRUserActionLogsFindOne](site/UserActionLogs/Get-DattoEDRUserActionLogsFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRUserActivities](site/UserActivity/Get-DattoEDRUserActivities.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRUserActivitiesActivity](site/UserActivity/Get-DattoEDRUserActivitiesActivity.md)

gets user activity

### [Get-DattoEDRUserActivitiesChangeStream](site/UserActivity/Get-DattoEDRUserActivitiesChangeStream.md)

Create a change stream

### [Get-DattoEDRUserActivitiesCount](site/UserActivity/Get-DattoEDRUserActivitiesCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRUserActivitiesExists](site/UserActivity/Get-DattoEDRUserActivitiesExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRUserActivitiesFindOne](site/UserActivity/Get-DattoEDRUserActivitiesFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRUserActivitiesUserIdentity](site/UserActivity/Get-DattoEDRUserActivitiesUserIdentity.md)

Fetches belongsTo relation userIdentity

### [Get-DattoEDRUserCommentMetadata](site/UserCommentMetadata/Get-DattoEDRUserCommentMetadata.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRUserCommentMetadataChangeStream](site/UserCommentMetadata/Get-DattoEDRUserCommentMetadataChangeStream.md)

Create a change stream

### [Get-DattoEDRUserCommentMetadataCount](site/UserCommentMetadata/Get-DattoEDRUserCommentMetadataCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRUserCommentMetadataExists](site/UserCommentMetadata/Get-DattoEDRUserCommentMetadataExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRUserCommentMetadataFindOne](site/UserCommentMetadata/Get-DattoEDRUserCommentMetadataFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRUserComments](site/UserComment/Get-DattoEDRUserComments.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRUserCommentsAuthor](site/UserComment/Get-DattoEDRUserCommentsAuthor.md)

Fetches belongsTo relation author

### [Get-DattoEDRUserCommentsChangeStream](site/UserComment/Get-DattoEDRUserCommentsChangeStream.md)

Create a change stream

### [Get-DattoEDRUserCommentsCount](site/UserComment/Get-DattoEDRUserCommentsCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRUserCommentsExists](site/UserComment/Get-DattoEDRUserCommentsExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRUserCommentsFindOne](site/UserComment/Get-DattoEDRUserCommentsFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRUsers](site/User/Get-DattoEDRUsers.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRUsersAccessTokens](site/User/Get-DattoEDRUsersAccessTokens.md)

Queries accessTokens of UserIdentity / Find a related item by id for accessTokens

### [Get-DattoEDRUsersAccessTokensCount](site/User/Get-DattoEDRUsersAccessTokensCount.md)

Counts accessTokens of UserIdentity

### [Get-DattoEDRUsersChangeStream](site/User/Get-DattoEDRUsersChangeStream.md)

Create a change stream

### [Get-DattoEDRUsersConfirm](site/User/Get-DattoEDRUsersConfirm.md)

Confirm a user registration with identity verification token

### [Get-DattoEDRUsersCount](site/User/Get-DattoEDRUsersCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRUsersExists](site/User/Get-DattoEDRUsersExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRUsersFindOne](site/User/Get-DattoEDRUsersFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRUsersMetadata](site/User/Get-DattoEDRUsersMetadata.md)

Fetch user metadata

### [Get-DattoEDRUsersPersonalAccessTokens](site/User/Get-DattoEDRUsersPersonalAccessTokens.md)

Queries personalAccessTokens of UserIdentity / Find a related item by id for personalAccessTokens

### [Get-DattoEDRUsersPersonalAccessTokensCount](site/User/Get-DattoEDRUsersPersonalAccessTokensCount.md)

Counts personalAccessTokens of UserIdentity

### [Get-DattoEDRUsersRefreshAccessToken](site/User/Get-DattoEDRUsersRefreshAccessToken.md)

Issues a token for this user to extend their session

### [Get-DattoEDRUsersReloadMetadata](site/User/Get-DattoEDRUsersReloadMetadata.md)

Reloads token from authweb, updates user metadata

### [Get-DattoEDRUsersRoleMappings](site/User/Get-DattoEDRUsersRoleMappings.md)

Queries roleMappings of UserIdentity / Find a related item by id for roleMappings

### [Get-DattoEDRUsersRoleMappingsCount](site/User/Get-DattoEDRUsersRoleMappingsCount.md)

Counts roleMappings of UserIdentity

### [Get-DattoEDRUsersTenants](site/User/Get-DattoEDRUsersTenants.md)

Fetch tenants

### [Get-DattoEDRUsersUserActivity](site/User/Get-DattoEDRUsersUserActivity.md)

Queries userActivity of UserIdentity / Find a related item by id for userActivity

### [Get-DattoEDRUsersUserActivityCount](site/User/Get-DattoEDRUsersUserActivityCount.md)

Counts userActivity of UserIdentity

### [Get-DattoEDRUsersUserPermissions](site/User/Get-DattoEDRUsersUserPermissions.md)

Queries userPermissions of UserIdentity / Find a related item by id for userPermissions

### [Get-DattoEDRUsersUserPermissionsCount](site/User/Get-DattoEDRUsersUserPermissionsCount.md)

Counts userPermissions of UserIdentity

### [Get-DattoEDRUserTaskItemProgresses](site/UserTaskItemProgress/Get-DattoEDRUserTaskItemProgresses.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRUserTaskItemProgressesChangeStream](site/UserTaskItemProgress/Get-DattoEDRUserTaskItemProgressesChangeStream.md)

Create a change stream

### [Get-DattoEDRUserTaskItemProgressesCount](site/UserTaskItemProgress/Get-DattoEDRUserTaskItemProgressesCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRUserTaskItemProgressesExists](site/UserTaskItemProgress/Get-DattoEDRUserTaskItemProgressesExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRUserTaskItemProgressesFindOne](site/UserTaskItemProgress/Get-DattoEDRUserTaskItemProgressesFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRUserTaskItems](site/UserTaskItem/Get-DattoEDRUserTaskItems.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRUserTaskItemsChangeStream](site/UserTaskItem/Get-DattoEDRUserTaskItemsChangeStream.md)

Create a change stream

### [Get-DattoEDRUserTaskItemsCount](site/UserTaskItem/Get-DattoEDRUserTaskItemsCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRUserTaskItemsExists](site/UserTaskItem/Get-DattoEDRUserTaskItemsExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRUserTaskItemsFindOne](site/UserTaskItem/Get-DattoEDRUserTaskItemsFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRUserTasks](site/UserTask/Get-DattoEDRUserTasks.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRUserTasksActive](site/UserTask/Get-DattoEDRUserTasksActive.md)

Fetches active tasks for all users

### [Get-DattoEDRUserTasksChangeStream](site/UserTask/Get-DattoEDRUserTasksChangeStream.md)

Create a change stream

### [Get-DattoEDRUserTasksCount](site/UserTask/Get-DattoEDRUserTasksCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRUserTasksExists](site/UserTask/Get-DattoEDRUserTasksExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRUserTasksFindOne](site/UserTask/Get-DattoEDRUserTasksFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRUserTasksProgress](site/UserTask/Get-DattoEDRUserTasksProgress.md)

Gets progress of a task

### [Get-DattoEDRUserTasksUser](site/UserTask/Get-DattoEDRUserTasksUser.md)

Fetches belongsTo relation user

### [Get-DattoEDRVersion](site/System/Get-DattoEDRVersion.md)

Calls the GET method of the /api/version endpoint

### [Get-DattoEDRVsaConfigurationCheckConnection](site/VsaConfiguration/Get-DattoEDRVsaConfigurationCheckConnection.md)

Test PSA connection with current configuration

### [Get-DattoEDRVsaConfigurationConfig](site/VsaConfiguration/Get-DattoEDRVsaConfigurationConfig.md)

Fetches VSA configuration

### [Get-DattoEDRVsaConfigurationDisconnect](site/VsaConfiguration/Get-DattoEDRVsaConfigurationDisconnect.md)

Disconnects VSA integration

### [Get-DattoEDRVsaConfigurationServerUrl](site/VsaConfiguration/Get-DattoEDRVsaConfigurationServerUrl.md)

Fetches VSA server domain

### [Get-DattoEDRWebhookErrors](site/WebhookError/Get-DattoEDRWebhookErrors.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRWebhookErrorsChangeStream](site/WebhookError/Get-DattoEDRWebhookErrorsChangeStream.md)

Create a change stream

### [Get-DattoEDRWebhookErrorsCount](site/WebhookError/Get-DattoEDRWebhookErrorsCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRWebhookErrorsExists](site/WebhookError/Get-DattoEDRWebhookErrorsExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRWebhookErrorsExtension](site/WebhookError/Get-DattoEDRWebhookErrorsExtension.md)

Fetches belongsTo relation extension

### [Get-DattoEDRWebhookErrorsFindOne](site/WebhookError/Get-DattoEDRWebhookErrorsFindOne.md)

Find first instance of the model matched by filter from the data source

### [Get-DattoEDRWebhooks](site/Webhook/Get-DattoEDRWebhooks.md)

Find all instances of the model matched by filter from the data source / Find a model instance by {{id}} from the data source

### [Get-DattoEDRWebhooksChangeStream](site/Webhook/Get-DattoEDRWebhooksChangeStream.md)

Create a change stream

### [Get-DattoEDRWebhooksCount](site/Webhook/Get-DattoEDRWebhooksCount.md)

Count instances of the model matched by where from the data source

### [Get-DattoEDRWebhooksDecrypted](site/Webhook/Get-DattoEDRWebhooksDecrypted.md)

Find all instances of Webhook with all columns decrypted

### [Get-DattoEDRWebhooksExists](site/Webhook/Get-DattoEDRWebhooksExists.md)

Check whether a model instance exists in the data source

### [Get-DattoEDRWebhooksFindOne](site/Webhook/Get-DattoEDRWebhooksFindOne.md)

Find first instance of the model matched by filter from the data source

### [Import-DattoEDRModuleSettings](site/Internal/Import-DattoEDRModuleSettings.md)

Imports the DattoEDR BaseURI, API, & JSON configuration information to the current session

### [Invoke-DattoEDRRequest](site/Internal/Invoke-DattoEDRRequest.md)

Makes an API request to DattoEDR

### [New-DattoEDRAgentDetails](site/AgentDetail/New-DattoEDRAgentDetails.md)

Create a new instance of the model and persist it into the data source

### [New-DattoEDRAgentDetailsChangeStream](site/AgentDetail/New-DattoEDRAgentDetailsChangeStream.md)

Create a change stream

### [New-DattoEDRAgentDetailsCsv](site/AgentDetail/New-DattoEDRAgentDetailsCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRAgentDetailsDeviceGroup](site/AgentDetail/New-DattoEDRAgentDetailsDeviceGroup.md)

Creates a new instance in deviceGroup of this model

### [New-DattoEDRAgentDetailsReplace](site/AgentDetail/New-DattoEDRAgentDetailsReplace.md)

Replace attributes for a model instance and persist it into the data source

### [New-DattoEDRAgentDetailsReplaceOrCreate](site/AgentDetail/New-DattoEDRAgentDetailsReplaceOrCreate.md)

Replace an existing model instance or insert a new one into the data source

### [New-DattoEDRAgentDetailsUpdate](site/AgentDetail/New-DattoEDRAgentDetailsUpdate.md)

Update instances of the model matched by {{where}} from the data source

### [New-DattoEDRAgentDetailsUpsertWithWhere](site/AgentDetail/New-DattoEDRAgentDetailsUpsertWithWhere.md)

Update an existing model instance or insert a new one into the data source based on the where criteria

### [New-DattoEDRAgentKeyDetails](site/AgentKeyDetail/New-DattoEDRAgentKeyDetails.md)

Create a new instance of the model and persist it into the data source

### [New-DattoEDRAgentKeyDetailsChangeStream](site/AgentKeyDetail/New-DattoEDRAgentKeyDetailsChangeStream.md)

Create a change stream

### [New-DattoEDRAgentKeyDetailsCsv](site/AgentKeyDetail/New-DattoEDRAgentKeyDetailsCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRAgentKeyDetailsReplace](site/AgentKeyDetail/New-DattoEDRAgentKeyDetailsReplace.md)

Replace attributes for a model instance and persist it into the data source

### [New-DattoEDRAgentKeyDetailsReplaceOrCreate](site/AgentKeyDetail/New-DattoEDRAgentKeyDetailsReplaceOrCreate.md)

Replace an existing model instance or insert a new one into the data source

### [New-DattoEDRAgentKeyDetailsUpdate](site/AgentKeyDetail/New-DattoEDRAgentKeyDetailsUpdate.md)

Update instances of the model matched by {{where}} from the data source

### [New-DattoEDRAgentKeyDetailsUpsertWithWhere](site/AgentKeyDetail/New-DattoEDRAgentKeyDetailsUpsertWithWhere.md)

Update an existing model instance or insert a new one into the data source based on the where criteria

### [New-DattoEDRAgentKeys](site/AgentKey/New-DattoEDRAgentKeys.md)

Create a new instance of the model and persist it into the data source

### [New-DattoEDRAgentKeysAssignTarget](site/AgentKey/New-DattoEDRAgentKeysAssignTarget.md)

Assigns one more agent keys to a location

### [New-DattoEDRAgentKeysChangeStream](site/AgentKey/New-DattoEDRAgentKeysChangeStream.md)

Create a change stream

### [New-DattoEDRAgentKeysCsv](site/AgentKey/New-DattoEDRAgentKeysCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRAgentKeysReplace](site/AgentKey/New-DattoEDRAgentKeysReplace.md)

Replace attributes for a model instance and persist it into the data source

### [New-DattoEDRAgentKeysReplaceOrCreate](site/AgentKey/New-DattoEDRAgentKeysReplaceOrCreate.md)

Replace an existing model instance or insert a new one into the data source

### [New-DattoEDRAgentKeysUpdate](site/AgentKey/New-DattoEDRAgentKeysUpdate.md)

Update instances of the model matched by {{where}} from the data source

### [New-DattoEDRAgentKeysUpsertWithWhere](site/AgentKey/New-DattoEDRAgentKeysUpsertWithWhere.md)

Update an existing model instance or insert a new one into the data source based on the where criteria

### [New-DattoEDRAgentMetrics](site/AgentMetric/New-DattoEDRAgentMetrics.md)

Create a new instance of the model and persist it into the data source

### [New-DattoEDRAgentMetricsChangeStream](site/AgentMetric/New-DattoEDRAgentMetricsChangeStream.md)

Create a change stream

### [New-DattoEDRAgentMetricsCsv](site/AgentMetric/New-DattoEDRAgentMetricsCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRAgentMetricsReplace](site/AgentMetric/New-DattoEDRAgentMetricsReplace.md)

Replace attributes for a model instance and persist it into the data source

### [New-DattoEDRAgentMetricsReplaceOrCreate](site/AgentMetric/New-DattoEDRAgentMetricsReplaceOrCreate.md)

Replace an existing model instance or insert a new one into the data source

### [New-DattoEDRAgentMetricsUpdate](site/AgentMetric/New-DattoEDRAgentMetricsUpdate.md)

Update instances of the model matched by {{where}} from the data source

### [New-DattoEDRAgentMetricsUpsertWithWhere](site/AgentMetric/New-DattoEDRAgentMetricsUpsertWithWhere.md)

Update an existing model instance or insert a new one into the data source based on the where criteria

### [New-DattoEDRAgents](site/Agent/New-DattoEDRAgents.md)

Create a new instance of the model and persist it into the data source

### [New-DattoEDRAgentsAlert](site/Agent/New-DattoEDRAgentsAlert.md)

create ransomware alert

### [New-DattoEDRAgentsApprove](site/Agent/New-DattoEDRAgentsApprove.md)

Approve an agent registration request

### [New-DattoEDRAgentsAssignDeviceGroup](site/Agent/New-DattoEDRAgentsAssignDeviceGroup.md)

assign device group to agents

### [New-DattoEDRAgentsAssignLicenses](site/Agent/New-DattoEDRAgentsAssignLicenses.md)

assign licenses to agents

### [New-DattoEDRAgentsAssignTarget](site/Agent/New-DattoEDRAgentsAssignTarget.md)

Assigns one more agents to a location

### [New-DattoEDRAgentsByIdUninstall](site/Agent/New-DattoEDRAgentsByIdUninstall.md)

Uninstall a agent

### [New-DattoEDRAgentsChangeStream](site/Agent/New-DattoEDRAgentsChangeStream.md)

Create a change stream

### [New-DattoEDRAgentsCompleteJob](site/Agent/New-DattoEDRAgentsCompleteJob.md)

Marks an agent job as completed

### [New-DattoEDRAgentsCsv](site/Agent/New-DattoEDRAgentsCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRAgentsDeny](site/Agent/New-DattoEDRAgentsDeny.md)

Deny an agent registration request

### [New-DattoEDRAgentsDeviceGroup](site/Agent/New-DattoEDRAgentsDeviceGroup.md)

Creates a new instance in deviceGroup of this model

### [New-DattoEDRAgentsFailJob](site/Agent/New-DattoEDRAgentsFailJob.md)

Marks a job as failed

### [New-DattoEDRAgentsFinalizeTask](site/Agent/New-DattoEDRAgentsFinalizeTask.md)

Signals a task has completed or failed

### [New-DattoEDRAgentsHeartbeat](site/Agent/New-DattoEDRAgentsHeartbeat.md)

Submit host updates and retrieve a job (if available)

### [New-DattoEDRAgentsLogUninstall](site/Agent/New-DattoEDRAgentsLogUninstall.md)

Log an uninstall notificaton from the agents

### [New-DattoEDRAgentsMessage](site/Agent/New-DattoEDRAgentsMessage.md)

Allow agent to log important data to the backend

### [New-DattoEDRAgentsProgress](site/Agent/New-DattoEDRAgentsProgress.md)

Survey deployment progress heartbeats using authenticator

### [New-DattoEDRAgentsQuarantineItem](site/Agent/New-DattoEDRAgentsQuarantineItem.md)

notify the api that an item has been quarantined

### [New-DattoEDRAgentsRegister](site/Agent/New-DattoEDRAgentsRegister.md)

Submit a new registration request

### [New-DattoEDRAgentsReplace](site/Agent/New-DattoEDRAgentsReplace.md)

Replace attributes for a model instance and persist it into the data source

### [New-DattoEDRAgentsReplaceOrCreate](site/Agent/New-DattoEDRAgentsReplaceOrCreate.md)

Replace an existing model instance or insert a new one into the data source

### [New-DattoEDRAgentsRetrieveLogs](site/Agent/New-DattoEDRAgentsRetrieveLogs.md)

Retrieve logs for an agent

### [New-DattoEDRAgentsRwMetric](site/Agent/New-DattoEDRAgentsRwMetric.md)

Submit Ransomware metric

### [New-DattoEDRAgentsScan](site/Agent/New-DattoEDRAgentsScan.md)

Scan Devices

### [New-DattoEDRAgentStatusMonitorings](site/AgentStatusMonitoring/New-DattoEDRAgentStatusMonitorings.md)

Create a new instance of the model and persist it into the data source

### [New-DattoEDRAgentStatusMonitoringsChangeStream](site/AgentStatusMonitoring/New-DattoEDRAgentStatusMonitoringsChangeStream.md)

Create a change stream

### [New-DattoEDRAgentStatusMonitoringsCsv](site/AgentStatusMonitoring/New-DattoEDRAgentStatusMonitoringsCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRAgentStatusMonitoringsReplace](site/AgentStatusMonitoring/New-DattoEDRAgentStatusMonitoringsReplace.md)

Replace attributes for a model instance and persist it into the data source

### [New-DattoEDRAgentStatusMonitoringsReplaceOrCreate](site/AgentStatusMonitoring/New-DattoEDRAgentStatusMonitoringsReplaceOrCreate.md)

Replace an existing model instance or insert a new one into the data source

### [New-DattoEDRAgentStatusMonitoringsUpdate](site/AgentStatusMonitoring/New-DattoEDRAgentStatusMonitoringsUpdate.md)

Update instances of the model matched by {{where}} from the data source

### [New-DattoEDRAgentStatusMonitoringsUpsertWithWhere](site/AgentStatusMonitoring/New-DattoEDRAgentStatusMonitoringsUpsertWithWhere.md)

Update an existing model instance or insert a new one into the data source based on the where criteria

### [New-DattoEDRAgentsToggleIsolation](site/Agent/New-DattoEDRAgentsToggleIsolation.md)

Isolate/RevertIsolate agent

### [New-DattoEDRAgentsToggleMetricsCollection](site/Agent/New-DattoEDRAgentsToggleMetricsCollection.md)

Start/stop agent metrics collection

### [New-DattoEDRAgentsToggleVerboseLogging](site/Agent/New-DattoEDRAgentsToggleVerboseLogging.md)

Start/stop agent verbose logging

### [New-DattoEDRAgentsUnassignDeviceGroup](site/Agent/New-DattoEDRAgentsUnassignDeviceGroup.md)

remove device group from agents

### [New-DattoEDRAgentsUnassignLicenses](site/Agent/New-DattoEDRAgentsUnassignLicenses.md)

remove licenses from agents

### [New-DattoEDRAgentsUninstall](site/Agent/New-DattoEDRAgentsUninstall.md)

Uninstalls agents

### [New-DattoEDRAgentsUpdate](site/Agent/New-DattoEDRAgentsUpdate.md)

Update instances of the model matched by {{where}} from the data source

### [New-DattoEDRAgentsUploadCompleted](site/Agent/New-DattoEDRAgentsUploadCompleted.md)

Signals survey upload completed

### [New-DattoEDRAgentsUpsertWithWhere](site/Agent/New-DattoEDRAgentsUpsertWithWhere.md)

Update an existing model instance or insert a new one into the data source based on the where criteria

### [New-DattoEDRAgentsVerifyUninstall](site/Agent/New-DattoEDRAgentsVerifyUninstall.md)

Verify uninstall request

### [New-DattoEDRAlertDetailsComments](site/AlertDetail/New-DattoEDRAlertDetailsComments.md)

Creates a new instance in comments of this model

### [New-DattoEDRAlertDetailsCsv](site/AlertDetail/New-DattoEDRAlertDetailsCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRAlertDetailsResponse](site/AlertDetail/New-DattoEDRAlertDetailsResponse.md)

Creates a new instance in response of this model

### [New-DattoEDRAlertRecommendationsCsv](site/AlertRecommendation/New-DattoEDRAlertRecommendationsCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRAlertsAgentResponse](site/Alert/New-DattoEDRAlertsAgentResponse.md)

Handles AV alert agent response actions

### [New-DattoEDRAlertsAllAgent](site/AlertAll/New-DattoEDRAlertsAllAgent.md)

Creates a new instance in agent of this model

### [New-DattoEDRAlertsAllAgentpolicyassignments](site/AlertAll/New-DattoEDRAlertsAllAgentpolicyassignments.md)

Creates a new instance in agentpolicyassignments of this model

### [New-DattoEDRAlertsAllComments](site/AlertAll/New-DattoEDRAlertsAllComments.md)

Creates a new instance in comments of this model

### [New-DattoEDRAlertsAllCsv](site/AlertAll/New-DattoEDRAlertsAllCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRAlertsAllResponse](site/AlertAll/New-DattoEDRAlertsAllResponse.md)

Creates a new instance in response of this model

### [New-DattoEDRAlertsArchive](site/Alert/New-DattoEDRAlertsArchive.md)

Archives alerts

### [New-DattoEDRAlertsArchiveComments](site/AlertArchive/New-DattoEDRAlertsArchiveComments.md)

Creates a new instance in comments of this model

### [New-DattoEDRAlertsArchiveCsv](site/AlertArchive/New-DattoEDRAlertsArchiveCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRAlertsArchiveResponse](site/AlertArchive/New-DattoEDRAlertsArchiveResponse.md)

Creates a new instance in response of this model

### [New-DattoEDRAlertsByIdResponse](site/Alert/New-DattoEDRAlertsByIdResponse.md)

Creates a new instance in response of this model

### [New-DattoEDRAlertsComments](site/Alert/New-DattoEDRAlertsComments.md)

Creates a new instance in comments of this model

### [New-DattoEDRAlertsCsv](site/Alert/New-DattoEDRAlertsCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRAlertsResponse](site/Alert/New-DattoEDRAlertsResponse.md)

Handles AV alerts agent response actions

### [New-DattoEDRAlertsRollback](site/Alert/New-DattoEDRAlertsRollback.md)

Executes rollback action for ransomware alerts

### [New-DattoEDRAlertsUnarchive](site/Alert/New-DattoEDRAlertsUnarchive.md)

Unarchives alerts

### [New-DattoEDRApplications](site/Application/New-DattoEDRApplications.md)

Create a new instance of the model and persist it into the data source

### [New-DattoEDRApplicationsChangeStream](site/Application/New-DattoEDRApplicationsChangeStream.md)

Create a change stream

### [New-DattoEDRApplicationsCsv](site/Application/New-DattoEDRApplicationsCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRApplicationsFlag](site/Application/New-DattoEDRApplicationsFlag.md)

Sets flag for model

### [New-DattoEDRApplicationsReplace](site/Application/New-DattoEDRApplicationsReplace.md)

Replace attributes for a model instance and persist it into the data source

### [New-DattoEDRApplicationsReplaceOrCreate](site/Application/New-DattoEDRApplicationsReplaceOrCreate.md)

Replace an existing model instance or insert a new one into the data source

### [New-DattoEDRApplicationsUpdate](site/Application/New-DattoEDRApplicationsUpdate.md)

Update instances of the model matched by {{where}} from the data source

### [New-DattoEDRApplicationsUpsertWithWhere](site/Application/New-DattoEDRApplicationsUpsertWithWhere.md)

Update an existing model instance or insert a new one into the data source based on the where criteria

### [New-DattoEDRAuthenticationEnableLoginWithK1](site/Authentication/New-DattoEDRAuthenticationEnableLoginWithK1.md)

enables login with itc

### [New-DattoEDRAuthenticationK1GroupMapping](site/Authentication/New-DattoEDRAuthenticationK1GroupMapping.md)

sets k1 group mapping, fields: k1GroupId, edrRole [admin,analyst]

### [New-DattoEDRAuthenticationK1GroupsEnabled](site/Authentication/New-DattoEDRAuthenticationK1GroupsEnabled.md)

Calls the POST method of the /api/Authentication/k1GroupsEnabled endpoint

### [New-DattoEDRAuthenticationRemoveK1Integration](site/Authentication/New-DattoEDRAuthenticationRemoveK1Integration.md)

removes itc integration

### [New-DattoEDRAvExclusions](site/AvExclusion/New-DattoEDRAvExclusions.md)

Create a new instance of the model and persist it into the data source

### [New-DattoEDRAvExclusionsChangeStream](site/AvExclusion/New-DattoEDRAvExclusionsChangeStream.md)

Create a change stream

### [New-DattoEDRAvExclusionsCsv](site/AvExclusion/New-DattoEDRAvExclusionsCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRAvExclusionsReplace](site/AvExclusion/New-DattoEDRAvExclusionsReplace.md)

Replace attributes for a model instance and persist it into the data source

### [New-DattoEDRAvExclusionsReplaceOrCreate](site/AvExclusion/New-DattoEDRAvExclusionsReplaceOrCreate.md)

Replace an existing model instance or insert a new one into the data source

### [New-DattoEDRAvExclusionsUpdate](site/AvExclusion/New-DattoEDRAvExclusionsUpdate.md)

Update instances of the model matched by {{where}} from the data source

### [New-DattoEDRAvExclusionsUpsertAvExclusion](site/AvExclusion/New-DattoEDRAvExclusionsUpsertAvExclusion.md)

Calls the POST method of the /api/AvExclusions/upsertAvExclusion endpoint

### [New-DattoEDRAvExclusionsUpsertAvExclusions](site/AvExclusion/New-DattoEDRAvExclusionsUpsertAvExclusions.md)

Calls the POST method of the /api/AvExclusions/upsertAvExclusions endpoint

### [New-DattoEDRAvExclusionsUpsertWithWhere](site/AvExclusion/New-DattoEDRAvExclusionsUpsertWithWhere.md)

Update an existing model instance or insert a new one into the data source based on the where criteria

### [New-DattoEDRAvSubmissions](site/AvSubmission/New-DattoEDRAvSubmissions.md)

Create a new instance of the model and persist it into the data source

### [New-DattoEDRAvSubmissionsChangeStream](site/AvSubmission/New-DattoEDRAvSubmissionsChangeStream.md)

Create a change stream

### [New-DattoEDRAvSubmissionsCsv](site/AvSubmission/New-DattoEDRAvSubmissionsCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRAvSubmissionsReplace](site/AvSubmission/New-DattoEDRAvSubmissionsReplace.md)

Replace attributes for a model instance and persist it into the data source

### [New-DattoEDRAvSubmissionsReplaceOrCreate](site/AvSubmission/New-DattoEDRAvSubmissionsReplaceOrCreate.md)

Replace an existing model instance or insert a new one into the data source

### [New-DattoEDRAvSubmissionsUpdate](site/AvSubmission/New-DattoEDRAvSubmissionsUpdate.md)

Update instances of the model matched by {{where}} from the data source

### [New-DattoEDRAvSubmissionsUploadCompleted](site/AvSubmission/New-DattoEDRAvSubmissionsUploadCompleted.md)

Signals an AV submission has been completed

### [New-DattoEDRAvSubmissionsUpsertWithWhere](site/AvSubmission/New-DattoEDRAvSubmissionsUpsertWithWhere.md)

Update an existing model instance or insert a new one into the data source based on the where criteria

### [New-DattoEDRBmsConfigurationConfig](site/BmsConfiguration/New-DattoEDRBmsConfigurationConfig.md)

Calls the POST method of the /api/BmsConfiguration/config endpoint

### [New-DattoEDRBmsConfigurationMappingsAccounts](site/BmsConfiguration/New-DattoEDRBmsConfigurationMappingsAccounts.md)

Calls the POST method of the /api/BmsConfiguration/mappings/accounts endpoint

### [New-DattoEDRBmsConfigurationMappingsAccountsUnmap](site/BmsConfiguration/New-DattoEDRBmsConfigurationMappingsAccountsUnmap.md)

Calls the POST method of the /api/BmsConfiguration/mappings/accounts/unmap endpoint

### [New-DattoEDRBmsConfigurationMappingsSeverities](site/BmsConfiguration/New-DattoEDRBmsConfigurationMappingsSeverities.md)

Calls the POST method of the /api/BmsConfiguration/mappings/severities endpoint

### [New-DattoEDRBoxAccountsComments](site/BoxAccount/New-DattoEDRBoxAccountsComments.md)

Creates a new instance in comments of this model

### [New-DattoEDRBoxAccountsCsv](site/BoxAccount/New-DattoEDRBoxAccountsCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRBoxApplicationsCsv](site/BoxApplication/New-DattoEDRBoxApplicationsCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRBoxArtifactsAnalyze](site/BoxArtifact/New-DattoEDRBoxArtifactsAnalyze.md)

Submits all files for advanced analysis that match the where condition up to a maximum of 100 files. Previously analyzed files will be excluded

### [New-DattoEDRBoxArtifactsCsv](site/BoxArtifact/New-DattoEDRBoxArtifactsCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRBoxArtifactsFlag](site/BoxArtifact/New-DattoEDRBoxArtifactsFlag.md)

Flags all files that match the supplied where condition

### [New-DattoEDRBoxAutostartsAnalyze](site/BoxAutostart/New-DattoEDRBoxAutostartsAnalyze.md)

Submits all files for advanced analysis that match the where condition up to a maximum of 100 files. Previously analyzed files will be excluded

### [New-DattoEDRBoxAutostartsCsv](site/BoxAutostart/New-DattoEDRBoxAutostartsCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRBoxAutostartsFlag](site/BoxAutostart/New-DattoEDRBoxAutostartsFlag.md)

Flags all files that match the supplied where condition

### [New-DattoEDRBoxConnections](site/BoxConnection/New-DattoEDRBoxConnections.md)

Create a new instance of the model and persist it into the data source

### [New-DattoEDRBoxConnectionsChangeStream](site/BoxConnection/New-DattoEDRBoxConnectionsChangeStream.md)

Create a change stream

### [New-DattoEDRBoxConnectionsCsv](site/BoxConnection/New-DattoEDRBoxConnectionsCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRBoxConnectionsReplace](site/BoxConnection/New-DattoEDRBoxConnectionsReplace.md)

Replace attributes for a model instance and persist it into the data source

### [New-DattoEDRBoxConnectionsReplaceOrCreate](site/BoxConnection/New-DattoEDRBoxConnectionsReplaceOrCreate.md)

Replace an existing model instance or insert a new one into the data source

### [New-DattoEDRBoxConnectionsUpdate](site/BoxConnection/New-DattoEDRBoxConnectionsUpdate.md)

Update instances of the model matched by {{where}} from the data source

### [New-DattoEDRBoxConnectionsUpsertWithWhere](site/BoxConnection/New-DattoEDRBoxConnectionsUpsertWithWhere.md)

Update an existing model instance or insert a new one into the data source based on the where criteria

### [New-DattoEDRBoxDriversAnalyze](site/BoxDriver/New-DattoEDRBoxDriversAnalyze.md)

Submits all files for advanced analysis that match the where condition up to a maximum of 100 files. Previously analyzed files will be excluded

### [New-DattoEDRBoxDriversCsv](site/BoxDriver/New-DattoEDRBoxDriversCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRBoxDriversFlag](site/BoxDriver/New-DattoEDRBoxDriversFlag.md)

Flags all files that match the supplied where condition

### [New-DattoEDRBoxes](site/Box/New-DattoEDRBoxes.md)

Create a new instance of the model and persist it into the data source

### [New-DattoEDRBoxesChangeStream](site/Box/New-DattoEDRBoxesChangeStream.md)

Create a change stream

### [New-DattoEDRBoxesCsv](site/Box/New-DattoEDRBoxesCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRBoxesRefresh](site/Box/New-DattoEDRBoxesRefresh.md)

Refreshes timebox data

### [New-DattoEDRBoxesReplace](site/Box/New-DattoEDRBoxesReplace.md)

Replace attributes for a model instance and persist it into the data source

### [New-DattoEDRBoxesReplaceOrCreate](site/Box/New-DattoEDRBoxesReplaceOrCreate.md)

Replace an existing model instance or insert a new one into the data source

### [New-DattoEDRBoxesUpdate](site/Box/New-DattoEDRBoxesUpdate.md)

Update instances of the model matched by {{where}} from the data source

### [New-DattoEDRBoxesUpsertWithWhere](site/Box/New-DattoEDRBoxesUpsertWithWhere.md)

Update an existing model instance or insert a new one into the data source based on the where criteria

### [New-DattoEDRBoxExtensionsCsv](site/BoxExtension/New-DattoEDRBoxExtensionsCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRBoxHostsComments](site/BoxHost/New-DattoEDRBoxHostsComments.md)

Creates a new instance in comments of this model

### [New-DattoEDRBoxHostsCsv](site/BoxHost/New-DattoEDRBoxHostsCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRBoxMemscans](site/BoxMemscan/New-DattoEDRBoxMemscans.md)

Create a new instance of the model and persist it into the data source

### [New-DattoEDRBoxMemscansChangeStream](site/BoxMemscan/New-DattoEDRBoxMemscansChangeStream.md)

Create a change stream

### [New-DattoEDRBoxMemscansComments](site/BoxMemscan/New-DattoEDRBoxMemscansComments.md)

Creates a new instance in comments of this model

### [New-DattoEDRBoxMemscansCsv](site/BoxMemscan/New-DattoEDRBoxMemscansCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRBoxMemscansFlag](site/BoxMemscan/New-DattoEDRBoxMemscansFlag.md)

Flags all files that match the supplied where condition

### [New-DattoEDRBoxMemscansReplace](site/BoxMemscan/New-DattoEDRBoxMemscansReplace.md)

Replace attributes for a model instance and persist it into the data source

### [New-DattoEDRBoxMemscansReplaceOrCreate](site/BoxMemscan/New-DattoEDRBoxMemscansReplaceOrCreate.md)

Replace an existing model instance or insert a new one into the data source

### [New-DattoEDRBoxMemscansUpdate](site/BoxMemscan/New-DattoEDRBoxMemscansUpdate.md)

Update instances of the model matched by {{where}} from the data source

### [New-DattoEDRBoxMemscansUpsertWithWhere](site/BoxMemscan/New-DattoEDRBoxMemscansUpsertWithWhere.md)

Update an existing model instance or insert a new one into the data source based on the where criteria

### [New-DattoEDRBoxModulesAnalyze](site/BoxModule/New-DattoEDRBoxModulesAnalyze.md)

Submits all files for advanced analysis that match the where condition up to a maximum of 100 files. Previously analyzed files will be excluded

### [New-DattoEDRBoxModulesCsv](site/BoxModule/New-DattoEDRBoxModulesCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRBoxModulesFlag](site/BoxModule/New-DattoEDRBoxModulesFlag.md)

Flags all files that match the supplied where condition

### [New-DattoEDRBoxProcessesAnalyze](site/BoxProcess/New-DattoEDRBoxProcessesAnalyze.md)

Submits all files for advanced analysis that match the where condition up to a maximum of 100 files. Previously analyzed files will be excluded

### [New-DattoEDRBoxProcessesCsv](site/BoxProcess/New-DattoEDRBoxProcessesCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRBoxProcessesFlag](site/BoxProcess/New-DattoEDRBoxProcessesFlag.md)

Flags all files that match the supplied where condition

### [New-DattoEDRBoxScriptsAnalyze](site/BoxScript/New-DattoEDRBoxScriptsAnalyze.md)

Submits all files for advanced analysis that match the where condition up to a maximum of 100 files. Previously analyzed files will be excluded

### [New-DattoEDRBoxScriptsCsv](site/BoxScript/New-DattoEDRBoxScriptsCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRBoxScriptsFlag](site/BoxScript/New-DattoEDRBoxScriptsFlag.md)

Flags all files that match the supplied where condition

### [New-DattoEDRControllers](site/Controller/New-DattoEDRControllers.md)

Create a new instance of the model and persist it into the data source

### [New-DattoEDRControllersApprove](site/Controller/New-DattoEDRControllersApprove.md)

Approve a controller registration request

### [New-DattoEDRControllersChangeStream](site/Controller/New-DattoEDRControllersChangeStream.md)

Create a change stream

### [New-DattoEDRControllersCsv](site/Controller/New-DattoEDRControllersCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRControllersDeny](site/Controller/New-DattoEDRControllersDeny.md)

Deny a controller registration request

### [New-DattoEDRControllersHeartbeat](site/Controller/New-DattoEDRControllersHeartbeat.md)

Submit host updates and retrieve a job (if available)

### [New-DattoEDRControllersReplace](site/Controller/New-DattoEDRControllersReplace.md)

Replace attributes for a model instance and persist it into the data source

### [New-DattoEDRControllersReplaceOrCreate](site/Controller/New-DattoEDRControllersReplaceOrCreate.md)

Replace an existing model instance or insert a new one into the data source

### [New-DattoEDRControllersUpdate](site/Controller/New-DattoEDRControllersUpdate.md)

Update instances of the model matched by {{where}} from the data source

### [New-DattoEDRControllersUpsertWithWhere](site/Controller/New-DattoEDRControllersUpsertWithWhere.md)

Update an existing model instance or insert a new one into the data source based on the where criteria

### [New-DattoEDRDashboardDataCsv](site/DashboardData/New-DattoEDRDashboardDataCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRDashboardDataRefreshDashboard](site/DashboardData/New-DattoEDRDashboardDataRefreshDashboard.md)

updates dashboard statistics

### [New-DattoEDRDeviceGroups](site/DeviceGroup/New-DattoEDRDeviceGroups.md)

Create a new instance of the model and persist it into the data source

### [New-DattoEDRDeviceGroupsChangeStream](site/DeviceGroup/New-DattoEDRDeviceGroupsChangeStream.md)

Create a change stream

### [New-DattoEDRDeviceGroupsCsv](site/DeviceGroup/New-DattoEDRDeviceGroupsCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRDeviceGroupsDelete](site/DeviceGroup/New-DattoEDRDeviceGroupsDelete.md)

destroy device groups by filter

### [New-DattoEDRDeviceGroupsReplace](site/DeviceGroup/New-DattoEDRDeviceGroupsReplace.md)

Replace attributes for a model instance and persist it into the data source

### [New-DattoEDRDeviceGroupsReplaceOrCreate](site/DeviceGroup/New-DattoEDRDeviceGroupsReplaceOrCreate.md)

Replace an existing model instance or insert a new one into the data source

### [New-DattoEDRDeviceGroupsUpdate](site/DeviceGroup/New-DattoEDRDeviceGroupsUpdate.md)

Update instances of the model matched by {{where}} from the data source

### [New-DattoEDRDeviceGroupsUpsertWithWhere](site/DeviceGroup/New-DattoEDRDeviceGroupsUpsertWithWhere.md)

Update an existing model instance or insert a new one into the data source based on the where criteria

### [New-DattoEDREdrAiAssists](site/EdrAiAssist/New-DattoEDREdrAiAssists.md)

Create a new instance of the model and persist it into the data source

### [New-DattoEDREdrAiAssistsChangeStream](site/EdrAiAssist/New-DattoEDREdrAiAssistsChangeStream.md)

Create a change stream

### [New-DattoEDREdrAiAssistsCsv](site/EdrAiAssist/New-DattoEDREdrAiAssistsCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDREdrAiAssistsFetchAnswer](site/EdrAiAssist/New-DattoEDREdrAiAssistsFetchAnswer.md)

Fetch answer for a specific prompt based on alert data

### [New-DattoEDREdrAiAssistsPromptsByRequiredFields](site/EdrAiAssist/New-DattoEDREdrAiAssistsPromptsByRequiredFields.md)

Fetch prompts filtered by required fields

### [New-DattoEDREdrAiAssistsReplace](site/EdrAiAssist/New-DattoEDREdrAiAssistsReplace.md)

Replace attributes for a model instance and persist it into the data source

### [New-DattoEDREdrAiAssistsReplaceOrCreate](site/EdrAiAssist/New-DattoEDREdrAiAssistsReplaceOrCreate.md)

Replace an existing model instance or insert a new one into the data source

### [New-DattoEDREdrAiAssistsTaskResult](site/EdrAiAssist/New-DattoEDREdrAiAssistsTaskResult.md)

Get the result of an AI analysis task

### [New-DattoEDREdrAiAssistsUpdate](site/EdrAiAssist/New-DattoEDREdrAiAssistsUpdate.md)

Update instances of the model matched by {{where}} from the data source

### [New-DattoEDREdrAiAssistsUpdateQuestions](site/EdrAiAssist/New-DattoEDREdrAiAssistsUpdateQuestions.md)

Update questions for EDR AI Assist

### [New-DattoEDREdrAiAssistsUpsertWithWhere](site/EdrAiAssist/New-DattoEDREdrAiAssistsUpsertWithWhere.md)

Update an existing model instance or insert a new one into the data source based on the where criteria

### [New-DattoEDRExtensionGlobalVariables](site/ExtensionGlobalVariable/New-DattoEDRExtensionGlobalVariables.md)

Create a new instance of the model and persist it into the data source

### [New-DattoEDRExtensionGlobalVariablesChangeStream](site/ExtensionGlobalVariable/New-DattoEDRExtensionGlobalVariablesChangeStream.md)

Create a change stream

### [New-DattoEDRExtensionGlobalVariablesCsv](site/ExtensionGlobalVariable/New-DattoEDRExtensionGlobalVariablesCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRExtensionGlobalVariablesReplace](site/ExtensionGlobalVariable/New-DattoEDRExtensionGlobalVariablesReplace.md)

Replace attributes for a model instance and persist it into the data source

### [New-DattoEDRExtensionGlobalVariablesReplaceOrCreate](site/ExtensionGlobalVariable/New-DattoEDRExtensionGlobalVariablesReplaceOrCreate.md)

Replace an existing model instance or insert a new one into the data source

### [New-DattoEDRExtensionGlobalVariablesUpdate](site/ExtensionGlobalVariable/New-DattoEDRExtensionGlobalVariablesUpdate.md)

Update instances of the model matched by {{where}} from the data source

### [New-DattoEDRExtensionGlobalVariablesUpsertWithWhere](site/ExtensionGlobalVariable/New-DattoEDRExtensionGlobalVariablesUpsertWithWhere.md)

Update an existing model instance or insert a new one into the data source based on the where criteria

### [New-DattoEDRExtensionResponseDetails](site/ExtensionResponseDetail/New-DattoEDRExtensionResponseDetails.md)

Create a new instance of the model and persist it into the data source

### [New-DattoEDRExtensionResponseDetailsChangeStream](site/ExtensionResponseDetail/New-DattoEDRExtensionResponseDetailsChangeStream.md)

Create a change stream

### [New-DattoEDRExtensionResponseDetailsCsv](site/ExtensionResponseDetail/New-DattoEDRExtensionResponseDetailsCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRExtensionResponseDetailsReplace](site/ExtensionResponseDetail/New-DattoEDRExtensionResponseDetailsReplace.md)

Replace attributes for a model instance and persist it into the data source

### [New-DattoEDRExtensionResponseDetailsReplaceOrCreate](site/ExtensionResponseDetail/New-DattoEDRExtensionResponseDetailsReplaceOrCreate.md)

Replace an existing model instance or insert a new one into the data source

### [New-DattoEDRExtensionResponseDetailsUpdate](site/ExtensionResponseDetail/New-DattoEDRExtensionResponseDetailsUpdate.md)

Update instances of the model matched by {{where}} from the data source

### [New-DattoEDRExtensionResponseDetailsUpsertWithWhere](site/ExtensionResponseDetail/New-DattoEDRExtensionResponseDetailsUpsertWithWhere.md)

Update an existing model instance or insert a new one into the data source based on the where criteria

### [New-DattoEDRExtensionResponseQueueDetails](site/ExtensionResponseQueueDetail/New-DattoEDRExtensionResponseQueueDetails.md)

Create a new instance of the model and persist it into the data source

### [New-DattoEDRExtensionResponseQueueDetailsChangeStream](site/ExtensionResponseQueueDetail/New-DattoEDRExtensionResponseQueueDetailsChangeStream.md)

Create a change stream

### [New-DattoEDRExtensionResponseQueueDetailsCsv](site/ExtensionResponseQueueDetail/New-DattoEDRExtensionResponseQueueDetailsCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRExtensionResponseQueueDetailsReplace](site/ExtensionResponseQueueDetail/New-DattoEDRExtensionResponseQueueDetailsReplace.md)

Replace attributes for a model instance and persist it into the data source

### [New-DattoEDRExtensionResponseQueueDetailsReplaceOrCreate](site/ExtensionResponseQueueDetail/New-DattoEDRExtensionResponseQueueDetailsReplaceOrCreate.md)

Replace an existing model instance or insert a new one into the data source

### [New-DattoEDRExtensionResponseQueueDetailsUpdate](site/ExtensionResponseQueueDetail/New-DattoEDRExtensionResponseQueueDetailsUpdate.md)

Update instances of the model matched by {{where}} from the data source

### [New-DattoEDRExtensionResponseQueueDetailsUpsertWithWhere](site/ExtensionResponseQueueDetail/New-DattoEDRExtensionResponseQueueDetailsUpsertWithWhere.md)

Update an existing model instance or insert a new one into the data source based on the where criteria

### [New-DattoEDRExtensionResponseQueues](site/ExtensionResponseQueue/New-DattoEDRExtensionResponseQueues.md)

Create a new instance of the model and persist it into the data source

### [New-DattoEDRExtensionResponseQueuesChangeStream](site/ExtensionResponseQueue/New-DattoEDRExtensionResponseQueuesChangeStream.md)

Create a change stream

### [New-DattoEDRExtensionResponseQueuesCsv](site/ExtensionResponseQueue/New-DattoEDRExtensionResponseQueuesCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRExtensionResponseQueuesReplace](site/ExtensionResponseQueue/New-DattoEDRExtensionResponseQueuesReplace.md)

Replace attributes for a model instance and persist it into the data source

### [New-DattoEDRExtensionResponseQueuesReplaceOrCreate](site/ExtensionResponseQueue/New-DattoEDRExtensionResponseQueuesReplaceOrCreate.md)

Replace an existing model instance or insert a new one into the data source

### [New-DattoEDRExtensionResponseQueuesUpdate](site/ExtensionResponseQueue/New-DattoEDRExtensionResponseQueuesUpdate.md)

Update instances of the model matched by {{where}} from the data source

### [New-DattoEDRExtensionResponseQueuesUpsertWithWhere](site/ExtensionResponseQueue/New-DattoEDRExtensionResponseQueuesUpsertWithWhere.md)

Update an existing model instance or insert a new one into the data source based on the where criteria

### [New-DattoEDRExtensionResponses](site/ExtensionResponse/New-DattoEDRExtensionResponses.md)

Create a new instance of the model and persist it into the data source

### [New-DattoEDRExtensionResponsesChangeStream](site/ExtensionResponse/New-DattoEDRExtensionResponsesChangeStream.md)

Create a change stream

### [New-DattoEDRExtensionResponsesCsv](site/ExtensionResponse/New-DattoEDRExtensionResponsesCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRExtensionResponsesExecute](site/ExtensionResponse/New-DattoEDRExtensionResponsesExecute.md)

executes an extension response

### [New-DattoEDRExtensionResponsesReplace](site/ExtensionResponse/New-DattoEDRExtensionResponsesReplace.md)

Replace attributes for a model instance and persist it into the data source

### [New-DattoEDRExtensionResponsesReplaceOrCreate](site/ExtensionResponse/New-DattoEDRExtensionResponsesReplaceOrCreate.md)

Replace an existing model instance or insert a new one into the data source

### [New-DattoEDRExtensionResponsesUpdate](site/ExtensionResponse/New-DattoEDRExtensionResponsesUpdate.md)

Update instances of the model matched by {{where}} from the data source

### [New-DattoEDRExtensionResponsesUpsertWithWhere](site/ExtensionResponse/New-DattoEDRExtensionResponsesUpsertWithWhere.md)

Update an existing model instance or insert a new one into the data source based on the where criteria

### [New-DattoEDRExtensionResultsByIdCsv](site/ExtensionResult/New-DattoEDRExtensionResultsByIdCsv.md)

gets the csv version of an extension result

### [New-DattoEDRExtensionResultsCsv](site/ExtensionResult/New-DattoEDRExtensionResultsCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRExtensions](site/Extension/New-DattoEDRExtensions.md)

Calls the POST method of the /api/Extensions endpoint

### [New-DattoEDRExtensionsCsv](site/Extension/New-DattoEDRExtensionsCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRExtensionsLatestVersion](site/Extension/New-DattoEDRExtensionsLatestVersion.md)

gets the latest version for an extension

### [New-DattoEDRExtensionsVersions](site/Extension/New-DattoEDRExtensionsVersions.md)

Creates a new instance in versions of this model

### [New-DattoEDRExtensionVersionsCsv](site/ExtensionVersion/New-DattoEDRExtensionVersionsCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRExtensionVersionsDetail](site/ExtensionVersion/New-DattoEDRExtensionVersionsDetail.md)

gets the latest version for an extension

### [New-DattoEDRExtensionVersionsResults](site/ExtensionVersion/New-DattoEDRExtensionVersionsResults.md)

Creates a new instance in results of this model

### [New-DattoEDRFileDwellTimesCsv](site/FileDwellTime/New-DattoEDRFileDwellTimesCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRFileRepLocalsAnalyze](site/FileRepLocal/New-DattoEDRFileRepLocalsAnalyze.md)

Submits this file for advanced analysis

### [New-DattoEDRFileRepLocalsCsv](site/FileRepLocal/New-DattoEDRFileRepLocalsCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRFileRepLocalsFlag](site/FileRepLocal/New-DattoEDRFileRepLocalsFlag.md)

Sets flag for model

### [New-DattoEDRFileRepLocalsRetrieve](site/FileRepLocal/New-DattoEDRFileRepLocalsRetrieve.md)

Requests retrieval of the file from a recently scanned agent

### [New-DattoEDRFileRepsCsv](site/FileRep/New-DattoEDRFileRepsCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRFlags](site/Flag/New-DattoEDRFlags.md)

Create a new instance of the model and persist it into the data source

### [New-DattoEDRFlagsChangeStream](site/Flag/New-DattoEDRFlagsChangeStream.md)

Create a change stream

### [New-DattoEDRFlagsCsv](site/Flag/New-DattoEDRFlagsCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRFlagsReplace](site/Flag/New-DattoEDRFlagsReplace.md)

Replace attributes for a model instance and persist it into the data source

### [New-DattoEDRFlagsReplaceOrCreate](site/Flag/New-DattoEDRFlagsReplaceOrCreate.md)

Replace an existing model instance or insert a new one into the data source

### [New-DattoEDRFlagsUpdate](site/Flag/New-DattoEDRFlagsUpdate.md)

Update instances of the model matched by {{where}} from the data source

### [New-DattoEDRFlagsUpsertWithWhere](site/Flag/New-DattoEDRFlagsUpsertWithWhere.md)

Update an existing model instance or insert a new one into the data source based on the where criteria

### [New-DattoEDRIntegrations](site/Integration/New-DattoEDRIntegrations.md)

Create a new instance of the model and persist it into the data source

### [New-DattoEDRIntegrationsChangeStream](site/Integration/New-DattoEDRIntegrationsChangeStream.md)

Create a change stream

### [New-DattoEDRIntegrationsCsv](site/Integration/New-DattoEDRIntegrationsCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRIntegrationsReplace](site/Integration/New-DattoEDRIntegrationsReplace.md)

Replace attributes for a model instance and persist it into the data source

### [New-DattoEDRIntegrationsReplaceOrCreate](site/Integration/New-DattoEDRIntegrationsReplaceOrCreate.md)

Replace an existing model instance or insert a new one into the data source

### [New-DattoEDRIntegrationsUpdate](site/Integration/New-DattoEDRIntegrationsUpdate.md)

Update instances of the model matched by {{where}} from the data source

### [New-DattoEDRIntegrationsUpsertWithWhere](site/Integration/New-DattoEDRIntegrationsUpsertWithWhere.md)

Update an existing model instance or insert a new one into the data source based on the where criteria

### [New-DattoEDRJobsComplete](site/System/New-DattoEDRJobsComplete.md)

Marks a job as completed

### [New-DattoEDRJobsDelete](site/System/New-DattoEDRJobsDelete.md)

Deletes a job by name and id

### [New-DattoEDRJobsFail](site/System/New-DattoEDRJobsFail.md)

Marks a job as failed

### [New-DattoEDRJobsSend](site/System/New-DattoEDRJobsSend.md)

Creates a new job

### [New-DattoEDRLicenseAllocationTrackingHistoryCsv](site/LicenseAllocationTrackingHistory/New-DattoEDRLicenseAllocationTrackingHistoryCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRLocationDetails](site/LocationDetail/New-DattoEDRLocationDetails.md)

Create a new instance of the model and persist it into the data source

### [New-DattoEDRLocationDetailsAgents](site/LocationDetail/New-DattoEDRLocationDetailsAgents.md)

Creates a new instance in agents of this model

### [New-DattoEDRLocationDetailsChangeStream](site/LocationDetail/New-DattoEDRLocationDetailsChangeStream.md)

Create a change stream

### [New-DattoEDRLocationDetailsCsv](site/LocationDetail/New-DattoEDRLocationDetailsCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRLocationDetailsReplace](site/LocationDetail/New-DattoEDRLocationDetailsReplace.md)

Replace attributes for a model instance and persist it into the data source

### [New-DattoEDRLocationDetailsReplaceOrCreate](site/LocationDetail/New-DattoEDRLocationDetailsReplaceOrCreate.md)

Replace an existing model instance or insert a new one into the data source

### [New-DattoEDRLocationDetailsUpdate](site/LocationDetail/New-DattoEDRLocationDetailsUpdate.md)

Update instances of the model matched by {{where}} from the data source

### [New-DattoEDRLocationDetailsUpsertWithWhere](site/LocationDetail/New-DattoEDRLocationDetailsUpsertWithWhere.md)

Update an existing model instance or insert a new one into the data source based on the where criteria

### [New-DattoEDRLocations](site/Location/New-DattoEDRLocations.md)

Create a new instance of the model and persist it into the data source

### [New-DattoEDRLocationsAgents](site/Location/New-DattoEDRLocationsAgents.md)

Creates a new instance in agents of this model

### [New-DattoEDRLocationsAssignPolicies](site/Location/New-DattoEDRLocationsAssignPolicies.md)

Assigns one or more policies to locations specified by locationsFilter

### [New-DattoEDRLocationsByIdScan](site/Location/New-DattoEDRLocationsByIdScan.md)

Scans devices in a target

### [New-DattoEDRLocationsChangeStream](site/Location/New-DattoEDRLocationsChangeStream.md)

Create a change stream

### [New-DattoEDRLocationsCsv](site/Location/New-DattoEDRLocationsCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRLocationsDeleteLocations](site/Location/New-DattoEDRLocationsDeleteLocations.md)

Calls the POST method of the /api/Locations/deleteLocations endpoint

### [New-DattoEDRLocationsMoveLocations](site/Location/New-DattoEDRLocationsMoveLocations.md)

Calls the POST method of the /api/Locations/moveLocations endpoint

### [New-DattoEDRLocationsReplace](site/Location/New-DattoEDRLocationsReplace.md)

Replace attributes for a model instance and persist it into the data source

### [New-DattoEDRLocationsReplaceOrCreate](site/Location/New-DattoEDRLocationsReplaceOrCreate.md)

Replace an existing model instance or insert a new one into the data source

### [New-DattoEDRLocationsScan](site/Location/New-DattoEDRLocationsScan.md)

Scan locations

### [New-DattoEDRLocationsSecurityInsightsGenerate](site/Location/New-DattoEDRLocationsSecurityInsightsGenerate.md)

Manually trigger security insights generation for a location

### [New-DattoEDRLocationsUpdate](site/Location/New-DattoEDRLocationsUpdate.md)

Update instances of the model matched by {{where}} from the data source

### [New-DattoEDRLocationsUploadCompleted](site/Location/New-DattoEDRLocationsUploadCompleted.md)

Signals a survey has been uploaded

### [New-DattoEDRLocationsUpsertWithWhere](site/Location/New-DattoEDRLocationsUpsertWithWhere.md)

Update an existing model instance or insert a new one into the data source based on the where criteria

### [New-DattoEDRLogs](site/System/New-DattoEDRLogs.md)

accepts logs from UI

### [New-DattoEDROrganizationDetails](site/OrganizationDetail/New-DattoEDROrganizationDetails.md)

Create a new instance of the model and persist it into the data source

### [New-DattoEDROrganizationDetailsChangeStream](site/OrganizationDetail/New-DattoEDROrganizationDetailsChangeStream.md)

Create a change stream

### [New-DattoEDROrganizationDetailsCsv](site/OrganizationDetail/New-DattoEDROrganizationDetailsCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDROrganizationDetailsLocations](site/OrganizationDetail/New-DattoEDROrganizationDetailsLocations.md)

Creates a new instance in locations of this model

### [New-DattoEDROrganizationDetailsReplace](site/OrganizationDetail/New-DattoEDROrganizationDetailsReplace.md)

Replace attributes for a model instance and persist it into the data source

### [New-DattoEDROrganizationDetailsReplaceOrCreate](site/OrganizationDetail/New-DattoEDROrganizationDetailsReplaceOrCreate.md)

Replace an existing model instance or insert a new one into the data source

### [New-DattoEDROrganizationDetailsUpdate](site/OrganizationDetail/New-DattoEDROrganizationDetailsUpdate.md)

Update instances of the model matched by {{where}} from the data source

### [New-DattoEDROrganizationDetailsUpsertWithWhere](site/OrganizationDetail/New-DattoEDROrganizationDetailsUpsertWithWhere.md)

Update an existing model instance or insert a new one into the data source based on the where criteria

### [New-DattoEDROrganizations](site/Organization/New-DattoEDROrganizations.md)

Create a new instance of the model and persist it into the data source

### [New-DattoEDROrganizationsChangeStream](site/Organization/New-DattoEDROrganizationsChangeStream.md)

Create a change stream

### [New-DattoEDROrganizationsCsv](site/Organization/New-DattoEDROrganizationsCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDROrganizationsLocations](site/Organization/New-DattoEDROrganizationsLocations.md)

Creates a new instance in locations of this model

### [New-DattoEDROrganizationsReplace](site/Organization/New-DattoEDROrganizationsReplace.md)

Replace attributes for a model instance and persist it into the data source

### [New-DattoEDROrganizationsReplaceOrCreate](site/Organization/New-DattoEDROrganizationsReplaceOrCreate.md)

Replace an existing model instance or insert a new one into the data source

### [New-DattoEDROrganizationsScan](site/Organization/New-DattoEDROrganizationsScan.md)

Scan Organizations

### [New-DattoEDROrganizationsUpdate](site/Organization/New-DattoEDROrganizationsUpdate.md)

Update instances of the model matched by {{where}} from the data source

### [New-DattoEDROrganizationsUpdateDesktopUi](site/Organization/New-DattoEDROrganizationsUpdateDesktopUi.md)

enables or disables and sets desktop ui settings to organization

### [New-DattoEDROrganizationsUpsertWithWhere](site/Organization/New-DattoEDROrganizationsUpsertWithWhere.md)

Update an existing model instance or insert a new one into the data source based on the where criteria

### [New-DattoEDRPersonalAccessTokensCountFilteredByUserEmail](site/PersonalAccessToken/New-DattoEDRPersonalAccessTokensCountFilteredByUserEmail.md)

Calls the POST method of the /api/PersonalAccessTokens/CountFilteredByUserEmail endpoint

### [New-DattoEDRPersonalAccessTokensCsv](site/PersonalAccessToken/New-DattoEDRPersonalAccessTokensCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRPersonalAccessTokensFilterByUserEmail](site/PersonalAccessToken/New-DattoEDRPersonalAccessTokensFilterByUserEmail.md)

Calls the POST method of the /api/PersonalAccessTokens/filterByUserEmail endpoint

### [New-DattoEDRPersonalAccessTokensGenerate](site/PersonalAccessToken/New-DattoEDRPersonalAccessTokensGenerate.md)

Calls the POST method of the /api/PersonalAccessTokens/generate endpoint

### [New-DattoEDRPolicies](site/Policy/New-DattoEDRPolicies.md)

Create a new instance of the model and persist it into the data source

### [New-DattoEDRPoliciesAddExclusion](site/Policy/New-DattoEDRPoliciesAddExclusion.md)

adds a path exclusion to a Datto AV policy

### [New-DattoEDRPoliciesAssignToLocation](site/Policy/New-DattoEDRPoliciesAssignToLocation.md)

assigns a policy to a location

### [New-DattoEDRPoliciesAssignToOrganization](site/Policy/New-DattoEDRPoliciesAssignToOrganization.md)

assigns a policy to an organization

### [New-DattoEDRPoliciesAssignToOrganizations](site/Policy/New-DattoEDRPoliciesAssignToOrganizations.md)

assigns a policy to multiple organizations

### [New-DattoEDRPoliciesClone](site/Policy/New-DattoEDRPoliciesClone.md)

Clone policy

### [New-DattoEDRPoliciesCsv](site/Policy/New-DattoEDRPoliciesCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRPoliciesDisableForLocationByLocationId](site/Policy/New-DattoEDRPoliciesDisableForLocationByLocationId.md)

disables a policy for a location

### [New-DattoEDRPoliciesDisableForOrganizationByOrganizationId](site/Policy/New-DattoEDRPoliciesDisableForOrganizationByOrganizationId.md)

disables a policy for a location

### [New-DattoEDRPoliciesEnableForLocationByLocationId](site/Policy/New-DattoEDRPoliciesEnableForLocationByLocationId.md)

enables a policy for a location

### [New-DattoEDRPoliciesEnableForOrganizationByOrganizationId](site/Policy/New-DattoEDRPoliciesEnableForOrganizationByOrganizationId.md)

enables a policy for a location

### [New-DattoEDRPoliciesParseCsvFile](site/Policy/New-DattoEDRPoliciesParseCsvFile.md)

Calls the POST method of the /api/Policies/parseCsvFile endpoint

### [New-DattoEDRPoliciesRemoveFromOrganizations](site/Policy/New-DattoEDRPoliciesRemoveFromOrganizations.md)

removes a policy from multiple organizations

### [New-DattoEDRPoliciesRemovePolicyAssignments](site/Policy/New-DattoEDRPoliciesRemovePolicyAssignments.md)

removes policies from a location

### [New-DattoEDRPoliciesReplace](site/Policy/New-DattoEDRPoliciesReplace.md)

Replace attributes for a model instance and persist it into the data source

### [New-DattoEDRPoliciesReplaceOrCreate](site/Policy/New-DattoEDRPoliciesReplaceOrCreate.md)

Replace an existing model instance or insert a new one into the data source

### [New-DattoEDRPoliciesScheduledScanJob](site/Policy/New-DattoEDRPoliciesScheduledScanJob.md)

Creates a new instance in scheduledScanJob of this model

### [New-DattoEDRPoliciesSetDefault](site/Policy/New-DattoEDRPoliciesSetDefault.md)

Sets a policy as default for given policy type

### [New-DattoEDRPoliciesToggleEnabled](site/Policy/New-DattoEDRPoliciesToggleEnabled.md)

Calls the POST method of the /api/Policies/toggleEnabled endpoint

### [New-DattoEDRPoliciesUpdate](site/Policy/New-DattoEDRPoliciesUpdate.md)

Update instances of the model matched by {{where}} from the data source

### [New-DattoEDRPoliciesUpsertWithWhere](site/Policy/New-DattoEDRPoliciesUpsertWithWhere.md)

Update an existing model instance or insert a new one into the data source based on the where criteria

### [New-DattoEDRPolicyDetails](site/PolicyDetail/New-DattoEDRPolicyDetails.md)

Create a new instance of the model and persist it into the data source

### [New-DattoEDRPolicyDetailsChangeStream](site/PolicyDetail/New-DattoEDRPolicyDetailsChangeStream.md)

Create a change stream

### [New-DattoEDRPolicyDetailsCsv](site/PolicyDetail/New-DattoEDRPolicyDetailsCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRPolicyDetailsReplace](site/PolicyDetail/New-DattoEDRPolicyDetailsReplace.md)

Replace attributes for a model instance and persist it into the data source

### [New-DattoEDRPolicyDetailsReplaceOrCreate](site/PolicyDetail/New-DattoEDRPolicyDetailsReplaceOrCreate.md)

Replace an existing model instance or insert a new one into the data source

### [New-DattoEDRPolicyDetailsScheduledScanJob](site/PolicyDetail/New-DattoEDRPolicyDetailsScheduledScanJob.md)

Creates a new instance in scheduledScanJob of this model

### [New-DattoEDRPolicyDetailsUpdate](site/PolicyDetail/New-DattoEDRPolicyDetailsUpdate.md)

Update instances of the model matched by {{where}} from the data source

### [New-DattoEDRPolicyDetailsUpsertWithWhere](site/PolicyDetail/New-DattoEDRPolicyDetailsUpsertWithWhere.md)

Update an existing model instance or insert a new one into the data source based on the where criteria

### [New-DattoEDRPsaConfigurationConfig](site/PsaConfiguration/New-DattoEDRPsaConfigurationConfig.md)

Calls the POST method of the /api/PsaConfiguration/config endpoint

### [New-DattoEDRPsaConfigurationMappingsAccounts](site/PsaConfiguration/New-DattoEDRPsaConfigurationMappingsAccounts.md)

Calls the POST method of the /api/PsaConfiguration/mappings/accounts endpoint

### [New-DattoEDRPsaConfigurationMappingsAlerts](site/PsaConfiguration/New-DattoEDRPsaConfigurationMappingsAlerts.md)

Calls the POST method of the /api/PsaConfiguration/mappings/alerts endpoint

### [New-DattoEDRPsaConfigurationMappingsSeverities](site/PsaConfiguration/New-DattoEDRPsaConfigurationMappingsSeverities.md)

Calls the POST method of the /api/PsaConfiguration/mappings/severities endpoint

### [New-DattoEDRPsaConfigurationRefreshAccount](site/PsaConfiguration/New-DattoEDRPsaConfigurationRefreshAccount.md)

Calls the POST method of the /api/PsaConfiguration/refreshAccount endpoint

### [New-DattoEDRPsaConfigurationUnmap](site/PsaConfiguration/New-DattoEDRPsaConfigurationUnmap.md)

Calls the POST method of the /api/PsaConfiguration/unmap endpoint

### [New-DattoEDRPsaConfigurationWebhookCallback](site/PsaConfiguration/New-DattoEDRPsaConfigurationWebhookCallback.md)

Calls the POST method of the /api/PsaConfiguration/webhook/callback endpoint

### [New-DattoEDRPsaConfigurationWebhookDeactivate](site/PsaConfiguration/New-DattoEDRPsaConfigurationWebhookDeactivate.md)

Calls the POST method of the /api/PsaConfiguration/webhook/deactivate endpoint

### [New-DattoEDRPulsewayConfigurationAuthcode](site/PulsewayConfiguration/New-DattoEDRPulsewayConfigurationAuthcode.md)

PULSEWAY callback endpoint

### [New-DattoEDRPulsewayConfigurationConfigSettings](site/PulsewayConfiguration/New-DattoEDRPulsewayConfigurationConfigSettings.md)

Save PULSEWAY configuration settings

### [New-DattoEDRPulsewayConfigurationConnect](site/PulsewayConfiguration/New-DattoEDRPulsewayConfigurationConnect.md)

Set server URL and alert options for PULSEWAY integration

### [New-DattoEDRQuarantinedFiles](site/QuarantinedFile/New-DattoEDRQuarantinedFiles.md)

Create a new instance of the model and persist it into the data source

### [New-DattoEDRQuarantinedFilesChangeStream](site/QuarantinedFile/New-DattoEDRQuarantinedFilesChangeStream.md)

Create a change stream

### [New-DattoEDRQuarantinedFilesCreateDeleteFileJobs](site/QuarantinedFile/New-DattoEDRQuarantinedFilesCreateDeleteFileJobs.md)

creates agent jobs to delete quarantined files

### [New-DattoEDRQuarantinedFilesCreateRestoreFileJobs](site/QuarantinedFile/New-DattoEDRQuarantinedFilesCreateRestoreFileJobs.md)

creates agent jobs to restore quarantined files

### [New-DattoEDRQuarantinedFilesCsv](site/QuarantinedFile/New-DattoEDRQuarantinedFilesCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRQuarantinedFilesReplace](site/QuarantinedFile/New-DattoEDRQuarantinedFilesReplace.md)

Replace attributes for a model instance and persist it into the data source

### [New-DattoEDRQuarantinedFilesReplaceOrCreate](site/QuarantinedFile/New-DattoEDRQuarantinedFilesReplaceOrCreate.md)

Replace an existing model instance or insert a new one into the data source

### [New-DattoEDRQuarantinedFilesUpdate](site/QuarantinedFile/New-DattoEDRQuarantinedFilesUpdate.md)

Update instances of the model matched by {{where}} from the data source

### [New-DattoEDRQuarantinedFilesUpsertWithWhere](site/QuarantinedFile/New-DattoEDRQuarantinedFilesUpsertWithWhere.md)

Update an existing model instance or insert a new one into the data source based on the where criteria

### [New-DattoEDRReports](site/Report/New-DattoEDRReports.md)

Create a new instance of the model and persist it into the data source

### [New-DattoEDRReportsChangeStream](site/Report/New-DattoEDRReportsChangeStream.md)

Create a change stream

### [New-DattoEDRReportsCsv](site/Report/New-DattoEDRReportsCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRReportsGenerate](site/Report/New-DattoEDRReportsGenerate.md)

initiates generation of a report

### [New-DattoEDRReportsReplace](site/Report/New-DattoEDRReportsReplace.md)

Replace attributes for a model instance and persist it into the data source

### [New-DattoEDRReportsReplaceOrCreate](site/Report/New-DattoEDRReportsReplaceOrCreate.md)

Replace an existing model instance or insert a new one into the data source

### [New-DattoEDRReportsUpdate](site/Report/New-DattoEDRReportsUpdate.md)

Update instances of the model matched by {{where}} from the data source

### [New-DattoEDRReportsUpsertWithWhere](site/Report/New-DattoEDRReportsUpsertWithWhere.md)

Update an existing model instance or insert a new one into the data source based on the where criteria

### [New-DattoEDRResponseOverride](site/ResponseOverride/New-DattoEDRResponseOverride.md)

Create a new instance of the model and persist it into the data source

### [New-DattoEDRResponseOverrideAddOverrides](site/ResponseOverride/New-DattoEDRResponseOverrideAddOverrides.md)

Calls the POST method of the /api/ResponseOverride/add-overrides endpoint

### [New-DattoEDRResponseOverrideBulkUpdate](site/ResponseOverride/New-DattoEDRResponseOverrideBulkUpdate.md)

Calls the POST method of the /api/ResponseOverride/bulk-update endpoint

### [New-DattoEDRResponseOverrideChangeStream](site/ResponseOverride/New-DattoEDRResponseOverrideChangeStream.md)

Create a change stream

### [New-DattoEDRResponseOverrideCsv](site/ResponseOverride/New-DattoEDRResponseOverrideCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRResponseOverrideListCsv](site/ResponseOverrideList/New-DattoEDRResponseOverrideListCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRResponseOverrideReplace](site/ResponseOverride/New-DattoEDRResponseOverrideReplace.md)

Replace attributes for a model instance and persist it into the data source

### [New-DattoEDRResponseOverrideReplaceOrCreate](site/ResponseOverride/New-DattoEDRResponseOverrideReplaceOrCreate.md)

Replace an existing model instance or insert a new one into the data source

### [New-DattoEDRResponseOverrideUpdate](site/ResponseOverride/New-DattoEDRResponseOverrideUpdate.md)

Update instances of the model matched by {{where}} from the data source

### [New-DattoEDRResponseOverrideUpsertWithWhere](site/ResponseOverride/New-DattoEDRResponseOverrideUpsertWithWhere.md)

Update an existing model instance or insert a new one into the data source based on the where criteria

### [New-DattoEDRRoles](site/Role/New-DattoEDRRoles.md)

Create a new instance of the model and persist it into the data source

### [New-DattoEDRRolesChangeStream](site/Role/New-DattoEDRRolesChangeStream.md)

Create a change stream

### [New-DattoEDRRolesPrincipals](site/Role/New-DattoEDRRolesPrincipals.md)

Creates a new instance in principals of this model

### [New-DattoEDRRolesReplace](site/Role/New-DattoEDRRolesReplace.md)

Replace attributes for a model instance and persist it into the data source

### [New-DattoEDRRolesReplaceOrCreate](site/Role/New-DattoEDRRolesReplaceOrCreate.md)

Replace an existing model instance or insert a new one into the data source

### [New-DattoEDRRolesUpdate](site/Role/New-DattoEDRRolesUpdate.md)

Update instances of the model matched by {{where}} from the data source

### [New-DattoEDRRolesUpsertWithWhere](site/Role/New-DattoEDRRolesUpsertWithWhere.md)

Update an existing model instance or insert a new one into the data source based on the where criteria

### [New-DattoEDRRollbackFromAlertTrackings](site/RollbackFromAlertTracking/New-DattoEDRRollbackFromAlertTrackings.md)

Create a new instance of the model and persist it into the data source

### [New-DattoEDRRollbackFromAlertTrackingsChangeStream](site/RollbackFromAlertTracking/New-DattoEDRRollbackFromAlertTrackingsChangeStream.md)

Create a change stream

### [New-DattoEDRRollbackFromAlertTrackingsCsv](site/RollbackFromAlertTracking/New-DattoEDRRollbackFromAlertTrackingsCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRRollbackFromAlertTrackingsReplace](site/RollbackFromAlertTracking/New-DattoEDRRollbackFromAlertTrackingsReplace.md)

Replace attributes for a model instance and persist it into the data source

### [New-DattoEDRRollbackFromAlertTrackingsReplaceOrCreate](site/RollbackFromAlertTracking/New-DattoEDRRollbackFromAlertTrackingsReplaceOrCreate.md)

Replace an existing model instance or insert a new one into the data source

### [New-DattoEDRRollbackFromAlertTrackingsUpdate](site/RollbackFromAlertTracking/New-DattoEDRRollbackFromAlertTrackingsUpdate.md)

Update instances of the model matched by {{where}} from the data source

### [New-DattoEDRRollbackFromAlertTrackingsUpsertWithWhere](site/RollbackFromAlertTracking/New-DattoEDRRollbackFromAlertTrackingsUpsertWithWhere.md)

Update an existing model instance or insert a new one into the data source based on the where criteria

### [New-DattoEDRRuleActions](site/RuleAction/New-DattoEDRRuleActions.md)

Create a new instance of the model and persist it into the data source

### [New-DattoEDRRuleActionsChangeStream](site/RuleAction/New-DattoEDRRuleActionsChangeStream.md)

Create a change stream

### [New-DattoEDRRuleActionsCsv](site/RuleAction/New-DattoEDRRuleActionsCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRRuleActionsReplace](site/RuleAction/New-DattoEDRRuleActionsReplace.md)

Replace attributes for a model instance and persist it into the data source

### [New-DattoEDRRuleActionsReplaceOrCreate](site/RuleAction/New-DattoEDRRuleActionsReplaceOrCreate.md)

Replace an existing model instance or insert a new one into the data source

### [New-DattoEDRRuleActionsUpdate](site/RuleAction/New-DattoEDRRuleActionsUpdate.md)

Update instances of the model matched by {{where}} from the data source

### [New-DattoEDRRuleActionsUpsertWithWhere](site/RuleAction/New-DattoEDRRuleActionsUpsertWithWhere.md)

Update an existing model instance or insert a new one into the data source based on the where criteria

### [New-DattoEDRRuleDetailsActions](site/RuleDetail/New-DattoEDRRuleDetailsActions.md)

Creates a new instance in actions of this model

### [New-DattoEDRRuleDetailsCsv](site/RuleDetail/New-DattoEDRRuleDetailsCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRRuleDetailsVersions](site/RuleDetail/New-DattoEDRRuleDetailsVersions.md)

Creates a new instance in versions of this model

### [New-DattoEDRRuleOverrides](site/RuleOverride/New-DattoEDRRuleOverrides.md)

Save override for a rule (severity and/or action)

### [New-DattoEDRRuleOverridesCsv](site/RuleOverride/New-DattoEDRRuleOverridesCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRRulePublishHistory](site/RulePublishHistory/New-DattoEDRRulePublishHistory.md)

Create a new instance of the model and persist it into the data source

### [New-DattoEDRRulePublishHistoryChangeStream](site/RulePublishHistory/New-DattoEDRRulePublishHistoryChangeStream.md)

Create a change stream

### [New-DattoEDRRulePublishHistoryCsv](site/RulePublishHistory/New-DattoEDRRulePublishHistoryCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRRulePublishHistoryReplace](site/RulePublishHistory/New-DattoEDRRulePublishHistoryReplace.md)

Replace attributes for a model instance and persist it into the data source

### [New-DattoEDRRulePublishHistoryReplaceOrCreate](site/RulePublishHistory/New-DattoEDRRulePublishHistoryReplaceOrCreate.md)

Replace an existing model instance or insert a new one into the data source

### [New-DattoEDRRulePublishHistoryUpdate](site/RulePublishHistory/New-DattoEDRRulePublishHistoryUpdate.md)

Update instances of the model matched by {{where}} from the data source

### [New-DattoEDRRulePublishHistoryUpsertWithWhere](site/RulePublishHistory/New-DattoEDRRulePublishHistoryUpsertWithWhere.md)

Update an existing model instance or insert a new one into the data source based on the where criteria

### [New-DattoEDRRuleResponse](site/RuleResponse/New-DattoEDRRuleResponse.md)

Create a new instance of the model and persist it into the data source

### [New-DattoEDRRuleResponseChangeStream](site/RuleResponse/New-DattoEDRRuleResponseChangeStream.md)

Create a change stream

### [New-DattoEDRRuleResponseCsv](site/RuleResponse/New-DattoEDRRuleResponseCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRRuleResponseReplace](site/RuleResponse/New-DattoEDRRuleResponseReplace.md)

Replace attributes for a model instance and persist it into the data source

### [New-DattoEDRRuleResponseReplaceOrCreate](site/RuleResponse/New-DattoEDRRuleResponseReplaceOrCreate.md)

Replace an existing model instance or insert a new one into the data source

### [New-DattoEDRRuleResponseUpdate](site/RuleResponse/New-DattoEDRRuleResponseUpdate.md)

Update instances of the model matched by {{where}} from the data source

### [New-DattoEDRRuleResponseUpsertWithWhere](site/RuleResponse/New-DattoEDRRuleResponseUpsertWithWhere.md)

Update an existing model instance or insert a new one into the data source based on the where criteria

### [New-DattoEDRRules](site/Rule/New-DattoEDRRules.md)

Calls the POST method of the /api/Rules endpoint

### [New-DattoEDRRulesActions](site/Rule/New-DattoEDRRulesActions.md)

Creates a new instance in actions of this model

### [New-DattoEDRRulesCsv](site/Rule/New-DattoEDRRulesCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRRulesLatestVersion](site/Rule/New-DattoEDRRulesLatestVersion.md)

gets the latest version for a rule

### [New-DattoEDRRulesLoadFiles](site/Rule/New-DattoEDRRulesLoadFiles.md)

Calls the POST method of the /api/Rules/loadFiles endpoint

### [New-DattoEDRRulesPublish](site/Rule/New-DattoEDRRulesPublish.md)

Publishes active rules to S3

### [New-DattoEDRRulesRulesExportPayload](site/Rule/New-DattoEDRRulesRulesExportPayload.md)

Calls the POST method of the /api/Rules/getRulesExportPayload endpoint

### [New-DattoEDRRulesToggleEnabled](site/Rule/New-DattoEDRRulesToggleEnabled.md)

Calls the POST method of the /api/Rules/toggleEnabled endpoint

### [New-DattoEDRRulesVersions](site/Rule/New-DattoEDRRulesVersions.md)

Creates a new instance in versions of this model

### [New-DattoEDRRuleVersions](site/RuleVersion/New-DattoEDRRuleVersions.md)

Create a new instance of the model and persist it into the data source

### [New-DattoEDRRuleVersionsCsv](site/RuleVersion/New-DattoEDRRuleVersionsCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRRuleVersionsDetail](site/RuleVersion/New-DattoEDRRuleVersionsDetail.md)

gets the latest version for a rule

### [New-DattoEDRScanExtensionInstancesCsv](site/ScanExtensionInstance/New-DattoEDRScanExtensionInstancesCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRScanHistoryTrackings](site/ScanHistoryTracking/New-DattoEDRScanHistoryTrackings.md)

Create a new instance of the model and persist it into the data source

### [New-DattoEDRScanHistoryTrackingsChangeStream](site/ScanHistoryTracking/New-DattoEDRScanHistoryTrackingsChangeStream.md)

Create a change stream

### [New-DattoEDRScanHistoryTrackingsCsv](site/ScanHistoryTracking/New-DattoEDRScanHistoryTrackingsCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRScanHistoryTrackingsExportReport](site/ScanHistoryTracking/New-DattoEDRScanHistoryTrackingsExportReport.md)

Export Datto AV Scan History to report

### [New-DattoEDRScanHistoryTrackingsReplace](site/ScanHistoryTracking/New-DattoEDRScanHistoryTrackingsReplace.md)

Replace attributes for a model instance and persist it into the data source

### [New-DattoEDRScanHistoryTrackingsReplaceOrCreate](site/ScanHistoryTracking/New-DattoEDRScanHistoryTrackingsReplaceOrCreate.md)

Replace an existing model instance or insert a new one into the data source

### [New-DattoEDRScanHistoryTrackingsUpdate](site/ScanHistoryTracking/New-DattoEDRScanHistoryTrackingsUpdate.md)

Update instances of the model matched by {{where}} from the data source

### [New-DattoEDRScanHistoryTrackingsUpsertWithWhere](site/ScanHistoryTracking/New-DattoEDRScanHistoryTrackingsUpsertWithWhere.md)

Update an existing model instance or insert a new one into the data source based on the where criteria

### [New-DattoEDRScheduledAdminNotifications](site/ScheduledAdminNotification/New-DattoEDRScheduledAdminNotifications.md)

Create a new instance of the model and persist it into the data source

### [New-DattoEDRScheduledAdminNotificationsChangeStream](site/ScheduledAdminNotification/New-DattoEDRScheduledAdminNotificationsChangeStream.md)

Create a change stream

### [New-DattoEDRScheduledAdminNotificationsCsv](site/ScheduledAdminNotification/New-DattoEDRScheduledAdminNotificationsCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRScheduledAdminNotificationsReplace](site/ScheduledAdminNotification/New-DattoEDRScheduledAdminNotificationsReplace.md)

Replace attributes for a model instance and persist it into the data source

### [New-DattoEDRScheduledAdminNotificationsReplaceOrCreate](site/ScheduledAdminNotification/New-DattoEDRScheduledAdminNotificationsReplaceOrCreate.md)

Replace an existing model instance or insert a new one into the data source

### [New-DattoEDRScheduledAdminNotificationsToggleEnabled](site/ScheduledAdminNotification/New-DattoEDRScheduledAdminNotificationsToggleEnabled.md)

Calls the POST method of the /api/ScheduledAdminNotifications/toggleEnabled endpoint

### [New-DattoEDRScheduledAdminNotificationsUpdate](site/ScheduledAdminNotification/New-DattoEDRScheduledAdminNotificationsUpdate.md)

Update instances of the model matched by {{where}} from the data source

### [New-DattoEDRScheduledAdminNotificationsUpsertWithWhere](site/ScheduledAdminNotification/New-DattoEDRScheduledAdminNotificationsUpsertWithWhere.md)

Update an existing model instance or insert a new one into the data source based on the where criteria

### [New-DattoEDRScheduledNotifications](site/ScheduledNotification/New-DattoEDRScheduledNotifications.md)

Create a new instance of the model and persist it into the data source

### [New-DattoEDRScheduledNotificationsChangeStream](site/ScheduledNotification/New-DattoEDRScheduledNotificationsChangeStream.md)

Create a change stream

### [New-DattoEDRScheduledNotificationsCsv](site/ScheduledNotification/New-DattoEDRScheduledNotificationsCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRScheduledNotificationsReplace](site/ScheduledNotification/New-DattoEDRScheduledNotificationsReplace.md)

Replace attributes for a model instance and persist it into the data source

### [New-DattoEDRScheduledNotificationsReplaceOrCreate](site/ScheduledNotification/New-DattoEDRScheduledNotificationsReplaceOrCreate.md)

Replace an existing model instance or insert a new one into the data source

### [New-DattoEDRScheduledNotificationsUpdate](site/ScheduledNotification/New-DattoEDRScheduledNotificationsUpdate.md)

Update instances of the model matched by {{where}} from the data source

### [New-DattoEDRScheduledNotificationsUpsertWithWhere](site/ScheduledNotification/New-DattoEDRScheduledNotificationsUpsertWithWhere.md)

Update an existing model instance or insert a new one into the data source based on the where criteria

### [New-DattoEDRScheduledReports](site/ScheduledReport/New-DattoEDRScheduledReports.md)

Create a new instance of the model and persist it into the data source

### [New-DattoEDRScheduledReportsChangeStream](site/ScheduledReport/New-DattoEDRScheduledReportsChangeStream.md)

Create a change stream

### [New-DattoEDRScheduledReportsCsv](site/ScheduledReport/New-DattoEDRScheduledReportsCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRScheduledReportsReplace](site/ScheduledReport/New-DattoEDRScheduledReportsReplace.md)

Replace attributes for a model instance and persist it into the data source

### [New-DattoEDRScheduledReportsReplaceOrCreate](site/ScheduledReport/New-DattoEDRScheduledReportsReplaceOrCreate.md)

Replace an existing model instance or insert a new one into the data source

### [New-DattoEDRScheduledReportsUpdate](site/ScheduledReport/New-DattoEDRScheduledReportsUpdate.md)

Update instances of the model matched by {{where}} from the data source

### [New-DattoEDRScheduledReportsUpsertWithWhere](site/ScheduledReport/New-DattoEDRScheduledReportsUpsertWithWhere.md)

Update an existing model instance or insert a new one into the data source based on the where criteria

### [New-DattoEDRSearchRequests](site/SearchRequest/New-DattoEDRSearchRequests.md)

Create a new instance of the model and persist it into the data source

### [New-DattoEDRSearchRequestsChangeStream](site/SearchRequest/New-DattoEDRSearchRequestsChangeStream.md)

Create a change stream

### [New-DattoEDRSearchRequestsCsv](site/SearchRequest/New-DattoEDRSearchRequestsCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRSearchRequestsReplace](site/SearchRequest/New-DattoEDRSearchRequestsReplace.md)

Replace attributes for a model instance and persist it into the data source

### [New-DattoEDRSearchRequestsReplaceOrCreate](site/SearchRequest/New-DattoEDRSearchRequestsReplaceOrCreate.md)

Replace an existing model instance or insert a new one into the data source

### [New-DattoEDRSearchRequestsUpdate](site/SearchRequest/New-DattoEDRSearchRequestsUpdate.md)

Update instances of the model matched by {{where}} from the data source

### [New-DattoEDRSearchRequestsUpsertWithWhere](site/SearchRequest/New-DattoEDRSearchRequestsUpsertWithWhere.md)

Update an existing model instance or insert a new one into the data source based on the where criteria

### [New-DattoEDRSearchResults](site/SearchResult/New-DattoEDRSearchResults.md)

Create a new instance of the model and persist it into the data source

### [New-DattoEDRSearchResultsChangeStream](site/SearchResult/New-DattoEDRSearchResultsChangeStream.md)

Create a change stream

### [New-DattoEDRSearchResultsCsv](site/SearchResult/New-DattoEDRSearchResultsCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRSearchResultsExportReport](site/SearchResult/New-DattoEDRSearchResultsExportReport.md)

schedules a scan for the location

### [New-DattoEDRSearchResultsReplace](site/SearchResult/New-DattoEDRSearchResultsReplace.md)

Replace attributes for a model instance and persist it into the data source

### [New-DattoEDRSearchResultsReplaceOrCreate](site/SearchResult/New-DattoEDRSearchResultsReplaceOrCreate.md)

Replace an existing model instance or insert a new one into the data source

### [New-DattoEDRSearchResultsUpdate](site/SearchResult/New-DattoEDRSearchResultsUpdate.md)

Update instances of the model matched by {{where}} from the data source

### [New-DattoEDRSearchResultsUpsertWithWhere](site/SearchResult/New-DattoEDRSearchResultsUpsertWithWhere.md)

Update an existing model instance or insert a new one into the data source based on the where criteria

### [New-DattoEDRSettings](site/Settings/New-DattoEDRSettings.md)

Create a new instance of the model and persist it into the data source

### [New-DattoEDRSettingsChangeStream](site/Settings/New-DattoEDRSettingsChangeStream.md)

Create a change stream

### [New-DattoEDRSettingsCsv](site/Settings/New-DattoEDRSettingsCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRSettingsReplace](site/Settings/New-DattoEDRSettingsReplace.md)

Replace attributes for a model instance and persist it into the data source

### [New-DattoEDRSettingsReplaceOrCreate](site/Settings/New-DattoEDRSettingsReplaceOrCreate.md)

Replace an existing model instance or insert a new one into the data source

### [New-DattoEDRSettingsSetApiTokenExpiredEnabledSetting](site/Settings/New-DattoEDRSettingsSetApiTokenExpiredEnabledSetting.md)

Calls the POST method of the /api/Settings/setApiTokenExpiredEnabledSetting endpoint

### [New-DattoEDRSettingsSetAvFileSubmissionEnabledSetting](site/Settings/New-DattoEDRSettingsSetAvFileSubmissionEnabledSetting.md)

Calls the POST method of the /api/Settings/setAvFileSubmissionEnabledSetting endpoint

### [New-DattoEDRSettingsSetDashboardUpdateStatus](site/Settings/New-DattoEDRSettingsSetDashboardUpdateStatus.md)

updates dashboardUpdateStatus

### [New-DattoEDRSettingsSetDeviceDisabledSetting](site/Settings/New-DattoEDRSettingsSetDeviceDisabledSetting.md)

Calls the POST method of the /api/Settings/setDeviceDisabledSetting endpoint

### [New-DattoEDRSettingsSetDeviceIsolatedEnabledSetting](site/Settings/New-DattoEDRSettingsSetDeviceIsolatedEnabledSetting.md)

Calls the POST method of the /api/Settings/setDeviceIsolatedEnabledSetting endpoint

### [New-DattoEDRSettingsSetDeviceOfflineEnabledSetting](site/Settings/New-DattoEDRSettingsSetDeviceOfflineEnabledSetting.md)

Calls the POST method of the /api/Settings/setDeviceOfflineEnabledSetting endpoint

### [New-DattoEDRSettingsSetEnforceK1Sso](site/Settings/New-DattoEDRSettingsSetEnforceK1Sso.md)

sets K1 SSO enforcement setting

### [New-DattoEDRSettingsUpdate](site/Settings/New-DattoEDRSettingsUpdate.md)

Update instances of the model matched by {{where}} from the data source

### [New-DattoEDRSettingsUpdateAutomaticFileAnalysis](site/Settings/New-DattoEDRSettingsUpdateAutomaticFileAnalysis.md)

enables or disables and sets size limit for automatic file analysis during scans

### [New-DattoEDRSettingsUpdateDesktopUiSettings](site/Settings/New-DattoEDRSettingsUpdateDesktopUiSettings.md)

enables or disables and sets desktop ui settings

### [New-DattoEDRSettingsUpdateRemoveInactiveAgents](site/Settings/New-DattoEDRSettingsUpdateRemoveInactiveAgents.md)

days after inactive devices will be removed

### [New-DattoEDRSettingsUpdateRestrictNonUsPersonnel](site/Settings/New-DattoEDRSettingsUpdateRestrictNonUsPersonnel.md)

when enabled will deny instance access to users in the Global-OutsideUs group

### [New-DattoEDRSettingsUpdateUninstallProtection](site/Settings/New-DattoEDRSettingsUpdateUninstallProtection.md)

enables or disables and sets uninstall token

### [New-DattoEDRSettingsUpsertWithWhere](site/Settings/New-DattoEDRSettingsUpsertWithWhere.md)

Update an existing model instance or insert a new one into the data source based on the where criteria

### [New-DattoEDRSuppressionRulePublishHistory](site/SuppressionRulePublishHistory/New-DattoEDRSuppressionRulePublishHistory.md)

Create a new instance of the model and persist it into the data source

### [New-DattoEDRSuppressionRulePublishHistoryChangeStream](site/SuppressionRulePublishHistory/New-DattoEDRSuppressionRulePublishHistoryChangeStream.md)

Create a change stream

### [New-DattoEDRSuppressionRulePublishHistoryCsv](site/SuppressionRulePublishHistory/New-DattoEDRSuppressionRulePublishHistoryCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRSuppressionRulePublishHistoryReplace](site/SuppressionRulePublishHistory/New-DattoEDRSuppressionRulePublishHistoryReplace.md)

Replace attributes for a model instance and persist it into the data source

### [New-DattoEDRSuppressionRulePublishHistoryReplaceOrCreate](site/SuppressionRulePublishHistory/New-DattoEDRSuppressionRulePublishHistoryReplaceOrCreate.md)

Replace an existing model instance or insert a new one into the data source

### [New-DattoEDRSuppressionRulePublishHistoryUpdate](site/SuppressionRulePublishHistory/New-DattoEDRSuppressionRulePublishHistoryUpdate.md)

Update instances of the model matched by {{where}} from the data source

### [New-DattoEDRSuppressionRulePublishHistoryUpsertWithWhere](site/SuppressionRulePublishHistory/New-DattoEDRSuppressionRulePublishHistoryUpsertWithWhere.md)

Update an existing model instance or insert a new one into the data source based on the where criteria

### [New-DattoEDRSuppressionRules](site/SuppressionRule/New-DattoEDRSuppressionRules.md)

Calls the POST method of the /api/SuppressionRules endpoint

### [New-DattoEDRSuppressionRulesCsv](site/SuppressionRule/New-DattoEDRSuppressionRulesCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRSuppressionRulesLatestVersion](site/SuppressionRule/New-DattoEDRSuppressionRulesLatestVersion.md)

gets the latest version for a suppression rule

### [New-DattoEDRSuppressionRulesPublish](site/SuppressionRule/New-DattoEDRSuppressionRulesPublish.md)

Publishes active suppression rules to S3

### [New-DattoEDRSuppressionRulesToggleEnabled](site/SuppressionRule/New-DattoEDRSuppressionRulesToggleEnabled.md)

Calls the POST method of the /api/SuppressionRules/toggleEnabled endpoint

### [New-DattoEDRSuppressionRulesVersions](site/SuppressionRule/New-DattoEDRSuppressionRulesVersions.md)

Creates a new instance in versions of this model

### [New-DattoEDRSuppressionRuleVersions](site/SuppressionRuleVersion/New-DattoEDRSuppressionRuleVersions.md)

Create a new instance of the model and persist it into the data source

### [New-DattoEDRSuppressionRuleVersionsCsv](site/SuppressionRuleVersion/New-DattoEDRSuppressionRuleVersionsCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRSuppressionRuleVersionsDetail](site/SuppressionRuleVersion/New-DattoEDRSuppressionRuleVersionsDetail.md)

gets the latest version for a suppression rule

### [New-DattoEDRSystemNotificationsArchive](site/SystemNotification/New-DattoEDRSystemNotificationsArchive.md)

Archives user notifications

### [New-DattoEDRSystemNotificationsCsv](site/SystemNotification/New-DattoEDRSystemNotificationsCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRSystemNotificationsUnarchive](site/SystemNotification/New-DattoEDRSystemNotificationsUnarchive.md)

Unarchives user notifications

### [New-DattoEDRTableView](site/TableView/New-DattoEDRTableView.md)

Create a new instance of the model and persist it into the data source

### [New-DattoEDRTableViewChangeStream](site/TableView/New-DattoEDRTableViewChangeStream.md)

Create a change stream

### [New-DattoEDRTableViewReplace](site/TableView/New-DattoEDRTableViewReplace.md)

Replace attributes for a model instance and persist it into the data source

### [New-DattoEDRTableViewReplaceOrCreate](site/TableView/New-DattoEDRTableViewReplaceOrCreate.md)

Replace an existing model instance or insert a new one into the data source

### [New-DattoEDRTableViewUpdate](site/TableView/New-DattoEDRTableViewUpdate.md)

Update instances of the model matched by {{where}} from the data source

### [New-DattoEDRTableViewUpsertWithWhere](site/TableView/New-DattoEDRTableViewUpsertWithWhere.md)

Update an existing model instance or insert a new one into the data source based on the where criteria

### [New-DattoEDRTargets](site/Target/New-DattoEDRTargets.md)

Create a new instance of the model and persist it into the data source

### [New-DattoEDRTargetsAgents](site/Target/New-DattoEDRTargetsAgents.md)

Creates a new instance in agents of this model

### [New-DattoEDRTargetsArchive](site/TargetArchive/New-DattoEDRTargetsArchive.md)

Create a new instance of the model and persist it into the data source

### [New-DattoEDRTargetsArchiveAgents](site/TargetArchive/New-DattoEDRTargetsArchiveAgents.md)

Creates a new instance in agents of this model

### [New-DattoEDRTargetsArchiveChangeStream](site/TargetArchive/New-DattoEDRTargetsArchiveChangeStream.md)

Create a change stream

### [New-DattoEDRTargetsArchiveCsv](site/TargetArchive/New-DattoEDRTargetsArchiveCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRTargetsArchiveReplace](site/TargetArchive/New-DattoEDRTargetsArchiveReplace.md)

Replace attributes for a model instance and persist it into the data source

### [New-DattoEDRTargetsArchiveReplaceOrCreate](site/TargetArchive/New-DattoEDRTargetsArchiveReplaceOrCreate.md)

Replace an existing model instance or insert a new one into the data source

### [New-DattoEDRTargetsArchiveUpdate](site/TargetArchive/New-DattoEDRTargetsArchiveUpdate.md)

Update instances of the model matched by {{where}} from the data source

### [New-DattoEDRTargetsArchiveUpsertWithWhere](site/TargetArchive/New-DattoEDRTargetsArchiveUpsertWithWhere.md)

Update an existing model instance or insert a new one into the data source based on the where criteria

### [New-DattoEDRTargetsChangeStream](site/Target/New-DattoEDRTargetsChangeStream.md)

Create a change stream

### [New-DattoEDRTargetsCsv](site/Target/New-DattoEDRTargetsCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRTargetsReplace](site/Target/New-DattoEDRTargetsReplace.md)

Replace attributes for a model instance and persist it into the data source

### [New-DattoEDRTargetsReplaceOrCreate](site/Target/New-DattoEDRTargetsReplaceOrCreate.md)

Replace an existing model instance or insert a new one into the data source

### [New-DattoEDRTargetsUpdate](site/Target/New-DattoEDRTargetsUpdate.md)

Update instances of the model matched by {{where}} from the data source

### [New-DattoEDRTargetsUpsertWithWhere](site/Target/New-DattoEDRTargetsUpsertWithWhere.md)

Update an existing model instance or insert a new one into the data source based on the where criteria

### [New-DattoEDRTenantInfo](site/TenantInfo/New-DattoEDRTenantInfo.md)

Create a new instance of the model and persist it into the data source

### [New-DattoEDRTenantInfoChangeStream](site/TenantInfo/New-DattoEDRTenantInfoChangeStream.md)

Create a change stream

### [New-DattoEDRTenantInfoCsv](site/TenantInfo/New-DattoEDRTenantInfoCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRTenantInfoDeleteLogo](site/TenantInfo/New-DattoEDRTenantInfoDeleteLogo.md)

Deletes current logo

### [New-DattoEDRTenantInfoLogoUpload](site/TenantInfo/New-DattoEDRTenantInfoLogoUpload.md)

Uploads logo

### [New-DattoEDRTenantInfoReplace](site/TenantInfo/New-DattoEDRTenantInfoReplace.md)

Replace attributes for a model instance and persist it into the data source

### [New-DattoEDRTenantInfoReplaceOrCreate](site/TenantInfo/New-DattoEDRTenantInfoReplaceOrCreate.md)

Replace an existing model instance or insert a new one into the data source

### [New-DattoEDRTenantInfoUpdate](site/TenantInfo/New-DattoEDRTenantInfoUpdate.md)

Update instances of the model matched by {{where}} from the data source

### [New-DattoEDRTenantInfoUpsertWithWhere](site/TenantInfo/New-DattoEDRTenantInfoUpsertWithWhere.md)

Update an existing model instance or insert a new one into the data source based on the where criteria

### [New-DattoEDRUninstallTokensTrackings](site/UninstallTokensTracking/New-DattoEDRUninstallTokensTrackings.md)

Create a new instance of the model and persist it into the data source

### [New-DattoEDRUninstallTokensTrackingsChangeStream](site/UninstallTokensTracking/New-DattoEDRUninstallTokensTrackingsChangeStream.md)

Create a change stream

### [New-DattoEDRUninstallTokensTrackingsCsv](site/UninstallTokensTracking/New-DattoEDRUninstallTokensTrackingsCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRUninstallTokensTrackingsGenerateUninstallToken](site/UninstallTokensTracking/New-DattoEDRUninstallTokensTrackingsGenerateUninstallToken.md)

generates uninstall token on server for organization and updates uninstall protection

### [New-DattoEDRUninstallTokensTrackingsReplace](site/UninstallTokensTracking/New-DattoEDRUninstallTokensTrackingsReplace.md)

Replace attributes for a model instance and persist it into the data source

### [New-DattoEDRUninstallTokensTrackingsReplaceOrCreate](site/UninstallTokensTracking/New-DattoEDRUninstallTokensTrackingsReplaceOrCreate.md)

Replace an existing model instance or insert a new one into the data source

### [New-DattoEDRUninstallTokensTrackingsUpdate](site/UninstallTokensTracking/New-DattoEDRUninstallTokensTrackingsUpdate.md)

Update instances of the model matched by {{where}} from the data source

### [New-DattoEDRUninstallTokensTrackingsUpdateUninstallProtection](site/UninstallTokensTracking/New-DattoEDRUninstallTokensTrackingsUpdateUninstallProtection.md)

enables or disables and sets uninstall token for organization

### [New-DattoEDRUninstallTokensTrackingsUpsertWithWhere](site/UninstallTokensTracking/New-DattoEDRUninstallTokensTrackingsUpsertWithWhere.md)

Update an existing model instance or insert a new one into the data source based on the where criteria

### [New-DattoEDRUserActionLogs](site/UserActionLogs/New-DattoEDRUserActionLogs.md)

Create a new instance of the model and persist it into the data source

### [New-DattoEDRUserActionLogsChangeStream](site/UserActionLogs/New-DattoEDRUserActionLogsChangeStream.md)

Create a change stream

### [New-DattoEDRUserActionLogsCsv](site/UserActionLogs/New-DattoEDRUserActionLogsCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRUserActionLogsInsertRecord](site/UserActionLogs/New-DattoEDRUserActionLogsInsertRecord.md)

insert record by action name and user id

### [New-DattoEDRUserActionLogsReplace](site/UserActionLogs/New-DattoEDRUserActionLogsReplace.md)

Replace attributes for a model instance and persist it into the data source

### [New-DattoEDRUserActionLogsReplaceOrCreate](site/UserActionLogs/New-DattoEDRUserActionLogsReplaceOrCreate.md)

Replace an existing model instance or insert a new one into the data source

### [New-DattoEDRUserActionLogsUpdate](site/UserActionLogs/New-DattoEDRUserActionLogsUpdate.md)

Update instances of the model matched by {{where}} from the data source

### [New-DattoEDRUserActionLogsUpsertWithWhere](site/UserActionLogs/New-DattoEDRUserActionLogsUpsertWithWhere.md)

Update an existing model instance or insert a new one into the data source based on the where criteria

### [New-DattoEDRUserActivities](site/UserActivity/New-DattoEDRUserActivities.md)

Create a new instance of the model and persist it into the data source

### [New-DattoEDRUserActivitiesChangeStream](site/UserActivity/New-DattoEDRUserActivitiesChangeStream.md)

Create a change stream

### [New-DattoEDRUserActivitiesCsv](site/UserActivity/New-DattoEDRUserActivitiesCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRUserActivitiesReplace](site/UserActivity/New-DattoEDRUserActivitiesReplace.md)

Replace attributes for a model instance and persist it into the data source

### [New-DattoEDRUserActivitiesReplaceOrCreate](site/UserActivity/New-DattoEDRUserActivitiesReplaceOrCreate.md)

Replace an existing model instance or insert a new one into the data source

### [New-DattoEDRUserActivitiesUpdate](site/UserActivity/New-DattoEDRUserActivitiesUpdate.md)

Update instances of the model matched by {{where}} from the data source

### [New-DattoEDRUserActivitiesUpsertWithWhere](site/UserActivity/New-DattoEDRUserActivitiesUpsertWithWhere.md)

Update an existing model instance or insert a new one into the data source based on the where criteria

### [New-DattoEDRUserCommentMetadata](site/UserCommentMetadata/New-DattoEDRUserCommentMetadata.md)

Create a new instance of the model and persist it into the data source

### [New-DattoEDRUserCommentMetadataChangeStream](site/UserCommentMetadata/New-DattoEDRUserCommentMetadataChangeStream.md)

Create a change stream

### [New-DattoEDRUserCommentMetadataCsv](site/UserCommentMetadata/New-DattoEDRUserCommentMetadataCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRUserCommentMetadataReplace](site/UserCommentMetadata/New-DattoEDRUserCommentMetadataReplace.md)

Replace attributes for a model instance and persist it into the data source

### [New-DattoEDRUserCommentMetadataReplaceOrCreate](site/UserCommentMetadata/New-DattoEDRUserCommentMetadataReplaceOrCreate.md)

Replace an existing model instance or insert a new one into the data source

### [New-DattoEDRUserCommentMetadataUpdate](site/UserCommentMetadata/New-DattoEDRUserCommentMetadataUpdate.md)

Update instances of the model matched by {{where}} from the data source

### [New-DattoEDRUserCommentMetadataUpsertWithWhere](site/UserCommentMetadata/New-DattoEDRUserCommentMetadataUpsertWithWhere.md)

Update an existing model instance or insert a new one into the data source based on the where criteria

### [New-DattoEDRUserComments](site/UserComment/New-DattoEDRUserComments.md)

Create a new instance of the model and persist it into the data source

### [New-DattoEDRUserCommentsChangeStream](site/UserComment/New-DattoEDRUserCommentsChangeStream.md)

Create a change stream

### [New-DattoEDRUserCommentsCsv](site/UserComment/New-DattoEDRUserCommentsCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRUserCommentsReplace](site/UserComment/New-DattoEDRUserCommentsReplace.md)

Replace attributes for a model instance and persist it into the data source

### [New-DattoEDRUserCommentsReplaceOrCreate](site/UserComment/New-DattoEDRUserCommentsReplaceOrCreate.md)

Replace an existing model instance or insert a new one into the data source

### [New-DattoEDRUserCommentsUpdate](site/UserComment/New-DattoEDRUserCommentsUpdate.md)

Update instances of the model matched by {{where}} from the data source

### [New-DattoEDRUserCommentsUpsertWithWhere](site/UserComment/New-DattoEDRUserCommentsUpsertWithWhere.md)

Update an existing model instance or insert a new one into the data source based on the where criteria

### [New-DattoEDRUsers](site/User/New-DattoEDRUsers.md)

Create a new instance of the model and persist it into the data source

### [New-DattoEDRUsersAccessTokens](site/User/New-DattoEDRUsersAccessTokens.md)

Creates a new instance in accessTokens of this model

### [New-DattoEDRUsersByIdLogout](site/User/New-DattoEDRUsersByIdLogout.md)

Invalidates access token

### [New-DattoEDRUsersChangePassword](site/User/New-DattoEDRUsersChangePassword.md)

Change a user's password

### [New-DattoEDRUsersChangeStream](site/User/New-DattoEDRUsersChangeStream.md)

Create a change stream

### [New-DattoEDRUsersDownloadToken](site/User/New-DattoEDRUsersDownloadToken.md)

Issues a token for this user that can be used for exporting data

### [New-DattoEDRUsersLogin](site/User/New-DattoEDRUsersLogin.md)

Login a user with username/email and password

### [New-DattoEDRUsersLogout](site/User/New-DattoEDRUsersLogout.md)

Logout a user with access token

### [New-DattoEDRUsersPassword](site/User/New-DattoEDRUsersPassword.md)

Changes the password for the user

### [New-DattoEDRUsersPersonalAccessTokens](site/User/New-DattoEDRUsersPersonalAccessTokens.md)

Creates a new instance in personalAccessTokens of this model

### [New-DattoEDRUsersReplace](site/User/New-DattoEDRUsersReplace.md)

Replace attributes for a model instance and persist it into the data source

### [New-DattoEDRUsersReplaceOrCreate](site/User/New-DattoEDRUsersReplaceOrCreate.md)

Replace an existing model instance or insert a new one into the data source

### [New-DattoEDRUsersReset](site/User/New-DattoEDRUsersReset.md)

Reset password for a user with email

### [New-DattoEDRUsersResetPassword](site/User/New-DattoEDRUsersResetPassword.md)

Reset user's password via a password-reset token

### [New-DattoEDRUsersUpdate](site/User/New-DattoEDRUsersUpdate.md)

Update instances of the model matched by {{where}} from the data source

### [New-DattoEDRUsersUpsertWithWhere](site/User/New-DattoEDRUsersUpsertWithWhere.md)

Update an existing model instance or insert a new one into the data source based on the where criteria

### [New-DattoEDRUsersUserActivity](site/User/New-DattoEDRUsersUserActivity.md)

Creates a new instance in userActivity of this model

### [New-DattoEDRUsersUserPermissions](site/User/New-DattoEDRUsersUserPermissions.md)

Creates a new instance in userPermissions of this model

### [New-DattoEDRUsersVerify](site/User/New-DattoEDRUsersVerify.md)

Trigger user's identity verification with configured verifyOptions

### [New-DattoEDRUserTaskItemProgresses](site/UserTaskItemProgress/New-DattoEDRUserTaskItemProgresses.md)

Create a new instance of the model and persist it into the data source

### [New-DattoEDRUserTaskItemProgressesChangeStream](site/UserTaskItemProgress/New-DattoEDRUserTaskItemProgressesChangeStream.md)

Create a change stream

### [New-DattoEDRUserTaskItemProgressesCsv](site/UserTaskItemProgress/New-DattoEDRUserTaskItemProgressesCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRUserTaskItemProgressesReplace](site/UserTaskItemProgress/New-DattoEDRUserTaskItemProgressesReplace.md)

Replace attributes for a model instance and persist it into the data source

### [New-DattoEDRUserTaskItemProgressesReplaceOrCreate](site/UserTaskItemProgress/New-DattoEDRUserTaskItemProgressesReplaceOrCreate.md)

Replace an existing model instance or insert a new one into the data source

### [New-DattoEDRUserTaskItemProgressesUpdate](site/UserTaskItemProgress/New-DattoEDRUserTaskItemProgressesUpdate.md)

Update instances of the model matched by {{where}} from the data source

### [New-DattoEDRUserTaskItemProgressesUpsertWithWhere](site/UserTaskItemProgress/New-DattoEDRUserTaskItemProgressesUpsertWithWhere.md)

Update an existing model instance or insert a new one into the data source based on the where criteria

### [New-DattoEDRUserTaskItems](site/UserTaskItem/New-DattoEDRUserTaskItems.md)

Create a new instance of the model and persist it into the data source

### [New-DattoEDRUserTaskItemsByIdCancel](site/UserTaskItem/New-DattoEDRUserTaskItemsByIdCancel.md)

Cancels a task item

### [New-DattoEDRUserTaskItemsCancel](site/UserTaskItem/New-DattoEDRUserTaskItemsCancel.md)

Cancels all task items matching a condition

### [New-DattoEDRUserTaskItemsChangeStream](site/UserTaskItem/New-DattoEDRUserTaskItemsChangeStream.md)

Create a change stream

### [New-DattoEDRUserTaskItemsCsv](site/UserTaskItem/New-DattoEDRUserTaskItemsCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRUserTaskItemsReplace](site/UserTaskItem/New-DattoEDRUserTaskItemsReplace.md)

Replace attributes for a model instance and persist it into the data source

### [New-DattoEDRUserTaskItemsReplaceOrCreate](site/UserTaskItem/New-DattoEDRUserTaskItemsReplaceOrCreate.md)

Replace an existing model instance or insert a new one into the data source

### [New-DattoEDRUserTaskItemsUpdate](site/UserTaskItem/New-DattoEDRUserTaskItemsUpdate.md)

Update instances of the model matched by {{where}} from the data source

### [New-DattoEDRUserTaskItemsUpsertWithWhere](site/UserTaskItem/New-DattoEDRUserTaskItemsUpsertWithWhere.md)

Update an existing model instance or insert a new one into the data source based on the where criteria

### [New-DattoEDRUserTasks](site/UserTask/New-DattoEDRUserTasks.md)

Create a new instance of the model and persist it into the data source

### [New-DattoEDRUserTasksArchive](site/UserTask/New-DattoEDRUserTasksArchive.md)

Archives a task

### [New-DattoEDRUserTasksArchiveAll](site/UserTask/New-DattoEDRUserTasksArchiveAll.md)

Archives all tasks

### [New-DattoEDRUserTasksCancel](site/UserTask/New-DattoEDRUserTasksCancel.md)

Cancels a task

### [New-DattoEDRUserTasksCancelAll](site/UserTask/New-DattoEDRUserTasksCancelAll.md)

Cancels all tasks

### [New-DattoEDRUserTasksChangeStream](site/UserTask/New-DattoEDRUserTasksChangeStream.md)

Create a change stream

### [New-DattoEDRUserTasksCsv](site/UserTask/New-DattoEDRUserTasksCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRUserTasksReplace](site/UserTask/New-DattoEDRUserTasksReplace.md)

Replace attributes for a model instance and persist it into the data source

### [New-DattoEDRUserTasksReplaceOrCreate](site/UserTask/New-DattoEDRUserTasksReplaceOrCreate.md)

Replace an existing model instance or insert a new one into the data source

### [New-DattoEDRUserTasksUpdate](site/UserTask/New-DattoEDRUserTasksUpdate.md)

Update instances of the model matched by {{where}} from the data source

### [New-DattoEDRUserTasksUpsertWithWhere](site/UserTask/New-DattoEDRUserTasksUpsertWithWhere.md)

Update an existing model instance or insert a new one into the data source based on the where criteria

### [New-DattoEDRVsaConfigurationAuthcode](site/VsaConfiguration/New-DattoEDRVsaConfigurationAuthcode.md)

VSA callback endpoint

### [New-DattoEDRVsaConfigurationConfigSettings](site/VsaConfiguration/New-DattoEDRVsaConfigurationConfigSettings.md)

Save VSA configuration settings

### [New-DattoEDRVsaConfigurationConnect](site/VsaConfiguration/New-DattoEDRVsaConfigurationConnect.md)

Set server URL and alert options for VSA integration

### [New-DattoEDRWebhookErrors](site/WebhookError/New-DattoEDRWebhookErrors.md)

Create a new instance of the model and persist it into the data source

### [New-DattoEDRWebhookErrorsChangeStream](site/WebhookError/New-DattoEDRWebhookErrorsChangeStream.md)

Create a change stream

### [New-DattoEDRWebhookErrorsCsv](site/WebhookError/New-DattoEDRWebhookErrorsCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRWebhookErrorsReplace](site/WebhookError/New-DattoEDRWebhookErrorsReplace.md)

Replace attributes for a model instance and persist it into the data source

### [New-DattoEDRWebhookErrorsReplaceOrCreate](site/WebhookError/New-DattoEDRWebhookErrorsReplaceOrCreate.md)

Replace an existing model instance or insert a new one into the data source

### [New-DattoEDRWebhookErrorsUpdate](site/WebhookError/New-DattoEDRWebhookErrorsUpdate.md)

Update instances of the model matched by {{where}} from the data source

### [New-DattoEDRWebhookErrorsUpsertWithWhere](site/WebhookError/New-DattoEDRWebhookErrorsUpsertWithWhere.md)

Update an existing model instance or insert a new one into the data source based on the where criteria

### [New-DattoEDRWebhooks](site/Webhook/New-DattoEDRWebhooks.md)

Create a new instance of the model and persist it into the data source

### [New-DattoEDRWebhooksChangeStream](site/Webhook/New-DattoEDRWebhooksChangeStream.md)

Create a change stream

### [New-DattoEDRWebhooksCsv](site/Webhook/New-DattoEDRWebhooksCsv.md)

Downloads CSV data for the specified filter

### [New-DattoEDRWebhooksReplace](site/Webhook/New-DattoEDRWebhooksReplace.md)

Replace attributes for a model instance and persist it into the data source

### [New-DattoEDRWebhooksReplaceOrCreate](site/Webhook/New-DattoEDRWebhooksReplaceOrCreate.md)

Replace an existing model instance or insert a new one into the data source

### [New-DattoEDRWebhooksUpdate](site/Webhook/New-DattoEDRWebhooksUpdate.md)

Update instances of the model matched by {{where}} from the data source

### [New-DattoEDRWebhooksUpsertWithWhere](site/Webhook/New-DattoEDRWebhooksUpsertWithWhere.md)

Update an existing model instance or insert a new one into the data source based on the where criteria

### [Remove-DattoEDRAgentDetails](site/AgentDetail/Remove-DattoEDRAgentDetails.md)

Delete all matching records / Delete a model instance by {{id}} from the data source

### [Remove-DattoEDRAgentDetailsDeviceGroup](site/AgentDetail/Remove-DattoEDRAgentDetailsDeviceGroup.md)

Deletes deviceGroup of this model

### [Remove-DattoEDRAgentKeyDetails](site/AgentKeyDetail/Remove-DattoEDRAgentKeyDetails.md)

Delete all matching records / Delete a model instance by {{id}} from the data source

### [Remove-DattoEDRAgentKeys](site/AgentKey/Remove-DattoEDRAgentKeys.md)

Delete all matching records / Delete a model instance by {{id}} from the data source

### [Remove-DattoEDRAgentMetrics](site/AgentMetric/Remove-DattoEDRAgentMetrics.md)

Delete all matching records / Delete a model instance by {{id}} from the data source

### [Remove-DattoEDRAgents](site/Agent/Remove-DattoEDRAgents.md)

Delete all matching records / Delete a model instance by {{id}} from the data source

### [Remove-DattoEDRAgentsDeviceGroup](site/Agent/Remove-DattoEDRAgentsDeviceGroup.md)

Deletes deviceGroup of this model

### [Remove-DattoEDRAgentStatusMonitoringsById](site/AgentStatusMonitoring/Remove-DattoEDRAgentStatusMonitoringsById.md)

Delete a model instance by {{id}} from the data source

### [Remove-DattoEDRAlertDetailsComments](site/AlertDetail/Remove-DattoEDRAlertDetailsComments.md)

Deletes all comments of this model

### [Remove-DattoEDRAlertDetailsCommentsById](site/AlertDetail/Remove-DattoEDRAlertDetailsCommentsById.md)

Delete a related item by id for comments

### [Remove-DattoEDRAlertDetailsResponse](site/AlertDetail/Remove-DattoEDRAlertDetailsResponse.md)

Deletes all response of this model

### [Remove-DattoEDRAlertDetailsResponseById](site/AlertDetail/Remove-DattoEDRAlertDetailsResponseById.md)

Delete a related item by id for response

### [Remove-DattoEDRAlertsAllAgent](site/AlertAll/Remove-DattoEDRAlertsAllAgent.md)

Deletes agent of this model

### [Remove-DattoEDRAlertsAllAgentpolicyassignments](site/AlertAll/Remove-DattoEDRAlertsAllAgentpolicyassignments.md)

Deletes all agentpolicyassignments of this model

### [Remove-DattoEDRAlertsAllAgentpolicyassignmentsById](site/AlertAll/Remove-DattoEDRAlertsAllAgentpolicyassignmentsById.md)

Delete a related item by id for agentpolicyassignments

### [Remove-DattoEDRAlertsAllComments](site/AlertAll/Remove-DattoEDRAlertsAllComments.md)

Deletes all comments of this model

### [Remove-DattoEDRAlertsAllCommentsById](site/AlertAll/Remove-DattoEDRAlertsAllCommentsById.md)

Delete a related item by id for comments

### [Remove-DattoEDRAlertsAllResponse](site/AlertAll/Remove-DattoEDRAlertsAllResponse.md)

Deletes all response of this model

### [Remove-DattoEDRAlertsAllResponseById](site/AlertAll/Remove-DattoEDRAlertsAllResponseById.md)

Delete a related item by id for response

### [Remove-DattoEDRAlertsArchiveComments](site/AlertArchive/Remove-DattoEDRAlertsArchiveComments.md)

Deletes all comments of this model

### [Remove-DattoEDRAlertsArchiveCommentsById](site/AlertArchive/Remove-DattoEDRAlertsArchiveCommentsById.md)

Delete a related item by id for comments

### [Remove-DattoEDRAlertsArchiveResponse](site/AlertArchive/Remove-DattoEDRAlertsArchiveResponse.md)

Deletes all response of this model

### [Remove-DattoEDRAlertsArchiveResponseById](site/AlertArchive/Remove-DattoEDRAlertsArchiveResponseById.md)

Delete a related item by id for response

### [Remove-DattoEDRAlertsComments](site/Alert/Remove-DattoEDRAlertsComments.md)

Deletes all comments of this model

### [Remove-DattoEDRAlertsCommentsById](site/Alert/Remove-DattoEDRAlertsCommentsById.md)

Delete a related item by id for comments

### [Remove-DattoEDRAlertsResponse](site/Alert/Remove-DattoEDRAlertsResponse.md)

Deletes all response of this model

### [Remove-DattoEDRAlertsResponseById](site/Alert/Remove-DattoEDRAlertsResponseById.md)

Delete a related item by id for response

### [Remove-DattoEDRAPIKey](site/Internal/Remove-DattoEDRAPIKey.md)

Removes the API token from the global variables

### [Remove-DattoEDRApplicationsById](site/Application/Remove-DattoEDRApplicationsById.md)

Delete a model instance by {{id}} from the data source

### [Remove-DattoEDRAuthenticationK1GroupMapping](site/Authentication/Remove-DattoEDRAuthenticationK1GroupMapping.md)

removes k1 group mapping

### [Remove-DattoEDRAvExclusionsById](site/AvExclusion/Remove-DattoEDRAvExclusionsById.md)

Delete a model instance by {{id}} from the data source

### [Remove-DattoEDRAvSubmissionsById](site/AvSubmission/Remove-DattoEDRAvSubmissionsById.md)

Delete a model instance by {{id}} from the data source

### [Remove-DattoEDRBaseURI](site/Internal/Remove-DattoEDRBaseURI.md)

Removes the DattoEDR base URI global variable

### [Remove-DattoEDRBoxAccountsComments](site/BoxAccount/Remove-DattoEDRBoxAccountsComments.md)

Deletes all comments of this model

### [Remove-DattoEDRBoxAccountsCommentsById](site/BoxAccount/Remove-DattoEDRBoxAccountsCommentsById.md)

Delete a related item by id for comments

### [Remove-DattoEDRBoxConnectionsById](site/BoxConnection/Remove-DattoEDRBoxConnectionsById.md)

Delete a model instance by {{id}} from the data source

### [Remove-DattoEDRBoxesById](site/Box/Remove-DattoEDRBoxesById.md)

Delete a model instance by {{id}} from the data source

### [Remove-DattoEDRBoxHostsComments](site/BoxHost/Remove-DattoEDRBoxHostsComments.md)

Deletes all comments of this model

### [Remove-DattoEDRBoxHostsCommentsById](site/BoxHost/Remove-DattoEDRBoxHostsCommentsById.md)

Delete a related item by id for comments

### [Remove-DattoEDRBoxMemscansById](site/BoxMemscan/Remove-DattoEDRBoxMemscansById.md)

Delete a model instance by {{id}} from the data source

### [Remove-DattoEDRBoxMemscansComments](site/BoxMemscan/Remove-DattoEDRBoxMemscansComments.md)

Deletes all comments of this model

### [Remove-DattoEDRBoxMemscansCommentsById](site/BoxMemscan/Remove-DattoEDRBoxMemscansCommentsById.md)

Delete a related item by id for comments

### [Remove-DattoEDRControllers](site/Controller/Remove-DattoEDRControllers.md)

Delete all matching records / Delete a model instance by {{id}} from the data source

### [Remove-DattoEDREdrAiAssistsById](site/EdrAiAssist/Remove-DattoEDREdrAiAssistsById.md)

Delete a model instance by {{id}} from the data source

### [Remove-DattoEDRExtensionGlobalVariablesById](site/ExtensionGlobalVariable/Remove-DattoEDRExtensionGlobalVariablesById.md)

Delete a model instance by {{id}} from the data source

### [Remove-DattoEDRExtensionResponseDetailsById](site/ExtensionResponseDetail/Remove-DattoEDRExtensionResponseDetailsById.md)

Delete a model instance by {{id}} from the data source

### [Remove-DattoEDRExtensionResponseQueueDetailsById](site/ExtensionResponseQueueDetail/Remove-DattoEDRExtensionResponseQueueDetailsById.md)

Delete a model instance by {{id}} from the data source

### [Remove-DattoEDRExtensionResponseQueuesById](site/ExtensionResponseQueue/Remove-DattoEDRExtensionResponseQueuesById.md)

Delete a model instance by {{id}} from the data source

### [Remove-DattoEDRExtensionResponsesById](site/ExtensionResponse/Remove-DattoEDRExtensionResponsesById.md)

Delete a model instance by {{id}} from the data source

### [Remove-DattoEDRExtensionsById](site/Extension/Remove-DattoEDRExtensionsById.md)

Delete a model instance by {{id}} from the data source

### [Remove-DattoEDRExtensionsVersions](site/Extension/Remove-DattoEDRExtensionsVersions.md)

Deletes all versions of this model

### [Remove-DattoEDRExtensionsVersionsById](site/Extension/Remove-DattoEDRExtensionsVersionsById.md)

Delete a related item by id for versions

### [Remove-DattoEDRExtensionVersionsResults](site/ExtensionVersion/Remove-DattoEDRExtensionVersionsResults.md)

Deletes all results of this model

### [Remove-DattoEDRExtensionVersionsResultsById](site/ExtensionVersion/Remove-DattoEDRExtensionVersionsResultsById.md)

Delete a related item by id for results

### [Remove-DattoEDRFlagsById](site/Flag/Remove-DattoEDRFlagsById.md)

Delete a model instance by {{id}} from the data source

### [Remove-DattoEDRIntegrationsById](site/Integration/Remove-DattoEDRIntegrationsById.md)

Delete a model instance by {{id}} from the data source

### [Remove-DattoEDRLocationDetails](site/LocationDetail/Remove-DattoEDRLocationDetails.md)

Delete all matching records / Delete a model instance by {{id}} from the data source

### [Remove-DattoEDRLocationDetailsAgents](site/LocationDetail/Remove-DattoEDRLocationDetailsAgents.md)

Deletes all agents of this model

### [Remove-DattoEDRLocationDetailsAgentsById](site/LocationDetail/Remove-DattoEDRLocationDetailsAgentsById.md)

Delete a related item by id for agents

### [Remove-DattoEDRLocations](site/Location/Remove-DattoEDRLocations.md)

Delete all matching records / Delete a model instance by {{id}} from the data source

### [Remove-DattoEDRLocationsAgents](site/Location/Remove-DattoEDRLocationsAgents.md)

Deletes all agents of this model

### [Remove-DattoEDRLocationsAgentsById](site/Location/Remove-DattoEDRLocationsAgentsById.md)

Delete a related item by id for agents

### [Remove-DattoEDRModuleSettings](site/Internal/Remove-DattoEDRModuleSettings.md)

Removes the stored DattoEDR configuration folder

### [Remove-DattoEDROrganizationDetails](site/OrganizationDetail/Remove-DattoEDROrganizationDetails.md)

Delete all matching records / Delete a model instance by {{id}} from the data source

### [Remove-DattoEDROrganizationDetailsLocations](site/OrganizationDetail/Remove-DattoEDROrganizationDetailsLocations.md)

Deletes all locations of this model

### [Remove-DattoEDROrganizationDetailsLocationsById](site/OrganizationDetail/Remove-DattoEDROrganizationDetailsLocationsById.md)

Delete a related item by id for locations

### [Remove-DattoEDROrganizations](site/Organization/Remove-DattoEDROrganizations.md)

Delete all matching records / Delete a model instance by {{id}} from the data source

### [Remove-DattoEDROrganizationsLocations](site/Organization/Remove-DattoEDROrganizationsLocations.md)

Deletes all locations of this model

### [Remove-DattoEDROrganizationsLocationsById](site/Organization/Remove-DattoEDROrganizationsLocationsById.md)

Delete a related item by id for locations

### [Remove-DattoEDRPersonalAccessTokensById](site/PersonalAccessToken/Remove-DattoEDRPersonalAccessTokensById.md)

Delete a model instance by {{id}} from the data source

### [Remove-DattoEDRPoliciesById](site/Policy/Remove-DattoEDRPoliciesById.md)

Delete a model instance by {{id}} from the data source

### [Remove-DattoEDRPoliciesScheduledScanJob](site/Policy/Remove-DattoEDRPoliciesScheduledScanJob.md)

Deletes all scheduledScanJob of this model

### [Remove-DattoEDRPoliciesScheduledScanJobById](site/Policy/Remove-DattoEDRPoliciesScheduledScanJobById.md)

Delete a related item by id for scheduledScanJob

### [Remove-DattoEDRPolicyDetailsById](site/PolicyDetail/Remove-DattoEDRPolicyDetailsById.md)

Delete a model instance by {{id}} from the data source

### [Remove-DattoEDRPolicyDetailsScheduledScanJob](site/PolicyDetail/Remove-DattoEDRPolicyDetailsScheduledScanJob.md)

Deletes all scheduledScanJob of this model

### [Remove-DattoEDRPolicyDetailsScheduledScanJobById](site/PolicyDetail/Remove-DattoEDRPolicyDetailsScheduledScanJobById.md)

Delete a related item by id for scheduledScanJob

### [Remove-DattoEDRQuarantinedFilesById](site/QuarantinedFile/Remove-DattoEDRQuarantinedFilesById.md)

Delete a model instance by {{id}} from the data source

### [Remove-DattoEDRReportsById](site/Report/Remove-DattoEDRReportsById.md)

Delete a model instance by {{id}} from the data source

### [Remove-DattoEDRResponseOverrideById](site/ResponseOverride/Remove-DattoEDRResponseOverrideById.md)

Delete a model instance by {{id}} from the data source

### [Remove-DattoEDRRolesById](site/Role/Remove-DattoEDRRolesById.md)

Delete a model instance by {{id}} from the data source

### [Remove-DattoEDRRolesPrincipals](site/Role/Remove-DattoEDRRolesPrincipals.md)

Deletes all principals of this model

### [Remove-DattoEDRRolesPrincipalsById](site/Role/Remove-DattoEDRRolesPrincipalsById.md)

Delete a related item by id for principals

### [Remove-DattoEDRRollbackFromAlertTrackingsById](site/RollbackFromAlertTracking/Remove-DattoEDRRollbackFromAlertTrackingsById.md)

Delete a model instance by {{id}} from the data source

### [Remove-DattoEDRRuleActionsById](site/RuleAction/Remove-DattoEDRRuleActionsById.md)

Delete a model instance by {{id}} from the data source

### [Remove-DattoEDRRuleDetailsActions](site/RuleDetail/Remove-DattoEDRRuleDetailsActions.md)

Deletes all actions of this model

### [Remove-DattoEDRRuleDetailsActionsById](site/RuleDetail/Remove-DattoEDRRuleDetailsActionsById.md)

Delete a related item by id for actions

### [Remove-DattoEDRRuleDetailsVersions](site/RuleDetail/Remove-DattoEDRRuleDetailsVersions.md)

Deletes all versions of this model

### [Remove-DattoEDRRuleDetailsVersionsById](site/RuleDetail/Remove-DattoEDRRuleDetailsVersionsById.md)

Delete a related item by id for versions

### [Remove-DattoEDRRuleOverridesById](site/RuleOverride/Remove-DattoEDRRuleOverridesById.md)

Delete override for a rule (admin only)

### [Remove-DattoEDRRulePublishHistoryById](site/RulePublishHistory/Remove-DattoEDRRulePublishHistoryById.md)

Delete a model instance by {{id}} from the data source

### [Remove-DattoEDRRuleResponseById](site/RuleResponse/Remove-DattoEDRRuleResponseById.md)

Delete a model instance by {{id}} from the data source

### [Remove-DattoEDRRulesActions](site/Rule/Remove-DattoEDRRulesActions.md)

Deletes all actions of this model

### [Remove-DattoEDRRulesActionsById](site/Rule/Remove-DattoEDRRulesActionsById.md)

Delete a related item by id for actions

### [Remove-DattoEDRRulesById](site/Rule/Remove-DattoEDRRulesById.md)

Delete a model instance by {{id}} from the data source

### [Remove-DattoEDRRulesVersions](site/Rule/Remove-DattoEDRRulesVersions.md)

Deletes all versions of this model

### [Remove-DattoEDRRulesVersionsById](site/Rule/Remove-DattoEDRRulesVersionsById.md)

Delete a related item by id for versions

### [Remove-DattoEDRRuleVersionsById](site/RuleVersion/Remove-DattoEDRRuleVersionsById.md)

Delete a model instance by {{id}} from the data source

### [Remove-DattoEDRScanHistoryTrackingsById](site/ScanHistoryTracking/Remove-DattoEDRScanHistoryTrackingsById.md)

Delete a model instance by {{id}} from the data source

### [Remove-DattoEDRScheduledAdminNotifications](site/ScheduledAdminNotification/Remove-DattoEDRScheduledAdminNotifications.md)

Delete all matching records / Delete a model instance by {{id}} from the data source

### [Remove-DattoEDRScheduledNotificationsById](site/ScheduledNotification/Remove-DattoEDRScheduledNotificationsById.md)

Delete a model instance by {{id}} from the data source

### [Remove-DattoEDRScheduledReportsById](site/ScheduledReport/Remove-DattoEDRScheduledReportsById.md)

Delete a model instance by {{id}} from the data source

### [Remove-DattoEDRSearchRequestsById](site/SearchRequest/Remove-DattoEDRSearchRequestsById.md)

Delete a model instance by {{id}} from the data source

### [Remove-DattoEDRSearchResultsById](site/SearchResult/Remove-DattoEDRSearchResultsById.md)

Delete a model instance by {{id}} from the data source

### [Remove-DattoEDRSettingsById](site/Settings/Remove-DattoEDRSettingsById.md)

Delete a model instance by {{id}} from the data source

### [Remove-DattoEDRSuppressionRulePublishHistoryById](site/SuppressionRulePublishHistory/Remove-DattoEDRSuppressionRulePublishHistoryById.md)

Delete a model instance by {{id}} from the data source

### [Remove-DattoEDRSuppressionRulesById](site/SuppressionRule/Remove-DattoEDRSuppressionRulesById.md)

Delete a model instance by {{id}} from the data source

### [Remove-DattoEDRSuppressionRulesVersions](site/SuppressionRule/Remove-DattoEDRSuppressionRulesVersions.md)

Deletes all versions of this model

### [Remove-DattoEDRSuppressionRulesVersionsById](site/SuppressionRule/Remove-DattoEDRSuppressionRulesVersionsById.md)

Delete a related item by id for versions

### [Remove-DattoEDRSuppressionRuleVersionsById](site/SuppressionRuleVersion/Remove-DattoEDRSuppressionRuleVersionsById.md)

Delete a model instance by {{id}} from the data source

### [Remove-DattoEDRTableViewById](site/TableView/Remove-DattoEDRTableViewById.md)

Delete a model instance by {{id}} from the data source

### [Remove-DattoEDRTargets](site/Target/Remove-DattoEDRTargets.md)

Delete all matching records / Delete a model instance by {{id}} from the data source

### [Remove-DattoEDRTargetsAgents](site/Target/Remove-DattoEDRTargetsAgents.md)

Deletes all agents of this model

### [Remove-DattoEDRTargetsAgentsById](site/Target/Remove-DattoEDRTargetsAgentsById.md)

Delete a related item by id for agents

### [Remove-DattoEDRTargetsArchive](site/TargetArchive/Remove-DattoEDRTargetsArchive.md)

Delete all matching records / Delete a model instance by {{id}} from the data source

### [Remove-DattoEDRTargetsArchiveAgents](site/TargetArchive/Remove-DattoEDRTargetsArchiveAgents.md)

Deletes all agents of this model

### [Remove-DattoEDRTargetsArchiveAgentsById](site/TargetArchive/Remove-DattoEDRTargetsArchiveAgentsById.md)

Delete a related item by id for agents

### [Remove-DattoEDRTenantInfoById](site/TenantInfo/Remove-DattoEDRTenantInfoById.md)

Delete a model instance by {{id}} from the data source

### [Remove-DattoEDRUninstallTokensTrackingsById](site/UninstallTokensTracking/Remove-DattoEDRUninstallTokensTrackingsById.md)

Delete a model instance by {{id}} from the data source

### [Remove-DattoEDRUserActionLogsById](site/UserActionLogs/Remove-DattoEDRUserActionLogsById.md)

Delete a model instance by {{id}} from the data source

### [Remove-DattoEDRUserActivitiesById](site/UserActivity/Remove-DattoEDRUserActivitiesById.md)

Delete a model instance by {{id}} from the data source

### [Remove-DattoEDRUserCommentMetadataById](site/UserCommentMetadata/Remove-DattoEDRUserCommentMetadataById.md)

Delete a model instance by {{id}} from the data source

### [Remove-DattoEDRUserCommentsById](site/UserComment/Remove-DattoEDRUserCommentsById.md)

Delete a model instance by {{id}} from the data source

### [Remove-DattoEDRUsersAccessTokens](site/User/Remove-DattoEDRUsersAccessTokens.md)

Deletes all accessTokens of this model

### [Remove-DattoEDRUsersAccessTokensById](site/User/Remove-DattoEDRUsersAccessTokensById.md)

Delete a related item by id for accessTokens

### [Remove-DattoEDRUsersById](site/User/Remove-DattoEDRUsersById.md)

Delete a model instance by {{id}} from the data source

### [Remove-DattoEDRUsersPersonalAccessTokens](site/User/Remove-DattoEDRUsersPersonalAccessTokens.md)

Deletes all personalAccessTokens of this model

### [Remove-DattoEDRUsersPersonalAccessTokensById](site/User/Remove-DattoEDRUsersPersonalAccessTokensById.md)

Delete a related item by id for personalAccessTokens

### [Remove-DattoEDRUsersUserActivity](site/User/Remove-DattoEDRUsersUserActivity.md)

Deletes all userActivity of this model

### [Remove-DattoEDRUsersUserActivityById](site/User/Remove-DattoEDRUsersUserActivityById.md)

Delete a related item by id for userActivity

### [Remove-DattoEDRUsersUserPermissions](site/User/Remove-DattoEDRUsersUserPermissions.md)

Deletes all userPermissions of this model

### [Remove-DattoEDRUsersUserPermissionsById](site/User/Remove-DattoEDRUsersUserPermissionsById.md)

Delete a related item by id for userPermissions

### [Remove-DattoEDRUserTaskItemProgressesById](site/UserTaskItemProgress/Remove-DattoEDRUserTaskItemProgressesById.md)

Delete a model instance by {{id}} from the data source

### [Remove-DattoEDRUserTaskItemsById](site/UserTaskItem/Remove-DattoEDRUserTaskItemsById.md)

Delete a model instance by {{id}} from the data source

### [Remove-DattoEDRUserTasksById](site/UserTask/Remove-DattoEDRUserTasksById.md)

Delete a model instance by {{id}} from the data source

### [Remove-DattoEDRWebhookErrorsById](site/WebhookError/Remove-DattoEDRWebhookErrorsById.md)

Delete a model instance by {{id}} from the data source

### [Remove-DattoEDRWebhooksById](site/Webhook/Remove-DattoEDRWebhooksById.md)

Delete a model instance by {{id}} from the data source

### [Set-DattoEDRAgentDetailsDeviceGroup](site/AgentDetail/Set-DattoEDRAgentDetailsDeviceGroup.md)

Update deviceGroup of this model

### [Set-DattoEDRAgentDetailsPatch](site/AgentDetail/Set-DattoEDRAgentDetailsPatch.md)

Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

### [Set-DattoEDRAgentDetailsPut](site/AgentDetail/Set-DattoEDRAgentDetailsPut.md)

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

### [Set-DattoEDRAgentKeyDetailsPatch](site/AgentKeyDetail/Set-DattoEDRAgentKeyDetailsPatch.md)

Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

### [Set-DattoEDRAgentKeyDetailsPut](site/AgentKeyDetail/Set-DattoEDRAgentKeyDetailsPut.md)

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

### [Set-DattoEDRAgentKeysPatch](site/AgentKey/Set-DattoEDRAgentKeysPatch.md)

Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

### [Set-DattoEDRAgentKeysPut](site/AgentKey/Set-DattoEDRAgentKeysPut.md)

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

### [Set-DattoEDRAgentMetricsPatch](site/AgentMetric/Set-DattoEDRAgentMetricsPatch.md)

Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

### [Set-DattoEDRAgentMetricsPut](site/AgentMetric/Set-DattoEDRAgentMetricsPut.md)

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

### [Set-DattoEDRAgentsBulkSave](site/Agent/Set-DattoEDRAgentsBulkSave.md)

Updates array of agents

### [Set-DattoEDRAgentsDeviceGroup](site/Agent/Set-DattoEDRAgentsDeviceGroup.md)

Update deviceGroup of this model

### [Set-DattoEDRAgentsPatch](site/Agent/Set-DattoEDRAgentsPatch.md)

Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

### [Set-DattoEDRAgentsPut](site/Agent/Set-DattoEDRAgentsPut.md)

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

### [Set-DattoEDRAgentsRename](site/Agent/Set-DattoEDRAgentsRename.md)

Update agent name

### [Set-DattoEDRAgentStatusMonitoringsPatch](site/AgentStatusMonitoring/Set-DattoEDRAgentStatusMonitoringsPatch.md)

Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

### [Set-DattoEDRAgentStatusMonitoringsPut](site/AgentStatusMonitoring/Set-DattoEDRAgentStatusMonitoringsPut.md)

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

### [Set-DattoEDRAlertDetailsCommentsById](site/AlertDetail/Set-DattoEDRAlertDetailsCommentsById.md)

Update a related item by id for comments

### [Set-DattoEDRAlertDetailsResponseById](site/AlertDetail/Set-DattoEDRAlertDetailsResponseById.md)

Update a related item by id for response

### [Set-DattoEDRAlertsAllAgent](site/AlertAll/Set-DattoEDRAlertsAllAgent.md)

Update agent of this model

### [Set-DattoEDRAlertsAllAgentpolicyassignmentsById](site/AlertAll/Set-DattoEDRAlertsAllAgentpolicyassignmentsById.md)

Update a related item by id for agentpolicyassignments

### [Set-DattoEDRAlertsAllCommentsById](site/AlertAll/Set-DattoEDRAlertsAllCommentsById.md)

Update a related item by id for comments

### [Set-DattoEDRAlertsAllResponseById](site/AlertAll/Set-DattoEDRAlertsAllResponseById.md)

Update a related item by id for response

### [Set-DattoEDRAlertsArchiveCommentsById](site/AlertArchive/Set-DattoEDRAlertsArchiveCommentsById.md)

Update a related item by id for comments

### [Set-DattoEDRAlertsArchiveResponseById](site/AlertArchive/Set-DattoEDRAlertsArchiveResponseById.md)

Update a related item by id for response

### [Set-DattoEDRAlertsCommentsById](site/Alert/Set-DattoEDRAlertsCommentsById.md)

Update a related item by id for comments

### [Set-DattoEDRAlertsResponseById](site/Alert/Set-DattoEDRAlertsResponseById.md)

Update a related item by id for response

### [Set-DattoEDRApplicationsPatch](site/Application/Set-DattoEDRApplicationsPatch.md)

Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

### [Set-DattoEDRApplicationsPut](site/Application/Set-DattoEDRApplicationsPut.md)

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

### [Set-DattoEDRAvExclusionsPatch](site/AvExclusion/Set-DattoEDRAvExclusionsPatch.md)

Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

### [Set-DattoEDRAvExclusionsPut](site/AvExclusion/Set-DattoEDRAvExclusionsPut.md)

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

### [Set-DattoEDRAvSubmissionsPatch](site/AvSubmission/Set-DattoEDRAvSubmissionsPatch.md)

Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

### [Set-DattoEDRAvSubmissionsPut](site/AvSubmission/Set-DattoEDRAvSubmissionsPut.md)

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

### [Set-DattoEDRBoxAccountsCommentsById](site/BoxAccount/Set-DattoEDRBoxAccountsCommentsById.md)

Update a related item by id for comments

### [Set-DattoEDRBoxConnectionsPatch](site/BoxConnection/Set-DattoEDRBoxConnectionsPatch.md)

Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

### [Set-DattoEDRBoxConnectionsPut](site/BoxConnection/Set-DattoEDRBoxConnectionsPut.md)

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

### [Set-DattoEDRBoxesPatch](site/Box/Set-DattoEDRBoxesPatch.md)

Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

### [Set-DattoEDRBoxesPut](site/Box/Set-DattoEDRBoxesPut.md)

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

### [Set-DattoEDRBoxHostsCommentsById](site/BoxHost/Set-DattoEDRBoxHostsCommentsById.md)

Update a related item by id for comments

### [Set-DattoEDRBoxMemscansCommentsById](site/BoxMemscan/Set-DattoEDRBoxMemscansCommentsById.md)

Update a related item by id for comments

### [Set-DattoEDRBoxMemscansPatch](site/BoxMemscan/Set-DattoEDRBoxMemscansPatch.md)

Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

### [Set-DattoEDRBoxMemscansPut](site/BoxMemscan/Set-DattoEDRBoxMemscansPut.md)

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

### [Set-DattoEDRControllersPatch](site/Controller/Set-DattoEDRControllersPatch.md)

Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

### [Set-DattoEDRControllersPut](site/Controller/Set-DattoEDRControllersPut.md)

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

### [Set-DattoEDRControllersRename](site/Controller/Set-DattoEDRControllersRename.md)

Update controller name

### [Set-DattoEDRDeviceGroupsPatch](site/DeviceGroup/Set-DattoEDRDeviceGroupsPatch.md)

Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

### [Set-DattoEDRDeviceGroupsPut](site/DeviceGroup/Set-DattoEDRDeviceGroupsPut.md)

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

### [Set-DattoEDREdrAiAssistsPatch](site/EdrAiAssist/Set-DattoEDREdrAiAssistsPatch.md)

Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

### [Set-DattoEDREdrAiAssistsPut](site/EdrAiAssist/Set-DattoEDREdrAiAssistsPut.md)

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

### [Set-DattoEDRExtensionGlobalVariablesPatch](site/ExtensionGlobalVariable/Set-DattoEDRExtensionGlobalVariablesPatch.md)

Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

### [Set-DattoEDRExtensionGlobalVariablesPut](site/ExtensionGlobalVariable/Set-DattoEDRExtensionGlobalVariablesPut.md)

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

### [Set-DattoEDRExtensionResponseDetailsPatch](site/ExtensionResponseDetail/Set-DattoEDRExtensionResponseDetailsPatch.md)

Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

### [Set-DattoEDRExtensionResponseDetailsPut](site/ExtensionResponseDetail/Set-DattoEDRExtensionResponseDetailsPut.md)

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

### [Set-DattoEDRExtensionResponseQueueDetailsPatch](site/ExtensionResponseQueueDetail/Set-DattoEDRExtensionResponseQueueDetailsPatch.md)

Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

### [Set-DattoEDRExtensionResponseQueueDetailsPut](site/ExtensionResponseQueueDetail/Set-DattoEDRExtensionResponseQueueDetailsPut.md)

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

### [Set-DattoEDRExtensionResponseQueuesPatch](site/ExtensionResponseQueue/Set-DattoEDRExtensionResponseQueuesPatch.md)

Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

### [Set-DattoEDRExtensionResponseQueuesPut](site/ExtensionResponseQueue/Set-DattoEDRExtensionResponseQueuesPut.md)

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

### [Set-DattoEDRExtensionResponsesPatch](site/ExtensionResponse/Set-DattoEDRExtensionResponsesPatch.md)

Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

### [Set-DattoEDRExtensionResponsesPut](site/ExtensionResponse/Set-DattoEDRExtensionResponsesPut.md)

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

### [Set-DattoEDRExtensionsVersionsById](site/Extension/Set-DattoEDRExtensionsVersionsById.md)

Update a related item by id for versions

### [Set-DattoEDRExtensionVersionsResultsById](site/ExtensionVersion/Set-DattoEDRExtensionVersionsResultsById.md)

Update a related item by id for results

### [Set-DattoEDRFlagsPatch](site/Flag/Set-DattoEDRFlagsPatch.md)

Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

### [Set-DattoEDRFlagsPut](site/Flag/Set-DattoEDRFlagsPut.md)

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

### [Set-DattoEDRIntegrationsPatch](site/Integration/Set-DattoEDRIntegrationsPatch.md)

Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

### [Set-DattoEDRIntegrationsPut](site/Integration/Set-DattoEDRIntegrationsPut.md)

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

### [Set-DattoEDRLocationDetailsAgentsById](site/LocationDetail/Set-DattoEDRLocationDetailsAgentsById.md)

Update a related item by id for agents

### [Set-DattoEDRLocationDetailsPatch](site/LocationDetail/Set-DattoEDRLocationDetailsPatch.md)

Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

### [Set-DattoEDRLocationDetailsPut](site/LocationDetail/Set-DattoEDRLocationDetailsPut.md)

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

### [Set-DattoEDRLocationsAgentsById](site/Location/Set-DattoEDRLocationsAgentsById.md)

Update a related item by id for agents

### [Set-DattoEDRLocationsBulkSave](site/Location/Set-DattoEDRLocationsBulkSave.md)

Updates array of locations

### [Set-DattoEDRLocationsPatch](site/Location/Set-DattoEDRLocationsPatch.md)

Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

### [Set-DattoEDRLocationsPut](site/Location/Set-DattoEDRLocationsPut.md)

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

### [Set-DattoEDROrganizationDetailsLocationsById](site/OrganizationDetail/Set-DattoEDROrganizationDetailsLocationsById.md)

Update a related item by id for locations

### [Set-DattoEDROrganizationDetailsPatch](site/OrganizationDetail/Set-DattoEDROrganizationDetailsPatch.md)

Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

### [Set-DattoEDROrganizationDetailsPut](site/OrganizationDetail/Set-DattoEDROrganizationDetailsPut.md)

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

### [Set-DattoEDROrganizationsLocationsById](site/Organization/Set-DattoEDROrganizationsLocationsById.md)

Update a related item by id for locations

### [Set-DattoEDROrganizationsPatch](site/Organization/Set-DattoEDROrganizationsPatch.md)

Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

### [Set-DattoEDROrganizationsPut](site/Organization/Set-DattoEDROrganizationsPut.md)

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

### [Set-DattoEDRPoliciesPatch](site/Policy/Set-DattoEDRPoliciesPatch.md)

Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

### [Set-DattoEDRPoliciesPut](site/Policy/Set-DattoEDRPoliciesPut.md)

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

### [Set-DattoEDRPoliciesScheduledScanJobById](site/Policy/Set-DattoEDRPoliciesScheduledScanJobById.md)

Update a related item by id for scheduledScanJob

### [Set-DattoEDRPolicyDetailsPatch](site/PolicyDetail/Set-DattoEDRPolicyDetailsPatch.md)

Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

### [Set-DattoEDRPolicyDetailsPut](site/PolicyDetail/Set-DattoEDRPolicyDetailsPut.md)

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

### [Set-DattoEDRPolicyDetailsScheduledScanJobById](site/PolicyDetail/Set-DattoEDRPolicyDetailsScheduledScanJobById.md)

Update a related item by id for scheduledScanJob

### [Set-DattoEDRQuarantinedFilesPatch](site/QuarantinedFile/Set-DattoEDRQuarantinedFilesPatch.md)

Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

### [Set-DattoEDRQuarantinedFilesPut](site/QuarantinedFile/Set-DattoEDRQuarantinedFilesPut.md)

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

### [Set-DattoEDRReportsPatch](site/Report/Set-DattoEDRReportsPatch.md)

Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

### [Set-DattoEDRReportsPut](site/Report/Set-DattoEDRReportsPut.md)

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

### [Set-DattoEDRResponseOverrideByIdPatch](site/ResponseOverride/Set-DattoEDRResponseOverrideByIdPatch.md)

Calls the PATCH method of the /api/ResponseOverride/{id} endpoint

### [Set-DattoEDRResponseOverridePatch](site/ResponseOverride/Set-DattoEDRResponseOverridePatch.md)

Patch an existing model instance or insert a new one into the data source

### [Set-DattoEDRResponseOverridePut](site/ResponseOverride/Set-DattoEDRResponseOverridePut.md)

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

### [Set-DattoEDRRolesPatch](site/Role/Set-DattoEDRRolesPatch.md)

Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

### [Set-DattoEDRRolesPrincipalsById](site/Role/Set-DattoEDRRolesPrincipalsById.md)

Update a related item by id for principals

### [Set-DattoEDRRolesPut](site/Role/Set-DattoEDRRolesPut.md)

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

### [Set-DattoEDRRollbackFromAlertTrackingsPatch](site/RollbackFromAlertTracking/Set-DattoEDRRollbackFromAlertTrackingsPatch.md)

Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

### [Set-DattoEDRRollbackFromAlertTrackingsPut](site/RollbackFromAlertTracking/Set-DattoEDRRollbackFromAlertTrackingsPut.md)

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

### [Set-DattoEDRRuleActionsPatch](site/RuleAction/Set-DattoEDRRuleActionsPatch.md)

Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

### [Set-DattoEDRRuleActionsPut](site/RuleAction/Set-DattoEDRRuleActionsPut.md)

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

### [Set-DattoEDRRuleDetailsActionsById](site/RuleDetail/Set-DattoEDRRuleDetailsActionsById.md)

Update a related item by id for actions

### [Set-DattoEDRRuleDetailsVersionsById](site/RuleDetail/Set-DattoEDRRuleDetailsVersionsById.md)

Update a related item by id for versions

### [Set-DattoEDRRulePublishHistoryPatch](site/RulePublishHistory/Set-DattoEDRRulePublishHistoryPatch.md)

Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

### [Set-DattoEDRRulePublishHistoryPut](site/RulePublishHistory/Set-DattoEDRRulePublishHistoryPut.md)

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

### [Set-DattoEDRRuleResponsePatch](site/RuleResponse/Set-DattoEDRRuleResponsePatch.md)

Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

### [Set-DattoEDRRuleResponsePut](site/RuleResponse/Set-DattoEDRRuleResponsePut.md)

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

### [Set-DattoEDRRulesActionsById](site/Rule/Set-DattoEDRRulesActionsById.md)

Update a related item by id for actions

### [Set-DattoEDRRulesVersionsById](site/Rule/Set-DattoEDRRulesVersionsById.md)

Update a related item by id for versions

### [Set-DattoEDRScanHistoryTrackingsPatch](site/ScanHistoryTracking/Set-DattoEDRScanHistoryTrackingsPatch.md)

Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

### [Set-DattoEDRScanHistoryTrackingsPut](site/ScanHistoryTracking/Set-DattoEDRScanHistoryTrackingsPut.md)

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

### [Set-DattoEDRScheduledAdminNotificationsPatch](site/ScheduledAdminNotification/Set-DattoEDRScheduledAdminNotificationsPatch.md)

Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

### [Set-DattoEDRScheduledAdminNotificationsPut](site/ScheduledAdminNotification/Set-DattoEDRScheduledAdminNotificationsPut.md)

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

### [Set-DattoEDRScheduledNotificationsPatch](site/ScheduledNotification/Set-DattoEDRScheduledNotificationsPatch.md)

Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

### [Set-DattoEDRScheduledNotificationsPut](site/ScheduledNotification/Set-DattoEDRScheduledNotificationsPut.md)

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

### [Set-DattoEDRScheduledReportsPatch](site/ScheduledReport/Set-DattoEDRScheduledReportsPatch.md)

Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

### [Set-DattoEDRScheduledReportsPut](site/ScheduledReport/Set-DattoEDRScheduledReportsPut.md)

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

### [Set-DattoEDRSearchRequestsPatch](site/SearchRequest/Set-DattoEDRSearchRequestsPatch.md)

Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

### [Set-DattoEDRSearchRequestsPut](site/SearchRequest/Set-DattoEDRSearchRequestsPut.md)

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

### [Set-DattoEDRSearchResultsPatch](site/SearchResult/Set-DattoEDRSearchResultsPatch.md)

Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

### [Set-DattoEDRSearchResultsPut](site/SearchResult/Set-DattoEDRSearchResultsPut.md)

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

### [Set-DattoEDRSettingsPatch](site/Settings/Set-DattoEDRSettingsPatch.md)

Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

### [Set-DattoEDRSettingsPut](site/Settings/Set-DattoEDRSettingsPut.md)

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

### [Set-DattoEDRSuppressionRulePublishHistoryPatch](site/SuppressionRulePublishHistory/Set-DattoEDRSuppressionRulePublishHistoryPatch.md)

Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

### [Set-DattoEDRSuppressionRulePublishHistoryPut](site/SuppressionRulePublishHistory/Set-DattoEDRSuppressionRulePublishHistoryPut.md)

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

### [Set-DattoEDRSuppressionRulesVersionsById](site/SuppressionRule/Set-DattoEDRSuppressionRulesVersionsById.md)

Update a related item by id for versions

### [Set-DattoEDRTableViewPatch](site/TableView/Set-DattoEDRTableViewPatch.md)

Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

### [Set-DattoEDRTableViewPut](site/TableView/Set-DattoEDRTableViewPut.md)

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

### [Set-DattoEDRTargetsAgentsById](site/Target/Set-DattoEDRTargetsAgentsById.md)

Update a related item by id for agents

### [Set-DattoEDRTargetsArchiveAgentsById](site/TargetArchive/Set-DattoEDRTargetsArchiveAgentsById.md)

Update a related item by id for agents

### [Set-DattoEDRTargetsArchivePatch](site/TargetArchive/Set-DattoEDRTargetsArchivePatch.md)

Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

### [Set-DattoEDRTargetsArchivePut](site/TargetArchive/Set-DattoEDRTargetsArchivePut.md)

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

### [Set-DattoEDRTargetsPatch](site/Target/Set-DattoEDRTargetsPatch.md)

Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

### [Set-DattoEDRTargetsPut](site/Target/Set-DattoEDRTargetsPut.md)

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

### [Set-DattoEDRTenantInfoPatch](site/TenantInfo/Set-DattoEDRTenantInfoPatch.md)

Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

### [Set-DattoEDRTenantInfoPut](site/TenantInfo/Set-DattoEDRTenantInfoPut.md)

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

### [Set-DattoEDRUninstallTokensTrackingsPatch](site/UninstallTokensTracking/Set-DattoEDRUninstallTokensTrackingsPatch.md)

Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

### [Set-DattoEDRUninstallTokensTrackingsPut](site/UninstallTokensTracking/Set-DattoEDRUninstallTokensTrackingsPut.md)

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

### [Set-DattoEDRUserActionLogsPatch](site/UserActionLogs/Set-DattoEDRUserActionLogsPatch.md)

Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

### [Set-DattoEDRUserActionLogsPut](site/UserActionLogs/Set-DattoEDRUserActionLogsPut.md)

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

### [Set-DattoEDRUserActivitiesPatch](site/UserActivity/Set-DattoEDRUserActivitiesPatch.md)

Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

### [Set-DattoEDRUserActivitiesPut](site/UserActivity/Set-DattoEDRUserActivitiesPut.md)

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

### [Set-DattoEDRUserCommentMetadataPatch](site/UserCommentMetadata/Set-DattoEDRUserCommentMetadataPatch.md)

Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

### [Set-DattoEDRUserCommentMetadataPut](site/UserCommentMetadata/Set-DattoEDRUserCommentMetadataPut.md)

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

### [Set-DattoEDRUserCommentsPatch](site/UserComment/Set-DattoEDRUserCommentsPatch.md)

Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

### [Set-DattoEDRUserCommentsPut](site/UserComment/Set-DattoEDRUserCommentsPut.md)

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

### [Set-DattoEDRUsersAccessTokensById](site/User/Set-DattoEDRUsersAccessTokensById.md)

Update a related item by id for accessTokens

### [Set-DattoEDRUsersPatch](site/User/Set-DattoEDRUsersPatch.md)

Patch an existing model instance or insert a new one into the data source

### [Set-DattoEDRUsersPersonalAccessTokensById](site/User/Set-DattoEDRUsersPersonalAccessTokensById.md)

Update a related item by id for personalAccessTokens

### [Set-DattoEDRUsersPut](site/User/Set-DattoEDRUsersPut.md)

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

### [Set-DattoEDRUsersUserActivityById](site/User/Set-DattoEDRUsersUserActivityById.md)

Update a related item by id for userActivity

### [Set-DattoEDRUsersUserPermissionsById](site/User/Set-DattoEDRUsersUserPermissionsById.md)

Update a related item by id for userPermissions

### [Set-DattoEDRUserTaskItemProgressesPatch](site/UserTaskItemProgress/Set-DattoEDRUserTaskItemProgressesPatch.md)

Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

### [Set-DattoEDRUserTaskItemProgressesPut](site/UserTaskItemProgress/Set-DattoEDRUserTaskItemProgressesPut.md)

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

### [Set-DattoEDRUserTaskItemsPatch](site/UserTaskItem/Set-DattoEDRUserTaskItemsPatch.md)

Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

### [Set-DattoEDRUserTaskItemsPut](site/UserTaskItem/Set-DattoEDRUserTaskItemsPut.md)

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

### [Set-DattoEDRUserTasksPatch](site/UserTask/Set-DattoEDRUserTasksPatch.md)

Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

### [Set-DattoEDRUserTasksPut](site/UserTask/Set-DattoEDRUserTasksPut.md)

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

### [Set-DattoEDRWebhookErrorsPatch](site/WebhookError/Set-DattoEDRWebhookErrorsPatch.md)

Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

### [Set-DattoEDRWebhookErrorsPut](site/WebhookError/Set-DattoEDRWebhookErrorsPut.md)

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

### [Set-DattoEDRWebhooksPatch](site/Webhook/Set-DattoEDRWebhooksPatch.md)

Patch an existing model instance or insert a new one into the data source / Patch attributes for a model instance and persist it into the data source

### [Set-DattoEDRWebhooksPut](site/Webhook/Set-DattoEDRWebhooksPut.md)

Replace an existing model instance or insert a new one into the data source / Replace attributes for a model instance and persist it into the data source

### [Test-DattoEDRAPIKey](site/Internal/Test-DattoEDRAPIKey.md)

Test the DattoEDR API token
