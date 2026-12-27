/* _ZN5TrailC1Ev
 * Trail::Trail()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10597
 * Address: 0x00464290  Size: 0x98
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Trail; source candidate from embedded path
 * Source file candidate: Trail.cpp
 * Section: .text
 * Alias symbol indices: 10597
 * Status: analysis listing
 */

00464290 <_ZN5TrailC1Ev>:
  464290:	e59f3088 	ldr	r3, [pc, #136]	; 464320 <_ZN5TrailC1Ev+0x90>
  464294:	e3001000 	movw	r1, #0	; 0x0
  464298:	e59f2084 	ldr	r2, [pc, #132]	; 464324 <_ZN5TrailC1Ev+0x94>
  46429c:	eddf7a1e 	flds	s15, [pc, #120]
  4642a0:	e08f3003 	add	r3, pc, r3
  4642a4:	e34411c8 	movt	r1, #16840	; 0x41c8
  4642a8:	e92d4070 	push	{r4, r5, r6, lr}
  4642ac:	edc07a0e 	fsts	s15, [r0, #56]
  4642b0:	e7932002 	ldr	r2, [r3, r2]
  4642b4:	edc07a0c 	fsts	s15, [r0, #48]
  4642b8:	e1a04000 	mov	r4, r0
  4642bc:	e3a05000 	mov	r5, #0	; 0x0
  4642c0:	edc07a0d 	fsts	s15, [r0, #52]
  4642c4:	e5805048 	str	r5, [r0, #72]
  4642c8:	e580504c 	str	r5, [r0, #76]
  4642cc:	e2822008 	add	r2, r2, #8	; 0x8
  4642d0:	e5805050 	str	r5, [r0, #80]
  4642d4:	e5802000 	str	r2, [r0]
  4642d8:	e3a02f96 	mov	r2, #600	; 0x258
  4642dc:	e5805054 	str	r5, [r0, #84]
  4642e0:	e5802004 	str	r2, [r0, #4]
  4642e4:	eb000093 	bl	464538 <_ZN5Trail15SetSegmentWidthEf>
  4642e8:	e3e03000 	mvn	r3, #0	; 0x0
  4642ec:	e5c45044 	strb	r5, [r4, #68]
  4642f0:	e1a00004 	mov	r0, r4
  4642f4:	e5845010 	str	r5, [r4, #16]
  4642f8:	e5845014 	str	r5, [r4, #20]
  4642fc:	e5843040 	str	r3, [r4, #64]
  464300:	e5845018 	str	r5, [r4, #24]
  464304:	e584501c 	str	r5, [r4, #28]
  464308:	e5845020 	str	r5, [r4, #32]
  46430c:	e5845024 	str	r5, [r4, #36]
  464310:	e5845028 	str	r5, [r4, #40]
  464314:	e584502c 	str	r5, [r4, #44]
  464318:	e8bd8070 	pop	{r4, r5, r6, pc}
  46431c:	00000000 	.word	0x00000000
  464320:	00a21204 	.word	0x00a21204
  464324:	00001ed8 	.word	0x00001ed8
