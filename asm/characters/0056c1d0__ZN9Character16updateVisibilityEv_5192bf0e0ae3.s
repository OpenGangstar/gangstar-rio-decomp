/* _ZN9Character16updateVisibilityEv
 * Character::updateVisibility()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24805
 * Address: 0x0056c1d0  Size: 0x1e4
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 24805
 * Status: analysis listing
 */

0056c1d0 <_ZN9Character16updateVisibilityEv>:
  56c1d0:	e30038b8 	movw	r3, #2232	; 0x8b8
  56c1d4:	e3a01000 	mov	r1, #0	; 0x0
  56c1d8:	e92d40d0 	push	{r4, r6, r7, lr}
  56c1dc:	e18060d3 	ldrd	r6, [r0, r3]
  56c1e0:	e1a04000 	mov	r4, r0
  56c1e4:	e3a00b01 	mov	r0, #1024	; 0x400
  56c1e8:	e0062000 	and	r2, r6, r0
  56c1ec:	e0073001 	and	r3, r7, r1
  56c1f0:	e3520b01 	cmp	r2, #1024	; 0x400
  56c1f4:	0a000037 	beq	56c2d8 <_ZN9Character16updateVisibilityEv+0x108>
  56c1f8:	e5943024 	ldr	r3, [r4, #36]
  56c1fc:	e3530000 	cmp	r3, #0	; 0x0
  56c200:	0a00004a 	beq	56c330 <_ZN9Character16updateVisibilityEv+0x160>
  56c204:	e59320f8 	ldr	r2, [r3, #248]
  56c208:	e2022018 	and	r2, r2, #24	; 0x18
  56c20c:	e3520018 	cmp	r2, #24	; 0x18
  56c210:	0a000004 	beq	56c228 <_ZN9Character16updateVisibilityEv+0x58>
  56c214:	e1a00003 	mov	r0, r3
  56c218:	e3a01001 	mov	r1, #1	; 0x1
  56c21c:	e5933000 	ldr	r3, [r3]
  56c220:	e1a0e00f 	mov	lr, pc
  56c224:	e593f054 	ldr	pc, [r3, #84]
  56c228:	e5943438 	ldr	r3, [r4, #1080]
  56c22c:	e3530000 	cmp	r3, #0	; 0x0
  56c230:	08bd80d0 	popeq	{r4, r6, r7, pc}
  56c234:	e1a00004 	mov	r0, r4
  56c238:	ebfff590 	bl	569880 <_ZNK9Character9isInWaterEv>
  56c23c:	e3500000 	cmp	r0, #0	; 0x0
  56c240:	1a00001d 	bne	56c2bc <_ZN9Character16updateVisibilityEv+0xec>
  56c244:	e5943884 	ldr	r3, [r4, #2180]
  56c248:	e3530000 	cmp	r3, #0	; 0x0
  56c24c:	0a000007 	beq	56c270 <_ZN9Character16updateVisibilityEv+0xa0>
  56c250:	e30038b8 	movw	r3, #2232	; 0x8b8
  56c254:	e3a00c01 	mov	r0, #256	; 0x100
  56c258:	e3a01000 	mov	r1, #0	; 0x0
  56c25c:	e18460d3 	ldrd	r6, [r4, r3]
  56c260:	e0062000 	and	r2, r6, r0
  56c264:	e0073001 	and	r3, r7, r1
  56c268:	e3520c01 	cmp	r2, #256	; 0x100
  56c26c:	0a000010 	beq	56c2b4 <_ZN9Character16updateVisibilityEv+0xe4>
  56c270:	e5943000 	ldr	r3, [r4]
  56c274:	e1a00004 	mov	r0, r4
  56c278:	e1a0e00f 	mov	lr, pc
  56c27c:	e593f098 	ldr	pc, [r3, #152]
  56c280:	e3500000 	cmp	r0, #0	; 0x0
  56c284:	1a00000c 	bne	56c2bc <_ZN9Character16updateVisibilityEv+0xec>
  56c288:	e5943438 	ldr	r3, [r4, #1080]
  56c28c:	e59320f8 	ldr	r2, [r3, #248]
  56c290:	e2022018 	and	r2, r2, #24	; 0x18
  56c294:	e3520018 	cmp	r2, #24	; 0x18
  56c298:	08bd80d0 	popeq	{r4, r6, r7, pc}
  56c29c:	e1a00003 	mov	r0, r3
  56c2a0:	e3a01001 	mov	r1, #1	; 0x1
  56c2a4:	e5933000 	ldr	r3, [r3]
  56c2a8:	e1a0e00f 	mov	lr, pc
  56c2ac:	e593f054 	ldr	pc, [r3, #84]
  56c2b0:	e8bd80d0 	pop	{r4, r6, r7, pc}
  56c2b4:	e3530000 	cmp	r3, #0	; 0x0
  56c2b8:	1affffec 	bne	56c270 <_ZN9Character16updateVisibilityEv+0xa0>
  56c2bc:	e5943438 	ldr	r3, [r4, #1080]
  56c2c0:	e3a01000 	mov	r1, #0	; 0x0
  56c2c4:	e1a00003 	mov	r0, r3
  56c2c8:	e5933000 	ldr	r3, [r3]
  56c2cc:	e1a0e00f 	mov	lr, pc
  56c2d0:	e593f054 	ldr	pc, [r3, #84]
  56c2d4:	e8bd80d0 	pop	{r4, r6, r7, pc}
  56c2d8:	e3530000 	cmp	r3, #0	; 0x0
  56c2dc:	1affffc5 	bne	56c1f8 <_ZN9Character16updateVisibilityEv+0x28>
  56c2e0:	e5943024 	ldr	r3, [r4, #36]
  56c2e4:	e3530000 	cmp	r3, #0	; 0x0
  56c2e8:	0a000021 	beq	56c374 <_ZN9Character16updateVisibilityEv+0x1a4>
  56c2ec:	e59330f8 	ldr	r3, [r3, #248]
  56c2f0:	e2033018 	and	r3, r3, #24	; 0x18
  56c2f4:	e3530018 	cmp	r3, #24	; 0x18
  56c2f8:	0a000016 	beq	56c358 <_ZN9Character16updateVisibilityEv+0x188>
  56c2fc:	e5943438 	ldr	r3, [r4, #1080]
  56c300:	e3530000 	cmp	r3, #0	; 0x0
  56c304:	08bd80d0 	popeq	{r4, r6, r7, pc}
  56c308:	e59320f8 	ldr	r2, [r3, #248]
  56c30c:	e2022018 	and	r2, r2, #24	; 0x18
  56c310:	e3520018 	cmp	r2, #24	; 0x18
  56c314:	18bd80d0 	popne	{r4, r6, r7, pc}
  56c318:	e1a00003 	mov	r0, r3
  56c31c:	e3a01000 	mov	r1, #0	; 0x0
  56c320:	e5933000 	ldr	r3, [r3]
  56c324:	e1a0e00f 	mov	lr, pc
  56c328:	e593f054 	ldr	pc, [r3, #84]
  56c32c:	e8bd80d0 	pop	{r4, r6, r7, pc}
  56c330:	e59f0064 	ldr	r0, [pc, #100]	; 56c39c <_ZN9Character16updateVisibilityEv+0x1cc>
  56c334:	e3a010a6 	mov	r1, #166	; 0xa6
  56c338:	e59f2060 	ldr	r2, [pc, #96]	; 56c3a0 <_ZN9Character16updateVisibilityEv+0x1d0>
  56c33c:	e59f3060 	ldr	r3, [pc, #96]	; 56c3a4 <_ZN9Character16updateVisibilityEv+0x1d4>
  56c340:	e08f0000 	add	r0, pc, r0
  56c344:	e08f2002 	add	r2, pc, r2
  56c348:	e08f3003 	add	r3, pc, r3
  56c34c:	ebf8140b 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  56c350:	e5943024 	ldr	r3, [r4, #36]
  56c354:	eaffffaa 	b	56c204 <_ZN9Character16updateVisibilityEv+0x34>
  56c358:	e2840024 	add	r0, r4, #36	; 0x24
  56c35c:	ebfa2245 	bl	3f4c78 <_ZNK5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEptEv>
  56c360:	e3a01000 	mov	r1, #0	; 0x0
  56c364:	e5903000 	ldr	r3, [r0]
  56c368:	e1a0e00f 	mov	lr, pc
  56c36c:	e593f054 	ldr	pc, [r3, #84]
  56c370:	eaffffe1 	b	56c2fc <_ZN9Character16updateVisibilityEv+0x12c>
  56c374:	e59f002c 	ldr	r0, [pc, #44]	; 56c3a8 <_ZN9Character16updateVisibilityEv+0x1d8>
  56c378:	e3a010a6 	mov	r1, #166	; 0xa6
  56c37c:	e59f2028 	ldr	r2, [pc, #40]	; 56c3ac <_ZN9Character16updateVisibilityEv+0x1dc>
  56c380:	e59f3028 	ldr	r3, [pc, #40]	; 56c3b0 <_ZN9Character16updateVisibilityEv+0x1e0>
  56c384:	e08f0000 	add	r0, pc, r0
  56c388:	e08f2002 	add	r2, pc, r2
  56c38c:	e08f3003 	add	r3, pc, r3
  56c390:	ebf813fa 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  56c394:	e5943024 	ldr	r3, [r4, #36]
  56c398:	eaffffd3 	b	56c2ec <_ZN9Character16updateVisibilityEv+0x11c>
  56c39c:	007bda54 	.word	0x007bda54
  56c3a0:	007e363c 	.word	0x007e363c
  56c3a4:	007bda88 	.word	0x007bda88
  56c3a8:	007bda10 	.word	0x007bda10
  56c3ac:	007e35f8 	.word	0x007e35f8
  56c3b0:	007bda44 	.word	0x007bda44
