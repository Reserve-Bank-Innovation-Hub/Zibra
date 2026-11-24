fn f<'a>(x: &'a str) -> char { 'outer: loop { break 'outer; } 'x' }
