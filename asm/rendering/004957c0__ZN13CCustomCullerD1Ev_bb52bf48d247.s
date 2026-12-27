/* _ZN13CCustomCullerD1Ev
 * CCustomCuller::~CCustomCuller()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9818
 * Address: 0x004957c0  Size: 0x150
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomCuller; source candidate from embedded path
 * Source file candidate: CCustomCuller.cpp
 * Section: .text
 * Alias symbol indices: 9818
 * Status: analysis listing
 */

004957c0 <_ZN13CCustomCullerD1Ev>:
  4957c0:	e59f3128 	ldr	r3, [pc, #296]	; 4958f0 <_ZN13CCustomCullerD1Ev+0x130>
  4957c4:	e59f2128 	ldr	r2, [pc, #296]	; 4958f4 <_ZN13CCustomCullerD1Ev+0x134>
  4957c8:	e92d4070 	push	{r4, r5, r6, lr}
  4957cc:	e08f3003 	add	r3, pc, r3
  4957d0:	e5905060 	ldr	r5, [r0, #96]
  4957d4:	e1a04000 	mov	r4, r0
  4957d8:	e7932002 	ldr	r2, [r3, r2]
  4957dc:	e215501f 	ands	r5, r5, #31	; 0x1f
  4957e0:	e2822008 	add	r2, r2, #8	; 0x8
  4957e4:	e5802000 	str	r2, [r0]
  4957e8:	05903058 	ldreq	r3, [r0, #88]
  4957ec:	0a000011 	beq	495838 <_ZN13CCustomCullerD1Ev+0x78>
  4957f0:	e3e03000 	mvn	r3, #0	; 0x0
  4957f4:	e2800054 	add	r0, r0, #84	; 0x54
  4957f8:	e1a05513 	lsl	r5, r3, r5
  4957fc:	ebfde300 	bl	40e404 <_ZNKSt6vectorIjSaIjEE4sizeEv>
  495800:	e3500000 	cmp	r0, #0	; 0x0
  495804:	1a000007 	bne	495828 <_ZN13CCustomCullerD1Ev+0x68>
  495808:	e59f00e8 	ldr	r0, [pc, #232]	; 4958f8 <_ZN13CCustomCullerD1Ev+0x138>
  49580c:	e30016bd 	movw	r1, #1725	; 0x6bd
  495810:	e59f20e4 	ldr	r2, [pc, #228]	; 4958fc <_ZN13CCustomCullerD1Ev+0x13c>
  495814:	e59f30e4 	ldr	r3, [pc, #228]	; 495900 <_ZN13CCustomCullerD1Ev+0x140>
  495818:	e08f0000 	add	r0, pc, r0
  49581c:	e08f2002 	add	r2, pc, r2
  495820:	e08f3003 	add	r3, pc, r3
  495824:	ebfb6ed5 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  495828:	e5943058 	ldr	r3, [r4, #88]
  49582c:	e5132004 	ldr	r2, [r3, #-4]
  495830:	e1150002 	tst	r5, r2
  495834:	1a000006 	bne	495854 <_ZN13CCustomCullerD1Ev+0x94>
  495838:	e5942054 	ldr	r2, [r4, #84]
  49583c:	e594105c 	ldr	r1, [r4, #92]
  495840:	e0623003 	rsb	r3, r2, r3
  495844:	e0622001 	rsb	r2, r2, r1
  495848:	e1a03143 	asr	r3, r3, #2
  49584c:	e1530142 	cmp	r3, r2, asr #2
  495850:	9a00001d 	bls	4958cc <_ZN13CCustomCullerD1Ev+0x10c>
  495854:	e59f00a8 	ldr	r0, [pc, #168]	; 495904 <_ZN13CCustomCullerD1Ev+0x144>
  495858:	e3001269 	movw	r1, #617	; 0x269
  49585c:	e59f20a4 	ldr	r2, [pc, #164]	; 495908 <_ZN13CCustomCullerD1Ev+0x148>
  495860:	e59f30a4 	ldr	r3, [pc, #164]	; 49590c <_ZN13CCustomCullerD1Ev+0x14c>
  495864:	e08f0000 	add	r0, pc, r0
  495868:	e08f2002 	add	r2, pc, r2
  49586c:	e08f3003 	add	r3, pc, r3
  495870:	ebfb6ec2 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  495874:	e5940054 	ldr	r0, [r4, #84]
  495878:	e3500000 	cmp	r0, #0	; 0x0
  49587c:	0a000000 	beq	495884 <_ZN13CCustomCullerD1Ev+0xc4>
  495880:	ebfbdb77 	bl	38c664 <_ZdlPv>
  495884:	e5940048 	ldr	r0, [r4, #72]
  495888:	e3500000 	cmp	r0, #0	; 0x0
  49588c:	0a000000 	beq	495894 <_ZN13CCustomCullerD1Ev+0xd4>
  495890:	ebfbdb19 	bl	38c4fc <_Z10GlitchFreePv>
  495894:	e594003c 	ldr	r0, [r4, #60]
  495898:	e3500000 	cmp	r0, #0	; 0x0
  49589c:	0a000000 	beq	4958a4 <_ZN13CCustomCullerD1Ev+0xe4>
  4958a0:	ebfbdb6f 	bl	38c664 <_ZdlPv>
  4958a4:	e5940030 	ldr	r0, [r4, #48]
  4958a8:	e3500000 	cmp	r0, #0	; 0x0
  4958ac:	0a000000 	beq	4958b4 <_ZN13CCustomCullerD1Ev+0xf4>
  4958b0:	ebfbdb6b 	bl	38c664 <_ZdlPv>
  4958b4:	e5940014 	ldr	r0, [r4, #20]
  4958b8:	e3500000 	cmp	r0, #0	; 0x0
  4958bc:	0a000000 	beq	4958c4 <_ZN13CCustomCullerD1Ev+0x104>
  4958c0:	ebfbcf45 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4958c4:	e1a00004 	mov	r0, r4
  4958c8:	e8bd8070 	pop	{r4, r5, r6, pc}
  4958cc:	e2840054 	add	r0, r4, #84	; 0x54
  4958d0:	ebfde2cb 	bl	40e404 <_ZNKSt6vectorIjSaIjEE4sizeEv>
  4958d4:	e5942060 	ldr	r2, [r4, #96]
  4958d8:	e212301f 	ands	r3, r2, #31	; 0x1f
  4958dc:	13a03001 	movne	r3, #1	; 0x1
  4958e0:	e08332a2 	add	r3, r3, r2, lsr #5
  4958e4:	e1500003 	cmp	r0, r3
  4958e8:	1affffd9 	bne	495854 <_ZN13CCustomCullerD1Ev+0x94>
  4958ec:	eaffffe0 	b	495874 <_ZN13CCustomCullerD1Ev+0xb4>
  4958f0:	009efcd8 	.word	0x009efcd8
  4958f4:	000013fc 	.word	0x000013fc
  4958f8:	00898d58 	.word	0x00898d58
  4958fc:	008a3c50 	.word	0x008a3c50
  495900:	00898da8 	.word	0x00898da8
  495904:	00898d0c 	.word	0x00898d0c
  495908:	008a3b80 	.word	0x008a3b80
  49590c:	00898d7c 	.word	0x00898d7c
