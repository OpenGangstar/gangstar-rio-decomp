/* _ZN7Vehicle16resetPreviousPosEv
 * Vehicle::resetPreviousPos()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18312
 * Address: 0x0062a690  Size: 0xf8
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 18312
 * Status: analysis listing
 */

0062a690 <_ZN7Vehicle16resetPreviousPosEv>:
  62a690:	e92d4010 	push	{r4, lr}
  62a694:	e5903024 	ldr	r3, [r0, #36]
  62a698:	e1a04000 	mov	r4, r0
  62a69c:	e3530000 	cmp	r3, #0	; 0x0
  62a6a0:	0a00002a 	beq	62a750 <_ZN7Vehicle16resetPreviousPosEv+0xc0>
  62a6a4:	e1a00003 	mov	r0, r3
  62a6a8:	e5933000 	ldr	r3, [r3]
  62a6ac:	e1a0e00f 	mov	lr, pc
  62a6b0:	e593f050 	ldr	pc, [r3, #80]
  62a6b4:	edd45a5f 	flds	s11, [r4, #380]
  62a6b8:	ed946a5e 	flds	s12, [r4, #376]
  62a6bc:	edd46a60 	flds	s13, [r4, #384]
  62a6c0:	e5943184 	ldr	r3, [r4, #388]
  62a6c4:	ed9f7a2b 	flds	s14, [pc, #172]
  62a6c8:	edd07a04 	flds	s15, [r0, #16]
  62a6cc:	ee657aa7 	fmuls	s15, s11, s15
  62a6d0:	edd04a00 	flds	s9, [r0]
  62a6d4:	ed905a08 	flds	s10, [r0, #32]
  62a6d8:	ee467a24 	fmacs	s15, s12, s9
  62a6dc:	ee467a85 	fmacs	s15, s13, s10
  62a6e0:	edc47a45 	fsts	s15, [r4, #276]
  62a6e4:	edd07a05 	flds	s15, [r0, #20]
  62a6e8:	ee657aa7 	fmuls	s15, s11, s15
  62a6ec:	edd04a01 	flds	s9, [r0, #4]
  62a6f0:	ed905a09 	flds	s10, [r0, #36]
  62a6f4:	ee467a24 	fmacs	s15, s12, s9
  62a6f8:	ee467a85 	fmacs	s15, s13, s10
  62a6fc:	edc47a46 	fsts	s15, [r4, #280]
  62a700:	edd07a06 	flds	s15, [r0, #24]
  62a704:	ee657aa7 	fmuls	s15, s11, s15
  62a708:	ed905a02 	flds	s10, [r0, #8]
  62a70c:	edd05a0a 	flds	s11, [r0, #40]
  62a710:	ee467a05 	fmacs	s15, s12, s10
  62a714:	ee467aa5 	fmacs	s15, s13, s11
  62a718:	edc47a47 	fsts	s15, [r4, #284]
  62a71c:	edd37a09 	flds	s15, [r3, #36]
  62a720:	edd36a03 	flds	s13, [r3, #12]
  62a724:	ee276a87 	fmuls	s12, s15, s14
  62a728:	edd37a04 	flds	s15, [r3, #16]
  62a72c:	ee666a87 	fmuls	s13, s13, s14
  62a730:	ee163a10 	fmrs	r3, s12
  62a734:	e58435c4 	str	r3, [r4, #1476]
  62a738:	ee677a87 	fmuls	s15, s15, s14
  62a73c:	ee163a90 	fmrs	r3, s13
  62a740:	e58435bc 	str	r3, [r4, #1468]
  62a744:	ee173a90 	fmrs	r3, s15
  62a748:	e58435c0 	str	r3, [r4, #1472]
  62a74c:	e8bd8010 	pop	{r4, pc}
  62a750:	e59f0024 	ldr	r0, [pc, #36]	; 62a77c <_ZN7Vehicle16resetPreviousPosEv+0xec>
  62a754:	e3a010a6 	mov	r1, #166	; 0xa6
  62a758:	e59f2020 	ldr	r2, [pc, #32]	; 62a780 <_ZN7Vehicle16resetPreviousPosEv+0xf0>
  62a75c:	e59f3020 	ldr	r3, [pc, #32]	; 62a784 <_ZN7Vehicle16resetPreviousPosEv+0xf4>
  62a760:	e08f0000 	add	r0, pc, r0
  62a764:	e08f2002 	add	r2, pc, r2
  62a768:	e08f3003 	add	r3, pc, r3
  62a76c:	ebf51b03 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  62a770:	e5943024 	ldr	r3, [r4, #36]
  62a774:	eaffffca 	b	62a6a4 <_ZN7Vehicle16resetPreviousPosEv+0x14>
  62a778:	42c80000 	.word	0x42c80000
  62a77c:	006ff634 	.word	0x006ff634
  62a780:	0072b56c 	.word	0x0072b56c
  62a784:	006ff668 	.word	0x006ff668
