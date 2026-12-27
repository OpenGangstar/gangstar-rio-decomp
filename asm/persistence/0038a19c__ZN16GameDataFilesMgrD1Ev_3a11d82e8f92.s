/* _ZN16GameDataFilesMgrD1Ev
 * GameDataFilesMgr::~GameDataFilesMgr()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23724
 * Address: 0x0038a19c  Size: 0xfc
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:GameDataFilesMgr; source candidate from embedded path
 * Source file candidate: GameDataFilesMgr.cpp
 * Section: .text
 * Alias symbol indices: 23724
 * Status: analysis listing
 */

0038a19c <_ZN16GameDataFilesMgrD1Ev>:
  38a19c:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  38a1a0:	e59fa0e0 	ldr	sl, [pc, #224]	; 38a288 <_ZN16GameDataFilesMgrD1Ev+0xec>
  38a1a4:	e59f30e0 	ldr	r3, [pc, #224]	; 38a28c <_ZN16GameDataFilesMgrD1Ev+0xf0>
  38a1a8:	e24dd008 	sub	sp, sp, #8	; 0x8
  38a1ac:	e08fa00a 	add	sl, pc, sl
  38a1b0:	e590500c 	ldr	r5, [r0, #12]
  38a1b4:	e5904008 	ldr	r4, [r0, #8]
  38a1b8:	e1a07000 	mov	r7, r0
  38a1bc:	e79a3003 	ldr	r3, [sl, r3]
  38a1c0:	e2833008 	add	r3, r3, #8	; 0x8
  38a1c4:	e5803000 	str	r3, [r0]
  38a1c8:	e1550004 	cmp	r5, r4
  38a1cc:	0a000009 	beq	38a1f8 <_ZN16GameDataFilesMgrD1Ev+0x5c>
  38a1d0:	e5946010 	ldr	r6, [r4, #16]
  38a1d4:	e2844014 	add	r4, r4, #20	; 0x14
  38a1d8:	e2560000 	subs	r0, r6, #0	; 0x0
  38a1dc:	0afffff9 	beq	38a1c8 <_ZN16GameDataFilesMgrD1Ev+0x2c>
  38a1e0:	eb00093e 	bl	38c6e0 <_ZN16MemoryMappedFileD1Ev>
  38a1e4:	e1a00006 	mov	r0, r6
  38a1e8:	eb00091d 	bl	38c664 <_ZdlPv>
  38a1ec:	e597500c 	ldr	r5, [r7, #12]
  38a1f0:	e1550004 	cmp	r5, r4
  38a1f4:	1afffff5 	bne	38a1d0 <_ZN16GameDataFilesMgrD1Ev+0x34>
  38a1f8:	e5974008 	ldr	r4, [r7, #8]
  38a1fc:	e1540005 	cmp	r4, r5
  38a200:	0a000009 	beq	38a22c <_ZN16GameDataFilesMgrD1Ev+0x90>
  38a204:	e59f3084 	ldr	r3, [pc, #132]	; 38a290 <_ZN16GameDataFilesMgrD1Ev+0xf4>
  38a208:	e28d9004 	add	r9, sp, #4	; 0x4
  38a20c:	e79a8003 	ldr	r8, [sl, r3]
  38a210:	e5946004 	ldr	r6, [r4, #4]
  38a214:	e2844014 	add	r4, r4, #20	; 0x14
  38a218:	e246600c 	sub	r6, r6, #12	; 0xc
  38a21c:	e1560008 	cmp	r6, r8
  38a220:	1a00000f 	bne	38a264 <_ZN16GameDataFilesMgrD1Ev+0xc8>
  38a224:	e1550004 	cmp	r5, r4
  38a228:	1afffff8 	bne	38a210 <_ZN16GameDataFilesMgrD1Ev+0x74>
  38a22c:	e5970008 	ldr	r0, [r7, #8]
  38a230:	e3500000 	cmp	r0, #0	; 0x0
  38a234:	0a000001 	beq	38a240 <_ZN16GameDataFilesMgrD1Ev+0xa4>
  38a238:	e3a01000 	mov	r1, #0	; 0x0
  38a23c:	eb00084f 	bl	38c380 <_Z10CustomFreePvi>
  38a240:	e59f304c 	ldr	r3, [pc, #76]	; 38a294 <_ZN16GameDataFilesMgrD1Ev+0xf8>
  38a244:	e3a02001 	mov	r2, #1	; 0x1
  38a248:	e1a00007 	mov	r0, r7
  38a24c:	e5c72004 	strb	r2, [r7, #4]
  38a250:	e79a3003 	ldr	r3, [sl, r3]
  38a254:	e2833008 	add	r3, r3, #8	; 0x8
  38a258:	e5873000 	str	r3, [r7]
  38a25c:	e28dd008 	add	sp, sp, #8	; 0x8
  38a260:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  38a264:	e3e01000 	mvn	r1, #0	; 0x0
  38a268:	e2860008 	add	r0, r6, #8	; 0x8
  38a26c:	eb23e71b 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  38a270:	e3500000 	cmp	r0, #0	; 0x0
  38a274:	caffffea 	bgt	38a224 <_ZN16GameDataFilesMgrD1Ev+0x88>
  38a278:	e1a00006 	mov	r0, r6
  38a27c:	e1a01009 	mov	r1, r9
  38a280:	eb238f3b 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  38a284:	eaffffe6 	b	38a224 <_ZN16GameDataFilesMgrD1Ev+0x88>
  38a288:	00afb2f8 	.word	0x00afb2f8
  38a28c:	0000298c 	.word	0x0000298c
  38a290:	00004b4c 	.word	0x00004b4c
  38a294:	00001d00 	.word	0x00001d00
