// RUN: qoala-opt %s --lower-qoala-mir-to-lir | FileCheck %s

// CHECK: module
module {
  // CHECK-LABEL: netqasm.local_routine private @__qoala_convert_float_angle(f32) -> (i32, i32)

  // CHECK: netqasm.local_routine @[[WRAPPER0:.*]](%[[N_ARG:.+]]: i32, %[[E_ARG:.+]]: i32) -> i1
  // CHECK-NEXT: %[[REG0_0:.*]] = netqasm.qalloc : i32
  // CHECK-NEXT: netqasm.init %[[REG0_0]]
  // CHECK-NEXT: netqasm.rot_x %[[REG0_0]], %[[N_ARG]], %[[E_ARG]]
  // CHECK-NEXT: %[[REG0_1:.*]] = netqasm.measure %[[REG0_0]] : i1
  // CHECK-NEXT: netqasm.return %[[REG0_1]] : i1

  // CHECK: qoalahost.main_func @test_local_quantum_program()
  qmem.func @test_local_quantum_program() {
    // CHECK: qoalahost.blk_meta {block_id = "[[BLOCK_0:.*]]", deadlines = {}, dependencies = [], predecessors = [], prev_comm = "", prev_ent = ""}
    %0 = qmem.qalloc : i32
    qmem.init %0

    // Negative angles used to make the angle search loop forever (unsigned n wrapped around).
    // They are now normalized to [0, 2*pi): -0.5 -> 2*pi - 0.5 = 1885*pi/2^10, the reflection
    // of the discretization of +0.5 (163*pi/2^10).
    %cst = arith.constant -0.5 : f32

    // Compiled rotation values
    // CHECK: %[[C10:.+]] = arith.constant 10 : i32
    // CHECK: %[[C1885:.+]] = arith.constant 1885 : i32

    // CHECK: %[[REG_MAIN2:.*]] = qoalahost.call @[[WRAPPER0]](%[[C1885]], %[[C10]]) : (i32, i32) -> i1
    qmem.rot_x %0, %cst
    %1 = qmem.measure %0 : i1

    // CHECK: ^[[BLK_1:.*]]:
    // CHECK-NEXT: qoalahost.blk_meta {block_id = "[[BLOCK_1:.*]]", deadlines = {}, dependencies = [], predecessors = [], prev_comm = "", prev_ent = ""}
    // CHECK-NEXT: qoalahost.return
    qmem.return
  }
}