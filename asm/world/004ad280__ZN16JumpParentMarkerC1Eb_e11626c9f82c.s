/* _ZN16JumpParentMarkerC1Eb
 * JumpParentMarker::JumpParentMarker(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3640
 * Address: 0x004ad280  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:JumpParentMarker
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3640
 * Status: analysis listing
 */

004ad280 <_ZN16JumpParentMarkerC1Eb>:
  4ad280:	e92d4070 	push	{r4, r5, r6, lr}
  4ad284:	e59f5058 	ldr	r5, [pc, #88]	; 4ad2e4 <_ZN16JumpParentMarkerC1Eb+0x64>
  4ad288:	e1a04000 	mov	r4, r0
  4ad28c:	ebfffbae 	bl	4ac14c <_ZN12ParentMarkerC2Eb>
  4ad290:	e59f3050 	ldr	r3, [pc, #80]	; 4ad2e8 <_ZN16JumpParentMarkerC1Eb+0x68>
  4ad294:	e08f5005 	add	r5, pc, r5
  4ad298:	eddf7a0f 	flds	s15, [pc, #60]
  4ad29c:	e1a00004 	mov	r0, r4
  4ad2a0:	edc47a29 	fsts	s15, [r4, #164]
  4ad2a4:	edc47a27 	fsts	s15, [r4, #156]
  4ad2a8:	e7953003 	ldr	r3, [r5, r3]
  4ad2ac:	edc47a28 	fsts	s15, [r4, #160]
  4ad2b0:	eddf7a0a 	flds	s15, [pc, #40]
  4ad2b4:	edc47a2c 	fsts	s15, [r4, #176]
  4ad2b8:	e2832f47 	add	r2, r3, #284	; 0x11c
  4ad2bc:	edc47a2a 	fsts	s15, [r4, #168]
  4ad2c0:	e2833008 	add	r3, r3, #8	; 0x8
  4ad2c4:	e5842004 	str	r2, [r4, #4]
  4ad2c8:	e5843000 	str	r3, [r4]
  4ad2cc:	edc47a2b 	fsts	s15, [r4, #172]
  4ad2d0:	e3e03000 	mvn	r3, #0	; 0x0
  4ad2d4:	e58430b4 	str	r3, [r4, #180]
  4ad2d8:	e8bd8070 	pop	{r4, r5, r6, pc}
  4ad2dc:	7f7fffff 	.word	0x7f7fffff
  4ad2e0:	ff7fffff 	.word	0xff7fffff
  4ad2e4:	009d8210 	.word	0x009d8210
  4ad2e8:	00003b68 	.word	0x00003b68
