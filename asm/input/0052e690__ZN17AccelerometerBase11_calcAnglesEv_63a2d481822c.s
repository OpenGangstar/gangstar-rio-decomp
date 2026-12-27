/* _ZN17AccelerometerBase11_calcAnglesEv
 * AccelerometerBase::_calcAngles()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31402
 * Address: 0x0052e690  Size: 0x170
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:AccelerometerBase
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31402
 * Status: analysis listing
 */

0052e690 <_ZN17AccelerometerBase11_calcAnglesEv>:
  52e690:	e92d4010 	push	{r4, lr}
  52e694:	ed907a01 	flds	s14, [r0, #4]
  52e698:	eeb06ac7 	fabss	s12, s14
  52e69c:	eddf6a54 	flds	s13, [pc, #336]
  52e6a0:	edd07a0e 	flds	s15, [r0, #56]
  52e6a4:	e1a04000 	mov	r4, r0
  52e6a8:	edc07a0d 	fsts	s15, [r0, #52]
  52e6ac:	eeb46ae6 	fcmpes	s12, s13
  52e6b0:	eef1fa10 	fmstat
  52e6b4:	5a000022 	bpl	52e744 <_ZN17AccelerometerBase11_calcAnglesEv+0xb4>
  52e6b8:	eef57ac0 	fcmpezs	s15
  52e6bc:	ed9f7a4d 	flds	s14, [pc, #308]
  52e6c0:	eddf7a4d 	flds	s15, [pc, #308]
  52e6c4:	eddf6a4a 	flds	s13, [pc, #296]
  52e6c8:	eef1fa10 	fmstat
  52e6cc:	cef07a47 	fcpysgt	s15, s14
  52e6d0:	edc07a0e 	fsts	s15, [r0, #56]
  52e6d4:	ed947a02 	flds	s14, [r4, #8]
  52e6d8:	eeb06ac7 	fabss	s12, s14
  52e6dc:	edd47a10 	flds	s15, [r4, #64]
  52e6e0:	edc47a0f 	fsts	s15, [r4, #60]
  52e6e4:	eeb46ae6 	fcmpes	s12, s13
  52e6e8:	eef1fa10 	fmstat
  52e6ec:	5a000025 	bpl	52e788 <_ZN17AccelerometerBase11_calcAnglesEv+0xf8>
  52e6f0:	eef57ac0 	fcmpezs	s15
  52e6f4:	ed9f7a3f 	flds	s14, [pc, #252]
  52e6f8:	eddf7a3f 	flds	s15, [pc, #252]
  52e6fc:	eddf6a3c 	flds	s13, [pc, #240]
  52e700:	eef1fa10 	fmstat
  52e704:	cef07a47 	fcpysgt	s15, s14
  52e708:	ed947a03 	flds	s14, [r4, #12]
  52e70c:	eeb06ac7 	fabss	s12, s14
  52e710:	edc47a10 	fsts	s15, [r4, #64]
  52e714:	edd47a0e 	flds	s15, [r4, #56]
  52e718:	edc47a11 	fsts	s15, [r4, #68]
  52e71c:	eeb46ae6 	fcmpes	s12, s13
  52e720:	eef1fa10 	fmstat
  52e724:	5a000028 	bpl	52e7cc <_ZN17AccelerometerBase11_calcAnglesEv+0x13c>
  52e728:	eef57ac0 	fcmpezs	s15
  52e72c:	ed9f7a31 	flds	s14, [pc, #196]
  52e730:	eddf7a31 	flds	s15, [pc, #196]
  52e734:	eef1fa10 	fmstat
  52e738:	cef07a47 	fcpysgt	s15, s14
  52e73c:	edc47a12 	fsts	s15, [r4, #72]
  52e740:	e8bd8010 	pop	{r4, pc}
  52e744:	eeb76ac7 	fcvtds	d6, s14
  52e748:	edd07a02 	flds	s15, [r0, #8]
  52e74c:	ec532b16 	vmov	r2, r3, d6
  52e750:	eeb76ae7 	fcvtds	d6, s15
  52e754:	ec510b16 	vmov	r0, r1, d6
  52e758:	ebf907b1 	bl	370624 <_ZN3glf11GlobalsBaseD1Ev-0xf24>
  52e75c:	ed947a02 	flds	s14, [r4, #8]
  52e760:	ec410b16 	vmov	d6, r0, r1
  52e764:	eef77bc6 	fcvtsd	s15, d6
  52e768:	eddf6a21 	flds	s13, [pc, #132]
  52e76c:	eeb06ac7 	fabss	s12, s14
  52e770:	edc47a0e 	fsts	s15, [r4, #56]
  52e774:	edd47a10 	flds	s15, [r4, #64]
  52e778:	edc47a0f 	fsts	s15, [r4, #60]
  52e77c:	eeb46ae6 	fcmpes	s12, s13
  52e780:	eef1fa10 	fmstat
  52e784:	4affffd9 	bmi	52e6f0 <_ZN17AccelerometerBase11_calcAnglesEv+0x60>
  52e788:	eeb76ac7 	fcvtds	d6, s14
  52e78c:	edd47a03 	flds	s15, [r4, #12]
  52e790:	ec532b16 	vmov	r2, r3, d6
  52e794:	eeb76ae7 	fcvtds	d6, s15
  52e798:	ec510b16 	vmov	r0, r1, d6
  52e79c:	ebf907a0 	bl	370624 <_ZN3glf11GlobalsBaseD1Ev-0xf24>
  52e7a0:	ed947a03 	flds	s14, [r4, #12]
  52e7a4:	ec410b16 	vmov	d6, r0, r1
  52e7a8:	eef77bc6 	fcvtsd	s15, d6
  52e7ac:	eddf6a10 	flds	s13, [pc, #64]
  52e7b0:	eeb06ac7 	fabss	s12, s14
  52e7b4:	edc47a10 	fsts	s15, [r4, #64]
  52e7b8:	edd47a0e 	flds	s15, [r4, #56]
  52e7bc:	edc47a11 	fsts	s15, [r4, #68]
  52e7c0:	eeb46ae6 	fcmpes	s12, s13
  52e7c4:	eef1fa10 	fmstat
  52e7c8:	4affffd6 	bmi	52e728 <_ZN17AccelerometerBase11_calcAnglesEv+0x98>
  52e7cc:	eeb76ac7 	fcvtds	d6, s14
  52e7d0:	edd47a01 	flds	s15, [r4, #4]
  52e7d4:	ec532b16 	vmov	r2, r3, d6
  52e7d8:	eeb76ae7 	fcvtds	d6, s15
  52e7dc:	ec510b16 	vmov	r0, r1, d6
  52e7e0:	ebf9078f 	bl	370624 <_ZN3glf11GlobalsBaseD1Ev-0xf24>
  52e7e4:	ec410b16 	vmov	d6, r0, r1
  52e7e8:	eef77bc6 	fcvtsd	s15, d6
  52e7ec:	edc47a12 	fsts	s15, [r4, #72]
  52e7f0:	e8bd8010 	pop	{r4, pc}
  52e7f4:	3a83126f 	.word	0x3a83126f
  52e7f8:	3fc90fdb 	.word	0x3fc90fdb
  52e7fc:	bfc90fdb 	.word	0xbfc90fdb
