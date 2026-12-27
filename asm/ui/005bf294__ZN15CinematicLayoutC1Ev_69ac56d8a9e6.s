/* _ZN15CinematicLayoutC1Ev
 * CinematicLayout::CinematicLayout()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33250
 * Address: 0x005bf294  Size: 0x13c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:CinematicLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33250
 * Status: analysis listing
 */

005bf294 <_ZN15CinematicLayoutC1Ev>:
  5bf294:	e59f110c 	ldr	r1, [pc, #268]	; 5bf3a8 <_ZN15CinematicLayoutC1Ev+0x114>
  5bf298:	e3a03001 	mov	r3, #1	; 0x1
  5bf29c:	e92d4070 	push	{r4, r5, r6, lr}
  5bf2a0:	e300262b 	movw	r2, #1579	; 0x62b
  5bf2a4:	e1a04000 	mov	r4, r0
  5bf2a8:	e24dd010 	sub	sp, sp, #16	; 0x10
  5bf2ac:	e08f1001 	add	r1, pc, r1
  5bf2b0:	e3a00f46 	mov	r0, #280	; 0x118
  5bf2b4:	ebf733fc 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5bf2b8:	e59f10ec 	ldr	r1, [pc, #236]	; 5bf3ac <_ZN15CinematicLayoutC1Ev+0x118>
  5bf2bc:	e59f20ec 	ldr	r2, [pc, #236]	; 5bf3b0 <_ZN15CinematicLayoutC1Ev+0x11c>
  5bf2c0:	e08f1001 	add	r1, pc, r1
  5bf2c4:	e59f50e8 	ldr	r5, [pc, #232]	; 5bf3b4 <_ZN15CinematicLayoutC1Ev+0x120>
  5bf2c8:	e08f2002 	add	r2, pc, r2
  5bf2cc:	e08f5005 	add	r5, pc, r5
  5bf2d0:	e1a06000 	mov	r6, r0
  5bf2d4:	ebffe8cd 	bl	5b9610 <_ZN9MenuFlashC1EPKcS1_>
  5bf2d8:	e59f10d8 	ldr	r1, [pc, #216]	; 5bf3b8 <_ZN15CinematicLayoutC1Ev+0x124>
  5bf2dc:	e3a02001 	mov	r2, #1	; 0x1
  5bf2e0:	e59f30d4 	ldr	r3, [pc, #212]	; 5bf3bc <_ZN15CinematicLayoutC1Ev+0x128>
  5bf2e4:	e5846004 	str	r6, [r4, #4]
  5bf2e8:	e7951001 	ldr	r1, [r5, r1]
  5bf2ec:	e7953003 	ldr	r3, [r5, r3]
  5bf2f0:	e5c42009 	strb	r2, [r4, #9]
  5bf2f4:	e2833008 	add	r3, r3, #8	; 0x8
  5bf2f8:	e5c42008 	strb	r2, [r4, #8]
  5bf2fc:	e5843000 	str	r3, [r4]
  5bf300:	e5913000 	ldr	r3, [r1]
  5bf304:	e3730001 	cmn	r3, #1	; 0x1
  5bf308:	0a00001e 	beq	5bf388 <_ZN15CinematicLayoutC1Ev+0xf4>
  5bf30c:	e59f30ac 	ldr	r3, [pc, #172]	; 5bf3c0 <_ZN15CinematicLayoutC1Ev+0x12c>
  5bf310:	e7953003 	ldr	r3, [r5, r3]
  5bf314:	e5930000 	ldr	r0, [r3]
  5bf318:	ebfdc09e 	bl	52f598 <_ZN15TouchScreenBase5clearEv>
  5bf31c:	ebf72df5 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  5bf320:	ebf98eac 	bl	422dd8 <_ZN11CHudManager4hideEv>
  5bf324:	ebf72df3 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  5bf328:	ebf99514 	bl	424780 <_ZN11CHudManager16deactivateScreenEv>
  5bf32c:	ebf72df1 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  5bf330:	ebf98eca 	bl	422e60 <_ZN11CHudManager4lockEv>
  5bf334:	e59f3088 	ldr	r3, [pc, #136]	; 5bf3c4 <_ZN15CinematicLayoutC1Ev+0x130>
  5bf338:	e7953003 	ldr	r3, [r5, r3]
  5bf33c:	e5d33000 	ldrb	r3, [r3]
  5bf340:	e3530000 	cmp	r3, #0	; 0x0
  5bf344:	0a00000c 	beq	5bf37c <_ZN15CinematicLayoutC1Ev+0xe8>
  5bf348:	e59f1078 	ldr	r1, [pc, #120]	; 5bf3c8 <_ZN15CinematicLayoutC1Ev+0x134>
  5bf34c:	e28d5004 	add	r5, sp, #4	; 0x4
  5bf350:	e28d200c 	add	r2, sp, #12	; 0xc
  5bf354:	e1a00005 	mov	r0, r5
  5bf358:	e08f1001 	add	r1, pc, r1
  5bf35c:	eb1abd6e 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  5bf360:	e1a00005 	mov	r0, r5
  5bf364:	e5941004 	ldr	r1, [r4, #4]
  5bf368:	ebffe2a0 	bl	5b7df0 <_Z17RescaleForIPhone5SsP9MenuFlash>
  5bf36c:	e59d0004 	ldr	r0, [sp, #4]
  5bf370:	e28d1008 	add	r1, sp, #8	; 0x8
  5bf374:	e240000c 	sub	r0, r0, #12	; 0xc
  5bf378:	eb1abafe 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  5bf37c:	e1a00004 	mov	r0, r4
  5bf380:	e28dd010 	add	sp, sp, #16	; 0x10
  5bf384:	e8bd8070 	pop	{r4, r5, r6, pc}
  5bf388:	e59f303c 	ldr	r3, [pc, #60]	; 5bf3cc <_ZN15CinematicLayoutC1Ev+0x138>
  5bf38c:	e7953003 	ldr	r3, [r5, r3]
  5bf390:	e5933000 	ldr	r3, [r3]
  5bf394:	e1a00003 	mov	r0, r3
  5bf398:	e5933000 	ldr	r3, [r3]
  5bf39c:	e1a0e00f 	mov	lr, pc
  5bf3a0:	e593f0c4 	ldr	pc, [r3, #196]
  5bf3a4:	eaffffd8 	b	5bf30c <_ZN15CinematicLayoutC1Ev+0x78>
  5bf3a8:	0079250c 	.word	0x0079250c
  5bf3ac:	00792800 	.word	0x00792800
  5bf3b0:	00792808 	.word	0x00792808
  5bf3b4:	008c61d8 	.word	0x008c61d8
  5bf3b8:	00000b08 	.word	0x00000b08
  5bf3bc:	00001324 	.word	0x00001324
  5bf3c0:	00000654 	.word	0x00000654
  5bf3c4:	00000794 	.word	0x00000794
  5bf3c8:	00792778 	.word	0x00792778
  5bf3cc:	00003748 	.word	0x00003748
