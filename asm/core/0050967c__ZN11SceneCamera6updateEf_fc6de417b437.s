/* _ZN11SceneCamera6updateEf
 * SceneCamera::update(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34752
 * Address: 0x0050967c  Size: 0xec
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34752
 * Status: analysis listing
 */

0050967c <_ZN11SceneCamera6updateEf>:
  50967c:	e92d4010 	push	{r4, lr}
  509680:	e5903004 	ldr	r3, [r0, #4]
  509684:	e24dd030 	sub	sp, sp, #48	; 0x30
  509688:	e1a04000 	mov	r4, r0
  50968c:	e3530000 	cmp	r3, #0	; 0x0
  509690:	0a00001b 	beq	509704 <_ZN11SceneCamera6updateEf+0x88>
  509694:	e5d020d0 	ldrb	r2, [r0, #208]
  509698:	e3520000 	cmp	r2, #0	; 0x0
  50969c:	1a00001a 	bne	50970c <_ZN11SceneCamera6updateEf+0x90>
  5096a0:	e1a01003 	mov	r1, r3
  5096a4:	e28d000c 	add	r0, sp, #12	; 0xc
  5096a8:	e5933000 	ldr	r3, [r3]
  5096ac:	e1a0e00f 	mov	lr, pc
  5096b0:	e593f06c 	ldr	pc, [r3, #108]
  5096b4:	e5d430d0 	ldrb	r3, [r4, #208]
  5096b8:	ed9d6a03 	flds	s12, [sp, #12]
  5096bc:	e1a00004 	mov	r0, r4
  5096c0:	e3530000 	cmp	r3, #0	; 0x0
  5096c4:	1dd47a3b 	fldsne	s15, [r4, #236]
  5096c8:	0ddf7a25 	fldseq	s15, [pc, #148]
  5096cc:	1d947a3c 	fldsne	s14, [r4, #240]
  5096d0:	1dd46a3d 	fldsne	s13, [r4, #244]
  5096d4:	e1a0100d 	mov	r1, sp
  5096d8:	0eb07a67 	fcpyseq	s14, s15
  5096dc:	0ef06a67 	fcpyseq	s13, s15
  5096e0:	ee767a27 	fadds	s15, s12, s15
  5096e4:	ed9d6a04 	flds	s12, [sp, #16]
  5096e8:	edcd7a00 	fsts	s15, [sp]
  5096ec:	ee367a07 	fadds	s14, s12, s14
  5096f0:	eddd7a05 	flds	s15, [sp, #20]
  5096f4:	ee767aa7 	fadds	s15, s13, s15
  5096f8:	ed8d7a01 	fsts	s14, [sp, #4]
  5096fc:	edcd7a02 	fsts	s15, [sp, #8]
  509700:	ebffde70 	bl	5010c8 <_ZN6Camera9setLookAtERKN6glitch4core8vector3dIfEE>
  509704:	e28dd030 	add	sp, sp, #48	; 0x30
  509708:	e8bd8010 	pop	{r4, pc}
  50970c:	e1a01003 	mov	r1, r3
  509710:	e28d0024 	add	r0, sp, #36	; 0x24
  509714:	e5933000 	ldr	r3, [r3]
  509718:	e1a0e00f 	mov	lr, pc
  50971c:	e593f06c 	ldr	pc, [r3, #108]
  509720:	edd47a38 	flds	s15, [r4, #224]
  509724:	eddd6a09 	flds	s13, [sp, #36]
  509728:	ee766aa7 	fadds	s13, s13, s15
  50972c:	ed947a39 	flds	s14, [r4, #228]
  509730:	edd47a3a 	flds	s15, [r4, #232]
  509734:	ed9d6a0a 	flds	s12, [sp, #40]
  509738:	e1a00004 	mov	r0, r4
  50973c:	e28d1018 	add	r1, sp, #24	; 0x18
  509740:	ee367a07 	fadds	s14, s12, s14
  509744:	edcd6a06 	fsts	s13, [sp, #24]
  509748:	eddd6a0b 	flds	s13, [sp, #44]
  50974c:	ee767aa7 	fadds	s15, s13, s15
  509750:	ed8d7a07 	fsts	s14, [sp, #28]
  509754:	edcd7a08 	fsts	s15, [sp, #32]
  509758:	ebffde53 	bl	5010ac <_ZN6Camera11setPositionERKN6glitch4core8vector3dIfEE>
  50975c:	e5943004 	ldr	r3, [r4, #4]
  509760:	eaffffce 	b	5096a0 <_ZN11SceneCamera6updateEf+0x24>
  509764:	00000000 	.word	0x00000000
