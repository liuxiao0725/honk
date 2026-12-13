# Hope UI

Hope is an independent, mobile-first dashboard for Honk. It is developed on the `hope-ui` branch and does not change Honk's routing, DNS, node-selection defaults or datapath configuration.

## Current functionality

- Runtime lifecycle, active generation, visible traffic rates and connection counts.
- Strategy-group list and full group detail.
- Direct group-member selection using the Native API's `PUT /api/v1/groups/{groupId}/selection` contract. It distinguishes selector groups from automatic groups that support runtime overrides.
- Clear runtime pins on automatic groups using the documented `DELETE` endpoint.
- Node catalogue with cursor pagination.
- Recent TCP/UDP connections with full-detail source, destination and outbound fields.
- Native API address and bearer-token settings. The token is kept in browser session storage, not local storage.

The interface reads the API's documented response fields rather than guessing that all endpoints return the same array shape.

## Use as a local Native API dashboard

1. Copy the contents of this directory to a local directory on the router, for example `/usr/share/hope-ui`.
2. Enable the Honk Native API in the startup configuration. Example:

```dae
experimental {
    native_api {
        enabled: true
        listen: '127.0.0.1:9527'
        secret: 'replace-with-a-long-random-token'
        allow_anonymous_loopback: false
        ui: '/usr/share/hope-ui'
    }
}
```

3. For access from another LAN device, bind the listener to an appropriate trusted LAN address and configure the API's host/origin allow-lists as required by Honk. Do not expose the management API to the public internet.
4. Open the Native API dashboard path `/ui/` on the router and enter the matching API address and bearer token in Hope's connection dialog.

The example binds to loopback for safety; it is not remotely reachable until the administrator deliberately configures a trusted LAN listener.

## Build / preview

The GitHub Actions workflow `.github/workflows/hope-ui.yml` validates the frontend JavaScript and packages this directory as the `hope-ui-preview` artifact. It is a frontend preview package, not an ARM64 Honk executable or an installable OpenWrt package.

## Current limitations

- Authentication currently supports the static Native API bearer-token flow in the UI. Password-login/session setup is not implemented yet.
- Subscription management, DNS tools, configuration editing and reload controls are not implemented yet.
- Runtime state and observations are read-only except for the explicit group-selection and automatic-pin clearing actions.
- Native API availability depends on the Honk build's `native-api` feature and its runtime configuration.
