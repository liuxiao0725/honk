# Hope UI

Hope is an independent, mobile-first dashboard for Honk. It does not change Honk's routing, DNS, node-selection defaults or datapath configuration.

## Current functionality

- Runtime lifecycle, active generation, visible traffic rates and connection counts.
- Strategy-group list and full group detail.
- Direct group-member selection using the Native API's `PUT /api/v1/groups/{groupId}/selection` contract.
- Clear runtime pins on automatic groups using the documented `DELETE` endpoint.
- Node catalogue with cursor pagination.
- Recent TCP/UDP connections with full-detail source, destination and outbound fields.
- Native API address and bearer-token settings. The token is kept in browser session storage, not local storage.

## Install on OpenWrt

1. Download the `hope-ui-preview` artifact from the successful [GitHub Actions run](https://github.com/liuxiao0725/honk/actions/runs/49084784996), or use the latest run on this branch.
2. Extract the archive on the router. Enter the extracted directory and run:

   ```sh
   sh ./install.sh
   ```

   The installer copies `index.html` and `app.js` to `/usr/share/hope-ui`. It does not modify Honk configuration or restart the service.

3. Enable Honk's Native API in the existing `.dae` configuration. Example for a router whose LAN address is `192.168.2.1`:

   ```dae
   experimental {
       native_api {
           enabled: true
           listen: '192.168.2.1:9527'
           secret: 'replace-with-a-random-token-at-least-16-bytes'
           allow_anonymous_loopback: false
           ui: '/usr/share/hope-ui'
       }
   }
   ```

   Merge this into the existing `experimental` block; do not create a duplicate block. The installed Honk binary must include the `native-api` feature. Restart Honk after changing startup-owned Native API settings.

4. From a device on the trusted LAN, open `http://192.168.2.1:9527/ui/`. Enter the API address `http://192.168.2.1:9527` and the same token in Hope's connection dialog.

The example assumes the router LAN address is `192.168.2.1`. Use the actual trusted LAN address if it differs. The built-in listener is plain HTTP: do not expose it to the public internet or use it on an untrusted network. A trusted TLS reverse proxy is required for protected remote access. Honk also enforces Host and Origin checks; when serving Hope from the same Native API origin, the matching origin is allowed automatically.

## Build / preview

The GitHub Actions workflow validates the frontend JavaScript and packages this directory as a preview archive. This is a static frontend bundle, not an ARM64 Honk executable or an OpenWrt package.

## Current limitations

- Authentication currently supports the static Native API bearer-token flow; password-login/session setup is not implemented.
- Subscription management, DNS tools, configuration editing and reload controls are not implemented yet.
- Runtime state and observations are read-only except for explicit group-selection and automatic-pin clearing actions.
- Native API availability depends on the Honk build's `native-api` feature and its runtime configuration.
