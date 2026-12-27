/* _ZN5Jesus10NewAndLoadERKN7Structs5JesusEb
 * Jesus::NewAndLoad(Structs::Jesus const&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 811
 * Address: 0x004f8840  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Jesus
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 811
 * Status: analysis listing
 */

004f8840 <_ZN5Jesus10NewAndLoadERKN7Structs5JesusEb>:
  4f8840:	e92d4070 	push	{r4, r5, r6, lr}
  4f8844:	e1a05000 	mov	r5, r0
  4f8848:	e1a00001 	mov	r0, r1
  4f884c:	ebffffce 	bl	4f878c <_ZN5Jesus3NewEb>
  4f8850:	e1a01005 	mov	r1, r5
  4f8854:	e3a02000 	mov	r2, #0	; 0x0
  4f8858:	e1a04000 	mov	r4, r0
  4f885c:	e5903000 	ldr	r3, [r0]
  4f8860:	e1a0e00f 	mov	lr, pc
  4f8864:	e593f108 	ldr	pc, [r3, #264]
  4f8868:	e1a00004 	mov	r0, r4
  4f886c:	e5943000 	ldr	r3, [r4]
  4f8870:	e1a0e00f 	mov	lr, pc
  4f8874:	e593f03c 	ldr	pc, [r3, #60]
  4f8878:	e1a00004 	mov	r0, r4
  4f887c:	e8bd8070 	pop	{r4, r5, r6, pc}
