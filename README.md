# Molin AI iOS Example

A minimal iOS app that embeds the [Molin AI](https://molin.ai) chat widget in a WKWebView. Zero third-party dependencies — just SwiftUI + WebKit.

## Structure

```
MolinWidget/
  MolinWidgetApp.swift   — app entry point with a home screen and chat screen
  MolinChatView.swift    — WKWebView wrapper that loads widget.html
  widget.html            — loads the Molin AI chat widget from CDN
MolinWidget.xcodeproj/   — Xcode project (iOS 16+, iPhone only)
```

## Setup

1. Open `MolinWidget.xcodeproj` in Xcode
2. Replace `gt010n7t` in `widget.html` with your widget ID from the [Molin dashboard](https://molin.ai/app)
3. Run on a simulator or device

## How it works

The app loads a bundled HTML file in a WKWebView. The HTML loads the Molin widget script from CDN and renders `<molin-shop-ai-chat>` fullscreen.

### Close button

The `show-close` attribute on `<molin-shop-ai-chat>` renders a close button in the chat header. When tapped, the widget fires a `molin-shop-ai-chat:close-click` event. The HTML handles this by navigating to `molin://close`:

```js
document.addEventListener('molin-shop-ai-chat:close-click', () => {
  window.location.href = 'molin://close';
});
```

The native side intercepts `molin://` URLs via `WKNavigationDelegate` and navigates back to the home screen. This pattern works on any platform that can intercept URL navigations in a webview (iOS, Android, React Native, Flutter, etc).

## Customization

- **Widget ID** — change the `widget` attribute in `widget.html`
- **Dark mode** — uncomment the dark background color in `widget.html`
- **Close behavior** — modify the `onClose` callback in `MolinChatView.swift`

## Documentation

- [iOS integration guide](https://docs.molin.ai/home/mobile/ios-integration)
- [Android integration guide](https://docs.molin.ai/home/mobile/android-integration)

## License

MIT
