# YNAB::SavePayee

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** | The name of the payee.  It must not match another payee&#39;s name, ignoring case, or start with \&quot;Transfer : \&quot;, \&quot;Starting Balance\&quot;, \&quot;Manual Balance Adjustment\&quot; or \&quot;Reconciliation Balance Adjustment\&quot;. Transfer payees cannot be renamed. | [optional] |
| **hidden** | **Boolean** | Whether or not the payee is hidden.  Transfer payees cannot be hidden. | [optional] |
| **categorization** | [**PayeeCategorization**](PayeeCategorization.md) |  | [optional] |
| **default_category_id** | **String** | The category to always use.  Only used when categorization is \&quot;fixed\&quot;, and required then unless the payee already has one.  It must be Ready to Assign or a visible category that is not a credit card payment category. | [optional] |

