### Allow insecure guest logons (Run as Administrator)
> ⚠️ Weakens file-sharing security. Use only on a trusted network, for old NAS devices or shares that need it.

```
Set-SmbClientConfiguration -EnableInsecureGuestLogons $true -Force
Set-SmbClientConfiguration -RequireSecuritySignature $false -Force
Set-SmbServerConfiguration -RequireSecuritySignature $false -Force
```
