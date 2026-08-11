# Testing & QA Documentation

## Overview
This document provides testing procedures, checklists, and quality assurance guidelines for Astro Salvage Tycoon.

## Automated Tests

### Running All Tests
```bash
flutter test
```

### Running Specific Test Files
```bash
flutter test test/core/helpers_test.dart
flutter test test/core/monetization_test.dart
flutter test test/features/game/game_state_test.dart
```

### Code Analysis
```bash
flutter analyze
```

## Manual Playtesting Checklist

### First Session (Onboarding)
- [ ] App launches without crashes
- [ ] Tutorial overlay appears
- [ ] Tutorial can be completed in under 3 minutes
- [ ] Tutorial can be skipped
- [ ] First tap collects scrap successfully
- [ ] Floating numbers appear on tap
- [ ] First upgrade is affordable within 30 seconds
- [ ] Buying first upgrade works
- [ ] Cargo bay fills as expected
- [ ] Sell cargo button works
- [ ] Credits are awarded correctly

### Core Gameplay Loop
- [ ] Tapping consistently adds scrap
- [ ] Critical hits occur occasionally
- [ ] Critical hits show different visual feedback
- [ ] Haptic feedback works (on supported devices)
- [ ] Drone production generates scrap over time
- [ ] Income display updates correctly
- [ ] Cargo capacity limits work
- [ ] Auto-sell unlocks at correct upgrade level
- [ ] Selling converts scrap to credits properly

### Upgrades System
- [ ] All 10 upgrades are visible
- [ ] Upgrade costs increase exponentially
- [ ] Can't buy upgrades without enough credits
- [ ] Buying upgrade increases level
- [ ] Upgrade effects are noticeable
- [ ] Tap Magnet increases tap power
- [ ] Drone Fleet adds more drones
- [ ] Cargo Bay increases capacity
- [ ] Refinery improves conversion rate
- [ ] Market Price improves sale value
- [ ] Auto-Sell Manager enables automation

### Sectors System
- [ ] First sector (Junk Belt) is unlocked by default
- [ ] Sector multipliers affect production
- [ ] Unlock costs are displayed correctly
- [ ] Can't unlock sector without enough credits
- [ ] Unlocking sector makes it available
- [ ] Switching sectors changes multiplier
- [ ] All 5 sectors can be unlocked eventually

### Research System
- [ ] All 6 research types are available
- [ ] Research persists through prestige
- [ ] Research costs increase appropriately
- [ ] Research bonuses apply correctly
- [ ] Enhanced Magnets affects tap power
- [ ] Drone AI affects drone production
- [ ] Cargo Compression affects capacity
- [ ] Market Analytics affects prices
- [ ] Offline Capacitors affects offline earnings
- [ ] Critical Targeting affects crit chance

### Prestige System
- [ ] Prestige button is disabled before 1M lifetime credits
- [ ] Prestige becomes available at 1M credits
- [ ] Star Core calculation is correct
- [ ] Warning message explains reset clearly
- [ ] Prestige resets: scrap, credits, upgrades, sectors
- [ ] Prestige keeps: research, achievements, plasma, cosmetics
- [ ] Star Cores provide +10% bonus each
- [ ] Multiple prestiges stack correctly

### Daily Rewards
- [ ] Daily reward popup appears on first launch of day
- [ ] Day 1 reward can be claimed
- [ ] Claimed reward is granted immediately
- [ ] Next day shows correct reward
- [ ] Missing a day resets streak
- [ ] Day 7 gives large reward
- [ ] Cycle restarts after day 7

### Missions
- [ ] 3 missions are generated daily
- [ ] Mission progress tracks automatically
- [ ] Completing mission enables claim button
- [ ] Claiming mission grants reward
- [ ] Missions refresh after 24 hours
- [ ] Different mission types work correctly

### Achievements
- [ ] Achievement list displays all achievements
- [ ] Progress toward achievements is tracked
- [ ] Completing achievement enables claim
- [ ] Claiming grants reward
- [ ] One-time claims work (can't claim twice)
- [ ] Achievement rewards vary appropriately

### Offline Earnings
- [ ] Closing and reopening app after delay shows offline popup
- [ ] Offline earnings calculate based on time away
- [ ] Offline cap applies (4 hours default)
- [ ] VIP extends cap to 8 hours
- [ ] Offline earnings include research bonuses
- [ ] "Watch ad to double" option works (fake ad)
- [ ] Claiming adds resources correctly

### Fake Ads (Monetization Testing)
- [ ] Rewarded ad button is visible
- [ ] Clicking ad shows fake ad modal/delay
- [ ] Ad completes after simulated duration
- [ ] Reward is granted on success
- [ ] Ad cooldown prevents immediate re-watch
- [ ] Debug panel can force ad failure
- [ ] Failed ad doesn't grant reward
- [ ] Interstitial placement logic works (if implemented)

### Fake Payments (Monetization Testing)
- [ ] Shop screen opens
- [ ] All products are displayed
- [ ] Product prices show (simulated)
- [ ] Purchasing Remove Ads grants entitlement
- [ ] Purchasing VIP grants both entitlements
- [ ] Purchasing plasma adds plasma currency
- [ ] Starter Pack grants plasma + cosmetic
- [ ] Restore purchases works
- [ ] Debug panel can force purchase failure
- [ ] Failed purchase doesn't grant items

### Entitlements Logic
- [ ] Remove Ads disables interstitial placeholders
- [ ] VIP includes Remove Ads benefits
- [ ] VIP provides +25% income bonus
- [ ] VIP extends offline cap
- [ ] Benefits persist after app restart
- [ ] Entitlements survive prestige

### Settings
- [ ] Settings screen opens
- [ ] Sound toggle works (placeholder)
- [ ] Vibration toggle works
- [ ] Reset game requires confirmation
- [ ] Reset game clears all progress
- [ ] Privacy policy link exists (placeholder)
- [ ] Terms link exists (placeholder)
- [ ] Version number displays correctly

### Save/Load System
- [ ] Game saves when app is paused
- [ ] Game saves periodically during play
- [ ] Reloading app restores progress
- [ ] Resources match before close
- [ ] Upgrades levels are preserved
- [ ] Research levels are preserved
- [ ] Unlocked sectors are preserved
- [ ] Settings are preserved

### Corrupted Save Recovery
- [ ] Manually corrupt save file (edit JSON)
- [ ] Launch app
- [ ] App detects corruption
- [ ] App starts with fresh save
- [ ] No crash occurs
- [ ] User can play normally

### Performance
- [ ] App maintains 60fps during normal play
- [ ] No stuttering when many floating numbers appear
- [ ] Transitions are smooth
- [ ] Memory usage is reasonable (<200MB)
- [ ] App doesn't heat up device excessively
- [ ] Battery drain is acceptable

### Edge Cases
- [ ] Tapping very rapidly doesn't crash app
- [ ] Negative values never appear
- [ ] Very large numbers format correctly (K/M/B/T)
- [ ] Playing for extended period (1+ hour) doesn't cause issues
- [ ] Switching apps and returning works
- [ ] Phone calls/interruptions don't lose progress
- [ ] Low storage space handled gracefully

### UI/UX
- [ ] All text is readable
- [ ] Buttons are thumb-friendly size
- [ ] Colors have good contrast
- [ ] No UI elements overflow screen
- [ ] Safe area respected (notch/display cutouts)
- [ ] Portrait orientation locked
- [ ] Animations feel smooth
- [ ] Feedback provided for all actions

### Accessibility
- [ ] Text scales appropriately (if system font size changed)
- [ ] Minimum touch target size (48x48dp)
- [ ] Color-blind players can distinguish elements
- [ ] Important info not conveyed by color alone

## Debug Panel Testing (Debug Builds Only)

### Access Debug Panel
- [ ] Debug panel accessible in debug mode
- [ ] Debug panel hidden in release mode

### Debug Functions
- [ ] Add Scrap: Adds specified amount
- [ ] Add Credits: Adds specified amount
- [ ] Add Plasma: Adds specified amount
- [ ] Unlock All Sectors: Unlocks all 5 sectors
- [ ] Complete Missions: Marks all missions complete
- [ ] Simulate Ad Success: Shows successful ad flow
- [ ] Simulate Ad Failure: Shows failed ad flow
- [ ] Simulate Purchase Success: Shows successful purchase
- [ ] Simulate Purchase Failure: Shows failed purchase
- [ ] Toggle Ad Failures: Enables/disables ad failure mode
- [ ] Toggle Billing Failures: Enables/disables billing failure mode
- [ ] Reset Game: Clears all progress

## Platform-Specific Testing

### Android
- [ ] Runs on Android API 21+
- [ ] Back button behavior is appropriate
- [ ] Recent apps shows correct screenshot
- [ ] Notification permissions handled (if used)
- [ ] APK size is reasonable (<100MB)

## Regression Testing

After any code change, verify:
- [ ] All automated tests pass
- [ ] Core gameplay loop still works
- [ ] Save/load still functions
- [ ] Monetization (fake) still works
- [ ] No new crashes introduced

## Bug Reporting Template

When reporting bugs, include:
```
**Title**: [Brief description]

**Steps to Reproduce**:
1. 
2. 
3. 

**Expected Behavior**:
What should happen

**Actual Behavior**:
What actually happens

**Device Information**:
- Device: 
- Android Version: 
- App Version: 

**Frequency**:
[ ] Always
[ ] Sometimes
[ ] Rarely

**Additional Context**:
Any other relevant information
```

## Performance Benchmarks

Target metrics:
- App launch time: < 2 seconds
- Save operation: < 100ms
- Load operation: < 500ms
- Frame rate: 60fps (stable)
- Memory usage: < 200MB
- APK size: < 100MB
- Battery drain: < 5% per hour of gameplay

## Release Checklist

Before publishing:
- [ ] All automated tests pass
- [ ] Manual playtest completed
- [ ] No crashes in 30-minute session
- [ ] Save/load verified working
- [ ] Monetization tested thoroughly
- [ ] Privacy policy created
- [ ] Terms of service created
- [ ] Store listing assets prepared
- [ ] Screenshots captured
- [ ] Content rating questionnaire completed
- [ ] Build obfuscated
- [ ] Signing configured properly
- [ ] Version code incremented
- [ ] Changelog written
