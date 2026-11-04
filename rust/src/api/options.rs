use anyhow::{anyhow, Error, Result};
use serde::Deserialize;
use std::collections::HashSet;
use surrealdb_rpc::capabilities;

#[derive(Deserialize, Clone, PartialEq)]
pub struct Options {
    /// Query timeout in milliseconds.
    pub query_timeout: Option<u32>,
    /// Transaction timeout in milliseconds.
    pub transaction_timeout: Option<u32>,
    pub capabilities: Option<CapabilitiesConfig>,
    /// Opts in to SurrealDB 4.0's experimental in-place upgrade of a
    /// SurrealKV datastore written by a 3.x release. Without this a 3.x
    /// datastore is refused with an upgrade-required error; with it the first
    /// 4.0 open converts the files one-way (a 3.x release cannot open them
    /// afterwards), so consumers should export/back up first.
    pub experimental_upgrade_from_3x: Option<bool>,
}

#[derive(Deserialize, Clone, PartialEq)]
#[serde(untagged)]
pub enum CapabilitiesConfig {
    Bool(bool),
    Capabilities {
        scripting: Option<bool>,
        guest_access: Option<bool>,
        live_query_notifications: Option<bool>,
        functions: Option<Targets>,
        network_targets: Option<Targets>,
    },
}

#[derive(Deserialize, Clone, PartialEq)]
#[serde(untagged)]
pub enum Targets {
    Bool(bool),
    Array(HashSet<String>),
    Config {
        allow: Option<TargetsConfig>,
        deny: Option<TargetsConfig>,
    },
}

#[derive(Deserialize, Clone, PartialEq)]
#[serde(untagged)]
pub enum TargetsConfig {
    Bool(bool),
    Array(HashSet<String>),
}

macro_rules! process_targets {
    ($set:ident) => {{
        let mut targets = HashSet::with_capacity($set.len());
        for target in $set {
            targets.insert(
                target
                    .parse()
                    .map_err(|_| anyhow!("invalid target name: '{target}'"))?,
            );
        }
        capabilities::Targets::Some(targets)
    }};
}

impl TryFrom<CapabilitiesConfig> for capabilities::Capabilities {
    type Error = Error;

    fn try_from(config: CapabilitiesConfig) -> Result<Self, Self::Error> {
        match config {
            CapabilitiesConfig::Bool(true) => Ok(Self::all()),
            CapabilitiesConfig::Bool(false) => {
                Ok(Self::default().with_functions(capabilities::Targets::None))
            }
            CapabilitiesConfig::Capabilities {
                scripting,
                guest_access,
                live_query_notifications,
                functions,
                network_targets,
            } => {
                let mut capabilities = Self::default();

                if let Some(scripting) = scripting {
                    capabilities = capabilities.with_scripting(scripting);
                }

                if let Some(guest_access) = guest_access {
                    capabilities = capabilities.with_guest_access(guest_access);
                }

                if let Some(live_query_notifications) = live_query_notifications {
                    capabilities =
                        capabilities.with_live_query_notifications(live_query_notifications);
                }

                if let Some(functions) = functions {
                    match functions {
                        Targets::Bool(functions) => match functions {
                            true => {
                                capabilities =
                                    capabilities.with_functions(capabilities::Targets::All);
                            }
                            false => {
                                capabilities =
                                    capabilities.with_functions(capabilities::Targets::None);
                            }
                        },
                        Targets::Array(set) => {
                            capabilities = capabilities.with_functions(process_targets!(set));
                        }
                        Targets::Config { allow, deny } => {
                            if let Some(config) = allow {
                                match config {
                                    TargetsConfig::Bool(functions) => match functions {
                                        true => {
                                            capabilities = capabilities
                                                .with_functions(capabilities::Targets::All);
                                        }
                                        false => {
                                            capabilities = capabilities
                                                .with_functions(capabilities::Targets::None);
                                        }
                                    },
                                    TargetsConfig::Array(set) => {
                                        capabilities =
                                            capabilities.with_functions(process_targets!(set));
                                    }
                                }
                            }

                            if let Some(config) = deny {
                                match config {
                                    TargetsConfig::Bool(functions) => match functions {
                                        true => {
                                            capabilities = capabilities
                                                .without_functions(capabilities::Targets::All);
                                        }
                                        false => {
                                            capabilities = capabilities
                                                .without_functions(capabilities::Targets::None);
                                        }
                                    },
                                    TargetsConfig::Array(set) => {
                                        capabilities =
                                            capabilities.without_functions(process_targets!(set));
                                    }
                                }
                            }
                        }
                    }
                }

                if let Some(network_targets) = network_targets {
                    match network_targets {
                        Targets::Bool(network_targets) => match network_targets {
                            true => {
                                capabilities =
                                    capabilities.with_network_targets(capabilities::Targets::All);
                            }
                            false => {
                                capabilities =
                                    capabilities.with_network_targets(capabilities::Targets::None);
                            }
                        },
                        Targets::Array(set) => {
                            capabilities = capabilities.with_network_targets(process_targets!(set));
                        }
                        Targets::Config { allow, deny } => {
                            if let Some(config) = allow {
                                match config {
                                    TargetsConfig::Bool(network_targets) => match network_targets {
                                        true => {
                                            capabilities = capabilities
                                                .with_network_targets(capabilities::Targets::All);
                                        }
                                        false => {
                                            capabilities = capabilities
                                                .with_network_targets(capabilities::Targets::None);
                                        }
                                    },
                                    TargetsConfig::Array(set) => {
                                        capabilities = capabilities
                                            .with_network_targets(process_targets!(set));
                                    }
                                }
                            }

                            if let Some(config) = deny {
                                match config {
                                    TargetsConfig::Bool(network_targets) => match network_targets {
                                        true => {
                                            capabilities = capabilities.without_network_targets(
                                                capabilities::Targets::All,
                                            );
                                        }
                                        false => {
                                            capabilities = capabilities.without_network_targets(
                                                capabilities::Targets::None,
                                            );
                                        }
                                    },
                                    TargetsConfig::Array(set) => {
                                        capabilities = capabilities
                                            .without_network_targets(process_targets!(set));
                                    }
                                }
                            }
                        }
                    }
                }

                Ok(capabilities)
            }
        }
    }
}
