# Testing
The Apex tests cover:
- An order fulfilled from existing stock.
- An order exceeding stock that creates a Pending Restock Request.
- Approval of the request and an increase in product stock.
- Invocation of the email notification helper.

Run the test in the target Salesforce org. Actual pass/fail and code coverage depend on the org's exact schema, validation rules, required fields, and other automation. Do not claim a coverage percentage until Salesforce reports it.
