# Capacitor Flashlight Plugin: Torch Control for iOS, Android and Web

<a id="capacitor-flash"></a>

Turn the device flashlight on and off from your Capacitor app, with brightness control where the hardware allows it.

`@capgo/capacitor-flash` is a Capacitor plugin for iOS, Android and Web, usable in Ionic and plain Capacitor apps.

<a href="https://capgo.app/?ref=plugin_flash"><img src="https://capgo.app/readme-banner.svg?repo=Cap-go/capacitor-flash" alt="Capgo - Build Capacitor apps with AI, ship updates instantly" /></a>

<div align="center">
  <p><b>Capgo</b>: push fixes to your Capacitor users in minutes, build signed iOS and Android apps without a Mac, and roll back in one click.</p>
  <h2><a href="https://capgo.app/register/?ref=plugin_flash">➡️ Get started for free</a></h2>
  <p>14-day unlimited free trial. No credit card required</p>
</div>

> 🤖 **Building with an AI coding agent?** Install [Capgo skills](https://capgo.app/skills/?ref=plugin_flash) so Claude Code, Codex, Cursor, Copilot, or Gemini CLI know how to install and use `@capgo/capacitor-flash` in your Capacitor app: `npx skills add Cap-go/capgo-skills`. Then ask your agent: *"Add @capgo/capacitor-flash to my Capacitor app and wire it up."* [Agent setup guides](https://capgo.app/agents/?ref=plugin_flash) · [Hosted MCP](https://capgo.app/docs/ai/mcp/?ref=plugin_flash)

<p align="center">
  <img src="https://raw.githubusercontent.com/Cap-go/capacitor-flash/main/assets/github-social-preview.png" alt="@capgo/capacitor-flash for Capacitor apps" width="300" />
</p>

## Built and maintained with AI

We build, improve and fix our plugins with heavy use of AI, so issues usually get fixed in under a day and pull requests get feedback the same day. A human still reviews, tests and merges 50+ pull requests daily.

- Most plugin issues get a fix pull request the same day, often within a couple of hours, and are usually resolved in one to two days.
- Every pull request goes through our AI review system, usually within minutes.
- Our AI pre-checks tests, code review, conventions and security, then a human reviews, tests and merges.
- A human, Martin, reviews, tests and merges 50+ pull requests every day.
- In the last 90 days, 95% of plugin issues were resolved.

[Learn more about how we build with AI](https://capgo.app/docs/plugins/ai-engineering/)

## Key features

- **On and off**: `switchOn({})`, `switchOff()` and `toggle()`.
- **Intensity**: pass `intensity` to `switchOn()` on supported devices.
- **State**: `isSwitchedOn()` reports whether the torch is on.
- **Availability**: `isAvailable()` checks for a flashlight first.
- **Platforms**: iOS, Android and Web. iOS uses AVFoundation, Android uses Camera2. Web uses the camera torch where the browser allows it.

<a id="why-capacitor-flash"></a>

## Why use this Capacitor flashlight plugin?

A simple, **free**, and **lightweight** flashlight control plugin:

- **Intensity control** - Adjust brightness levels (iOS and Android 13+)
- **Status checking** - Query flashlight availability and current state
- **Toggle support** - Simple on/off switching with toggle method
- **Universal compatibility** - Works across iOS, Android, and web (Chrome on mobile devices)
- **Modern package management** - Supports both Swift Package Manager (SPM) and CocoaPods (SPM-ready for Capacitor 9)
- **Zero dependencies** - Minimal footprint, no bloat

Perfect for QR scanner apps, emergency torch features, camera apps, and utility tools.

## Documentation

Read the full [Capacitor Flashlight plugin documentation](https://capgo.app/docs/plugins/flash/) on the Capgo docs, or start with the [Capacitor Flash getting started guide](https://capgo.app/docs/plugins/flash/getting-started/).

<a id="compatibility"></a>

## Capacitor version compatibility

| Plugin version | Capacitor compatibility | Maintained |
| -------------- | ----------------------- | ---------- |
| v9.\*.\* | v9.\*.\* | ✅ |
| v8.\*.\* | v8.\*.\* | On demand |
| v7.\*.\*       | v7.\*.\*                | On demand   |
| v6.\*.\*       | v6.\*.\*                | ❌          |
| v5.\*.\*       | v5.\*.\*                | ❌          |

> **Note:** The major version of this plugin follows the major version of Capacitor. Use the version that matches your Capacitor installation (e.g., plugin v9 for Capacitor 9). Only the latest major version is actively maintained.

Upgrading an existing app from v8? Read [Migrating from v8 to v9](#migrating-from-v8-to-v9) before you run the install command, because v9 needs Capacitor 9 installed in the same step.

<a id="install"></a>

## Install the Capacitor Flashlight plugin

You can use our AI-Assisted Setup to install the plugin. Add the Capgo skills to your AI tool using the following command:

```bash
npx skills add https://github.com/cap-go/capacitor-skills --skill capacitor-plugins
```

Then use the following prompt:

```text
Use the `capacitor-plugins` skill from `cap-go/capacitor-skills` to install the `@capgo/capacitor-flash` plugin in my project.
```

If you prefer Manual Setup, install the plugin by running the following commands and follow the platform-specific instructions below:

```bash
npm install @capgo/capacitor-flash
npx cap sync
```

<a id="ios"></a>

## iOS flashlight setup

Works out of the box

<a id="android"></a>

## Android flashlight setup

Works out of the box. No permissions are required since the `CameraManager.setTorchMode()` API (introduced in Android 6.0) does not require camera permission.

Optionally, you can declare the flash hardware feature in your `AndroidManifest.xml`:

```xml
<uses-feature android:name="android.hardware.camera.flash" android:required="false" />
```

<a id="web"></a>

## Web torch support

Works in Chrome and Chromium-based browsers on mobile devices. Uses the MediaDevices API with torch constraint. Call `isAvailable()` first to check if torch control is supported on the current browser/device.

## Migrating from v8 to v9

v9 of `@capgo/capacitor-flash` targets Capacitor 9. Update Capacitor and this plugin together, then sync the native projects:

```bash
npm install @capacitor/core@^9.0.0 @capacitor/cli@^9.0.0 @capacitor/ios@^9.0.0 @capacitor/android@^9.0.0 @capgo/capacitor-flash@^9.0.0
npx cap sync
```

Capacitor 9 needs Node.js 24+, iOS 16+ (Xcode 27) and Android minSdk 26 / compileSdk 37. Follow the official [Capacitor 9 update guide](https://capacitorjs.com/docs/updating/9-0) for the app side changes.

No plugin API was removed: the JavaScript API of v9 is the same as v8.

<!-- capgo-related-plugins:start -->
## Related Capgo Plugins

### Need more features? Full-suite Capgo plugins

This plugin is a focused, lightweight package. If you need a broader native feature set in one plugin:

- [`@capgo/camera-preview`](https://github.com/Cap-go/capacitor-camera-preview) ([docs](https://capgo.app/docs/plugins/camera-preview/)) — Need more than Device flashlight / torch on/off control? `@capgo/camera-preview` includes this plus Full live camera preview, photo & video recording, barcode scanning, and manual lens/exposure/zoom controls.

### Complementary Capgo plugins

- [`@capgo/capacitor-barcode-scanner`](https://github.com/Cap-go/capacitor-barcode-scanner) ([docs](https://capgo.app/docs/plugins/barcode-scanner/)) — `capacitor-barcode-scanner` includes torch toggle during scanning; use `capacitor-flash` for standalone flashlight control with iOS intensity adjustment.
<!-- capgo-related-plugins:end -->

<a id="api"></a>

## Capacitor Flashlight plugin API

<docgen-index>

* [`isAvailable()`](#isavailable)
* [`switchOn(...)`](#switchon)
* [`switchOff()`](#switchoff)
* [`isSwitchedOn()`](#isswitchedon)
* [`toggle()`](#toggle)
* [`getPluginVersion()`](#getpluginversion)

</docgen-index>

<docgen-api>
<!--Update the source file JSDoc comments and rerun docgen to update the docs below-->

Capacitor Flash Plugin for controlling device flashlight/torch.

### isAvailable()

```typescript
isAvailable() => Promise<{ value: boolean; }>
```

Checks if flashlight is available on the device.

**Returns:** <code>Promise&lt;{ value: boolean; }&gt;</code>

**Since:** 1.0.0

--------------------


### switchOn(...)

```typescript
switchOn(options: { intensity?: number; }) => Promise<void>
```

Turns the flashlight on.

| Param         | Type                                 | Description                                        |
| ------------- | ------------------------------------ | -------------------------------------------------- |
| **`options`** | <code>{ intensity?: number; }</code> | - Optional configuration including light intensity |

**Since:** 1.0.0

--------------------


### switchOff()

```typescript
switchOff() => Promise<void>
```

Turns the flashlight off.

**Since:** 1.0.0

--------------------


### isSwitchedOn()

```typescript
isSwitchedOn() => Promise<{ value: boolean; }>
```

Checks if the flashlight is currently turned on or off.

**Returns:** <code>Promise&lt;{ value: boolean; }&gt;</code>

**Since:** 1.0.0

--------------------


### toggle()

```typescript
toggle() => Promise<{ value: boolean; }>
```

Toggle the flashlight on or off.

**Returns:** <code>Promise&lt;{ value: boolean; }&gt;</code>

**Since:** 1.0.0

--------------------


### getPluginVersion()

```typescript
getPluginVersion() => Promise<{ version: string; }>
```

Get the native Capacitor plugin version.

**Returns:** <code>Promise&lt;{ version: string; }&gt;</code>

**Since:** 1.0.0

--------------------

</docgen-api>
