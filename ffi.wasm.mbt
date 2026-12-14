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
// The Wasm ABI passes the payload address, not the object header.
#borrow(bytes)
extern "wasm" fn prepare_input(bytes : FixedArray[Byte]) -> Int32 =
  #|(func (param i32) (result i32) (local.get 0))

///|
fn disk_write_impl(bytes : FixedArray[Byte], size : Int32) -> Int32 {
  let count = diskw_ffi(prepare_input(bytes), size)
  ignore(bytes)
  count
}

///|
fn disk_read_impl(bytes : FixedArray[Byte], size : Int32) -> Int32 {
  let count = diskr_ffi(prepare_input(bytes), size)
  ignore(bytes)
  count
}
