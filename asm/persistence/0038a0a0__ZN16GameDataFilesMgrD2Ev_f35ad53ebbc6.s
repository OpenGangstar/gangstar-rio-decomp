/* _ZN16GameDataFilesMgrD2Ev
 * GameDataFilesMgr::~GameDataFilesMgr()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17151
 * Address: 0x0038a0a0  Size: 0xfc
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:GameDataFilesMgr; source candidate from embedded path
 * Source file candidate: GameDataFilesMgr.cpp
 * Section: .text
 * Alias symbol indices: 17151
 * Status: analysis listing
 */

0038a0a0 <_ZN16GameDataFilesMgrD2Ev>:
  38a0a0:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  38a0a4:	e59fa0e0 	ldr	sl, [pc, #224]	; 38a18c <_ZN16GameDataFilesMgrD2Ev+0xec>
  38a0a8:	e59f30e0 	ldr	r3, [pc, #224]	; 38a190 <_ZN16GameDataFilesMgrD2Ev+0xf0>
  38a0ac:	e24dd008 	sub	sp, sp, #8	; 0x8
  38a0b0:	e08fa00a 	add	sl, pc, sl
  38a0b4:	e590500c 	ldr	r5, [r0, #12]
  38a0b8:	e5904008 	ldr	r4, [r0, #8]
  38a0bc:	e1a07000 	mov	r7, r0
  38a0c0:	e79a3003 	ldr	r3, [sl, r3]
  38a0c4:	e2833008 	add	r3, r3, #8	; 0x8
  38a0c8:	e5803000 	str	r3, [r0]
  38a0cc:	e1550004 	cmp	r5, r4
  38a0d0:	0a000009 	beq	38a0fc <_ZN16GameDataFilesMgrD2Ev+0x5c>
  38a0d4:	e5946010 	ldr	r6, [r4, #16]
  38a0d8:	e2844014 	add	r4, r4, #20	; 0x14
  38a0dc:	e2560000 	subs	r0, r6, #0	; 0x0
  38a0e0:	0afffff9 	beq	38a0cc <_ZN16GameDataFilesMgrD2Ev+0x2c>
  38a0e4:	eb00097d 	bl	38c6e0 <_ZN16MemoryMappedFileD1Ev>
  38a0e8:	e1a00006 	mov	r0, r6
  38a0ec:	eb00095c 	bl	38c664 <_ZdlPv>
  38a0f0:	e597500c 	ldr	r5, [r7, #12]
  38a0f4:	e1550004 	cmp	r5, r4
  38a0f8:	1afffff5 	bne	38a0d4 <_ZN16GameDataFilesMgrD2Ev+0x34>
  38a0fc:	e5974008 	ldr	r4, [r7, #8]
  38a100:	e1540005 	cmp	r4, r5
  38a104:	0a000009 	beq	38a130 <_ZN16GameDataFilesMgrD2Ev+0x90>
  38a108:	e59f3084 	ldr	r3, [pc, #132]	; 38a194 <_ZN16GameDataFilesMgrD2Ev+0xf4>
  38a10c:	e28d9004 	add	r9, sp, #4	; 0x4
  38a110:	e79a8003 	ldr	r8, [sl, r3]
  38a114:	e5946004 	ldr	r6, [r4, #4]
  38a118:	e2844014 	add	r4, r4, #20	; 0x14
  38a11c:	e246600c 	sub	r6, r6, #12	; 0xc
  38a120:	e1560008 	cmp	r6, r8
  38a124:	1a00000f 	bne	38a168 <_ZN16GameDataFilesMgrD2Ev+0xc8>
  38a128:	e1550004 	cmp	r5, r4
  38a12c:	1afffff8 	bne	38a114 <_ZN16GameDataFilesMgrD2Ev+0x74>
  38a130:	e5970008 	ldr	r0, [r7, #8]
  38a134:	e3500000 	cmp	r0, #0	; 0x0
  38a138:	0a000001 	beq	38a144 <_ZN16GameDataFilesMgrD2Ev+0xa4>
  38a13c:	e3a01000 	mov	r1, #0	; 0x0
  38a140:	eb00088e 	bl	38c380 <_Z10CustomFreePvi>
  38a144:	e59f304c 	ldr	r3, [pc, #76]	; 38a198 <_ZN16GameDataFilesMgrD2Ev+0xf8>
  38a148:	e3a02001 	mov	r2, #1	; 0x1
  38a14c:	e1a00007 	mov	r0, r7
  38a150:	e5c72004 	strb	r2, [r7, #4]
  38a154:	e79a3003 	ldr	r3, [sl, r3]
  38a158:	e2833008 	add	r3, r3, #8	; 0x8
  38a15c:	e5873000 	str	r3, [r7]
  38a160:	e28dd008 	add	sp, sp, #8	; 0x8
  38a164:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  38a168:	e3e01000 	mvn	r1, #0	; 0x0
  38a16c:	e2860008 	add	r0, r6, #8	; 0x8
  38a170:	eb23e75a 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  38a174:	e3500000 	cmp	r0, #0	; 0x0
  38a178:	caffffea 	bgt	38a128 <_ZN16GameDataFilesMgrD2Ev+0x88>
  38a17c:	e1a00006 	mov	r0, r6
  38a180:	e1a01009 	mov	r1, r9
  38a184:	eb238f7a 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  38a188:	eaffffe6 	b	38a128 <_ZN16GameDataFilesMgrD2Ev+0x88>
  38a18c:	00afb3f4 	.word	0x00afb3f4
  38a190:	0000298c 	.word	0x0000298c
  38a194:	00004b4c 	.word	0x00004b4c
  38a198:	00001d00 	.word	0x00001d00
