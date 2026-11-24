// SPDX-License-Identifier: Apache-2.0
use zed_extension_api::{self as zed, settings::LspSettings, LanguageServerId, Result};

struct Zibra;

impl zed::Extension for Zibra {
    fn new() -> Self {
        Self
    }

    fn language_server_command(
        &mut self,
        language_server_id: &LanguageServerId,
        worktree: &zed::Worktree,
    ) -> Result<zed::Command> {
        let settings = LspSettings::for_worktree(language_server_id.as_ref(), worktree)?;
        let binary = settings.binary;
        let command = binary
            .as_ref()
            .and_then(|value| value.path.clone())
            .or_else(|| worktree.which("zibra-lsp"))
            .ok_or("Install zibra-lsp and zibra together, or set lsp.zibra.binary.path")?;
        let args = binary
            .and_then(|value| value.arguments)
            .unwrap_or_else(|| vec!["--stdio".into()]);
        Ok(zed::Command {
            command,
            args,
            env: worktree.shell_env(),
        })
    }

    fn language_server_initialization_options(
        &mut self,
        language_server_id: &LanguageServerId,
        worktree: &zed::Worktree,
    ) -> Result<Option<zed::serde_json::Value>> {
        let settings = LspSettings::for_worktree(language_server_id.as_ref(), worktree)?;
        Ok(settings.initialization_options)
    }
}

zed::register_extension!(Zibra);
