// Rule fixture: an allocation outside initialization.
fn copy_name(name: &str) -> Vec<u8> {
    let copy = vec![1, 2, 3]; // ruleset:match
    let boxed = Box::new(7u8);
    let sized: Vec<u8> = Vec::with_capacity(64);
    let owned = name.to_owned();
    let from = Vec::from(name.as_bytes());
    let _ = (boxed, sized, owned, from);
    assert!(copy.len() == 3);
    copy
}
