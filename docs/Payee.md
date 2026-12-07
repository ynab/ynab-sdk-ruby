# YNAB::Payee

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **name** | **String** |  |  |
| **transfer_account_id** | **String** | If a transfer payee, the &#x60;account_id&#x60; to which this payee transfers to | [optional] |
| **deleted** | **Boolean** | Whether or not the payee has been deleted.  Deleted payees will only be included in delta requests. |  |
| **hidden** | **Boolean** | Whether or not the payee is hidden.  Hidden payees are not suggested when entering transactions. |  |
| **categorization** | [**PayeeCategorization**](PayeeCategorization.md) |  |  |
| **default_category_id** | **String** | The category new transactions for this payee are assigned, or null if they are not auto-categorized.  It can change without the payee being included in a delta request, for example when that category is hidden or deleted. |  |

