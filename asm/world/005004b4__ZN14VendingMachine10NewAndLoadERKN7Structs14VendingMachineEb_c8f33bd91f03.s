/* _ZN14VendingMachine10NewAndLoadERKN7Structs14VendingMachineEb
 * VendingMachine::NewAndLoad(Structs::VendingMachine const&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18114
 * Address: 0x005004b4  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:VendingMachine
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18114
 * Status: analysis listing
 */

005004b4 <_ZN14VendingMachine10NewAndLoadERKN7Structs14VendingMachineEb>:
  5004b4:	e92d4070 	push	{r4, r5, r6, lr}
  5004b8:	e1a05000 	mov	r5, r0
  5004bc:	e1a00001 	mov	r0, r1
  5004c0:	ebffffce 	bl	500400 <_ZN14VendingMachine3NewEb>
  5004c4:	e1a01005 	mov	r1, r5
  5004c8:	e3a02000 	mov	r2, #0	; 0x0
  5004cc:	e1a04000 	mov	r4, r0
  5004d0:	e5903000 	ldr	r3, [r0]
  5004d4:	e1a0e00f 	mov	lr, pc
  5004d8:	e593f108 	ldr	pc, [r3, #264]
  5004dc:	e1a00004 	mov	r0, r4
  5004e0:	e5943000 	ldr	r3, [r4]
  5004e4:	e1a0e00f 	mov	lr, pc
  5004e8:	e593f03c 	ldr	pc, [r3, #60]
  5004ec:	e1a00004 	mov	r0, r4
  5004f0:	e8bd8070 	pop	{r4, r5, r6, pc}
