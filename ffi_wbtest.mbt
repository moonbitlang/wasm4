///|
#cfg(target="wasm-gc")
test "a short disk read preserves the unread tail" {
  let bytes : FixedArray[Byte] = [0xab, 0xcd, 0xef]
  store_byte(address_HEAP, 0x42)
  store_byte(address_HEAP + 1, 0)
  copy_from_memory(bytes, 1)
  assert_eq(bytes[0], 0x42)
  assert_eq(bytes[1], 0xcd)
  assert_eq(bytes[2], 0xef)
}

///|
#cfg(target="wasm-gc")
test "a partial write only stages the requested prefix" {
  store_byte(address_HEAP + 1, 0)
  let ptr = prepare_input([0xab, 0xcd], size=1)
  assert_eq(load_byte(ptr), 0xab)
  assert_eq(load_byte(ptr + 1), 0)
}
