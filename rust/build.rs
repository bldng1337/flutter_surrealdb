use std::fs;

fn main() {
    let cargo_lock = fs::read_to_string("Cargo.lock").expect("Unable to read Cargo.toml");
    let lock: cargo_lock::Lockfile = cargo_lock.parse().expect("Failed to parse Cargo.lock");
    let package = lock
        .packages
        .iter()
        .find(|p| {
            let name = p.name.as_str();

            name == "surrealdb-core"
                || name == "surrealdb-core-beta"
                || name == "surrealdb-core-alpha"
        })
        .expect("Failed to find surrealdb-core in Cargo.lock");

    let version = format!(
        "{}.{}.{}",
        package.version.major, package.version.minor, package.version.patch
    );

    println!("cargo:rustc-env=SURREALDB_VERSION={}", version);

    // Merges identical functions, as MSVC does by default, and compresses the
    // relocation tables, which needs Android 6 (API 23).
    if std::env::var("CARGO_CFG_TARGET_OS").as_deref() == Ok("android") {
        println!("cargo:rustc-cdylib-link-arg=-Wl,--icf=all");
        println!("cargo:rustc-cdylib-link-arg=-Wl,--pack-dyn-relocs=android");
    }
}
