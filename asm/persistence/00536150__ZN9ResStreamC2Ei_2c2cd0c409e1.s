/* _ZN9ResStreamC2Ei
 * ResStream::ResStream(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5226
 * Address: 0x00536150  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:ResStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5226
 * Status: analysis listing
 */

00536150 <_ZN9ResStreamC2Ei>:
  536150:	e92d4070 	push	{r4, r5, r6, lr}
  536154:	e59f4020 	ldr	r4, [pc, #32]	; 53617c <_ZN9ResStreamC2Ei+0x2c>
  536158:	e1a05000 	mov	r5, r0
  53615c:	ebfff093 	bl	5323b0 <_ZN12BufferStreamC2Ev>
  536160:	e59f3018 	ldr	r3, [pc, #24]	; 536180 <_ZN9ResStreamC2Ei+0x30>
  536164:	e08f4004 	add	r4, pc, r4
  536168:	e1a00005 	mov	r0, r5
  53616c:	e7943003 	ldr	r3, [r4, r3]
  536170:	e2833008 	add	r3, r3, #8	; 0x8
  536174:	e5853000 	str	r3, [r5]
  536178:	e8bd8070 	pop	{r4, r5, r6, pc}
  53617c:	0094f340 	.word	0x0094f340
  536180:	0000326c 	.word	0x0000326c
