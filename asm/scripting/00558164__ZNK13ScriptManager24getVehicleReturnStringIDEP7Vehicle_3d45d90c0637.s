/* _ZNK13ScriptManager24getVehicleReturnStringIDEP7Vehicle
 * ScriptManager::getVehicleReturnStringID(Vehicle*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5864
 * Address: 0x00558164  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 5864
 * Status: analysis listing
 */

00558164 <_ZNK13ScriptManager24getVehicleReturnStringIDEP7Vehicle>:
  558164:	e5913050 	ldr	r3, [r1, #80]
  558168:	e59f104c 	ldr	r1, [pc, #76]	; 5581bc <_ZNK13ScriptManager24getVehicleReturnStringIDEP7Vehicle+0x58>
  55816c:	e79f1001 	ldr	r1, [pc, r1]
  558170:	e1a02303 	lsl	r2, r3, #6
  558174:	e5911010 	ldr	r1, [r1, #16]
  558178:	e0422183 	sub	r2, r2, r3, lsl #3
  55817c:	e0812002 	add	r2, r1, r2
  558180:	e5922010 	ldr	r2, [r2, #16]
  558184:	e3520006 	cmp	r2, #6	; 0x6
  558188:	030300e9 	movweq	r0, #12521	; 0x30e9
  55818c:	012fff1e 	bxeq	lr
  558190:	e3520005 	cmp	r2, #5	; 0x5
  558194:	0a000006 	beq	5581b4 <_ZNK13ScriptManager24getVehicleReturnStringIDEP7Vehicle+0x50>
  558198:	e3530005 	cmp	r3, #5	; 0x5
  55819c:	0a000004 	beq	5581b4 <_ZNK13ScriptManager24getVehicleReturnStringIDEP7Vehicle+0x50>
  5581a0:	e30330e8 	movw	r3, #12520	; 0x30e8
  5581a4:	e3520007 	cmp	r2, #7	; 0x7
  5581a8:	e30300ea 	movw	r0, #12522	; 0x30ea
  5581ac:	11a00003 	movne	r0, r3
  5581b0:	e12fff1e 	bx	lr
  5581b4:	e30300eb 	movw	r0, #12523	; 0x30eb
  5581b8:	e12fff1e 	bx	lr
  5581bc:	00930938 	.word	0x00930938
