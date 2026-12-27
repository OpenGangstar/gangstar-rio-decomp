/* _ZN9ResStreamC2Ev
 * ResStream::ResStream()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19367
 * Address: 0x005360e8  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:ResStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19367
 * Status: analysis listing
 */

005360e8 <_ZN9ResStreamC2Ev>:
  5360e8:	e92d4070 	push	{r4, r5, r6, lr}
  5360ec:	e59f4020 	ldr	r4, [pc, #32]	; 536114 <_ZN9ResStreamC2Ev+0x2c>
  5360f0:	e1a05000 	mov	r5, r0
  5360f4:	ebfff0ad 	bl	5323b0 <_ZN12BufferStreamC2Ev>
  5360f8:	e59f3018 	ldr	r3, [pc, #24]	; 536118 <_ZN9ResStreamC2Ev+0x30>
  5360fc:	e08f4004 	add	r4, pc, r4
  536100:	e1a00005 	mov	r0, r5
  536104:	e7943003 	ldr	r3, [r4, r3]
  536108:	e2833008 	add	r3, r3, #8	; 0x8
  53610c:	e5853000 	str	r3, [r5]
  536110:	e8bd8070 	pop	{r4, r5, r6, pc}
  536114:	0094f3a8 	.word	0x0094f3a8
  536118:	0000326c 	.word	0x0000326c
