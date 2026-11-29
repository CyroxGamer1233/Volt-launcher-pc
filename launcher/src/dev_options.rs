//! Offline-account access for the Windows launcher.

use super::*;

impl Launcher {
    /// Clicks on the launcher's version still count as a harmless Settings shortcut.
    pub(super) fn version_clicked(&mut self) {
        if self.dev_options {
            return;
        }
        self.dev_clicks += 1;
        if self.dev_clicks >= 7 {
            self.dev_options = true;
            self.go(Page::Settings);
        }
    }

    /// The offline-account setting shown in Settings > Account.
    pub(super) fn dev_options_section(
        &self,
        index: usize,
        cx: &mut Context<Self>,
    ) -> Option<Div> {
        let t = self.theme;
        let enabled = self.settings.dev_offline;
        let toggle = switch("offline-accounts", enabled, &t).on_click(cx.listener(
            |this, _: &ClickEvent, _, cx| {
                this.settings.dev_offline = !this.settings.dev_offline;
                this.settings.save();
                cx.notify();
            },
        ));

        let detail = div()
            .flex()
            .flex_col()
            .gap(px(4.))
            .child(
                "Use a local offline player name without Microsoft sign-in. Single-player and                  offline-mode servers work; online-mode servers still require an authenticated                  Microsoft account. The launcher never downloads Minecraft files in offline mode:                  prepare the game from your own Minecraft installation.",
            );

        Some(index_row(
            index,
            "Allow offline accounts",
            Some(detail),
            Some(toggle.into_any_element()),
            &t,
        ))
    }
}
