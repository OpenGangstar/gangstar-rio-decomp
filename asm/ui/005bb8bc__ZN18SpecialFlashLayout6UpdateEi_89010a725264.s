/* _ZN18SpecialFlashLayout6UpdateEi
 * SpecialFlashLayout::Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15683
 * Address: 0x005bb8bc  Size: 0x618
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:SpecialFlashLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15683
 * Status: analysis listing
 */

005bb8bc <_ZN18SpecialFlashLayout6UpdateEi>:
  5bb8bc:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5bb8c0:	e59f65c8 	ldr	r6, [pc, #1480]	; 5bbe90 <_ZN18SpecialFlashLayout6UpdateEi+0x5d4>
  5bb8c4:	e59f35c8 	ldr	r3, [pc, #1480]	; 5bbe94 <_ZN18SpecialFlashLayout6UpdateEi+0x5d8>
  5bb8c8:	e24ddf53 	sub	sp, sp, #332	; 0x14c
  5bb8cc:	e08f6006 	add	r6, pc, r6
  5bb8d0:	e59f25c0 	ldr	r2, [pc, #1472]	; 5bbe98 <_ZN18SpecialFlashLayout6UpdateEi+0x5dc>
  5bb8d4:	e58d100c 	str	r1, [sp, #12]
  5bb8d8:	e1a0b000 	mov	fp, r0
  5bb8dc:	e7963003 	ldr	r3, [r6, r3]
  5bb8e0:	e7961002 	ldr	r1, [r6, r2]
  5bb8e4:	e58d2008 	str	r2, [sp, #8]
  5bb8e8:	e5932000 	ldr	r2, [r3]
  5bb8ec:	e5911000 	ldr	r1, [r1]
  5bb8f0:	e2422001 	sub	r2, r2, #1	; 0x1
  5bb8f4:	e3520001 	cmp	r2, #1	; 0x1
  5bb8f8:	83a02000 	movhi	r2, #0	; 0x0
  5bb8fc:	e58d1144 	str	r1, [sp, #324]
  5bb900:	85832000 	strhi	r2, [r3]
  5bb904:	9a0000b6 	bls	5bbbe4 <_ZN18SpecialFlashLayout6UpdateEi+0x328>
  5bb908:	e59f358c 	ldr	r3, [pc, #1420]	; 5bbe9c <_ZN18SpecialFlashLayout6UpdateEi+0x5e0>
  5bb90c:	e7963003 	ldr	r3, [r6, r3]
  5bb910:	e5930000 	ldr	r0, [r3]
  5bb914:	ebf6e68f 	bl	375358 <_ZN3glf3App11GetInputMgrEv>
  5bb918:	e3a01000 	mov	r1, #0	; 0x0
  5bb91c:	eb0d30f2 	bl	907cec <_ZN3glf12InputManager11GetKeyboardEj>
  5bb920:	e59f3578 	ldr	r3, [pc, #1400]	; 5bbea0 <_ZN18SpecialFlashLayout6UpdateEi+0x5e4>
  5bb924:	e7964003 	ldr	r4, [r6, r3]
  5bb928:	e5d43000 	ldrb	r3, [r4]
  5bb92c:	e3530000 	cmp	r3, #0	; 0x0
  5bb930:	e58d0004 	str	r0, [sp, #4]
  5bb934:	1a000069 	bne	5bbae0 <_ZN18SpecialFlashLayout6UpdateEi+0x224>
  5bb938:	e59f4564 	ldr	r4, [pc, #1380]	; 5bbea4 <_ZN18SpecialFlashLayout6UpdateEi+0x5e8>
  5bb93c:	e08f4004 	add	r4, pc, r4
  5bb940:	e5945000 	ldr	r5, [r4]
  5bb944:	e2155001 	ands	r5, r5, #1	; 0x1
  5bb948:	0a000080 	beq	5bbb50 <_ZN18SpecialFlashLayout6UpdateEi+0x294>
  5bb94c:	e59f3554 	ldr	r3, [pc, #1364]	; 5bbea8 <_ZN18SpecialFlashLayout6UpdateEi+0x5ec>
  5bb950:	e28d5014 	add	r5, sp, #20	; 0x14
  5bb954:	e1a01005 	mov	r1, r5
  5bb958:	e3a02040 	mov	r2, #64	; 0x40
  5bb95c:	e3a07000 	mov	r7, #0	; 0x0
  5bb960:	e7963003 	ldr	r3, [r6, r3]
  5bb964:	e5934000 	ldr	r4, [r3]
  5bb968:	e1a00004 	mov	r0, r4
  5bb96c:	ebfdd535 	bl	530e48 <_ZNK15TouchScreenBase14getTouchIDListEPlj>
  5bb970:	e59f3534 	ldr	r3, [pc, #1332]	; 5bbeac <_ZN18SpecialFlashLayout6UpdateEi+0x5f0>
  5bb974:	e08f3003 	add	r3, pc, r3
  5bb978:	e5c3702c 	strb	r7, [r3, #44]
  5bb97c:	e5c37008 	strb	r7, [r3, #8]
  5bb980:	e5c37014 	strb	r7, [r3, #20]
  5bb984:	e5c37020 	strb	r7, [r3, #32]
  5bb988:	e2508000 	subs	r8, r0, #0	; 0x0
  5bb98c:	0a000019 	beq	5bb9f8 <_ZN18SpecialFlashLayout6UpdateEi+0x13c>
  5bb990:	e59fa518 	ldr	sl, [pc, #1304]	; 5bbeb0 <_ZN18SpecialFlashLayout6UpdateEi+0x5f4>
  5bb994:	e3a09001 	mov	r9, #1	; 0x1
  5bb998:	e08fa00a 	add	sl, pc, sl
  5bb99c:	ea000002 	b	5bb9ac <_ZN18SpecialFlashLayout6UpdateEi+0xf0>
  5bb9a0:	e2877001 	add	r7, r7, #1	; 0x1
  5bb9a4:	e1570008 	cmp	r7, r8
  5bb9a8:	0a000012 	beq	5bb9f8 <_ZN18SpecialFlashLayout6UpdateEi+0x13c>
  5bb9ac:	e3570003 	cmp	r7, #3	; 0x3
  5bb9b0:	8afffffa 	bhi	5bb9a0 <_ZN18SpecialFlashLayout6UpdateEi+0xe4>
  5bb9b4:	e7951107 	ldr	r1, [r5, r7, lsl #2]
  5bb9b8:	e1a00004 	mov	r0, r4
  5bb9bc:	e5943000 	ldr	r3, [r4]
  5bb9c0:	e2877001 	add	r7, r7, #1	; 0x1
  5bb9c4:	e1a0e00f 	mov	lr, pc
  5bb9c8:	e593f03c 	ldr	pc, [r3, #60]
  5bb9cc:	e5ca9008 	strb	r9, [sl, #8]
  5bb9d0:	e1570008 	cmp	r7, r8
  5bb9d4:	e1d020f2 	ldrsh	r2, [r0, #2]
  5bb9d8:	ee072a10 	fmsr	s14, r2
  5bb9dc:	e1d000f0 	ldrsh	r0, [r0]
  5bb9e0:	eeb87ac7 	fsitos	s14, s14
  5bb9e4:	ee070a90 	fmsr	s15, r0
  5bb9e8:	eef87ae7 	fsitos	s15, s15
  5bb9ec:	ed8a7a01 	fsts	s14, [sl, #4]
  5bb9f0:	edca7a00 	fsts	s15, [sl]
  5bb9f4:	1affffec 	bne	5bb9ac <_ZN18SpecialFlashLayout6UpdateEi+0xf0>
  5bb9f8:	e59b3004 	ldr	r3, [fp, #4]
  5bb9fc:	e3a02000 	mov	r2, #0	; 0x0
  5bba00:	e59f44ac 	ldr	r4, [pc, #1196]	; 5bbeb4 <_ZN18SpecialFlashLayout6UpdateEi+0x5f8>
  5bba04:	e1a00003 	mov	r0, r3
  5bba08:	e08f4004 	add	r4, pc, r4
  5bba0c:	e5933000 	ldr	r3, [r3]
  5bba10:	e1a01004 	mov	r1, r4
  5bba14:	e1a0e00f 	mov	lr, pc
  5bba18:	e593f014 	ldr	pc, [r3, #20]
  5bba1c:	e59b3004 	ldr	r3, [fp, #4]
  5bba20:	e284100c 	add	r1, r4, #12	; 0xc
  5bba24:	e3a02001 	mov	r2, #1	; 0x1
  5bba28:	e1a00003 	mov	r0, r3
  5bba2c:	e5933000 	ldr	r3, [r3]
  5bba30:	e1a0e00f 	mov	lr, pc
  5bba34:	e593f014 	ldr	pc, [r3, #20]
  5bba38:	e59b3004 	ldr	r3, [fp, #4]
  5bba3c:	e2841018 	add	r1, r4, #24	; 0x18
  5bba40:	e3a02002 	mov	r2, #2	; 0x2
  5bba44:	e1a00003 	mov	r0, r3
  5bba48:	e5933000 	ldr	r3, [r3]
  5bba4c:	e1a0e00f 	mov	lr, pc
  5bba50:	e593f014 	ldr	pc, [r3, #20]
  5bba54:	e59b3004 	ldr	r3, [fp, #4]
  5bba58:	e2841024 	add	r1, r4, #36	; 0x24
  5bba5c:	e3a02003 	mov	r2, #3	; 0x3
  5bba60:	e1a00003 	mov	r0, r3
  5bba64:	e5933000 	ldr	r3, [r3]
  5bba68:	e1a0e00f 	mov	lr, pc
  5bba6c:	e593f014 	ldr	pc, [r3, #20]
  5bba70:	e59d3004 	ldr	r3, [sp, #4]
  5bba74:	e283004a 	add	r0, r3, #74	; 0x4a
  5bba78:	eb0d2697 	bl	9054dc <_ZNK3glf12SimpleButton6IsDownEv>
  5bba7c:	e3500000 	cmp	r0, #0	; 0x0
  5bba80:	0a000007 	beq	5bbaa4 <_ZN18SpecialFlashLayout6UpdateEi+0x1e8>
  5bba84:	e59b0004 	ldr	r0, [fp, #4]
  5bba88:	e28d1f45 	add	r1, sp, #276	; 0x114
  5bba8c:	e3a03001 	mov	r3, #1	; 0x1
  5bba90:	e58d311c 	str	r3, [sp, #284]
  5bba94:	e58d3118 	str	r3, [sp, #280]
  5bba98:	e3a03003 	mov	r3, #3	; 0x3
  5bba9c:	e58d3114 	str	r3, [sp, #276]
  5bbaa0:	eb117f74 	bl	a1b878 <_ZN7gameswf7FlashFX12sendKeyStateERKNS0_8KeyStateE>
  5bbaa4:	e59b3004 	ldr	r3, [fp, #4]
  5bbaa8:	e3a02000 	mov	r2, #0	; 0x0
  5bbaac:	e59d100c 	ldr	r1, [sp, #12]
  5bbab0:	e1a00003 	mov	r0, r3
  5bbab4:	e5933000 	ldr	r3, [r3]
  5bbab8:	e1a0e00f 	mov	lr, pc
  5bbabc:	e593f010 	ldr	pc, [r3, #16]
  5bbac0:	e59d2008 	ldr	r2, [sp, #8]
  5bbac4:	e7963002 	ldr	r3, [r6, r2]
  5bbac8:	e59d2144 	ldr	r2, [sp, #324]
  5bbacc:	e5933000 	ldr	r3, [r3]
  5bbad0:	e1520003 	cmp	r2, r3
  5bbad4:	1a000092 	bne	5bbd24 <_ZN18SpecialFlashLayout6UpdateEi+0x468>
  5bbad8:	e28ddf53 	add	sp, sp, #332	; 0x14c
  5bbadc:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5bbae0:	ebf6e615 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  5bbae4:	e59f33cc 	ldr	r3, [pc, #972]	; 5bbeb8 <_ZN18SpecialFlashLayout6UpdateEi+0x5fc>
  5bbae8:	e7963003 	ldr	r3, [r6, r3]
  5bbaec:	e5d33000 	ldrb	r3, [r3]
  5bbaf0:	e3530000 	cmp	r3, #0	; 0x0
  5bbaf4:	0affff8f 	beq	5bb938 <_ZN18SpecialFlashLayout6UpdateEi+0x7c>
  5bbaf8:	e59f33bc 	ldr	r3, [pc, #956]	; 5bbebc <_ZN18SpecialFlashLayout6UpdateEi+0x600>
  5bbafc:	e7963003 	ldr	r3, [r6, r3]
  5bbb00:	e5d33000 	ldrb	r3, [r3]
  5bbb04:	e3530000 	cmp	r3, #0	; 0x0
  5bbb08:	0affff8a 	beq	5bb938 <_ZN18SpecialFlashLayout6UpdateEi+0x7c>
  5bbb0c:	e59d3004 	ldr	r3, [sp, #4]
  5bbb10:	e28300dc 	add	r0, r3, #220	; 0xdc
  5bbb14:	e3a03000 	mov	r3, #0	; 0x0
  5bbb18:	e5c43000 	strb	r3, [r4]
  5bbb1c:	eb0d268e 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5bbb20:	e3500000 	cmp	r0, #0	; 0x0
  5bbb24:	0a00003d 	beq	5bbc20 <_ZN18SpecialFlashLayout6UpdateEi+0x364>
  5bbb28:	e59f3390 	ldr	r3, [pc, #912]	; 5bbec0 <_ZN18SpecialFlashLayout6UpdateEi+0x604>
  5bbb2c:	e7963003 	ldr	r3, [r6, r3]
  5bbb30:	e5d33000 	ldrb	r3, [r3]
  5bbb34:	e3530000 	cmp	r3, #0	; 0x0
  5bbb38:	0a000024 	beq	5bbbd0 <_ZN18SpecialFlashLayout6UpdateEi+0x314>
  5bbb3c:	e59f3380 	ldr	r3, [pc, #896]	; 5bbec4 <_ZN18SpecialFlashLayout6UpdateEi+0x608>
  5bbb40:	e3a02056 	mov	r2, #86	; 0x56
  5bbb44:	e7963003 	ldr	r3, [r6, r3]
  5bbb48:	e5832000 	str	r2, [r3]
  5bbb4c:	eaffff79 	b	5bb938 <_ZN18SpecialFlashLayout6UpdateEi+0x7c>
  5bbb50:	e1a00004 	mov	r0, r4
  5bbb54:	ebf6d4d7 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  5bbb58:	e3500000 	cmp	r0, #0	; 0x0
  5bbb5c:	0affff7a 	beq	5bb94c <_ZN18SpecialFlashLayout6UpdateEi+0x90>
  5bbb60:	e59f3360 	ldr	r3, [pc, #864]	; 5bbec8 <_ZN18SpecialFlashLayout6UpdateEi+0x60c>
  5bbb64:	eddf7ac8 	flds	s15, [pc, #800]
  5bbb68:	e1a00004 	mov	r0, r4
  5bbb6c:	e08f3003 	add	r3, pc, r3
  5bbb70:	edc37a0a 	fsts	s15, [r3, #40]
  5bbb74:	edc37a00 	fsts	s15, [r3]
  5bbb78:	edc37a01 	fsts	s15, [r3, #4]
  5bbb7c:	e5c3502c 	strb	r5, [r3, #44]
  5bbb80:	edc37a03 	fsts	s15, [r3, #12]
  5bbb84:	e5c35008 	strb	r5, [r3, #8]
  5bbb88:	edc37a04 	fsts	s15, [r3, #16]
  5bbb8c:	e5c35014 	strb	r5, [r3, #20]
  5bbb90:	edc37a06 	fsts	s15, [r3, #24]
  5bbb94:	edc37a07 	fsts	s15, [r3, #28]
  5bbb98:	e5c35020 	strb	r5, [r3, #32]
  5bbb9c:	edc37a09 	fsts	s15, [r3, #36]
  5bbba0:	ebf6d572 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  5bbba4:	eaffff68 	b	5bb94c <_ZN18SpecialFlashLayout6UpdateEi+0x90>
  5bbba8:	e59d3004 	ldr	r3, [sp, #4]
  5bbbac:	e28300f6 	add	r0, r3, #246	; 0xf6
  5bbbb0:	eb0d2669 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5bbbb4:	e3500000 	cmp	r0, #0	; 0x0
  5bbbb8:	0affff5e 	beq	5bb938 <_ZN18SpecialFlashLayout6UpdateEi+0x7c>
  5bbbbc:	e59f32fc 	ldr	r3, [pc, #764]	; 5bbec0 <_ZN18SpecialFlashLayout6UpdateEi+0x604>
  5bbbc0:	e7963003 	ldr	r3, [r6, r3]
  5bbbc4:	e5d33000 	ldrb	r3, [r3]
  5bbbc8:	e3530000 	cmp	r3, #0	; 0x0
  5bbbcc:	0affffda 	beq	5bbb3c <_ZN18SpecialFlashLayout6UpdateEi+0x280>
  5bbbd0:	e59f32ec 	ldr	r3, [pc, #748]	; 5bbec4 <_ZN18SpecialFlashLayout6UpdateEi+0x608>
  5bbbd4:	e3a02049 	mov	r2, #73	; 0x49
  5bbbd8:	e7963003 	ldr	r3, [r6, r3]
  5bbbdc:	e5832000 	str	r2, [r3]
  5bbbe0:	eaffff54 	b	5bb938 <_ZN18SpecialFlashLayout6UpdateEi+0x7c>
  5bbbe4:	e59f02e0 	ldr	r0, [pc, #736]	; 5bbecc <_ZN18SpecialFlashLayout6UpdateEi+0x610>
  5bbbe8:	e28d4e12 	add	r4, sp, #288	; 0x120
  5bbbec:	e5832000 	str	r2, [r3]
  5bbbf0:	e08f0000 	add	r0, pc, r0
  5bbbf4:	eb0d24c3 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5bbbf8:	e59b5004 	ldr	r5, [fp, #4]
  5bbbfc:	e1a00004 	mov	r0, r4
  5bbc00:	e3a01000 	mov	r1, #0	; 0x0
  5bbc04:	eb0f774f 	bl	999948 <_ZN7gameswf15CharacterHandleC1EPNS_9CharacterE>
  5bbc08:	e1a00005 	mov	r0, r5
  5bbc0c:	e1a01004 	mov	r1, r4
  5bbc10:	eb118af0 	bl	a1e7d8 <_ZN7gameswf8RenderFX13preloadGlyphsENS_15CharacterHandleE>
  5bbc14:	e1a00004 	mov	r0, r4
  5bbc18:	eb0f7772 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5bbc1c:	eaffff39 	b	5bb908 <_ZN18SpecialFlashLayout6UpdateEi+0x4c>
  5bbc20:	e59d3004 	ldr	r3, [sp, #4]
  5bbc24:	e283508a 	add	r5, r3, #138	; 0x8a
  5bbc28:	e1a00005 	mov	r0, r5
  5bbc2c:	eb0d264a 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5bbc30:	e3500000 	cmp	r0, #0	; 0x0
  5bbc34:	0a000004 	beq	5bbc4c <_ZN18SpecialFlashLayout6UpdateEi+0x390>
  5bbc38:	e59f3290 	ldr	r3, [pc, #656]	; 5bbed0 <_ZN18SpecialFlashLayout6UpdateEi+0x614>
  5bbc3c:	e7963003 	ldr	r3, [r6, r3]
  5bbc40:	e5d33000 	ldrb	r3, [r3]
  5bbc44:	e3530000 	cmp	r3, #0	; 0x0
  5bbc48:	0a00000f 	beq	5bbc8c <_ZN18SpecialFlashLayout6UpdateEi+0x3d0>
  5bbc4c:	e59d2004 	ldr	r2, [sp, #4]
  5bbc50:	e282406a 	add	r4, r2, #106	; 0x6a
  5bbc54:	e1a00004 	mov	r0, r4
  5bbc58:	eb0d263f 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5bbc5c:	e3500000 	cmp	r0, #0	; 0x0
  5bbc60:	0a00000e 	beq	5bbca0 <_ZN18SpecialFlashLayout6UpdateEi+0x3e4>
  5bbc64:	e59f3254 	ldr	r3, [pc, #596]	; 5bbec0 <_ZN18SpecialFlashLayout6UpdateEi+0x604>
  5bbc68:	e7963003 	ldr	r3, [r6, r3]
  5bbc6c:	e5d33000 	ldrb	r3, [r3]
  5bbc70:	e3530000 	cmp	r3, #0	; 0x0
  5bbc74:	1affffb0 	bne	5bbb3c <_ZN18SpecialFlashLayout6UpdateEi+0x280>
  5bbc78:	e59f3244 	ldr	r3, [pc, #580]	; 5bbec4 <_ZN18SpecialFlashLayout6UpdateEi+0x608>
  5bbc7c:	e3a02020 	mov	r2, #32	; 0x20
  5bbc80:	e7963003 	ldr	r3, [r6, r3]
  5bbc84:	e5832000 	str	r2, [r3]
  5bbc88:	eaffff2a 	b	5bb938 <_ZN18SpecialFlashLayout6UpdateEi+0x7c>
  5bbc8c:	ebf753e3 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  5bbc90:	ebfe6b1d 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  5bbc94:	e3500000 	cmp	r0, #0	; 0x0
  5bbc98:	1affffeb 	bne	5bbc4c <_ZN18SpecialFlashLayout6UpdateEi+0x390>
  5bbc9c:	eaffffa1 	b	5bbb28 <_ZN18SpecialFlashLayout6UpdateEi+0x26c>
  5bbca0:	e1a00005 	mov	r0, r5
  5bbca4:	eb0d262c 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5bbca8:	e3500000 	cmp	r0, #0	; 0x0
  5bbcac:	0a000008 	beq	5bbcd4 <_ZN18SpecialFlashLayout6UpdateEi+0x418>
  5bbcb0:	e59f3218 	ldr	r3, [pc, #536]	; 5bbed0 <_ZN18SpecialFlashLayout6UpdateEi+0x614>
  5bbcb4:	e7963003 	ldr	r3, [r6, r3]
  5bbcb8:	e5d33000 	ldrb	r3, [r3]
  5bbcbc:	e3530000 	cmp	r3, #0	; 0x0
  5bbcc0:	1affffe7 	bne	5bbc64 <_ZN18SpecialFlashLayout6UpdateEi+0x3a8>
  5bbcc4:	ebf753d5 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  5bbcc8:	ebfe6b0f 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  5bbccc:	e3500000 	cmp	r0, #0	; 0x0
  5bbcd0:	1affffe3 	bne	5bbc64 <_ZN18SpecialFlashLayout6UpdateEi+0x3a8>
  5bbcd4:	e59d3004 	ldr	r3, [sp, #4]
  5bbcd8:	e2830092 	add	r0, r3, #146	; 0x92
  5bbcdc:	eb0d261e 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5bbce0:	e3500000 	cmp	r0, #0	; 0x0
  5bbce4:	0a000004 	beq	5bbcfc <_ZN18SpecialFlashLayout6UpdateEi+0x440>
  5bbce8:	e59f31d4 	ldr	r3, [pc, #468]	; 5bbec4 <_ZN18SpecialFlashLayout6UpdateEi+0x608>
  5bbcec:	e3a02024 	mov	r2, #36	; 0x24
  5bbcf0:	e7963003 	ldr	r3, [r6, r3]
  5bbcf4:	e5832000 	str	r2, [r3]
  5bbcf8:	eaffff0e 	b	5bb938 <_ZN18SpecialFlashLayout6UpdateEi+0x7c>
  5bbcfc:	e59d2004 	ldr	r2, [sp, #4]
  5bbd00:	e2820096 	add	r0, r2, #150	; 0x96
  5bbd04:	eb0d2614 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5bbd08:	e3500000 	cmp	r0, #0	; 0x0
  5bbd0c:	0a000005 	beq	5bbd28 <_ZN18SpecialFlashLayout6UpdateEi+0x46c>
  5bbd10:	e59f31ac 	ldr	r3, [pc, #428]	; 5bbec4 <_ZN18SpecialFlashLayout6UpdateEi+0x608>
  5bbd14:	e3a02026 	mov	r2, #38	; 0x26
  5bbd18:	e7963003 	ldr	r3, [r6, r3]
  5bbd1c:	e5832000 	str	r2, [r3]
  5bbd20:	eaffff04 	b	5bb938 <_ZN18SpecialFlashLayout6UpdateEi+0x7c>
  5bbd24:	ebf6d340 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5bbd28:	e59d3004 	ldr	r3, [sp, #4]
  5bbd2c:	e2830098 	add	r0, r3, #152	; 0x98
  5bbd30:	eb0d2609 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5bbd34:	e3500000 	cmp	r0, #0	; 0x0
  5bbd38:	0a000004 	beq	5bbd50 <_ZN18SpecialFlashLayout6UpdateEi+0x494>
  5bbd3c:	e59f3180 	ldr	r3, [pc, #384]	; 5bbec4 <_ZN18SpecialFlashLayout6UpdateEi+0x608>
  5bbd40:	e3a02027 	mov	r2, #39	; 0x27
  5bbd44:	e7963003 	ldr	r3, [r6, r3]
  5bbd48:	e5832000 	str	r2, [r3]
  5bbd4c:	eafffef9 	b	5bb938 <_ZN18SpecialFlashLayout6UpdateEi+0x7c>
  5bbd50:	e59d2004 	ldr	r2, [sp, #4]
  5bbd54:	e2820094 	add	r0, r2, #148	; 0x94
  5bbd58:	eb0d25ff 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5bbd5c:	e3500000 	cmp	r0, #0	; 0x0
  5bbd60:	0a000004 	beq	5bbd78 <_ZN18SpecialFlashLayout6UpdateEi+0x4bc>
  5bbd64:	e59f3158 	ldr	r3, [pc, #344]	; 5bbec4 <_ZN18SpecialFlashLayout6UpdateEi+0x608>
  5bbd68:	e3a02025 	mov	r2, #37	; 0x25
  5bbd6c:	e7963003 	ldr	r3, [r6, r3]
  5bbd70:	e5832000 	str	r2, [r3]
  5bbd74:	eafffeef 	b	5bb938 <_ZN18SpecialFlashLayout6UpdateEi+0x7c>
  5bbd78:	e59d3004 	ldr	r3, [sp, #4]
  5bbd7c:	e2830068 	add	r0, r3, #104	; 0x68
  5bbd80:	eb0d25f5 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5bbd84:	e3500000 	cmp	r0, #0	; 0x0
  5bbd88:	0a000004 	beq	5bbda0 <_ZN18SpecialFlashLayout6UpdateEi+0x4e4>
  5bbd8c:	e59f3130 	ldr	r3, [pc, #304]	; 5bbec4 <_ZN18SpecialFlashLayout6UpdateEi+0x608>
  5bbd90:	e3a0200f 	mov	r2, #15	; 0xf
  5bbd94:	e7963003 	ldr	r3, [r6, r3]
  5bbd98:	e5832000 	str	r2, [r3]
  5bbd9c:	eafffee5 	b	5bb938 <_ZN18SpecialFlashLayout6UpdateEi+0x7c>
  5bbda0:	e59d2004 	ldr	r2, [sp, #4]
  5bbda4:	e2820066 	add	r0, r2, #102	; 0x66
  5bbda8:	eb0d25eb 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5bbdac:	e3500000 	cmp	r0, #0	; 0x0
  5bbdb0:	0a000004 	beq	5bbdc8 <_ZN18SpecialFlashLayout6UpdateEi+0x50c>
  5bbdb4:	e59f3108 	ldr	r3, [pc, #264]	; 5bbec4 <_ZN18SpecialFlashLayout6UpdateEi+0x608>
  5bbdb8:	e3a0200e 	mov	r2, #14	; 0xe
  5bbdbc:	e7963003 	ldr	r3, [r6, r3]
  5bbdc0:	e5832000 	str	r2, [r3]
  5bbdc4:	eafffedb 	b	5bb938 <_ZN18SpecialFlashLayout6UpdateEi+0x7c>
  5bbdc8:	e1a00004 	mov	r0, r4
  5bbdcc:	eb0d25e2 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5bbdd0:	e3500000 	cmp	r0, #0	; 0x0
  5bbdd4:	0a000004 	beq	5bbdec <_ZN18SpecialFlashLayout6UpdateEi+0x530>
  5bbdd8:	e59f30e4 	ldr	r3, [pc, #228]	; 5bbec4 <_ZN18SpecialFlashLayout6UpdateEi+0x608>
  5bbddc:	e3a02010 	mov	r2, #16	; 0x10
  5bbde0:	e7963003 	ldr	r3, [r6, r3]
  5bbde4:	e5832000 	str	r2, [r3]
  5bbde8:	eafffed2 	b	5bb938 <_ZN18SpecialFlashLayout6UpdateEi+0x7c>
  5bbdec:	e59d3004 	ldr	r3, [sp, #4]
  5bbdf0:	e283008c 	add	r0, r3, #140	; 0x8c
  5bbdf4:	eb0d25d8 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5bbdf8:	e3500000 	cmp	r0, #0	; 0x0
  5bbdfc:	0a000004 	beq	5bbe14 <_ZN18SpecialFlashLayout6UpdateEi+0x558>
  5bbe00:	e59f30bc 	ldr	r3, [pc, #188]	; 5bbec4 <_ZN18SpecialFlashLayout6UpdateEi+0x608>
  5bbe04:	e3a02021 	mov	r2, #33	; 0x21
  5bbe08:	e7963003 	ldr	r3, [r6, r3]
  5bbe0c:	e5832000 	str	r2, [r3]
  5bbe10:	eafffec8 	b	5bb938 <_ZN18SpecialFlashLayout6UpdateEi+0x7c>
  5bbe14:	e59d2004 	ldr	r2, [sp, #4]
  5bbe18:	e2820062 	add	r0, r2, #98	; 0x62
  5bbe1c:	eb0d25ce 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5bbe20:	e3500000 	cmp	r0, #0	; 0x0
  5bbe24:	0a000004 	beq	5bbe3c <_ZN18SpecialFlashLayout6UpdateEi+0x580>
  5bbe28:	e59f3094 	ldr	r3, [pc, #148]	; 5bbec4 <_ZN18SpecialFlashLayout6UpdateEi+0x608>
  5bbe2c:	e3a0200c 	mov	r2, #12	; 0xc
  5bbe30:	e7963003 	ldr	r3, [r6, r3]
  5bbe34:	e5832000 	str	r2, [r3]
  5bbe38:	eafffebe 	b	5bb938 <_ZN18SpecialFlashLayout6UpdateEi+0x7c>
  5bbe3c:	e59d3004 	ldr	r3, [sp, #4]
  5bbe40:	e28300ea 	add	r0, r3, #234	; 0xea
  5bbe44:	eb0d25c4 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5bbe48:	e3500000 	cmp	r0, #0	; 0x0
  5bbe4c:	0a000004 	beq	5bbe64 <_ZN18SpecialFlashLayout6UpdateEi+0x5a8>
  5bbe50:	e59f306c 	ldr	r3, [pc, #108]	; 5bbec4 <_ZN18SpecialFlashLayout6UpdateEi+0x608>
  5bbe54:	e3a02050 	mov	r2, #80	; 0x50
  5bbe58:	e7963003 	ldr	r3, [r6, r3]
  5bbe5c:	e5832000 	str	r2, [r3]
  5bbe60:	eafffeb4 	b	5bb938 <_ZN18SpecialFlashLayout6UpdateEi+0x7c>
  5bbe64:	e59d2004 	ldr	r2, [sp, #4]
  5bbe68:	e28200ee 	add	r0, r2, #238	; 0xee
  5bbe6c:	eb0d25ba 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5bbe70:	e3500000 	cmp	r0, #0	; 0x0
  5bbe74:	0affff4b 	beq	5bbba8 <_ZN18SpecialFlashLayout6UpdateEi+0x2ec>
  5bbe78:	e59f3044 	ldr	r3, [pc, #68]	; 5bbec4 <_ZN18SpecialFlashLayout6UpdateEi+0x608>
  5bbe7c:	e3a02052 	mov	r2, #82	; 0x52
  5bbe80:	e7963003 	ldr	r3, [r6, r3]
  5bbe84:	e5832000 	str	r2, [r3]
  5bbe88:	eafffeaa 	b	5bb938 <_ZN18SpecialFlashLayout6UpdateEi+0x7c>
  5bbe8c:	00000000 	.word	0x00000000
  5bbe90:	008c9bd8 	.word	0x008c9bd8
  5bbe94:	00003304 	.word	0x00003304
  5bbe98:	00004038 	.word	0x00004038
  5bbe9c:	000047e0 	.word	0x000047e0
  5bbea0:	00001bd4 	.word	0x00001bd4
  5bbea4:	00a74de8 	.word	0x00a74de8
  5bbea8:	00000654 	.word	0x00000654
  5bbeac:	00a74dd0 	.word	0x00a74dd0
  5bbeb0:	00a74dac 	.word	0x00a74dac
  5bbeb4:	00a74d3c 	.word	0x00a74d3c
  5bbeb8:	000009c0 	.word	0x000009c0
  5bbebc:	00003c28 	.word	0x00003c28
  5bbec0:	00001128 	.word	0x00001128
  5bbec4:	000025fc 	.word	0x000025fc
  5bbec8:	00a74bd8 	.word	0x00a74bd8
  5bbecc:	00795cc4 	.word	0x00795cc4
  5bbed0:	00001b88 	.word	0x00001b88
