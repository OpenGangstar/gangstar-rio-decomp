/* _ZN6Parrot10NewAndLoadERKN7Structs6ParrotEb
 * Parrot::NewAndLoad(Structs::Parrot const&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32033
 * Address: 0x004f9180  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Parrot
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32033
 * Status: analysis listing
 */

004f9180 <_ZN6Parrot10NewAndLoadERKN7Structs6ParrotEb>:
  4f9180:	e92d4070 	push	{r4, r5, r6, lr}
  4f9184:	e1a05000 	mov	r5, r0
  4f9188:	e1a00001 	mov	r0, r1
  4f918c:	ebffffce 	bl	4f90cc <_ZN6Parrot3NewEb>
  4f9190:	e1a01005 	mov	r1, r5
  4f9194:	e3a02000 	mov	r2, #0	; 0x0
  4f9198:	e1a04000 	mov	r4, r0
  4f919c:	e5903000 	ldr	r3, [r0]
  4f91a0:	e1a0e00f 	mov	lr, pc
  4f91a4:	e593f108 	ldr	pc, [r3, #264]
  4f91a8:	e1a00004 	mov	r0, r4
  4f91ac:	e5943000 	ldr	r3, [r4]
  4f91b0:	e1a0e00f 	mov	lr, pc
  4f91b4:	e593f03c 	ldr	pc, [r3, #60]
  4f91b8:	e1a00004 	mov	r0, r4
  4f91bc:	e8bd8070 	pop	{r4, r5, r6, pc}
