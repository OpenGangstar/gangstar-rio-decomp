/* _ZN8TombDoor10NewAndLoadERKN7Structs8TombDoorEb
 * TombDoor::NewAndLoad(Structs::TombDoor const&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7619
 * Address: 0x004f8ee0  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:TombDoor
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7619
 * Status: analysis listing
 */

004f8ee0 <_ZN8TombDoor10NewAndLoadERKN7Structs8TombDoorEb>:
  4f8ee0:	e92d4070 	push	{r4, r5, r6, lr}
  4f8ee4:	e1a05000 	mov	r5, r0
  4f8ee8:	e1a00001 	mov	r0, r1
  4f8eec:	ebffffce 	bl	4f8e2c <_ZN8TombDoor3NewEb>
  4f8ef0:	e1a01005 	mov	r1, r5
  4f8ef4:	e3a02000 	mov	r2, #0	; 0x0
  4f8ef8:	e1a04000 	mov	r4, r0
  4f8efc:	e5903000 	ldr	r3, [r0]
  4f8f00:	e1a0e00f 	mov	lr, pc
  4f8f04:	e593f108 	ldr	pc, [r3, #264]
  4f8f08:	e1a00004 	mov	r0, r4
  4f8f0c:	e5943000 	ldr	r3, [r4]
  4f8f10:	e1a0e00f 	mov	lr, pc
  4f8f14:	e593f03c 	ldr	pc, [r3, #60]
  4f8f18:	e1a00004 	mov	r0, r4
  4f8f1c:	e8bd8070 	pop	{r4, r5, r6, pc}
