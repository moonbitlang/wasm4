//  Copyright 2024 International Digital Economy Academy
// 
//  Licensed under the Apache License, Version 2.0 (the "License");
//  you may not use this file except in compliance with the License.
//  You may obtain a copy of the License at
// 
//      http://www.apache.org/licenses/LICENSE-2.0
// 
//  Unless required by applicable law or agreed to in writing, software
//  distributed under the License is distributed on an "AS IS" BASIS,
//  WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
//  See the License for the specific language governing permissions and
//  limitations under the License.

///|
fn get_addr(bytes : FixedArray[Byte]) -> Int32 {
  copy_to_memory(bytes, bytes.length())
}

///|
fn copy_to_memory(bytes : FixedArray[Byte], size : Int32) -> Int32 {
  for i in 0..<size {
    store_byte(address_HEAP + i, bytes[i])
  }
  address_HEAP
}

///|
let address_HEAP = 0x19a0

///|
fn disk_write_impl(bytes : FixedArray[Byte], size : Int32) -> Int32 {
  diskw_ffi(copy_to_memory(bytes, size), size)
}

///|
fn disk_read_impl(bytes : FixedArray[Byte], size : Int32) -> Int32 {
  let count = diskr_ffi(address_HEAP, size)
  copy_from_memory(bytes, count)
  count
}

///|
// GC arrays live outside linear memory. Leave the unread tail untouched.
fn copy_from_memory(bytes : FixedArray[Byte], count : Int32) -> Unit {
  for i in 0..<count {
    bytes[i] = load_byte(address_HEAP + i)
  }
}
