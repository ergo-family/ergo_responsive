## 1.0.0

- Initial release of `ergo_responsive`.
- Added `ErgoResponsive.init()` for configuring design frame size and text-scale clamping.
- Added collision-proof scaling extensions: `.ergoW`, `.ergoH`, `.ergoS`, `.ergoR`, `.ergoP`.
- Added layout shortcuts: `.ergoVGap` and `.ergoHGap` to replace verbose `SizedBox` widgets.
- Added `ErgoLayout` widget to automatically update screen size and swap layouts based on breakpoints (mobile, tablet, desktop).
- Added static breakpoint getters (`ErgoResponsive.isMobile`, `.isTablet`, `.isDesktop`, `.isPortrait`, `.isLandscape`) requiring no `BuildContext`.
- Added `ErgoResponsive.value()` for adaptive values based on the current breakpoint.
