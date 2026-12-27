/* _ZN9ResStreamC1Ei
 * ResStream::ResStream(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1263
 * Address: 0x00536184  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:ResStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1263
 * Status: analysis listing
 */

00536184 <_ZN9ResStreamC1Ei>:
  536184:	e92d4070 	push	{r4, r5, r6, lr}
  536188:	e59f4020 	ldr	r4, [pc, #32]	; 5361b0 <_ZN9ResStreamC1Ei+0x2c>
  53618c:	e1a05000 	mov	r5, r0
  536190:	ebfff086 	bl	5323b0 <_ZN12BufferStreamC2Ev>
  536194:	e59f3018 	ldr	r3, [pc, #24]	; 5361b4 <_ZN9ResStreamC1Ei+0x30>
  536198:	e08f4004 	add	r4, pc, r4
  53619c:	e1a00005 	mov	r0, r5
  5361a0:	e7943003 	ldr	r3, [r4, r3]
  5361a4:	e2833008 	add	r3, r3, #8	; 0x8
  5361a8:	e5853000 	str	r3, [r5]
  5361ac:	e8bd8070 	pop	{r4, r5, r6, pc}
  5361b0:	0094f30c 	.word	0x0094f30c
  5361b4:	0000326c 	.word	0x0000326c
