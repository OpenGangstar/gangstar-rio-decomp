/* _ZN12ParentMarker7ReleaseEv
 * ParentMarker::Release()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8948
 * Address: 0x004ac1fc  Size: 0x8c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:ParentMarker; source candidate from embedded path
 * Source file candidate: ParentMarker.cpp
 * Section: .text
 * Alias symbol indices: 8948
 * Status: analysis listing
 */

004ac1fc <_ZN12ParentMarker7ReleaseEv>:
  4ac1fc:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4ac200:	e1a08000 	mov	r8, r0
  4ac204:	e5900094 	ldr	r0, [r0, #148]
  4ac208:	e3500000 	cmp	r0, #0	; 0x0
  4ac20c:	0a000000 	beq	4ac214 <_ZN12ParentMarker7ReleaseEv+0x18>
  4ac210:	ebfb8115 	bl	38c66c <_ZdaPv>
  4ac214:	e598a088 	ldr	sl, [r8, #136]
  4ac218:	e3a03000 	mov	r3, #0	; 0x0
  4ac21c:	e598608c 	ldr	r6, [r8, #140]
  4ac220:	e5883094 	str	r3, [r8, #148]
  4ac224:	e15a0006 	cmp	sl, r6
  4ac228:	0a000008 	beq	4ac250 <_ZN12ParentMarker7ReleaseEv+0x54>
  4ac22c:	e59f3050 	ldr	r3, [pc, #80]	; 4ac284 <_ZN12ParentMarker7ReleaseEv+0x88>
  4ac230:	e1a0400a 	mov	r4, sl
  4ac234:	e79f7003 	ldr	r7, [pc, r3]
  4ac238:	e4945004 	ldr	r5, [r4], #4
  4ac23c:	e245500c 	sub	r5, r5, #12	; 0xc
  4ac240:	e1570005 	cmp	r7, r5
  4ac244:	1a000005 	bne	4ac260 <_ZN12ParentMarker7ReleaseEv+0x64>
  4ac248:	e1560004 	cmp	r6, r4
  4ac24c:	1afffff9 	bne	4ac238 <_ZN12ParentMarker7ReleaseEv+0x3c>
  4ac250:	e588a08c 	str	sl, [r8, #140]
  4ac254:	e1a00008 	mov	r0, r8
  4ac258:	e8bd47f0 	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
  4ac25c:	eafc7a29 	b	3cab08 <_ZN11LevelObject7ReleaseEv>
  4ac260:	e3e01000 	mvn	r1, #0	; 0x0
  4ac264:	e2850008 	add	r0, r5, #8	; 0x8
  4ac268:	eb1f5f1c 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4ac26c:	e3500000 	cmp	r0, #0	; 0x0
  4ac270:	cafffff4 	bgt	4ac248 <_ZN12ParentMarker7ReleaseEv+0x4c>
  4ac274:	e1a00005 	mov	r0, r5
  4ac278:	e3a01000 	mov	r1, #0	; 0x0
  4ac27c:	ebfb803f 	bl	38c380 <_Z10CustomFreePvi>
  4ac280:	eafffff0 	b	4ac248 <_ZN12ParentMarker7ReleaseEv+0x4c>
  4ac284:	009dd428 	.word	0x009dd428
