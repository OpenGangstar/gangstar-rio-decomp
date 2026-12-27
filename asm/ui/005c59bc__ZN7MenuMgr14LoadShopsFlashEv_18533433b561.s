/* _ZN7MenuMgr14LoadShopsFlashEv
 * MenuMgr::LoadShopsFlash()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7478
 * Address: 0x005c59bc  Size: 0xa0
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7478
 * Status: analysis listing
 */

005c59bc <_ZN7MenuMgr14LoadShopsFlashEv>:
  5c59bc:	e59f1088 	ldr	r1, [pc, #136]	; 5c5a4c <_ZN7MenuMgr14LoadShopsFlashEv+0x90>
  5c59c0:	e3a03001 	mov	r3, #1	; 0x1
  5c59c4:	e92d4070 	push	{r4, r5, r6, lr}
  5c59c8:	e3002a75 	movw	r2, #2677	; 0xa75
  5c59cc:	e24dd010 	sub	sp, sp, #16	; 0x10
  5c59d0:	e1a05000 	mov	r5, r0
  5c59d4:	e08f1001 	add	r1, pc, r1
  5c59d8:	e3a00f46 	mov	r0, #280	; 0x118
  5c59dc:	ebf71a32 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5c59e0:	e59f4068 	ldr	r4, [pc, #104]	; 5c5a50 <_ZN7MenuMgr14LoadShopsFlashEv+0x94>
  5c59e4:	e59f1068 	ldr	r1, [pc, #104]	; 5c5a54 <_ZN7MenuMgr14LoadShopsFlashEv+0x98>
  5c59e8:	e08f4004 	add	r4, pc, r4
  5c59ec:	e08f1001 	add	r1, pc, r1
  5c59f0:	e1a02004 	mov	r2, r4
  5c59f4:	e1a06000 	mov	r6, r0
  5c59f8:	ebffcf04 	bl	5b9610 <_ZN9MenuFlashC1EPKcS1_>
  5c59fc:	e59f3054 	ldr	r3, [pc, #84]	; 5c5a58 <_ZN7MenuMgr14LoadShopsFlashEv+0x9c>
  5c5a00:	e58560b0 	str	r6, [r5, #176]
  5c5a04:	e79f3003 	ldr	r3, [pc, r3]
  5c5a08:	e5d33000 	ldrb	r3, [r3]
  5c5a0c:	e3530000 	cmp	r3, #0	; 0x0
  5c5a10:	0a00000b 	beq	5c5a44 <_ZN7MenuMgr14LoadShopsFlashEv+0x88>
  5c5a14:	e28d6004 	add	r6, sp, #4	; 0x4
  5c5a18:	e1a01004 	mov	r1, r4
  5c5a1c:	e28d200c 	add	r2, sp, #12	; 0xc
  5c5a20:	e1a00006 	mov	r0, r6
  5c5a24:	eb1aa3bc 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  5c5a28:	e1a00006 	mov	r0, r6
  5c5a2c:	e59510b0 	ldr	r1, [r5, #176]
  5c5a30:	ebffc8ee 	bl	5b7df0 <_Z17RescaleForIPhone5SsP9MenuFlash>
  5c5a34:	e59d0004 	ldr	r0, [sp, #4]
  5c5a38:	e28d1008 	add	r1, sp, #8	; 0x8
  5c5a3c:	e240000c 	sub	r0, r0, #12	; 0xc
  5c5a40:	eb1aa14c 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  5c5a44:	e28dd010 	add	sp, sp, #16	; 0x10
  5c5a48:	e8bd8070 	pop	{r4, r5, r6, pc}
  5c5a4c:	0078bde4 	.word	0x0078bde4
  5c5a50:	007645c0 	.word	0x007645c0
  5c5a54:	0078c34c 	.word	0x0078c34c
  5c5a58:	008c0234 	.word	0x008c0234
