use pinyin::ToPinyin;
use wasm_minimal_protocol::*;

initiate_protocol!();

/// Input: UTF-8 lines. Output: one sort key per line.
/// Han characters become toneless pinyin followed by a space,
/// every other character is lowercased as-is.
#[wasm_func]
pub fn pinyin_keys(input: &[u8]) -> Result<Vec<u8>, String> {
    let text = std::str::from_utf8(input)
        .map_err(|_| "xuan-pinyin: input is not valid UTF-8".to_string())?;
    let keys: Vec<String> = text.split('\n').map(line_key).collect();
    Ok(keys.join("\n").into_bytes())
}

fn line_key(line: &str) -> String {
    let mut key = String::new();
    for ch in line.chars() {
        match ch.to_pinyin() {
            Some(p) => {
                key.push_str(p.plain());
                key.push(' ');
            }
            None => key.extend(ch.to_lowercase()),
        }
    }
    key
}
