# Quorum for Windows

The Windows shortcut is **Quorum** starting with 0.8.1. The Zoom app and the 0.8.0 shortcut use the former name **ZoomCheck**.

## Beginner workflow

For a detailed Korean live-meeting checklist, see [`windows-live-test-ko.md`](windows-live-test-ko.md).

1. Install [`ZoomCheck-Setup-x64.exe`](https://github.com/ianlyoo/quorum/releases/latest)
2. Double-click the **Quorum** shortcut
3. Choose Business Server-to-Server OAuth or the Pro Zoom App bridge described in the [setup guide](../README.md), then open or join the Zoom meeting
4. Type the meeting ID in the dashboard
5. Choose the roster Excel file and click **명단 올리기**
6. Click **지금 참가자 불러오기**, then enable real-time synchronization
7. Check the **Review queue** for weak or unmatched names
8. Save aliases when needed
9. Click **Export** at the end of class
10. In Business mode, confirm a true empty snapshot manually; the Pro bridge confirms two consecutive empty snapshots automatically

## Does the user need .NET installed?

No, not when using the packaged self-contained Windows installer.

If you are running from source instead, install .NET 8 SDK first:

- https://dotnet.microsoft.com/en-us/download/dotnet/8.0

## What Quorum starts automatically

The installed backend starts the local web dashboard and opens the browser automatically.

The operator does not need to open a terminal or launch a second program.

## Troubleshooting

### Quorum says the local service could not start

- Close Quorum and open it again
- If the message stays, reinstall Quorum using the Windows installer

### The dashboard opens but attendance does not update

- Check that the meeting ID is correct
- Check that the roster file was loaded
- Check the OAuth status shown in the dashboard
- Verify that the meeting is live and belongs to the OAuth app account
- For 403 responses, verify Dashboard API access and the required scope
- For Pro mode, confirm the companion was opened by a host/co-host, the one-time pairing code has not expired, and the central relay is reachable
- Save the same relay root URL used by the companion in **Settings → Zoom App (Pro) pairing → My HTTPS relay URL**. Completely exit Quorum, restart it, then create a new code. Saved PC settings survive upgrades and take precedence over the earlier environment-variable workaround.
- Assign co-host before opening the Zoom App. If the app is closed or reloaded, create a new pairing code
- The Pro path does not request participant email, so review name-only matches carefully

### Zoom names look unfamiliar

- Use the Review queue
- Save aliases for nickname or device-name cases
