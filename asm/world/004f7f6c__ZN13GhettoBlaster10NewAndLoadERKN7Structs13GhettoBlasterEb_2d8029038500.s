/* _ZN13GhettoBlaster10NewAndLoadERKN7Structs13GhettoBlasterEb
 * GhettoBlaster::NewAndLoad(Structs::GhettoBlaster const&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23455
 * Address: 0x004f7f6c  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GhettoBlaster
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23455
 * Status: analysis listing
 */

004f7f6c <_ZN13GhettoBlaster10NewAndLoadERKN7Structs13GhettoBlasterEb>:
  4f7f6c:	e92d4070 	push	{r4, r5, r6, lr}
  4f7f70:	e1a05000 	mov	r5, r0
  4f7f74:	e1a00001 	mov	r0, r1
  4f7f78:	ebffffce 	bl	4f7eb8 <_ZN13GhettoBlaster3NewEb>
  4f7f7c:	e1a01005 	mov	r1, r5
  4f7f80:	e3a02000 	mov	r2, #0	; 0x0
  4f7f84:	e1a04000 	mov	r4, r0
  4f7f88:	e5903000 	ldr	r3, [r0]
  4f7f8c:	e1a0e00f 	mov	lr, pc
  4f7f90:	e593f108 	ldr	pc, [r3, #264]
  4f7f94:	e1a00004 	mov	r0, r4
  4f7f98:	e5943000 	ldr	r3, [r4]
  4f7f9c:	e1a0e00f 	mov	lr, pc
  4f7fa0:	e593f03c 	ldr	pc, [r3, #60]
  4f7fa4:	e1a00004 	mov	r0, r4
  4f7fa8:	e8bd8070 	pop	{r4, r5, r6, pc}
