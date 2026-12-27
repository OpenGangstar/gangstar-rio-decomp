/* _ZN9Character28updateCoverMovementDirectionEf
 * Character::updateCoverMovementDirection(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10060
 * Address: 0x0056c748  Size: 0x1c8
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 10060
 * Status: analysis listing
 */

0056c748 <_ZN9Character28updateCoverMovementDirectionEf>:
  56c748:	e92d4070 	push	{r4, r5, r6, lr}
  56c74c:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  56c750:	e5d03557 	ldrb	r3, [r0, #1367]
  56c754:	ee081a10 	fmsr	s16, r1
  56c758:	e1a04000 	mov	r4, r0
  56c75c:	e3530000 	cmp	r3, #0	; 0x0
  56c760:	1a000039 	bne	56c84c <_ZN9Character28updateCoverMovementDirectionEf+0x104>
  56c764:	eddf7a67 	flds	s15, [pc, #412]
  56c768:	ee388a67 	fsubs	s16, s16, s15
  56c76c:	eddf9a66 	flds	s19, [pc, #408]
  56c770:	eef67a00 	fconsts	s15, #96
  56c774:	ee688a27 	fmuls	s17, s16, s15
  56c778:	ee180a90 	fmrs	r0, s17
  56c77c:	ebf812b1 	bl	371248 <_ZN3glf11GlobalsBaseD1Ev-0x300>
  56c780:	ee090a10 	fmsr	s18, r0
  56c784:	ee298a29 	fmuls	s16, s18, s19
  56c788:	ee180a90 	fmrs	r0, s17
  56c78c:	ebf811c0 	bl	370e94 <_ZN3glf11GlobalsBaseD1Ev-0x6b4>
  56c790:	e2843e59 	add	r3, r4, #1424	; 0x590
  56c794:	e2833008 	add	r3, r3, #8	; 0x8
  56c798:	edd35a00 	flds	s11, [r3]
  56c79c:	e2843e59 	add	r3, r4, #1424	; 0x590
  56c7a0:	e283300c 	add	r3, r3, #12	; 0xc
  56c7a4:	edd34a00 	flds	s9, [r3]
  56c7a8:	e2843e5a 	add	r3, r4, #1440	; 0x5a0
  56c7ac:	ed934a00 	flds	s8, [r3]
  56c7b0:	e2843d16 	add	r3, r4, #1408	; 0x580
  56c7b4:	edd32a00 	flds	s5, [r3]
  56c7b8:	e2843d16 	add	r3, r4, #1408	; 0x580
  56c7bc:	e2833004 	add	r3, r3, #4	; 0x4
  56c7c0:	ed933a00 	flds	s6, [r3]
  56c7c4:	ee686a25 	fmuls	s13, s16, s11
  56c7c8:	ee687a04 	fmuls	s15, s16, s8
  56c7cc:	ee010a90 	fmsr	s3, r0
  56c7d0:	ee586a24 	fmscs	s13, s16, s9
  56c7d4:	eeb05a67 	fcpys	s10, s15
  56c7d8:	ee597a25 	fmscs	s15, s18, s11
  56c7dc:	ee095a64 	fnmacs	s10, s18, s9
  56c7e0:	ee683a26 	fmuls	s7, s16, s13
  56c7e4:	eeb07a63 	fcpys	s14, s7
  56c7e8:	ee316aa1 	fadds	s12, s3, s3
  56c7ec:	ee197a05 	fmscs	s14, s18, s10
  56c7f0:	ee493a67 	fnmacs	s7, s18, s15
  56c7f4:	ee464a27 	fmacs	s9, s12, s15
  56c7f8:	eeb09a63 	fcpys	s18, s7
  56c7fc:	ee773a07 	fadds	s7, s14, s14
  56c800:	ee287a05 	fmuls	s14, s16, s10
  56c804:	ee465a05 	fmacs	s11, s12, s10
  56c808:	ee734aa4 	fadds	s9, s7, s9
  56c80c:	ee187a27 	fmscs	s14, s16, s15
  56c810:	ee399a09 	fadds	s18, s18, s18
  56c814:	ee627aa4 	fmuls	s15, s5, s9
  56c818:	ee064a26 	fmacs	s8, s12, s13
  56c81c:	ee795a25 	fadds	s11, s18, s11
  56c820:	ee437a65 	fnmacs	s15, s6, s11
  56c824:	ee377a07 	fadds	s14, s14, s14
  56c828:	ee374a04 	fadds	s8, s14, s8
  56c82c:	ee447a29 	fmacs	s15, s8, s19
  56c830:	eef47ae9 	fcmpes	s15, s19
  56c834:	eef1fa10 	fmstat
  56c838:	d3a03000 	movle	r3, #0	; 0x0
  56c83c:	c3a03001 	movgt	r3, #1	; 0x1
  56c840:	e5c43556 	strb	r3, [r4, #1366]
  56c844:	ecbd8b04 	vldmia	sp!, {d8-d9}
  56c848:	e8bd8070 	pop	{r4, r5, r6, pc}
  56c84c:	e2803e57 	add	r3, r0, #1392	; 0x570
  56c850:	e2833004 	add	r3, r3, #4	; 0x4
  56c854:	edd36a00 	flds	s13, [r3]
  56c858:	e2803e57 	add	r3, r0, #1392	; 0x570
  56c85c:	e2833008 	add	r3, r3, #8	; 0x8
  56c860:	ed937a00 	flds	s14, [r3]
  56c864:	e2803e57 	add	r3, r0, #1392	; 0x570
  56c868:	e283300c 	add	r3, r3, #12	; 0xc
  56c86c:	edd37a00 	flds	s15, [r3]
  56c870:	ee163a90 	fmrs	r3, s13
  56c874:	e5803580 	str	r3, [r0, #1408]
  56c878:	ee173a10 	fmrs	r3, s14
  56c87c:	e5803584 	str	r3, [r0, #1412]
  56c880:	ee173a90 	fmrs	r3, s15
  56c884:	e5803588 	str	r3, [r0, #1416]
  56c888:	ebfe5345 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  56c88c:	ebfe5dc9 	bl	503fb8 <_ZNK13CameraManager9getCameraEv>
  56c890:	e5903000 	ldr	r3, [r0]
  56c894:	e1a0e00f 	mov	lr, pc
  56c898:	e593f104 	ldr	pc, [r3, #260]
  56c89c:	e1a05000 	mov	r5, r0
  56c8a0:	ebfe533f 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  56c8a4:	ebfe5dc3 	bl	503fb8 <_ZNK13CameraManager9getCameraEv>
  56c8a8:	e5903000 	ldr	r3, [r0]
  56c8ac:	e1a0e00f 	mov	lr, pc
  56c8b0:	e593f0a4 	ldr	pc, [r3, #164]
  56c8b4:	edd56a02 	flds	s13, [r5, #8]
  56c8b8:	ed956a00 	flds	s12, [r5]
  56c8bc:	edd55a01 	flds	s11, [r5, #4]
  56c8c0:	edd07a00 	flds	s15, [r0]
  56c8c4:	ed907a01 	flds	s14, [r0, #4]
  56c8c8:	ee366a67 	fsubs	s12, s12, s15
  56c8cc:	edd07a02 	flds	s15, [r0, #8]
  56c8d0:	e2840e59 	add	r0, r4, #1424	; 0x590
  56c8d4:	e2800008 	add	r0, r0, #8	; 0x8
  56c8d8:	ee357ac7 	fsubs	s14, s11, s14
  56c8dc:	ee163a10 	fmrs	r3, s12
  56c8e0:	e5843598 	str	r3, [r4, #1432]
  56c8e4:	ee767ae7 	fsubs	s15, s13, s15
  56c8e8:	ee173a10 	fmrs	r3, s14
  56c8ec:	e584359c 	str	r3, [r4, #1436]
  56c8f0:	ee173a90 	fmrs	r3, s15
  56c8f4:	e58435a0 	str	r3, [r4, #1440]
  56c8f8:	ebfa1fb6 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  56c8fc:	e3a03000 	mov	r3, #0	; 0x0
  56c900:	e5c43557 	strb	r3, [r4, #1367]
  56c904:	eaffff96 	b	56c764 <_ZN9Character28updateCoverMovementDirectionEf+0x1c>
  56c908:	40490fdb 	.word	0x40490fdb
  56c90c:	00000000 	.word	0x00000000
