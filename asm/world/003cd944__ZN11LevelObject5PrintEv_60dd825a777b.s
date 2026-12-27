/* _ZN11LevelObject5PrintEv
 * LevelObject::Print()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31951
 * Address: 0x003cd944  Size: 0x264
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 31951
 * Status: analysis listing
 */

003cd944 <_ZN11LevelObject5PrintEv>:
  3cd944:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3cd948:	e59f5220 	ldr	r5, [pc, #544]	; 3cdb70 <_ZN11LevelObject5PrintEv+0x22c>
  3cd94c:	e59fb220 	ldr	fp, [pc, #544]	; 3cdb74 <_ZN11LevelObject5PrintEv+0x230>
  3cd950:	e24dde93 	sub	sp, sp, #2352	; 0x930
  3cd954:	e08f5005 	add	r5, pc, r5
  3cd958:	e5906030 	ldr	r6, [r0, #48]
  3cd95c:	e24dd004 	sub	sp, sp, #4	; 0x4
  3cd960:	e1a04000 	mov	r4, r0
  3cd964:	e795300b 	ldr	r3, [r5, fp]
  3cd968:	e3560000 	cmp	r6, #0	; 0x0
  3cd96c:	e5933000 	ldr	r3, [r3]
  3cd970:	e58d392c 	str	r3, [sp, #2348]
  3cd974:	0a000079 	beq	3cdb60 <_ZN11LevelObject5PrintEv+0x21c>
  3cd978:	e59f31f8 	ldr	r3, [pc, #504]	; 3cdb78 <_ZN11LevelObject5PrintEv+0x234>
  3cd97c:	e1a01004 	mov	r1, r4
  3cd980:	e7957003 	ldr	r7, [r5, r3]
  3cd984:	e1a00007 	mov	r0, r7
  3cd988:	eb084461 	bl	5deb14 <_ZNK17GameObjectManager8HasAliasEPK11LevelObject>
  3cd98c:	e3500000 	cmp	r0, #0	; 0x0
  3cd990:	1a000066 	bne	3cdb30 <_ZN11LevelObject5PrintEv+0x1ec>
  3cd994:	e59f31e0 	ldr	r3, [pc, #480]	; 3cdb7c <_ZN11LevelObject5PrintEv+0x238>
  3cd998:	e08f3003 	add	r3, pc, r3
  3cd99c:	e58d3014 	str	r3, [sp, #20]
  3cd9a0:	e5943024 	ldr	r3, [r4, #36]
  3cd9a4:	e3530000 	cmp	r3, #0	; 0x0
  3cd9a8:	0a000067 	beq	3cdb4c <_ZN11LevelObject5PrintEv+0x208>
  3cd9ac:	e28d0020 	add	r0, sp, #32	; 0x20
  3cd9b0:	e1a01004 	mov	r1, r4
  3cd9b4:	e2400004 	sub	r0, r0, #4	; 0x4
  3cd9b8:	e5943000 	ldr	r3, [r4]
  3cd9bc:	e1a0e00f 	mov	lr, pc
  3cd9c0:	e593f06c 	ldr	pc, [r3, #108]
  3cd9c4:	ed9d6a08 	flds	s12, [sp, #32]
  3cd9c8:	eeb76ac6 	fcvtds	d6, s12
  3cd9cc:	ed9d7a09 	flds	s14, [sp, #36]
  3cd9d0:	e28d8e82 	add	r8, sp, #2080	; 0x820
  3cd9d4:	e59f11a4 	ldr	r1, [pc, #420]	; 3cdb80 <_ZN11LevelObject5PrintEv+0x23c>
  3cd9d8:	e288800c 	add	r8, r8, #12	; 0xc
  3cd9dc:	e1a00008 	mov	r0, r8
  3cd9e0:	e08f1001 	add	r1, pc, r1
  3cd9e4:	ed8d6b00 	vstr	d6, [sp]
  3cd9e8:	eddd6a07 	flds	s13, [sp, #28]
  3cd9ec:	eeb75ae6 	fcvtds	d5, s13
  3cd9f0:	eeb77ac7 	fcvtds	d7, s14
  3cd9f4:	ec532b15 	vmov	r2, r3, d5
  3cd9f8:	ed8d7b02 	vstr	d7, [sp, #8]
  3cd9fc:	ebfe8e02 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  3cda00:	e1a00004 	mov	r0, r4
  3cda04:	ebfff9fa 	bl	3cc1f4 <_ZNK11LevelObject9isEnabledEv>
  3cda08:	e3500000 	cmp	r0, #0	; 0x0
  3cda0c:	1a000037 	bne	3cdaf0 <_ZN11LevelObject5PrintEv+0x1ac>
  3cda10:	e5943008 	ldr	r3, [r4, #8]
  3cda14:	e59fa168 	ldr	sl, [pc, #360]	; 3cdb84 <_ZN11LevelObject5PrintEv+0x240>
  3cda18:	e3130b02 	tst	r3, #2048	; 0x800
  3cda1c:	e08fa00a 	add	sl, pc, sl
  3cda20:	1a000037 	bne	3cdb04 <_ZN11LevelObject5PrintEv+0x1c0>
  3cda24:	e59f315c 	ldr	r3, [pc, #348]	; 3cdb88 <_ZN11LevelObject5PrintEv+0x244>
  3cda28:	e1a00004 	mov	r0, r4
  3cda2c:	e08f3003 	add	r3, pc, r3
  3cda30:	e58d3010 	str	r3, [sp, #16]
  3cda34:	ebfff9ee 	bl	3cc1f4 <_ZNK11LevelObject9isEnabledEv>
  3cda38:	e59d3010 	ldr	r3, [sp, #16]
  3cda3c:	e3500000 	cmp	r0, #0	; 0x0
  3cda40:	1a000037 	bne	3cdb24 <_ZN11LevelObject5PrintEv+0x1e0>
  3cda44:	e59fc140 	ldr	ip, [pc, #320]	; 3cdb8c <_ZN11LevelObject5PrintEv+0x248>
  3cda48:	e08fc00c 	add	ip, pc, ip
  3cda4c:	e28d7030 	add	r7, sp, #48	; 0x30
  3cda50:	e59f1138 	ldr	r1, [pc, #312]	; 3cdb90 <_ZN11LevelObject5PrintEv+0x24c>
  3cda54:	e2479008 	sub	r9, r7, #8	; 0x8
  3cda58:	e1a0200a 	mov	r2, sl
  3cda5c:	e08f1001 	add	r1, pc, r1
  3cda60:	e1a00009 	mov	r0, r9
  3cda64:	e58dc000 	str	ip, [sp]
  3cda68:	ebfe8de7 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  3cda6c:	e594304c 	ldr	r3, [r4, #76]
  3cda70:	e28dae43 	add	sl, sp, #1072	; 0x430
  3cda74:	e24aa004 	sub	sl, sl, #4	; 0x4
  3cda78:	e1a00004 	mov	r0, r4
  3cda7c:	e1a0200a 	mov	r2, sl
  3cda80:	e2477004 	sub	r7, r7, #4	; 0x4
  3cda84:	e5931010 	ldr	r1, [r3, #16]
  3cda88:	eb000046 	bl	3cdba8 <_ZN11LevelObject13GetStringTypeEiPc>
  3cda8c:	e5943000 	ldr	r3, [r4]
  3cda90:	e1a00004 	mov	r0, r4
  3cda94:	e1a0e00f 	mov	lr, pc
  3cda98:	e593f04c 	ldr	pc, [r3, #76]
  3cda9c:	e1a02007 	mov	r2, r7
  3cdaa0:	e1a01000 	mov	r1, r0
  3cdaa4:	e1a00004 	mov	r0, r4
  3cdaa8:	eb00003e 	bl	3cdba8 <_ZN11LevelObject13GetStringTypeEiPc>
  3cdaac:	e59f00e0 	ldr	r0, [pc, #224]	; 3cdb94 <_ZN11LevelObject5PrintEv+0x250>
  3cdab0:	e5943050 	ldr	r3, [r4, #80]
  3cdab4:	e1a01006 	mov	r1, r6
  3cdab8:	e59d2014 	ldr	r2, [sp, #20]
  3cdabc:	e08f0000 	add	r0, pc, r0
  3cdac0:	e58da000 	str	sl, [sp]
  3cdac4:	e98d0280 	stmib	sp, {r7, r9}
  3cdac8:	e58d800c 	str	r8, [sp, #12]
  3cdacc:	eb14dd0d 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  3cdad0:	e795300b 	ldr	r3, [r5, fp]
  3cdad4:	e59d292c 	ldr	r2, [sp, #2348]
  3cdad8:	e5933000 	ldr	r3, [r3]
  3cdadc:	e1520003 	cmp	r2, r3
  3cdae0:	1a000021 	bne	3cdb6c <_ZN11LevelObject5PrintEv+0x228>
  3cdae4:	e28ddf4d 	add	sp, sp, #308	; 0x134
  3cdae8:	e28ddb02 	add	sp, sp, #2048	; 0x800
  3cdaec:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3cdaf0:	e5943008 	ldr	r3, [r4, #8]
  3cdaf4:	e59fa09c 	ldr	sl, [pc, #156]	; 3cdb98 <_ZN11LevelObject5PrintEv+0x254>
  3cdaf8:	e3130b02 	tst	r3, #2048	; 0x800
  3cdafc:	e08fa00a 	add	sl, pc, sl
  3cdb00:	0affffc7 	beq	3cda24 <_ZN11LevelObject5PrintEv+0xe0>
  3cdb04:	e59f3090 	ldr	r3, [pc, #144]	; 3cdb9c <_ZN11LevelObject5PrintEv+0x258>
  3cdb08:	e1a00004 	mov	r0, r4
  3cdb0c:	e08f3003 	add	r3, pc, r3
  3cdb10:	e58d3010 	str	r3, [sp, #16]
  3cdb14:	ebfff9b6 	bl	3cc1f4 <_ZNK11LevelObject9isEnabledEv>
  3cdb18:	e59d3010 	ldr	r3, [sp, #16]
  3cdb1c:	e3500000 	cmp	r0, #0	; 0x0
  3cdb20:	0affffc7 	beq	3cda44 <_ZN11LevelObject5PrintEv+0x100>
  3cdb24:	e59fc074 	ldr	ip, [pc, #116]	; 3cdba0 <_ZN11LevelObject5PrintEv+0x25c>
  3cdb28:	e08fc00c 	add	ip, pc, ip
  3cdb2c:	eaffffc6 	b	3cda4c <_ZN11LevelObject5PrintEv+0x108>
  3cdb30:	e1a00007 	mov	r0, r7
  3cdb34:	e1a01004 	mov	r1, r4
  3cdb38:	eb084421 	bl	5debc4 <_ZNK17GameObjectManager8GetAliasEPK11LevelObject>
  3cdb3c:	e58d0014 	str	r0, [sp, #20]
  3cdb40:	e5943024 	ldr	r3, [r4, #36]
  3cdb44:	e3530000 	cmp	r3, #0	; 0x0
  3cdb48:	1affff97 	bne	3cd9ac <_ZN11LevelObject5PrintEv+0x68>
  3cdb4c:	e28d8e93 	add	r8, sp, #2352	; 0x930
  3cdb50:	e3023f4e 	movw	r3, #12110	; 0x2f4e
  3cdb54:	e3403041 	movt	r3, #65	; 0x41
  3cdb58:	e5283104 	str	r3, [r8, #-260]!
  3cdb5c:	eaffffa7 	b	3cda00 <_ZN11LevelObject5PrintEv+0xbc>
  3cdb60:	e59f603c 	ldr	r6, [pc, #60]	; 3cdba4 <_ZN11LevelObject5PrintEv+0x260>
  3cdb64:	e08f6006 	add	r6, pc, r6
  3cdb68:	eaffff82 	b	3cd978 <_ZN11LevelObject5PrintEv+0x34>
  3cdb6c:	ebfe8bae 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  3cdb70:	00ab7b50 	.word	0x00ab7b50
  3cdb74:	00004038 	.word	0x00004038
  3cdb78:	00003600 	.word	0x00003600
  3cdb7c:	009a6b4c 	.word	0x009a6b4c
  3cdb80:	0095ff60 	.word	0x0095ff60
  3cdb84:	009a6ac8 	.word	0x009a6ac8
  3cdb88:	009a6ab8 	.word	0x009a6ab8
  3cdb8c:	00999904 	.word	0x00999904
  3cdb90:	009ee5b4 	.word	0x009ee5b4
  3cdb94:	0095fe94 	.word	0x0095fe94
  3cdb98:	00987088 	.word	0x00987088
  3cdb9c:	009e49ec 	.word	0x009e49ec
  3cdba0:	009a69bc 	.word	0x009a69bc
  3cdba4:	009a6980 	.word	0x009a6980
