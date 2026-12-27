/* _ZN6Player14grenadePressedEv
 * Player::grenadePressed()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7762
 * Address: 0x004b87d0  Size: 0x494
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 7762
 * Status: analysis listing
 */

004b87d0 <_ZN6Player14grenadePressedEv>:
  4b87d0:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4b87d4:	e59f4460 	ldr	r4, [pc, #1120]	; 4b8c3c <_ZN6Player14grenadePressedEv+0x46c>
  4b87d8:	e59f3460 	ldr	r3, [pc, #1120]	; 4b8c40 <_ZN6Player14grenadePressedEv+0x470>
  4b87dc:	e24dd068 	sub	sp, sp, #104	; 0x68
  4b87e0:	e08f4004 	add	r4, pc, r4
  4b87e4:	e59f6458 	ldr	r6, [pc, #1112]	; 4b8c44 <_ZN6Player14grenadePressedEv+0x474>
  4b87e8:	e1a05000 	mov	r5, r0
  4b87ec:	e7943003 	ldr	r3, [r4, r3]
  4b87f0:	e5d32000 	ldrb	r2, [r3]
  4b87f4:	e3520000 	cmp	r2, #0	; 0x0
  4b87f8:	13a02000 	movne	r2, #0	; 0x0
  4b87fc:	15c32000 	strbne	r2, [r3]
  4b8800:	e7943006 	ldr	r3, [r4, r6]
  4b8804:	e5d33000 	ldrb	r3, [r3]
  4b8808:	e3530000 	cmp	r3, #0	; 0x0
  4b880c:	1a000001 	bne	4b8818 <_ZN6Player14grenadePressedEv+0x48>
  4b8810:	e28dd068 	add	sp, sp, #104	; 0x68
  4b8814:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  4b8818:	ebfb6181 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  4b881c:	e59f3424 	ldr	r3, [pc, #1060]	; 4b8c48 <_ZN6Player14grenadePressedEv+0x478>
  4b8820:	e3a02004 	mov	r2, #4	; 0x4
  4b8824:	e7943003 	ldr	r3, [r4, r3]
  4b8828:	e5931000 	ldr	r1, [r3]
  4b882c:	ebfe53b8 	bl	44d714 <_ZNK13WeaponManager16getWeaponOfClassEP9Characteri>
  4b8830:	e2507000 	subs	r7, r0, #0	; 0x0
  4b8834:	0afffff5 	beq	4b8810 <_ZN6Player14grenadePressedEv+0x40>
  4b8838:	e5951700 	ldr	r1, [r5, #1792]
  4b883c:	ebfe43d5 	bl	449798 <_ZNK6Weapon7hasAmmoEP11WeaponInfos>
  4b8840:	e3500000 	cmp	r0, #0	; 0x0
  4b8844:	0afffff1 	beq	4b8810 <_ZN6Player14grenadePressedEv+0x40>
  4b8848:	e5d5397e 	ldrb	r3, [r5, #2430]
  4b884c:	e3530000 	cmp	r3, #0	; 0x0
  4b8850:	1a0000c3 	bne	4b8b64 <_ZN6Player14grenadePressedEv+0x394>
  4b8854:	e1a00005 	mov	r0, r5
  4b8858:	eb0314c7 	bl	57db7c <_ZN9Character10meleeResetEv>
  4b885c:	e5953960 	ldr	r3, [r5, #2400]
  4b8860:	e3530000 	cmp	r3, #0	; 0x0
  4b8864:	0a0000e4 	beq	4b8bfc <_ZN6Player14grenadePressedEv+0x42c>
  4b8868:	e5d53554 	ldrb	r3, [r5, #1364]
  4b886c:	e3530000 	cmp	r3, #0	; 0x0
  4b8870:	1a000091 	bne	4b8abc <_ZN6Player14grenadePressedEv+0x2ec>
  4b8874:	e5953884 	ldr	r3, [r5, #2180]
  4b8878:	e3530000 	cmp	r3, #0	; 0x0
  4b887c:	0a000007 	beq	4b88a0 <_ZN6Player14grenadePressedEv+0xd0>
  4b8880:	e30038b8 	movw	r3, #2232	; 0x8b8
  4b8884:	e3a00c01 	mov	r0, #256	; 0x100
  4b8888:	e3a01000 	mov	r1, #0	; 0x0
  4b888c:	e18580d3 	ldrd	r8, [r5, r3]
  4b8890:	e0082000 	and	r2, r8, r0
  4b8894:	e0093001 	and	r3, r9, r1
  4b8898:	e3520c01 	cmp	r2, #256	; 0x100
  4b889c:	0a000084 	beq	4b8ab4 <_ZN6Player14grenadePressedEv+0x2e4>
  4b88a0:	e1a00005 	mov	r0, r5
  4b88a4:	e3a01000 	mov	r1, #0	; 0x0
  4b88a8:	eb02c323 	bl	56953c <_ZNK9Character14isInMeleeRangeEP11LevelObject>
  4b88ac:	e3500000 	cmp	r0, #0	; 0x0
  4b88b0:	0a000081 	beq	4b8abc <_ZN6Player14grenadePressedEv+0x2ec>
  4b88b4:	e5d569b4 	ldrb	r6, [r5, #2484]
  4b88b8:	e3560000 	cmp	r6, #0	; 0x0
  4b88bc:	0a0000ae 	beq	4b8b7c <_ZN6Player14grenadePressedEv+0x3ac>
  4b88c0:	e5956960 	ldr	r6, [r5, #2400]
  4b88c4:	e3560000 	cmp	r6, #0	; 0x0
  4b88c8:	0affffd0 	beq	4b8810 <_ZN6Player14grenadePressedEv+0x40>
  4b88cc:	e596304c 	ldr	r3, [r6, #76]
  4b88d0:	e3a01000 	mov	r1, #0	; 0x0
  4b88d4:	e3a00002 	mov	r0, #2	; 0x2
  4b88d8:	e1c381d8 	ldrd	r8, [r3, #24]
  4b88dc:	e0082000 	and	r2, r8, r0
  4b88e0:	e0093001 	and	r3, r9, r1
  4b88e4:	e1921003 	orrs	r1, r2, r3
  4b88e8:	0affffc8 	beq	4b8810 <_ZN6Player14grenadePressedEv+0x40>
  4b88ec:	e5963884 	ldr	r3, [r6, #2180]
  4b88f0:	e3530000 	cmp	r3, #0	; 0x0
  4b88f4:	0a000007 	beq	4b8918 <_ZN6Player14grenadePressedEv+0x148>
  4b88f8:	e30038b8 	movw	r3, #2232	; 0x8b8
  4b88fc:	e3a00c01 	mov	r0, #256	; 0x100
  4b8900:	e3a01000 	mov	r1, #0	; 0x0
  4b8904:	e18680d3 	ldrd	r8, [r6, r3]
  4b8908:	e0082000 	and	r2, r8, r0
  4b890c:	e0093001 	and	r3, r9, r1
  4b8910:	e3520c01 	cmp	r2, #256	; 0x100
  4b8914:	0a0000a7 	beq	4b8bb8 <_ZN6Player14grenadePressedEv+0x3e8>
  4b8918:	e5d6877c 	ldrb	r8, [r6, #1916]
  4b891c:	e3580000 	cmp	r8, #0	; 0x0
  4b8920:	1affffba 	bne	4b8810 <_ZN6Player14grenadePressedEv+0x40>
  4b8924:	e285a070 	add	sl, r5, #112	; 0x70
  4b8928:	e1a00005 	mov	r0, r5
  4b892c:	ebffefed 	bl	4b48e8 <_ZN6Player10setGrenadeEv>
  4b8930:	ebffac49 	bl	4a3a5c <_ZN16AnimationManager11getInstanceEv>
  4b8934:	e3a02077 	mov	r2, #119	; 0x77
  4b8938:	e1a0300a 	mov	r3, sl
  4b893c:	e1a0100a 	mov	r1, sl
  4b8940:	e3a0c080 	mov	ip, #128	; 0x80
  4b8944:	e58dc000 	str	ip, [sp]
  4b8948:	eb04b470 	bl	5e5b10 <_ZNK16AnimationManager15switchAnimationERN4Data12AnimationSetEiRKS1_i>
  4b894c:	ebffac42 	bl	4a3a5c <_ZN16AnimationManager11getInstanceEv>
  4b8950:	e1a0100a 	mov	r1, sl
  4b8954:	e3a02077 	mov	r2, #119	; 0x77
  4b8958:	eb04b93d 	bl	5e6e54 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  4b895c:	e3500000 	cmp	r0, #0	; 0x0
  4b8960:	da0000a9 	ble	4b8c0c <_ZN6Player14grenadePressedEv+0x43c>
  4b8964:	e59f22e0 	ldr	r2, [pc, #736]	; 4b8c4c <_ZN6Player14grenadePressedEv+0x47c>
  4b8968:	e3a03001 	mov	r3, #1	; 0x1
  4b896c:	e5d5c8e0 	ldrb	ip, [r5, #2272]
  4b8970:	e3a01077 	mov	r1, #119	; 0x77
  4b8974:	e1a00005 	mov	r0, r5
  4b8978:	e28da05c 	add	sl, sp, #92	; 0x5c
  4b897c:	e7949002 	ldr	r9, [r4, r2]
  4b8980:	e59f22c8 	ldr	r2, [pc, #712]	; 4b8c50 <_ZN6Player14grenadePressedEv+0x480>
  4b8984:	e5c9c000 	strb	ip, [r9]
  4b8988:	e794e002 	ldr	lr, [r4, r2]
  4b898c:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  4b8990:	e5c588e0 	strb	r8, [r5, #2272]
  4b8994:	e58d8004 	str	r8, [sp, #4]
  4b8998:	e58de000 	str	lr, [sp]
  4b899c:	eb02fa37 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  4b89a0:	e1a00005 	mov	r0, r5
  4b89a4:	e3a01077 	mov	r1, #119	; 0x77
  4b89a8:	e1a02008 	mov	r2, r8
  4b89ac:	eb02b743 	bl	5666c0 <_ZN9Character21setAnimationToMonitorEib>
  4b89b0:	e1a00005 	mov	r0, r5
  4b89b4:	e5953000 	ldr	r3, [r5]
  4b89b8:	e1a0e00f 	mov	lr, pc
  4b89bc:	e593f188 	ldr	pc, [r3, #392]
  4b89c0:	e597e0e8 	ldr	lr, [r7, #232]
  4b89c4:	e595c960 	ldr	ip, [r5, #2400]
  4b89c8:	e1a03005 	mov	r3, r5
  4b89cc:	e59710e4 	ldr	r1, [r7, #228]
  4b89d0:	e5979050 	ldr	r9, [r7, #80]
  4b89d4:	e1a0000c 	mov	r0, ip
  4b89d8:	e08e1001 	add	r1, lr, r1
  4b89dc:	e59cc000 	ldr	ip, [ip]
  4b89e0:	e59720e0 	ldr	r2, [r7, #224]
  4b89e4:	e2611000 	rsb	r1, r1, #0	; 0x0
  4b89e8:	e58d9000 	str	r9, [sp]
  4b89ec:	e1a0e00f 	mov	lr, pc
  4b89f0:	e59cf0d0 	ldr	pc, [ip, #208]
  4b89f4:	e1a00007 	mov	r0, r7
  4b89f8:	ebfe44cb 	bl	449d2c <_ZNK6Weapon11getAmmoTypeEv>
  4b89fc:	ebfe4413 	bl	449a50 <_ZN6Weapon33getProjectileMetatypeFromAmmoTypeEi>
  4b8a00:	e5860904 	str	r0, [r6, #2308]
  4b8a04:	ebfb6106 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  4b8a08:	e1a09000 	mov	r9, r0
  4b8a0c:	e1a00007 	mov	r0, r7
  4b8a10:	ebfe44c5 	bl	449d2c <_ZNK6Weapon11getAmmoTypeEv>
  4b8a14:	e3a02001 	mov	r2, #1	; 0x1
  4b8a18:	e5953700 	ldr	r3, [r5, #1792]
  4b8a1c:	e1a01000 	mov	r1, r0
  4b8a20:	e1a00009 	mov	r0, r9
  4b8a24:	ebfe54a7 	bl	44dcc8 <_ZN13WeaponManager7subAmmoEiiR11WeaponInfos>
  4b8a28:	e5953000 	ldr	r3, [r5]
  4b8a2c:	e1a01005 	mov	r1, r5
  4b8a30:	e1a0000a 	mov	r0, sl
  4b8a34:	e1a0e00f 	mov	lr, pc
  4b8a38:	e593f06c 	ldr	pc, [r3, #108]
  4b8a3c:	e1a0100a 	mov	r1, sl
  4b8a40:	e1a00006 	mov	r0, r6
  4b8a44:	eb02df4e 	bl	570784 <_ZN9Character18setTurnTowardPointERKN6glitch4core8vector3dIfEE>
  4b8a48:	ebffac03 	bl	4a3a5c <_ZN16AnimationManager11getInstanceEv>
  4b8a4c:	e1a05000 	mov	r5, r0
  4b8a50:	ebffac01 	bl	4a3a5c <_ZN16AnimationManager11getInstanceEv>
  4b8a54:	e597107c 	ldr	r1, [r7, #124]
  4b8a58:	eb04b8ef 	bl	5e6e1c <_ZNK16AnimationManager15getAnimationSetEi>
  4b8a5c:	e1a01006 	mov	r1, r6
  4b8a60:	e2862070 	add	r2, r6, #112	; 0x70
  4b8a64:	e1a03000 	mov	r3, r0
  4b8a68:	e1a00005 	mov	r0, r5
  4b8a6c:	eb04b3fb 	bl	5e5a60 <_ZNK16AnimationManager16switchAnimationsERK9CharacterRN4Data12AnimationSetERKS4_>
  4b8a70:	e3a01046 	mov	r1, #70	; 0x46
  4b8a74:	e3a0207a 	mov	r2, #122	; 0x7a
  4b8a78:	e1a00006 	mov	r0, r6
  4b8a7c:	eb02f9ca 	bl	5771ac <_ZN9Character9setActionEii>
  4b8a80:	e1a00006 	mov	r0, r6
  4b8a84:	eb0312f3 	bl	57d658 <_ZN9Character8fallDownEv>
  4b8a88:	e1a02008 	mov	r2, r8
  4b8a8c:	e5963000 	ldr	r3, [r6]
  4b8a90:	e1a00006 	mov	r0, r6
  4b8a94:	e3a0102a 	mov	r1, #42	; 0x2a
  4b8a98:	e1a0e00f 	mov	lr, pc
  4b8a9c:	e593f028 	ldr	pc, [r3, #40]
  4b8aa0:	e59f31ac 	ldr	r3, [pc, #428]	; 4b8c54 <_ZN6Player14grenadePressedEv+0x484>
  4b8aa4:	e3a02001 	mov	r2, #1	; 0x1
  4b8aa8:	e7943003 	ldr	r3, [r4, r3]
  4b8aac:	e5c32000 	strb	r2, [r3]
  4b8ab0:	eaffff56 	b	4b8810 <_ZN6Player14grenadePressedEv+0x40>
  4b8ab4:	e3530000 	cmp	r3, #0	; 0x0
  4b8ab8:	1affff78 	bne	4b88a0 <_ZN6Player14grenadePressedEv+0xd0>
  4b8abc:	e1a00005 	mov	r0, r5
  4b8ac0:	e3a08000 	mov	r8, #0	; 0x0
  4b8ac4:	ebffef87 	bl	4b48e8 <_ZN6Player10setGrenadeEv>
  4b8ac8:	e1a00007 	mov	r0, r7
  4b8acc:	e1a01005 	mov	r1, r5
  4b8ad0:	ebfe474b 	bl	44a804 <_ZN6Weapon10checkSoundEP9Character>
  4b8ad4:	e1a01008 	mov	r1, r8
  4b8ad8:	e1a02008 	mov	r2, r8
  4b8adc:	e5953000 	ldr	r3, [r5]
  4b8ae0:	e1a00005 	mov	r0, r5
  4b8ae4:	e1a0e00f 	mov	lr, pc
  4b8ae8:	e593f18c 	ldr	pc, [r3, #396]
  4b8aec:	ebfb4823 	bl	38ab80 <_ZN11Application7getTimeEv>
  4b8af0:	e59f3160 	ldr	r3, [pc, #352]	; 4b8c58 <_ZN6Player14grenadePressedEv+0x488>
  4b8af4:	e7943003 	ldr	r3, [r4, r3]
  4b8af8:	e5830000 	str	r0, [r3]
  4b8afc:	e1a00007 	mov	r0, r7
  4b8b00:	ebfe4485 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  4b8b04:	e350001c 	cmp	r0, #28	; 0x1c
  4b8b08:	0a00002d 	beq	4b8bc4 <_ZN6Player14grenadePressedEv+0x3f4>
  4b8b0c:	ebfb6087 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4b8b10:	e59f2144 	ldr	r2, [pc, #324]	; 4b8c5c <_ZN6Player14grenadePressedEv+0x48c>
  4b8b14:	e28d5008 	add	r5, sp, #8	; 0x8
  4b8b18:	e3a03000 	mov	r3, #0	; 0x0
  4b8b1c:	e08f2002 	add	r2, pc, r2
  4b8b20:	e58d8000 	str	r8, [sp]
  4b8b24:	e1a01000 	mov	r1, r0
  4b8b28:	e1a00005 	mov	r0, r5
  4b8b2c:	eb01919f 	bl	51d1b0 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x22f4>
  4b8b30:	e1a00005 	mov	r0, r5
  4b8b34:	eb117f2f 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4b8b38:	ebfb47ee 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b8b3c:	e3a01000 	mov	r1, #0	; 0x0
  4b8b40:	ebfdaf62 	bl	4248d0 <_ZN11CHudManager12pokeThrowBarEb>
  4b8b44:	e59f3108 	ldr	r3, [pc, #264]	; 4b8c54 <_ZN6Player14grenadePressedEv+0x484>
  4b8b48:	e7942006 	ldr	r2, [r4, r6]
  4b8b4c:	e3a01000 	mov	r1, #0	; 0x0
  4b8b50:	e7943003 	ldr	r3, [r4, r3]
  4b8b54:	e5c21000 	strb	r1, [r2]
  4b8b58:	e3a02001 	mov	r2, #1	; 0x1
  4b8b5c:	e5c32000 	strb	r2, [r3]
  4b8b60:	eaffff2a 	b	4b8810 <_ZN6Player14grenadePressedEv+0x40>
  4b8b64:	e1a00005 	mov	r0, r5
  4b8b68:	eb031dc2 	bl	580278 <_ZN9Character13stopSprintingEv>
  4b8b6c:	ebfb47e1 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b8b70:	e3a01001 	mov	r1, #1	; 0x1
  4b8b74:	ebfda775 	bl	422950 <_ZN11CHudManager10hideSprintEb>
  4b8b78:	eaffff35 	b	4b8854 <_ZN6Player14grenadePressedEv+0x84>
  4b8b7c:	e1a00005 	mov	r0, r5
  4b8b80:	eb031ab7 	bl	57f664 <_ZN9Character19getAttackableTargetEv>
  4b8b84:	e3500000 	cmp	r0, #0	; 0x0
  4b8b88:	e5850964 	str	r0, [r5, #2404]
  4b8b8c:	0affff4b 	beq	4b88c0 <_ZN6Player14grenadePressedEv+0xf0>
  4b8b90:	e1a01000 	mov	r1, r0
  4b8b94:	e1a00005 	mov	r0, r5
  4b8b98:	eb031761 	bl	57e924 <_ZN9Character12canSeeTargetEP11LevelObject>
  4b8b9c:	e3500000 	cmp	r0, #0	; 0x0
  4b8ba0:	0affff46 	beq	4b88c0 <_ZN6Player14grenadePressedEv+0xf0>
  4b8ba4:	e1a02006 	mov	r2, r6
  4b8ba8:	e1a00005 	mov	r0, r5
  4b8bac:	e5951964 	ldr	r1, [r5, #2404]
  4b8bb0:	ebffdbfe 	bl	4afbb0 <_ZN6Player10lockTargetEP11LevelObjectb>
  4b8bb4:	eaffff41 	b	4b88c0 <_ZN6Player14grenadePressedEv+0xf0>
  4b8bb8:	e3530000 	cmp	r3, #0	; 0x0
  4b8bbc:	1affff55 	bne	4b8918 <_ZN6Player14grenadePressedEv+0x148>
  4b8bc0:	eaffff12 	b	4b8810 <_ZN6Player14grenadePressedEv+0x40>
  4b8bc4:	ebfb6059 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4b8bc8:	e59f2090 	ldr	r2, [pc, #144]	; 4b8c60 <_ZN6Player14grenadePressedEv+0x490>
  4b8bcc:	e28d5030 	add	r5, sp, #48	; 0x30
  4b8bd0:	e3a03000 	mov	r3, #0	; 0x0
  4b8bd4:	e08f2002 	add	r2, pc, r2
  4b8bd8:	e58d8000 	str	r8, [sp]
  4b8bdc:	e1a01000 	mov	r1, r0
  4b8be0:	e1a00005 	mov	r0, r5
  4b8be4:	eb019171 	bl	51d1b0 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x22f4>
  4b8be8:	e1a00005 	mov	r0, r5
  4b8bec:	eb117f01 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4b8bf0:	e1a00007 	mov	r0, r7
  4b8bf4:	ebfe3980 	bl	4471fc <_ZN6Weapon17startGrenadeTimerEv>
  4b8bf8:	eaffffce 	b	4b8b38 <_ZN6Player14grenadePressedEv+0x368>
  4b8bfc:	e1a00005 	mov	r0, r5
  4b8c00:	eb031a97 	bl	57f664 <_ZN9Character19getAttackableTargetEv>
  4b8c04:	e5850964 	str	r0, [r5, #2404]
  4b8c08:	eaffff16 	b	4b8868 <_ZN6Player14grenadePressedEv+0x98>
  4b8c0c:	e5953000 	ldr	r3, [r5]
  4b8c10:	e1a00005 	mov	r0, r5
  4b8c14:	e5934120 	ldr	r4, [r3, #288]
  4b8c18:	e1a0e00f 	mov	lr, pc
  4b8c1c:	e593f164 	ldr	pc, [r3, #356]
  4b8c20:	ebfe443d 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  4b8c24:	e1a01000 	mov	r1, r0
  4b8c28:	e1a00005 	mov	r0, r5
  4b8c2c:	e12fff34 	blx	r4
  4b8c30:	e1a00005 	mov	r0, r5
  4b8c34:	eb030578 	bl	57a21c <_ZN9Character11leaveCombatEv>
  4b8c38:	eafffef4 	b	4b8810 <_ZN6Player14grenadePressedEv+0x40>
  4b8c3c:	009cccc4 	.word	0x009cccc4
  4b8c40:	000029d4 	.word	0x000029d4
  4b8c44:	00002344 	.word	0x00002344
  4b8c48:	00003748 	.word	0x00003748
  4b8c4c:	00000edc 	.word	0x00000edc
  4b8c50:	00004004 	.word	0x00004004
  4b8c54:	00003768 	.word	0x00003768
  4b8c58:	00000be8 	.word	0x00000be8
  4b8c5c:	00882518 	.word	0x00882518
  4b8c60:	00882454 	.word	0x00882454
