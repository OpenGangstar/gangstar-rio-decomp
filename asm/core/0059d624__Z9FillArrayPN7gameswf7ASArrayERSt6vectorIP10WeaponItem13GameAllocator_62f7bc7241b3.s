/* _Z9FillArrayPN7gameswf7ASArrayERSt6vectorIP10WeaponItem13GameAllocatorIS4_EE
 * FillArray(gameswf::ASArray*, std::vector<WeaponItem*, GameAllocator<WeaponItem*> >&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3822
 * Address: 0x0059d624  Size: 0xc18
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FillArray
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3822
 * Status: analysis listing
 */

0059d624 <_Z9FillArrayPN7gameswf7ASArrayERSt6vectorIP10WeaponItem13GameAllocatorIS4_EE>:
  59d624:	e59f2bc0 	ldr	r2, [pc, #3008]	; 59e1ec <_Z9FillArrayPN7gameswf7ASArrayERSt6vectorIP10WeaponItem13GameAllocatorIS4_EE+0xbc8>
  59d628:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  59d62c:	e24ddf75 	sub	sp, sp, #468	; 0x1d4
  59d630:	e59fbbb8 	ldr	fp, [pc, #3000]	; 59e1f0 <_Z9FillArrayPN7gameswf7ASArrayERSt6vectorIP10WeaponItem13GameAllocatorIS4_EE+0xbcc>
  59d634:	e3a05000 	mov	r5, #0	; 0x0
  59d638:	e58d2010 	str	r2, [sp, #16]
  59d63c:	e59dc010 	ldr	ip, [sp, #16]
  59d640:	e08fb00b 	add	fp, pc, fp
  59d644:	e58d100c 	str	r1, [sp, #12]
  59d648:	e59f1ba4 	ldr	r1, [pc, #2980]	; 59e1f4 <_Z9FillArrayPN7gameswf7ASArrayERSt6vectorIP10WeaponItem13GameAllocatorIS4_EE+0xbd0>
  59d64c:	e79b300c 	ldr	r3, [fp, ip]
  59d650:	e58d0014 	str	r0, [sp, #20]
  59d654:	e79b2001 	ldr	r2, [fp, r1]
  59d658:	e58d102c 	str	r1, [sp, #44]
  59d65c:	e5933000 	ldr	r3, [r3]
  59d660:	e59f1b90 	ldr	r1, [pc, #2960]	; 59e1f8 <_Z9FillArrayPN7gameswf7ASArrayERSt6vectorIP10WeaponItem13GameAllocatorIS4_EE+0xbd4>
  59d664:	e5922000 	ldr	r2, [r2]
  59d668:	e08f1001 	add	r1, pc, r1
  59d66c:	e58d101c 	str	r1, [sp, #28]
  59d670:	e59f1b84 	ldr	r1, [pc, #2948]	; 59e1fc <_Z9FillArrayPN7gameswf7ASArrayERSt6vectorIP10WeaponItem13GameAllocatorIS4_EE+0xbd8>
  59d674:	e58d3008 	str	r3, [sp, #8]
  59d678:	e59d000c 	ldr	r0, [sp, #12]
  59d67c:	e08f1001 	add	r1, pc, r1
  59d680:	e59f3b78 	ldr	r3, [pc, #2936]	; 59e200 <_Z9FillArrayPN7gameswf7ASArrayERSt6vectorIP10WeaponItem13GameAllocatorIS4_EE+0xbdc>
  59d684:	e58d1020 	str	r1, [sp, #32]
  59d688:	e58d21cc 	str	r2, [sp, #460]
  59d68c:	e08f3003 	add	r3, pc, r3
  59d690:	e59f2b6c 	ldr	r2, [pc, #2924]	; 59e204 <_Z9FillArrayPN7gameswf7ASArrayERSt6vectorIP10WeaponItem13GameAllocatorIS4_EE+0xbe0>
  59d694:	e59f1b6c 	ldr	r1, [pc, #2924]	; 59e208 <_Z9FillArrayPN7gameswf7ASArrayERSt6vectorIP10WeaponItem13GameAllocatorIS4_EE+0xbe4>
  59d698:	e58d3028 	str	r3, [sp, #40]
  59d69c:	e1a03000 	mov	r3, r0
  59d6a0:	e08f2002 	add	r2, pc, r2
  59d6a4:	e58d2024 	str	r2, [sp, #36]
  59d6a8:	e5906000 	ldr	r6, [r0]
  59d6ac:	e58d1018 	str	r1, [sp, #24]
  59d6b0:	e5932004 	ldr	r2, [r3, #4]
  59d6b4:	e0863005 	add	r3, r6, r5
  59d6b8:	e1520003 	cmp	r2, r3
  59d6bc:	0a000249 	beq	59dfe8 <_Z9FillArrayPN7gameswf7ASArrayERSt6vectorIP10WeaponItem13GameAllocatorIS4_EE+0x9c4>
  59d6c0:	e3a01000 	mov	r1, #0	; 0x0
  59d6c4:	e3a0003c 	mov	r0, #60	; 0x3c
  59d6c8:	eb0fa564 	bl	986c60 <_ZnwjN7gameswf7MemHintE>
  59d6cc:	e3a01000 	mov	r1, #0	; 0x0
  59d6d0:	e1a04000 	mov	r4, r0
  59d6d4:	eb10b4f3 	bl	9caaa8 <_ZN7gameswf8ASObjectC1EPNS_6PlayerE>
  59d6d8:	e3540000 	cmp	r4, #0	; 0x0
  59d6dc:	e3a03005 	mov	r3, #5	; 0x5
  59d6e0:	e58d40c8 	str	r4, [sp, #200]
  59d6e4:	e5cd30c4 	strb	r3, [sp, #196]
  59d6e8:	e3a03000 	mov	r3, #0	; 0x0
  59d6ec:	e5cd30c5 	strb	r3, [sp, #197]
  59d6f0:	0a000001 	beq	59d6fc <_Z9FillArrayPN7gameswf7ASArrayERSt6vectorIP10WeaponItem13GameAllocatorIS4_EE+0xd8>
  59d6f4:	e1a00004 	mov	r0, r4
  59d6f8:	eb0fb166 	bl	989c98 <_ZNK7gameswf10RefCounted6addRefEv>
  59d6fc:	e59d3018 	ldr	r3, [sp, #24]
  59d700:	e28d8f6e 	add	r8, sp, #440	; 0x1b8
  59d704:	e594c000 	ldr	ip, [r4]
  59d708:	e1a00008 	mov	r0, r8
  59d70c:	e3a01002 	mov	r1, #2	; 0x2
  59d710:	e28d90d0 	add	r9, sp, #208	; 0xd0
  59d714:	e79b2003 	ldr	r2, [fp, r3]
  59d718:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  59d71c:	e3403001 	movt	r3, #1	; 0x1
  59d720:	e59ca01c 	ldr	sl, [ip, #28]
  59d724:	e28d70b8 	add	r7, sp, #184	; 0xb8
  59d728:	e5922000 	ldr	r2, [r2]
  59d72c:	e7923003 	ldr	r3, [r2, r3]
  59d730:	e58d3004 	str	r3, [sp, #4]
  59d734:	e3a03001 	mov	r3, #1	; 0x1
  59d738:	e5cd31b8 	strb	r3, [sp, #440]
  59d73c:	e3a03000 	mov	r3, #0	; 0x0
  59d740:	e5cd31b9 	strb	r3, [sp, #441]
  59d744:	eb0fa5b7 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  59d748:	e5ddc1b8 	ldrb	ip, [sp, #440]
  59d74c:	e3a01003 	mov	r1, #3	; 0x3
  59d750:	e59d201c 	ldr	r2, [sp, #28]
  59d754:	e6af307c 	sxtb	r3, ip
  59d758:	e3730001 	cmn	r3, #1	; 0x1
  59d75c:	12880001 	addne	r0, r8, #1	; 0x1
  59d760:	059d01c4 	ldreq	r0, [sp, #452]
  59d764:	eb0fb311 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  59d768:	e59d11c8 	ldr	r1, [sp, #456]
  59d76c:	e3e03000 	mvn	r3, #0	; 0x0
  59d770:	e3e0e0ff 	mvn	lr, #255	; 0xff
  59d774:	e7d71013 	bfi	r1, r3, #0, #24
  59d778:	e58d11c8 	str	r1, [sp, #456]
  59d77c:	e28dce1d 	add	ip, sp, #464	; 0x1d0
  59d780:	e2873004 	add	r3, r7, #4	; 0x4
  59d784:	e1a01c21 	lsr	r1, r1, #24
  59d788:	e1a02007 	mov	r2, r7
  59d78c:	e7c0101f 	bfc	r1, #0, #1
  59d790:	e5cd11cb 	strb	r1, [sp, #459]
  59d794:	e7961005 	ldr	r1, [r6, r5]
  59d798:	ed917a03 	flds	s14, [r1, #12]
  59d79c:	eeb87bc7 	fsitod	d7, s14
  59d7a0:	e3a01002 	mov	r1, #2	; 0x2
  59d7a4:	e5cd10b8 	strb	r1, [sp, #184]
  59d7a8:	e3a01000 	mov	r1, #0	; 0x0
  59d7ac:	e5cd10b9 	strb	r1, [sp, #185]
  59d7b0:	ec510b17 	vmov	r0, r1, d7
  59d7b4:	e18c00fe 	strd	r0, [ip, lr]
  59d7b8:	e8990003 	ldm	r9, {r0, r1}
  59d7bc:	e8830003 	stm	r3, {r0, r1}
  59d7c0:	e1a01008 	mov	r1, r8
  59d7c4:	e1a00004 	mov	r0, r4
  59d7c8:	e12fff3a 	blx	sl
  59d7cc:	e1a00007 	mov	r0, r7
  59d7d0:	eb11ec3c 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59d7d4:	e5dd01b8 	ldrb	r0, [sp, #440]
  59d7d8:	e6af3070 	sxtb	r3, r0
  59d7dc:	e3730001 	cmn	r3, #1	; 0x1
  59d7e0:	0a000278 	beq	59e1c8 <_Z9FillArrayPN7gameswf7ASArrayERSt6vectorIP10WeaponItem13GameAllocatorIS4_EE+0xba4>
  59d7e4:	e5943000 	ldr	r3, [r4]
  59d7e8:	e28d8f69 	add	r8, sp, #420	; 0x1a4
  59d7ec:	e1a00008 	mov	r0, r8
  59d7f0:	e3a01004 	mov	r1, #4	; 0x4
  59d7f4:	e28d70ac 	add	r7, sp, #172	; 0xac
  59d7f8:	e593a01c 	ldr	sl, [r3, #28]
  59d7fc:	e3a03001 	mov	r3, #1	; 0x1
  59d800:	e5cd31a4 	strb	r3, [sp, #420]
  59d804:	e3a03000 	mov	r3, #0	; 0x0
  59d808:	e5cd31a5 	strb	r3, [sp, #421]
  59d80c:	eb0fa585 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  59d810:	e5dd11a4 	ldrb	r1, [sp, #420]
  59d814:	e59d2020 	ldr	r2, [sp, #32]
  59d818:	e6af3071 	sxtb	r3, r1
  59d81c:	e3a01005 	mov	r1, #5	; 0x5
  59d820:	e3730001 	cmn	r3, #1	; 0x1
  59d824:	12880001 	addne	r0, r8, #1	; 0x1
  59d828:	059d01b0 	ldreq	r0, [sp, #432]
  59d82c:	eb0fb2df 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  59d830:	e59d31b4 	ldr	r3, [sp, #436]
  59d834:	e3e02000 	mvn	r2, #0	; 0x0
  59d838:	e59d0004 	ldr	r0, [sp, #4]
  59d83c:	e7d73012 	bfi	r3, r2, #0, #24
  59d840:	e58d31b4 	str	r3, [sp, #436]
  59d844:	e1a03c23 	lsr	r3, r3, #24
  59d848:	e7c0301f 	bfc	r3, #0, #1
  59d84c:	e5cd31b7 	strb	r3, [sp, #439]
  59d850:	e7963005 	ldr	r3, [r6, r5]
  59d854:	e5931004 	ldr	r1, [r3, #4]
  59d858:	ebfe1b3a 	bl	524548 <_ZNK13StringManager9getStringEi>
  59d85c:	e3a03000 	mov	r3, #0	; 0x0
  59d860:	e5cd30ad 	strb	r3, [sp, #173]
  59d864:	e5cd30ac 	strb	r3, [sp, #172]
  59d868:	e1a01000 	mov	r1, r0
  59d86c:	e1a00007 	mov	r0, r7
  59d870:	eb11ee8d 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  59d874:	e1a02007 	mov	r2, r7
  59d878:	e1a01008 	mov	r1, r8
  59d87c:	e1a00004 	mov	r0, r4
  59d880:	e12fff3a 	blx	sl
  59d884:	e1a00007 	mov	r0, r7
  59d888:	eb11ec0e 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59d88c:	e5dd21a4 	ldrb	r2, [sp, #420]
  59d890:	e6af3072 	sxtb	r3, r2
  59d894:	e3730001 	cmn	r3, #1	; 0x1
  59d898:	0a000246 	beq	59e1b8 <_Z9FillArrayPN7gameswf7ASArrayERSt6vectorIP10WeaponItem13GameAllocatorIS4_EE+0xb94>
  59d89c:	e5943000 	ldr	r3, [r4]
  59d8a0:	e28d7e19 	add	r7, sp, #400	; 0x190
  59d8a4:	e1a00007 	mov	r0, r7
  59d8a8:	e3a0100b 	mov	r1, #11	; 0xb
  59d8ac:	e28d80a0 	add	r8, sp, #160	; 0xa0
  59d8b0:	e593a01c 	ldr	sl, [r3, #28]
  59d8b4:	e3a03001 	mov	r3, #1	; 0x1
  59d8b8:	e5cd3190 	strb	r3, [sp, #400]
  59d8bc:	e3a03000 	mov	r3, #0	; 0x0
  59d8c0:	e5cd3191 	strb	r3, [sp, #401]
  59d8c4:	eb0fa557 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  59d8c8:	e5ddc190 	ldrb	ip, [sp, #400]
  59d8cc:	e3a0100c 	mov	r1, #12	; 0xc
  59d8d0:	e59d2024 	ldr	r2, [sp, #36]
  59d8d4:	e6af307c 	sxtb	r3, ip
  59d8d8:	e3730001 	cmn	r3, #1	; 0x1
  59d8dc:	12870001 	addne	r0, r7, #1	; 0x1
  59d8e0:	059d019c 	ldreq	r0, [sp, #412]
  59d8e4:	eb0fb2b1 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  59d8e8:	e59d31a0 	ldr	r3, [sp, #416]
  59d8ec:	e3e02000 	mvn	r2, #0	; 0x0
  59d8f0:	e1a01007 	mov	r1, r7
  59d8f4:	e7d73012 	bfi	r3, r2, #0, #24
  59d8f8:	e58d31a0 	str	r3, [sp, #416]
  59d8fc:	e1a02008 	mov	r2, r8
  59d900:	e3a0c001 	mov	ip, #1	; 0x1
  59d904:	e1a03c23 	lsr	r3, r3, #24
  59d908:	e1a00004 	mov	r0, r4
  59d90c:	e7c0301f 	bfc	r3, #0, #1
  59d910:	e5cd31a3 	strb	r3, [sp, #419]
  59d914:	e7963005 	ldr	r3, [r6, r5]
  59d918:	e5d33028 	ldrb	r3, [r3, #40]
  59d91c:	e5cdc0a0 	strb	ip, [sp, #160]
  59d920:	e3a0c000 	mov	ip, #0	; 0x0
  59d924:	e5cdc0a1 	strb	ip, [sp, #161]
  59d928:	e5cd30a4 	strb	r3, [sp, #164]
  59d92c:	e12fff3a 	blx	sl
  59d930:	e1a00008 	mov	r0, r8
  59d934:	eb11ebe3 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59d938:	e5dd0190 	ldrb	r0, [sp, #400]
  59d93c:	e6af3070 	sxtb	r3, r0
  59d940:	e3730001 	cmn	r3, #1	; 0x1
  59d944:	0a000217 	beq	59e1a8 <_Z9FillArrayPN7gameswf7ASArrayERSt6vectorIP10WeaponItem13GameAllocatorIS4_EE+0xb84>
  59d948:	e5943000 	ldr	r3, [r4]
  59d94c:	e28d7f5f 	add	r7, sp, #380	; 0x17c
  59d950:	e1a00007 	mov	r0, r7
  59d954:	e3a01008 	mov	r1, #8	; 0x8
  59d958:	e28d8094 	add	r8, sp, #148	; 0x94
  59d95c:	e593a01c 	ldr	sl, [r3, #28]
  59d960:	e3a03001 	mov	r3, #1	; 0x1
  59d964:	e5cd317c 	strb	r3, [sp, #380]
  59d968:	e3a03000 	mov	r3, #0	; 0x0
  59d96c:	e5cd317d 	strb	r3, [sp, #381]
  59d970:	eb0fa52c 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  59d974:	e5dd117c 	ldrb	r1, [sp, #380]
  59d978:	e59d2028 	ldr	r2, [sp, #40]
  59d97c:	e6af3071 	sxtb	r3, r1
  59d980:	e3a01009 	mov	r1, #9	; 0x9
  59d984:	e3730001 	cmn	r3, #1	; 0x1
  59d988:	12870001 	addne	r0, r7, #1	; 0x1
  59d98c:	059d0188 	ldreq	r0, [sp, #392]
  59d990:	eb0fb286 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  59d994:	e59d318c 	ldr	r3, [sp, #396]
  59d998:	e3e02000 	mvn	r2, #0	; 0x0
  59d99c:	e59d1008 	ldr	r1, [sp, #8]
  59d9a0:	e7d73012 	bfi	r3, r2, #0, #24
  59d9a4:	e58d318c 	str	r3, [sp, #396]
  59d9a8:	e1a03c23 	lsr	r3, r3, #24
  59d9ac:	e7c0301f 	bfc	r3, #0, #1
  59d9b0:	e5cd318f 	strb	r3, [sp, #399]
  59d9b4:	e7963005 	ldr	r3, [r6, r5]
  59d9b8:	e1a00003 	mov	r0, r3
  59d9bc:	e5933000 	ldr	r3, [r3]
  59d9c0:	e1a0e00f 	mov	lr, pc
  59d9c4:	e593f00c 	ldr	pc, [r3, #12]
  59d9c8:	e1a02008 	mov	r2, r8
  59d9cc:	e1a01007 	mov	r1, r7
  59d9d0:	e3a03001 	mov	r3, #1	; 0x1
  59d9d4:	e5cd3094 	strb	r3, [sp, #148]
  59d9d8:	e3a03000 	mov	r3, #0	; 0x0
  59d9dc:	e5cd3095 	strb	r3, [sp, #149]
  59d9e0:	e5cd0098 	strb	r0, [sp, #152]
  59d9e4:	e1a00004 	mov	r0, r4
  59d9e8:	e12fff3a 	blx	sl
  59d9ec:	e1a00008 	mov	r0, r8
  59d9f0:	eb11ebb4 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59d9f4:	e5dd217c 	ldrb	r2, [sp, #380]
  59d9f8:	e6af3072 	sxtb	r3, r2
  59d9fc:	e3730001 	cmn	r3, #1	; 0x1
  59da00:	0a0001e4 	beq	59e198 <_Z9FillArrayPN7gameswf7ASArrayERSt6vectorIP10WeaponItem13GameAllocatorIS4_EE+0xb74>
  59da04:	e5943000 	ldr	r3, [r4]
  59da08:	e28d8f5a 	add	r8, sp, #360	; 0x168
  59da0c:	e1a00008 	mov	r0, r8
  59da10:	e3a01007 	mov	r1, #7	; 0x7
  59da14:	e28d7088 	add	r7, sp, #136	; 0x88
  59da18:	e593a01c 	ldr	sl, [r3, #28]
  59da1c:	e3a03001 	mov	r3, #1	; 0x1
  59da20:	e5cd3168 	strb	r3, [sp, #360]
  59da24:	e3a03000 	mov	r3, #0	; 0x0
  59da28:	e5cd3169 	strb	r3, [sp, #361]
  59da2c:	eb0fa4fd 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  59da30:	e5ddc168 	ldrb	ip, [sp, #360]
  59da34:	e3a01008 	mov	r1, #8	; 0x8
  59da38:	e59f27cc 	ldr	r2, [pc, #1996]	; 59e20c <_Z9FillArrayPN7gameswf7ASArrayERSt6vectorIP10WeaponItem13GameAllocatorIS4_EE+0xbe8>
  59da3c:	e6af307c 	sxtb	r3, ip
  59da40:	e08f2002 	add	r2, pc, r2
  59da44:	e3730001 	cmn	r3, #1	; 0x1
  59da48:	12880001 	addne	r0, r8, #1	; 0x1
  59da4c:	059d0174 	ldreq	r0, [sp, #372]
  59da50:	eb0fb256 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  59da54:	e59d3178 	ldr	r3, [sp, #376]
  59da58:	e3e02000 	mvn	r2, #0	; 0x0
  59da5c:	e7d73012 	bfi	r3, r2, #0, #24
  59da60:	e58d3178 	str	r3, [sp, #376]
  59da64:	e1a03c23 	lsr	r3, r3, #24
  59da68:	e7c0301f 	bfc	r3, #0, #1
  59da6c:	e5cd317b 	strb	r3, [sp, #379]
  59da70:	ebfb0d09 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  59da74:	e7963005 	ldr	r3, [r6, r5]
  59da78:	e5931004 	ldr	r1, [r3, #4]
  59da7c:	ebfb1837 	bl	463b60 <_ZNK12StoryManager28GetLevelThatUnlockWeaponItemEi>
  59da80:	e3e0e0ff 	mvn	lr, #255	; 0xff
  59da84:	e28dce1d 	add	ip, sp, #464	; 0x1d0
  59da88:	e3a01002 	mov	r1, #2	; 0x2
  59da8c:	e5cd1088 	strb	r1, [sp, #136]
  59da90:	e3a01000 	mov	r1, #0	; 0x0
  59da94:	e5cd1089 	strb	r1, [sp, #137]
  59da98:	e2873004 	add	r3, r7, #4	; 0x4
  59da9c:	e1a02007 	mov	r2, r7
  59daa0:	e2800001 	add	r0, r0, #1	; 0x1
  59daa4:	ee070a10 	fmsr	s14, r0
  59daa8:	eeb87bc7 	fsitod	d7, s14
  59daac:	ec510b17 	vmov	r0, r1, d7
  59dab0:	e18c00fe 	strd	r0, [ip, lr]
  59dab4:	e8990003 	ldm	r9, {r0, r1}
  59dab8:	e8830003 	stm	r3, {r0, r1}
  59dabc:	e1a01008 	mov	r1, r8
  59dac0:	e1a00004 	mov	r0, r4
  59dac4:	e12fff3a 	blx	sl
  59dac8:	e1a00007 	mov	r0, r7
  59dacc:	eb11eb7d 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59dad0:	e5dd0168 	ldrb	r0, [sp, #360]
  59dad4:	e6af3070 	sxtb	r3, r0
  59dad8:	e3730001 	cmn	r3, #1	; 0x1
  59dadc:	0a0001a9 	beq	59e188 <_Z9FillArrayPN7gameswf7ASArrayERSt6vectorIP10WeaponItem13GameAllocatorIS4_EE+0xb64>
  59dae0:	e5943000 	ldr	r3, [r4]
  59dae4:	e28d8f55 	add	r8, sp, #340	; 0x154
  59dae8:	e1a00008 	mov	r0, r8
  59daec:	e3a0100a 	mov	r1, #10	; 0xa
  59daf0:	e28d707c 	add	r7, sp, #124	; 0x7c
  59daf4:	e593a01c 	ldr	sl, [r3, #28]
  59daf8:	e3a03001 	mov	r3, #1	; 0x1
  59dafc:	e5cd3154 	strb	r3, [sp, #340]
  59db00:	e3a03000 	mov	r3, #0	; 0x0
  59db04:	e5cd3155 	strb	r3, [sp, #341]
  59db08:	eb0fa4c6 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  59db0c:	e5dd1154 	ldrb	r1, [sp, #340]
  59db10:	e59f26f8 	ldr	r2, [pc, #1784]	; 59e210 <_Z9FillArrayPN7gameswf7ASArrayERSt6vectorIP10WeaponItem13GameAllocatorIS4_EE+0xbec>
  59db14:	e6af3071 	sxtb	r3, r1
  59db18:	e08f2002 	add	r2, pc, r2
  59db1c:	e3730001 	cmn	r3, #1	; 0x1
  59db20:	e3a0100b 	mov	r1, #11	; 0xb
  59db24:	12880001 	addne	r0, r8, #1	; 0x1
  59db28:	059d0160 	ldreq	r0, [sp, #352]
  59db2c:	eb0fb21f 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  59db30:	e59d1164 	ldr	r1, [sp, #356]
  59db34:	e3e03000 	mvn	r3, #0	; 0x0
  59db38:	e3e0e0ff 	mvn	lr, #255	; 0xff
  59db3c:	e7d71013 	bfi	r1, r3, #0, #24
  59db40:	e58d1164 	str	r1, [sp, #356]
  59db44:	e28dce1d 	add	ip, sp, #464	; 0x1d0
  59db48:	e2873004 	add	r3, r7, #4	; 0x4
  59db4c:	e1a01c21 	lsr	r1, r1, #24
  59db50:	e1a02007 	mov	r2, r7
  59db54:	e7c0101f 	bfc	r1, #0, #1
  59db58:	e5cd1167 	strb	r1, [sp, #359]
  59db5c:	e7961005 	ldr	r1, [r6, r5]
  59db60:	ed917a02 	flds	s14, [r1, #8]
  59db64:	eeb87bc7 	fsitod	d7, s14
  59db68:	e3a01002 	mov	r1, #2	; 0x2
  59db6c:	e5cd107c 	strb	r1, [sp, #124]
  59db70:	e3a01000 	mov	r1, #0	; 0x0
  59db74:	e5cd107d 	strb	r1, [sp, #125]
  59db78:	ec510b17 	vmov	r0, r1, d7
  59db7c:	e18c00fe 	strd	r0, [ip, lr]
  59db80:	e8990003 	ldm	r9, {r0, r1}
  59db84:	e8830003 	stm	r3, {r0, r1}
  59db88:	e1a01008 	mov	r1, r8
  59db8c:	e1a00004 	mov	r0, r4
  59db90:	e12fff3a 	blx	sl
  59db94:	e1a00007 	mov	r0, r7
  59db98:	eb11eb4a 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59db9c:	e5dd0154 	ldrb	r0, [sp, #340]
  59dba0:	e6af3070 	sxtb	r3, r0
  59dba4:	e3730001 	cmn	r3, #1	; 0x1
  59dba8:	0a000172 	beq	59e178 <_Z9FillArrayPN7gameswf7ASArrayERSt6vectorIP10WeaponItem13GameAllocatorIS4_EE+0xb54>
  59dbac:	e5943000 	ldr	r3, [r4]
  59dbb0:	e28d8d05 	add	r8, sp, #320	; 0x140
  59dbb4:	e1a00008 	mov	r0, r8
  59dbb8:	e3a0100a 	mov	r1, #10	; 0xa
  59dbbc:	e28d7070 	add	r7, sp, #112	; 0x70
  59dbc0:	e593a01c 	ldr	sl, [r3, #28]
  59dbc4:	e3a03001 	mov	r3, #1	; 0x1
  59dbc8:	e5cd3140 	strb	r3, [sp, #320]
  59dbcc:	e3a03000 	mov	r3, #0	; 0x0
  59dbd0:	e5cd3141 	strb	r3, [sp, #321]
  59dbd4:	eb0fa493 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  59dbd8:	e5dd1140 	ldrb	r1, [sp, #320]
  59dbdc:	e59f2630 	ldr	r2, [pc, #1584]	; 59e214 <_Z9FillArrayPN7gameswf7ASArrayERSt6vectorIP10WeaponItem13GameAllocatorIS4_EE+0xbf0>
  59dbe0:	e6af3071 	sxtb	r3, r1
  59dbe4:	e08f2002 	add	r2, pc, r2
  59dbe8:	e3730001 	cmn	r3, #1	; 0x1
  59dbec:	e3a0100b 	mov	r1, #11	; 0xb
  59dbf0:	12880001 	addne	r0, r8, #1	; 0x1
  59dbf4:	059d014c 	ldreq	r0, [sp, #332]
  59dbf8:	eb0fb1ec 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  59dbfc:	e59d1150 	ldr	r1, [sp, #336]
  59dc00:	e3e02000 	mvn	r2, #0	; 0x0
  59dc04:	e3a03001 	mov	r3, #1	; 0x1
  59dc08:	e7d71012 	bfi	r1, r2, #0, #24
  59dc0c:	e58d1150 	str	r1, [sp, #336]
  59dc10:	e3a02000 	mov	r2, #0	; 0x0
  59dc14:	e59d0004 	ldr	r0, [sp, #4]
  59dc18:	e1a01c21 	lsr	r1, r1, #24
  59dc1c:	e7c0101f 	bfc	r1, #0, #1
  59dc20:	e5cd1153 	strb	r1, [sp, #339]
  59dc24:	e7961005 	ldr	r1, [r6, r5]
  59dc28:	e5911008 	ldr	r1, [r1, #8]
  59dc2c:	ebfe1af4 	bl	524804 <_ZNK13StringManager12formatAmountEibb>
  59dc30:	e3a03000 	mov	r3, #0	; 0x0
  59dc34:	e5cd3071 	strb	r3, [sp, #113]
  59dc38:	e5cd3070 	strb	r3, [sp, #112]
  59dc3c:	e1a01000 	mov	r1, r0
  59dc40:	e1a00007 	mov	r0, r7
  59dc44:	eb11ed98 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  59dc48:	e1a02007 	mov	r2, r7
  59dc4c:	e1a01008 	mov	r1, r8
  59dc50:	e1a00004 	mov	r0, r4
  59dc54:	e12fff3a 	blx	sl
  59dc58:	e1a00007 	mov	r0, r7
  59dc5c:	eb11eb19 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59dc60:	e5dd2140 	ldrb	r2, [sp, #320]
  59dc64:	e6af3072 	sxtb	r3, r2
  59dc68:	e3730001 	cmn	r3, #1	; 0x1
  59dc6c:	0a00013d 	beq	59e168 <_Z9FillArrayPN7gameswf7ASArrayERSt6vectorIP10WeaponItem13GameAllocatorIS4_EE+0xb44>
  59dc70:	e5943000 	ldr	r3, [r4]
  59dc74:	e28d8f4b 	add	r8, sp, #300	; 0x12c
  59dc78:	e1a00008 	mov	r0, r8
  59dc7c:	e3a01006 	mov	r1, #6	; 0x6
  59dc80:	e28d7064 	add	r7, sp, #100	; 0x64
  59dc84:	e593a01c 	ldr	sl, [r3, #28]
  59dc88:	e3a03001 	mov	r3, #1	; 0x1
  59dc8c:	e5cd312c 	strb	r3, [sp, #300]
  59dc90:	e3a03000 	mov	r3, #0	; 0x0
  59dc94:	e5cd312d 	strb	r3, [sp, #301]
  59dc98:	eb0fa462 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  59dc9c:	e5ddc12c 	ldrb	ip, [sp, #300]
  59dca0:	e3a01007 	mov	r1, #7	; 0x7
  59dca4:	e59f256c 	ldr	r2, [pc, #1388]	; 59e218 <_Z9FillArrayPN7gameswf7ASArrayERSt6vectorIP10WeaponItem13GameAllocatorIS4_EE+0xbf4>
  59dca8:	e6af307c 	sxtb	r3, ip
  59dcac:	e08f2002 	add	r2, pc, r2
  59dcb0:	e3730001 	cmn	r3, #1	; 0x1
  59dcb4:	12880001 	addne	r0, r8, #1	; 0x1
  59dcb8:	059d0138 	ldreq	r0, [sp, #312]
  59dcbc:	eb0fb1bb 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  59dcc0:	e59d113c 	ldr	r1, [sp, #316]
  59dcc4:	e3e03000 	mvn	r3, #0	; 0x0
  59dcc8:	e3e0e0ff 	mvn	lr, #255	; 0xff
  59dccc:	e7d71013 	bfi	r1, r3, #0, #24
  59dcd0:	e58d113c 	str	r1, [sp, #316]
  59dcd4:	e28dce1d 	add	ip, sp, #464	; 0x1d0
  59dcd8:	e2873004 	add	r3, r7, #4	; 0x4
  59dcdc:	e1a01c21 	lsr	r1, r1, #24
  59dce0:	e1a02007 	mov	r2, r7
  59dce4:	e7c0101f 	bfc	r1, #0, #1
  59dce8:	e5cd113f 	strb	r1, [sp, #319]
  59dcec:	e7961005 	ldr	r1, [r6, r5]
  59dcf0:	ed917a05 	flds	s14, [r1, #20]
  59dcf4:	eeb87bc7 	fsitod	d7, s14
  59dcf8:	e3a01002 	mov	r1, #2	; 0x2
  59dcfc:	e5cd1064 	strb	r1, [sp, #100]
  59dd00:	e3a01000 	mov	r1, #0	; 0x0
  59dd04:	e5cd1065 	strb	r1, [sp, #101]
  59dd08:	ec510b17 	vmov	r0, r1, d7
  59dd0c:	e18c00fe 	strd	r0, [ip, lr]
  59dd10:	e8990003 	ldm	r9, {r0, r1}
  59dd14:	e8830003 	stm	r3, {r0, r1}
  59dd18:	e1a01008 	mov	r1, r8
  59dd1c:	e1a00004 	mov	r0, r4
  59dd20:	e12fff3a 	blx	sl
  59dd24:	e1a00007 	mov	r0, r7
  59dd28:	eb11eae6 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59dd2c:	e5dd012c 	ldrb	r0, [sp, #300]
  59dd30:	e6af3070 	sxtb	r3, r0
  59dd34:	e3730001 	cmn	r3, #1	; 0x1
  59dd38:	0a000106 	beq	59e158 <_Z9FillArrayPN7gameswf7ASArrayERSt6vectorIP10WeaponItem13GameAllocatorIS4_EE+0xb34>
  59dd3c:	e5943000 	ldr	r3, [r4]
  59dd40:	e28d8f46 	add	r8, sp, #280	; 0x118
  59dd44:	e1a00008 	mov	r0, r8
  59dd48:	e3a01003 	mov	r1, #3	; 0x3
  59dd4c:	e28d7058 	add	r7, sp, #88	; 0x58
  59dd50:	e593a01c 	ldr	sl, [r3, #28]
  59dd54:	e3a03001 	mov	r3, #1	; 0x1
  59dd58:	e5cd3118 	strb	r3, [sp, #280]
  59dd5c:	e3a03000 	mov	r3, #0	; 0x0
  59dd60:	e5cd3119 	strb	r3, [sp, #281]
  59dd64:	eb0fa42f 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  59dd68:	e5dd1118 	ldrb	r1, [sp, #280]
  59dd6c:	e59f24a8 	ldr	r2, [pc, #1192]	; 59e21c <_Z9FillArrayPN7gameswf7ASArrayERSt6vectorIP10WeaponItem13GameAllocatorIS4_EE+0xbf8>
  59dd70:	e6af3071 	sxtb	r3, r1
  59dd74:	e08f2002 	add	r2, pc, r2
  59dd78:	e3730001 	cmn	r3, #1	; 0x1
  59dd7c:	e3a01004 	mov	r1, #4	; 0x4
  59dd80:	12880001 	addne	r0, r8, #1	; 0x1
  59dd84:	059d0124 	ldreq	r0, [sp, #292]
  59dd88:	eb0fb188 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  59dd8c:	e59d3128 	ldr	r3, [sp, #296]
  59dd90:	e3e02000 	mvn	r2, #0	; 0x0
  59dd94:	e7d73012 	bfi	r3, r2, #0, #24
  59dd98:	e58d3128 	str	r3, [sp, #296]
  59dd9c:	e1a03c23 	lsr	r3, r3, #24
  59dda0:	e7c0301f 	bfc	r3, #0, #1
  59dda4:	e5cd312b 	strb	r3, [sp, #299]
  59dda8:	e7960005 	ldr	r0, [r6, r5]
  59ddac:	ebfc7026 	bl	4b9e4c <_ZNK8ShopItem14getDescriptionEv>
  59ddb0:	e1a01000 	mov	r1, r0
  59ddb4:	e59d0004 	ldr	r0, [sp, #4]
  59ddb8:	ebfe19e2 	bl	524548 <_ZNK13StringManager9getStringEi>
  59ddbc:	e3a03000 	mov	r3, #0	; 0x0
  59ddc0:	e5cd3059 	strb	r3, [sp, #89]
  59ddc4:	e5cd3058 	strb	r3, [sp, #88]
  59ddc8:	e1a01000 	mov	r1, r0
  59ddcc:	e1a00007 	mov	r0, r7
  59ddd0:	eb11ed35 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  59ddd4:	e1a02007 	mov	r2, r7
  59ddd8:	e1a01008 	mov	r1, r8
  59dddc:	e1a00004 	mov	r0, r4
  59dde0:	e12fff3a 	blx	sl
  59dde4:	e1a00007 	mov	r0, r7
  59dde8:	eb11eab6 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59ddec:	e5dd2118 	ldrb	r2, [sp, #280]
  59ddf0:	e6af3072 	sxtb	r3, r2
  59ddf4:	e3730001 	cmn	r3, #1	; 0x1
  59ddf8:	0a0000d2 	beq	59e148 <_Z9FillArrayPN7gameswf7ASArrayERSt6vectorIP10WeaponItem13GameAllocatorIS4_EE+0xb24>
  59ddfc:	e59dc010 	ldr	ip, [sp, #16]
  59de00:	e79b300c 	ldr	r3, [fp, ip]
  59de04:	e5933000 	ldr	r3, [r3]
  59de08:	e593367c 	ldr	r3, [r3, #1660]
  59de0c:	e3530000 	cmp	r3, #0	; 0x0
  59de10:	ba00009a 	blt	59e080 <_Z9FillArrayPN7gameswf7ASArrayERSt6vectorIP10WeaponItem13GameAllocatorIS4_EE+0xa5c>
  59de14:	e5943000 	ldr	r3, [r4]
  59de18:	e28d70f0 	add	r7, sp, #240	; 0xf0
  59de1c:	e1a00007 	mov	r0, r7
  59de20:	e3a01005 	mov	r1, #5	; 0x5
  59de24:	e28d8040 	add	r8, sp, #64	; 0x40
  59de28:	e593a01c 	ldr	sl, [r3, #28]
  59de2c:	e3a03001 	mov	r3, #1	; 0x1
  59de30:	e5cd30f0 	strb	r3, [sp, #240]
  59de34:	e3a03000 	mov	r3, #0	; 0x0
  59de38:	e5cd30f1 	strb	r3, [sp, #241]
  59de3c:	eb0fa3f9 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  59de40:	e1dd3fd0 	ldrsb	r3, [sp, #240]
  59de44:	e3a01006 	mov	r1, #6	; 0x6
  59de48:	e59f23d0 	ldr	r2, [pc, #976]	; 59e220 <_Z9FillArrayPN7gameswf7ASArrayERSt6vectorIP10WeaponItem13GameAllocatorIS4_EE+0xbfc>
  59de4c:	e3730001 	cmn	r3, #1	; 0x1
  59de50:	12870001 	addne	r0, r7, #1	; 0x1
  59de54:	e08f2002 	add	r2, pc, r2
  59de58:	059d00fc 	ldreq	r0, [sp, #252]
  59de5c:	eb0fb153 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  59de60:	e59d3100 	ldr	r3, [sp, #256]
  59de64:	e3e02000 	mvn	r2, #0	; 0x0
  59de68:	e59d1008 	ldr	r1, [sp, #8]
  59de6c:	e7d73012 	bfi	r3, r2, #0, #24
  59de70:	e58d3100 	str	r3, [sp, #256]
  59de74:	e1a03c23 	lsr	r3, r3, #24
  59de78:	e7c0301f 	bfc	r3, #0, #1
  59de7c:	e5cd3103 	strb	r3, [sp, #259]
  59de80:	e7963005 	ldr	r3, [r6, r5]
  59de84:	e1a00003 	mov	r0, r3
  59de88:	e5933000 	ldr	r3, [r3]
  59de8c:	e1a0e00f 	mov	lr, pc
  59de90:	e593f024 	ldr	pc, [r3, #36]
  59de94:	e1a01007 	mov	r1, r7
  59de98:	e1a02008 	mov	r2, r8
  59de9c:	e3a03001 	mov	r3, #1	; 0x1
  59dea0:	e5cd3040 	strb	r3, [sp, #64]
  59dea4:	e3a03000 	mov	r3, #0	; 0x0
  59dea8:	e5cd3041 	strb	r3, [sp, #65]
  59deac:	e5cd0044 	strb	r0, [sp, #68]
  59deb0:	e1a00004 	mov	r0, r4
  59deb4:	e12fff3a 	blx	sl
  59deb8:	e1a00008 	mov	r0, r8
  59debc:	eb11ea81 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59dec0:	e1dd3fd0 	ldrsb	r3, [sp, #240]
  59dec4:	e3730001 	cmn	r3, #1	; 0x1
  59dec8:	0a0000c2 	beq	59e1d8 <_Z9FillArrayPN7gameswf7ASArrayERSt6vectorIP10WeaponItem13GameAllocatorIS4_EE+0xbb4>
  59decc:	e7963005 	ldr	r3, [r6, r5]
  59ded0:	e59d1008 	ldr	r1, [sp, #8]
  59ded4:	e1a00003 	mov	r0, r3
  59ded8:	e5933000 	ldr	r3, [r3]
  59dedc:	e1a0e00f 	mov	lr, pc
  59dee0:	e593f000 	ldr	pc, [r3]
  59dee4:	e59f3338 	ldr	r3, [pc, #824]	; 59e224 <_Z9FillArrayPN7gameswf7ASArrayERSt6vectorIP10WeaponItem13GameAllocatorIS4_EE+0xc00>
  59dee8:	e79b8003 	ldr	r8, [fp, r3]
  59deec:	e5983000 	ldr	r3, [r8]
  59def0:	e3130001 	tst	r3, #1	; 0x1
  59def4:	e1a0a000 	mov	sl, r0
  59def8:	0a000042 	beq	59e008 <_Z9FillArrayPN7gameswf7ASArrayERSt6vectorIP10WeaponItem13GameAllocatorIS4_EE+0x9e4>
  59defc:	e7963005 	ldr	r3, [r6, r5]
  59df00:	e59f7320 	ldr	r7, [pc, #800]	; 59e228 <_Z9FillArrayPN7gameswf7ASArrayERSt6vectorIP10WeaponItem13GameAllocatorIS4_EE+0xc04>
  59df04:	e5931048 	ldr	r1, [r3, #72]
  59df08:	e79b0007 	ldr	r0, [fp, r7]
  59df0c:	ebfabcd5 	bl	44d268 <_ZN13WeaponManager25getWeaponTypeFromMetatypeEi>
  59df10:	e3700001 	cmn	r0, #1	; 0x1
  59df14:	0a000051 	beq	59e060 <_Z9FillArrayPN7gameswf7ASArrayERSt6vectorIP10WeaponItem13GameAllocatorIS4_EE+0xa3c>
  59df18:	e5943000 	ldr	r3, [r4]
  59df1c:	e28d70dc 	add	r7, sp, #220	; 0xdc
  59df20:	e1a00007 	mov	r0, r7
  59df24:	e3a01008 	mov	r1, #8	; 0x8
  59df28:	e28d8034 	add	r8, sp, #52	; 0x34
  59df2c:	e593901c 	ldr	r9, [r3, #28]
  59df30:	e3a03001 	mov	r3, #1	; 0x1
  59df34:	e5cd30dc 	strb	r3, [sp, #220]
  59df38:	e3a03000 	mov	r3, #0	; 0x0
  59df3c:	e5cd30dd 	strb	r3, [sp, #221]
  59df40:	eb0fa3b8 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  59df44:	e1dd3ddc 	ldrsb	r3, [sp, #220]
  59df48:	e3a01009 	mov	r1, #9	; 0x9
  59df4c:	e59f22d8 	ldr	r2, [pc, #728]	; 59e22c <_Z9FillArrayPN7gameswf7ASArrayERSt6vectorIP10WeaponItem13GameAllocatorIS4_EE+0xc08>
  59df50:	e3730001 	cmn	r3, #1	; 0x1
  59df54:	12870001 	addne	r0, r7, #1	; 0x1
  59df58:	e08f2002 	add	r2, pc, r2
  59df5c:	059d00e8 	ldreq	r0, [sp, #232]
  59df60:	eb0fb112 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  59df64:	e59d30ec 	ldr	r3, [sp, #236]
  59df68:	e3e02000 	mvn	r2, #0	; 0x0
  59df6c:	e1a01007 	mov	r1, r7
  59df70:	e7d73012 	bfi	r3, r2, #0, #24
  59df74:	e58d30ec 	str	r3, [sp, #236]
  59df78:	e1a02008 	mov	r2, r8
  59df7c:	e5cda038 	strb	sl, [sp, #56]
  59df80:	e1a03c23 	lsr	r3, r3, #24
  59df84:	e1a00004 	mov	r0, r4
  59df88:	e7c0301f 	bfc	r3, #0, #1
  59df8c:	e5cd30ef 	strb	r3, [sp, #239]
  59df90:	e3a03001 	mov	r3, #1	; 0x1
  59df94:	e5cd3034 	strb	r3, [sp, #52]
  59df98:	e3a03000 	mov	r3, #0	; 0x0
  59df9c:	e5cd3035 	strb	r3, [sp, #53]
  59dfa0:	e12fff39 	blx	r9
  59dfa4:	e1a00008 	mov	r0, r8
  59dfa8:	eb11ea46 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59dfac:	e1dd3ddc 	ldrsb	r3, [sp, #220]
  59dfb0:	e3730001 	cmn	r3, #1	; 0x1
  59dfb4:	0a00005f 	beq	59e138 <_Z9FillArrayPN7gameswf7ASArrayERSt6vectorIP10WeaponItem13GameAllocatorIS4_EE+0xb14>
  59dfb8:	e28d40c4 	add	r4, sp, #196	; 0xc4
  59dfbc:	e59d0014 	ldr	r0, [sp, #20]
  59dfc0:	e1a01004 	mov	r1, r4
  59dfc4:	e2855004 	add	r5, r5, #4	; 0x4
  59dfc8:	eb0f8468 	bl	97f170 <_ZN7gameswf7ASArray4pushERKNS_7ASValueE>
  59dfcc:	e1a00004 	mov	r0, r4
  59dfd0:	eb11ea3c 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59dfd4:	e59d300c 	ldr	r3, [sp, #12]
  59dfd8:	e5932004 	ldr	r2, [r3, #4]
  59dfdc:	e0863005 	add	r3, r6, r5
  59dfe0:	e1520003 	cmp	r2, r3
  59dfe4:	1afffdb5 	bne	59d6c0 <_Z9FillArrayPN7gameswf7ASArrayERSt6vectorIP10WeaponItem13GameAllocatorIS4_EE+0x9c>
  59dfe8:	e59dc02c 	ldr	ip, [sp, #44]
  59dfec:	e59d21cc 	ldr	r2, [sp, #460]
  59dff0:	e79b300c 	ldr	r3, [fp, ip]
  59dff4:	e5933000 	ldr	r3, [r3]
  59dff8:	e1520003 	cmp	r2, r3
  59dffc:	1a000079 	bne	59e1e8 <_Z9FillArrayPN7gameswf7ASArrayERSt6vectorIP10WeaponItem13GameAllocatorIS4_EE+0xbc4>
  59e000:	e28ddf75 	add	sp, sp, #468	; 0x1d4
  59e004:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  59e008:	e1a00008 	mov	r0, r8
  59e00c:	ebf74ba9 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  59e010:	e3500000 	cmp	r0, #0	; 0x0
  59e014:	0affffb8 	beq	59defc <_Z9FillArrayPN7gameswf7ASArrayERSt6vectorIP10WeaponItem13GameAllocatorIS4_EE+0x8d8>
  59e018:	e59f7208 	ldr	r7, [pc, #520]	; 59e228 <_Z9FillArrayPN7gameswf7ASArrayERSt6vectorIP10WeaponItem13GameAllocatorIS4_EE+0xc04>
  59e01c:	e79b9007 	ldr	r9, [fp, r7]
  59e020:	e1a00009 	mov	r0, r9
  59e024:	ebfab3f6 	bl	44b004 <_ZN13WeaponManagerC1Ev>
  59e028:	e1a00008 	mov	r0, r8
  59e02c:	ebf74c4f 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  59e030:	e59f31f8 	ldr	r3, [pc, #504]	; 59e230 <_Z9FillArrayPN7gameswf7ASArrayERSt6vectorIP10WeaponItem13GameAllocatorIS4_EE+0xc0c>
  59e034:	e1a00009 	mov	r0, r9
  59e038:	e79b1003 	ldr	r1, [fp, r3]
  59e03c:	e59f31f0 	ldr	r3, [pc, #496]	; 59e234 <_Z9FillArrayPN7gameswf7ASArrayERSt6vectorIP10WeaponItem13GameAllocatorIS4_EE+0xc10>
  59e040:	e79b2003 	ldr	r2, [fp, r3]
  59e044:	ebf74a75 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  59e048:	e7963005 	ldr	r3, [r6, r5]
  59e04c:	e79b0007 	ldr	r0, [fp, r7]
  59e050:	e5931048 	ldr	r1, [r3, #72]
  59e054:	ebfabc83 	bl	44d268 <_ZN13WeaponManager25getWeaponTypeFromMetatypeEi>
  59e058:	e3700001 	cmn	r0, #1	; 0x1
  59e05c:	1affffad 	bne	59df18 <_Z9FillArrayPN7gameswf7ASArrayERSt6vectorIP10WeaponItem13GameAllocatorIS4_EE+0x8f4>
  59e060:	e7963005 	ldr	r3, [r6, r5]
  59e064:	e59d1008 	ldr	r1, [sp, #8]
  59e068:	e1a00003 	mov	r0, r3
  59e06c:	e5933000 	ldr	r3, [r3]
  59e070:	e1a0e00f 	mov	lr, pc
  59e074:	e593f038 	ldr	pc, [r3, #56]
  59e078:	e1a0a000 	mov	sl, r0
  59e07c:	eaffffa5 	b	59df18 <_Z9FillArrayPN7gameswf7ASArrayERSt6vectorIP10WeaponItem13GameAllocatorIS4_EE+0x8f4>
  59e080:	e5943000 	ldr	r3, [r4]
  59e084:	e28d7f41 	add	r7, sp, #260	; 0x104
  59e088:	e1a00007 	mov	r0, r7
  59e08c:	e3a01005 	mov	r1, #5	; 0x5
  59e090:	e28d804c 	add	r8, sp, #76	; 0x4c
  59e094:	e593a01c 	ldr	sl, [r3, #28]
  59e098:	e3a03001 	mov	r3, #1	; 0x1
  59e09c:	e5cd3104 	strb	r3, [sp, #260]
  59e0a0:	e3a03000 	mov	r3, #0	; 0x0
  59e0a4:	e5cd3105 	strb	r3, [sp, #261]
  59e0a8:	eb0fa35e 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  59e0ac:	e5dd0104 	ldrb	r0, [sp, #260]
  59e0b0:	e3a01006 	mov	r1, #6	; 0x6
  59e0b4:	e59f217c 	ldr	r2, [pc, #380]	; 59e238 <_Z9FillArrayPN7gameswf7ASArrayERSt6vectorIP10WeaponItem13GameAllocatorIS4_EE+0xc14>
  59e0b8:	e6af3070 	sxtb	r3, r0
  59e0bc:	e08f2002 	add	r2, pc, r2
  59e0c0:	e3730001 	cmn	r3, #1	; 0x1
  59e0c4:	12870001 	addne	r0, r7, #1	; 0x1
  59e0c8:	059d0110 	ldreq	r0, [sp, #272]
  59e0cc:	eb0fb0b7 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  59e0d0:	e59d3114 	ldr	r3, [sp, #276]
  59e0d4:	e3e02000 	mvn	r2, #0	; 0x0
  59e0d8:	e1a01007 	mov	r1, r7
  59e0dc:	e7d73012 	bfi	r3, r2, #0, #24
  59e0e0:	e58d3114 	str	r3, [sp, #276]
  59e0e4:	e3a02000 	mov	r2, #0	; 0x0
  59e0e8:	e1a00004 	mov	r0, r4
  59e0ec:	e1a03c23 	lsr	r3, r3, #24
  59e0f0:	e5cd2050 	strb	r2, [sp, #80]
  59e0f4:	e5cd204d 	strb	r2, [sp, #77]
  59e0f8:	e7c0301f 	bfc	r3, #0, #1
  59e0fc:	e1a02008 	mov	r2, r8
  59e100:	e5cd3117 	strb	r3, [sp, #279]
  59e104:	e3a03001 	mov	r3, #1	; 0x1
  59e108:	e5cd304c 	strb	r3, [sp, #76]
  59e10c:	e12fff3a 	blx	sl
  59e110:	e1a00008 	mov	r0, r8
  59e114:	eb11e9eb 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59e118:	e5dd1104 	ldrb	r1, [sp, #260]
  59e11c:	e6af3071 	sxtb	r3, r1
  59e120:	e3730001 	cmn	r3, #1	; 0x1
  59e124:	1affff68 	bne	59decc <_Z9FillArrayPN7gameswf7ASArrayERSt6vectorIP10WeaponItem13GameAllocatorIS4_EE+0x8a8>
  59e128:	e59d0110 	ldr	r0, [sp, #272]
  59e12c:	e59d110c 	ldr	r1, [sp, #268]
  59e130:	eb0fa2a3 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  59e134:	eaffff64 	b	59decc <_Z9FillArrayPN7gameswf7ASArrayERSt6vectorIP10WeaponItem13GameAllocatorIS4_EE+0x8a8>
  59e138:	e59d00e8 	ldr	r0, [sp, #232]
  59e13c:	e59d10e4 	ldr	r1, [sp, #228]
  59e140:	eb0fa29f 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  59e144:	eaffff9b 	b	59dfb8 <_Z9FillArrayPN7gameswf7ASArrayERSt6vectorIP10WeaponItem13GameAllocatorIS4_EE+0x994>
  59e148:	e59d0124 	ldr	r0, [sp, #292]
  59e14c:	e59d1120 	ldr	r1, [sp, #288]
  59e150:	eb0fa29b 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  59e154:	eaffff28 	b	59ddfc <_Z9FillArrayPN7gameswf7ASArrayERSt6vectorIP10WeaponItem13GameAllocatorIS4_EE+0x7d8>
  59e158:	e59d0138 	ldr	r0, [sp, #312]
  59e15c:	e59d1134 	ldr	r1, [sp, #308]
  59e160:	eb0fa297 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  59e164:	eafffef4 	b	59dd3c <_Z9FillArrayPN7gameswf7ASArrayERSt6vectorIP10WeaponItem13GameAllocatorIS4_EE+0x718>
  59e168:	e59d014c 	ldr	r0, [sp, #332]
  59e16c:	e59d1148 	ldr	r1, [sp, #328]
  59e170:	eb0fa293 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  59e174:	eafffebd 	b	59dc70 <_Z9FillArrayPN7gameswf7ASArrayERSt6vectorIP10WeaponItem13GameAllocatorIS4_EE+0x64c>
  59e178:	e59d0160 	ldr	r0, [sp, #352]
  59e17c:	e59d115c 	ldr	r1, [sp, #348]
  59e180:	eb0fa28f 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  59e184:	eafffe88 	b	59dbac <_Z9FillArrayPN7gameswf7ASArrayERSt6vectorIP10WeaponItem13GameAllocatorIS4_EE+0x588>
  59e188:	e59d0174 	ldr	r0, [sp, #372]
  59e18c:	e59d1170 	ldr	r1, [sp, #368]
  59e190:	eb0fa28b 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  59e194:	eafffe51 	b	59dae0 <_Z9FillArrayPN7gameswf7ASArrayERSt6vectorIP10WeaponItem13GameAllocatorIS4_EE+0x4bc>
  59e198:	e59d0188 	ldr	r0, [sp, #392]
  59e19c:	e59d1184 	ldr	r1, [sp, #388]
  59e1a0:	eb0fa287 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  59e1a4:	eafffe16 	b	59da04 <_Z9FillArrayPN7gameswf7ASArrayERSt6vectorIP10WeaponItem13GameAllocatorIS4_EE+0x3e0>
  59e1a8:	e59d019c 	ldr	r0, [sp, #412]
  59e1ac:	e59d1198 	ldr	r1, [sp, #408]
  59e1b0:	eb0fa283 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  59e1b4:	eafffde3 	b	59d948 <_Z9FillArrayPN7gameswf7ASArrayERSt6vectorIP10WeaponItem13GameAllocatorIS4_EE+0x324>
  59e1b8:	e59d01b0 	ldr	r0, [sp, #432]
  59e1bc:	e59d11ac 	ldr	r1, [sp, #428]
  59e1c0:	eb0fa27f 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  59e1c4:	eafffdb4 	b	59d89c <_Z9FillArrayPN7gameswf7ASArrayERSt6vectorIP10WeaponItem13GameAllocatorIS4_EE+0x278>
  59e1c8:	e59d01c4 	ldr	r0, [sp, #452]
  59e1cc:	e59d11c0 	ldr	r1, [sp, #448]
  59e1d0:	eb0fa27b 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  59e1d4:	eafffd82 	b	59d7e4 <_Z9FillArrayPN7gameswf7ASArrayERSt6vectorIP10WeaponItem13GameAllocatorIS4_EE+0x1c0>
  59e1d8:	e59d00fc 	ldr	r0, [sp, #252]
  59e1dc:	e59d10f8 	ldr	r1, [sp, #248]
  59e1e0:	eb0fa277 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  59e1e4:	eaffff38 	b	59decc <_Z9FillArrayPN7gameswf7ASArrayERSt6vectorIP10WeaponItem13GameAllocatorIS4_EE+0x8a8>
  59e1e8:	ebf74a0f 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  59e1ec:	00003748 	.word	0x00003748
  59e1f0:	008e7e64 	.word	0x008e7e64
  59e1f4:	00004038 	.word	0x00004038
  59e1f8:	0080f660 	.word	0x0080f660
  59e1fc:	0080ef84 	.word	0x0080ef84
  59e200:	007b2580 	.word	0x007b2580
  59e204:	007b25bc 	.word	0x007b25bc
  59e208:	000047e0 	.word	0x000047e0
  59e20c:	007b2214 	.word	0x007b2214
  59e210:	007b20e8 	.word	0x007b20e8
  59e214:	007b2034 	.word	0x007b2034
  59e218:	007b1f98 	.word	0x007b1f98
  59e21c:	007c3fe8 	.word	0x007c3fe8
  59e220:	007b1ddc 	.word	0x007b1ddc
  59e224:	000021d8 	.word	0x000021d8
  59e228:	000020f0 	.word	0x000020f0
  59e22c:	007b1ce0 	.word	0x007b1ce0
  59e230:	00001e00 	.word	0x00001e00
  59e234:	00001838 	.word	0x00001838
  59e238:	007b1b74 	.word	0x007b1b74
