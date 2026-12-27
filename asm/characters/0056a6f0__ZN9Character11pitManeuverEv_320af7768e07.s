/* _ZN9Character11pitManeuverEv
 * Character::pitManeuver()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20138
 * Address: 0x0056a6f0  Size: 0x29c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 20138
 * Status: analysis listing
 */

0056a6f0 <_ZN9Character11pitManeuverEv>:
  56a6f0:	e92d4030 	push	{r4, r5, lr}
  56a6f4:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  56a6f8:	e1a04000 	mov	r4, r0
  56a6fc:	eddf7a9d 	flds	s15, [pc, #628]
  56a700:	e24dd084 	sub	sp, sp, #132	; 0x84
  56a704:	e1a01004 	mov	r1, r4
  56a708:	edcd7a1f 	fsts	s15, [sp, #124]
  56a70c:	edcd7a1d 	fsts	s15, [sp, #116]
  56a710:	edcd7a1e 	fsts	s15, [sp, #120]
  56a714:	e28d0068 	add	r0, sp, #104	; 0x68
  56a718:	e5943000 	ldr	r3, [r4]
  56a71c:	e1a0e00f 	mov	lr, pc
  56a720:	e593f06c 	ldr	pc, [r3, #108]
  56a724:	e5943960 	ldr	r3, [r4, #2400]
  56a728:	e28d005c 	add	r0, sp, #92	; 0x5c
  56a72c:	e1a01003 	mov	r1, r3
  56a730:	e5933000 	ldr	r3, [r3]
  56a734:	e1a0e00f 	mov	lr, pc
  56a738:	e593f06c 	ldr	pc, [r3, #108]
  56a73c:	ed9d7a1b 	flds	s14, [sp, #108]
  56a740:	eddd7a18 	flds	s15, [sp, #96]
  56a744:	ee777a67 	fsubs	s15, s14, s15
  56a748:	eddd6a1a 	flds	s13, [sp, #104]
  56a74c:	ed9d7a17 	flds	s14, [sp, #92]
  56a750:	ee677aa7 	fmuls	s15, s15, s15
  56a754:	ee367ac7 	fsubs	s14, s13, s14
  56a758:	eddd6a1c 	flds	s13, [sp, #112]
  56a75c:	ee477a07 	fmacs	s15, s14, s14
  56a760:	ed9d7a19 	flds	s14, [sp, #100]
  56a764:	ee367ac7 	fsubs	s14, s13, s14
  56a768:	ee477a07 	fmacs	s15, s14, s14
  56a76c:	ed9f7a82 	flds	s14, [pc, #520]
  56a770:	eef47ac7 	fcmpes	s15, s14
  56a774:	eef1fa10 	fmstat
  56a778:	ca00005c 	bgt	56a8f0 <_ZN9Character11pitManeuverEv+0x200>
  56a77c:	e5943960 	ldr	r3, [r4, #2400]
  56a780:	e28d5044 	add	r5, sp, #68	; 0x44
  56a784:	e1a00005 	mov	r0, r5
  56a788:	e1a01003 	mov	r1, r3
  56a78c:	e5933000 	ldr	r3, [r3]
  56a790:	e1a0e00f 	mov	lr, pc
  56a794:	e593f074 	ldr	pc, [r3, #116]
  56a798:	e1a00004 	mov	r0, r4
  56a79c:	eb00a3a9 	bl	593648 <_ZNK9Character18getDrivingManeuverEv>
  56a7a0:	e3500002 	cmp	r0, #2	; 0x2
  56a7a4:	0a000069 	beq	56a950 <_ZN9Character11pitManeuverEv+0x260>
  56a7a8:	e5943960 	ldr	r3, [r4, #2400]
  56a7ac:	e28d002c 	add	r0, sp, #44	; 0x2c
  56a7b0:	e1a01003 	mov	r1, r3
  56a7b4:	e5933000 	ldr	r3, [r3]
  56a7b8:	e1a0e00f 	mov	lr, pc
  56a7bc:	e593f06c 	ldr	pc, [r3, #108]
  56a7c0:	eddf7a6e 	flds	s15, [pc, #440]
  56a7c4:	ed9d7a11 	flds	s14, [sp, #68]
  56a7c8:	eddd8a0b 	flds	s17, [sp, #44]
  56a7cc:	ed9d9a0c 	flds	s18, [sp, #48]
  56a7d0:	ee478a27 	fmacs	s17, s14, s15
  56a7d4:	ed9d8a0d 	flds	s16, [sp, #52]
  56a7d8:	ed9d7a13 	flds	s14, [sp, #76]
  56a7dc:	e5943960 	ldr	r3, [r4, #2400]
  56a7e0:	e28d0020 	add	r0, sp, #32	; 0x20
  56a7e4:	e1a01003 	mov	r1, r3
  56a7e8:	e5933000 	ldr	r3, [r3]
  56a7ec:	ee078a27 	fmacs	s16, s14, s15
  56a7f0:	ed9d7a12 	flds	s14, [sp, #72]
  56a7f4:	ee079a27 	fmacs	s18, s14, s15
  56a7f8:	e1a0e00f 	mov	lr, pc
  56a7fc:	e593f078 	ldr	pc, [r3, #120]
  56a800:	eddf7a5f 	flds	s15, [pc, #380]
  56a804:	ed9d7a0a 	flds	s14, [sp, #40]
  56a808:	e5943000 	ldr	r3, [r4]
  56a80c:	e28d0014 	add	r0, sp, #20	; 0x14
  56a810:	e1a01004 	mov	r1, r4
  56a814:	ee078a67 	fnmacs	s16, s14, s15
  56a818:	ed9d7a08 	flds	s14, [sp, #32]
  56a81c:	ee478a67 	fnmacs	s17, s14, s15
  56a820:	ed9d7a09 	flds	s14, [sp, #36]
  56a824:	ed8d8a1f 	fsts	s16, [sp, #124]
  56a828:	ee079a67 	fnmacs	s18, s14, s15
  56a82c:	edcd8a1d 	fsts	s17, [sp, #116]
  56a830:	ed8d9a1e 	fsts	s18, [sp, #120]
  56a834:	e1a0e00f 	mov	lr, pc
  56a838:	e593f06c 	ldr	pc, [r3, #108]
  56a83c:	ed9d7a06 	flds	s14, [sp, #24]
  56a840:	eddd7a1e 	flds	s15, [sp, #120]
  56a844:	ee777a67 	fsubs	s15, s14, s15
  56a848:	eddd6a05 	flds	s13, [sp, #20]
  56a84c:	ed9d7a1d 	flds	s14, [sp, #116]
  56a850:	ee677aa7 	fmuls	s15, s15, s15
  56a854:	ee367ac7 	fsubs	s14, s13, s14
  56a858:	eddd6a07 	flds	s13, [sp, #28]
  56a85c:	ee477a07 	fmacs	s15, s14, s14
  56a860:	ed9d7a1f 	flds	s14, [sp, #124]
  56a864:	ee367ac7 	fsubs	s14, s13, s14
  56a868:	ee477a07 	fmacs	s15, s14, s14
  56a86c:	ed9f7a45 	flds	s14, [pc, #276]
  56a870:	eef47ac7 	fcmpes	s15, s14
  56a874:	eef1fa10 	fmstat
  56a878:	81a00004 	movhi	r0, r4
  56a87c:	828d1074 	addhi	r1, sp, #116	; 0x74
  56a880:	8a000011 	bhi	56a8cc <_ZN9Character11pitManeuverEv+0x1dc>
  56a884:	e5943960 	ldr	r3, [r4, #2400]
  56a888:	e1a00003 	mov	r0, r3
  56a88c:	e5933000 	ldr	r3, [r3]
  56a890:	e1a0e00f 	mov	lr, pc
  56a894:	e593f140 	ldr	pc, [r3, #320]
  56a898:	e2503000 	subs	r3, r0, #0	; 0x0
  56a89c:	0a000028 	beq	56a944 <_ZN9Character11pitManeuverEv+0x254>
  56a8a0:	e594276c 	ldr	r2, [r4, #1900]
  56a8a4:	e1530002 	cmp	r3, r2
  56a8a8:	0a000025 	beq	56a944 <_ZN9Character11pitManeuverEv+0x254>
  56a8ac:	e28d5008 	add	r5, sp, #8	; 0x8
  56a8b0:	e1a01003 	mov	r1, r3
  56a8b4:	e1a00005 	mov	r0, r5
  56a8b8:	e5933000 	ldr	r3, [r3]
  56a8bc:	e1a0e00f 	mov	lr, pc
  56a8c0:	e593f06c 	ldr	pc, [r3, #108]
  56a8c4:	e1a00004 	mov	r0, r4
  56a8c8:	e1a01005 	mov	r1, r5
  56a8cc:	e3a02064 	mov	r2, #100	; 0x64
  56a8d0:	e3a03001 	mov	r3, #1	; 0x1
  56a8d4:	e3a0c000 	mov	ip, #0	; 0x0
  56a8d8:	e58dc004 	str	ip, [sp, #4]
  56a8dc:	e58dc000 	str	ip, [sp]
  56a8e0:	eb001a83 	bl	5712f4 <_ZN9Character14setDestinationERKN6glitch4core8vector3dIfEEibbb>
  56a8e4:	e28dd084 	add	sp, sp, #132	; 0x84
  56a8e8:	ecbd8b04 	vldmia	sp!, {d8-d9}
  56a8ec:	e8bd8030 	pop	{r4, r5, pc}
  56a8f0:	e5943960 	ldr	r3, [r4, #2400]
  56a8f4:	e28d0050 	add	r0, sp, #80	; 0x50
  56a8f8:	e1a01003 	mov	r1, r3
  56a8fc:	e5933000 	ldr	r3, [r3]
  56a900:	e1a0e00f 	mov	lr, pc
  56a904:	e593f06c 	ldr	pc, [r3, #108]
  56a908:	e1a00004 	mov	r0, r4
  56a90c:	e28d1074 	add	r1, sp, #116	; 0x74
  56a910:	e3a02064 	mov	r2, #100	; 0x64
  56a914:	e3a03001 	mov	r3, #1	; 0x1
  56a918:	eddd7a14 	flds	s15, [sp, #80]
  56a91c:	e3a0c000 	mov	ip, #0	; 0x0
  56a920:	edcd7a1d 	fsts	s15, [sp, #116]
  56a924:	e58dc004 	str	ip, [sp, #4]
  56a928:	eddd7a15 	flds	s15, [sp, #84]
  56a92c:	e58dc000 	str	ip, [sp]
  56a930:	edcd7a1e 	fsts	s15, [sp, #120]
  56a934:	eddd7a16 	flds	s15, [sp, #88]
  56a938:	edcd7a1f 	fsts	s15, [sp, #124]
  56a93c:	eb001a6c 	bl	5712f4 <_ZN9Character14setDestinationERKN6glitch4core8vector3dIfEEibbb>
  56a940:	eaffffe7 	b	56a8e4 <_ZN9Character11pitManeuverEv+0x1f4>
  56a944:	e1a00004 	mov	r0, r4
  56a948:	eb00a342 	bl	593658 <_ZN9Character20clearDrivingManeuverEv>
  56a94c:	eaffffe4 	b	56a8e4 <_ZN9Character11pitManeuverEv+0x1f4>
  56a950:	e1a01005 	mov	r1, r5
  56a954:	e28d0038 	add	r0, sp, #56	; 0x38
  56a958:	ebfea4ff 	bl	513d5c <_ZNK6glitch4core8vector3dIfEngEv>
  56a95c:	eddd7a0e 	flds	s15, [sp, #56]
  56a960:	edcd7a11 	fsts	s15, [sp, #68]
  56a964:	eddd7a0f 	flds	s15, [sp, #60]
  56a968:	edcd7a12 	fsts	s15, [sp, #72]
  56a96c:	eddd7a10 	flds	s15, [sp, #64]
  56a970:	edcd7a13 	fsts	s15, [sp, #76]
  56a974:	eaffff8b 	b	56a7a8 <_ZN9Character11pitManeuverEv+0xb8>
  56a978:	00000000 	.word	0x00000000
  56a97c:	4a742400 	.word	0x4a742400
  56a980:	437a0000 	.word	0x437a0000
  56a984:	43160000 	.word	0x43160000
  56a988:	48742400 	.word	0x48742400
