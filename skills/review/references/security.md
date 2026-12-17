# Security

- Trace untrusted input to the operation it controls. Check server-side identity, ownership and tenant boundaries, including retries and cached responses.
- Check whether credentials or private fields can cross boundaries through logs, redirects, errors or serialization.
- For each finding, identify who can trigger it, what access changes and which negative test should fail. Keep sensitive details private.
