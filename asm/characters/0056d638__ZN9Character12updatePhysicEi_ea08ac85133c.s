/* _ZN9Character12updatePhysicEi
 * Character::updatePhysic(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19219
 * Address: 0x0056d638  Size: 0xc44
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 19219
 * Status: analysis listing
 */

0056d638 <_ZN9Character12updatePhysicEi>:
  56d638:	e30038b8 	movw	r3, #2232	; 0x8b8
  56d63c:	e92d43f0 	push	{r4, r5, r6, r7, r8, r9, lr}
  56d640:	ed2d8b06 	vstmdb	sp!, {d8-d10}
  56d644:	e18320d0 	ldrd	r2, [r3, r0]
  56d648:	e3a08102 	mov	r8, #-2147483648	; 0x80000000
  56d64c:	e1a04000 	mov	r4, r0
  56d650:	e0020008 	and	r0, r2, r8
  56d654:	e3a09000 	mov	r9, #0	; 0x0
  56d658:	e3500102 	cmp	r0, #-2147483648	; 0x80000000
  56d65c:	e1a06001 	mov	r6, r1
  56d660:	e24dd0e4 	sub	sp, sp, #228	; 0xe4
  56d664:	e0031009 	and	r1, r3, r9
  56d668:	0a000197 	beq	56dccc <_ZN9Character12updatePhysicEi+0x694>
  56d66c:	e3a08000 	mov	r8, #0	; 0x0
  56d670:	e3a09001 	mov	r9, #1	; 0x1
  56d674:	e0020008 	and	r0, r2, r8
  56d678:	e0031009 	and	r1, r3, r9
  56d67c:	e3500000 	cmp	r0, #0	; 0x0
  56d680:	0a00018b 	beq	56dcb4 <_ZN9Character12updatePhysicEi+0x67c>
  56d684:	e5d4161f 	ldrb	r1, [r4, #1567]
  56d688:	e3510000 	cmp	r1, #0	; 0x0
  56d68c:	1a000185 	bne	56dca8 <_ZN9Character12updatePhysicEi+0x670>
  56d690:	e5941884 	ldr	r1, [r4, #2180]
  56d694:	e3510000 	cmp	r1, #0	; 0x0
  56d698:	0a000005 	beq	56d6b4 <_ZN9Character12updatePhysicEi+0x7c>
  56d69c:	e3a08c01 	mov	r8, #256	; 0x100
  56d6a0:	e3a09000 	mov	r9, #0	; 0x0
  56d6a4:	e0020008 	and	r0, r2, r8
  56d6a8:	e0031009 	and	r1, r3, r9
  56d6ac:	e3500c01 	cmp	r0, #256	; 0x100
  56d6b0:	0a000188 	beq	56dcd8 <_ZN9Character12updatePhysicEi+0x6a0>
  56d6b4:	e28d50bc 	add	r5, sp, #188	; 0xbc
  56d6b8:	e1a01004 	mov	r1, r4
  56d6bc:	e1a00005 	mov	r0, r5
  56d6c0:	e5943000 	ldr	r3, [r4]
  56d6c4:	e594702c 	ldr	r7, [r4, #44]
  56d6c8:	e1a0e00f 	mov	lr, pc
  56d6cc:	e593f06c 	ldr	pc, [r3, #108]
  56d6d0:	e5943000 	ldr	r3, [r4]
  56d6d4:	e1a00004 	mov	r0, r4
  56d6d8:	e1a0e00f 	mov	lr, pc
  56d6dc:	e593f0bc 	ldr	pc, [r3, #188]
  56d6e0:	e1a01005 	mov	r1, r5
  56d6e4:	edd07a02 	flds	s15, [r0, #8]
  56d6e8:	e1a03000 	mov	r3, r0
  56d6ec:	ed937a05 	flds	s14, [r3, #20]
  56d6f0:	ee777a67 	fsubs	s15, s14, s15
  56d6f4:	e3a03000 	mov	r3, #0	; 0x0
  56d6f8:	e1a00007 	mov	r0, r7
  56d6fc:	ee172a90 	fmrs	r2, s15
  56d700:	eddf7aee 	flds	s15, [pc, #952]
  56d704:	edcd7a00 	fsts	s15, [sp]
  56d708:	ebf9a644 	bl	3d7020 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfif>
  56d70c:	e594302c 	ldr	r3, [r4, #44]
  56d710:	e584087c 	str	r0, [r4, #2172]
  56d714:	e5d3202c 	ldrb	r2, [r3, #44]
  56d718:	e3520000 	cmp	r2, #0	; 0x0
  56d71c:	0a000049 	beq	56d848 <_ZN9Character12updatePhysicEi+0x210>
  56d720:	e5932094 	ldr	r2, [r3, #148]
  56d724:	ed929a96 	flds	s18, [r2, #600]
  56d728:	ed8d9a1d 	fsts	s18, [sp, #116]
  56d72c:	edd28a97 	flds	s17, [r2, #604]
  56d730:	edcd8a1e 	fsts	s17, [sp, #120]
  56d734:	edd27a98 	flds	s15, [r2, #608]
  56d738:	eeb17a67 	fnegs	s14, s15
  56d73c:	edcd7a1f 	fsts	s15, [sp, #124]
  56d740:	e5933094 	ldr	r3, [r3, #148]
  56d744:	edd37a0c 	flds	s15, [r3, #48]
  56d748:	eeb47ae7 	fcmpes	s14, s15
  56d74c:	eef1fa10 	fmstat
  56d750:	da000005 	ble	56d76c <_ZN9Character12updatePhysicEi+0x134>
  56d754:	edd37a0a 	flds	s15, [r3, #40]
  56d758:	edcd7a1d 	fsts	s15, [sp, #116]
  56d75c:	edd37a0b 	flds	s15, [r3, #44]
  56d760:	edcd7a1e 	fsts	s15, [sp, #120]
  56d764:	edd37a0c 	flds	s15, [r3, #48]
  56d768:	edcd7a1f 	fsts	s15, [sp, #124]
  56d76c:	e5943000 	ldr	r3, [r4]
  56d770:	e1a00004 	mov	r0, r4
  56d774:	e1a0e00f 	mov	lr, pc
  56d778:	e593f08c 	ldr	pc, [r3, #140]
  56d77c:	e5943000 	ldr	r3, [r4]
  56d780:	ed9f8ace 	flds	s16, [pc, #824]
  56d784:	edd09a15 	flds	s19, [r0, #84]
  56d788:	e1a00004 	mov	r0, r4
  56d78c:	e1a0e00f 	mov	lr, pc
  56d790:	e593f08c 	ldr	pc, [r3, #140]
  56d794:	ed90aa16 	flds	s20, [r0, #88]
  56d798:	e28d0074 	add	r0, sp, #116	; 0x74
  56d79c:	ed8d8a1f 	fsts	s16, [sp, #124]
  56d7a0:	ebfa1c0c 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  56d7a4:	ed9d7a1e 	flds	s14, [sp, #120]
  56d7a8:	ee6a7a07 	fmuls	s15, s20, s14
  56d7ac:	eddd6a1d 	flds	s13, [sp, #116]
  56d7b0:	ed9d6a1f 	flds	s12, [sp, #124]
  56d7b4:	ee467aa9 	fmacs	s15, s13, s19
  56d7b8:	ee467a08 	fmacs	s15, s12, s16
  56d7bc:	eef47ac8 	fcmpes	s15, s16
  56d7c0:	eef1fa10 	fmstat
  56d7c4:	4a0001be 	bmi	56dec4 <_ZN9Character12updatePhysicEi+0x88c>
  56d7c8:	e5943000 	ldr	r3, [r4]
  56d7cc:	e1a00004 	mov	r0, r4
  56d7d0:	e1a0e00f 	mov	lr, pc
  56d7d4:	e593f08c 	ldr	pc, [r3, #140]
  56d7d8:	e5943000 	ldr	r3, [r4]
  56d7dc:	e1a05000 	mov	r5, r0
  56d7e0:	e1a00004 	mov	r0, r4
  56d7e4:	e1a0e00f 	mov	lr, pc
  56d7e8:	e593f08c 	ldr	pc, [r3, #140]
  56d7ec:	e5953000 	ldr	r3, [r5]
  56d7f0:	e3530000 	cmp	r3, #0	; 0x0
  56d7f4:	ed907a15 	flds	s14, [r0, #84]
  56d7f8:	edd07a16 	flds	s15, [r0, #88]
  56d7fc:	0a00000e 	beq	56d83c <_ZN9Character12updatePhysicEi+0x204>
  56d800:	ee788aa7 	fadds	s17, s17, s15
  56d804:	ee687aa8 	fmuls	s15, s17, s17
  56d808:	ee399a07 	fadds	s18, s18, s14
  56d80c:	ee497a09 	fmacs	s15, s18, s18
  56d810:	eef57ac0 	fcmpezs	s15
  56d814:	eef1fa10 	fmstat
  56d818:	da000005 	ble	56d834 <_ZN9Character12updatePhysicEi+0x1fc>
  56d81c:	e1d530b4 	ldrh	r3, [r5, #4]
  56d820:	e3130b01 	tst	r3, #1024	; 0x400
  56d824:	0ddf7aa5 	fldseq	s15, [pc, #660]
  56d828:	03833b01 	orreq	r3, r3, #1024	; 0x400
  56d82c:	0dc57a28 	fstseq	s15, [r5, #160]
  56d830:	01c530b4 	strheq	r3, [r5, #4]
  56d834:	ed859a15 	fsts	s18, [r5, #84]
  56d838:	edc58a16 	fsts	s17, [r5, #88]
  56d83c:	e594302c 	ldr	r3, [r4, #44]
  56d840:	e3a02000 	mov	r2, #0	; 0x0
  56d844:	e5c3202c 	strb	r2, [r3, #44]
  56d848:	e5d436cc 	ldrb	r3, [r4, #1740]
  56d84c:	e3530000 	cmp	r3, #0	; 0x0
  56d850:	0a000053 	beq	56d9a4 <_ZN9Character12updatePhysicEi+0x36c>
  56d854:	eef67a00 	fconsts	s15, #96
  56d858:	e594302c 	ldr	r3, [r4, #44]
  56d85c:	e5932094 	ldr	r2, [r3, #148]
  56d860:	ed927a0c 	flds	s14, [r2, #48]
  56d864:	eeb47ae7 	fcmpes	s14, s15
  56d868:	eef1fa10 	fmstat
  56d86c:	5a00004c 	bpl	56d9a4 <_ZN9Character12updatePhysicEi+0x36c>
  56d870:	e5d4366a 	ldrb	r3, [r4, #1642]
  56d874:	e3530000 	cmp	r3, #0	; 0x0
  56d878:	1a000049 	bne	56d9a4 <_ZN9Character12updatePhysicEi+0x36c>
  56d87c:	edd29a0a 	flds	s19, [r2, #40]
  56d880:	e1a00004 	mov	r0, r4
  56d884:	edcd9a1d 	fsts	s19, [sp, #116]
  56d888:	ed929a0b 	flds	s18, [r2, #44]
  56d88c:	e5943000 	ldr	r3, [r4]
  56d890:	ed8d9a1e 	fsts	s18, [sp, #120]
  56d894:	edd27a0c 	flds	s15, [r2, #48]
  56d898:	edcd7a1f 	fsts	s15, [sp, #124]
  56d89c:	e1a0e00f 	mov	lr, pc
  56d8a0:	e593f08c 	ldr	pc, [r3, #140]
  56d8a4:	e5943000 	ldr	r3, [r4]
  56d8a8:	ed9f8a84 	flds	s16, [pc, #528]
  56d8ac:	ed90aa15 	flds	s20, [r0, #84]
  56d8b0:	e1a00004 	mov	r0, r4
  56d8b4:	e1a0e00f 	mov	lr, pc
  56d8b8:	e593f08c 	ldr	pc, [r3, #140]
  56d8bc:	edd0aa16 	flds	s21, [r0, #88]
  56d8c0:	e28d0074 	add	r0, sp, #116	; 0x74
  56d8c4:	ed8d8a1f 	fsts	s16, [sp, #124]
  56d8c8:	ebfa1bc2 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  56d8cc:	ed9d7a1e 	flds	s14, [sp, #120]
  56d8d0:	ee6a7a87 	fmuls	s15, s21, s14
  56d8d4:	eddd6a1d 	flds	s13, [sp, #116]
  56d8d8:	ed9d6a1f 	flds	s12, [sp, #124]
  56d8dc:	ee4a7a26 	fmacs	s15, s20, s13
  56d8e0:	ee467a08 	fmacs	s15, s12, s16
  56d8e4:	eef47ac8 	fcmpes	s15, s16
  56d8e8:	eef1fa10 	fmstat
  56d8ec:	5a00000f 	bpl	56d930 <_ZN9Character12updatePhysicEi+0x2f8>
  56d8f0:	ee268aa7 	fmuls	s16, s13, s15
  56d8f4:	e5943000 	ldr	r3, [r4]
  56d8f8:	e1a00004 	mov	r0, r4
  56d8fc:	ee678a87 	fmuls	s17, s15, s14
  56d900:	ed8d8a1d 	fsts	s16, [sp, #116]
  56d904:	ee266a27 	fmuls	s12, s12, s15
  56d908:	edcd8a1e 	fsts	s17, [sp, #120]
  56d90c:	ee3a8a48 	fsubs	s16, s20, s16
  56d910:	ed8d6a1f 	fsts	s12, [sp, #124]
  56d914:	e1a0e00f 	mov	lr, pc
  56d918:	e593f08c 	ldr	pc, [r3, #140]
  56d91c:	e28d10d0 	add	r1, sp, #208	; 0xd0
  56d920:	ee7a8ae8 	fsubs	s17, s21, s17
  56d924:	ed8d8a34 	fsts	s16, [sp, #208]
  56d928:	edcd8a35 	fsts	s17, [sp, #212]
  56d92c:	ebfac592 	bl	41ef7c <_ZN6b2Body17SetLinearVelocityERK6b2Vec2>
  56d930:	e5943000 	ldr	r3, [r4]
  56d934:	e1a00004 	mov	r0, r4
  56d938:	e1a0e00f 	mov	lr, pc
  56d93c:	e593f08c 	ldr	pc, [r3, #140]
  56d940:	e5943000 	ldr	r3, [r4]
  56d944:	e1a05000 	mov	r5, r0
  56d948:	e1a00004 	mov	r0, r4
  56d94c:	e1a0e00f 	mov	lr, pc
  56d950:	e593f08c 	ldr	pc, [r3, #140]
  56d954:	e5953000 	ldr	r3, [r5]
  56d958:	e3530000 	cmp	r3, #0	; 0x0
  56d95c:	ed907a15 	flds	s14, [r0, #84]
  56d960:	edd07a16 	flds	s15, [r0, #88]
  56d964:	0a00000e 	beq	56d9a4 <_ZN9Character12updatePhysicEi+0x36c>
  56d968:	ee379a89 	fadds	s18, s15, s18
  56d96c:	ee697a09 	fmuls	s15, s18, s18
  56d970:	ee799a87 	fadds	s19, s19, s14
  56d974:	ee497aa9 	fmacs	s15, s19, s19
  56d978:	eef57ac0 	fcmpezs	s15
  56d97c:	eef1fa10 	fmstat
  56d980:	da000005 	ble	56d99c <_ZN9Character12updatePhysicEi+0x364>
  56d984:	e1d530b4 	ldrh	r3, [r5, #4]
  56d988:	e3130b01 	tst	r3, #1024	; 0x400
  56d98c:	0ddf7a4b 	fldseq	s15, [pc, #300]
  56d990:	03833b01 	orreq	r3, r3, #1024	; 0x400
  56d994:	0dc57a28 	fstseq	s15, [r5, #160]
  56d998:	01c530b4 	strheq	r3, [r5, #4]
  56d99c:	edc59a15 	fsts	s19, [r5, #84]
  56d9a0:	ed859a16 	fsts	s18, [r5, #88]
  56d9a4:	e28d00b0 	add	r0, sp, #176	; 0xb0
  56d9a8:	e1a01004 	mov	r1, r4
  56d9ac:	e5943000 	ldr	r3, [r4]
  56d9b0:	e1a0e00f 	mov	lr, pc
  56d9b4:	e593f06c 	ldr	pc, [r3, #108]
  56d9b8:	ed9d8a2c 	flds	s16, [sp, #176]
  56d9bc:	eeb08ac8 	fabss	s16, s16
  56d9c0:	eddf7a3f 	flds	s15, [pc, #252]
  56d9c4:	e5943000 	ldr	r3, [r4]
  56d9c8:	e28d00a4 	add	r0, sp, #164	; 0xa4
  56d9cc:	e1a01004 	mov	r1, r4
  56d9d0:	ee388a67 	fsubs	s16, s16, s15
  56d9d4:	e1a0e00f 	mov	lr, pc
  56d9d8:	e593f06c 	ldr	pc, [r3, #108]
  56d9dc:	eddd8a2a 	flds	s17, [sp, #168]
  56d9e0:	eeb58ac0 	fcmpezs	s16
  56d9e4:	eef1fa10 	fmstat
  56d9e8:	ca0000c0 	bgt	56dcf0 <_ZN9Character12updatePhysicEi+0x6b8>
  56d9ec:	eeb08ae8 	fabss	s16, s17
  56d9f0:	eddf7a33 	flds	s15, [pc, #204]
  56d9f4:	ee388a67 	fsubs	s16, s16, s15
  56d9f8:	eeb58ac0 	fcmpezs	s16
  56d9fc:	eef1fa10 	fmstat
  56da00:	ca0000fc 	bgt	56ddf8 <_ZN9Character12updatePhysicEi+0x7c0>
  56da04:	e5943024 	ldr	r3, [r4, #36]
  56da08:	e3530000 	cmp	r3, #0	; 0x0
  56da0c:	0a000147 	beq	56df30 <_ZN9Character12updatePhysicEi+0x8f8>
  56da10:	e1a00003 	mov	r0, r3
  56da14:	e5933000 	ldr	r3, [r3]
  56da18:	e1a0e00f 	mov	lr, pc
  56da1c:	e593f050 	ldr	pc, [r3, #80]
  56da20:	e28d500c 	add	r5, sp, #12	; 0xc
  56da24:	e1a01000 	mov	r1, r0
  56da28:	e1a00005 	mov	r0, r5
  56da2c:	eb00ad4d 	bl	598f68 <_ZSt22__uninitialized_move_aIPN12CharacterTab10ModuleInfoES2_13GameAllocatorIS1_EET0_T_S6_S5_RT1_+0xcf4>
  56da30:	e5d436cc 	ldrb	r3, [r4, #1740]
  56da34:	e3530000 	cmp	r3, #0	; 0x0
  56da38:	0a000071 	beq	56dc04 <_ZN9Character12updatePhysicEi+0x5cc>
  56da3c:	e5d43623 	ldrb	r3, [r4, #1571]
  56da40:	e3530000 	cmp	r3, #0	; 0x0
  56da44:	1a00006e 	bne	56dc04 <_ZN9Character12updatePhysicEi+0x5cc>
  56da48:	e5d43624 	ldrb	r3, [r4, #1572]
  56da4c:	e3530000 	cmp	r3, #0	; 0x0
  56da50:	1a00006b 	bne	56dc04 <_ZN9Character12updatePhysicEi+0x5cc>
  56da54:	e5d43669 	ldrb	r3, [r4, #1641]
  56da58:	e3530000 	cmp	r3, #0	; 0x0
  56da5c:	1a0000a0 	bne	56dce4 <_ZN9Character12updatePhysicEi+0x6ac>
  56da60:	ee076a90 	fmsr	s15, r6
  56da64:	eeb87ae7 	fsitos	s14, s15
  56da68:	e5943778 	ldr	r3, [r4, #1912]
  56da6c:	eddf7a15 	flds	s15, [pc, #84]
  56da70:	e3530003 	cmp	r3, #3	; 0x3
  56da74:	13530001 	cmpne	r3, #1	; 0x1
  56da78:	ee877a27 	fdivs	s14, s14, s15
  56da7c:	0a000149 	beq	56dfa8 <_ZN9Character12updatePhysicEi+0x970>
  56da80:	e3530004 	cmp	r3, #4	; 0x4
  56da84:	0a0001b8 	beq	56e16c <_ZN9Character12updatePhysicEi+0xb34>
  56da88:	e3530005 	cmp	r3, #5	; 0x5
  56da8c:	0a000145 	beq	56dfa8 <_ZN9Character12updatePhysicEi+0x970>
  56da90:	eddf7a0d 	flds	s15, [pc, #52]
  56da94:	ee276a27 	fmuls	s12, s14, s15
  56da98:	e2843d1b 	add	r3, r4, #1728	; 0x6c0
  56da9c:	e2842e52 	add	r2, r4, #1312	; 0x520
  56daa0:	e2833008 	add	r3, r3, #8	; 0x8
  56daa4:	e2822004 	add	r2, r2, #4	; 0x4
  56daa8:	edd37a00 	flds	s15, [r3]
  56daac:	edd26a00 	flds	s13, [r2]
  56dab0:	ee467a26 	fmacs	s15, s12, s13
  56dab4:	ee173a90 	fmrs	r3, s15
  56dab8:	e58436c8 	str	r3, [r4, #1736]
  56dabc:	ea000007 	b	56dae0 <_ZN9Character12updatePhysicEi+0x4a8>
  56dac0:	00000000 	.word	0x00000000
  56dac4:	47b79800 	.word	0x47b79800
  56dac8:	447a0000 	.word	0x447a0000
  56dacc:	c4f52a8f 	.word	0xc4f52a8f
  56dad0:	430c0000 	.word	0x430c0000
  56dad4:	00000000 	.word	0x00000000
  56dad8:	42480000 	.word	0x42480000
  56dadc:	42c80000 	.word	0x42c80000
  56dae0:	e1a00004 	mov	r0, r4
  56dae4:	ee278a27 	fmuls	s16, s14, s15
  56dae8:	ebffef64 	bl	569880 <_ZNK9Character9isInWaterEv>
  56daec:	ed9d9a11 	flds	s18, [sp, #68]
  56daf0:	e3500000 	cmp	r0, #0	; 0x0
  56daf4:	e1a00004 	mov	r0, r4
  56daf8:	02842e87 	addeq	r2, r4, #2160	; 0x870
  56dafc:	1d5f7a0d 	fldsne	s15, [pc, #-52]
  56db00:	1594302c 	ldrne	r3, [r4, #44]
  56db04:	0282200c 	addeq	r2, r2, #12	; 0xc
  56db08:	1dd38a02 	fldsne	s17, [r3, #8]
  56db0c:	0dd28a00 	fldseq	s17, [r2]
  56db10:	e3a03000 	mov	r3, #0	; 0x0
  56db14:	e5cd304c 	strb	r3, [sp, #76]
  56db18:	e5943000 	ldr	r3, [r4]
  56db1c:	1e788ae7 	fsubsne	s17, s17, s15
  56db20:	e1a0e00f 	mov	lr, pc
  56db24:	e593f0bc 	ldr	pc, [r3, #188]
  56db28:	e1a01000 	mov	r1, r0
  56db2c:	e28d005c 	add	r0, sp, #92	; 0x5c
  56db30:	e1a02001 	mov	r2, r1
  56db34:	e281100c 	add	r1, r1, #12	; 0xc
  56db38:	ebfa1b4c 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  56db3c:	eddd7a19 	flds	s15, [sp, #100]
  56db40:	ee399a27 	fadds	s18, s18, s15
  56db44:	e594302c 	ldr	r3, [r4, #44]
  56db48:	e5932094 	ldr	r2, [r3, #148]
  56db4c:	edd27a95 	flds	s15, [r2, #596]
  56db50:	ee399a08 	fadds	s18, s18, s16
  56db54:	eeb49ae7 	fcmpes	s18, s15
  56db58:	eef1fa10 	fmstat
  56db5c:	da000008 	ble	56db84 <_ZN9Character12updatePhysicEi+0x54c>
  56db60:	e2842d1b 	add	r2, r4, #1728	; 0x6c0
  56db64:	ed5f7a26 	flds	s15, [pc, #-152]
  56db68:	e2822008 	add	r2, r2, #8	; 0x8
  56db6c:	ed927a00 	flds	s14, [r2]
  56db70:	eeb47ae7 	fcmpes	s14, s15
  56db74:	eef1fa10 	fmstat
  56db78:	ceb08a67 	fcpysgt	s16, s15
  56db7c:	ce172a90 	fmrsgt	r2, s15
  56db80:	c58426c8 	strgt	r2, [r4, #1736]
  56db84:	eddd7a11 	flds	s15, [sp, #68]
  56db88:	ee787a27 	fadds	s15, s16, s15
  56db8c:	ed1f7a2f 	flds	s14, [pc, #-188]
  56db90:	e3a02000 	mov	r2, #0	; 0x0
  56db94:	e5cd204c 	strb	r2, [sp, #76]
  56db98:	ee377ac7 	fsubs	s14, s15, s14
  56db9c:	eef48ac7 	fcmpes	s17, s14
  56dba0:	eef1fa10 	fmstat
  56dba4:	45942778 	ldrmi	r2, [r4, #1912]
  56dba8:	5a000102 	bpl	56dfb8 <_ZN9Character12updatePhysicEi+0x980>
  56dbac:	e3520000 	cmp	r2, #0	; 0x0
  56dbb0:	13520008 	cmpne	r2, #8	; 0x8
  56dbb4:	1284606c 	addne	r6, r4, #108	; 0x6c
  56dbb8:	0a000158 	beq	56e120 <_ZN9Character12updatePhysicEi+0xae8>
  56dbbc:	e1a00006 	mov	r0, r6
  56dbc0:	e3a01007 	mov	r1, #7	; 0x7
  56dbc4:	ebfd7ded 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  56dbc8:	e3500000 	cmp	r0, #0	; 0x0
  56dbcc:	0a00015c 	beq	56e144 <_ZN9Character12updatePhysicEi+0xb0c>
  56dbd0:	e3a03006 	mov	r3, #6	; 0x6
  56dbd4:	e5843778 	str	r3, [r4, #1912]
  56dbd8:	e2843e6b 	add	r3, r4, #1712	; 0x6b0
  56dbdc:	eddd7a11 	flds	s15, [sp, #68]
  56dbe0:	e283300c 	add	r3, r3, #12	; 0xc
  56dbe4:	ee777a88 	fadds	s15, s15, s16
  56dbe8:	ed937a00 	flds	s14, [r3]
  56dbec:	e3a03000 	mov	r3, #0	; 0x0
  56dbf0:	e5cd304c 	strb	r3, [sp, #76]
  56dbf4:	ee378a48 	fsubs	s16, s14, s16
  56dbf8:	edcd7a11 	fsts	s15, [sp, #68]
  56dbfc:	ee182a10 	fmrs	r2, s16
  56dc00:	e58426bc 	str	r2, [r4, #1724]
  56dc04:	e5d43669 	ldrb	r3, [r4, #1641]
  56dc08:	e3530000 	cmp	r3, #0	; 0x0
  56dc0c:	1a000034 	bne	56dce4 <_ZN9Character12updatePhysicEi+0x6ac>
  56dc10:	e5940024 	ldr	r0, [r4, #36]
  56dc14:	e3500000 	cmp	r0, #0	; 0x0
  56dc18:	0a0000d8 	beq	56df80 <_ZN9Character12updatePhysicEi+0x948>
  56dc1c:	e1a01005 	mov	r1, r5
  56dc20:	eb04a797 	bl	697a84 <_ZN6glitch5scene10ISceneNode25setAbsoluteTransformationERKNS_4core8CMatrix4IfEE>
  56dc24:	e5940024 	ldr	r0, [r4, #36]
  56dc28:	e3500000 	cmp	r0, #0	; 0x0
  56dc2c:	0a0000c9 	beq	56df58 <_ZN9Character12updatePhysicEi+0x920>
  56dc30:	e3a01000 	mov	r1, #0	; 0x0
  56dc34:	eb04ac31 	bl	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  56dc38:	e5943000 	ldr	r3, [r4]
  56dc3c:	e1a00004 	mov	r0, r4
  56dc40:	e1a0e00f 	mov	lr, pc
  56dc44:	e593f08c 	ldr	pc, [r3, #140]
  56dc48:	e5943024 	ldr	r3, [r4, #36]
  56dc4c:	e3a02000 	mov	r2, #0	; 0x0
  56dc50:	ed5f7a5f 	flds	s15, [pc, #-380]
  56dc54:	e3530000 	cmp	r3, #0	; 0x0
  56dc58:	ed9d7a11 	flds	s14, [sp, #68]
  56dc5c:	e5cd204c 	strb	r2, [sp, #76]
  56dc60:	ee878a27 	fdivs	s16, s14, s15
  56dc64:	e1a05000 	mov	r5, r0
  56dc68:	0a0000a6 	beq	56df08 <_ZN9Character12updatePhysicEi+0x8d0>
  56dc6c:	e1a00003 	mov	r0, r3
  56dc70:	e5933000 	ldr	r3, [r3]
  56dc74:	e1a0e00f 	mov	lr, pc
  56dc78:	e593f050 	ldr	pc, [r3, #80]
  56dc7c:	ee181a10 	fmrs	r1, s16
  56dc80:	e28d2050 	add	r2, sp, #80	; 0x50
  56dc84:	e1a03000 	mov	r3, r0
  56dc88:	e1a00005 	mov	r0, r5
  56dc8c:	edd36a08 	flds	s13, [r3, #32]
  56dc90:	ed937a09 	flds	s14, [r3, #36]
  56dc94:	edd37a0a 	flds	s15, [r3, #40]
  56dc98:	edcd6a14 	fsts	s13, [sp, #80]
  56dc9c:	ed8d7a15 	fsts	s14, [sp, #84]
  56dca0:	edcd7a16 	fsts	s15, [sp, #88]
  56dca4:	eb0ff08f 	bl	969ee8 <_ZN6b2Body13SetTransformZEfPKf>
  56dca8:	e28dd0e4 	add	sp, sp, #228	; 0xe4
  56dcac:	ecbd8b06 	vldmia	sp!, {d8-d10}
  56dcb0:	e8bd83f0 	pop	{r4, r5, r6, r7, r8, r9, pc}
  56dcb4:	e3510001 	cmp	r1, #1	; 0x1
  56dcb8:	0afffffa 	beq	56dca8 <_ZN9Character12updatePhysicEi+0x670>
  56dcbc:	e5d4161f 	ldrb	r1, [r4, #1567]
  56dcc0:	e3510000 	cmp	r1, #0	; 0x0
  56dcc4:	0afffe71 	beq	56d690 <_ZN9Character12updatePhysicEi+0x58>
  56dcc8:	eafffff6 	b	56dca8 <_ZN9Character12updatePhysicEi+0x670>
  56dccc:	e3510000 	cmp	r1, #0	; 0x0
  56dcd0:	0afffff4 	beq	56dca8 <_ZN9Character12updatePhysicEi+0x670>
  56dcd4:	eafffe64 	b	56d66c <_ZN9Character12updatePhysicEi+0x34>
  56dcd8:	e3510000 	cmp	r1, #0	; 0x0
  56dcdc:	0afffff1 	beq	56dca8 <_ZN9Character12updatePhysicEi+0x670>
  56dce0:	eafffe73 	b	56d6b4 <_ZN9Character12updatePhysicEi+0x7c>
  56dce4:	e3a03000 	mov	r3, #0	; 0x0
  56dce8:	e5c43669 	strb	r3, [r4, #1641]
  56dcec:	eaffffc7 	b	56dc10 <_ZN9Character12updatePhysicEi+0x5d8>
  56dcf0:	e5943000 	ldr	r3, [r4]
  56dcf4:	e28d0098 	add	r0, sp, #152	; 0x98
  56dcf8:	e1a01004 	mov	r1, r4
  56dcfc:	e1a0e00f 	mov	lr, pc
  56dd00:	e593f06c 	ldr	pc, [r3, #108]
  56dd04:	ed9d7a26 	flds	s14, [sp, #152]
  56dd08:	eeb07ac7 	fabss	s14, s14
  56dd0c:	ed9f6bed 	vldr	d6, [pc, #948]	; 56e0c8 <_ZN9Character12updatePhysicEi+0xa90>
  56dd10:	eeb77ac7 	fcvtds	d7, s14
  56dd14:	ee377b46 	fsubd	d7, d7, d6
  56dd18:	eeb57bc0 	fcmpezd	d7
  56dd1c:	eef1fa10 	fmstat
  56dd20:	5affff31 	bpl	56d9ec <_ZN9Character12updatePhysicEi+0x3b4>
  56dd24:	e1a01004 	mov	r1, r4
  56dd28:	e5943000 	ldr	r3, [r4]
  56dd2c:	e28d008c 	add	r0, sp, #140	; 0x8c
  56dd30:	e1a0e00f 	mov	lr, pc
  56dd34:	e593f06c 	ldr	pc, [r3, #108]
  56dd38:	eddd7a24 	flds	s15, [sp, #144]
  56dd3c:	eef17a67 	fnegs	s15, s15
  56dd40:	ed9d7a25 	flds	s14, [sp, #148]
  56dd44:	e28d0074 	add	r0, sp, #116	; 0x74
  56dd48:	eeb17a47 	fnegs	s14, s14
  56dd4c:	edcd7a1e 	fsts	s15, [sp, #120]
  56dd50:	eddd7a23 	flds	s15, [sp, #140]
  56dd54:	eef17a67 	fnegs	s15, s15
  56dd58:	ed8d7a1f 	fsts	s14, [sp, #124]
  56dd5c:	edcd7a1d 	fsts	s15, [sp, #116]
  56dd60:	ebfa1a9c 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  56dd64:	e5943000 	ldr	r3, [r4]
  56dd68:	e1a00004 	mov	r0, r4
  56dd6c:	e1a0e00f 	mov	lr, pc
  56dd70:	e593f08c 	ldr	pc, [r3, #140]
  56dd74:	e5943000 	ldr	r3, [r4]
  56dd78:	e1a05000 	mov	r5, r0
  56dd7c:	e1a00004 	mov	r0, r4
  56dd80:	e1a0e00f 	mov	lr, pc
  56dd84:	e593f08c 	ldr	pc, [r3, #140]
  56dd88:	ed9d7a1d 	flds	s14, [sp, #116]
  56dd8c:	e5953000 	ldr	r3, [r5]
  56dd90:	eddd7a1e 	flds	s15, [sp, #120]
  56dd94:	e3530000 	cmp	r3, #0	; 0x0
  56dd98:	edd05a15 	flds	s11, [r0, #84]
  56dd9c:	ed905a16 	flds	s10, [r0, #88]
  56dda0:	0affff17 	beq	56da04 <_ZN9Character12updatePhysicEi+0x3cc>
  56dda4:	ee276a88 	fmuls	s12, s15, s16
  56dda8:	eddf6ac8 	flds	s13, [pc, #800]
  56ddac:	eec67a26 	fdivs	s15, s12, s13
  56ddb0:	ee276a08 	fmuls	s12, s14, s16
  56ddb4:	ee867a26 	fdivs	s14, s12, s13
  56ddb8:	ee777a85 	fadds	s15, s15, s10
  56ddbc:	ee676aa7 	fmuls	s13, s15, s15
  56ddc0:	ee357a87 	fadds	s14, s11, s14
  56ddc4:	ee476a07 	fmacs	s13, s14, s14
  56ddc8:	eef56ac0 	fcmpezs	s13
  56ddcc:	eef1fa10 	fmstat
  56ddd0:	da000005 	ble	56ddec <_ZN9Character12updatePhysicEi+0x7b4>
  56ddd4:	e1d530b4 	ldrh	r3, [r5, #4]
  56ddd8:	e3130b01 	tst	r3, #1024	; 0x400
  56dddc:	0ddf6abc 	fldseq	s13, [pc, #752]
  56dde0:	03833b01 	orreq	r3, r3, #1024	; 0x400
  56dde4:	0dc56a28 	fstseq	s13, [r5, #160]
  56dde8:	01c530b4 	strheq	r3, [r5, #4]
  56ddec:	ed857a15 	fsts	s14, [r5, #84]
  56ddf0:	edc57a16 	fsts	s15, [r5, #88]
  56ddf4:	eaffff02 	b	56da04 <_ZN9Character12updatePhysicEi+0x3cc>
  56ddf8:	e5943000 	ldr	r3, [r4]
  56ddfc:	e28d0080 	add	r0, sp, #128	; 0x80
  56de00:	e1a01004 	mov	r1, r4
  56de04:	e1a0e00f 	mov	lr, pc
  56de08:	e593f06c 	ldr	pc, [r3, #108]
  56de0c:	ed9d7a21 	flds	s14, [sp, #132]
  56de10:	eeb07ac7 	fabss	s14, s14
  56de14:	ed9f6bab 	vldr	d6, [pc, #684]	; 56e0c8 <_ZN9Character12updatePhysicEi+0xa90>
  56de18:	eeb77ac7 	fcvtds	d7, s14
  56de1c:	ee377b46 	fsubd	d7, d7, d6
  56de20:	eeb57bc0 	fcmpezd	d7
  56de24:	eef1fa10 	fmstat
  56de28:	5afffef5 	bpl	56da04 <_ZN9Character12updatePhysicEi+0x3cc>
  56de2c:	e28d7068 	add	r7, sp, #104	; 0x68
  56de30:	e5943000 	ldr	r3, [r4]
  56de34:	e28d5074 	add	r5, sp, #116	; 0x74
  56de38:	e1a01004 	mov	r1, r4
  56de3c:	e1a00007 	mov	r0, r7
  56de40:	e1a0e00f 	mov	lr, pc
  56de44:	e593f06c 	ldr	pc, [r3, #108]
  56de48:	e1a01007 	mov	r1, r7
  56de4c:	e1a00005 	mov	r0, r5
  56de50:	ebfe97c1 	bl	513d5c <_ZNK6glitch4core8vector3dIfEngEv>
  56de54:	e1a00005 	mov	r0, r5
  56de58:	ebfa1a5e 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  56de5c:	e5943000 	ldr	r3, [r4]
  56de60:	e1a00004 	mov	r0, r4
  56de64:	e1a0e00f 	mov	lr, pc
  56de68:	e593f08c 	ldr	pc, [r3, #140]
  56de6c:	e5943000 	ldr	r3, [r4]
  56de70:	e1a05000 	mov	r5, r0
  56de74:	e1a00004 	mov	r0, r4
  56de78:	e1a0e00f 	mov	lr, pc
  56de7c:	e593f08c 	ldr	pc, [r3, #140]
  56de80:	ed9d7a1d 	flds	s14, [sp, #116]
  56de84:	ee685a07 	fmuls	s11, s16, s14
  56de88:	ed9d7a1e 	flds	s14, [sp, #120]
  56de8c:	eddf7a8f 	flds	s15, [pc, #572]
  56de90:	e28d10c8 	add	r1, sp, #200	; 0xc8
  56de94:	ee287a07 	fmuls	s14, s16, s14
  56de98:	ee877a27 	fdivs	s14, s14, s15
  56de9c:	edd06a15 	flds	s13, [r0, #84]
  56dea0:	ed906a16 	flds	s12, [r0, #88]
  56dea4:	e1a00005 	mov	r0, r5
  56dea8:	eec57aa7 	fdivs	s15, s11, s15
  56deac:	ee367a07 	fadds	s14, s12, s14
  56deb0:	ee767aa7 	fadds	s15, s13, s15
  56deb4:	ed8d7a33 	fsts	s14, [sp, #204]
  56deb8:	edcd7a32 	fsts	s15, [sp, #200]
  56debc:	ebfac42e 	bl	41ef7c <_ZN6b2Body17SetLinearVelocityERK6b2Vec2>
  56dec0:	eafffecf 	b	56da04 <_ZN9Character12updatePhysicEi+0x3cc>
  56dec4:	ee268aa7 	fmuls	s16, s13, s15
  56dec8:	e5943000 	ldr	r3, [r4]
  56decc:	e1a00004 	mov	r0, r4
  56ded0:	ee67aa87 	fmuls	s21, s15, s14
  56ded4:	ed8d8a1d 	fsts	s16, [sp, #116]
  56ded8:	ee266a27 	fmuls	s12, s12, s15
  56dedc:	edcdaa1e 	fsts	s21, [sp, #120]
  56dee0:	ee398ac8 	fsubs	s16, s19, s16
  56dee4:	ed8d6a1f 	fsts	s12, [sp, #124]
  56dee8:	e1a0e00f 	mov	lr, pc
  56deec:	e593f08c 	ldr	pc, [r3, #140]
  56def0:	e28d10d8 	add	r1, sp, #216	; 0xd8
  56def4:	ee3aaa6a 	fsubs	s20, s20, s21
  56def8:	ed8d8a36 	fsts	s16, [sp, #216]
  56defc:	ed8daa37 	fsts	s20, [sp, #220]
  56df00:	ebfac41d 	bl	41ef7c <_ZN6b2Body17SetLinearVelocityERK6b2Vec2>
  56df04:	eafffe2f 	b	56d7c8 <_ZN9Character12updatePhysicEi+0x190>
  56df08:	e59f01d4 	ldr	r0, [pc, #468]	; 56e0e4 <_ZN9Character12updatePhysicEi+0xaac>
  56df0c:	e3a010a6 	mov	r1, #166	; 0xa6
  56df10:	e59f21d0 	ldr	r2, [pc, #464]	; 56e0e8 <_ZN9Character12updatePhysicEi+0xab0>
  56df14:	e59f31d0 	ldr	r3, [pc, #464]	; 56e0ec <_ZN9Character12updatePhysicEi+0xab4>
  56df18:	e08f0000 	add	r0, pc, r0
  56df1c:	e08f2002 	add	r2, pc, r2
  56df20:	e08f3003 	add	r3, pc, r3
  56df24:	ebf80d15 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  56df28:	e5943024 	ldr	r3, [r4, #36]
  56df2c:	eaffff4e 	b	56dc6c <_ZN9Character12updatePhysicEi+0x634>
  56df30:	e59f01b8 	ldr	r0, [pc, #440]	; 56e0f0 <_ZN9Character12updatePhysicEi+0xab8>
  56df34:	e3a010a6 	mov	r1, #166	; 0xa6
  56df38:	e59f21b4 	ldr	r2, [pc, #436]	; 56e0f4 <_ZN9Character12updatePhysicEi+0xabc>
  56df3c:	e59f31b4 	ldr	r3, [pc, #436]	; 56e0f8 <_ZN9Character12updatePhysicEi+0xac0>
  56df40:	e08f0000 	add	r0, pc, r0
  56df44:	e08f2002 	add	r2, pc, r2
  56df48:	e08f3003 	add	r3, pc, r3
  56df4c:	ebf80d0b 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  56df50:	e5943024 	ldr	r3, [r4, #36]
  56df54:	eafffead 	b	56da10 <_ZN9Character12updatePhysicEi+0x3d8>
  56df58:	e59f019c 	ldr	r0, [pc, #412]	; 56e0fc <_ZN9Character12updatePhysicEi+0xac4>
  56df5c:	e3a010a6 	mov	r1, #166	; 0xa6
  56df60:	e59f2198 	ldr	r2, [pc, #408]	; 56e100 <_ZN9Character12updatePhysicEi+0xac8>
  56df64:	e59f3198 	ldr	r3, [pc, #408]	; 56e104 <_ZN9Character12updatePhysicEi+0xacc>
  56df68:	e08f0000 	add	r0, pc, r0
  56df6c:	e08f2002 	add	r2, pc, r2
  56df70:	e08f3003 	add	r3, pc, r3
  56df74:	ebf80d01 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  56df78:	e5940024 	ldr	r0, [r4, #36]
  56df7c:	eaffff2b 	b	56dc30 <_ZN9Character12updatePhysicEi+0x5f8>
  56df80:	e59f0180 	ldr	r0, [pc, #384]	; 56e108 <_ZN9Character12updatePhysicEi+0xad0>
  56df84:	e3a010a6 	mov	r1, #166	; 0xa6
  56df88:	e59f217c 	ldr	r2, [pc, #380]	; 56e10c <_ZN9Character12updatePhysicEi+0xad4>
  56df8c:	e59f317c 	ldr	r3, [pc, #380]	; 56e110 <_ZN9Character12updatePhysicEi+0xad8>
  56df90:	e08f0000 	add	r0, pc, r0
  56df94:	e08f2002 	add	r2, pc, r2
  56df98:	e08f3003 	add	r3, pc, r3
  56df9c:	ebf80cf7 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  56dfa0:	e5940024 	ldr	r0, [r4, #36]
  56dfa4:	eaffff1c 	b	56dc1c <_ZN9Character12updatePhysicEi+0x5e4>
  56dfa8:	e2842d1b 	add	r2, r4, #1728	; 0x6c0
  56dfac:	e2822008 	add	r2, r2, #8	; 0x8
  56dfb0:	edd27a00 	flds	s15, [r2]
  56dfb4:	eafffec9 	b	56dae0 <_ZN9Character12updatePhysicEi+0x4a8>
  56dfb8:	eef48ae7 	fcmpes	s17, s15
  56dfbc:	eef1fa10 	fmstat
  56dfc0:	5a000005 	bpl	56dfdc <_ZN9Character12updatePhysicEi+0x9a4>
  56dfc4:	e5942778 	ldr	r2, [r4, #1912]
  56dfc8:	e3520006 	cmp	r2, #6	; 0x6
  56dfcc:	13520001 	cmpne	r2, #1	; 0x1
  56dfd0:	0afffef5 	beq	56dbac <_ZN9Character12updatePhysicEi+0x574>
  56dfd4:	e3520008 	cmp	r2, #8	; 0x8
  56dfd8:	0a000050 	beq	56e120 <_ZN9Character12updatePhysicEi+0xae8>
  56dfdc:	e2842e87 	add	r2, r4, #2160	; 0x870
  56dfe0:	ed9f7a3c 	flds	s14, [pc, #240]
  56dfe4:	e282200c 	add	r2, r2, #12	; 0xc
  56dfe8:	edd27a00 	flds	s15, [r2]
  56dfec:	eef47ac7 	fcmpes	s15, s14
  56dff0:	eef1fa10 	fmstat
  56dff4:	5a000018 	bpl	56e05c <_ZN9Character12updatePhysicEi+0xa24>
  56dff8:	e2842e6b 	add	r2, r4, #1712	; 0x6b0
  56dffc:	e282200c 	add	r2, r2, #12	; 0xc
  56e000:	edd27a00 	flds	s15, [r2]
  56e004:	eef57ac0 	fcmpezs	s15
  56e008:	eef1fa10 	fmstat
  56e00c:	ca00002a 	bgt	56e0bc <_ZN9Character12updatePhysicEi+0xa84>
  56e010:	e5942778 	ldr	r2, [r4, #1912]
  56e014:	e3520006 	cmp	r2, #6	; 0x6
  56e018:	0a000027 	beq	56e0bc <_ZN9Character12updatePhysicEi+0xa84>
  56e01c:	e3520001 	cmp	r2, #1	; 0x1
  56e020:	0a000025 	beq	56e0bc <_ZN9Character12updatePhysicEi+0xa84>
  56e024:	e3a02000 	mov	r2, #0	; 0x0
  56e028:	eddf7a39 	flds	s15, [pc, #228]
  56e02c:	e5cd204c 	strb	r2, [sp, #76]
  56e030:	ed937a02 	flds	s14, [r3, #8]
  56e034:	ee777a67 	fsubs	s15, s14, s15
  56e038:	edcd7a11 	fsts	s15, [sp, #68]
  56e03c:	eddf7a24 	flds	s15, [pc, #144]
  56e040:	ee173a90 	fmrs	r3, s15
  56e044:	e58436bc 	str	r3, [r4, #1724]
  56e048:	e58436c8 	str	r3, [r4, #1736]
  56e04c:	e3a03000 	mov	r3, #0	; 0x0
  56e050:	e5c4366a 	strb	r3, [r4, #1642]
  56e054:	e5c43ab0 	strb	r3, [r4, #2736]
  56e058:	eafffee9 	b	56dc04 <_ZN9Character12updatePhysicEi+0x5cc>
  56e05c:	e2842e6b 	add	r2, r4, #1712	; 0x6b0
  56e060:	e282200c 	add	r2, r2, #12	; 0xc
  56e064:	ed927a00 	flds	s14, [r2]
  56e068:	eeb57ac0 	fcmpezs	s14
  56e06c:	edcd7a11 	fsts	s15, [sp, #68]
  56e070:	eef1fa10 	fmstat
  56e074:	ca000004 	bgt	56e08c <_ZN9Character12updatePhysicEi+0xa54>
  56e078:	e5942778 	ldr	r2, [r4, #1912]
  56e07c:	e3520006 	cmp	r2, #6	; 0x6
  56e080:	0a000001 	beq	56e08c <_ZN9Character12updatePhysicEi+0xa54>
  56e084:	e3520001 	cmp	r2, #1	; 0x1
  56e088:	1affffeb 	bne	56e03c <_ZN9Character12updatePhysicEi+0xa04>
  56e08c:	eddf6a12 	flds	s13, [pc, #72]
  56e090:	eeb47ae6 	fcmpes	s14, s13
  56e094:	eef1fa10 	fmstat
  56e098:	a3a03009 	movge	r3, #9	; 0x9
  56e09c:	aa000004 	bge	56e0b4 <_ZN9Character12updatePhysicEi+0xa7c>
  56e0a0:	eddf6a0e 	flds	s13, [pc, #56]
  56e0a4:	eeb47ae6 	fcmpes	s14, s13
  56e0a8:	eef1fa10 	fmstat
  56e0ac:	aa000032 	bge	56e17c <_ZN9Character12updatePhysicEi+0xb44>
  56e0b0:	e3a03002 	mov	r3, #2	; 0x2
  56e0b4:	e5843778 	str	r3, [r4, #1912]
  56e0b8:	eaffffdf 	b	56e03c <_ZN9Character12updatePhysicEi+0xa04>
  56e0bc:	e3a02008 	mov	r2, #8	; 0x8
  56e0c0:	e5842778 	str	r2, [r4, #1912]
  56e0c4:	eaffffd6 	b	56e024 <_ZN9Character12updatePhysicEi+0x9ec>
  56e0c8:	00000000 	.word	0x00000000
  56e0cc:	40f7ed00 	.word	0x40f7ed00
  56e0d0:	447a0000 	.word	0x447a0000
  56e0d4:	00000000 	.word	0x00000000
  56e0d8:	c30c0000 	.word	0xc30c0000
  56e0dc:	453b8000 	.word	0x453b8000
  56e0e0:	43c80000 	.word	0x43c80000
  56e0e4:	007bbe7c 	.word	0x007bbe7c
  56e0e8:	007e1a64 	.word	0x007e1a64
  56e0ec:	007bbeb0 	.word	0x007bbeb0
  56e0f0:	007bbe54 	.word	0x007bbe54
  56e0f4:	007e1a3c 	.word	0x007e1a3c
  56e0f8:	007bbe88 	.word	0x007bbe88
  56e0fc:	007bbe2c 	.word	0x007bbe2c
  56e100:	007e1a14 	.word	0x007e1a14
  56e104:	007bbe60 	.word	0x007bbe60
  56e108:	007bbe04 	.word	0x007bbe04
  56e10c:	007e19ec 	.word	0x007e19ec
  56e110:	007bbe38 	.word	0x007bbe38
  56e114:	430c0000 	.word	0x430c0000
  56e118:	43960000 	.word	0x43960000
  56e11c:	45228000 	.word	0x45228000
  56e120:	e284606c 	add	r6, r4, #108	; 0x6c
  56e124:	e3a01069 	mov	r1, #105	; 0x69
  56e128:	e1a00006 	mov	r0, r6
  56e12c:	ebfd7c93 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  56e130:	e3500000 	cmp	r0, #0	; 0x0
  56e134:	0a000028 	beq	56e1dc <_ZN9Character12updatePhysicEi+0xba4>
  56e138:	e3a03001 	mov	r3, #1	; 0x1
  56e13c:	e5843778 	str	r3, [r4, #1912]
  56e140:	eafffe9d 	b	56dbbc <_ZN9Character12updatePhysicEi+0x584>
  56e144:	e1a00006 	mov	r0, r6
  56e148:	e3a01009 	mov	r1, #9	; 0x9
  56e14c:	ebfd7c8b 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  56e150:	e3500000 	cmp	r0, #0	; 0x0
  56e154:	1afffe9d 	bne	56dbd0 <_ZN9Character12updatePhysicEi+0x598>
  56e158:	e5943778 	ldr	r3, [r4, #1912]
  56e15c:	e3530006 	cmp	r3, #6	; 0x6
  56e160:	13530008 	cmpne	r3, #8	; 0x8
  56e164:	1afffea6 	bne	56dc04 <_ZN9Character12updatePhysicEi+0x5cc>
  56e168:	eafffe9a 	b	56dbd8 <_ZN9Character12updatePhysicEi+0x5a0>
  56e16c:	e2843d1b 	add	r3, r4, #1728	; 0x6c0
  56e170:	e2833008 	add	r3, r3, #8	; 0x8
  56e174:	edd37a00 	flds	s15, [r3]
  56e178:	eafffe58 	b	56dae0 <_ZN9Character12updatePhysicEi+0x4a8>
  56e17c:	e3a02008 	mov	r2, #8	; 0x8
  56e180:	ed1f6a1d 	flds	s12, [pc, #-116]
  56e184:	e5842778 	str	r2, [r4, #1912]
  56e188:	edd35a02 	flds	s11, [r3, #8]
  56e18c:	ee356ac6 	fsubs	s12, s11, s12
  56e190:	eef47ac6 	fcmpes	s15, s12
  56e194:	eef1fa10 	fmstat
  56e198:	daffffa7 	ble	56e03c <_ZN9Character12updatePhysicEi+0xa04>
  56e19c:	ee377a66 	fsubs	s14, s14, s13
  56e1a0:	ed5f7a24 	flds	s15, [pc, #-144]
  56e1a4:	e3e03000 	mvn	r3, #0	; 0x0
  56e1a8:	e1a00004 	mov	r0, r4
  56e1ac:	e58d3000 	str	r3, [sp]
  56e1b0:	e3a02004 	mov	r2, #4	; 0x4
  56e1b4:	e594c000 	ldr	ip, [r4]
  56e1b8:	e2833001 	add	r3, r3, #1	; 0x1
  56e1bc:	ee277a27 	fmuls	s14, s14, s15
  56e1c0:	ed5f7a2b 	flds	s15, [pc, #-172]
  56e1c4:	eec77a27 	fdivs	s15, s14, s15
  56e1c8:	eefd7ae7 	ftosizs	s15, s15
  56e1cc:	ee171a90 	fmrs	r1, s15
  56e1d0:	e1a0e00f 	mov	lr, pc
  56e1d4:	e59cf0d0 	ldr	pc, [ip, #208]
  56e1d8:	eaffff97 	b	56e03c <_ZN9Character12updatePhysicEi+0xa04>
  56e1dc:	e1a00006 	mov	r0, r6
  56e1e0:	e3a01064 	mov	r1, #100	; 0x64
  56e1e4:	ebfd7c65 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  56e1e8:	e3500000 	cmp	r0, #0	; 0x0
  56e1ec:	1affffd1 	bne	56e138 <_ZN9Character12updatePhysicEi+0xb00>
  56e1f0:	e1a00006 	mov	r0, r6
  56e1f4:	e3a01092 	mov	r1, #146	; 0x92
  56e1f8:	ebfd7c60 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  56e1fc:	e3500000 	cmp	r0, #0	; 0x0
  56e200:	1affffcc 	bne	56e138 <_ZN9Character12updatePhysicEi+0xb00>
  56e204:	e1a00006 	mov	r0, r6
  56e208:	e3a010d4 	mov	r1, #212	; 0xd4
  56e20c:	ebfd7c5b 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  56e210:	e3500000 	cmp	r0, #0	; 0x0
  56e214:	1affffc7 	bne	56e138 <_ZN9Character12updatePhysicEi+0xb00>
  56e218:	e1a00006 	mov	r0, r6
  56e21c:	e3a0109f 	mov	r1, #159	; 0x9f
  56e220:	ebfd7c56 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  56e224:	e3500000 	cmp	r0, #0	; 0x0
  56e228:	1affffc2 	bne	56e138 <_ZN9Character12updatePhysicEi+0xb00>
  56e22c:	e5d4377c 	ldrb	r3, [r4, #1916]
  56e230:	e3530000 	cmp	r3, #0	; 0x0
  56e234:	1a000005 	bne	56e250 <_ZN9Character12updatePhysicEi+0xc18>
  56e238:	e5d4377d 	ldrb	r3, [r4, #1917]
  56e23c:	e3530000 	cmp	r3, #0	; 0x0
  56e240:	1a000002 	bne	56e250 <_ZN9Character12updatePhysicEi+0xc18>
  56e244:	e5d4377e 	ldrb	r3, [r4, #1918]
  56e248:	e3530000 	cmp	r3, #0	; 0x0
  56e24c:	0a000005 	beq	56e268 <_ZN9Character12updatePhysicEi+0xc30>
  56e250:	e3a03000 	mov	r3, #0	; 0x0
  56e254:	e1a00004 	mov	r0, r4
  56e258:	e5c4377e 	strb	r3, [r4, #1918]
  56e25c:	e5c4377c 	strb	r3, [r4, #1916]
  56e260:	e5c4377d 	strb	r3, [r4, #1917]
  56e264:	ebffe11a 	bl	5666d4 <_ZN9Character23resetAnimationToMonitorEv>
  56e268:	e3a03006 	mov	r3, #6	; 0x6
  56e26c:	e5843778 	str	r3, [r4, #1912]
  56e270:	e3a03001 	mov	r3, #1	; 0x1
  56e274:	e5c4366a 	strb	r3, [r4, #1642]
  56e278:	eafffe4f 	b	56dbbc <_ZN9Character12updatePhysicEi+0x584>
