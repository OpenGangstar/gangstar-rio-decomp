/* _ZN9GS3DStuff15streamingDraw2dEv
 * GS3DStuff::streamingDraw2d()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32712
 * Address: 0x003b81b4  Size: 0x138
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 32712
 * Status: analysis listing
 */

003b81b4 <_ZN9GS3DStuff15streamingDraw2dEv>:
  3b81b4:	e92d4030 	push	{r4, r5, lr}
  3b81b8:	e59f4118 	ldr	r4, [pc, #280]	; 3b82d8 <_ZN9GS3DStuff15streamingDraw2dEv+0x124>
  3b81bc:	e59f3118 	ldr	r3, [pc, #280]	; 3b82dc <_ZN9GS3DStuff15streamingDraw2dEv+0x128>
  3b81c0:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  3b81c4:	e08f4004 	add	r4, pc, r4
  3b81c8:	e7943003 	ldr	r3, [r4, r3]
  3b81cc:	e5933000 	ldr	r3, [r3]
  3b81d0:	e3530002 	cmp	r3, #2	; 0x2
  3b81d4:	0a00003d 	beq	3b82d0 <_ZN9GS3DStuff15streamingDraw2dEv+0x11c>
  3b81d8:	e3530003 	cmp	r3, #3	; 0x3
  3b81dc:	0a000030 	beq	3b82a4 <_ZN9GS3DStuff15streamingDraw2dEv+0xf0>
  3b81e0:	e3530001 	cmp	r3, #1	; 0x1
  3b81e4:	0a000001 	beq	3b81f0 <_ZN9GS3DStuff15streamingDraw2dEv+0x3c>
  3b81e8:	e28dd01c 	add	sp, sp, #28	; 0x1c
  3b81ec:	e8bd8030 	pop	{r4, r5, pc}
  3b81f0:	e59f30e8 	ldr	r3, [pc, #232]	; 3b82e0 <_ZN9GS3DStuff15streamingDraw2dEv+0x12c>
  3b81f4:	e7942003 	ldr	r2, [r4, r3]
  3b81f8:	e59f30e4 	ldr	r3, [pc, #228]	; 3b82e4 <_ZN9GS3DStuff15streamingDraw2dEv+0x130>
  3b81fc:	e5920000 	ldr	r0, [r2]
  3b8200:	e7943003 	ldr	r3, [r4, r3]
  3b8204:	e0600400 	rsb	r0, r0, r0, lsl #8
  3b8208:	e5931000 	ldr	r1, [r3]
  3b820c:	ebff24c7 	bl	381530 <__aeabi_idiv>
  3b8210:	e3500000 	cmp	r0, #0	; 0x0
  3b8214:	dafffff3 	ble	3b81e8 <_ZN9GS3DStuff15streamingDraw2dEv+0x34>
  3b8218:	e6ef5070 	uxtb	r5, r0
  3b821c:	e59f00c4 	ldr	r0, [pc, #196]	; 3b82e8 <_ZN9GS3DStuff15streamingDraw2dEv+0x134>
  3b8220:	e3073abc 	movw	r3, #31420	; 0x7abc
  3b8224:	e3403001 	movt	r3, #1	; 0x1
  3b8228:	e28d1014 	add	r1, sp, #20	; 0x14
  3b822c:	e28d2010 	add	r2, sp, #16	; 0x10
  3b8230:	e7940000 	ldr	r0, [r4, r0]
  3b8234:	e590c000 	ldr	ip, [r0]
  3b8238:	e1a0000c 	mov	r0, ip
  3b823c:	e79c3003 	ldr	r3, [ip, r3]
  3b8240:	e593400c 	ldr	r4, [r3, #12]
  3b8244:	ebff8307 	bl	398e68 <_ZNK11Application19GetScreenDimensionsERiS0_>
  3b8248:	e59de014 	ldr	lr, [sp, #20]
  3b824c:	e3a01000 	mov	r1, #0	; 0x0
  3b8250:	e7c7101f 	bfc	r1, #0, #8
  3b8254:	e3a0c000 	mov	ip, #0	; 0x0
  3b8258:	e7cf141f 	bfc	r1, #8, #8
  3b825c:	e1a0300c 	mov	r3, ip
  3b8260:	e58de008 	str	lr, [sp, #8]
  3b8264:	e7d7181f 	bfc	r1, #16, #8
  3b8268:	e59de010 	ldr	lr, [sp, #16]
  3b826c:	e1a00004 	mov	r0, r4
  3b8270:	e7df1c15 	bfi	r1, r5, #24, #8
  3b8274:	e1a0200d 	mov	r2, sp
  3b8278:	e58dc000 	str	ip, [sp]
  3b827c:	e58de00c 	str	lr, [sp, #12]
  3b8280:	e58dc004 	str	ip, [sp, #4]
  3b8284:	eb0f9877 	bl	79e468 <_ZN6glitch5video9C2DDriver15draw2DRectangleENS0_6SColorERKNS_4core4rectIiEEPS6_>
  3b8288:	ebff61df 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3b828c:	e5903004 	ldr	r3, [r0, #4]
  3b8290:	e1a00003 	mov	r0, r3
  3b8294:	e5933000 	ldr	r3, [r3]
  3b8298:	e1a0e00f 	mov	lr, pc
  3b829c:	e593f00c 	ldr	pc, [r3, #12]
  3b82a0:	eaffffd0 	b	3b81e8 <_ZN9GS3DStuff15streamingDraw2dEv+0x34>
  3b82a4:	e59f3034 	ldr	r3, [pc, #52]	; 3b82e0 <_ZN9GS3DStuff15streamingDraw2dEv+0x12c>
  3b82a8:	e3e000fe 	mvn	r0, #254	; 0xfe
  3b82ac:	e59f2030 	ldr	r2, [pc, #48]	; 3b82e4 <_ZN9GS3DStuff15streamingDraw2dEv+0x130>
  3b82b0:	e7943003 	ldr	r3, [r4, r3]
  3b82b4:	e7942002 	ldr	r2, [r4, r2]
  3b82b8:	e5933000 	ldr	r3, [r3]
  3b82bc:	e5921000 	ldr	r1, [r2]
  3b82c0:	e0000390 	mul	r0, r0, r3
  3b82c4:	ebff2499 	bl	381530 <__aeabi_idiv>
  3b82c8:	e28000ff 	add	r0, r0, #255	; 0xff
  3b82cc:	eaffffcf 	b	3b8210 <_ZN9GS3DStuff15streamingDraw2dEv+0x5c>
  3b82d0:	e3a050ff 	mov	r5, #255	; 0xff
  3b82d4:	eaffffd0 	b	3b821c <_ZN9GS3DStuff15streamingDraw2dEv+0x68>
  3b82d8:	00acd2e0 	.word	0x00acd2e0
  3b82dc:	00000dbc 	.word	0x00000dbc
  3b82e0:	00003b78 	.word	0x00003b78
  3b82e4:	00002f28 	.word	0x00002f28
  3b82e8:	000047e0 	.word	0x000047e0
