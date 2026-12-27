/* _ZN14ScriptCommands13ActorDriveBad6updateEi
 * ScriptCommands::ActorDriveBad::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20270
 * Address: 0x005fc85c  Size: 0x68c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 20270
 * Status: analysis listing
 */

005fc85c <_ZN14ScriptCommands13ActorDriveBad6updateEi>:
  5fc85c:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5fc860:	ed2d8b02 	vstmdb	sp!, {d8}
  5fc864:	e59f51e4 	ldr	r5, [pc, #484]	; 5fca50 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x1f4>
  5fc868:	e59f31e4 	ldr	r3, [pc, #484]	; 5fca54 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x1f8>
  5fc86c:	e1a04000 	mov	r4, r0
  5fc870:	e08f5005 	add	r5, pc, r5
  5fc874:	e1a07001 	mov	r7, r1
  5fc878:	e7953003 	ldr	r3, [r5, r3]
  5fc87c:	e5d33000 	ldrb	r3, [r3]
  5fc880:	e3530000 	cmp	r3, #0	; 0x0
  5fc884:	1a00006b 	bne	5fca38 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x1dc>
  5fc888:	e59f61c8 	ldr	r6, [pc, #456]	; 5fca58 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x1fc>
  5fc88c:	e7953006 	ldr	r3, [r5, r6]
  5fc890:	e5933000 	ldr	r3, [r3]
  5fc894:	e1a00003 	mov	r0, r3
  5fc898:	e5933000 	ldr	r3, [r3]
  5fc89c:	e1a0e00f 	mov	lr, pc
  5fc8a0:	e593f140 	ldr	pc, [r3, #320]
  5fc8a4:	e2502000 	subs	r2, r0, #0	; 0x0
  5fc8a8:	0a00001c 	beq	5fc920 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0xc4>
  5fc8ac:	e5943018 	ldr	r3, [r4, #24]
  5fc8b0:	e1520003 	cmp	r2, r3
  5fc8b4:	0a00001a 	beq	5fc924 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0xc8>
  5fc8b8:	e5842018 	str	r2, [r4, #24]
  5fc8bc:	eddf7a6d 	flds	s15, [pc, #436]
  5fc8c0:	edc47a07 	fsts	s15, [r4, #28]
  5fc8c4:	e5923000 	ldr	r3, [r2]
  5fc8c8:	e1a0e00f 	mov	lr, pc
  5fc8cc:	e593f094 	ldr	pc, [r3, #148]
  5fc8d0:	e59f3188 	ldr	r3, [pc, #392]	; 5fca60 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x204>
  5fc8d4:	e5840020 	str	r0, [r4, #32]
  5fc8d8:	e7950003 	ldr	r0, [r5, r3]
  5fc8dc:	ebf98e7e 	bl	4602dc <_ZN18AchievementManager30getDestroyedDestructiblesCountEv>
  5fc8e0:	eddf7a63 	flds	s15, [pc, #396]
  5fc8e4:	edc47a0b 	fsts	s15, [r4, #44]
  5fc8e8:	edc47a0a 	fsts	s15, [r4, #40]
  5fc8ec:	e5840024 	str	r0, [r4, #36]
  5fc8f0:	ebf6519b 	bl	390f64 <_ZN18WantedLevelManager11getInstanceEv>
  5fc8f4:	e5903004 	ldr	r3, [r0, #4]
  5fc8f8:	e5843038 	str	r3, [r4, #56]
  5fc8fc:	ebf6387d 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  5fc900:	e3a01001 	mov	r1, #1	; 0x1
  5fc904:	ebf89e70 	bl	4242cc <_ZN11CHudManager12showSpyGaugeEb>
  5fc908:	ebf650c4 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  5fc90c:	e1a08000 	mov	r8, r0
  5fc910:	ebf99161 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5fc914:	e5900004 	ldr	r0, [r0, #4]
  5fc918:	ebff3c32 	bl	5cb9e8 <_ZNK7Mission20getLastObjectiveTextEv>
  5fc91c:	e5880004 	str	r0, [r8, #4]
  5fc920:	e5943018 	ldr	r3, [r4, #24]
  5fc924:	e3530000 	cmp	r3, #0	; 0x0
  5fc928:	0a00003f 	beq	5fca2c <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x1d0>
  5fc92c:	edd48a07 	flds	s17, [r4, #28]
  5fc930:	ebf63870 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  5fc934:	e795a006 	ldr	sl, [r5, r6]
  5fc938:	e59a3000 	ldr	r3, [sl]
  5fc93c:	e1a08000 	mov	r8, r0
  5fc940:	e1a00003 	mov	r0, r3
  5fc944:	e5933000 	ldr	r3, [r3]
  5fc948:	e1a0e00f 	mov	lr, pc
  5fc94c:	e593f140 	ldr	pc, [r3, #320]
  5fc950:	e5943018 	ldr	r3, [r4, #24]
  5fc954:	e1500003 	cmp	r0, r3
  5fc958:	e1a06000 	mov	r6, r0
  5fc95c:	0a000046 	beq	5fca7c <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x220>
  5fc960:	ebf9914d 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5fc964:	e5900004 	ldr	r0, [r0, #4]
  5fc968:	ebff3c1e 	bl	5cb9e8 <_ZNK7Mission20getLastObjectiveTextEv>
  5fc96c:	e1a05000 	mov	r5, r0
  5fc970:	ebf650aa 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  5fc974:	e5941018 	ldr	r1, [r4, #24]
  5fc978:	ebfd6df9 	bl	558164 <_ZNK13ScriptManager24getVehicleReturnStringIDEP7Vehicle>
  5fc97c:	e1550000 	cmp	r5, r0
  5fc980:	0a000005 	beq	5fc99c <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x140>
  5fc984:	ebf650a5 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  5fc988:	e5941018 	ldr	r1, [r4, #24]
  5fc98c:	ebfd6cda 	bl	557cfc <_ZN13ScriptManager15returnToVehicleER7Vehicle>
  5fc990:	e1a00008 	mov	r0, r8
  5fc994:	e3a01000 	mov	r1, #0	; 0x0
  5fc998:	ebf89e4b 	bl	4242cc <_ZN11CHudManager12showSpyGaugeEb>
  5fc99c:	ee077a10 	fmsr	s14, r7
  5fc9a0:	eef86ac7 	fsitos	s13, s14
  5fc9a4:	ed948a07 	flds	s16, [r4, #28]
  5fc9a8:	ed9f7a27 	flds	s14, [pc, #156]
  5fc9ac:	eddf7a31 	flds	s15, [pc, #196]
  5fc9b0:	ee068a87 	fmacs	s16, s13, s14
  5fc9b4:	eefd8ae8 	ftosizs	s17, s17
  5fc9b8:	ed848a07 	fsts	s16, [r4, #28]
  5fc9bc:	eeb48ae7 	fcmpes	s16, s15
  5fc9c0:	eef1fa10 	fmstat
  5fc9c4:	ceb08a67 	fcpysgt	s16, s15
  5fc9c8:	cdc47a07 	fstsgt	s15, [r4, #28]
  5fc9cc:	eef87ae8 	fsitos	s15, s17
  5fc9d0:	eef47ac8 	fcmpes	s15, s16
  5fc9d4:	eef1fa10 	fmstat
  5fc9d8:	da000013 	ble	5fca2c <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x1d0>
  5fc9dc:	e5946010 	ldr	r6, [r4, #16]
  5fc9e0:	e3560000 	cmp	r6, #0	; 0x0
  5fc9e4:	0a000010 	beq	5fca2c <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x1d0>
  5fc9e8:	e3a00ffa 	mov	r0, #1000	; 0x3e8
  5fc9ec:	e2861001 	add	r1, r6, #1	; 0x1
  5fc9f0:	ebf6129d 	bl	38146c <__aeabi_uidiv>
  5fc9f4:	e3a05000 	mov	r5, #0	; 0x0
  5fc9f8:	e1a03000 	mov	r3, r0
  5fc9fc:	ee060a90 	fmsr	s13, r0
  5fca00:	eef87ae6 	fsitos	s15, s13
  5fca04:	eef47ac8 	fcmpes	s15, s16
  5fca08:	eef1fa10 	fmstat
  5fca0c:	ba000002 	blt	5fca1c <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x1c0>
  5fca10:	ee182a90 	fmrs	r2, s17
  5fca14:	e1500002 	cmp	r0, r2
  5fca18:	ba000105 	blt	5fce34 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x5d8>
  5fca1c:	e2855001 	add	r5, r5, #1	; 0x1
  5fca20:	e0800003 	add	r0, r0, r3
  5fca24:	e1550006 	cmp	r5, r6
  5fca28:	1afffff3 	bne	5fc9fc <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x1a0>
  5fca2c:	e3a00000 	mov	r0, #0	; 0x0
  5fca30:	ecbd8b02 	vldmia	sp!, {d8}
  5fca34:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  5fca38:	e1a01000 	mov	r1, r0
  5fca3c:	e59f0018 	ldr	r0, [pc, #24]	; 5fca5c <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x200>
  5fca40:	e08f0000 	add	r0, pc, r0
  5fca44:	eb0c212f 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5fca48:	eaffff8e 	b	5fc888 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x2c>
  5fca4c:	3c23d70a 	.word	0x3c23d70a
  5fca50:	00888c34 	.word	0x00888c34
  5fca54:	000044e4 	.word	0x000044e4
  5fca58:	00003748 	.word	0x00003748
  5fca5c:	00756b60 	.word	0x00756b60
  5fca60:	00001670 	.word	0x00001670
  5fca64:	43340000 	.word	0x43340000
  5fca68:	42480000 	.word	0x42480000
  5fca6c:	42960000 	.word	0x42960000
  5fca70:	c47a0000 	.word	0xc47a0000
  5fca74:	00000000 	.word	0x00000000
  5fca78:	447a0000 	.word	0x447a0000
  5fca7c:	e59a3000 	ldr	r3, [sl]
  5fca80:	e1a00003 	mov	r0, r3
  5fca84:	e5933000 	ldr	r3, [r3]
  5fca88:	e1a0e00f 	mov	lr, pc
  5fca8c:	e593f140 	ldr	pc, [r3, #320]
  5fca90:	e1560000 	cmp	r6, r0
  5fca94:	1affffc0 	bne	5fc99c <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x140>
  5fca98:	ebf990ff 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5fca9c:	e5900004 	ldr	r0, [r0, #4]
  5fcaa0:	ebff3bd0 	bl	5cb9e8 <_ZNK7Mission20getLastObjectiveTextEv>
  5fcaa4:	ebf6505d 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  5fcaa8:	ebf990fb 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5fcaac:	e5900004 	ldr	r0, [r0, #4]
  5fcab0:	ebff3bcc 	bl	5cb9e8 <_ZNK7Mission20getLastObjectiveTextEv>
  5fcab4:	e1a06000 	mov	r6, r0
  5fcab8:	ebf65058 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  5fcabc:	e5903004 	ldr	r3, [r0, #4]
  5fcac0:	e1560003 	cmp	r6, r3
  5fcac4:	0a00000b 	beq	5fcaf8 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x29c>
  5fcac8:	ebf65054 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  5fcacc:	e5941018 	ldr	r1, [r4, #24]
  5fcad0:	ebfd6d26 	bl	557f70 <_ZN13ScriptManager17returnedToVehicleER7Vehicle>
  5fcad4:	e1a00008 	mov	r0, r8
  5fcad8:	e3a01001 	mov	r1, #1	; 0x1
  5fcadc:	ebf89dfa 	bl	4242cc <_ZN11CHudManager12showSpyGaugeEb>
  5fcae0:	e5943018 	ldr	r3, [r4, #24]
  5fcae4:	e1a00003 	mov	r0, r3
  5fcae8:	e5933000 	ldr	r3, [r3]
  5fcaec:	e1a0e00f 	mov	lr, pc
  5fcaf0:	e593f094 	ldr	pc, [r3, #148]
  5fcaf4:	e5840020 	str	r0, [r4, #32]
  5fcaf8:	e5943018 	ldr	r3, [r4, #24]
  5fcafc:	e1a00003 	mov	r0, r3
  5fcb00:	e5933000 	ldr	r3, [r3]
  5fcb04:	e1a0e00f 	mov	lr, pc
  5fcb08:	e593f094 	ldr	pc, [r3, #148]
  5fcb0c:	e5943020 	ldr	r3, [r4, #32]
  5fcb10:	e1500003 	cmp	r0, r3
  5fcb14:	0a00000f 	beq	5fcb58 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x2fc>
  5fcb18:	aa00000d 	bge	5fcb54 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x2f8>
  5fcb1c:	e0603003 	rsb	r3, r0, r3
  5fcb20:	e0833103 	add	r3, r3, r3, lsl #2
  5fcb24:	ee073a90 	fmsr	s15, r3
  5fcb28:	eef87ae7 	fsitos	s15, s15
  5fcb2c:	eef57ac0 	fcmpezs	s15
  5fcb30:	eef1fa10 	fmstat
  5fcb34:	da000006 	ble	5fcb54 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x2f8>
  5fcb38:	ed1f7a37 	flds	s14, [pc, #-220]
  5fcb3c:	eef47a47 	fcmps	s15, s14
  5fcb40:	edd46a07 	flds	s13, [r4, #28]
  5fcb44:	eef1fa10 	fmstat
  5fcb48:	cef07a47 	fcpysgt	s15, s14
  5fcb4c:	ee767ae7 	fsubs	s15, s13, s15
  5fcb50:	edc47a07 	fsts	s15, [r4, #28]
  5fcb54:	e5840020 	str	r0, [r4, #32]
  5fcb58:	e5943018 	ldr	r3, [r4, #24]
  5fcb5c:	e5d320fc 	ldrb	r2, [r3, #252]
  5fcb60:	e3120002 	tst	r2, #2	; 0x2
  5fcb64:	0a000006 	beq	5fcb84 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x328>
  5fcb68:	e3c22002 	bic	r2, r2, #2	; 0x2
  5fcb6c:	ed5f7a43 	flds	s15, [pc, #-268]
  5fcb70:	e5c320fc 	strb	r2, [r3, #252]
  5fcb74:	ed947a07 	flds	s14, [r4, #28]
  5fcb78:	ee777a67 	fsubs	s15, s14, s15
  5fcb7c:	e5943018 	ldr	r3, [r4, #24]
  5fcb80:	edc47a07 	fsts	s15, [r4, #28]
  5fcb84:	e1a00003 	mov	r0, r3
  5fcb88:	e5933000 	ldr	r3, [r3]
  5fcb8c:	e1a0e00f 	mov	lr, pc
  5fcb90:	e593f0a0 	ldr	pc, [r3, #160]
  5fcb94:	ed5f7a4c 	flds	s15, [pc, #-304]
  5fcb98:	ee060a90 	fmsr	s13, r0
  5fcb9c:	eef46a67 	fcmps	s13, s15
  5fcba0:	eef1fa10 	fmstat
  5fcba4:	da0000b9 	ble	5fce90 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x634>
  5fcba8:	e0873107 	add	r3, r7, r7, lsl #2
  5fcbac:	ed5f7a4f 	flds	s15, [pc, #-316]
  5fcbb0:	e0833103 	add	r3, r3, r3, lsl #2
  5fcbb4:	ee073a10 	fmsr	s14, r3
  5fcbb8:	eeb87ac7 	fsitos	s14, s14
  5fcbbc:	eec77a27 	fdivs	s15, s14, s15
  5fcbc0:	eef57ac0 	fcmpezs	s15
  5fcbc4:	eef1fa10 	fmstat
  5fcbc8:	da000005 	ble	5fcbe4 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x388>
  5fcbcc:	ed947a0a 	flds	s14, [r4, #40]
  5fcbd0:	edd46a07 	flds	s13, [r4, #28]
  5fcbd4:	ee377a27 	fadds	s14, s14, s15
  5fcbd8:	ee767ae7 	fsubs	s15, s13, s15
  5fcbdc:	ed847a0a 	fsts	s14, [r4, #40]
  5fcbe0:	edc47a07 	fsts	s15, [r4, #28]
  5fcbe4:	e5940018 	ldr	r0, [r4, #24]
  5fcbe8:	eb00b187 	bl	62920c <_ZNK7Vehicle13hasAWheelDownEv>
  5fcbec:	e3500000 	cmp	r0, #0	; 0x0
  5fcbf0:	1a0000b2 	bne	5fcec0 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x664>
  5fcbf4:	e3a03032 	mov	r3, #50	; 0x32
  5fcbf8:	ed5f7a62 	flds	s15, [pc, #-392]
  5fcbfc:	e0030793 	mul	r3, r3, r7
  5fcc00:	ee073a10 	fmsr	s14, r3
  5fcc04:	eeb87ac7 	fsitos	s14, s14
  5fcc08:	eec77a27 	fdivs	s15, s14, s15
  5fcc0c:	eef57ac0 	fcmpezs	s15
  5fcc10:	eef1fa10 	fmstat
  5fcc14:	cd947a0b 	fldsgt	s14, [r4, #44]
  5fcc18:	cdd46a07 	fldsgt	s13, [r4, #28]
  5fcc1c:	ce377a27 	faddsgt	s14, s14, s15
  5fcc20:	d3a06001 	movle	r6, #1	; 0x1
  5fcc24:	c3a06001 	movgt	r6, #1	; 0x1
  5fcc28:	ce767ae7 	fsubsgt	s15, s13, s15
  5fcc2c:	cd847a0b 	fstsgt	s14, [r4, #44]
  5fcc30:	cdc47a07 	fstsgt	s15, [r4, #28]
  5fcc34:	e5943018 	ldr	r3, [r4, #24]
  5fcc38:	edd37a40 	flds	s15, [r3, #256]
  5fcc3c:	eef57ac0 	fcmpezs	s15
  5fcc40:	eef1fa10 	fmstat
  5fcc44:	da000097 	ble	5fcea8 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x64c>
  5fcc48:	e3a03032 	mov	r3, #50	; 0x32
  5fcc4c:	ed5f7a77 	flds	s15, [pc, #-476]
  5fcc50:	e0030793 	mul	r3, r3, r7
  5fcc54:	ee073a10 	fmsr	s14, r3
  5fcc58:	eeb87ac7 	fsitos	s14, s14
  5fcc5c:	eec77a27 	fdivs	s15, s14, s15
  5fcc60:	eef57ac0 	fcmpezs	s15
  5fcc64:	eef1fa10 	fmstat
  5fcc68:	da000005 	ble	5fcc84 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x428>
  5fcc6c:	ed947a0c 	flds	s14, [r4, #48]
  5fcc70:	edd46a07 	flds	s13, [r4, #28]
  5fcc74:	ee377a27 	fadds	s14, s14, s15
  5fcc78:	ee767ae7 	fsubs	s15, s13, s15
  5fcc7c:	ed847a0c 	fsts	s14, [r4, #48]
  5fcc80:	edc47a07 	fsts	s15, [r4, #28]
  5fcc84:	ebf650b6 	bl	390f64 <_ZN18WantedLevelManager11getInstanceEv>
  5fcc88:	e5903004 	ldr	r3, [r0, #4]
  5fcc8c:	e3530000 	cmp	r3, #0	; 0x0
  5fcc90:	0a000078 	beq	5fce78 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x61c>
  5fcc94:	e0872107 	add	r2, r7, r7, lsl #2
  5fcc98:	ed5f7a8a 	flds	s15, [pc, #-552]
  5fcc9c:	e1a02082 	lsl	r2, r2, #1
  5fcca0:	ee072a10 	fmsr	s14, r2
  5fcca4:	eeb87ac7 	fsitos	s14, s14
  5fcca8:	eec77a27 	fdivs	s15, s14, s15
  5fccac:	eef57ac0 	fcmpezs	s15
  5fccb0:	eef1fa10 	fmstat
  5fccb4:	da000007 	ble	5fccd8 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x47c>
  5fccb8:	ed5f6a94 	flds	s13, [pc, #-592]
  5fccbc:	ee877a26 	fdivs	s14, s14, s13
  5fccc0:	ed946a0d 	flds	s12, [r4, #52]
  5fccc4:	edd46a07 	flds	s13, [r4, #28]
  5fccc8:	ee767a27 	fadds	s15, s12, s15
  5fcccc:	ee367a87 	fadds	s14, s13, s14
  5fccd0:	edc47a0d 	fsts	s15, [r4, #52]
  5fccd4:	ed847a07 	fsts	s14, [r4, #28]
  5fccd8:	e5942038 	ldr	r2, [r4, #56]
  5fccdc:	e1520003 	cmp	r2, r3
  5fcce0:	0a00000b 	beq	5fcd14 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x4b8>
  5fcce4:	aa000009 	bge	5fcd10 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x4b4>
  5fcce8:	e0622003 	rsb	r2, r2, r3
  5fccec:	e3a01064 	mov	r1, #100	; 0x64
  5fccf0:	e0010291 	mul	r1, r1, r2
  5fccf4:	ee071a90 	fmsr	s15, r1
  5fccf8:	eef87ae7 	fsitos	s15, s15
  5fccfc:	eef57ac0 	fcmpezs	s15
  5fcd00:	eef1fa10 	fmstat
  5fcd04:	cd947a07 	fldsgt	s14, [r4, #28]
  5fcd08:	ce777a67 	fsubsgt	s15, s14, s15
  5fcd0c:	cdc47a07 	fstsgt	s15, [r4, #28]
  5fcd10:	e5843038 	str	r3, [r4, #56]
  5fcd14:	e51f32bc 	ldr	r3, [pc, #-700]	; 5fca60 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x204>
  5fcd18:	e594a024 	ldr	sl, [r4, #36]
  5fcd1c:	e7955003 	ldr	r5, [r5, r3]
  5fcd20:	e1a00005 	mov	r0, r5
  5fcd24:	ebf98d6c 	bl	4602dc <_ZN18AchievementManager30getDestroyedDestructiblesCountEv>
  5fcd28:	e15a0000 	cmp	sl, r0
  5fcd2c:	0a00000d 	beq	5fcd68 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x50c>
  5fcd30:	e1a00005 	mov	r0, r5
  5fcd34:	ed948a07 	flds	s16, [r4, #28]
  5fcd38:	ebf98d67 	bl	4602dc <_ZN18AchievementManager30getDestroyedDestructiblesCountEv>
  5fcd3c:	e5943024 	ldr	r3, [r4, #36]
  5fcd40:	e0633000 	rsb	r3, r3, r0
  5fcd44:	e1a00005 	mov	r0, r5
  5fcd48:	e0833103 	add	r3, r3, r3, lsl #2
  5fcd4c:	e1a03083 	lsl	r3, r3, #1
  5fcd50:	ee073a90 	fmsr	s15, r3
  5fcd54:	eef87ae7 	fsitos	s15, s15
  5fcd58:	ee388a67 	fsubs	s16, s16, s15
  5fcd5c:	ed848a07 	fsts	s16, [r4, #28]
  5fcd60:	ebf98d5d 	bl	4602dc <_ZN18AchievementManager30getDestroyedDestructiblesCountEv>
  5fcd64:	e5840024 	str	r0, [r4, #36]
  5fcd68:	edd47a07 	flds	s15, [r4, #28]
  5fcd6c:	eef57ac0 	fcmpezs	s15
  5fcd70:	ed1f7ac1 	flds	s14, [pc, #-772]
  5fcd74:	eef1fa10 	fmstat
  5fcd78:	4ef07a47 	fcpysmi	s15, s14
  5fcd7c:	4d847a07 	fstsmi	s14, [r4, #28]
  5fcd80:	ed1f7ac4 	flds	s14, [pc, #-784]
  5fcd84:	e59800e0 	ldr	r0, [r8, #224]
  5fcd88:	eec76a87 	fdivs	s13, s15, s14
  5fcd8c:	ee161a90 	fmrs	r1, s13
  5fcd90:	ebf8b659 	bl	42a6fc <_ZN5Gauge13setPercentageEf>
  5fcd94:	e3560000 	cmp	r6, #0	; 0x0
  5fcd98:	1a000031 	bne	5fce64 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x608>
  5fcd9c:	edd47a07 	flds	s15, [r4, #28]
  5fcda0:	eef57ac0 	fcmpezs	s15
  5fcda4:	eef1fa10 	fmstat
  5fcda8:	8a00002d 	bhi	5fce64 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x608>
  5fcdac:	e1a00008 	mov	r0, r8
  5fcdb0:	e3a01000 	mov	r1, #0	; 0x0
  5fcdb4:	ebf89d44 	bl	4242cc <_ZN11CHudManager12showSpyGaugeEb>
  5fcdb8:	ebf64f98 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  5fcdbc:	e3e03000 	mvn	r3, #0	; 0x0
  5fcdc0:	e5803004 	str	r3, [r0, #4]
  5fcdc4:	e5943010 	ldr	r3, [r4, #16]
  5fcdc8:	e3530000 	cmp	r3, #0	; 0x0
  5fcdcc:	0a000042 	beq	5fcedc <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x680>
  5fcdd0:	e3a06000 	mov	r6, #0	; 0x0
  5fcdd4:	e1a05006 	mov	r5, r6
  5fcdd8:	ea000003 	b	5fcdec <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x590>
  5fcddc:	e5943010 	ldr	r3, [r4, #16]
  5fcde0:	e1a06005 	mov	r6, r5
  5fcde4:	e1530005 	cmp	r3, r5
  5fcde8:	9a00003b 	bls	5fcedc <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x680>
  5fcdec:	ebf64f8b 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  5fcdf0:	e5943014 	ldr	r3, [r4, #20]
  5fcdf4:	e3a02000 	mov	r2, #0	; 0x0
  5fcdf8:	e2855001 	add	r5, r5, #1	; 0x1
  5fcdfc:	e7931106 	ldr	r1, [r3, r6, lsl #2]
  5fce00:	ebfd663e 	bl	556700 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  5fce04:	e590301c 	ldr	r3, [r0, #28]
  5fce08:	e3530002 	cmp	r3, #2	; 0x2
  5fce0c:	1afffff2 	bne	5fcddc <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x580>
  5fce10:	ebf64f82 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  5fce14:	e5943014 	ldr	r3, [r4, #20]
  5fce18:	e3a02000 	mov	r2, #0	; 0x0
  5fce1c:	e7931106 	ldr	r1, [r3, r6, lsl #2]
  5fce20:	ebfd6636 	bl	556700 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  5fce24:	e3e01000 	mvn	r1, #0	; 0x0
  5fce28:	e3a02000 	mov	r2, #0	; 0x0
  5fce2c:	ebfa18ab 	bl	4830e0 <_ZN6Script6rewindEib>
  5fce30:	eaffffe9 	b	5fcddc <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x580>
  5fce34:	ebf64f79 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  5fce38:	e5943014 	ldr	r3, [r4, #20]
  5fce3c:	e3a02000 	mov	r2, #0	; 0x0
  5fce40:	e7931105 	ldr	r1, [r3, r5, lsl #2]
  5fce44:	ebfd662d 	bl	556700 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  5fce48:	e1a04000 	mov	r4, r0
  5fce4c:	ebfa1a0e 	bl	48368c <_ZN6Script3runEv>
  5fce50:	e1a00004 	mov	r0, r4
  5fce54:	e3a01000 	mov	r1, #0	; 0x0
  5fce58:	ebfa18f5 	bl	483234 <_ZN6Script6updateEi>
  5fce5c:	e3a00000 	mov	r0, #0	; 0x0
  5fce60:	eafffef2 	b	5fca30 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x1d4>
  5fce64:	ebf64f6d 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  5fce68:	ebfd66a2 	bl	5568f8 <_ZNK13ScriptManager26areBlockingCommandsSkippedEv>
  5fce6c:	e3500000 	cmp	r0, #0	; 0x0
  5fce70:	0afffec9 	beq	5fc99c <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x140>
  5fce74:	eaffffcc 	b	5fcdac <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x550>
  5fce78:	edd47a0d 	flds	s15, [r4, #52]
  5fce7c:	eef57ac0 	fcmpezs	s15
  5fce80:	eef1fa10 	fmstat
  5fce84:	cddf7a16 	fldsgt	s15, [pc, #88]
  5fce88:	cdc47a0d 	fstsgt	s15, [r4, #52]
  5fce8c:	eaffff91 	b	5fccd8 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x47c>
  5fce90:	edd47a0a 	flds	s15, [r4, #40]
  5fce94:	eef57ac0 	fcmpezs	s15
  5fce98:	eef1fa10 	fmstat
  5fce9c:	cddf7a10 	fldsgt	s15, [pc, #64]
  5fcea0:	cdc47a0a 	fstsgt	s15, [r4, #40]
  5fcea4:	eaffff4e 	b	5fcbe4 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x388>
  5fcea8:	edd47a0c 	flds	s15, [r4, #48]
  5fceac:	eef57ac0 	fcmpezs	s15
  5fceb0:	eef1fa10 	fmstat
  5fceb4:	cddf7a0a 	fldsgt	s15, [pc, #40]
  5fceb8:	cdc47a0c 	fstsgt	s15, [r4, #48]
  5fcebc:	eaffff70 	b	5fcc84 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x428>
  5fcec0:	edd47a0b 	flds	s15, [r4, #44]
  5fcec4:	eef57ac0 	fcmpezs	s15
  5fcec8:	e3a06000 	mov	r6, #0	; 0x0
  5fcecc:	eef1fa10 	fmstat
  5fced0:	cddf7a03 	fldsgt	s15, [pc, #12]
  5fced4:	cdc47a0b 	fstsgt	s15, [r4, #44]
  5fced8:	eaffff55 	b	5fcc34 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x3d8>
  5fcedc:	e3a00001 	mov	r0, #1	; 0x1
  5fcee0:	eafffed2 	b	5fca30 <_ZN14ScriptCommands13ActorDriveBad6updateEi+0x1d4>
  5fcee4:	00000000 	.word	0x00000000
