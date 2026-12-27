/* _ZN7ASprite13FixSightFrameEiii
 * ASprite::FixSightFrame(int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32975
 * Address: 0x005e9138  Size: 0x11c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite; source candidate from embedded path
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Alias symbol indices: 32975
 * Status: analysis listing
 */

005e9138 <_ZN7ASprite13FixSightFrameEiii>:
  5e9138:	e59fc110 	ldr	ip, [pc, #272]	; 5e9250 <_ZN7ASprite13FixSightFrameEiii+0x118>
  5e913c:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5e9140:	e08fc00c 	add	ip, pc, ip
  5e9144:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5e9148:	e1a05000 	mov	r5, r0
  5e914c:	e1a04001 	mov	r4, r1
  5e9150:	e89c0003 	ldm	ip, {r0, r1}
  5e9154:	e1a0e00d 	mov	lr, sp
  5e9158:	e1a06002 	mov	r6, r2
  5e915c:	e1a07003 	mov	r7, r3
  5e9160:	e88e0003 	stm	lr, {r0, r1}
  5e9164:	e1a00005 	mov	r0, r5
  5e9168:	e59d1000 	ldr	r1, [sp]
  5e916c:	eb000822 	bl	5eb1fc <_ZNK7ASprite8GetFrameEi>
  5e9170:	e5d02015 	ldrb	r2, [r0, #21]
  5e9174:	e5d03014 	ldrb	r3, [r0, #20]
  5e9178:	e1833402 	orr	r3, r3, r2, lsl #8
  5e917c:	e6bf3073 	sxth	r3, r3
  5e9180:	e1540003 	cmp	r4, r3
  5e9184:	ba000005 	blt	5e91a0 <_ZN7ASprite13FixSightFrameEiii+0x68>
  5e9188:	e5d01001 	ldrb	r1, [r0, #1]
  5e918c:	e5d02000 	ldrb	r2, [r0]
  5e9190:	e1822401 	orr	r2, r2, r1, lsl #8
  5e9194:	e6b33072 	sxtah	r3, r3, r2
  5e9198:	e1540003 	cmp	r4, r3
  5e919c:	ba000011 	blt	5e91e8 <_ZN7ASprite13FixSightFrameEiii+0xb0>
  5e91a0:	e1a00005 	mov	r0, r5
  5e91a4:	e59d1004 	ldr	r1, [sp, #4]
  5e91a8:	eb000813 	bl	5eb1fc <_ZNK7ASprite8GetFrameEi>
  5e91ac:	e5d02015 	ldrb	r2, [r0, #21]
  5e91b0:	e5d03014 	ldrb	r3, [r0, #20]
  5e91b4:	e1833402 	orr	r3, r3, r2, lsl #8
  5e91b8:	e6bf3073 	sxth	r3, r3
  5e91bc:	e1530004 	cmp	r3, r4
  5e91c0:	da000002 	ble	5e91d0 <_ZN7ASprite13FixSightFrameEiii+0x98>
  5e91c4:	e3a00000 	mov	r0, #0	; 0x0
  5e91c8:	e28dd00c 	add	sp, sp, #12	; 0xc
  5e91cc:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  5e91d0:	e5d01001 	ldrb	r1, [r0, #1]
  5e91d4:	e5d02000 	ldrb	r2, [r0]
  5e91d8:	e1822401 	orr	r2, r2, r1, lsl #8
  5e91dc:	e6b33072 	sxtah	r3, r3, r2
  5e91e0:	e1540003 	cmp	r4, r3
  5e91e4:	aafffff6 	bge	5e91c4 <_ZN7ASprite13FixSightFrameEiii+0x8c>
  5e91e8:	e1a01004 	mov	r1, r4
  5e91ec:	e1a00005 	mov	r0, r5
  5e91f0:	eb000808 	bl	5eb218 <_ZNK7ASprite10GetFModuleEi>
  5e91f4:	e0866fa6 	add	r6, r6, r6, lsr #31
  5e91f8:	e0877fa7 	add	r7, r7, r7, lsr #31
  5e91fc:	e1a03000 	mov	r3, r0
  5e9200:	e5d04003 	ldrb	r4, [r0, #3]
  5e9204:	e3a00001 	mov	r0, #1	; 0x1
  5e9208:	e5d3c005 	ldrb	ip, [r3, #5]
  5e920c:	e5d31002 	ldrb	r1, [r3, #2]
  5e9210:	e5d32004 	ldrb	r2, [r3, #4]
  5e9214:	e1811404 	orr	r1, r1, r4, lsl #8
  5e9218:	e182240c 	orr	r2, r2, ip, lsl #8
  5e921c:	e6bf1071 	sxth	r1, r1
  5e9220:	e6bf2072 	sxth	r2, r2
  5e9224:	e0811056 	add	r1, r1, r6, asr r0
  5e9228:	e0822057 	add	r2, r2, r7, asr r0
  5e922c:	e6ff1071 	uxth	r1, r1
  5e9230:	e5c31002 	strb	r1, [r3, #2]
  5e9234:	e6ff2072 	uxth	r2, r2
  5e9238:	e5c32004 	strb	r2, [r3, #4]
  5e923c:	e1a01421 	lsr	r1, r1, #8
  5e9240:	e5c31003 	strb	r1, [r3, #3]
  5e9244:	e1a02422 	lsr	r2, r2, #8
  5e9248:	e5c32005 	strb	r2, [r3, #5]
  5e924c:	eaffffdd 	b	5e91c8 <_ZN7ASprite13FixSightFrameEiii+0x90>
  5e9250:	0076a0f8 	.word	0x0076a0f8
