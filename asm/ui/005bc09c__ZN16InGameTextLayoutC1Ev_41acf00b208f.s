/* _ZN16InGameTextLayoutC1Ev
 * InGameTextLayout::InGameTextLayout()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15290
 * Address: 0x005bc09c  Size: 0xec
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameTextLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15290
 * Status: analysis listing
 */

005bc09c <_ZN16InGameTextLayoutC1Ev>:
  5bc09c:	e59f10cc 	ldr	r1, [pc, #204]	; 5bc170 <_ZN16InGameTextLayoutC1Ev+0xd4>
  5bc0a0:	e3a03001 	mov	r3, #1	; 0x1
  5bc0a4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5bc0a8:	e3002449 	movw	r2, #1097	; 0x449
  5bc0ac:	e1a04000 	mov	r4, r0
  5bc0b0:	e24dd010 	sub	sp, sp, #16	; 0x10
  5bc0b4:	e08f1001 	add	r1, pc, r1
  5bc0b8:	e3a00f46 	mov	r0, #280	; 0x118
  5bc0bc:	ebf7407a 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5bc0c0:	e59f50ac 	ldr	r5, [pc, #172]	; 5bc174 <_ZN16InGameTextLayoutC1Ev+0xd8>
  5bc0c4:	e59f10ac 	ldr	r1, [pc, #172]	; 5bc178 <_ZN16InGameTextLayoutC1Ev+0xdc>
  5bc0c8:	e3a08000 	mov	r8, #0	; 0x0
  5bc0cc:	e08f5005 	add	r5, pc, r5
  5bc0d0:	e59f60a4 	ldr	r6, [pc, #164]	; 5bc17c <_ZN16InGameTextLayoutC1Ev+0xe0>
  5bc0d4:	e08f1001 	add	r1, pc, r1
  5bc0d8:	e1a02005 	mov	r2, r5
  5bc0dc:	e08f6006 	add	r6, pc, r6
  5bc0e0:	e1a07000 	mov	r7, r0
  5bc0e4:	ebfff549 	bl	5b9610 <_ZN9MenuFlashC1EPKcS1_>
  5bc0e8:	e59f3090 	ldr	r3, [pc, #144]	; 5bc180 <_ZN16InGameTextLayoutC1Ev+0xe4>
  5bc0ec:	e3a02001 	mov	r2, #1	; 0x1
  5bc0f0:	e1a00008 	mov	r0, r8
  5bc0f4:	e5c42008 	strb	r2, [r4, #8]
  5bc0f8:	e5847004 	str	r7, [r4, #4]
  5bc0fc:	e7963003 	ldr	r3, [r6, r3]
  5bc100:	e5c48009 	strb	r8, [r4, #9]
  5bc104:	e2833008 	add	r3, r3, #8	; 0x8
  5bc108:	e584800c 	str	r8, [r4, #12]
  5bc10c:	e5843000 	str	r3, [r4]
  5bc110:	e5c48010 	strb	r8, [r4, #16]
  5bc114:	eb0efb17 	bl	97ad78 <_ZN7gameswf10clearFontsEPNS_13PlayerContextE>
  5bc118:	e1a00008 	mov	r0, r8
  5bc11c:	eb0efbf3 	bl	97b0f0 <_ZN7gameswf23clearGlyphTextureCachesEPNS_13PlayerContextE>
  5bc120:	e59f305c 	ldr	r3, [pc, #92]	; 5bc184 <_ZN16InGameTextLayoutC1Ev+0xe8>
  5bc124:	e7963003 	ldr	r3, [r6, r3]
  5bc128:	e5d33000 	ldrb	r3, [r3]
  5bc12c:	e1530008 	cmp	r3, r8
  5bc130:	0a00000b 	beq	5bc164 <_ZN16InGameTextLayoutC1Ev+0xc8>
  5bc134:	e28d6004 	add	r6, sp, #4	; 0x4
  5bc138:	e1a01005 	mov	r1, r5
  5bc13c:	e28d200c 	add	r2, sp, #12	; 0xc
  5bc140:	e1a00006 	mov	r0, r6
  5bc144:	eb1ac9f4 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  5bc148:	e1a00006 	mov	r0, r6
  5bc14c:	e5941004 	ldr	r1, [r4, #4]
  5bc150:	ebffef26 	bl	5b7df0 <_Z17RescaleForIPhone5SsP9MenuFlash>
  5bc154:	e59d0004 	ldr	r0, [sp, #4]
  5bc158:	e28d1008 	add	r1, sp, #8	; 0x8
  5bc15c:	e240000c 	sub	r0, r0, #12	; 0xc
  5bc160:	eb1ac784 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  5bc164:	e1a00004 	mov	r0, r4
  5bc168:	e28dd010 	add	sp, sp, #16	; 0x10
  5bc16c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5bc170:	00795704 	.word	0x00795704
  5bc174:	0079583c 	.word	0x0079583c
  5bc178:	00795820 	.word	0x00795820
  5bc17c:	008c93c8 	.word	0x008c93c8
  5bc180:	000022dc 	.word	0x000022dc
  5bc184:	00000794 	.word	0x00000794
