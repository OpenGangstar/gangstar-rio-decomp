/* _ZN3NPC11updateStateEv
 * NPC::updateState()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14386
 * Address: 0x004a979c  Size: 0x1e24
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPC
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14386
 * Status: analysis listing
 */

004a979c <_ZN3NPC11updateStateEv>:
  4a979c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4a97a0:	ed2d8b02 	vstmdb	sp!, {d8}
  4a97a4:	e59f5438 	ldr	r5, [pc, #1080]	; 4a9be4 <_ZN3NPC11updateStateEv+0x448>
  4a97a8:	e1a04000 	mov	r4, r0
  4a97ac:	e59f6434 	ldr	r6, [pc, #1076]	; 4a9be8 <_ZN3NPC11updateStateEv+0x44c>
  4a97b0:	e24ddf51 	sub	sp, sp, #324	; 0x144
  4a97b4:	e08f5005 	add	r5, pc, r5
  4a97b8:	eb039a4d 	bl	5900f4 <_ZN9Character11updateStateEv>
  4a97bc:	e28d0e13 	add	r0, sp, #304	; 0x130
  4a97c0:	e1a01004 	mov	r1, r4
  4a97c4:	e5943000 	ldr	r3, [r4]
  4a97c8:	e1a0e00f 	mov	lr, pc
  4a97cc:	e593f06c 	ldr	pc, [r3, #108]
  4a97d0:	e7953006 	ldr	r3, [r5, r6]
  4a97d4:	e28d0f49 	add	r0, sp, #292	; 0x124
  4a97d8:	e5933000 	ldr	r3, [r3]
  4a97dc:	e1a01003 	mov	r1, r3
  4a97e0:	e5933000 	ldr	r3, [r3]
  4a97e4:	e1a0e00f 	mov	lr, pc
  4a97e8:	e593f06c 	ldr	pc, [r3, #108]
  4a97ec:	ed9d7a4d 	flds	s14, [sp, #308]
  4a97f0:	eddd7a4a 	flds	s15, [sp, #296]
  4a97f4:	ee777a67 	fsubs	s15, s14, s15
  4a97f8:	eddd6a4c 	flds	s13, [sp, #304]
  4a97fc:	ed9d7a49 	flds	s14, [sp, #292]
  4a9800:	e5d4295c 	ldrb	r2, [r4, #2396]
  4a9804:	ee677aa7 	fmuls	s15, s15, s15
  4a9808:	ee367ac7 	fsubs	s14, s13, s14
  4a980c:	eddd6a4e 	flds	s13, [sp, #312]
  4a9810:	ee477a07 	fmacs	s15, s14, s14
  4a9814:	ed9d7a4b 	flds	s14, [sp, #300]
  4a9818:	ee367ac7 	fsubs	s14, s13, s14
  4a981c:	ee477a07 	fmacs	s15, s14, s14
  4a9820:	ed9f7aee 	flds	s14, [pc, #952]
  4a9824:	eef47ac7 	fcmpes	s15, s14
  4a9828:	eef1fa10 	fmstat
  4a982c:	83a03000 	movhi	r3, #0	; 0x0
  4a9830:	93a03001 	movls	r3, #1	; 0x1
  4a9834:	e3520000 	cmp	r2, #0	; 0x0
  4a9838:	e5c43a70 	strb	r3, [r4, #2672]
  4a983c:	0a000007 	beq	4a9860 <_ZN3NPC11updateStateEv+0xc4>
  4a9840:	e2840e95 	add	r0, r4, #2384	; 0x950
  4a9844:	ed907a00 	flds	s14, [r0]
  4a9848:	ee277a07 	fmuls	s14, s14, s14
  4a984c:	eeb47ae7 	fcmpes	s14, s15
  4a9850:	eef1fa10 	fmstat
  4a9854:	a5943670 	ldrge	r3, [r4, #1648]
  4a9858:	a3833010 	orrge	r3, r3, #16	; 0x10
  4a985c:	a5843670 	strge	r3, [r4, #1648]
  4a9860:	e5943850 	ldr	r3, [r4, #2128]
  4a9864:	e3530000 	cmp	r3, #0	; 0x0
  4a9868:	0a00003c 	beq	4a9960 <_ZN3NPC11updateStateEv+0x1c4>
  4a986c:	e5943000 	ldr	r3, [r4]
  4a9870:	e1a00004 	mov	r0, r4
  4a9874:	e3a01007 	mov	r1, #7	; 0x7
  4a9878:	e1a0e00f 	mov	lr, pc
  4a987c:	e593f024 	ldr	pc, [r3, #36]
  4a9880:	e3500000 	cmp	r0, #0	; 0x0
  4a9884:	1a000200 	bne	4aa08c <_ZN3NPC11updateStateEv+0x8f0>
  4a9888:	e5943000 	ldr	r3, [r4]
  4a988c:	e1a00004 	mov	r0, r4
  4a9890:	e3a01029 	mov	r1, #41	; 0x29
  4a9894:	e1a0e00f 	mov	lr, pc
  4a9898:	e593f024 	ldr	pc, [r3, #36]
  4a989c:	e3500000 	cmp	r0, #0	; 0x0
  4a98a0:	1a0003f9 	bne	4aa88c <_ZN3NPC11updateStateEv+0x10f0>
  4a98a4:	e5943884 	ldr	r3, [r4, #2180]
  4a98a8:	e3530000 	cmp	r3, #0	; 0x0
  4a98ac:	0a000007 	beq	4a98d0 <_ZN3NPC11updateStateEv+0x134>
  4a98b0:	e30038b8 	movw	r3, #2232	; 0x8b8
  4a98b4:	e3a00c01 	mov	r0, #256	; 0x100
  4a98b8:	e3a01000 	mov	r1, #0	; 0x0
  4a98bc:	e18480d3 	ldrd	r8, [r4, r3]
  4a98c0:	e0082000 	and	r2, r8, r0
  4a98c4:	e0093001 	and	r3, r9, r1
  4a98c8:	e3520c01 	cmp	r2, #256	; 0x100
  4a98cc:	0a0003ae 	beq	4aa78c <_ZN3NPC11updateStateEv+0xff0>
  4a98d0:	e5943000 	ldr	r3, [r4]
  4a98d4:	e1a00004 	mov	r0, r4
  4a98d8:	e3a01015 	mov	r1, #21	; 0x15
  4a98dc:	e1a0e00f 	mov	lr, pc
  4a98e0:	e593f024 	ldr	pc, [r3, #36]
  4a98e4:	e3500000 	cmp	r0, #0	; 0x0
  4a98e8:	0a000502 	beq	4aacf8 <_ZN3NPC11updateStateEv+0x155c>
  4a98ec:	e5943850 	ldr	r3, [r4, #2128]
  4a98f0:	e1a00003 	mov	r0, r3
  4a98f4:	e5933000 	ldr	r3, [r3]
  4a98f8:	e1a0e00f 	mov	lr, pc
  4a98fc:	e593f140 	ldr	pc, [r3, #320]
  4a9900:	e3e01000 	mvn	r1, #0	; 0x0
  4a9904:	e1a07000 	mov	r7, r0
  4a9908:	eb05d8fc 	bl	61fd00 <_ZNK7Vehicle11getFreeSeatEi>
  4a990c:	e3700001 	cmn	r0, #1	; 0x1
  4a9910:	0a000479 	beq	4aaafc <_ZN3NPC11updateStateEv+0x1360>
  4a9914:	e1a00004 	mov	r0, r4
  4a9918:	e1a01007 	mov	r1, r7
  4a991c:	eb035214 	bl	57e174 <_ZN9Character12aiSetVehicleEP11LevelObject>
  4a9920:	e1a00004 	mov	r0, r4
  4a9924:	e5943000 	ldr	r3, [r4]
  4a9928:	e3a0109b 	mov	r1, #155	; 0x9b
  4a992c:	e3a02000 	mov	r2, #0	; 0x0
  4a9930:	e1a0e00f 	mov	lr, pc
  4a9934:	e593f028 	ldr	pc, [r3, #40]
  4a9938:	e5943670 	ldr	r3, [r4, #1648]
  4a993c:	e3a01001 	mov	r1, #1	; 0x1
  4a9940:	e1a02007 	mov	r2, r7
  4a9944:	e3c33020 	bic	r3, r3, #32	; 0x20
  4a9948:	e594c000 	ldr	ip, [r4]
  4a994c:	e5843670 	str	r3, [r4, #1648]
  4a9950:	e1a00004 	mov	r0, r4
  4a9954:	e1a03001 	mov	r3, r1
  4a9958:	e1a0e00f 	mov	lr, pc
  4a995c:	e59cf1e4 	ldr	pc, [ip, #484]
  4a9960:	e5d4377e 	ldrb	r3, [r4, #1918]
  4a9964:	e3530000 	cmp	r3, #0	; 0x0
  4a9968:	1a0001d0 	bne	4aa0b0 <_ZN3NPC11updateStateEv+0x914>
  4a996c:	e1a00004 	mov	r0, r4
  4a9970:	eb03a645 	bl	59328c <_ZNK9Character12isAggressiveEv>
  4a9974:	e2501000 	subs	r1, r0, #0	; 0x0
  4a9978:	0a00010b 	beq	4a9dac <_ZN3NPC11updateStateEv+0x610>
  4a997c:	e594362c 	ldr	r3, [r4, #1580]
  4a9980:	e3530002 	cmp	r3, #2	; 0x2
  4a9984:	ca0002c7 	bgt	4aa4a8 <_ZN3NPC11updateStateEv+0xd0c>
  4a9988:	e5d4361d 	ldrb	r3, [r4, #1565]
  4a998c:	e3530000 	cmp	r3, #0	; 0x0
  4a9990:	0a0001d5 	beq	4aa0ec <_ZN3NPC11updateStateEv+0x950>
  4a9994:	e5d438f4 	ldrb	r3, [r4, #2292]
  4a9998:	e3a01000 	mov	r1, #0	; 0x0
  4a999c:	e1a00004 	mov	r0, r4
  4a99a0:	e1a02001 	mov	r2, r1
  4a99a4:	e3530000 	cmp	r3, #0	; 0x0
  4a99a8:	15943670 	ldrne	r3, [r4, #1648]
  4a99ac:	13833010 	orrne	r3, r3, #16	; 0x10
  4a99b0:	15843670 	strne	r3, [r4, #1648]
  4a99b4:	eb0347eb 	bl	57b968 <_ZN9Character11setAttackedEP11LevelObjectb>
  4a99b8:	e59f822c 	ldr	r8, [pc, #556]	; 4a9bec <_ZN3NPC11updateStateEv+0x450>
  4a99bc:	e5942050 	ldr	r2, [r4, #80]
  4a99c0:	e7953008 	ldr	r3, [r5, r8]
  4a99c4:	e1a01302 	lsl	r1, r2, #6
  4a99c8:	e5933010 	ldr	r3, [r3, #16]
  4a99cc:	e0412182 	sub	r2, r1, r2, lsl #3
  4a99d0:	e0833002 	add	r3, r3, r2
  4a99d4:	e5932028 	ldr	r2, [r3, #40]
  4a99d8:	e5933024 	ldr	r3, [r3, #36]
  4a99dc:	e1530002 	cmp	r3, r2
  4a99e0:	0a0000fa 	beq	4a9dd0 <_ZN3NPC11updateStateEv+0x634>
  4a99e4:	e5933000 	ldr	r3, [r3]
  4a99e8:	e3530000 	cmp	r3, #0	; 0x0
  4a99ec:	ba0000f7 	blt	4a9dd0 <_ZN3NPC11updateStateEv+0x634>
  4a99f0:	ebfb9d5b 	bl	390f64 <_ZN18WantedLevelManager11getInstanceEv>
  4a99f4:	e1a01004 	mov	r1, r4
  4a99f8:	ebfea077 	bl	451bdc <_ZNK18WantedLevelManager10isAffectedERK11LevelObject>
  4a99fc:	e3500000 	cmp	r0, #0	; 0x0
  4a9a00:	0a0000f2 	beq	4a9dd0 <_ZN3NPC11updateStateEv+0x634>
  4a9a04:	ebfb9d56 	bl	390f64 <_ZN18WantedLevelManager11getInstanceEv>
  4a9a08:	e5903004 	ldr	r3, [r0, #4]
  4a9a0c:	e3530000 	cmp	r3, #0	; 0x0
  4a9a10:	da000360 	ble	4aa798 <_ZN3NPC11updateStateEv+0xffc>
  4a9a14:	e7959006 	ldr	r9, [r5, r6]
  4a9a18:	e28daf46 	add	sl, sp, #280	; 0x118
  4a9a1c:	e1a0000a 	mov	r0, sl
  4a9a20:	e28d7f43 	add	r7, sp, #268	; 0x10c
  4a9a24:	e5993000 	ldr	r3, [r9]
  4a9a28:	e1a01003 	mov	r1, r3
  4a9a2c:	e5933000 	ldr	r3, [r3]
  4a9a30:	e1a0e00f 	mov	lr, pc
  4a9a34:	e593f06c 	ldr	pc, [r3, #108]
  4a9a38:	e5943000 	ldr	r3, [r4]
  4a9a3c:	e1a00007 	mov	r0, r7
  4a9a40:	e1a01004 	mov	r1, r4
  4a9a44:	e1a0e00f 	mov	lr, pc
  4a9a48:	e593f06c 	ldr	pc, [r3, #108]
  4a9a4c:	e1a01007 	mov	r1, r7
  4a9a50:	e1a0000a 	mov	r0, sl
  4a9a54:	ebfd2cdd 	bl	3f4dd0 <_ZNK6glitch4core8vector3dIfE17getDistanceFromSQERKS2_>
  4a9a58:	e2841e93 	add	r1, r4, #2352	; 0x930
  4a9a5c:	e2811008 	add	r1, r1, #8	; 0x8
  4a9a60:	edd17a00 	flds	s15, [r1]
  4a9a64:	ee677aa7 	fmuls	s15, s15, s15
  4a9a68:	ee070a10 	fmsr	s14, r0
  4a9a6c:	eeb47a67 	fcmps	s14, s15
  4a9a70:	eef1fa10 	fmstat
  4a9a74:	9a000490 	bls	4aacbc <_ZN3NPC11updateStateEv+0x1520>
  4a9a78:	e59f3170 	ldr	r3, [pc, #368]	; 4a9bf0 <_ZN3NPC11updateStateEv+0x454>
  4a9a7c:	e7953003 	ldr	r3, [r5, r3]
  4a9a80:	e5d33000 	ldrb	r3, [r3]
  4a9a84:	e3530000 	cmp	r3, #0	; 0x0
  4a9a88:	0a000400 	beq	4aaa90 <_ZN3NPC11updateStateEv+0x12f4>
  4a9a8c:	e5943670 	ldr	r3, [r4, #1648]
  4a9a90:	e3833010 	orr	r3, r3, #16	; 0x10
  4a9a94:	e5843670 	str	r3, [r4, #1648]
  4a9a98:	e7957006 	ldr	r7, [r5, r6]
  4a9a9c:	e3833010 	orr	r3, r3, #16	; 0x10
  4a9aa0:	e5972000 	ldr	r2, [r7]
  4a9aa4:	e5843670 	str	r3, [r4, #1648]
  4a9aa8:	e5842960 	str	r2, [r4, #2400]
  4a9aac:	ebfb8433 	bl	38ab80 <_ZN11Application7getTimeEv>
  4a9ab0:	e5d438f4 	ldrb	r3, [r4, #2292]
  4a9ab4:	e3530000 	cmp	r3, #0	; 0x0
  4a9ab8:	e58409c8 	str	r0, [r4, #2504]
  4a9abc:	0a000403 	beq	4aaad0 <_ZN3NPC11updateStateEv+0x1334>
  4a9ac0:	e5d43774 	ldrb	r3, [r4, #1908]
  4a9ac4:	e3530000 	cmp	r3, #0	; 0x0
  4a9ac8:	1a00002b 	bne	4a9b7c <_ZN3NPC11updateStateEv+0x3e0>
  4a9acc:	e5973000 	ldr	r3, [r7]
  4a9ad0:	e5932884 	ldr	r2, [r3, #2180]
  4a9ad4:	e3520000 	cmp	r2, #0	; 0x0
  4a9ad8:	0a000008 	beq	4a9b00 <_ZN3NPC11updateStateEv+0x364>
  4a9adc:	e30028b8 	movw	r2, #2232	; 0x8b8
  4a9ae0:	e3a0ac01 	mov	sl, #256	; 0x100
  4a9ae4:	e3a0b000 	mov	fp, #0	; 0x0
  4a9ae8:	e18300d2 	ldrd	r0, [r3, r2]
  4a9aec:	e1cd02f8 	strd	r0, [sp, #40]
  4a9af0:	e000000a 	and	r0, r0, sl
  4a9af4:	e3500c01 	cmp	r0, #256	; 0x100
  4a9af8:	e001100b 	and	r1, r1, fp
  4a9afc:	0a00061f 	beq	4ab380 <_ZN3NPC11updateStateEv+0x1be4>
  4a9b00:	ebfb9d17 	bl	390f64 <_ZN18WantedLevelManager11getInstanceEv>
  4a9b04:	e5903004 	ldr	r3, [r0, #4]
  4a9b08:	e3530001 	cmp	r3, #1	; 0x1
  4a9b0c:	da0003ec 	ble	4aaac4 <_ZN3NPC11updateStateEv+0x1328>
  4a9b10:	e5943884 	ldr	r3, [r4, #2180]
  4a9b14:	e3530000 	cmp	r3, #0	; 0x0
  4a9b18:	0a000017 	beq	4a9b7c <_ZN3NPC11updateStateEv+0x3e0>
  4a9b1c:	e30028b8 	movw	r2, #2232	; 0x8b8
  4a9b20:	e184a0d2 	ldrd	sl, [r4, r2]
  4a9b24:	e1cda2f8 	strd	sl, [sp, #40]
  4a9b28:	e3a0ac01 	mov	sl, #256	; 0x100
  4a9b2c:	e1cd02d8 	ldrd	r0, [sp, #40]
  4a9b30:	e3a0b000 	mov	fp, #0	; 0x0
  4a9b34:	e000000a 	and	r0, r0, sl
  4a9b38:	e001100b 	and	r1, r1, fp
  4a9b3c:	e3500c01 	cmp	r0, #256	; 0x100
  4a9b40:	1a00000d 	bne	4a9b7c <_ZN3NPC11updateStateEv+0x3e0>
  4a9b44:	e3510000 	cmp	r1, #0	; 0x0
  4a9b48:	1a00000b 	bne	4a9b7c <_ZN3NPC11updateStateEv+0x3e0>
  4a9b4c:	e5932050 	ldr	r2, [r3, #80]
  4a9b50:	e7951008 	ldr	r1, [r5, r8]
  4a9b54:	e1a00302 	lsl	r0, r2, #6
  4a9b58:	e5911010 	ldr	r1, [r1, #16]
  4a9b5c:	e0402182 	sub	r2, r0, r2, lsl #3
  4a9b60:	e0812002 	add	r2, r1, r2
  4a9b64:	e5922010 	ldr	r2, [r2, #16]
  4a9b68:	e3520006 	cmp	r2, #6	; 0x6
  4a9b6c:	0a000002 	beq	4a9b7c <_ZN3NPC11updateStateEv+0x3e0>
  4a9b70:	e5933364 	ldr	r3, [r3, #868]
  4a9b74:	e3530000 	cmp	r3, #0	; 0x0
  4a9b78:	0a0003d4 	beq	4aaad0 <_ZN3NPC11updateStateEv+0x1334>
  4a9b7c:	e5943670 	ldr	r3, [r4, #1648]
  4a9b80:	e3833c02 	orr	r3, r3, #512	; 0x200
  4a9b84:	e5843670 	str	r3, [r4, #1648]
  4a9b88:	e59f3064 	ldr	r3, [pc, #100]	; 4a9bf4 <_ZN3NPC11updateStateEv+0x458>
  4a9b8c:	e7957003 	ldr	r7, [r5, r3]
  4a9b90:	e5970000 	ldr	r0, [r7]
  4a9b94:	e3500000 	cmp	r0, #0	; 0x0
  4a9b98:	0a000350 	beq	4aa8e0 <_ZN3NPC11updateStateEv+0x1144>
  4a9b9c:	e7953006 	ldr	r3, [r5, r6]
  4a9ba0:	e59418d0 	ldr	r1, [r4, #2256]
  4a9ba4:	e5933000 	ldr	r3, [r3]
  4a9ba8:	e59328d0 	ldr	r2, [r3, #2256]
  4a9bac:	ebff815b 	bl	48a120 <_ZN15FactionsManager10isFriendlyEii>
  4a9bb0:	e3500000 	cmp	r0, #0	; 0x0
  4a9bb4:	1a000174 	bne	4aa18c <_ZN3NPC11updateStateEv+0x9f0>
  4a9bb8:	e2840e93 	add	r0, r4, #2352	; 0x930
  4a9bbc:	e2800004 	add	r0, r0, #4	; 0x4
  4a9bc0:	edd07a00 	flds	s15, [r0]
  4a9bc4:	eef57ac0 	fcmpezs	s15
  4a9bc8:	eef1fa10 	fmstat
  4a9bcc:	ca0001c9 	bgt	4aa2f8 <_ZN3NPC11updateStateEv+0xb5c>
  4a9bd0:	e5943670 	ldr	r3, [r4, #1648]
  4a9bd4:	e3130010 	tst	r3, #16	; 0x10
  4a9bd8:	1a000150 	bne	4aa120 <_ZN3NPC11updateStateEv+0x984>
  4a9bdc:	ea000007 	b	4a9c00 <_ZN3NPC11updateStateEv+0x464>
  4a9be0:	49742400 	.word	0x49742400
  4a9be4:	009dbcf0 	.word	0x009dbcf0
  4a9be8:	00003748 	.word	0x00003748
  4a9bec:	00003600 	.word	0x00003600
  4a9bf0:	00001d38 	.word	0x00001d38
  4a9bf4:	00002ee4 	.word	0x00002ee4
  4a9bf8:	000031c4 	.word	0x000031c4
  4a9bfc:	42480000 	.word	0x42480000
  4a9c00:	e5943884 	ldr	r3, [r4, #2180]
  4a9c04:	e3530000 	cmp	r3, #0	; 0x0
  4a9c08:	0a000007 	beq	4a9c2c <_ZN3NPC11updateStateEv+0x490>
  4a9c0c:	e30038b8 	movw	r3, #2232	; 0x8b8
  4a9c10:	e3a00c01 	mov	r0, #256	; 0x100
  4a9c14:	e3a01000 	mov	r1, #0	; 0x0
  4a9c18:	e18460d3 	ldrd	r6, [r4, r3]
  4a9c1c:	e0062000 	and	r2, r6, r0
  4a9c20:	e0073001 	and	r3, r7, r1
  4a9c24:	e3520c01 	cmp	r2, #256	; 0x100
  4a9c28:	0a000182 	beq	4aa238 <_ZN3NPC11updateStateEv+0xa9c>
  4a9c2c:	e5942670 	ldr	r2, [r4, #1648]
  4a9c30:	e3003102 	movw	r3, #258	; 0x102
  4a9c34:	e3403000 	movt	r3, #0	; 0x0
  4a9c38:	e0023003 	and	r3, r2, r3
  4a9c3c:	e3530000 	cmp	r3, #0	; 0x0
  4a9c40:	1a00006e 	bne	4a9e00 <_ZN3NPC11updateStateEv+0x664>
  4a9c44:	e30038b8 	movw	r3, #2232	; 0x8b8
  4a9c48:	e3a06c01 	mov	r6, #256	; 0x100
  4a9c4c:	e3a07000 	mov	r7, #0	; 0x0
  4a9c50:	e18400d3 	ldrd	r0, [r4, r3]
  4a9c54:	e0002006 	and	r2, r0, r6
  4a9c58:	e0013007 	and	r3, r1, r7
  4a9c5c:	e3520c01 	cmp	r2, #256	; 0x100
  4a9c60:	0a0000b7 	beq	4a9f44 <_ZN3NPC11updateStateEv+0x7a8>
  4a9c64:	e5d43554 	ldrb	r3, [r4, #1364]
  4a9c68:	e3530000 	cmp	r3, #0	; 0x0
  4a9c6c:	0a00004b 	beq	4a9da0 <_ZN3NPC11updateStateEv+0x604>
  4a9c70:	e5d436de 	ldrb	r3, [r4, #1758]
  4a9c74:	e3530000 	cmp	r3, #0	; 0x0
  4a9c78:	05c436b0 	strbeq	r3, [r4, #1712]
  4a9c7c:	e51f308c 	ldr	r3, [pc, #-140]	; 4a9bf8 <_ZN3NPC11updateStateEv+0x45c>
  4a9c80:	e7953003 	ldr	r3, [r5, r3]
  4a9c84:	e5d33000 	ldrb	r3, [r3]
  4a9c88:	e3530000 	cmp	r3, #0	; 0x0
  4a9c8c:	03a03001 	moveq	r3, #1	; 0x1
  4a9c90:	0a000038 	beq	4a9d78 <_ZN3NPC11updateStateEv+0x5dc>
  4a9c94:	e5943960 	ldr	r3, [r4, #2400]
  4a9c98:	e3530000 	cmp	r3, #0	; 0x0
  4a9c9c:	0a000036 	beq	4a9d7c <_ZN3NPC11updateStateEv+0x5e0>
  4a9ca0:	e28d604c 	add	r6, sp, #76	; 0x4c
  4a9ca4:	e1a01004 	mov	r1, r4
  4a9ca8:	e1a00006 	mov	r0, r6
  4a9cac:	e5943000 	ldr	r3, [r4]
  4a9cb0:	e1a0e00f 	mov	lr, pc
  4a9cb4:	e593f06c 	ldr	pc, [r3, #108]
  4a9cb8:	e5943960 	ldr	r3, [r4, #2400]
  4a9cbc:	e28d0040 	add	r0, sp, #64	; 0x40
  4a9cc0:	e1a01003 	mov	r1, r3
  4a9cc4:	e5933000 	ldr	r3, [r3]
  4a9cc8:	e1a0e00f 	mov	lr, pc
  4a9ccc:	e593f06c 	ldr	pc, [r3, #108]
  4a9cd0:	eddd6a12 	flds	s13, [sp, #72]
  4a9cd4:	eddd7a15 	flds	s15, [sp, #84]
  4a9cd8:	ed1f7a39 	flds	s14, [pc, #-228]
  4a9cdc:	ee777a87 	fadds	s15, s15, s14
  4a9ce0:	ed9d6a10 	flds	s12, [sp, #64]
  4a9ce4:	eddd5a11 	flds	s11, [sp, #68]
  4a9ce8:	e3a0c000 	mov	ip, #0	; 0x0
  4a9cec:	e1a0300c 	mov	r3, ip
  4a9cf0:	e1a01006 	mov	r1, r6
  4a9cf4:	e1a00004 	mov	r0, r4
  4a9cf8:	e28d2034 	add	r2, sp, #52	; 0x34
  4a9cfc:	e3a0e001 	mov	lr, #1	; 0x1
  4a9d00:	e58dc13c 	str	ip, [sp, #316]
  4a9d04:	e58de008 	str	lr, [sp, #8]
  4a9d08:	e28def4f 	add	lr, sp, #316	; 0x13c
  4a9d0c:	e58dc000 	str	ip, [sp]
  4a9d10:	e58de014 	str	lr, [sp, #20]
  4a9d14:	e58dc004 	str	ip, [sp, #4]
  4a9d18:	e58dc00c 	str	ip, [sp, #12]
  4a9d1c:	ee367a87 	fadds	s14, s13, s14
  4a9d20:	edcd7a15 	fsts	s15, [sp, #84]
  4a9d24:	eddd6a13 	flds	s13, [sp, #76]
  4a9d28:	e58dc010 	str	ip, [sp, #16]
  4a9d2c:	e58dc018 	str	ip, [sp, #24]
  4a9d30:	ee366a66 	fsubs	s12, s12, s13
  4a9d34:	eddd6a14 	flds	s13, [sp, #80]
  4a9d38:	ed8d7a12 	fsts	s14, [sp, #72]
  4a9d3c:	ee756ae6 	fsubs	s13, s11, s13
  4a9d40:	ed8d6a0d 	fsts	s12, [sp, #52]
  4a9d44:	ee777a67 	fsubs	s15, s14, s15
  4a9d48:	edcd6a0e 	fsts	s13, [sp, #56]
  4a9d4c:	edcd7a0f 	fsts	s15, [sp, #60]
  4a9d50:	ebfc8b1f 	bl	3cc9d4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi>
  4a9d54:	e59d313c 	ldr	r3, [sp, #316]
  4a9d58:	e3530000 	cmp	r3, #0	; 0x0
  4a9d5c:	0a000005 	beq	4a9d78 <_ZN3NPC11updateStateEv+0x5dc>
  4a9d60:	e59415ac 	ldr	r1, [r4, #1452]
  4a9d64:	e5932020 	ldr	r2, [r3, #32]
  4a9d68:	e5913020 	ldr	r3, [r1, #32]
  4a9d6c:	e1520003 	cmp	r2, r3
  4a9d70:	13a03000 	movne	r3, #0	; 0x0
  4a9d74:	03a03001 	moveq	r3, #1	; 0x1
  4a9d78:	e5c436b1 	strb	r3, [r4, #1713]
  4a9d7c:	e5943000 	ldr	r3, [r4]
  4a9d80:	e1a00004 	mov	r0, r4
  4a9d84:	e1a0e00f 	mov	lr, pc
  4a9d88:	e593f144 	ldr	pc, [r3, #324]
  4a9d8c:	e3500000 	cmp	r0, #0	; 0x0
  4a9d90:	1a0001a6 	bne	4aa430 <_ZN3NPC11updateStateEv+0xc94>
  4a9d94:	e5d43a07 	ldrb	r3, [r4, #2567]
  4a9d98:	e3530000 	cmp	r3, #0	; 0x0
  4a9d9c:	0a0001cc 	beq	4aa4d4 <_ZN3NPC11updateStateEv+0xd38>
  4a9da0:	e28ddf51 	add	sp, sp, #324	; 0x144
  4a9da4:	ecbd8b02 	vldmia	sp!, {d8}
  4a9da8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4a9dac:	e5d4361d 	ldrb	r3, [r4, #1565]
  4a9db0:	e3530000 	cmp	r3, #0	; 0x0
  4a9db4:	0afffeff 	beq	4a99b8 <_ZN3NPC11updateStateEv+0x21c>
  4a9db8:	e3a03001 	mov	r3, #1	; 0x1
  4a9dbc:	e1a00004 	mov	r0, r4
  4a9dc0:	e5c4361e 	strb	r3, [r4, #1566]
  4a9dc4:	e1a02001 	mov	r2, r1
  4a9dc8:	eb0346e6 	bl	57b968 <_ZN9Character11setAttackedEP11LevelObjectb>
  4a9dcc:	eafffef9 	b	4a99b8 <_ZN3NPC11updateStateEv+0x21c>
  4a9dd0:	e5943670 	ldr	r3, [r4, #1648]
  4a9dd4:	e3130010 	tst	r3, #16	; 0x10
  4a9dd8:	0affff6a 	beq	4a9b88 <_ZN3NPC11updateStateEv+0x3ec>
  4a9ddc:	e5943000 	ldr	r3, [r4]
  4a9de0:	e1a00004 	mov	r0, r4
  4a9de4:	e1a0e00f 	mov	lr, pc
  4a9de8:	e593f180 	ldr	pc, [r3, #384]
  4a9dec:	e3500000 	cmp	r0, #0	; 0x0
  4a9df0:	15943670 	ldrne	r3, [r4, #1648]
  4a9df4:	13833c02 	orrne	r3, r3, #512	; 0x200
  4a9df8:	15843670 	strne	r3, [r4, #1648]
  4a9dfc:	eaffff61 	b	4a9b88 <_ZN3NPC11updateStateEv+0x3ec>
  4a9e00:	e5d4361f 	ldrb	r3, [r4, #1567]
  4a9e04:	e3530000 	cmp	r3, #0	; 0x0
  4a9e08:	1affff8d 	bne	4a9c44 <_ZN3NPC11updateStateEv+0x4a8>
  4a9e0c:	e3120002 	tst	r2, #2	; 0x2
  4a9e10:	0a000009 	beq	4a9e3c <_ZN3NPC11updateStateEv+0x6a0>
  4a9e14:	e594083c 	ldr	r0, [r4, #2108]
  4a9e18:	e3500000 	cmp	r0, #0	; 0x0
  4a9e1c:	01a06000 	moveq	r6, r0
  4a9e20:	0a000420 	beq	4aaea8 <_ZN3NPC11updateStateEv+0x170c>
  4a9e24:	e1a01004 	mov	r1, r4
  4a9e28:	eb0603e7 	bl	62adcc <_ZN7Vehicle12canBeEnteredEP9Character>
  4a9e2c:	e2501000 	subs	r1, r0, #0	; 0x0
  4a9e30:	1a000001 	bne	4a9e3c <_ZN3NPC11updateStateEv+0x6a0>
  4a9e34:	e1a00004 	mov	r0, r4
  4a9e38:	eb0350cd 	bl	57e174 <_ZN9Character12aiSetVehicleEP11LevelObject>
  4a9e3c:	e594683c 	ldr	r6, [r4, #2108]
  4a9e40:	e3560000 	cmp	r6, #0	; 0x0
  4a9e44:	0a000417 	beq	4aaea8 <_ZN3NPC11updateStateEv+0x170c>
  4a9e48:	e1a02006 	mov	r2, r6
  4a9e4c:	e1a00004 	mov	r0, r4
  4a9e50:	e3e01001 	mvn	r1, #1	; 0x1
  4a9e54:	eb03a5bb 	bl	593548 <_ZN9Character22setAssignedVehicleDoorEiP7Vehicle>
  4a9e58:	e1a00004 	mov	r0, r4
  4a9e5c:	e1a01006 	mov	r1, r6
  4a9e60:	eb03a5c7 	bl	593584 <_ZNK9Character22hasAssignedVehicleDoorEP7Vehicle>
  4a9e64:	e3500000 	cmp	r0, #0	; 0x0
  4a9e68:	0affff75 	beq	4a9c44 <_ZN3NPC11updateStateEv+0x4a8>
  4a9e6c:	e5943670 	ldr	r3, [r4, #1648]
  4a9e70:	e3130c01 	tst	r3, #256	; 0x100
  4a9e74:	0affff72 	beq	4a9c44 <_ZN3NPC11updateStateEv+0x4a8>
  4a9e78:	e59637d0 	ldr	r3, [r6, #2000]
  4a9e7c:	e3530000 	cmp	r3, #0	; 0x0
  4a9e80:	da000027 	ble	4a9f24 <_ZN3NPC11updateStateEv+0x788>
  4a9e84:	e59637dc 	ldr	r3, [r6, #2012]
  4a9e88:	e5933000 	ldr	r3, [r3]
  4a9e8c:	e3530000 	cmp	r3, #0	; 0x0
  4a9e90:	0a000023 	beq	4a9f24 <_ZN3NPC11updateStateEv+0x788>
  4a9e94:	e1540003 	cmp	r4, r3
  4a9e98:	0affff69 	beq	4a9c44 <_ZN3NPC11updateStateEv+0x4a8>
  4a9e9c:	e30028b8 	movw	r2, #2232	; 0x8b8
  4a9ea0:	e3a0ac01 	mov	sl, #256	; 0x100
  4a9ea4:	e3a0b000 	mov	fp, #0	; 0x0
  4a9ea8:	e18300d2 	ldrd	r0, [r3, r2]
  4a9eac:	e1cd02f0 	strd	r0, [sp, #32]
  4a9eb0:	e000000a 	and	r0, r0, sl
  4a9eb4:	e3500c01 	cmp	r0, #256	; 0x100
  4a9eb8:	e001100b 	and	r1, r1, fp
  4a9ebc:	e1cd02f8 	strd	r0, [sp, #40]
  4a9ec0:	1a000017 	bne	4a9f24 <_ZN3NPC11updateStateEv+0x788>
  4a9ec4:	e3510000 	cmp	r1, #0	; 0x0
  4a9ec8:	1a000015 	bne	4a9f24 <_ZN3NPC11updateStateEv+0x788>
  4a9ecc:	e1cd02d0 	ldrd	r0, [sp, #32]
  4a9ed0:	e3a0a502 	mov	sl, #8388608	; 0x800000
  4a9ed4:	e3a0b000 	mov	fp, #0	; 0x0
  4a9ed8:	e000000a 	and	r0, r0, sl
  4a9edc:	e001100b 	and	r1, r1, fp
  4a9ee0:	e3500502 	cmp	r0, #8388608	; 0x800000
  4a9ee4:	e1cd02f8 	strd	r0, [sp, #40]
  4a9ee8:	1a00000d 	bne	4a9f24 <_ZN3NPC11updateStateEv+0x788>
  4a9eec:	e3510000 	cmp	r1, #0	; 0x0
  4a9ef0:	1a00000b 	bne	4a9f24 <_ZN3NPC11updateStateEv+0x788>
  4a9ef4:	e1cd02d0 	ldrd	r0, [sp, #32]
  4a9ef8:	e3a0a000 	mov	sl, #0	; 0x0
  4a9efc:	e3a0b008 	mov	fp, #8	; 0x8
  4a9f00:	e180000a 	orr	r0, r0, sl
  4a9f04:	e181100b 	orr	r1, r1, fp
  4a9f08:	e18300f2 	strd	r0, [r3, r2]
  4a9f0c:	e59637d0 	ldr	r3, [r6, #2000]
  4a9f10:	e3530000 	cmp	r3, #0	; 0x0
  4a9f14:	d3a03000 	movle	r3, #0	; 0x0
  4a9f18:	c59637dc 	ldrgt	r3, [r6, #2012]
  4a9f1c:	c5933000 	ldrgt	r3, [r3]
  4a9f20:	e58346f4 	str	r4, [r3, #1780]
  4a9f24:	e30038b8 	movw	r3, #2232	; 0x8b8
  4a9f28:	e18400d3 	ldrd	r0, [r4, r3]
  4a9f2c:	e3a06c01 	mov	r6, #256	; 0x100
  4a9f30:	e3a07000 	mov	r7, #0	; 0x0
  4a9f34:	e0002006 	and	r2, r0, r6
  4a9f38:	e0013007 	and	r3, r1, r7
  4a9f3c:	e3520c01 	cmp	r2, #256	; 0x100
  4a9f40:	1affff47 	bne	4a9c64 <_ZN3NPC11updateStateEv+0x4c8>
  4a9f44:	e3530000 	cmp	r3, #0	; 0x0
  4a9f48:	1affff45 	bne	4a9c64 <_ZN3NPC11updateStateEv+0x4c8>
  4a9f4c:	e3a06502 	mov	r6, #8388608	; 0x800000
  4a9f50:	e3a07000 	mov	r7, #0	; 0x0
  4a9f54:	e0002006 	and	r2, r0, r6
  4a9f58:	e0013007 	and	r3, r1, r7
  4a9f5c:	e3520502 	cmp	r2, #8388608	; 0x800000
  4a9f60:	1affff3f 	bne	4a9c64 <_ZN3NPC11updateStateEv+0x4c8>
  4a9f64:	e3530000 	cmp	r3, #0	; 0x0
  4a9f68:	1affff3d 	bne	4a9c64 <_ZN3NPC11updateStateEv+0x4c8>
  4a9f6c:	e5943670 	ldr	r3, [r4, #1648]
  4a9f70:	e313000c 	tst	r3, #12	; 0xc
  4a9f74:	1affff3a 	bne	4a9c64 <_ZN3NPC11updateStateEv+0x4c8>
  4a9f78:	e3a06004 	mov	r6, #4	; 0x4
  4a9f7c:	e3a07000 	mov	r7, #0	; 0x0
  4a9f80:	e0002006 	and	r2, r0, r6
  4a9f84:	e0013007 	and	r3, r1, r7
  4a9f88:	e3520004 	cmp	r2, #4	; 0x4
  4a9f8c:	1affff34 	bne	4a9c64 <_ZN3NPC11updateStateEv+0x4c8>
  4a9f90:	e3530000 	cmp	r3, #0	; 0x0
  4a9f94:	1affff32 	bne	4a9c64 <_ZN3NPC11updateStateEv+0x4c8>
  4a9f98:	e5943960 	ldr	r3, [r4, #2400]
  4a9f9c:	e3530000 	cmp	r3, #0	; 0x0
  4a9fa0:	0affff2f 	beq	4a9c64 <_ZN3NPC11updateStateEv+0x4c8>
  4a9fa4:	e5d438f4 	ldrb	r3, [r4, #2292]
  4a9fa8:	e3530000 	cmp	r3, #0	; 0x0
  4a9fac:	0affff2c 	beq	4a9c64 <_ZN3NPC11updateStateEv+0x4c8>
  4a9fb0:	e1a00004 	mov	r0, r4
  4a9fb4:	ebfc8698 	bl	3cba1c <_ZNK11LevelObject7isActorEv>
  4a9fb8:	e3500000 	cmp	r0, #0	; 0x0
  4a9fbc:	0a00041e 	beq	4ab03c <_ZN3NPC11updateStateEv+0x18a0>
  4a9fc0:	e5d43af5 	ldrb	r3, [r4, #2805]
  4a9fc4:	e3530000 	cmp	r3, #0	; 0x0
  4a9fc8:	1a0002fd 	bne	4aabc4 <_ZN3NPC11updateStateEv+0x1428>
  4a9fcc:	e5d466de 	ldrb	r6, [r4, #1758]
  4a9fd0:	e3560000 	cmp	r6, #0	; 0x0
  4a9fd4:	0a0002e5 	beq	4aab70 <_ZN3NPC11updateStateEv+0x13d4>
  4a9fd8:	e1a00004 	mov	r0, r4
  4a9fdc:	eb03a599 	bl	593648 <_ZNK9Character18getDrivingManeuverEv>
  4a9fe0:	e3500000 	cmp	r0, #0	; 0x0
  4a9fe4:	1a000317 	bne	4aac48 <_ZN3NPC11updateStateEv+0x14ac>
  4a9fe8:	e5943000 	ldr	r3, [r4]
  4a9fec:	e1a00004 	mov	r0, r4
  4a9ff0:	e3a01021 	mov	r1, #33	; 0x21
  4a9ff4:	e1a0e00f 	mov	lr, pc
  4a9ff8:	e593f024 	ldr	pc, [r3, #36]
  4a9ffc:	e3500000 	cmp	r0, #0	; 0x0
  4aa000:	0a000354 	beq	4aad58 <_ZN3NPC11updateStateEv+0x15bc>
  4aa004:	e5943000 	ldr	r3, [r4]
  4aa008:	e1a00004 	mov	r0, r4
  4aa00c:	e3a01023 	mov	r1, #35	; 0x23
  4aa010:	e1a0e00f 	mov	lr, pc
  4aa014:	e593f024 	ldr	pc, [r3, #36]
  4aa018:	e3500000 	cmp	r0, #0	; 0x0
  4aa01c:	0a00034d 	beq	4aad58 <_ZN3NPC11updateStateEv+0x15bc>
  4aa020:	e28d007c 	add	r0, sp, #124	; 0x7c
  4aa024:	e1a01004 	mov	r1, r4
  4aa028:	e5943000 	ldr	r3, [r4]
  4aa02c:	e1a0e00f 	mov	lr, pc
  4aa030:	e593f074 	ldr	pc, [r3, #116]
  4aa034:	e5943960 	ldr	r3, [r4, #2400]
  4aa038:	e28d0070 	add	r0, sp, #112	; 0x70
  4aa03c:	e1a01003 	mov	r1, r3
  4aa040:	e5933000 	ldr	r3, [r3]
  4aa044:	e1a0e00f 	mov	lr, pc
  4aa048:	e593f074 	ldr	pc, [r3, #116]
  4aa04c:	ed9d7a20 	flds	s14, [sp, #128]
  4aa050:	eddd7a1d 	flds	s15, [sp, #116]
  4aa054:	ee677a27 	fmuls	s15, s14, s15
  4aa058:	eddd6a1f 	flds	s13, [sp, #124]
  4aa05c:	ed9d7a1c 	flds	s14, [sp, #112]
  4aa060:	ee467a87 	fmacs	s15, s13, s14
  4aa064:	ed9d7a1e 	flds	s14, [sp, #120]
  4aa068:	eddd6a21 	flds	s13, [sp, #132]
  4aa06c:	ee467a87 	fmacs	s15, s13, s14
  4aa070:	eef57ac0 	fcmpezs	s15
  4aa074:	eef1fa10 	fmstat
  4aa078:	da0003eb 	ble	4ab02c <_ZN3NPC11updateStateEv+0x1890>
  4aa07c:	e1a00004 	mov	r0, r4
  4aa080:	e3a01001 	mov	r1, #1	; 0x1
  4aa084:	eb03a571 	bl	593650 <_ZN9Character18setDrivingManeuverENS_19eChaseDrivingActionE>
  4aa088:	eafffef5 	b	4a9c64 <_ZN3NPC11updateStateEv+0x4c8>
  4aa08c:	e5943000 	ldr	r3, [r4]
  4aa090:	e1a00004 	mov	r0, r4
  4aa094:	e3a0109f 	mov	r1, #159	; 0x9f
  4aa098:	e3a02000 	mov	r2, #0	; 0x0
  4aa09c:	e1a0e00f 	mov	lr, pc
  4aa0a0:	e593f028 	ldr	pc, [r3, #40]
  4aa0a4:	e5d4377e 	ldrb	r3, [r4, #1918]
  4aa0a8:	e3530000 	cmp	r3, #0	; 0x0
  4aa0ac:	0afffe2e 	beq	4a996c <_ZN3NPC11updateStateEv+0x1d0>
  4aa0b0:	e1a00004 	mov	r0, r4
  4aa0b4:	eb0350f9 	bl	57e4a0 <_ZNK9Character14isUnderVehicleEv>
  4aa0b8:	e3500000 	cmp	r0, #0	; 0x0
  4aa0bc:	e5c40780 	strb	r0, [r4, #1920]
  4aa0c0:	0afffe29 	beq	4a996c <_ZN3NPC11updateStateEv+0x1d0>
  4aa0c4:	e5943888 	ldr	r3, [r4, #2184]
  4aa0c8:	e3e02000 	mvn	r2, #0	; 0x0
  4aa0cc:	e1a00004 	mov	r0, r4
  4aa0d0:	e58d2000 	str	r2, [sp]
  4aa0d4:	e3a01000 	mov	r1, #0	; 0x0
  4aa0d8:	e594c000 	ldr	ip, [r4]
  4aa0dc:	e3a02009 	mov	r2, #9	; 0x9
  4aa0e0:	e1a0e00f 	mov	lr, pc
  4aa0e4:	e59cf0d0 	ldr	pc, [ip, #208]
  4aa0e8:	eafffe1f 	b	4a996c <_ZN3NPC11updateStateEv+0x1d0>
  4aa0ec:	e5943670 	ldr	r3, [r4, #1648]
  4aa0f0:	e3130010 	tst	r3, #16	; 0x10
  4aa0f4:	0afffe2f 	beq	4a99b8 <_ZN3NPC11updateStateEv+0x21c>
  4aa0f8:	e5947960 	ldr	r7, [r4, #2400]
  4aa0fc:	e3570000 	cmp	r7, #0	; 0x0
  4aa100:	1afffe2c 	bne	4a99b8 <_ZN3NPC11updateStateEv+0x21c>
  4aa104:	e59439c8 	ldr	r3, [r4, #2504]
  4aa108:	e5c476a8 	strb	r7, [r4, #1704]
  4aa10c:	e3530000 	cmp	r3, #0	; 0x0
  4aa110:	1a0002b3 	bne	4aabe4 <_ZN3NPC11updateStateEv+0x1448>
  4aa114:	ebfb8299 	bl	38ab80 <_ZN11Application7getTimeEv>
  4aa118:	e58409c8 	str	r0, [r4, #2504]
  4aa11c:	eafffe25 	b	4a99b8 <_ZN3NPC11updateStateEv+0x21c>
  4aa120:	e1a00004 	mov	r0, r4
  4aa124:	eb03554e 	bl	57f664 <_ZN9Character19getAttackableTargetEv>
  4aa128:	e2506000 	subs	r6, r0, #0	; 0x0
  4aa12c:	0afffeb3 	beq	4a9c00 <_ZN3NPC11updateStateEv+0x464>
  4aa130:	e5846960 	str	r6, [r4, #2400]
  4aa134:	e3a00002 	mov	r0, #2	; 0x2
  4aa138:	e596304c 	ldr	r3, [r6, #76]
  4aa13c:	e3a01000 	mov	r1, #0	; 0x0
  4aa140:	e1c3a1d8 	ldrd	sl, [r3, #24]
  4aa144:	e00b3001 	and	r3, fp, r1
  4aa148:	e00a2000 	and	r2, sl, r0
  4aa14c:	e1920003 	orrs	r0, r2, r3
  4aa150:	03a03001 	moveq	r3, #1	; 0x1
  4aa154:	05c436de 	strbeq	r3, [r4, #1758]
  4aa158:	1a00011d 	bne	4aa5d4 <_ZN3NPC11updateStateEv+0xe38>
  4aa15c:	e28d7088 	add	r7, sp, #136	; 0x88
  4aa160:	e5963000 	ldr	r3, [r6]
  4aa164:	e1a01006 	mov	r1, r6
  4aa168:	e1a00007 	mov	r0, r7
  4aa16c:	e1a0e00f 	mov	lr, pc
  4aa170:	e593f06c 	ldr	pc, [r3, #108]
  4aa174:	e1a00004 	mov	r0, r4
  4aa178:	e1a01007 	mov	r1, r7
  4aa17c:	eb03a704 	bl	593d94 <_ZN9Character25setTargetLastKnowPositionEN6glitch4core8vector3dIfEE>
  4aa180:	e3a03001 	mov	r3, #1	; 0x1
  4aa184:	e5c436b0 	strb	r3, [r4, #1712]
  4aa188:	eafffe9c 	b	4a9c00 <_ZN3NPC11updateStateEv+0x464>
  4aa18c:	e1a00004 	mov	r0, r4
  4aa190:	ebfc8621 	bl	3cba1c <_ZNK11LevelObject7isActorEv>
  4aa194:	e3500000 	cmp	r0, #0	; 0x0
  4aa198:	1afffe8c 	bne	4a9bd0 <_ZN3NPC11updateStateEv+0x434>
  4aa19c:	e30038b8 	movw	r3, #2232	; 0x8b8
  4aa1a0:	e3a00401 	mov	r0, #16777216	; 0x1000000
  4aa1a4:	e3a01000 	mov	r1, #0	; 0x0
  4aa1a8:	e184a0d3 	ldrd	sl, [r4, r3]
  4aa1ac:	e00a2000 	and	r2, sl, r0
  4aa1b0:	e00b3001 	and	r3, fp, r1
  4aa1b4:	e3520401 	cmp	r2, #16777216	; 0x1000000
  4aa1b8:	0a0002cb 	beq	4aacec <_ZN3NPC11updateStateEv+0x1550>
  4aa1bc:	e795a006 	ldr	sl, [r5, r6]
  4aa1c0:	e28d7c01 	add	r7, sp, #256	; 0x100
  4aa1c4:	e1a00007 	mov	r0, r7
  4aa1c8:	e28d60f4 	add	r6, sp, #244	; 0xf4
  4aa1cc:	e59a3000 	ldr	r3, [sl]
  4aa1d0:	e1a01003 	mov	r1, r3
  4aa1d4:	e5933000 	ldr	r3, [r3]
  4aa1d8:	e1a0e00f 	mov	lr, pc
  4aa1dc:	e593f06c 	ldr	pc, [r3, #108]
  4aa1e0:	e5943000 	ldr	r3, [r4]
  4aa1e4:	e1a00006 	mov	r0, r6
  4aa1e8:	e1a01004 	mov	r1, r4
  4aa1ec:	e1a0e00f 	mov	lr, pc
  4aa1f0:	e593f06c 	ldr	pc, [r3, #108]
  4aa1f4:	e1a00007 	mov	r0, r7
  4aa1f8:	e1a01006 	mov	r1, r6
  4aa1fc:	ebfd2af3 	bl	3f4dd0 <_ZNK6glitch4core8vector3dIfE17getDistanceFromSQERKS2_>
  4aa200:	eddf7adc 	flds	s15, [pc, #880]
  4aa204:	ee070a10 	fmsr	s14, r0
  4aa208:	eeb47a67 	fcmps	s14, s15
  4aa20c:	eef1fa10 	fmstat
  4aa210:	8afffe6e 	bhi	4a9bd0 <_ZN3NPC11updateStateEv+0x434>
  4aa214:	e59a0000 	ldr	r0, [sl]
  4aa218:	e594167c 	ldr	r1, [r4, #1660]
  4aa21c:	eb0037d4 	bl	4b8174 <_ZNK6Player18hasRoomForFollowerEi>
  4aa220:	e3500000 	cmp	r0, #0	; 0x0
  4aa224:	0afffe69 	beq	4a9bd0 <_ZN3NPC11updateStateEv+0x434>
  4aa228:	e59a1000 	ldr	r1, [sl]
  4aa22c:	e1a00004 	mov	r0, r4
  4aa230:	eb039e85 	bl	591c4c <_ZN9Character15setFollowTargetEP11LevelObject>
  4aa234:	eafffe65 	b	4a9bd0 <_ZN3NPC11updateStateEv+0x434>
  4aa238:	e3530000 	cmp	r3, #0	; 0x0
  4aa23c:	1afffe7a 	bne	4a9c2c <_ZN3NPC11updateStateEv+0x490>
  4aa240:	e1a00004 	mov	r0, r4
  4aa244:	eb03a410 	bl	59328c <_ZNK9Character12isAggressiveEv>
  4aa248:	e3500000 	cmp	r0, #0	; 0x0
  4aa24c:	1a0000cc 	bne	4aa584 <_ZN3NPC11updateStateEv+0xde8>
  4aa250:	e5d4361d 	ldrb	r3, [r4, #1565]
  4aa254:	e3530000 	cmp	r3, #0	; 0x0
  4aa258:	0a0000c9 	beq	4aa584 <_ZN3NPC11updateStateEv+0xde8>
  4aa25c:	e5943000 	ldr	r3, [r4]
  4aa260:	e1a00004 	mov	r0, r4
  4aa264:	e59361e8 	ldr	r6, [r3, #488]
  4aa268:	e1a0e00f 	mov	lr, pc
  4aa26c:	e593f140 	ldr	pc, [r3, #320]
  4aa270:	e5903000 	ldr	r3, [r0]
  4aa274:	e1a0e00f 	mov	lr, pc
  4aa278:	e593f094 	ldr	pc, [r3, #148]
  4aa27c:	e3a01000 	mov	r1, #0	; 0x0
  4aa280:	e1500001 	cmp	r0, r1
  4aa284:	c3a02000 	movgt	r2, #0	; 0x0
  4aa288:	d3a02001 	movle	r2, #1	; 0x1
  4aa28c:	e1a00004 	mov	r0, r4
  4aa290:	e12fff36 	blx	r6
  4aa294:	e30068b8 	movw	r6, #2232	; 0x8b8
  4aa298:	e3a0a000 	mov	sl, #0	; 0x0
  4aa29c:	e3a0b008 	mov	fp, #8	; 0x8
  4aa2a0:	e18400d6 	ldrd	r0, [r4, r6]
  4aa2a4:	e000200a 	and	r2, r0, sl
  4aa2a8:	e001300b 	and	r3, r1, fp
  4aa2ac:	e3520000 	cmp	r2, #0	; 0x0
  4aa2b0:	1a000001 	bne	4aa2bc <_ZN3NPC11updateStateEv+0xb20>
  4aa2b4:	e3530008 	cmp	r3, #8	; 0x8
  4aa2b8:	0a0001c6 	beq	4aa9d8 <_ZN3NPC11updateStateEv+0x123c>
  4aa2bc:	e3a06c01 	mov	r6, #256	; 0x100
  4aa2c0:	e3a07000 	mov	r7, #0	; 0x0
  4aa2c4:	e0002006 	and	r2, r0, r6
  4aa2c8:	e0013007 	and	r3, r1, r7
  4aa2cc:	e3520c01 	cmp	r2, #256	; 0x100
  4aa2d0:	0a00018f 	beq	4aa914 <_ZN3NPC11updateStateEv+0x1178>
  4aa2d4:	e3a0a502 	mov	sl, #8388608	; 0x800000
  4aa2d8:	e3a0b000 	mov	fp, #0	; 0x0
  4aa2dc:	e000600a 	and	r6, r0, sl
  4aa2e0:	e001700b 	and	r7, r1, fp
  4aa2e4:	e3560502 	cmp	r6, #8388608	; 0x800000
  4aa2e8:	0a0001d4 	beq	4aaa40 <_ZN3NPC11updateStateEv+0x12a4>
  4aa2ec:	e30018b8 	movw	r1, #2232	; 0x8b8
  4aa2f0:	e18100d4 	ldrd	r0, [r1, r4]
  4aa2f4:	eafffe58 	b	4a9c5c <_ZN3NPC11updateStateEv+0x4c0>
  4aa2f8:	ebfb9a48 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  4aa2fc:	eb02b182 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  4aa300:	e3500000 	cmp	r0, #0	; 0x0
  4aa304:	1afffe31 	bne	4a9bd0 <_ZN3NPC11updateStateEv+0x434>
  4aa308:	e5d43948 	ldrb	r3, [r4, #2376]
  4aa30c:	e3530000 	cmp	r3, #0	; 0x0
  4aa310:	1a00012b 	bne	4aa7c4 <_ZN3NPC11updateStateEv+0x1028>
  4aa314:	e795a006 	ldr	sl, [r5, r6]
  4aa318:	e28d70d0 	add	r7, sp, #208	; 0xd0
  4aa31c:	e1a00007 	mov	r0, r7
  4aa320:	e28d60c4 	add	r6, sp, #196	; 0xc4
  4aa324:	e59a3000 	ldr	r3, [sl]
  4aa328:	e1a01003 	mov	r1, r3
  4aa32c:	e5933000 	ldr	r3, [r3]
  4aa330:	e1a0e00f 	mov	lr, pc
  4aa334:	e593f06c 	ldr	pc, [r3, #108]
  4aa338:	e5943000 	ldr	r3, [r4]
  4aa33c:	e1a00006 	mov	r0, r6
  4aa340:	e1a01004 	mov	r1, r4
  4aa344:	e1a0e00f 	mov	lr, pc
  4aa348:	e593f06c 	ldr	pc, [r3, #108]
  4aa34c:	e1a01006 	mov	r1, r6
  4aa350:	e1a00007 	mov	r0, r7
  4aa354:	ebfd2a9d 	bl	3f4dd0 <_ZNK6glitch4core8vector3dIfE17getDistanceFromSQERKS2_>
  4aa358:	e2841e93 	add	r1, r4, #2352	; 0x930
  4aa35c:	e2811004 	add	r1, r1, #4	; 0x4
  4aa360:	edd17a00 	flds	s15, [r1]
  4aa364:	ee677aa7 	fmuls	s15, s15, s15
  4aa368:	ee070a10 	fmsr	s14, r0
  4aa36c:	eeb47a67 	fcmps	s14, s15
  4aa370:	eef1fa10 	fmstat
  4aa374:	8afffe15 	bhi	4a9bd0 <_ZN3NPC11updateStateEv+0x434>
  4aa378:	e1a00004 	mov	r0, r4
  4aa37c:	e59a1000 	ldr	r1, [sl]
  4aa380:	eb035307 	bl	57efa4 <_ZN9Character15canDetectTargetEPS_>
  4aa384:	e3500000 	cmp	r0, #0	; 0x0
  4aa388:	0afffe10 	beq	4a9bd0 <_ZN3NPC11updateStateEv+0x434>
  4aa38c:	e1a00004 	mov	r0, r4
  4aa390:	e59a1000 	ldr	r1, [sl]
  4aa394:	eb035162 	bl	57e924 <_ZN9Character12canSeeTargetEP11LevelObject>
  4aa398:	e3500000 	cmp	r0, #0	; 0x0
  4aa39c:	0afffe0b 	beq	4a9bd0 <_ZN3NPC11updateStateEv+0x434>
  4aa3a0:	e59ac000 	ldr	ip, [sl]
  4aa3a4:	e1a00004 	mov	r0, r4
  4aa3a8:	e3a01092 	mov	r1, #146	; 0x92
  4aa3ac:	e3a02001 	mov	r2, #1	; 0x1
  4aa3b0:	e5943000 	ldr	r3, [r4]
  4aa3b4:	e584c960 	str	ip, [r4, #2400]
  4aa3b8:	e1a0e00f 	mov	lr, pc
  4aa3bc:	e593f028 	ldr	pc, [r3, #40]
  4aa3c0:	e5943000 	ldr	r3, [r4]
  4aa3c4:	e3a01091 	mov	r1, #145	; 0x91
  4aa3c8:	e3a02001 	mov	r2, #1	; 0x1
  4aa3cc:	e1a00004 	mov	r0, r4
  4aa3d0:	e1a0e00f 	mov	lr, pc
  4aa3d4:	e593f028 	ldr	pc, [r3, #40]
  4aa3d8:	e5942050 	ldr	r2, [r4, #80]
  4aa3dc:	e7953008 	ldr	r3, [r5, r8]
  4aa3e0:	e1a01302 	lsl	r1, r2, #6
  4aa3e4:	e5933010 	ldr	r3, [r3, #16]
  4aa3e8:	e0412182 	sub	r2, r1, r2, lsl #3
  4aa3ec:	e0833002 	add	r3, r3, r2
  4aa3f0:	e5932028 	ldr	r2, [r3, #40]
  4aa3f4:	e5933024 	ldr	r3, [r3, #36]
  4aa3f8:	e1530002 	cmp	r3, r2
  4aa3fc:	0afffdf3 	beq	4a9bd0 <_ZN3NPC11updateStateEv+0x434>
  4aa400:	e5933000 	ldr	r3, [r3]
  4aa404:	e3530000 	cmp	r3, #0	; 0x0
  4aa408:	bafffdf0 	blt	4a9bd0 <_ZN3NPC11updateStateEv+0x434>
  4aa40c:	ebfb9ad4 	bl	390f64 <_ZN18WantedLevelManager11getInstanceEv>
  4aa410:	e1a01004 	mov	r1, r4
  4aa414:	ebfe9df0 	bl	451bdc <_ZNK18WantedLevelManager10isAffectedERK11LevelObject>
  4aa418:	e3500000 	cmp	r0, #0	; 0x0
  4aa41c:	0afffdeb 	beq	4a9bd0 <_ZN3NPC11updateStateEv+0x434>
  4aa420:	ebfb9acf 	bl	390f64 <_ZN18WantedLevelManager11getInstanceEv>
  4aa424:	e3a0100f 	mov	r1, #15	; 0xf
  4aa428:	ebfe9cd0 	bl	451770 <_ZN18WantedLevelManager21incrementMayhemPointsEi>
  4aa42c:	eafffde7 	b	4a9bd0 <_ZN3NPC11updateStateEv+0x434>
  4aa430:	e5943000 	ldr	r3, [r4]
  4aa434:	e1a00004 	mov	r0, r4
  4aa438:	e3a0100d 	mov	r1, #13	; 0xd
  4aa43c:	e1a0e00f 	mov	lr, pc
  4aa440:	e593f024 	ldr	pc, [r3, #36]
  4aa444:	e3500000 	cmp	r0, #0	; 0x0
  4aa448:	1afffe54 	bne	4a9da0 <_ZN3NPC11updateStateEv+0x604>
  4aa44c:	e59416b4 	ldr	r1, [r4, #1716]
  4aa450:	e3510000 	cmp	r1, #0	; 0x0
  4aa454:	1a000278 	bne	4aae3c <_ZN3NPC11updateStateEv+0x16a0>
  4aa458:	e3a03000 	mov	r3, #0	; 0x0
  4aa45c:	e58436b4 	str	r3, [r4, #1716]
  4aa460:	e5943670 	ldr	r3, [r4, #1648]
  4aa464:	e3130010 	tst	r3, #16	; 0x10
  4aa468:	1a000255 	bne	4aadc4 <_ZN3NPC11updateStateEv+0x1628>
  4aa46c:	e59456b4 	ldr	r5, [r4, #1716]
  4aa470:	e3550000 	cmp	r5, #0	; 0x0
  4aa474:	1afffe49 	bne	4a9da0 <_ZN3NPC11updateStateEv+0x604>
  4aa478:	ebffe213 	bl	4a2ccc <_ZTv0_n12_N19CCustomSceneManagerD1Ev+0x10>
  4aa47c:	e308351f 	movw	r3, #34079	; 0x851f
  4aa480:	e34531eb 	movt	r3, #20971	; 0x51eb
  4aa484:	e0c3b093 	smull	fp, r3, r3, r0
  4aa488:	e1a02fc0 	asr	r2, r0, #31
  4aa48c:	e06232c3 	rsb	r3, r2, r3, asr #5
  4aa490:	e3a02064 	mov	r2, #100	; 0x64
  4aa494:	e0600392 	mls	r0, r2, r3, r0
  4aa498:	e3500004 	cmp	r0, #4	; 0x4
  4aa49c:	da0001ac 	ble	4aab54 <_ZN3NPC11updateStateEv+0x13b8>
  4aa4a0:	e58456b4 	str	r5, [r4, #1716]
  4aa4a4:	eafffe3d 	b	4a9da0 <_ZN3NPC11updateStateEv+0x604>
  4aa4a8:	e1a00004 	mov	r0, r4
  4aa4ac:	e5941628 	ldr	r1, [r4, #1576]
  4aa4b0:	e3a02001 	mov	r2, #1	; 0x1
  4aa4b4:	eb03452b 	bl	57b968 <_ZN9Character11setAttackedEP11LevelObjectb>
  4aa4b8:	e3a03000 	mov	r3, #0	; 0x0
  4aa4bc:	e584362c 	str	r3, [r4, #1580]
  4aa4c0:	e5843628 	str	r3, [r4, #1576]
  4aa4c4:	e5d4361d 	ldrb	r3, [r4, #1565]
  4aa4c8:	e3530000 	cmp	r3, #0	; 0x0
  4aa4cc:	0affff06 	beq	4aa0ec <_ZN3NPC11updateStateEv+0x950>
  4aa4d0:	eafffd2f 	b	4a9994 <_ZN3NPC11updateStateEv+0x1f8>
  4aa4d4:	ebfb81a9 	bl	38ab80 <_ZN11Application7getTimeEv>
  4aa4d8:	e59439cc 	ldr	r3, [r4, #2508]
  4aa4dc:	e2833f4b 	add	r3, r3, #300	; 0x12c
  4aa4e0:	e1500003 	cmp	r0, r3
  4aa4e4:	9afffe2d 	bls	4a9da0 <_ZN3NPC11updateStateEv+0x604>
  4aa4e8:	e5943000 	ldr	r3, [r4]
  4aa4ec:	e1a00004 	mov	r0, r4
  4aa4f0:	e3a0100d 	mov	r1, #13	; 0xd
  4aa4f4:	e1a0e00f 	mov	lr, pc
  4aa4f8:	e593f024 	ldr	pc, [r3, #36]
  4aa4fc:	e3500000 	cmp	r0, #0	; 0x0
  4aa500:	1a000002 	bne	4aa510 <_ZN3NPC11updateStateEv+0xd74>
  4aa504:	e5943a20 	ldr	r3, [r4, #2592]
  4aa508:	e3530000 	cmp	r3, #0	; 0x0
  4aa50c:	1afffe23 	bne	4a9da0 <_ZN3NPC11updateStateEv+0x604>
  4aa510:	e5943670 	ldr	r3, [r4, #1648]
  4aa514:	e2133040 	ands	r3, r3, #64	; 0x40
  4aa518:	1afffe20 	bne	4a9da0 <_ZN3NPC11updateStateEv+0x604>
  4aa51c:	e59f1058 	ldr	r1, [pc, #88]	; 4aa57c <_ZN3NPC11updateStateEv+0xde0>
  4aa520:	e3072abc 	movw	r2, #31420	; 0x7abc
  4aa524:	e5940a4c 	ldr	r0, [r4, #2636]
  4aa528:	e3402001 	movt	r2, #1	; 0x1
  4aa52c:	e594ca44 	ldr	ip, [r4, #2628]
  4aa530:	e7951001 	ldr	r1, [r5, r1]
  4aa534:	e5843a4c 	str	r3, [r4, #2636]
  4aa538:	e060300c 	rsb	r3, r0, ip
  4aa53c:	e5843a50 	str	r3, [r4, #2640]
  4aa540:	e5913000 	ldr	r3, [r1]
  4aa544:	e7933002 	ldr	r3, [r3, r2]
  4aa548:	e593301c 	ldr	r3, [r3, #28]
  4aa54c:	e1a00003 	mov	r0, r3
  4aa550:	e5933000 	ldr	r3, [r3]
  4aa554:	e1a0e00f 	mov	lr, pc
  4aa558:	e593f010 	ldr	pc, [r3, #16]
  4aa55c:	e5942670 	ldr	r2, [r4, #1648]
  4aa560:	e5943a50 	ldr	r3, [r4, #2640]
  4aa564:	e3822040 	orr	r2, r2, #64	; 0x40
  4aa568:	e5842670 	str	r2, [r4, #1648]
  4aa56c:	e0803003 	add	r3, r0, r3
  4aa570:	e5843a48 	str	r3, [r4, #2632]
  4aa574:	eafffe09 	b	4a9da0 <_ZN3NPC11updateStateEv+0x604>
  4aa578:	49afc800 	.word	0x49afc800
  4aa57c:	000047e0 	.word	0x000047e0
  4aa580:	0087f618 	.word	0x0087f618
  4aa584:	e5943000 	ldr	r3, [r4]
  4aa588:	e1a00004 	mov	r0, r4
  4aa58c:	e1a0e00f 	mov	lr, pc
  4aa590:	e593f140 	ldr	pc, [r3, #320]
  4aa594:	e5903000 	ldr	r3, [r0]
  4aa598:	e1a0e00f 	mov	lr, pc
  4aa59c:	e593f094 	ldr	pc, [r3, #148]
  4aa5a0:	e3500000 	cmp	r0, #0	; 0x0
  4aa5a4:	daffff2c 	ble	4aa25c <_ZN3NPC11updateStateEv+0xac0>
  4aa5a8:	e5943000 	ldr	r3, [r4]
  4aa5ac:	e1a00004 	mov	r0, r4
  4aa5b0:	e1a0e00f 	mov	lr, pc
  4aa5b4:	e593f140 	ldr	pc, [r3, #320]
  4aa5b8:	e3a010a8 	mov	r1, #168	; 0xa8
  4aa5bc:	e5903000 	ldr	r3, [r0]
  4aa5c0:	e1a0e00f 	mov	lr, pc
  4aa5c4:	e593f024 	ldr	pc, [r3, #36]
  4aa5c8:	e3500000 	cmp	r0, #0	; 0x0
  4aa5cc:	0affff30 	beq	4aa294 <_ZN3NPC11updateStateEv+0xaf8>
  4aa5d0:	eaffff21 	b	4aa25c <_ZN3NPC11updateStateEv+0xac0>
  4aa5d4:	e28da0b8 	add	sl, sp, #184	; 0xb8
  4aa5d8:	e2841e93 	add	r1, r4, #2352	; 0x930
  4aa5dc:	e2811008 	add	r1, r1, #8	; 0x8
  4aa5e0:	e1a0000a 	mov	r0, sl
  4aa5e4:	edd17a00 	flds	s15, [r1]
  4aa5e8:	e28d70ac 	add	r7, sp, #172	; 0xac
  4aa5ec:	e1a01006 	mov	r1, r6
  4aa5f0:	e5963000 	ldr	r3, [r6]
  4aa5f4:	ee278aa7 	fmuls	s16, s15, s15
  4aa5f8:	e1a0e00f 	mov	lr, pc
  4aa5fc:	e593f06c 	ldr	pc, [r3, #108]
  4aa600:	e5943000 	ldr	r3, [r4]
  4aa604:	e1a00007 	mov	r0, r7
  4aa608:	e1a01004 	mov	r1, r4
  4aa60c:	e1a0e00f 	mov	lr, pc
  4aa610:	e593f06c 	ldr	pc, [r3, #108]
  4aa614:	e1a0000a 	mov	r0, sl
  4aa618:	e1a01007 	mov	r1, r7
  4aa61c:	ebfd29eb 	bl	3f4dd0 <_ZNK6glitch4core8vector3dIfE17getDistanceFromSQERKS2_>
  4aa620:	ee080a90 	fmsr	s17, r0
  4aa624:	eeb48ae8 	fcmpes	s16, s17
  4aa628:	eef1fa10 	fmstat
  4aa62c:	aa00012b 	bge	4aaae0 <_ZN3NPC11updateStateEv+0x1344>
  4aa630:	e3a03000 	mov	r3, #0	; 0x0
  4aa634:	e5d428f7 	ldrb	r2, [r4, #2295]
  4aa638:	e5c436de 	strb	r3, [r4, #1758]
  4aa63c:	e3520000 	cmp	r2, #0	; 0x0
  4aa640:	0a00004b 	beq	4aa774 <_ZN3NPC11updateStateEv+0xfd8>
  4aa644:	e5942884 	ldr	r2, [r4, #2180]
  4aa648:	e3520000 	cmp	r2, #0	; 0x0
  4aa64c:	0a00030b 	beq	4ab280 <_ZN3NPC11updateStateEv+0x1ae4>
  4aa650:	e30028b8 	movw	r2, #2232	; 0x8b8
  4aa654:	e3a00c01 	mov	r0, #256	; 0x100
  4aa658:	e3a01000 	mov	r1, #0	; 0x0
  4aa65c:	e184a0d2 	ldrd	sl, [r4, r2]
  4aa660:	e1cda2f0 	strd	sl, [sp, #32]
  4aa664:	e00aa000 	and	sl, sl, r0
  4aa668:	e35a0c01 	cmp	sl, #256	; 0x100
  4aa66c:	e00bb001 	and	fp, fp, r1
  4aa670:	e1cda2f8 	strd	sl, [sp, #40]
  4aa674:	0a0002f4 	beq	4ab24c <_ZN3NPC11updateStateEv+0x1ab0>
  4aa678:	e1cda2d0 	ldrd	sl, [sp, #32]
  4aa67c:	e3a00102 	mov	r0, #-2147483648	; 0x80000000
  4aa680:	e3a01000 	mov	r1, #0	; 0x0
  4aa684:	e00aa000 	and	sl, sl, r0
  4aa688:	e00bb001 	and	fp, fp, r1
  4aa68c:	e35a0102 	cmp	sl, #-2147483648	; 0x80000000
  4aa690:	e1cda2f8 	strd	sl, [sp, #40]
  4aa694:	0a0002f6 	beq	4ab274 <_ZN3NPC11updateStateEv+0x1ad8>
  4aa698:	e1cda2d0 	ldrd	sl, [sp, #32]
  4aa69c:	e3a00000 	mov	r0, #0	; 0x0
  4aa6a0:	e3a01001 	mov	r1, #1	; 0x1
  4aa6a4:	e00aa000 	and	sl, sl, r0
  4aa6a8:	e00bb001 	and	fp, fp, r1
  4aa6ac:	e35a0000 	cmp	sl, #0	; 0x0
  4aa6b0:	e1cda2f8 	strd	sl, [sp, #40]
  4aa6b4:	1a000001 	bne	4aa6c0 <_ZN3NPC11updateStateEv+0xf24>
  4aa6b8:	e35b0001 	cmp	fp, #1	; 0x1
  4aa6bc:	0a00002c 	beq	4aa774 <_ZN3NPC11updateStateEv+0xfd8>
  4aa6c0:	e5d4261f 	ldrb	r2, [r4, #1567]
  4aa6c4:	e3520000 	cmp	r2, #0	; 0x0
  4aa6c8:	1a000029 	bne	4aa774 <_ZN3NPC11updateStateEv+0xfd8>
  4aa6cc:	eef67a08 	fconsts	s15, #104
  4aa6d0:	ee687a27 	fmuls	s15, s16, s15
  4aa6d4:	eef48ae7 	fcmpes	s17, s15
  4aa6d8:	eef1fa10 	fmstat
  4aa6dc:	ba000235 	blt	4aafb8 <_ZN3NPC11updateStateEv+0x181c>
  4aa6e0:	e5947840 	ldr	r7, [r4, #2112]
  4aa6e4:	e3570000 	cmp	r7, #0	; 0x0
  4aa6e8:	0a00039b 	beq	4ab55c <_ZN3NPC11updateStateEv+0x1dc0>
  4aa6ec:	e28d90a0 	add	r9, sp, #160	; 0xa0
  4aa6f0:	e1a01007 	mov	r1, r7
  4aa6f4:	e1a00009 	mov	r0, r9
  4aa6f8:	e28da094 	add	sl, sp, #148	; 0x94
  4aa6fc:	e5973000 	ldr	r3, [r7]
  4aa700:	e1a0e00f 	mov	lr, pc
  4aa704:	e593f06c 	ldr	pc, [r3, #108]
  4aa708:	e5943000 	ldr	r3, [r4]
  4aa70c:	e1a0000a 	mov	r0, sl
  4aa710:	e1a01004 	mov	r1, r4
  4aa714:	e1a0e00f 	mov	lr, pc
  4aa718:	e593f06c 	ldr	pc, [r3, #108]
  4aa71c:	e1a00009 	mov	r0, r9
  4aa720:	e1a0100a 	mov	r1, sl
  4aa724:	ebfd29a9 	bl	3f4dd0 <_ZNK6glitch4core8vector3dIfE17getDistanceFromSQERKS2_>
  4aa728:	ee070a10 	fmsr	s14, r0
  4aa72c:	eefd7ac7 	ftosizs	s15, s14
  4aa730:	eef87ae7 	fsitos	s15, s15
  4aa734:	eef48ae7 	fcmpes	s17, s15
  4aa738:	eef1fa10 	fmstat
  4aa73c:	aa0002f8 	bge	4ab324 <_ZN3NPC11updateStateEv+0x1b88>
  4aa740:	e5942670 	ldr	r2, [r4, #1648]
  4aa744:	e30038b8 	movw	r3, #2232	; 0x8b8
  4aa748:	e3e01000 	mvn	r1, #0	; 0x0
  4aa74c:	e5841704 	str	r1, [r4, #1796]
  4aa750:	e3c22002 	bic	r2, r2, #2	; 0x2
  4aa754:	e18400d3 	ldrd	r0, [r4, r3]
  4aa758:	e3e0a000 	mvn	sl, #0	; 0x0
  4aa75c:	e3e0b004 	mvn	fp, #4	; 0x4
  4aa760:	e000000a 	and	r0, r0, sl
  4aa764:	e001100b 	and	r1, r1, fp
  4aa768:	e18400f3 	strd	r0, [r4, r3]
  4aa76c:	e5842670 	str	r2, [r4, #1648]
  4aa770:	e5d436de 	ldrb	r3, [r4, #1758]
  4aa774:	e3530000 	cmp	r3, #0	; 0x0
  4aa778:	1afffe77 	bne	4aa15c <_ZN3NPC11updateStateEv+0x9c0>
  4aa77c:	e5d436a8 	ldrb	r3, [r4, #1704]
  4aa780:	e3530000 	cmp	r3, #0	; 0x0
  4aa784:	0afffd1d 	beq	4a9c00 <_ZN3NPC11updateStateEv+0x464>
  4aa788:	eafffe73 	b	4aa15c <_ZN3NPC11updateStateEv+0x9c0>
  4aa78c:	e3530000 	cmp	r3, #0	; 0x0
  4aa790:	1afffc4e 	bne	4a98d0 <_ZN3NPC11updateStateEv+0x134>
  4aa794:	eafffc71 	b	4a9960 <_ZN3NPC11updateStateEv+0x1c4>
  4aa798:	e7952006 	ldr	r2, [r5, r6]
  4aa79c:	e5943960 	ldr	r3, [r4, #2400]
  4aa7a0:	e5922000 	ldr	r2, [r2]
  4aa7a4:	e1520003 	cmp	r2, r3
  4aa7a8:	1afffcf6 	bne	4a9b88 <_ZN3NPC11updateStateEv+0x3ec>
  4aa7ac:	e5943670 	ldr	r3, [r4, #1648]
  4aa7b0:	e3a02000 	mov	r2, #0	; 0x0
  4aa7b4:	e5842960 	str	r2, [r4, #2400]
  4aa7b8:	e3c33010 	bic	r3, r3, #16	; 0x10
  4aa7bc:	e5843670 	str	r3, [r4, #1648]
  4aa7c0:	eafffcf0 	b	4a9b88 <_ZN3NPC11updateStateEv+0x3ec>
  4aa7c4:	e5943000 	ldr	r3, [r4]
  4aa7c8:	e1a00004 	mov	r0, r4
  4aa7cc:	e1a0e00f 	mov	lr, pc
  4aa7d0:	e593f180 	ldr	pc, [r3, #384]
  4aa7d4:	e3500000 	cmp	r0, #0	; 0x0
  4aa7d8:	0afffecd 	beq	4aa314 <_ZN3NPC11updateStateEv+0xb78>
  4aa7dc:	e5947914 	ldr	r7, [r4, #2324]
  4aa7e0:	e3570000 	cmp	r7, #0	; 0x0
  4aa7e4:	1afffeca 	bne	4aa314 <_ZN3NPC11updateStateEv+0xb78>
  4aa7e8:	e5943670 	ldr	r3, [r4, #1648]
  4aa7ec:	e3130010 	tst	r3, #16	; 0x10
  4aa7f0:	0afffec7 	beq	4aa314 <_ZN3NPC11updateStateEv+0xb78>
  4aa7f4:	e28d90e8 	add	r9, sp, #232	; 0xe8
  4aa7f8:	e1a01004 	mov	r1, r4
  4aa7fc:	e5943000 	ldr	r3, [r4]
  4aa800:	e1a00009 	mov	r0, r9
  4aa804:	e1a0e00f 	mov	lr, pc
  4aa808:	e593f06c 	ldr	pc, [r3, #108]
  4aa80c:	e1a00004 	mov	r0, r4
  4aa810:	eb035035 	bl	57e8ec <_ZN9Character12getGuardZoneEv>
  4aa814:	e28da0dc 	add	sl, sp, #220	; 0xdc
  4aa818:	e1a01000 	mov	r1, r0
  4aa81c:	e5903000 	ldr	r3, [r0]
  4aa820:	e1a0000a 	mov	r0, sl
  4aa824:	e1a0e00f 	mov	lr, pc
  4aa828:	e593f06c 	ldr	pc, [r3, #108]
  4aa82c:	e1a0100a 	mov	r1, sl
  4aa830:	e1a00009 	mov	r0, r9
  4aa834:	ebfd2965 	bl	3f4dd0 <_ZNK6glitch4core8vector3dIfE17getDistanceFromSQERKS2_>
  4aa838:	e2841e93 	add	r1, r4, #2352	; 0x930
  4aa83c:	e2811004 	add	r1, r1, #4	; 0x4
  4aa840:	edd17a00 	flds	s15, [r1]
  4aa844:	ee677aa7 	fmuls	s15, s15, s15
  4aa848:	ee070a10 	fmsr	s14, r0
  4aa84c:	eeb47a67 	fcmps	s14, s15
  4aa850:	eef1fa10 	fmstat
  4aa854:	dafffeae 	ble	4aa314 <_ZN3NPC11updateStateEv+0xb78>
  4aa858:	e1a02007 	mov	r2, r7
  4aa85c:	e1a00004 	mov	r0, r4
  4aa860:	e5943000 	ldr	r3, [r4]
  4aa864:	e3a01092 	mov	r1, #146	; 0x92
  4aa868:	e1a0e00f 	mov	lr, pc
  4aa86c:	e593f028 	ldr	pc, [r3, #40]
  4aa870:	e5943000 	ldr	r3, [r4]
  4aa874:	e1a00004 	mov	r0, r4
  4aa878:	e3a01099 	mov	r1, #153	; 0x99
  4aa87c:	e3a02001 	mov	r2, #1	; 0x1
  4aa880:	e1a0e00f 	mov	lr, pc
  4aa884:	e593f028 	ldr	pc, [r3, #40]
  4aa888:	eafffcd0 	b	4a9bd0 <_ZN3NPC11updateStateEv+0x434>
  4aa88c:	e5943000 	ldr	r3, [r4]
  4aa890:	e1a00004 	mov	r0, r4
  4aa894:	e3a01015 	mov	r1, #21	; 0x15
  4aa898:	e1a0e00f 	mov	lr, pc
  4aa89c:	e593f024 	ldr	pc, [r3, #36]
  4aa8a0:	e2508000 	subs	r8, r0, #0	; 0x0
  4aa8a4:	0a000171 	beq	4aae70 <_ZN3NPC11updateStateEv+0x16d4>
  4aa8a8:	e30078b8 	movw	r7, #2232	; 0x8b8
  4aa8ac:	e3a00c01 	mov	r0, #256	; 0x100
  4aa8b0:	e3a01000 	mov	r1, #0	; 0x0
  4aa8b4:	e18480d7 	ldrd	r8, [r4, r7]
  4aa8b8:	e0082000 	and	r2, r8, r0
  4aa8bc:	e0093001 	and	r3, r9, r1
  4aa8c0:	e3520c01 	cmp	r2, #256	; 0x100
  4aa8c4:	0a0001a5 	beq	4aaf60 <_ZN3NPC11updateStateEv+0x17c4>
  4aa8c8:	e5941840 	ldr	r1, [r4, #2112]
  4aa8cc:	e3510000 	cmp	r1, #0	; 0x0
  4aa8d0:	0afffc22 	beq	4a9960 <_ZN3NPC11updateStateEv+0x1c4>
  4aa8d4:	e1a00004 	mov	r0, r4
  4aa8d8:	eb034e25 	bl	57e174 <_ZN9Character12aiSetVehicleEP11LevelObject>
  4aa8dc:	eafffc1f 	b	4a9960 <_ZN3NPC11updateStateEv+0x1c4>
  4aa8e0:	e51f1368 	ldr	r1, [pc, #-872]	; 4aa580 <_ZN3NPC11updateStateEv+0xde4>
  4aa8e4:	e3a00001 	mov	r0, #1	; 0x1
  4aa8e8:	e3a02036 	mov	r2, #54	; 0x36
  4aa8ec:	e1a03000 	mov	r3, r0
  4aa8f0:	e08f1001 	add	r1, pc, r1
  4aa8f4:	ebfb866c 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4aa8f8:	e1a0a000 	mov	sl, r0
  4aa8fc:	ebff7d09 	bl	489d28 <_ZN15FactionsManagerC1Ev>
  4aa900:	e1a0000a 	mov	r0, sl
  4aa904:	e587a000 	str	sl, [r7]
  4aa908:	ebff7d09 	bl	489d34 <_ZN15FactionsManager4initEv>
  4aa90c:	e5970000 	ldr	r0, [r7]
  4aa910:	eafffca1 	b	4a9b9c <_ZN3NPC11updateStateEv+0x400>
  4aa914:	e3530000 	cmp	r3, #0	; 0x0
  4aa918:	1afffe6d 	bne	4aa2d4 <_ZN3NPC11updateStateEv+0xb38>
  4aa91c:	e594c708 	ldr	ip, [r4, #1800]
  4aa920:	e35c0000 	cmp	ip, #0	; 0x0
  4aa924:	1afffe6a 	bne	4aa2d4 <_ZN3NPC11updateStateEv+0xb38>
  4aa928:	e1a00004 	mov	r0, r4
  4aa92c:	ebfc843a 	bl	3cba1c <_ZNK11LevelObject7isActorEv>
  4aa930:	e3500000 	cmp	r0, #0	; 0x0
  4aa934:	0a000009 	beq	4aa960 <_ZN3NPC11updateStateEv+0x11c4>
  4aa938:	e30038b8 	movw	r3, #2232	; 0x8b8
  4aa93c:	e3a06202 	mov	r6, #536870912	; 0x20000000
  4aa940:	e3a07000 	mov	r7, #0	; 0x0
  4aa944:	e18400d3 	ldrd	r0, [r4, r3]
  4aa948:	e0002006 	and	r2, r0, r6
  4aa94c:	e0013007 	and	r3, r1, r7
  4aa950:	e3520202 	cmp	r2, #536870912	; 0x20000000
  4aa954:	1afffd74 	bne	4a9f2c <_ZN3NPC11updateStateEv+0x790>
  4aa958:	e3530000 	cmp	r3, #0	; 0x0
  4aa95c:	1afffd72 	bne	4a9f2c <_ZN3NPC11updateStateEv+0x790>
  4aa960:	e5943670 	ldr	r3, [r4, #1648]
  4aa964:	e313000c 	tst	r3, #12	; 0xc
  4aa968:	1afffcb5 	bne	4a9c44 <_ZN3NPC11updateStateEv+0x4a8>
  4aa96c:	e5d4261e 	ldrb	r2, [r4, #1566]
  4aa970:	e3520000 	cmp	r2, #0	; 0x0
  4aa974:	0a00015a 	beq	4aaee4 <_ZN3NPC11updateStateEv+0x1748>
  4aa978:	e30038b8 	movw	r3, #2232	; 0x8b8
  4aa97c:	e3a06502 	mov	r6, #8388608	; 0x800000
  4aa980:	e3a07000 	mov	r7, #0	; 0x0
  4aa984:	e18400d3 	ldrd	r0, [r4, r3]
  4aa988:	e0002006 	and	r2, r0, r6
  4aa98c:	e0013007 	and	r3, r1, r7
  4aa990:	e3520502 	cmp	r2, #8388608	; 0x800000
  4aa994:	0a0002c6 	beq	4ab4b4 <_ZN3NPC11updateStateEv+0x1d18>
  4aa998:	e3a03000 	mov	r3, #0	; 0x0
  4aa99c:	e3a02502 	mov	r2, #8388608	; 0x800000
  4aa9a0:	e1811003 	orr	r1, r1, r3
  4aa9a4:	e30038b8 	movw	r3, #2232	; 0x8b8
  4aa9a8:	e1800002 	orr	r0, r0, r2
  4aa9ac:	e18400f3 	strd	r0, [r4, r3]
  4aa9b0:	e3a06004 	mov	r6, #4	; 0x4
  4aa9b4:	e3a07000 	mov	r7, #0	; 0x0
  4aa9b8:	e0002006 	and	r2, r0, r6
  4aa9bc:	e0013007 	and	r3, r1, r7
  4aa9c0:	e3520004 	cmp	r2, #4	; 0x4
  4aa9c4:	0a000223 	beq	4ab258 <_ZN3NPC11updateStateEv+0x1abc>
  4aa9c8:	e1a00004 	mov	r0, r4
  4aa9cc:	e3a01001 	mov	r1, #1	; 0x1
  4aa9d0:	eb03009e 	bl	56ac50 <_ZN9Character18setDriveRecklesslyEb>
  4aa9d4:	eafffc9a 	b	4a9c44 <_ZN3NPC11updateStateEv+0x4a8>
  4aa9d8:	e59436f4 	ldr	r3, [r4, #1780]
  4aa9dc:	e3530000 	cmp	r3, #0	; 0x0
  4aa9e0:	0afffe35 	beq	4aa2bc <_ZN3NPC11updateStateEv+0xb20>
  4aa9e4:	ebfb96ba 	bl	3904d4 <_ZN15FactionsManager11getInstanceEv>
  4aa9e8:	e59436f4 	ldr	r3, [r4, #1780]
  4aa9ec:	e59418d0 	ldr	r1, [r4, #2256]
  4aa9f0:	e59328d0 	ldr	r2, [r3, #2256]
  4aa9f4:	ebff7dc9 	bl	48a120 <_ZN15FactionsManager10isFriendlyEii>
  4aa9f8:	e3500000 	cmp	r0, #0	; 0x0
  4aa9fc:	0a00000d 	beq	4aaa38 <_ZN3NPC11updateStateEv+0x129c>
  4aaa00:	e59436f4 	ldr	r3, [r4, #1780]
  4aaa04:	e5942708 	ldr	r2, [r4, #1800]
  4aaa08:	e5933708 	ldr	r3, [r3, #1800]
  4aaa0c:	e1520003 	cmp	r2, r3
  4aaa10:	1a000008 	bne	4aaa38 <_ZN3NPC11updateStateEv+0x129c>
  4aaa14:	e5940884 	ldr	r0, [r4, #2180]
  4aaa18:	eb05d48b 	bl	61fc4c <_ZNK7Vehicle17hasAccessibleSeatEv>
  4aaa1c:	e2507000 	subs	r7, r0, #0	; 0x0
  4aaa20:	0a0001d4 	beq	4ab178 <_ZN3NPC11updateStateEv+0x19dc>
  4aaa24:	e5940884 	ldr	r0, [r4, #2180]
  4aaa28:	eb05d48c 	bl	61fc60 <_ZNK7Vehicle17getAccessibleSeatEv>
  4aaa2c:	e5840708 	str	r0, [r4, #1800]
  4aaa30:	e1a00004 	mov	r0, r4
  4aaa34:	eb035c63 	bl	581bc8 <_ZN9Character9setInSeatEv>
  4aaa38:	e18400d6 	ldrd	r0, [r4, r6]
  4aaa3c:	eafffe1e 	b	4aa2bc <_ZN3NPC11updateStateEv+0xb20>
  4aaa40:	e3570000 	cmp	r7, #0	; 0x0
  4aaa44:	1afffe28 	bne	4aa2ec <_ZN3NPC11updateStateEv+0xb50>
  4aaa48:	e5943000 	ldr	r3, [r4]
  4aaa4c:	e1a00004 	mov	r0, r4
  4aaa50:	e1a0e00f 	mov	lr, pc
  4aaa54:	e593f140 	ldr	pc, [r3, #320]
  4aaa58:	e59037d0 	ldr	r3, [r0, #2000]
  4aaa5c:	e3530000 	cmp	r3, #0	; 0x0
  4aaa60:	da00019a 	ble	4ab0d0 <_ZN3NPC11updateStateEv+0x1934>
  4aaa64:	e59037dc 	ldr	r3, [r0, #2012]
  4aaa68:	e5933000 	ldr	r3, [r3]
  4aaa6c:	e3530000 	cmp	r3, #0	; 0x0
  4aaa70:	0a000196 	beq	4ab0d0 <_ZN3NPC11updateStateEv+0x1934>
  4aaa74:	e30038b8 	movw	r3, #2232	; 0x8b8
  4aaa78:	e3a00c01 	mov	r0, #256	; 0x100
  4aaa7c:	e3a01000 	mov	r1, #0	; 0x0
  4aaa80:	e18460d3 	ldrd	r6, [r4, r3]
  4aaa84:	e0062000 	and	r2, r6, r0
  4aaa88:	e0073001 	and	r3, r7, r1
  4aaa8c:	eafffe16 	b	4aa2ec <_ZN3NPC11updateStateEv+0xb50>
  4aaa90:	e5943670 	ldr	r3, [r4, #1648]
  4aaa94:	e3130010 	tst	r3, #16	; 0x10
  4aaa98:	0afffc3a 	beq	4a9b88 <_ZN3NPC11updateStateEv+0x3ec>
  4aaa9c:	ebfb8037 	bl	38ab80 <_ZN11Application7getTimeEv>
  4aaaa0:	e59439c8 	ldr	r3, [r4, #2504]
  4aaaa4:	e2833c75 	add	r3, r3, #29952	; 0x7500
  4aaaa8:	e2833030 	add	r3, r3, #48	; 0x30
  4aaaac:	e1500003 	cmp	r0, r3
  4aaab0:	2a0001eb 	bcs	4ab264 <_ZN3NPC11updateStateEv+0x1ac8>
  4aaab4:	e5943670 	ldr	r3, [r4, #1648]
  4aaab8:	e3130010 	tst	r3, #16	; 0x10
  4aaabc:	0afffc31 	beq	4a9b88 <_ZN3NPC11updateStateEv+0x3ec>
  4aaac0:	eafffbf4 	b	4a9a98 <_ZN3NPC11updateStateEv+0x2fc>
  4aaac4:	e5943884 	ldr	r3, [r4, #2180]
  4aaac8:	e3530000 	cmp	r3, #0	; 0x0
  4aaacc:	1afffc1e 	bne	4a9b4c <_ZN3NPC11updateStateEv+0x3b0>
  4aaad0:	e5943670 	ldr	r3, [r4, #1648]
  4aaad4:	e3c33e22 	bic	r3, r3, #544	; 0x220
  4aaad8:	e5843670 	str	r3, [r4, #1648]
  4aaadc:	eafffc29 	b	4a9b88 <_ZN3NPC11updateStateEv+0x3ec>
  4aaae0:	e1a00004 	mov	r0, r4
  4aaae4:	e1a01006 	mov	r1, r6
  4aaae8:	eb034f8d 	bl	57e924 <_ZN9Character12canSeeTargetEP11LevelObject>
  4aaaec:	e3500000 	cmp	r0, #0	; 0x0
  4aaaf0:	13a03001 	movne	r3, #1	; 0x1
  4aaaf4:	1afffece 	bne	4aa634 <_ZN3NPC11updateStateEv+0xe98>
  4aaaf8:	eafffecc 	b	4aa630 <_ZN3NPC11updateStateEv+0xe94>
  4aaafc:	e5941840 	ldr	r1, [r4, #2112]
  4aab00:	e3510000 	cmp	r1, #0	; 0x0
  4aab04:	0a0001e1 	beq	4ab290 <_ZN3NPC11updateStateEv+0x1af4>
  4aab08:	e1a00004 	mov	r0, r4
  4aab0c:	eb034d98 	bl	57e174 <_ZN9Character12aiSetVehicleEP11LevelObject>
  4aab10:	e1a00004 	mov	r0, r4
  4aab14:	e5943000 	ldr	r3, [r4]
  4aab18:	e3a0109b 	mov	r1, #155	; 0x9b
  4aab1c:	e3a02001 	mov	r2, #1	; 0x1
  4aab20:	e1a0e00f 	mov	lr, pc
  4aab24:	e593f028 	ldr	pc, [r3, #40]
  4aab28:	e5943670 	ldr	r3, [r4, #1648]
  4aab2c:	e3a01001 	mov	r1, #1	; 0x1
  4aab30:	e594c000 	ldr	ip, [r4]
  4aab34:	e3c33020 	bic	r3, r3, #32	; 0x20
  4aab38:	e1a00004 	mov	r0, r4
  4aab3c:	e5843670 	str	r3, [r4, #1648]
  4aab40:	e1a03001 	mov	r3, r1
  4aab44:	e5942840 	ldr	r2, [r4, #2112]
  4aab48:	e1a0e00f 	mov	lr, pc
  4aab4c:	e59cf1e4 	ldr	pc, [ip, #484]
  4aab50:	eafffb82 	b	4a9960 <_ZN3NPC11updateStateEv+0x1c4>
  4aab54:	ebffe05c 	bl	4a2ccc <_ZTv0_n12_N19CCustomSceneManagerD1Ev+0x10>
  4aab58:	e0803fa0 	add	r3, r0, r0, lsr #31
  4aab5c:	e2033001 	and	r3, r3, #1	; 0x1
  4aab60:	e0433fa0 	sub	r3, r3, r0, lsr #31
  4aab64:	e2835001 	add	r5, r3, #1	; 0x1
  4aab68:	e58456b4 	str	r5, [r4, #1716]
  4aab6c:	eafffc8b 	b	4a9da0 <_ZN3NPC11updateStateEv+0x604>
  4aab70:	e1a00004 	mov	r0, r4
  4aab74:	eb03a2b3 	bl	593648 <_ZNK9Character18getDrivingManeuverEv>
  4aab78:	e2507000 	subs	r7, r0, #0	; 0x0
  4aab7c:	0a000022 	beq	4aac0c <_ZN3NPC11updateStateEv+0x1470>
  4aab80:	e1a00004 	mov	r0, r4
  4aab84:	e28d7064 	add	r7, sp, #100	; 0x64
  4aab88:	eb03a2b2 	bl	593658 <_ZN9Character20clearDrivingManeuverEv>
  4aab8c:	e1a00007 	mov	r0, r7
  4aab90:	e1a01004 	mov	r1, r4
  4aab94:	eb03a48a 	bl	593dc4 <_ZNK9Character25getTargetLastKnowPositionEv>
  4aab98:	e1a01007 	mov	r1, r7
  4aab9c:	e1a00004 	mov	r0, r4
  4aaba0:	e3a02064 	mov	r2, #100	; 0x64
  4aaba4:	e3a03001 	mov	r3, #1	; 0x1
  4aaba8:	e58d6000 	str	r6, [sp]
  4aabac:	e58d6004 	str	r6, [sp, #4]
  4aabb0:	eb0319cf 	bl	5712f4 <_ZN9Character14setDestinationERKN6glitch4core8vector3dIfEEibbb>
  4aabb4:	e1a00004 	mov	r0, r4
  4aabb8:	e1a01006 	mov	r1, r6
  4aabbc:	eb03a4ae 	bl	593e7c <_ZN9Character28setHasTargetLastKnowPositionEb>
  4aabc0:	eafffc27 	b	4a9c64 <_ZN3NPC11updateStateEv+0x4c8>
  4aabc4:	e1a00004 	mov	r0, r4
  4aabc8:	eb03a29e 	bl	593648 <_ZNK9Character18getDrivingManeuverEv>
  4aabcc:	e3500009 	cmp	r0, #9	; 0x9
  4aabd0:	0afffc23 	beq	4a9c64 <_ZN3NPC11updateStateEv+0x4c8>
  4aabd4:	e1a00004 	mov	r0, r4
  4aabd8:	e3a01009 	mov	r1, #9	; 0x9
  4aabdc:	eb03a29b 	bl	593650 <_ZN9Character18setDrivingManeuverENS_19eChaseDrivingActionE>
  4aabe0:	eafffc1f 	b	4a9c64 <_ZN3NPC11updateStateEv+0x4c8>
  4aabe4:	ebfb7fe5 	bl	38ab80 <_ZN11Application7getTimeEv>
  4aabe8:	e59439c8 	ldr	r3, [r4, #2504]
  4aabec:	e2833dea 	add	r3, r3, #14976	; 0x3a80
  4aabf0:	e2833018 	add	r3, r3, #24	; 0x18
  4aabf4:	e1500003 	cmp	r0, r3
  4aabf8:	25943670 	ldrcs	r3, [r4, #1648]
  4aabfc:	258479c8 	strcs	r7, [r4, #2504]
  4aac00:	23c33010 	biccs	r3, r3, #16	; 0x10
  4aac04:	25843670 	strcs	r3, [r4, #1648]
  4aac08:	eafffb6a 	b	4a99b8 <_ZN3NPC11updateStateEv+0x21c>
  4aac0c:	e28d6058 	add	r6, sp, #88	; 0x58
  4aac10:	e1a01004 	mov	r1, r4
  4aac14:	e1a00006 	mov	r0, r6
  4aac18:	eb03a469 	bl	593dc4 <_ZNK9Character25getTargetLastKnowPositionEv>
  4aac1c:	e1a01006 	mov	r1, r6
  4aac20:	e1a00004 	mov	r0, r4
  4aac24:	e3a02064 	mov	r2, #100	; 0x64
  4aac28:	e3a03001 	mov	r3, #1	; 0x1
  4aac2c:	e58d7000 	str	r7, [sp]
  4aac30:	e58d7004 	str	r7, [sp, #4]
  4aac34:	eb0319ae 	bl	5712f4 <_ZN9Character14setDestinationERKN6glitch4core8vector3dIfEEibbb>
  4aac38:	e1a00004 	mov	r0, r4
  4aac3c:	e1a01007 	mov	r1, r7
  4aac40:	eb03a48d 	bl	593e7c <_ZN9Character28setHasTargetLastKnowPositionEb>
  4aac44:	eafffc06 	b	4a9c64 <_ZN3NPC11updateStateEv+0x4c8>
  4aac48:	e1a00004 	mov	r0, r4
  4aac4c:	eb03a27d 	bl	593648 <_ZNK9Character18getDrivingManeuverEv>
  4aac50:	e3500003 	cmp	r0, #3	; 0x3
  4aac54:	1afffc02 	bne	4a9c64 <_ZN3NPC11updateStateEv+0x4c8>
  4aac58:	e5943000 	ldr	r3, [r4]
  4aac5c:	e1a00004 	mov	r0, r4
  4aac60:	e3a01021 	mov	r1, #33	; 0x21
  4aac64:	e1a0e00f 	mov	lr, pc
  4aac68:	e593f024 	ldr	pc, [r3, #36]
  4aac6c:	e3500000 	cmp	r0, #0	; 0x0
  4aac70:	0a000006 	beq	4aac90 <_ZN3NPC11updateStateEv+0x14f4>
  4aac74:	e5943000 	ldr	r3, [r4]
  4aac78:	e1a00004 	mov	r0, r4
  4aac7c:	e3a01023 	mov	r1, #35	; 0x23
  4aac80:	e1a0e00f 	mov	lr, pc
  4aac84:	e593f024 	ldr	pc, [r3, #36]
  4aac88:	e3500000 	cmp	r0, #0	; 0x0
  4aac8c:	1affffd0 	bne	4aabd4 <_ZN3NPC11updateStateEv+0x1438>
  4aac90:	e5943000 	ldr	r3, [r4]
  4aac94:	e1a00004 	mov	r0, r4
  4aac98:	e3a0105d 	mov	r1, #93	; 0x5d
  4aac9c:	e1a0e00f 	mov	lr, pc
  4aaca0:	e593f024 	ldr	pc, [r3, #36]
  4aaca4:	e3500000 	cmp	r0, #0	; 0x0
  4aaca8:	0affffc9 	beq	4aabd4 <_ZN3NPC11updateStateEv+0x1438>
  4aacac:	e1a00004 	mov	r0, r4
  4aacb0:	e3a01008 	mov	r1, #8	; 0x8
  4aacb4:	eb03a265 	bl	593650 <_ZN9Character18setDrivingManeuverENS_19eChaseDrivingActionE>
  4aacb8:	eafffbe9 	b	4a9c64 <_ZN3NPC11updateStateEv+0x4c8>
  4aacbc:	e5991000 	ldr	r1, [r9]
  4aacc0:	e1a00004 	mov	r0, r4
  4aacc4:	eb034f16 	bl	57e924 <_ZN9Character12canSeeTargetEP11LevelObject>
  4aacc8:	e3500000 	cmp	r0, #0	; 0x0
  4aaccc:	0afffb69 	beq	4a9a78 <_ZN3NPC11updateStateEv+0x2dc>
  4aacd0:	ebfb98a3 	bl	390f64 <_ZN18WantedLevelManager11getInstanceEv>
  4aacd4:	e3a03001 	mov	r3, #1	; 0x1
  4aacd8:	e5c0306b 	strb	r3, [r0, #107]
  4aacdc:	e5943670 	ldr	r3, [r4, #1648]
  4aace0:	e3833010 	orr	r3, r3, #16	; 0x10
  4aace4:	e5843670 	str	r3, [r4, #1648]
  4aace8:	eafffb6a 	b	4a9a98 <_ZN3NPC11updateStateEv+0x2fc>
  4aacec:	e3530000 	cmp	r3, #0	; 0x0
  4aacf0:	0afffbb6 	beq	4a9bd0 <_ZN3NPC11updateStateEv+0x434>
  4aacf4:	eafffd30 	b	4aa1bc <_ZN3NPC11updateStateEv+0xa20>
  4aacf8:	e5943000 	ldr	r3, [r4]
  4aacfc:	e1a00004 	mov	r0, r4
  4aad00:	e3a01018 	mov	r1, #24	; 0x18
  4aad04:	e1a0e00f 	mov	lr, pc
  4aad08:	e593f024 	ldr	pc, [r3, #36]
  4aad0c:	e3500000 	cmp	r0, #0	; 0x0
  4aad10:	1a0000f7 	bne	4ab0f4 <_ZN3NPC11updateStateEv+0x1958>
  4aad14:	e5943000 	ldr	r3, [r4]
  4aad18:	e1a00004 	mov	r0, r4
  4aad1c:	e3a01017 	mov	r1, #23	; 0x17
  4aad20:	e1a0e00f 	mov	lr, pc
  4aad24:	e593f024 	ldr	pc, [r3, #36]
  4aad28:	e3500000 	cmp	r0, #0	; 0x0
  4aad2c:	0a00011f 	beq	4ab1b0 <_ZN3NPC11updateStateEv+0x1a14>
  4aad30:	e5942670 	ldr	r2, [r4, #1648]
  4aad34:	e1a00004 	mov	r0, r4
  4aad38:	e5943000 	ldr	r3, [r4]
  4aad3c:	e3a01099 	mov	r1, #153	; 0x99
  4aad40:	e3c22020 	bic	r2, r2, #32	; 0x20
  4aad44:	e5842670 	str	r2, [r4, #1648]
  4aad48:	e3a02001 	mov	r2, #1	; 0x1
  4aad4c:	e1a0e00f 	mov	lr, pc
  4aad50:	e593f028 	ldr	pc, [r3, #40]
  4aad54:	eafffb01 	b	4a9960 <_ZN3NPC11updateStateEv+0x1c4>
  4aad58:	e5943000 	ldr	r3, [r4]
  4aad5c:	e1a00004 	mov	r0, r4
  4aad60:	e3a0105d 	mov	r1, #93	; 0x5d
  4aad64:	e1a0e00f 	mov	lr, pc
  4aad68:	e593f024 	ldr	pc, [r3, #36]
  4aad6c:	e3500000 	cmp	r0, #0	; 0x0
  4aad70:	0afffcaa 	beq	4aa020 <_ZN3NPC11updateStateEv+0x884>
  4aad74:	ebffdfd4 	bl	4a2ccc <_ZTv0_n12_N19CCustomSceneManagerD1Ev+0x10>
  4aad78:	e308251f 	movw	r2, #34079	; 0x851f
  4aad7c:	e34521eb 	movt	r2, #20971	; 0x51eb
  4aad80:	e0c21092 	smull	r1, r2, r2, r0
  4aad84:	e1a03fc0 	asr	r3, r0, #31
  4aad88:	e06332c2 	rsb	r3, r3, r2, asr #5
  4aad8c:	e3a02064 	mov	r2, #100	; 0x64
  4aad90:	e0630392 	mls	r3, r2, r3, r0
  4aad94:	e3530013 	cmp	r3, #19	; 0x13
  4aad98:	da0000a3 	ble	4ab02c <_ZN3NPC11updateStateEv+0x1890>
  4aad9c:	e3530027 	cmp	r3, #39	; 0x27
  4aada0:	dafffcb5 	ble	4aa07c <_ZN3NPC11updateStateEv+0x8e0>
  4aada4:	e353003b 	cmp	r3, #59	; 0x3b
  4aada8:	da000170 	ble	4ab370 <_ZN3NPC11updateStateEv+0x1bd4>
  4aadac:	e353004f 	cmp	r3, #79	; 0x4f
  4aadb0:	e1a00004 	mov	r0, r4
  4aadb4:	d3a01005 	movle	r1, #5	; 0x5
  4aadb8:	c3a01004 	movgt	r1, #4	; 0x4
  4aadbc:	eb03a223 	bl	593650 <_ZN9Character18setDrivingManeuverENS_19eChaseDrivingActionE>
  4aadc0:	eafffba7 	b	4a9c64 <_ZN3NPC11updateStateEv+0x4c8>
  4aadc4:	ebfb7f6d 	bl	38ab80 <_ZN11Application7getTimeEv>
  4aadc8:	e59429e0 	ldr	r2, [r4, #2528]
  4aadcc:	e59439d0 	ldr	r3, [r4, #2512]
  4aadd0:	e0823003 	add	r3, r2, r3
  4aadd4:	e1500003 	cmp	r0, r3
  4aadd8:	9afffda3 	bls	4aa46c <_ZN3NPC11updateStateEv+0xcd0>
  4aaddc:	e5943670 	ldr	r3, [r4, #1648]
  4aade0:	e3130040 	tst	r3, #64	; 0x40
  4aade4:	0afffbed 	beq	4a9da0 <_ZN3NPC11updateStateEv+0x604>
  4aade8:	ebffdfb7 	bl	4a2ccc <_ZTv0_n12_N19CCustomSceneManagerD1Ev+0x10>
  4aadec:	e5941a24 	ldr	r1, [r4, #2596]
  4aadf0:	ebfb5a05 	bl	38160c <__aeabi_idivmod>
  4aadf4:	e2811001 	add	r1, r1, #1	; 0x1
  4aadf8:	e5841a20 	str	r1, [r4, #2592]
  4aadfc:	ebffdfb2 	bl	4a2ccc <_ZTv0_n12_N19CCustomSceneManagerD1Ev+0x10>
  4aae00:	e5945a44 	ldr	r5, [r4, #2628]
  4aae04:	e1a01005 	mov	r1, r5
  4aae08:	ebfb59c2 	bl	381518 <__aeabi_uidivmod>
  4aae0c:	e3a03000 	mov	r3, #0	; 0x0
  4aae10:	e5843a50 	str	r3, [r4, #2640]
  4aae14:	e0611005 	rsb	r1, r1, r5
  4aae18:	e5841a4c 	str	r1, [r4, #2636]
  4aae1c:	ebfb7f57 	bl	38ab80 <_ZN11Application7getTimeEv>
  4aae20:	e5942670 	ldr	r2, [r4, #1648]
  4aae24:	e5943a4c 	ldr	r3, [r4, #2636]
  4aae28:	e3c22040 	bic	r2, r2, #64	; 0x40
  4aae2c:	e5842670 	str	r2, [r4, #1648]
  4aae30:	e0803003 	add	r3, r0, r3
  4aae34:	e5843a48 	str	r3, [r4, #2632]
  4aae38:	eafffbd8 	b	4a9da0 <_ZN3NPC11updateStateEv+0x604>
  4aae3c:	e3510001 	cmp	r1, #1	; 0x1
  4aae40:	13a01000 	movne	r1, #0	; 0x0
  4aae44:	03a01001 	moveq	r1, #1	; 0x1
  4aae48:	e1a00004 	mov	r0, r4
  4aae4c:	eb03071a 	bl	56cabc <_ZNK9Character14canMoveInCoverEb>
  4aae50:	e3500000 	cmp	r0, #0	; 0x0
  4aae54:	0afffd7f 	beq	4aa458 <_ZN3NPC11updateStateEv+0xcbc>
  4aae58:	e59436b4 	ldr	r3, [r4, #1716]
  4aae5c:	e3530001 	cmp	r3, #1	; 0x1
  4aae60:	13a03000 	movne	r3, #0	; 0x0
  4aae64:	03a03001 	moveq	r3, #1	; 0x1
  4aae68:	e5c43556 	strb	r3, [r4, #1366]
  4aae6c:	eafffd7b 	b	4aa460 <_ZN3NPC11updateStateEv+0xcc4>
  4aae70:	e5943000 	ldr	r3, [r4]
  4aae74:	e1a00004 	mov	r0, r4
  4aae78:	e3a01026 	mov	r1, #38	; 0x26
  4aae7c:	e1a0e00f 	mov	lr, pc
  4aae80:	e593f024 	ldr	pc, [r3, #36]
  4aae84:	e2507000 	subs	r7, r0, #0	; 0x0
  4aae88:	0a00007c 	beq	4ab080 <_ZN3NPC11updateStateEv+0x18e4>
  4aae8c:	e1a02008 	mov	r2, r8
  4aae90:	e5943000 	ldr	r3, [r4]
  4aae94:	e1a00004 	mov	r0, r4
  4aae98:	e3a01001 	mov	r1, #1	; 0x1
  4aae9c:	e1a0e00f 	mov	lr, pc
  4aaea0:	e593f1e8 	ldr	pc, [r3, #488]
  4aaea4:	eafffaad 	b	4a9960 <_ZN3NPC11updateStateEv+0x1c4>
  4aaea8:	e1a00004 	mov	r0, r4
  4aaeac:	e3e01001 	mvn	r1, #1	; 0x1
  4aaeb0:	ebfc1a24 	bl	3b1748 <_ZN9GS3DStuff21checkVehicleProximityEP9Characteri>
  4aaeb4:	e3500000 	cmp	r0, #0	; 0x0
  4aaeb8:	0a000005 	beq	4aaed4 <_ZN3NPC11updateStateEv+0x1738>
  4aaebc:	e3e03000 	mvn	r3, #0	; 0x0
  4aaec0:	e1a00004 	mov	r0, r4
  4aaec4:	e5843704 	str	r3, [r4, #1796]
  4aaec8:	e5941770 	ldr	r1, [r4, #1904]
  4aaecc:	eb034ca8 	bl	57e174 <_ZN9Character12aiSetVehicleEP11LevelObject>
  4aaed0:	e5846770 	str	r6, [r4, #1904]
  4aaed4:	e594683c 	ldr	r6, [r4, #2108]
  4aaed8:	e3560000 	cmp	r6, #0	; 0x0
  4aaedc:	0afffb58 	beq	4a9c44 <_ZN3NPC11updateStateEv+0x4a8>
  4aaee0:	eafffbd8 	b	4a9e48 <_ZN3NPC11updateStateEv+0x6ac>
  4aaee4:	e3130010 	tst	r3, #16	; 0x10
  4aaee8:	0a000002 	beq	4aaef8 <_ZN3NPC11updateStateEv+0x175c>
  4aaeec:	e5943960 	ldr	r3, [r4, #2400]
  4aaef0:	e3530000 	cmp	r3, #0	; 0x0
  4aaef4:	1afffe9f 	bne	4aa978 <_ZN3NPC11updateStateEv+0x11dc>
  4aaef8:	e1a00004 	mov	r0, r4
  4aaefc:	ebfc82c6 	bl	3cba1c <_ZNK11LevelObject7isActorEv>
  4aaf00:	e3500000 	cmp	r0, #0	; 0x0
  4aaf04:	1afffc06 	bne	4a9f24 <_ZN3NPC11updateStateEv+0x788>
  4aaf08:	e30068b8 	movw	r6, #2232	; 0x8b8
  4aaf0c:	e3a0a004 	mov	sl, #4	; 0x4
  4aaf10:	e3a0b000 	mov	fp, #0	; 0x0
  4aaf14:	e18400d6 	ldrd	r0, [r4, r6]
  4aaf18:	e000200a 	and	r2, r0, sl
  4aaf1c:	e001300b 	and	r3, r1, fp
  4aaf20:	e3520004 	cmp	r2, #4	; 0x4
  4aaf24:	1afffc00 	bne	4a9f2c <_ZN3NPC11updateStateEv+0x790>
  4aaf28:	e3530000 	cmp	r3, #0	; 0x0
  4aaf2c:	1afffbfe 	bne	4a9f2c <_ZN3NPC11updateStateEv+0x790>
  4aaf30:	e5943850 	ldr	r3, [r4, #2128]
  4aaf34:	e3530000 	cmp	r3, #0	; 0x0
  4aaf38:	1afffbfb 	bne	4a9f2c <_ZN3NPC11updateStateEv+0x790>
  4aaf3c:	e1a01003 	mov	r1, r3
  4aaf40:	e1a00004 	mov	r0, r4
  4aaf44:	eb02ff41 	bl	56ac50 <_ZN9Character18setDriveRecklesslyEb>
  4aaf48:	e18400d6 	ldrd	r0, [r4, r6]
  4aaf4c:	e3a07000 	mov	r7, #0	; 0x0
  4aaf50:	e3a06c01 	mov	r6, #256	; 0x100
  4aaf54:	e0002006 	and	r2, r0, r6
  4aaf58:	e0013007 	and	r3, r1, r7
  4aaf5c:	eafffb3e 	b	4a9c5c <_ZN3NPC11updateStateEv+0x4c0>
  4aaf60:	e3530000 	cmp	r3, #0	; 0x0
  4aaf64:	1afffe57 	bne	4aa8c8 <_ZN3NPC11updateStateEv+0x112c>
  4aaf68:	e5948708 	ldr	r8, [r4, #1800]
  4aaf6c:	e3580000 	cmp	r8, #0	; 0x0
  4aaf70:	1afffe54 	bne	4aa8c8 <_ZN3NPC11updateStateEv+0x112c>
  4aaf74:	e5943000 	ldr	r3, [r4]
  4aaf78:	e1a00004 	mov	r0, r4
  4aaf7c:	e3a01019 	mov	r1, #25	; 0x19
  4aaf80:	e1a0e00f 	mov	lr, pc
  4aaf84:	e593f024 	ldr	pc, [r3, #36]
  4aaf88:	e3500000 	cmp	r0, #0	; 0x0
  4aaf8c:	0a00006c 	beq	4ab144 <_ZN3NPC11updateStateEv+0x19a8>
  4aaf90:	e1a01008 	mov	r1, r8
  4aaf94:	e1a00004 	mov	r0, r4
  4aaf98:	eb02ff2c 	bl	56ac50 <_ZN9Character18setDriveRecklesslyEb>
  4aaf9c:	e18480d7 	ldrd	r8, [r4, r7]
  4aafa0:	e3e00502 	mvn	r0, #8388608	; 0x800000
  4aafa4:	e3e01000 	mvn	r1, #0	; 0x0
  4aafa8:	e0082000 	and	r2, r8, r0
  4aafac:	e0093001 	and	r3, r9, r1
  4aafb0:	e18420f7 	strd	r2, [r4, r7]
  4aafb4:	eafffa69 	b	4a9960 <_ZN3NPC11updateStateEv+0x1c4>
  4aafb8:	e5963884 	ldr	r3, [r6, #2180]
  4aafbc:	e3530000 	cmp	r3, #0	; 0x0
  4aafc0:	0a000007 	beq	4aafe4 <_ZN3NPC11updateStateEv+0x1848>
  4aafc4:	e30038b8 	movw	r3, #2232	; 0x8b8
  4aafc8:	e3a00c01 	mov	r0, #256	; 0x100
  4aafcc:	e3a01000 	mov	r1, #0	; 0x0
  4aafd0:	e186a0d3 	ldrd	sl, [r6, r3]
  4aafd4:	e00a2000 	and	r2, sl, r0
  4aafd8:	e00b3001 	and	r3, fp, r1
  4aafdc:	e3520c01 	cmp	r2, #256	; 0x100
  4aafe0:	0a0000af 	beq	4ab2a4 <_ZN3NPC11updateStateEv+0x1b08>
  4aafe4:	e5943850 	ldr	r3, [r4, #2128]
  4aafe8:	e3530000 	cmp	r3, #0	; 0x0
  4aafec:	1afffddf 	bne	4aa770 <_ZN3NPC11updateStateEv+0xfd4>
  4aaff0:	e30038b8 	movw	r3, #2232	; 0x8b8
  4aaff4:	e5942670 	ldr	r2, [r4, #1648]
  4aaff8:	e3e01000 	mvn	r1, #0	; 0x0
  4aaffc:	e5841704 	str	r1, [r4, #1796]
  4ab000:	e18400d3 	ldrd	r0, [r4, r3]
  4ab004:	e3c22c01 	bic	r2, r2, #256	; 0x100
  4ab008:	e3e0a000 	mvn	sl, #0	; 0x0
  4ab00c:	e3e0b004 	mvn	fp, #4	; 0x4
  4ab010:	e3c22002 	bic	r2, r2, #2	; 0x2
  4ab014:	e000000a 	and	r0, r0, sl
  4ab018:	e001100b 	and	r1, r1, fp
  4ab01c:	e18400f3 	strd	r0, [r4, r3]
  4ab020:	e5842670 	str	r2, [r4, #1648]
  4ab024:	e5d436de 	ldrb	r3, [r4, #1758]
  4ab028:	eafffdd1 	b	4aa774 <_ZN3NPC11updateStateEv+0xfd8>
  4ab02c:	e1a00004 	mov	r0, r4
  4ab030:	e3a01002 	mov	r1, #2	; 0x2
  4ab034:	eb03a185 	bl	593650 <_ZN9Character18setDrivingManeuverENS_19eChaseDrivingActionE>
  4ab038:	eafffb09 	b	4a9c64 <_ZN3NPC11updateStateEv+0x4c8>
  4ab03c:	e5d4366d 	ldrb	r3, [r4, #1645]
  4ab040:	e3530000 	cmp	r3, #0	; 0x0
  4ab044:	1afffbdd 	bne	4a9fc0 <_ZN3NPC11updateStateEv+0x824>
  4ab048:	e5942050 	ldr	r2, [r4, #80]
  4ab04c:	e7953008 	ldr	r3, [r5, r8]
  4ab050:	e1a01302 	lsl	r1, r2, #6
  4ab054:	e5933010 	ldr	r3, [r3, #16]
  4ab058:	e0412182 	sub	r2, r1, r2, lsl #3
  4ab05c:	e0833002 	add	r3, r3, r2
  4ab060:	e5932028 	ldr	r2, [r3, #40]
  4ab064:	e5933024 	ldr	r3, [r3, #36]
  4ab068:	e1530002 	cmp	r3, r2
  4ab06c:	0afffafc 	beq	4a9c64 <_ZN3NPC11updateStateEv+0x4c8>
  4ab070:	e5933000 	ldr	r3, [r3]
  4ab074:	e3530000 	cmp	r3, #0	; 0x0
  4ab078:	aafffbd0 	bge	4a9fc0 <_ZN3NPC11updateStateEv+0x824>
  4ab07c:	eafffaf8 	b	4a9c64 <_ZN3NPC11updateStateEv+0x4c8>
  4ab080:	e5943000 	ldr	r3, [r4]
  4ab084:	e1a00004 	mov	r0, r4
  4ab088:	e3a0108a 	mov	r1, #138	; 0x8a
  4ab08c:	e1a0e00f 	mov	lr, pc
  4ab090:	e593f024 	ldr	pc, [r3, #36]
  4ab094:	e3500000 	cmp	r0, #0	; 0x0
  4ab098:	0afffa30 	beq	4a9960 <_ZN3NPC11updateStateEv+0x1c4>
  4ab09c:	e1a00004 	mov	r0, r4
  4ab0a0:	e1a02007 	mov	r2, r7
  4ab0a4:	e5943000 	ldr	r3, [r4]
  4ab0a8:	e3a0108a 	mov	r1, #138	; 0x8a
  4ab0ac:	e1a0e00f 	mov	lr, pc
  4ab0b0:	e593f028 	ldr	pc, [r3, #40]
  4ab0b4:	e1a02007 	mov	r2, r7
  4ab0b8:	e5943000 	ldr	r3, [r4]
  4ab0bc:	e1a00004 	mov	r0, r4
  4ab0c0:	e3a0108e 	mov	r1, #142	; 0x8e
  4ab0c4:	e1a0e00f 	mov	lr, pc
  4ab0c8:	e593f028 	ldr	pc, [r3, #40]
  4ab0cc:	eafffa23 	b	4a9960 <_ZN3NPC11updateStateEv+0x1c4>
  4ab0d0:	e5943000 	ldr	r3, [r4]
  4ab0d4:	e1a00004 	mov	r0, r4
  4ab0d8:	e1a0e00f 	mov	lr, pc
  4ab0dc:	e593f140 	ldr	pc, [r3, #320]
  4ab0e0:	e3a02000 	mov	r2, #0	; 0x0
  4ab0e4:	e5941708 	ldr	r1, [r4, #1800]
  4ab0e8:	e1a03002 	mov	r3, r2
  4ab0ec:	eb05e5b5 	bl	6247c8 <_ZN7Vehicle9swapSeatsEiib>
  4ab0f0:	eafffb8b 	b	4a9f24 <_ZN3NPC11updateStateEv+0x788>
  4ab0f4:	e5943000 	ldr	r3, [r4]
  4ab0f8:	e1a00004 	mov	r0, r4
  4ab0fc:	e3a01019 	mov	r1, #25	; 0x19
  4ab100:	e1a0e00f 	mov	lr, pc
  4ab104:	e593f024 	ldr	pc, [r3, #36]
  4ab108:	e3500000 	cmp	r0, #0	; 0x0
  4ab10c:	1affff00 	bne	4aad14 <_ZN3NPC11updateStateEv+0x1578>
  4ab110:	e5943000 	ldr	r3, [r4]
  4ab114:	e1a00004 	mov	r0, r4
  4ab118:	e3a0101c 	mov	r1, #28	; 0x1c
  4ab11c:	e1a0e00f 	mov	lr, pc
  4ab120:	e593f024 	ldr	pc, [r3, #36]
  4ab124:	e2502000 	subs	r2, r0, #0	; 0x0
  4ab128:	1afffef9 	bne	4aad14 <_ZN3NPC11updateStateEv+0x1578>
  4ab12c:	e5943000 	ldr	r3, [r4]
  4ab130:	e1a00004 	mov	r0, r4
  4ab134:	e3a01099 	mov	r1, #153	; 0x99
  4ab138:	e1a0e00f 	mov	lr, pc
  4ab13c:	e593f028 	ldr	pc, [r3, #40]
  4ab140:	eafffa06 	b	4a9960 <_ZN3NPC11updateStateEv+0x1c4>
  4ab144:	e1a00004 	mov	r0, r4
  4ab148:	e3a01001 	mov	r1, #1	; 0x1
  4ab14c:	eb02febf 	bl	56ac50 <_ZN9Character18setDriveRecklesslyEb>
  4ab150:	e184a0d7 	ldrd	sl, [r4, r7]
  4ab154:	e3a08502 	mov	r8, #8388608	; 0x800000
  4ab158:	e3a09000 	mov	r9, #0	; 0x0
  4ab15c:	e18a2008 	orr	r2, sl, r8
  4ab160:	e18b3009 	orr	r3, fp, r9
  4ab164:	e1a00004 	mov	r0, r4
  4ab168:	e18420f7 	strd	r2, [r4, r7]
  4ab16c:	e5941850 	ldr	r1, [r4, #2128]
  4ab170:	eb032a36 	bl	575a50 <_ZN9Character16aiSetDestinationEP11LevelObject>
  4ab174:	eafff9f9 	b	4a9960 <_ZN3NPC11updateStateEv+0x1c4>
  4ab178:	e5943000 	ldr	r3, [r4]
  4ab17c:	e1a00004 	mov	r0, r4
  4ab180:	e1a01007 	mov	r1, r7
  4ab184:	e1a02007 	mov	r2, r7
  4ab188:	e1a0e00f 	mov	lr, pc
  4ab18c:	e593f1e8 	ldr	pc, [r3, #488]
  4ab190:	e184a0d6 	ldrd	sl, [r4, r6]
  4ab194:	e3e02000 	mvn	r2, #0	; 0x0
  4ab198:	e3e03008 	mvn	r3, #8	; 0x8
  4ab19c:	e58476f4 	str	r7, [r4, #1780]
  4ab1a0:	e00a0002 	and	r0, sl, r2
  4ab1a4:	e00b1003 	and	r1, fp, r3
  4ab1a8:	e18400f6 	strd	r0, [r4, r6]
  4ab1ac:	eafffc42 	b	4aa2bc <_ZN3NPC11updateStateEv+0xb20>
  4ab1b0:	e5943000 	ldr	r3, [r4]
  4ab1b4:	e1a00004 	mov	r0, r4
  4ab1b8:	e3a01019 	mov	r1, #25	; 0x19
  4ab1bc:	e1a0e00f 	mov	lr, pc
  4ab1c0:	e593f024 	ldr	pc, [r3, #36]
  4ab1c4:	e3500000 	cmp	r0, #0	; 0x0
  4ab1c8:	0afff9e4 	beq	4a9960 <_ZN3NPC11updateStateEv+0x1c4>
  4ab1cc:	e5943000 	ldr	r3, [r4]
  4ab1d0:	e1a00004 	mov	r0, r4
  4ab1d4:	e3a01092 	mov	r1, #146	; 0x92
  4ab1d8:	e1a0e00f 	mov	lr, pc
  4ab1dc:	e593f024 	ldr	pc, [r3, #36]
  4ab1e0:	e3500000 	cmp	r0, #0	; 0x0
  4ab1e4:	1a0000d1 	bne	4ab530 <_ZN3NPC11updateStateEv+0x1d94>
  4ab1e8:	e5943670 	ldr	r3, [r4, #1648]
  4ab1ec:	e1a00004 	mov	r0, r4
  4ab1f0:	e3a01000 	mov	r1, #0	; 0x0
  4ab1f4:	e3c33020 	bic	r3, r3, #32	; 0x20
  4ab1f8:	e5843670 	str	r3, [r4, #1648]
  4ab1fc:	eb034bdc 	bl	57e174 <_ZN9Character12aiSetVehicleEP11LevelObject>
  4ab200:	e1a00004 	mov	r0, r4
  4ab204:	e5943000 	ldr	r3, [r4]
  4ab208:	e3a0108a 	mov	r1, #138	; 0x8a
  4ab20c:	e3a02000 	mov	r2, #0	; 0x0
  4ab210:	e1a0e00f 	mov	lr, pc
  4ab214:	e593f028 	ldr	pc, [r3, #40]
  4ab218:	e1a00004 	mov	r0, r4
  4ab21c:	e5943000 	ldr	r3, [r4]
  4ab220:	e3a0108e 	mov	r1, #142	; 0x8e
  4ab224:	e3a02000 	mov	r2, #0	; 0x0
  4ab228:	e1a0e00f 	mov	lr, pc
  4ab22c:	e593f028 	ldr	pc, [r3, #40]
  4ab230:	e5943000 	ldr	r3, [r4]
  4ab234:	e1a00004 	mov	r0, r4
  4ab238:	e3a01099 	mov	r1, #153	; 0x99
  4ab23c:	e3a02000 	mov	r2, #0	; 0x0
  4ab240:	e1a0e00f 	mov	lr, pc
  4ab244:	e593f028 	ldr	pc, [r3, #40]
  4ab248:	eafff9c4 	b	4a9960 <_ZN3NPC11updateStateEv+0x1c4>
  4ab24c:	e35b0000 	cmp	fp, #0	; 0x0
  4ab250:	1afffd08 	bne	4aa678 <_ZN3NPC11updateStateEv+0xedc>
  4ab254:	eafffd46 	b	4aa774 <_ZN3NPC11updateStateEv+0xfd8>
  4ab258:	e3530000 	cmp	r3, #0	; 0x0
  4ab25c:	1afffdd9 	bne	4aa9c8 <_ZN3NPC11updateStateEv+0x122c>
  4ab260:	eafffb31 	b	4a9f2c <_ZN3NPC11updateStateEv+0x790>
  4ab264:	e5943670 	ldr	r3, [r4, #1648]
  4ab268:	e3c33010 	bic	r3, r3, #16	; 0x10
  4ab26c:	e5843670 	str	r3, [r4, #1648]
  4ab270:	eafffa44 	b	4a9b88 <_ZN3NPC11updateStateEv+0x3ec>
  4ab274:	e35b0000 	cmp	fp, #0	; 0x0
  4ab278:	1afffd06 	bne	4aa698 <_ZN3NPC11updateStateEv+0xefc>
  4ab27c:	eafffd3c 	b	4aa774 <_ZN3NPC11updateStateEv+0xfd8>
  4ab280:	e30028b8 	movw	r2, #2232	; 0x8b8
  4ab284:	e18400d2 	ldrd	r0, [r4, r2]
  4ab288:	e1cd02f0 	strd	r0, [sp, #32]
  4ab28c:	eafffcf9 	b	4aa678 <_ZN3NPC11updateStateEv+0xedc>
  4ab290:	e5943670 	ldr	r3, [r4, #1648]
  4ab294:	e3833c01 	orr	r3, r3, #256	; 0x100
  4ab298:	e3833002 	orr	r3, r3, #2	; 0x2
  4ab29c:	e5843670 	str	r3, [r4, #1648]
  4ab2a0:	eafff9ae 	b	4a9960 <_ZN3NPC11updateStateEv+0x1c4>
  4ab2a4:	e3530000 	cmp	r3, #0	; 0x0
  4ab2a8:	1affff4d 	bne	4aafe4 <_ZN3NPC11updateStateEv+0x1848>
  4ab2ac:	e5963000 	ldr	r3, [r6]
  4ab2b0:	e1a00006 	mov	r0, r6
  4ab2b4:	e1a0e00f 	mov	lr, pc
  4ab2b8:	e593f140 	ldr	pc, [r3, #320]
  4ab2bc:	e5d037d8 	ldrb	r3, [r0, #2008]
  4ab2c0:	e3530000 	cmp	r3, #0	; 0x0
  4ab2c4:	1a000081 	bne	4ab4d0 <_ZN3NPC11updateStateEv+0x1d34>
  4ab2c8:	eddf7abb 	flds	s15, [pc, #748]
  4ab2cc:	eef48ae7 	fcmpes	s17, s15
  4ab2d0:	eef1fa10 	fmstat
  4ab2d4:	8a000079 	bhi	4ab4c0 <_ZN3NPC11updateStateEv+0x1d24>
  4ab2d8:	e5963000 	ldr	r3, [r6]
  4ab2dc:	e1a00006 	mov	r0, r6
  4ab2e0:	e1a0e00f 	mov	lr, pc
  4ab2e4:	e593f140 	ldr	pc, [r3, #320]
  4ab2e8:	e1a07000 	mov	r7, r0
  4ab2ec:	e5900050 	ldr	r0, [r0, #80]
  4ab2f0:	eb04bdc3 	bl	5daa04 <_ZN17GameObjectManager9isJetpackEi>
  4ab2f4:	e3500000 	cmp	r0, #0	; 0x0
  4ab2f8:	0a00002b 	beq	4ab3ac <_ZN3NPC11updateStateEv+0x1c10>
  4ab2fc:	e1a01007 	mov	r1, r7
  4ab300:	e1a00004 	mov	r0, r4
  4ab304:	e5847960 	str	r7, [r4, #2400]
  4ab308:	eb034b99 	bl	57e174 <_ZN9Character12aiSetVehicleEP11LevelObject>
  4ab30c:	e1a00004 	mov	r0, r4
  4ab310:	e1a02007 	mov	r2, r7
  4ab314:	e3e01001 	mvn	r1, #1	; 0x1
  4ab318:	eb03a08a 	bl	593548 <_ZN9Character22setAssignedVehicleDoorEiP7Vehicle>
  4ab31c:	e5d436de 	ldrb	r3, [r4, #1758]
  4ab320:	eafffd13 	b	4aa774 <_ZN3NPC11updateStateEv+0xfd8>
  4ab324:	e3e03000 	mvn	r3, #0	; 0x0
  4ab328:	e1a01007 	mov	r1, r7
  4ab32c:	e5843704 	str	r3, [r4, #1796]
  4ab330:	e1a00004 	mov	r0, r4
  4ab334:	eb034b8e 	bl	57e174 <_ZN9Character12aiSetVehicleEP11LevelObject>
  4ab338:	e30038b8 	movw	r3, #2232	; 0x8b8
  4ab33c:	e5942670 	ldr	r2, [r4, #1648]
  4ab340:	e3a01000 	mov	r1, #0	; 0x0
  4ab344:	e5841770 	str	r1, [r4, #1904]
  4ab348:	e3a0a502 	mov	sl, #8388608	; 0x800000
  4ab34c:	e18400d3 	ldrd	r0, [r4, r3]
  4ab350:	e3a0b000 	mov	fp, #0	; 0x0
  4ab354:	e3822002 	orr	r2, r2, #2	; 0x2
  4ab358:	e180000a 	orr	r0, r0, sl
  4ab35c:	e181100b 	orr	r1, r1, fp
  4ab360:	e18400f3 	strd	r0, [r4, r3]
  4ab364:	e5842670 	str	r2, [r4, #1648]
  4ab368:	e5d436de 	ldrb	r3, [r4, #1758]
  4ab36c:	eafffd00 	b	4aa774 <_ZN3NPC11updateStateEv+0xfd8>
  4ab370:	e1a00004 	mov	r0, r4
  4ab374:	e3a01006 	mov	r1, #6	; 0x6
  4ab378:	eb03a0b4 	bl	593650 <_ZN9Character18setDrivingManeuverENS_19eChaseDrivingActionE>
  4ab37c:	eafffa38 	b	4a9c64 <_ZN3NPC11updateStateEv+0x4c8>
  4ab380:	e3510000 	cmp	r1, #0	; 0x0
  4ab384:	1afff9dd 	bne	4a9b00 <_ZN3NPC11updateStateEv+0x364>
  4ab388:	e1a00003 	mov	r0, r3
  4ab38c:	e5933000 	ldr	r3, [r3]
  4ab390:	e1a0e00f 	mov	lr, pc
  4ab394:	e593f140 	ldr	pc, [r3, #320]
  4ab398:	e5900050 	ldr	r0, [r0, #80]
  4ab39c:	eb04bd98 	bl	5daa04 <_ZN17GameObjectManager9isJetpackEi>
  4ab3a0:	e3500000 	cmp	r0, #0	; 0x0
  4ab3a4:	1afff9f4 	bne	4a9b7c <_ZN3NPC11updateStateEv+0x3e0>
  4ab3a8:	eafff9d4 	b	4a9b00 <_ZN3NPC11updateStateEv+0x364>
  4ab3ac:	e5943670 	ldr	r3, [r4, #1648]
  4ab3b0:	e1a01007 	mov	r1, r7
  4ab3b4:	e1a00004 	mov	r0, r4
  4ab3b8:	e3833c01 	orr	r3, r3, #256	; 0x100
  4ab3bc:	e5843670 	str	r3, [r4, #1648]
  4ab3c0:	eb034b6b 	bl	57e174 <_ZN9Character12aiSetVehicleEP11LevelObject>
  4ab3c4:	e1a00004 	mov	r0, r4
  4ab3c8:	e1a02007 	mov	r2, r7
  4ab3cc:	e3e01001 	mvn	r1, #1	; 0x1
  4ab3d0:	eb03a05c 	bl	593548 <_ZN9Character22setAssignedVehicleDoorEiP7Vehicle>
  4ab3d4:	e1a00004 	mov	r0, r4
  4ab3d8:	e1a01007 	mov	r1, r7
  4ab3dc:	eb03a068 	bl	593584 <_ZNK9Character22hasAssignedVehicleDoorEP7Vehicle>
  4ab3e0:	e3500000 	cmp	r0, #0	; 0x0
  4ab3e4:	0a000055 	beq	4ab540 <_ZN3NPC11updateStateEv+0x1da4>
  4ab3e8:	e30038b8 	movw	r3, #2232	; 0x8b8
  4ab3ec:	e3a0a601 	mov	sl, #1048576	; 0x100000
  4ab3f0:	e3a0b000 	mov	fp, #0	; 0x0
  4ab3f4:	e18400d3 	ldrd	r0, [r4, r3]
  4ab3f8:	e180000a 	orr	r0, r0, sl
  4ab3fc:	e181100b 	orr	r1, r1, fp
  4ab400:	e18400f3 	strd	r0, [r4, r3]
  4ab404:	e59727d0 	ldr	r2, [r7, #2000]
  4ab408:	e3520000 	cmp	r2, #0	; 0x0
  4ab40c:	dafffcd7 	ble	4aa770 <_ZN3NPC11updateStateEv+0xfd4>
  4ab410:	e59727dc 	ldr	r2, [r7, #2012]
  4ab414:	e5922000 	ldr	r2, [r2]
  4ab418:	e3520000 	cmp	r2, #0	; 0x0
  4ab41c:	0afffcd3 	beq	4aa770 <_ZN3NPC11updateStateEv+0xfd4>
  4ab420:	e1540002 	cmp	r4, r2
  4ab424:	0afffcd1 	beq	4aa770 <_ZN3NPC11updateStateEv+0xfd4>
  4ab428:	e18200d3 	ldrd	r0, [r2, r3]
  4ab42c:	e3a0ac01 	mov	sl, #256	; 0x100
  4ab430:	e3a0b000 	mov	fp, #0	; 0x0
  4ab434:	e1cd02f0 	strd	r0, [sp, #32]
  4ab438:	e000000a 	and	r0, r0, sl
  4ab43c:	e3500c01 	cmp	r0, #256	; 0x100
  4ab440:	e001100b 	and	r1, r1, fp
  4ab444:	e1cd02f8 	strd	r0, [sp, #40]
  4ab448:	1afffcc8 	bne	4aa770 <_ZN3NPC11updateStateEv+0xfd4>
  4ab44c:	e3510000 	cmp	r1, #0	; 0x0
  4ab450:	1afffcc6 	bne	4aa770 <_ZN3NPC11updateStateEv+0xfd4>
  4ab454:	e1cd02d0 	ldrd	r0, [sp, #32]
  4ab458:	e3a0a502 	mov	sl, #8388608	; 0x800000
  4ab45c:	e3a0b000 	mov	fp, #0	; 0x0
  4ab460:	e000000a 	and	r0, r0, sl
  4ab464:	e001100b 	and	r1, r1, fp
  4ab468:	e3500502 	cmp	r0, #8388608	; 0x800000
  4ab46c:	e1cd02f8 	strd	r0, [sp, #40]
  4ab470:	1afffcbe 	bne	4aa770 <_ZN3NPC11updateStateEv+0xfd4>
  4ab474:	e3510000 	cmp	r1, #0	; 0x0
  4ab478:	1afffcbc 	bne	4aa770 <_ZN3NPC11updateStateEv+0xfd4>
  4ab47c:	e1cd02d0 	ldrd	r0, [sp, #32]
  4ab480:	e3a0a000 	mov	sl, #0	; 0x0
  4ab484:	e3a0b008 	mov	fp, #8	; 0x8
  4ab488:	e180000a 	orr	r0, r0, sl
  4ab48c:	e181100b 	orr	r1, r1, fp
  4ab490:	e18200f3 	strd	r0, [r2, r3]
  4ab494:	e59737d0 	ldr	r3, [r7, #2000]
  4ab498:	e3530000 	cmp	r3, #0	; 0x0
  4ab49c:	d3a03000 	movle	r3, #0	; 0x0
  4ab4a0:	c59737dc 	ldrgt	r3, [r7, #2012]
  4ab4a4:	c5933000 	ldrgt	r3, [r3]
  4ab4a8:	e58346f4 	str	r4, [r3, #1780]
  4ab4ac:	e5d436de 	ldrb	r3, [r4, #1758]
  4ab4b0:	eafffcaf 	b	4aa774 <_ZN3NPC11updateStateEv+0xfd8>
  4ab4b4:	e3530000 	cmp	r3, #0	; 0x0
  4ab4b8:	0afffd3c 	beq	4aa9b0 <_ZN3NPC11updateStateEv+0x1214>
  4ab4bc:	eafffd35 	b	4aa998 <_ZN3NPC11updateStateEv+0x11fc>
  4ab4c0:	e5943670 	ldr	r3, [r4, #1648]
  4ab4c4:	e3130c02 	tst	r3, #512	; 0x200
  4ab4c8:	1afffec5 	bne	4aafe4 <_ZN3NPC11updateStateEv+0x1848>
  4ab4cc:	eaffff81 	b	4ab2d8 <_ZN3NPC11updateStateEv+0x1b3c>
  4ab4d0:	e5963000 	ldr	r3, [r6]
  4ab4d4:	e1a00006 	mov	r0, r6
  4ab4d8:	e1a0e00f 	mov	lr, pc
  4ab4dc:	e593f140 	ldr	pc, [r3, #320]
  4ab4e0:	e5963000 	ldr	r3, [r6]
  4ab4e4:	e1a07000 	mov	r7, r0
  4ab4e8:	e1a00006 	mov	r0, r6
  4ab4ec:	e1a0e00f 	mov	lr, pc
  4ab4f0:	e593f140 	ldr	pc, [r3, #320]
  4ab4f4:	e5963708 	ldr	r3, [r6, #1800]
  4ab4f8:	e3530000 	cmp	r3, #0	; 0x0
  4ab4fc:	ba00002c 	blt	4ab5b4 <_ZN3NPC11updateStateEv+0x1e18>
  4ab500:	e59027d0 	ldr	r2, [r0, #2000]
  4ab504:	e1530002 	cmp	r3, r2
  4ab508:	aa000029 	bge	4ab5b4 <_ZN3NPC11updateStateEv+0x1e18>
  4ab50c:	e59027dc 	ldr	r2, [r0, #2012]
  4ab510:	e3a01014 	mov	r1, #20	; 0x14
  4ab514:	e0232391 	mla	r3, r1, r3, r2
  4ab518:	e5931008 	ldr	r1, [r3, #8]
  4ab51c:	e1a00007 	mov	r0, r7
  4ab520:	eb05e562 	bl	624ab0 <_ZNK7Vehicle13isDoorClosingEi>
  4ab524:	e3500000 	cmp	r0, #0	; 0x0
  4ab528:	1afffead 	bne	4aafe4 <_ZN3NPC11updateStateEv+0x1848>
  4ab52c:	eaffff65 	b	4ab2c8 <_ZN3NPC11updateStateEv+0x1b2c>
  4ab530:	e5943960 	ldr	r3, [r4, #2400]
  4ab534:	e3530000 	cmp	r3, #0	; 0x0
  4ab538:	1afff908 	bne	4a9960 <_ZN3NPC11updateStateEv+0x1c4>
  4ab53c:	eaffff29 	b	4ab1e8 <_ZN3NPC11updateStateEv+0x1a4c>
  4ab540:	e5942670 	ldr	r2, [r4, #1648]
  4ab544:	e3e01000 	mvn	r1, #0	; 0x0
  4ab548:	e30038b8 	movw	r3, #2232	; 0x8b8
  4ab54c:	e5841704 	str	r1, [r4, #1796]
  4ab550:	e3c22c01 	bic	r2, r2, #256	; 0x100
  4ab554:	e3c22002 	bic	r2, r2, #2	; 0x2
  4ab558:	eafffc7d 	b	4aa754 <_ZN3NPC11updateStateEv+0xfb8>
  4ab55c:	e5942050 	ldr	r2, [r4, #80]
  4ab560:	e7953008 	ldr	r3, [r5, r8]
  4ab564:	e1a01302 	lsl	r1, r2, #6
  4ab568:	e5933010 	ldr	r3, [r3, #16]
  4ab56c:	e0412182 	sub	r2, r1, r2, lsl #3
  4ab570:	e0833002 	add	r3, r3, r2
  4ab574:	e5932028 	ldr	r2, [r3, #40]
  4ab578:	e5933024 	ldr	r3, [r3, #36]
  4ab57c:	e1530002 	cmp	r3, r2
  4ab580:	0a000002 	beq	4ab590 <_ZN3NPC11updateStateEv+0x1df4>
  4ab584:	e5933000 	ldr	r3, [r3]
  4ab588:	e3530000 	cmp	r3, #0	; 0x0
  4ab58c:	aafffc6b 	bge	4aa740 <_ZN3NPC11updateStateEv+0xfa4>
  4ab590:	e1a00004 	mov	r0, r4
  4ab594:	e3e01001 	mvn	r1, #1	; 0x1
  4ab598:	ebfc186a 	bl	3b1748 <_ZN9GS3DStuff21checkVehicleProximityEP9Characteri>
  4ab59c:	e3500000 	cmp	r0, #0	; 0x0
  4ab5a0:	0afffc66 	beq	4aa740 <_ZN3NPC11updateStateEv+0xfa4>
  4ab5a4:	e5947770 	ldr	r7, [r4, #1904]
  4ab5a8:	e3570000 	cmp	r7, #0	; 0x0
  4ab5ac:	0afffc63 	beq	4aa740 <_ZN3NPC11updateStateEv+0xfa4>
  4ab5b0:	eafffc4d 	b	4aa6ec <_ZN3NPC11updateStateEv+0xf50>
  4ab5b4:	e3e01000 	mvn	r1, #0	; 0x0
  4ab5b8:	eaffffd7 	b	4ab51c <_ZN3NPC11updateStateEv+0x1d80>
  4ab5bc:	495bba00 	.word	0x495bba00
