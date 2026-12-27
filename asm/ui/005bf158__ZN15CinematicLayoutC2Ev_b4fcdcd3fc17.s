/* _ZN15CinematicLayoutC2Ev
 * CinematicLayout::CinematicLayout()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25356
 * Address: 0x005bf158  Size: 0x13c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:CinematicLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25356
 * Status: analysis listing
 */

005bf158 <_ZN15CinematicLayoutC2Ev>:
  5bf158:	e59f110c 	ldr	r1, [pc, #268]	; 5bf26c <_ZN15CinematicLayoutC2Ev+0x114>
  5bf15c:	e3a03001 	mov	r3, #1	; 0x1
  5bf160:	e92d4070 	push	{r4, r5, r6, lr}
  5bf164:	e300262b 	movw	r2, #1579	; 0x62b
  5bf168:	e1a04000 	mov	r4, r0
  5bf16c:	e24dd010 	sub	sp, sp, #16	; 0x10
  5bf170:	e08f1001 	add	r1, pc, r1
  5bf174:	e3a00f46 	mov	r0, #280	; 0x118
  5bf178:	ebf7344b 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5bf17c:	e59f10ec 	ldr	r1, [pc, #236]	; 5bf270 <_ZN15CinematicLayoutC2Ev+0x118>
  5bf180:	e59f20ec 	ldr	r2, [pc, #236]	; 5bf274 <_ZN15CinematicLayoutC2Ev+0x11c>
  5bf184:	e08f1001 	add	r1, pc, r1
  5bf188:	e59f50e8 	ldr	r5, [pc, #232]	; 5bf278 <_ZN15CinematicLayoutC2Ev+0x120>
  5bf18c:	e08f2002 	add	r2, pc, r2
  5bf190:	e08f5005 	add	r5, pc, r5
  5bf194:	e1a06000 	mov	r6, r0
  5bf198:	ebffe91c 	bl	5b9610 <_ZN9MenuFlashC1EPKcS1_>
  5bf19c:	e59f10d8 	ldr	r1, [pc, #216]	; 5bf27c <_ZN15CinematicLayoutC2Ev+0x124>
  5bf1a0:	e3a02001 	mov	r2, #1	; 0x1
  5bf1a4:	e59f30d4 	ldr	r3, [pc, #212]	; 5bf280 <_ZN15CinematicLayoutC2Ev+0x128>
  5bf1a8:	e5846004 	str	r6, [r4, #4]
  5bf1ac:	e7951001 	ldr	r1, [r5, r1]
  5bf1b0:	e7953003 	ldr	r3, [r5, r3]
  5bf1b4:	e5c42009 	strb	r2, [r4, #9]
  5bf1b8:	e2833008 	add	r3, r3, #8	; 0x8
  5bf1bc:	e5c42008 	strb	r2, [r4, #8]
  5bf1c0:	e5843000 	str	r3, [r4]
  5bf1c4:	e5913000 	ldr	r3, [r1]
  5bf1c8:	e3730001 	cmn	r3, #1	; 0x1
  5bf1cc:	0a00001e 	beq	5bf24c <_ZN15CinematicLayoutC2Ev+0xf4>
  5bf1d0:	e59f30ac 	ldr	r3, [pc, #172]	; 5bf284 <_ZN15CinematicLayoutC2Ev+0x12c>
  5bf1d4:	e7953003 	ldr	r3, [r5, r3]
  5bf1d8:	e5930000 	ldr	r0, [r3]
  5bf1dc:	ebfdc0ed 	bl	52f598 <_ZN15TouchScreenBase5clearEv>
  5bf1e0:	ebf72e44 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  5bf1e4:	ebf98efb 	bl	422dd8 <_ZN11CHudManager4hideEv>
  5bf1e8:	ebf72e42 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  5bf1ec:	ebf99563 	bl	424780 <_ZN11CHudManager16deactivateScreenEv>
  5bf1f0:	ebf72e40 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  5bf1f4:	ebf98f19 	bl	422e60 <_ZN11CHudManager4lockEv>
  5bf1f8:	e59f3088 	ldr	r3, [pc, #136]	; 5bf288 <_ZN15CinematicLayoutC2Ev+0x130>
  5bf1fc:	e7953003 	ldr	r3, [r5, r3]
  5bf200:	e5d33000 	ldrb	r3, [r3]
  5bf204:	e3530000 	cmp	r3, #0	; 0x0
  5bf208:	0a00000c 	beq	5bf240 <_ZN15CinematicLayoutC2Ev+0xe8>
  5bf20c:	e59f1078 	ldr	r1, [pc, #120]	; 5bf28c <_ZN15CinematicLayoutC2Ev+0x134>
  5bf210:	e28d5004 	add	r5, sp, #4	; 0x4
  5bf214:	e28d200c 	add	r2, sp, #12	; 0xc
  5bf218:	e1a00005 	mov	r0, r5
  5bf21c:	e08f1001 	add	r1, pc, r1
  5bf220:	eb1abdbd 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  5bf224:	e1a00005 	mov	r0, r5
  5bf228:	e5941004 	ldr	r1, [r4, #4]
  5bf22c:	ebffe2ef 	bl	5b7df0 <_Z17RescaleForIPhone5SsP9MenuFlash>
  5bf230:	e59d0004 	ldr	r0, [sp, #4]
  5bf234:	e28d1008 	add	r1, sp, #8	; 0x8
  5bf238:	e240000c 	sub	r0, r0, #12	; 0xc
  5bf23c:	eb1abb4d 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  5bf240:	e1a00004 	mov	r0, r4
  5bf244:	e28dd010 	add	sp, sp, #16	; 0x10
  5bf248:	e8bd8070 	pop	{r4, r5, r6, pc}
  5bf24c:	e59f303c 	ldr	r3, [pc, #60]	; 5bf290 <_ZN15CinematicLayoutC2Ev+0x138>
  5bf250:	e7953003 	ldr	r3, [r5, r3]
  5bf254:	e5933000 	ldr	r3, [r3]
  5bf258:	e1a00003 	mov	r0, r3
  5bf25c:	e5933000 	ldr	r3, [r3]
  5bf260:	e1a0e00f 	mov	lr, pc
  5bf264:	e593f0c4 	ldr	pc, [r3, #196]
  5bf268:	eaffffd8 	b	5bf1d0 <_ZN15CinematicLayoutC2Ev+0x78>
  5bf26c:	00792648 	.word	0x00792648
  5bf270:	0079293c 	.word	0x0079293c
  5bf274:	00792944 	.word	0x00792944
  5bf278:	008c6314 	.word	0x008c6314
  5bf27c:	00000b08 	.word	0x00000b08
  5bf280:	00001324 	.word	0x00001324
  5bf284:	00000654 	.word	0x00000654
  5bf288:	00000794 	.word	0x00000794
  5bf28c:	007928b4 	.word	0x007928b4
  5bf290:	00003748 	.word	0x00003748
