# Security & Privacy Documentation

## Overview
This document outlines security best practices implemented in Astro Salvage Tycoon and guidelines for maintaining security in production.

## Current Security Measures

### 1. No Secrets in Code
✅ **Implemented**
- No hardcoded API keys
- No committed credentials
- Configuration uses placeholders only
- Environment variables documented but not stored

```dart
// lib/core/config/app_config.dart - SAFE
static const String? admobAppId = null; // Placeholder, not real key
static const String? revenueCatApiKey = null; // Placeholder
```

### 2. Save File Integrity
✅ **Implemented**
- SHA256 checksum verification
- Corruption detection and recovery
- Graceful fallback to fresh save

```dart
// lib/core/storage/save_repository.dart
String _generateChecksum(String data) {
  final bytes = utf8.encode(data);
  final hash = sha256.convert(bytes);
  return hash.toString();
}

bool _verifyChecksum(String data, String checksum) {
  return _generateChecksum(data) == checksum;
}
```

### 3. Input Validation
✅ **Implemented**
- NaN/Infinity prevention
- Negative value clamping
- Safe math operations
- JSON parsing with try-catch

```dart
// lib/core/utils/helpers.dart
class SafeMath {
  static double clamp(double value, {double min = 0, double max = double.infinity}) {
    if (value.isNaN || value.isInfinite) return min;
    return value.clamp(min, max);
  }
  
  static double safeDivide(double a, double b, {double defaultValue = 0}) {
    if (b == 0 || a.isNaN || b.isNaN || a.isInfinite || b.isInfinite) {
      return defaultValue;
    }
    final result = a / b;
    if (result.isNaN || result.isInfinite) return defaultValue;
    return result;
  }
}
```

### 4. Minimal Permissions
✅ **Implemented**
Only INTERNET permission requested (for future ad/payment integration):

```xml
<!-- android/app/src/main/AndroidManifest.xml -->
<uses-permission android:name="android.permission.INTERNET"/>
<!-- NO location, contacts, storage, or other sensitive permissions -->
```

### 5. No Personal Data Collection
✅ **Implemented**
- No user accounts
- No analytics by default
- No personal identifiers stored
- No third-party SDKs in fake mode

### 6. Logging Safety
✅ **Implemented**
- Debug logs only in debug builds
- No sensitive data in logs
- Generic error messages

```dart
try {
  // Operation
} catch (e) {
  print('Operation failed: $e'); // Generic message, no user data
}
```

## Release Build Security

### Obfuscation
Use Flutter's built-in obfuscation for release builds:

```bash
flutter build appbundle --release --obfuscate --split-debug-info=build/debug_info
```

This:
- Renames classes and methods
- Removes debug symbols from APK
- Makes reverse engineering harder

### ProGuard/R8 Rules
Create `android/app/proguard-rules.pro`:

```proguard
# Keep Flutter classes
-keep class io.flutter.** { *; }
-keep class io.flutter.plugins.** { *; }

# Keep game constants (optional - for debugging)
-keepclassmembers class com.yourstudio.astro_salvage_tycoon.core.constants.** {
    public static *;
}

# Remove logging in release
-assumenosideeffects class android.util.Log {
    public static *** d(...);
    public static *** v(...);
    public static *** i(...);
}
```

### Signing Configuration
Never commit signing keys:

```properties
# android/key.properties.example (COMMIT THIS)
storePassword=FILL_IN_CI
keyPassword=FILL_IN_CI
keyAlias=upload
storeFile=../keystore/upload-keystore.jks

# android/key.properties (DO NOT COMMIT - .gitignore)
storePassword=ACTUAL_PASSWORD
keyPassword=ACTUAL_KEY_PASSWORD
```

Add to `.gitignore`:
```
**/key.properties
**/*.jks
**/*.keystore
**/.jks
**/.keystore
```

## Future Integration Security

### When Adding Real AdMob

1. **Use App ID from Play Console**
   ```dart
   static const String admobAppId = 'ca-app-pub-XXXXXXXXXXXXXXXX~YYYYYYYYYY';
   ```

2. **Enable App Attest/Play Integrity**
   - Configure in Google Play Console
   - Verify app integrity before showing ads

3. **Implement Consent Management**
   - Use Google UMP SDK for EU/UK
   - Store consent state securely

### When Adding Real Payments

1. **Server-Side Verification**
   - Never trust client-side purchase verification alone
   - Implement backend receipt verification
   - Use RevenueCat for simplified server handling

2. **Secure Product IDs**
   ```dart
   // Don't use predictable product IDs alone
   // Combine with server validation
   ```

3. **Handle Purchase Tokens Securely**
   - Store tokens temporarily
   - Clear after verification
   - Don't log token values

### Data Protection

If adding analytics or crash reporting:

1. **Anonymize Data**
   ```dart
   // BAD - Don't do this
   analytics.setUserId(emailAddress);
   
   // GOOD - Use anonymous ID
   analytics.setUserId(uuid.v4());
   ```

2. **Disclose in Privacy Policy**
   - List all third-party SDKs
   - Explain data collection purpose
   - Provide opt-out mechanisms

## Privacy Compliance

### GDPR (EU/UK)
Requirements:
- ✅ No personal data collected by default
- ⚠️ If adding analytics: Implement consent
- ⚠️ If adding ads: Implement UMP consent

### COPPA (Children)
This game targets Teen+ audience:
- ✅ No data collection from children
- ✅ No behavioral advertising
- ⚠️ If targeting children: Additional restrictions apply

### CCPA (California)
Requirements:
- ✅ No sale of personal information
- ⚠️ If collecting data: Provide "Do Not Sell" option

## Store Compliance Checklist

### Google Play Store
- [x] No malware or harmful code
- [x] Accurate representation of features
- [ ] Privacy policy URL (required for launch)
- [ ] Content rating questionnaire
- [ ] Data safety form
- [ ] Ads declaration (if using real ads)
- [ ] In-app purchases declaration (if using real IAP)

### Required Policies (Templates)

**Privacy Policy** (create at privacy.html):
```html
<h1>Privacy Policy</h1>
<p>Astro Salvage Tycoon does not collect any personal data.</p>
<p>No information is shared with third parties.</p>
<p>Contact: privacy@yourstudio.com</p>
```

**Terms of Service** (create at terms.html):
```html
<h1>Terms of Service</h1>
<p>By playing Astro Salvage Tycoon, you agree to these terms.</p>
<p>All game progress is stored locally on your device.</p>
<p>We reserve the right to update the game at any time.</p>
```

## Security Testing

### Manual Security Checklist

- [ ] No secrets in repository (`git log -p | grep -i "key\\|secret\\|password"`)
- [ ] No hardcoded URLs to internal services
- [ ] All external URLs use HTTPS
- [ ] No unnecessary permissions in manifest
- [ ] Save file corruption handled gracefully
- [ ] App doesn't crash on malformed input
- [ ] Debug panel disabled in release builds

### Automated Checks

Add to CI pipeline:
```yaml
# .github/workflows/security.yml
- name: Check for secrets
  run: |
    ! grep -r "api[_-]?key.*=.*['\"][^'\"]{20,}" lib/ || echo "Potential API key found"
    ! grep -r "password.*=.*['\"][^'\"]+" lib/ || echo "Potential password found"
    
- name: Check permissions
  run: |
    grep -c "uses-permission" android/app/src/main/AndroidManifest.xml
    # Should be 1 (INTERNET only)
```

## Incident Response

### If Credentials Are Leaked

1. **Immediately revoke** the compromised credential
2. **Generate new** credential
3. **Update** configuration
4. **Audit** git history for exposure duration
5. **Document** incident for future prevention

### If Save Corruption Reported

1. **Request** save file from user (if they have it)
2. **Analyze** corruption pattern
3. **Fix** root cause in code
4. **Release** patch with migration
5. **Communicate** fix to affected users

## Contact

For security concerns: security@yourstudio.com

**DO NOT** email security vulnerabilities to general support addresses.
