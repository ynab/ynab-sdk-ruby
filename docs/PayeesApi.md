# YNAB::PayeesApi

All URIs are relative to *https://api.ynab.com/v1*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**create_payee**](PayeesApi.md#create_payee) | **POST** /plans/{plan_id}/payees | Create a payee |
| [**delete_payee**](PayeesApi.md#delete_payee) | **DELETE** /plans/{plan_id}/payees/{payee_id} | Delete a payee |
| [**get_payee_by_id**](PayeesApi.md#get_payee_by_id) | **GET** /plans/{plan_id}/payees/{payee_id} | Get a payee |
| [**get_payees**](PayeesApi.md#get_payees) | **GET** /plans/{plan_id}/payees | Get all payees |
| [**update_payee**](PayeesApi.md#update_payee) | **PATCH** /plans/{plan_id}/payees/{payee_id} | Update a payee |


## create_payee

> <SavePayeeResponse> create_payee(plan_id, data)

Create a payee

Creates a new payee

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **plan_id** | **String** | The id of the plan. \&quot;last-used\&quot; can be used to specify the last used plan and \&quot;default\&quot; can be used if default plan selection is enabled (see: https://api.ynab.com/#oauth-default-plan). |  |
| **data** | [**PostPayeeWrapper**](PostPayeeWrapper.md) | The payee to create |  |

### Return type

[**SavePayeeResponse**](SavePayeeResponse.md)


## delete_payee

> <SavePayeeResponse> delete_payee(plan_id, payee_id, opts)

Delete a payee

Deletes a payee.  Its transactions, scheduled transactions, rename rules and locations move to the replacement payee, or, without one, are left with no payee and its rename rules and locations are deleted.  Transfer payees and the Starting Balance and balance adjustment payees cannot be deleted.

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **plan_id** | **String** | The id of the plan. \&quot;last-used\&quot; can be used to specify the last used plan and \&quot;default\&quot; can be used if default plan selection is enabled (see: https://api.ynab.com/#oauth-default-plan). |  |
| **payee_id** | **String** | The id of the payee |  |
| **replacement_payee_id** | **String** | The id of the payee to move the deleted payee&#39;s transactions to.  It cannot be a transfer payee. | [optional] |

### Return type

[**SavePayeeResponse**](SavePayeeResponse.md)


## get_payee_by_id

> <PayeeResponse> get_payee_by_id(plan_id, payee_id)

Get a payee

Returns a single payee

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **plan_id** | **String** | The id of the plan. \&quot;last-used\&quot; can be used to specify the last used plan and \&quot;default\&quot; can be used if default plan selection is enabled (see: https://api.ynab.com/#oauth-default-plan). |  |
| **payee_id** | **String** | The id of the payee |  |

### Return type

[**PayeeResponse**](PayeeResponse.md)


## get_payees

> <PayeesResponse> get_payees(plan_id, opts)

Get all payees

Returns all payees

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **plan_id** | **String** | The id of the plan. \&quot;last-used\&quot; can be used to specify the last used plan and \&quot;default\&quot; can be used if default plan selection is enabled (see: https://api.ynab.com/#oauth-default-plan). |  |
| **last_knowledge_of_server** | **Integer** | The starting server knowledge.  If provided, only entities that have changed since &#x60;last_knowledge_of_server&#x60; will be included. | [optional] |

### Return type

[**PayeesResponse**](PayeesResponse.md)


## update_payee

> <SavePayeeResponse> update_payee(plan_id, payee_id, data)

Update a payee

Update a payee

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **plan_id** | **String** | The id of the plan. \&quot;last-used\&quot; can be used to specify the last used plan and \&quot;default\&quot; can be used if default plan selection is enabled (see: https://api.ynab.com/#oauth-default-plan). |  |
| **payee_id** | **String** | The id of the payee |  |
| **data** | [**PatchPayeeWrapper**](PatchPayeeWrapper.md) | The payee to update |  |

### Return type

[**SavePayeeResponse**](SavePayeeResponse.md)

