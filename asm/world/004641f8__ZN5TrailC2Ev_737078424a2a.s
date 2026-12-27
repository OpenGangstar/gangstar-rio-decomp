/* _ZN5TrailC2Ev
 * Trail::Trail()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2855
 * Address: 0x004641f8  Size: 0x98
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Trail; source candidate from embedded path
 * Source file candidate: Trail.cpp
 * Section: .text
 * Alias symbol indices: 2855
 * Status: analysis listing
 */

004641f8 <_ZN5TrailC2Ev>:
  4641f8:	e59f3088 	ldr	r3, [pc, #136]	; 464288 <_ZN5TrailC2Ev+0x90>
  4641fc:	e3001000 	movw	r1, #0	; 0x0
  464200:	e59f2084 	ldr	r2, [pc, #132]	; 46428c <_ZN5TrailC2Ev+0x94>
  464204:	eddf7a1e 	flds	s15, [pc, #120]
  464208:	e08f3003 	add	r3, pc, r3
  46420c:	e34411c8 	movt	r1, #16840	; 0x41c8
  464210:	e92d4070 	push	{r4, r5, r6, lr}
  464214:	edc07a0e 	fsts	s15, [r0, #56]
  464218:	e7932002 	ldr	r2, [r3, r2]
  46421c:	edc07a0c 	fsts	s15, [r0, #48]
  464220:	e1a04000 	mov	r4, r0
  464224:	e3a05000 	mov	r5, #0	; 0x0
  464228:	edc07a0d 	fsts	s15, [r0, #52]
  46422c:	e5805048 	str	r5, [r0, #72]
  464230:	e580504c 	str	r5, [r0, #76]
  464234:	e2822008 	add	r2, r2, #8	; 0x8
  464238:	e5805050 	str	r5, [r0, #80]
  46423c:	e5802000 	str	r2, [r0]
  464240:	e3a02f96 	mov	r2, #600	; 0x258
  464244:	e5805054 	str	r5, [r0, #84]
  464248:	e5802004 	str	r2, [r0, #4]
  46424c:	eb0000b9 	bl	464538 <_ZN5Trail15SetSegmentWidthEf>
  464250:	e3e03000 	mvn	r3, #0	; 0x0
  464254:	e5c45044 	strb	r5, [r4, #68]
  464258:	e1a00004 	mov	r0, r4
  46425c:	e5845010 	str	r5, [r4, #16]
  464260:	e5845014 	str	r5, [r4, #20]
  464264:	e5843040 	str	r3, [r4, #64]
  464268:	e5845018 	str	r5, [r4, #24]
  46426c:	e584501c 	str	r5, [r4, #28]
  464270:	e5845020 	str	r5, [r4, #32]
  464274:	e5845024 	str	r5, [r4, #36]
  464278:	e5845028 	str	r5, [r4, #40]
  46427c:	e584502c 	str	r5, [r4, #44]
  464280:	e8bd8070 	pop	{r4, r5, r6, pc}
  464284:	00000000 	.word	0x00000000
  464288:	00a2129c 	.word	0x00a2129c
  46428c:	00001ed8 	.word	0x00001ed8
