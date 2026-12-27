/* _ZN14VendingMachine7OnEventEN10GameObject5EventEPv
 * VendingMachine::OnEvent(GameObject::Event, void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8170
 * Address: 0x005007c0  Size: 0x5a8
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:VendingMachine
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8170
 * Status: analysis listing
 */

005007c0 <_ZN14VendingMachine7OnEventEN10GameObject5EventEPv>:
  5007c0:	e3510003 	cmp	r1, #3	; 0x3
  5007c4:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5007c8:	ed2d8b06 	vstmdb	sp!, {d8-d10}
  5007cc:	e1a04000 	mov	r4, r0
  5007d0:	e24dd0f4 	sub	sp, sp, #244	; 0xf4
  5007d4:	e1a05002 	mov	r5, r2
  5007d8:	0a000004 	beq	5007f0 <_ZN14VendingMachine7OnEventEN10GameObject5EventEPv+0x30>
  5007dc:	e3510004 	cmp	r1, #4	; 0x4
  5007e0:	0a000014 	beq	500838 <_ZN14VendingMachine7OnEventEN10GameObject5EventEPv+0x78>
  5007e4:	e28dd0f4 	add	sp, sp, #244	; 0xf4
  5007e8:	ecbd8b06 	vldmia	sp!, {d8-d10}
  5007ec:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5007f0:	e1a00002 	mov	r0, r2
  5007f4:	eb01a93c 	bl	56acec <_ZNK9Character8isPlayerEv>
  5007f8:	e3500000 	cmp	r0, #0	; 0x0
  5007fc:	0afffff8 	beq	5007e4 <_ZN14VendingMachine7OnEventEN10GameObject5EventEPv+0x24>
  500800:	e5943114 	ldr	r3, [r4, #276]
  500804:	e3530000 	cmp	r3, #0	; 0x0
  500808:	dafffff5 	ble	5007e4 <_ZN14VendingMachine7OnEventEN10GameObject5EventEPv+0x24>
  50080c:	e1a00005 	mov	r0, r5
  500810:	ebfed2c7 	bl	4b5334 <_ZN6Player7getCashEv>
  500814:	e5941108 	ldr	r1, [r4, #264]
  500818:	e1500001 	cmp	r0, r1
  50081c:	ca0000eb 	bgt	500bd0 <_ZN14VendingMachine7OnEventEN10GameObject5EventEPv+0x410>
  500820:	e1a00005 	mov	r0, r5
  500824:	ebfed283 	bl	4b5238 <_ZN6Player7subCashEi>
  500828:	e5943114 	ldr	r3, [r4, #276]
  50082c:	e2433001 	sub	r3, r3, #1	; 0x1
  500830:	e5843114 	str	r3, [r4, #276]
  500834:	eaffffea 	b	5007e4 <_ZN14VendingMachine7OnEventEN10GameObject5EventEPv+0x24>
  500838:	e5903100 	ldr	r3, [r0, #256]
  50083c:	e3530000 	cmp	r3, #0	; 0x0
  500840:	0a00000b 	beq	500874 <_ZN14VendingMachine7OnEventEN10GameObject5EventEPv+0xb4>
  500844:	e1a00003 	mov	r0, r3
  500848:	e3a01000 	mov	r1, #0	; 0x0
  50084c:	e5933000 	ldr	r3, [r3]
  500850:	e1a0e00f 	mov	lr, pc
  500854:	e593f044 	ldr	pc, [r3, #68]
  500858:	e5943100 	ldr	r3, [r4, #256]
  50085c:	e59f135c 	ldr	r1, [pc, #860]	; 500bc0 <_ZN14VendingMachine7OnEventEN10GameObject5EventEPv+0x400>
  500860:	e1a00003 	mov	r0, r3
  500864:	e08f1001 	add	r1, pc, r1
  500868:	e5933000 	ldr	r3, [r3]
  50086c:	e1a0e00f 	mov	lr, pc
  500870:	e593f018 	ldr	pc, [r3, #24]
  500874:	ebfa412d 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  500878:	e28d60e4 	add	r6, sp, #228	; 0xe4
  50087c:	e1a01004 	mov	r1, r4
  500880:	e5943000 	ldr	r3, [r4]
  500884:	e28d5040 	add	r5, sp, #64	; 0x40
  500888:	e1a07000 	mov	r7, r0
  50088c:	e1a00006 	mov	r0, r6
  500890:	e1a0e00f 	mov	lr, pc
  500894:	e593f06c 	ldr	pc, [r3, #108]
  500898:	e59f2324 	ldr	r2, [pc, #804]	; 500bc4 <_ZN14VendingMachine7OnEventEN10GameObject5EventEPv+0x404>
  50089c:	e1a03006 	mov	r3, r6
  5008a0:	e1a01007 	mov	r1, r7
  5008a4:	e08f2002 	add	r2, pc, r2
  5008a8:	e1a00005 	mov	r0, r5
  5008ac:	eddf7ac6 	flds	s15, [pc, #792]
  5008b0:	e3a07000 	mov	r7, #0	; 0x0
  5008b4:	edcd7a02 	fsts	s15, [sp, #8]
  5008b8:	e58d7000 	str	r7, [sp]
  5008bc:	e3a06001 	mov	r6, #1	; 0x1
  5008c0:	e58d6004 	str	r6, [sp, #4]
  5008c4:	eb007267 	bl	51d268 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x23ac>
  5008c8:	e1a00005 	mov	r0, r5
  5008cc:	eb105fc9 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  5008d0:	e59430b4 	ldr	r3, [r4, #180]
  5008d4:	e3130801 	tst	r3, #65536	; 0x10000
  5008d8:	1a0000ac 	bne	500b90 <_ZN14VendingMachine7OnEventEN10GameObject5EventEPv+0x3d0>
  5008dc:	ebf9c301 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  5008e0:	e5941110 	ldr	r1, [r4, #272]
  5008e4:	ebfa0348 	bl	38160c <__aeabi_idivmod>
  5008e8:	e251a000 	subs	sl, r1, #0	; 0x0
  5008ec:	ba000050 	blt	500a34 <_ZN14VendingMachine7OnEventEN10GameObject5EventEPv+0x274>
  5008f0:	e30660b7 	movw	r6, #24759	; 0x60b7
  5008f4:	e308851f 	movw	r8, #34079	; 0x851f
  5008f8:	e34b660b 	movt	r6, #46603	; 0xb60b
  5008fc:	ed9fabad 	vldr	d10, [pc, #692]	; 500bb8 <_ZN14VendingMachine7OnEventEN10GameObject5EventEPv+0x3f8>
  500900:	e34581eb 	movt	r8, #20971	; 0x51eb
  500904:	e3a05000 	mov	r5, #0	; 0x0
  500908:	e28d90a8 	add	r9, sp, #168	; 0xa8
  50090c:	e28db09c 	add	fp, sp, #156	; 0x9c
  500910:	e1a07006 	mov	r7, r6
  500914:	e28d10d8 	add	r1, sp, #216	; 0xd8
  500918:	eddf9aab 	flds	s19, [pc, #684]
  50091c:	e58d1014 	str	r1, [sp, #20]
  500920:	e1a00009 	mov	r0, r9
  500924:	e1a01004 	mov	r1, r4
  500928:	e5943000 	ldr	r3, [r4]
  50092c:	e3a0605a 	mov	r6, #90	; 0x5a
  500930:	e1a0e00f 	mov	lr, pc
  500934:	e593f06c 	ldr	pc, [r3, #108]
  500938:	e1a01004 	mov	r1, r4
  50093c:	e5943000 	ldr	r3, [r4]
  500940:	e1a0000b 	mov	r0, fp
  500944:	e1a0e00f 	mov	lr, pc
  500948:	e593f078 	ldr	pc, [r3, #120]
  50094c:	e2855001 	add	r5, r5, #1	; 0x1
  500950:	ebf9c2e4 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  500954:	e0c32097 	smull	r2, r3, r7, r0
  500958:	e1a02fc0 	asr	r2, r0, #31
  50095c:	e0833000 	add	r3, r3, r0
  500960:	e0623343 	rsb	r3, r2, r3, asr #6
  500964:	e0600396 	mls	r0, r6, r3, r0
  500968:	e240002d 	sub	r0, r0, #45	; 0x2d
  50096c:	ee070a10 	fmsr	s14, r0
  500970:	eeb87bc7 	fsitod	d7, s14
  500974:	ee278b0a 	fmuld	d8, d7, d10
  500978:	ec510b18 	vmov	r0, r1, d8
  50097c:	ebf9bfb2 	bl	37084c <_ZN3glf11GlobalsBaseD1Ev-0xcfc>
  500980:	ec410b15 	vmov	d5, r0, r1
  500984:	ec510b18 	vmov	r0, r1, d8
  500988:	eeb79bc5 	fcvtsd	s18, d5
  50098c:	ebf9bf5a 	bl	3706fc <_ZN3glf11GlobalsBaseD1Ev-0xe4c>
  500990:	eddd7a28 	flds	s15, [sp, #160]
  500994:	eddd6a27 	flds	s13, [sp, #156]
  500998:	ee297a27 	fmuls	s14, s18, s15
  50099c:	ec410b15 	vmov	d5, r0, r1
  5009a0:	eeb76bc5 	fcvtsd	s12, d5
  5009a4:	ee667a27 	fmuls	s15, s12, s15
  5009a8:	ee067a26 	fmacs	s14, s12, s13
  5009ac:	ee597a26 	fmscs	s15, s18, s13
  5009b0:	ee377a29 	fadds	s14, s14, s19
  5009b4:	ee777aa9 	fadds	s15, s15, s19
  5009b8:	ed8d7a28 	fsts	s14, [sp, #160]
  5009bc:	edcd7a27 	fsts	s15, [sp, #156]
  5009c0:	ebf9c2c8 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  5009c4:	eddd5a29 	flds	s11, [sp, #164]
  5009c8:	ed9d6a2c 	flds	s12, [sp, #176]
  5009cc:	ed9d7a2a 	flds	s14, [sp, #168]
  5009d0:	eddd7a2b 	flds	s15, [sp, #172]
  5009d4:	e3e02000 	mvn	r2, #0	; 0x0
  5009d8:	e3a03001 	mov	r3, #1	; 0x1
  5009dc:	e1a0c000 	mov	ip, r0
  5009e0:	e3a00d05 	mov	r0, #320	; 0x140
  5009e4:	e0c61c98 	smull	r1, r6, r8, ip
  5009e8:	e1a0efcc 	asr	lr, ip, #31
  5009ec:	e59d1014 	ldr	r1, [sp, #20]
  5009f0:	e06ee346 	rsb	lr, lr, r6, asr #6
  5009f4:	e3a060c8 	mov	r6, #200	; 0xc8
  5009f8:	e06ece96 	mls	lr, r6, lr, ip
  5009fc:	e28ee064 	add	lr, lr, #100	; 0x64
  500a00:	ee06ea90 	fmsr	s13, lr
  500a04:	eef86ae6 	fsitos	s13, s13
  500a08:	ee066aa5 	fmacs	s12, s13, s11
  500a0c:	eddd5a27 	flds	s11, [sp, #156]
  500a10:	ed8d6a38 	fsts	s12, [sp, #224]
  500a14:	ee067aa5 	fmacs	s14, s13, s11
  500a18:	ed9d6a28 	flds	s12, [sp, #160]
  500a1c:	ee467a86 	fmacs	s15, s13, s12
  500a20:	ed8d7a36 	fsts	s14, [sp, #216]
  500a24:	edcd7a37 	fsts	s15, [sp, #220]
  500a28:	ebfe2752 	bl	48a778 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib>
  500a2c:	e15a0005 	cmp	sl, r5
  500a30:	aaffffba 	bge	500920 <_ZN14VendingMachine7OnEventEN10GameObject5EventEPv+0x160>
  500a34:	ebf9c2ab 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  500a38:	e594110c 	ldr	r1, [r4, #268]
  500a3c:	ebfa02f2 	bl	38160c <__aeabi_idivmod>
  500a40:	e251a000 	subs	sl, r1, #0	; 0x0
  500a44:	baffff66 	blt	5007e4 <_ZN14VendingMachine7OnEventEN10GameObject5EventEPv+0x24>
  500a48:	e30660b7 	movw	r6, #24759	; 0x60b7
  500a4c:	e308851f 	movw	r8, #34079	; 0x851f
  500a50:	e34b660b 	movt	r6, #46603	; 0xb60b
  500a54:	ed9fab57 	vldr	d10, [pc, #348]	; 500bb8 <_ZN14VendingMachine7OnEventEN10GameObject5EventEPv+0x3f8>
  500a58:	e34581eb 	movt	r8, #20971	; 0x51eb
  500a5c:	e3a05000 	mov	r5, #0	; 0x0
  500a60:	e28d9090 	add	r9, sp, #144	; 0x90
  500a64:	e28db084 	add	fp, sp, #132	; 0x84
  500a68:	e1a07006 	mov	r7, r6
  500a6c:	e28d10cc 	add	r1, sp, #204	; 0xcc
  500a70:	eddf9a55 	flds	s19, [pc, #340]
  500a74:	e58d1014 	str	r1, [sp, #20]
  500a78:	e1a00009 	mov	r0, r9
  500a7c:	e1a01004 	mov	r1, r4
  500a80:	e5943000 	ldr	r3, [r4]
  500a84:	e3a0605a 	mov	r6, #90	; 0x5a
  500a88:	e1a0e00f 	mov	lr, pc
  500a8c:	e593f06c 	ldr	pc, [r3, #108]
  500a90:	e1a01004 	mov	r1, r4
  500a94:	e5943000 	ldr	r3, [r4]
  500a98:	e1a0000b 	mov	r0, fp
  500a9c:	e1a0e00f 	mov	lr, pc
  500aa0:	e593f078 	ldr	pc, [r3, #120]
  500aa4:	e2855001 	add	r5, r5, #1	; 0x1
  500aa8:	ebf9c28e 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  500aac:	e0c32097 	smull	r2, r3, r7, r0
  500ab0:	e1a02fc0 	asr	r2, r0, #31
  500ab4:	e0833000 	add	r3, r3, r0
  500ab8:	e0623343 	rsb	r3, r2, r3, asr #6
  500abc:	e0600396 	mls	r0, r6, r3, r0
  500ac0:	e240002d 	sub	r0, r0, #45	; 0x2d
  500ac4:	ee070a10 	fmsr	s14, r0
  500ac8:	eeb87bc7 	fsitod	d7, s14
  500acc:	ee278b0a 	fmuld	d8, d7, d10
  500ad0:	ec510b18 	vmov	r0, r1, d8
  500ad4:	ebf9bf5c 	bl	37084c <_ZN3glf11GlobalsBaseD1Ev-0xcfc>
  500ad8:	ec410b15 	vmov	d5, r0, r1
  500adc:	ec510b18 	vmov	r0, r1, d8
  500ae0:	eeb79bc5 	fcvtsd	s18, d5
  500ae4:	ebf9bf04 	bl	3706fc <_ZN3glf11GlobalsBaseD1Ev-0xe4c>
  500ae8:	eddd7a22 	flds	s15, [sp, #136]
  500aec:	eddd6a21 	flds	s13, [sp, #132]
  500af0:	ee297a27 	fmuls	s14, s18, s15
  500af4:	ec410b15 	vmov	d5, r0, r1
  500af8:	eeb76bc5 	fcvtsd	s12, d5
  500afc:	ee667a27 	fmuls	s15, s12, s15
  500b00:	ee067a26 	fmacs	s14, s12, s13
  500b04:	ee597a26 	fmscs	s15, s18, s13
  500b08:	ee377a29 	fadds	s14, s14, s19
  500b0c:	ee777aa9 	fadds	s15, s15, s19
  500b10:	ed8d7a22 	fsts	s14, [sp, #136]
  500b14:	edcd7a21 	fsts	s15, [sp, #132]
  500b18:	ebf9c272 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  500b1c:	eddd5a23 	flds	s11, [sp, #140]
  500b20:	ed9d6a26 	flds	s12, [sp, #152]
  500b24:	ed9d7a24 	flds	s14, [sp, #144]
  500b28:	eddd7a25 	flds	s15, [sp, #148]
  500b2c:	e3a02014 	mov	r2, #20	; 0x14
  500b30:	e3a03001 	mov	r3, #1	; 0x1
  500b34:	e1a0c000 	mov	ip, r0
  500b38:	e3a000ce 	mov	r0, #206	; 0xce
  500b3c:	e0c61c98 	smull	r1, r6, r8, ip
  500b40:	e1a0efcc 	asr	lr, ip, #31
  500b44:	e59d1014 	ldr	r1, [sp, #20]
  500b48:	e06ee346 	rsb	lr, lr, r6, asr #6
  500b4c:	e3a060c8 	mov	r6, #200	; 0xc8
  500b50:	e06ece96 	mls	lr, r6, lr, ip
  500b54:	e28ee064 	add	lr, lr, #100	; 0x64
  500b58:	ee06ea90 	fmsr	s13, lr
  500b5c:	eef86ae6 	fsitos	s13, s13
  500b60:	ee066aa5 	fmacs	s12, s13, s11
  500b64:	eddd5a21 	flds	s11, [sp, #132]
  500b68:	ed8d6a35 	fsts	s12, [sp, #212]
  500b6c:	ee067aa5 	fmacs	s14, s13, s11
  500b70:	ed9d6a22 	flds	s12, [sp, #136]
  500b74:	ee467a86 	fmacs	s15, s13, s12
  500b78:	ed8d7a33 	fsts	s14, [sp, #204]
  500b7c:	edcd7a34 	fsts	s15, [sp, #208]
  500b80:	ebfe26fc 	bl	48a778 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib>
  500b84:	e15a0005 	cmp	sl, r5
  500b88:	aaffffba 	bge	500a78 <_ZN14VendingMachine7OnEventEN10GameObject5EventEPv+0x2b8>
  500b8c:	eaffff14 	b	5007e4 <_ZN14VendingMachine7OnEventEN10GameObject5EventEPv+0x24>
  500b90:	e1a01007 	mov	r1, r7
  500b94:	e1a02006 	mov	r2, r6
  500b98:	e5943000 	ldr	r3, [r4]
  500b9c:	e1a00004 	mov	r0, r4
  500ba0:	e1a0e00f 	mov	lr, pc
  500ba4:	e593f144 	ldr	pc, [r3, #324]
  500ba8:	ebfa401c 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  500bac:	eb01512e 	bl	55506c <_ZN13ScriptManager12taggedKilledEv>
  500bb0:	eaffff49 	b	5008dc <_ZN14VendingMachine7OnEventEN10GameObject5EventEPv+0x11c>
  500bb4:	e320f000 	nop	{0}
  500bb8:	a2529d39 	.word	0xa2529d39
  500bbc:	3f91df46 	.word	0x3f91df46
  500bc0:	00843428 	.word	0x00843428
  500bc4:	00843614 	.word	0x00843614
  500bc8:	008432d0 	.word	0x008432d0
  500bcc:	00000000 	.word	0x00000000
  500bd0:	ebfa4056 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  500bd4:	e28d80c0 	add	r8, sp, #192	; 0xc0
  500bd8:	e1a01004 	mov	r1, r4
  500bdc:	e5943000 	ldr	r3, [r4]
  500be0:	e28d7018 	add	r7, sp, #24	; 0x18
  500be4:	ed1f8a08 	flds	s16, [pc, #-32]
  500be8:	e1a06000 	mov	r6, r0
  500bec:	e1a00008 	mov	r0, r8
  500bf0:	e1a0e00f 	mov	lr, pc
  500bf4:	e593f06c 	ldr	pc, [r3, #108]
  500bf8:	e51f2038 	ldr	r2, [pc, #-56]	; 500bc8 <_ZN14VendingMachine7OnEventEN10GameObject5EventEPv+0x408>
  500bfc:	e1a01006 	mov	r1, r6
  500c00:	e1a03008 	mov	r3, r8
  500c04:	e08f2002 	add	r2, pc, r2
  500c08:	e1a00007 	mov	r0, r7
  500c0c:	e3a0c000 	mov	ip, #0	; 0x0
  500c10:	e3a06001 	mov	r6, #1	; 0x1
  500c14:	e58dc000 	str	ip, [sp]
  500c18:	ed8d8a02 	fsts	s16, [sp, #8]
  500c1c:	e58d6004 	str	r6, [sp, #4]
  500c20:	eb007190 	bl	51d268 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x23ac>
  500c24:	e1a00007 	mov	r0, r7
  500c28:	e30871b5 	movw	r7, #33205	; 0x81b5
  500c2c:	eb105ef1 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  500c30:	e28d0078 	add	r0, sp, #120	; 0x78
  500c34:	e1a01004 	mov	r1, r4
  500c38:	e5943000 	ldr	r3, [r4]
  500c3c:	e1a0e00f 	mov	lr, pc
  500c40:	e593f06c 	ldr	pc, [r3, #108]
  500c44:	e1a01004 	mov	r1, r4
  500c48:	e5943000 	ldr	r3, [r4]
  500c4c:	e28d006c 	add	r0, sp, #108	; 0x6c
  500c50:	e1a0e00f 	mov	lr, pc
  500c54:	e593f078 	ldr	pc, [r3, #120]
  500c58:	e3417b4e 	movt	r7, #6990	; 0x1b4e
  500c5c:	ebf9c221 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  500c60:	e3083889 	movw	r3, #34953	; 0x8889
  500c64:	e3483888 	movt	r3, #34952	; 0x8888
  500c68:	ed9f7b3c 	vldr	d7, [pc, #240]	; 500d60 <_ZN14VendingMachine7OnEventEN10GameObject5EventEPv+0x5a0>
  500c6c:	e0c31093 	smull	r1, r3, r3, r0
  500c70:	e1a02fc0 	asr	r2, r0, #31
  500c74:	e0833000 	add	r3, r3, r0
  500c78:	e0623343 	rsb	r3, r2, r3, asr #6
  500c7c:	e1a02383 	lsl	r2, r3, #7
  500c80:	e0423183 	sub	r3, r2, r3, lsl #3
  500c84:	e0630000 	rsb	r0, r3, r0
  500c88:	e240003c 	sub	r0, r0, #60	; 0x3c
  500c8c:	ee060a10 	fmsr	s12, r0
  500c90:	eeb86bc6 	fsitod	d6, s12
  500c94:	ee269b07 	fmuld	d9, d6, d7
  500c98:	ec510b19 	vmov	r0, r1, d9
  500c9c:	ebf9beea 	bl	37084c <_ZN3glf11GlobalsBaseD1Ev-0xcfc>
  500ca0:	ec410b15 	vmov	d5, r0, r1
  500ca4:	ec510b19 	vmov	r0, r1, d9
  500ca8:	eef78bc5 	fcvtsd	s17, d5
  500cac:	ebf9be92 	bl	3706fc <_ZN3glf11GlobalsBaseD1Ev-0xe4c>
  500cb0:	eddd7a1c 	flds	s15, [sp, #112]
  500cb4:	eddd6a1b 	flds	s13, [sp, #108]
  500cb8:	ee287aa7 	fmuls	s14, s17, s15
  500cbc:	ec410b15 	vmov	d5, r0, r1
  500cc0:	eeb76bc5 	fcvtsd	s12, d5
  500cc4:	ee667a27 	fmuls	s15, s12, s15
  500cc8:	ee067a26 	fmacs	s14, s12, s13
  500ccc:	ee587aa6 	fmscs	s15, s17, s13
  500cd0:	ee377a08 	fadds	s14, s14, s16
  500cd4:	ee777a88 	fadds	s15, s15, s16
  500cd8:	ed8d7a1c 	fsts	s14, [sp, #112]
  500cdc:	edcd7a1b 	fsts	s15, [sp, #108]
  500ce0:	ebf9c200 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  500ce4:	e1a03006 	mov	r3, r6
  500ce8:	e3a06096 	mov	r6, #150	; 0x96
  500cec:	eddd5a1d 	flds	s11, [sp, #116]
  500cf0:	ed9d6a20 	flds	s12, [sp, #128]
  500cf4:	ed9d7a1e 	flds	s14, [sp, #120]
  500cf8:	eddd7a1f 	flds	s15, [sp, #124]
  500cfc:	e3a02014 	mov	r2, #20	; 0x14
  500d00:	e0c71097 	smull	r1, r7, r7, r0
  500d04:	e1a0efc0 	asr	lr, r0, #31
  500d08:	e1a0c000 	mov	ip, r0
  500d0c:	e28d10b4 	add	r1, sp, #180	; 0xb4
  500d10:	e3a000ce 	mov	r0, #206	; 0xce
  500d14:	e06ee247 	rsb	lr, lr, r7, asr #4
  500d18:	e06cce96 	mls	ip, r6, lr, ip
  500d1c:	e28cc064 	add	ip, ip, #100	; 0x64
  500d20:	ee06ca90 	fmsr	s13, ip
  500d24:	eef86ae6 	fsitos	s13, s13
  500d28:	ee066aa5 	fmacs	s12, s13, s11
  500d2c:	eddd5a1b 	flds	s11, [sp, #108]
  500d30:	ed8d6a2f 	fsts	s12, [sp, #188]
  500d34:	ee067aa5 	fmacs	s14, s13, s11
  500d38:	ed9d6a1c 	flds	s12, [sp, #112]
  500d3c:	ee467a86 	fmacs	s15, s13, s12
  500d40:	ed8d7a2d 	fsts	s14, [sp, #180]
  500d44:	edcd7a2e 	fsts	s15, [sp, #184]
  500d48:	ebfe268a 	bl	48a778 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib>
  500d4c:	e594311c 	ldr	r3, [r4, #284]
  500d50:	e5941108 	ldr	r1, [r4, #264]
  500d54:	e5843120 	str	r3, [r4, #288]
  500d58:	eafffeb0 	b	500820 <_ZN14VendingMachine7OnEventEN10GameObject5EventEPv+0x60>
  500d5c:	e320f000 	nop	{0}
  500d60:	a2529d39 	.word	0xa2529d39
  500d64:	3f91df46 	.word	0x3f91df46
