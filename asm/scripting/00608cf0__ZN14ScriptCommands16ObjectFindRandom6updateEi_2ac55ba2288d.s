/* _ZN14ScriptCommands16ObjectFindRandom6updateEi
 * ScriptCommands::ObjectFindRandom::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20278
 * Address: 0x00608cf0  Size: 0x398
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 20278
 * Status: analysis listing
 */

00608cf0 <_ZN14ScriptCommands16ObjectFindRandom6updateEi>:
  608cf0:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  608cf4:	e59f637c 	ldr	r6, [pc, #892]	; 609078 <_ZN14ScriptCommands16ObjectFindRandom6updateEi+0x388>
  608cf8:	e59f237c 	ldr	r2, [pc, #892]	; 60907c <_ZN14ScriptCommands16ObjectFindRandom6updateEi+0x38c>
  608cfc:	e24dd03c 	sub	sp, sp, #60	; 0x3c
  608d00:	e08f6006 	add	r6, pc, r6
  608d04:	e3a03000 	mov	r3, #0	; 0x0
  608d08:	e58d3034 	str	r3, [sp, #52]
  608d0c:	e1a05000 	mov	r5, r0
  608d10:	e7962002 	ldr	r2, [r6, r2]
  608d14:	e28d0020 	add	r0, sp, #32	; 0x20
  608d18:	e58d302c 	str	r3, [sp, #44]
  608d1c:	e58d3030 	str	r3, [sp, #48]
  608d20:	e5923000 	ldr	r3, [r2]
  608d24:	e59f7354 	ldr	r7, [pc, #852]	; 609080 <_ZN14ScriptCommands16ObjectFindRandom6updateEi+0x390>
  608d28:	e1a01003 	mov	r1, r3
  608d2c:	e5933000 	ldr	r3, [r3]
  608d30:	e1a0e00f 	mov	lr, pc
  608d34:	e593f06c 	ldr	pc, [r3, #108]
  608d38:	e595301c 	ldr	r3, [r5, #28]
  608d3c:	e7960007 	ldr	r0, [r6, r7]
  608d40:	e3530010 	cmp	r3, #16	; 0x10
  608d44:	13530017 	cmpne	r3, #23	; 0x17
  608d48:	13a03000 	movne	r3, #0	; 0x0
  608d4c:	03a03001 	moveq	r3, #1	; 0x1
  608d50:	11a01003 	movne	r1, r3
  608d54:	03a01002 	moveq	r1, #2	; 0x2
  608d58:	ebff53e0 	bl	5ddce0 <_ZNK17GameObjectManager8GetFirstEi>
  608d5c:	e2504000 	subs	r4, r0, #0	; 0x0
  608d60:	0a000031 	beq	608e2c <_ZN14ScriptCommands16ObjectFindRandom6updateEi+0x13c>
  608d64:	e28d8014 	add	r8, sp, #20	; 0x14
  608d68:	e28d902c 	add	r9, sp, #44	; 0x2c
  608d6c:	e3e0b103 	mvn	fp, #-1073741824	; 0xc0000000
  608d70:	ea000002 	b	608d80 <_ZN14ScriptCommands16ObjectFindRandom6updateEi+0x90>
  608d74:	e5944014 	ldr	r4, [r4, #20]
  608d78:	e3540000 	cmp	r4, #0	; 0x0
  608d7c:	0a00002a 	beq	608e2c <_ZN14ScriptCommands16ObjectFindRandom6updateEi+0x13c>
  608d80:	e594304c 	ldr	r3, [r4, #76]
  608d84:	e595201c 	ldr	r2, [r5, #28]
  608d88:	e5933010 	ldr	r3, [r3, #16]
  608d8c:	e1520003 	cmp	r2, r3
  608d90:	1afffff7 	bne	608d74 <_ZN14ScriptCommands16ObjectFindRandom6updateEi+0x84>
  608d94:	e5943000 	ldr	r3, [r4]
  608d98:	e1a00008 	mov	r0, r8
  608d9c:	e1a01004 	mov	r1, r4
  608da0:	e1a0e00f 	mov	lr, pc
  608da4:	e593f06c 	ldr	pc, [r3, #108]
  608da8:	ed9d7a06 	flds	s14, [sp, #24]
  608dac:	eddd7a09 	flds	s15, [sp, #36]
  608db0:	ee777a67 	fsubs	s15, s14, s15
  608db4:	ed9d6a05 	flds	s12, [sp, #20]
  608db8:	ed9d7a08 	flds	s14, [sp, #32]
  608dbc:	edd56a05 	flds	s13, [r5, #20]
  608dc0:	ee677aa7 	fmuls	s15, s15, s15
  608dc4:	ee367a47 	fsubs	s14, s12, s14
  608dc8:	ed9d6a07 	flds	s12, [sp, #28]
  608dcc:	ee477a07 	fmacs	s15, s14, s14
  608dd0:	ed9d7a0a 	flds	s14, [sp, #40]
  608dd4:	ee367a47 	fsubs	s14, s12, s14
  608dd8:	ee477a07 	fmacs	s15, s14, s14
  608ddc:	eeb87ae6 	fsitos	s14, s13
  608de0:	eeb47ae7 	fcmpes	s14, s15
  608de4:	eef1fa10 	fmstat
  608de8:	baffffe1 	blt	608d74 <_ZN14ScriptCommands16ObjectFindRandom6updateEi+0x84>
  608dec:	e5953018 	ldr	r3, [r5, #24]
  608df0:	e513300c 	ldr	r3, [r3, #-12]
  608df4:	e3530000 	cmp	r3, #0	; 0x0
  608df8:	1a000017 	bne	608e5c <_ZN14ScriptCommands16ObjectFindRandom6updateEi+0x16c>
  608dfc:	e59d3030 	ldr	r3, [sp, #48]
  608e00:	e59d2034 	ldr	r2, [sp, #52]
  608e04:	e1530002 	cmp	r3, r2
  608e08:	0a000039 	beq	608ef4 <_ZN14ScriptCommands16ObjectFindRandom6updateEi+0x204>
  608e0c:	e3530000 	cmp	r3, #0	; 0x0
  608e10:	15834000 	strne	r4, [r3]
  608e14:	159d3030 	ldrne	r3, [sp, #48]
  608e18:	e2833004 	add	r3, r3, #4	; 0x4
  608e1c:	e58d3030 	str	r3, [sp, #48]
  608e20:	e5944014 	ldr	r4, [r4, #20]
  608e24:	e3540000 	cmp	r4, #0	; 0x0
  608e28:	1affffd4 	bne	608d80 <_ZN14ScriptCommands16ObjectFindRandom6updateEi+0x90>
  608e2c:	e59d002c 	ldr	r0, [sp, #44]
  608e30:	e59d4030 	ldr	r4, [sp, #48]
  608e34:	e0604004 	rsb	r4, r0, r4
  608e38:	e1b04144 	asrs	r4, r4, #2
  608e3c:	1a00001c 	bne	608eb4 <_ZN14ScriptCommands16ObjectFindRandom6updateEi+0x1c4>
  608e40:	e3500000 	cmp	r0, #0	; 0x0
  608e44:	0a000001 	beq	608e50 <_ZN14ScriptCommands16ObjectFindRandom6updateEi+0x160>
  608e48:	e3a01000 	mov	r1, #0	; 0x0
  608e4c:	ebf60d4b 	bl	38c380 <_Z10CustomFreePvi>
  608e50:	e1a00004 	mov	r0, r4
  608e54:	e28dd03c 	add	sp, sp, #60	; 0x3c
  608e58:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  608e5c:	e796a007 	ldr	sl, [r6, r7]
  608e60:	e1a01004 	mov	r1, r4
  608e64:	e1a0000a 	mov	r0, sl
  608e68:	ebff5755 	bl	5debc4 <_ZNK17GameObjectManager8GetAliasEPK11LevelObject>
  608e6c:	e5940030 	ldr	r0, [r4, #48]
  608e70:	e5951018 	ldr	r1, [r5, #24]
  608e74:	ebf5a120 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  608e78:	e3500000 	cmp	r0, #0	; 0x0
  608e7c:	1affffde 	bne	608dfc <_ZN14ScriptCommands16ObjectFindRandom6updateEi+0x10c>
  608e80:	e1a0000a 	mov	r0, sl
  608e84:	e1a01004 	mov	r1, r4
  608e88:	ebff5721 	bl	5deb14 <_ZNK17GameObjectManager8HasAliasEPK11LevelObject>
  608e8c:	e3500000 	cmp	r0, #0	; 0x0
  608e90:	0affffb7 	beq	608d74 <_ZN14ScriptCommands16ObjectFindRandom6updateEi+0x84>
  608e94:	e1a01004 	mov	r1, r4
  608e98:	e1a0000a 	mov	r0, sl
  608e9c:	ebff5748 	bl	5debc4 <_ZNK17GameObjectManager8GetAliasEPK11LevelObject>
  608ea0:	e5951018 	ldr	r1, [r5, #24]
  608ea4:	ebf5a114 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  608ea8:	e3500000 	cmp	r0, #0	; 0x0
  608eac:	1affffd2 	bne	608dfc <_ZN14ScriptCommands16ObjectFindRandom6updateEi+0x10c>
  608eb0:	eaffffaf 	b	608d74 <_ZN14ScriptCommands16ObjectFindRandom6updateEi+0x84>
  608eb4:	ebf5a18b 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  608eb8:	e3a04001 	mov	r4, #1	; 0x1
  608ebc:	e1a08000 	mov	r8, r0
  608ec0:	e28d002c 	add	r0, sp, #44	; 0x2c
  608ec4:	ebfa0fce 	bl	48ce04 <_ZNKSt6vectorIP11LevelObject13GameAllocatorIS1_EE4sizeEv>
  608ec8:	e1a01000 	mov	r1, r0
  608ecc:	e1a00008 	mov	r0, r8
  608ed0:	ebf5e190 	bl	381518 <__aeabi_uidivmod>
  608ed4:	e59d202c 	ldr	r2, [sp, #44]
  608ed8:	e5953010 	ldr	r3, [r5, #16]
  608edc:	e7960007 	ldr	r0, [r6, r7]
  608ee0:	e7922101 	ldr	r2, [r2, r1, lsl #2]
  608ee4:	e1a01003 	mov	r1, r3
  608ee8:	ebff558f 	bl	5de52c <_ZN17GameObjectManager9MakeAliasEPKcP11LevelObject>
  608eec:	e59d002c 	ldr	r0, [sp, #44]
  608ef0:	eaffffd2 	b	608e40 <_ZN14ScriptCommands16ObjectFindRandom6updateEi+0x150>
  608ef4:	e1a00009 	mov	r0, r9
  608ef8:	e58d3000 	str	r3, [sp]
  608efc:	ebfa0fc0 	bl	48ce04 <_ZNKSt6vectorIP11LevelObject13GameAllocatorIS1_EE4sizeEv>
  608f00:	e59d3000 	ldr	r3, [sp]
  608f04:	e3700107 	cmn	r0, #-1073741823	; 0xc0000001
  608f08:	0a000057 	beq	60906c <_ZN14ScriptCommands16ObjectFindRandom6updateEi+0x37c>
  608f0c:	e1a00009 	mov	r0, r9
  608f10:	e58d3000 	str	r3, [sp]
  608f14:	ebfa0fba 	bl	48ce04 <_ZNKSt6vectorIP11LevelObject13GameAllocatorIS1_EE4sizeEv>
  608f18:	e1a0a000 	mov	sl, r0
  608f1c:	e1a00009 	mov	r0, r9
  608f20:	ebfa0fb7 	bl	48ce04 <_ZNKSt6vectorIP11LevelObject13GameAllocatorIS1_EE4sizeEv>
  608f24:	e3500001 	cmp	r0, #1	; 0x1
  608f28:	208aa000 	addcs	sl, sl, r0
  608f2c:	328aa001 	addcc	sl, sl, #1	; 0x1
  608f30:	e1a00009 	mov	r0, r9
  608f34:	ebfa0fb2 	bl	48ce04 <_ZNKSt6vectorIP11LevelObject13GameAllocatorIS1_EE4sizeEv>
  608f38:	e59d3000 	ldr	r3, [sp]
  608f3c:	e15a0000 	cmp	sl, r0
  608f40:	33e02003 	mvncc	r2, #3	; 0x3
  608f44:	33e0a103 	mvncc	sl, #-1073741824	; 0xc0000000
  608f48:	358d200c 	strcc	r2, [sp, #12]
  608f4c:	3a000003 	bcc	608f60 <_ZN14ScriptCommands16ObjectFindRandom6updateEi+0x270>
  608f50:	e15a000b 	cmp	sl, fp
  608f54:	21a0a00b 	movcs	sl, fp
  608f58:	e1a0210a 	lsl	r2, sl, #2
  608f5c:	e58d200c 	str	r2, [sp, #12]
  608f60:	e59d202c 	ldr	r2, [sp, #44]
  608f64:	e35a0000 	cmp	sl, #0	; 0x0
  608f68:	e0622003 	rsb	r2, r2, r3
  608f6c:	e1a02142 	asr	r2, r2, #2
  608f70:	1a000035 	bne	60904c <_ZN14ScriptCommands16ObjectFindRandom6updateEi+0x35c>
  608f74:	e08a1102 	add	r1, sl, r2, lsl #2
  608f78:	e3510000 	cmp	r1, #0	; 0x0
  608f7c:	178a4102 	strne	r4, [sl, r2, lsl #2]
  608f80:	e59d102c 	ldr	r1, [sp, #44]
  608f84:	e1530001 	cmp	r3, r1
  608f88:	01a0200a 	moveq	r2, sl
  608f8c:	0a00000d 	beq	608fc8 <_ZN14ScriptCommands16ObjectFindRandom6updateEi+0x2d8>
  608f90:	e2810004 	add	r0, r1, #4	; 0x4
  608f94:	e3a02000 	mov	r2, #0	; 0x0
  608f98:	e0600003 	rsb	r0, r0, r3
  608f9c:	e3c00003 	bic	r0, r0, #3	; 0x3
  608fa0:	e2800004 	add	r0, r0, #4	; 0x4
  608fa4:	e08a3002 	add	r3, sl, r2
  608fa8:	e3530000 	cmp	r3, #0	; 0x0
  608fac:	17913002 	ldrne	r3, [r1, r2]
  608fb0:	178a3002 	strne	r3, [sl, r2]
  608fb4:	e2822004 	add	r2, r2, #4	; 0x4
  608fb8:	e1520000 	cmp	r2, r0
  608fbc:	1afffff8 	bne	608fa4 <_ZN14ScriptCommands16ObjectFindRandom6updateEi+0x2b4>
  608fc0:	e0813002 	add	r3, r1, r2
  608fc4:	e08a2002 	add	r2, sl, r2
  608fc8:	e59d0030 	ldr	r0, [sp, #48]
  608fcc:	e2822004 	add	r2, r2, #4	; 0x4
  608fd0:	e58d2008 	str	r2, [sp, #8]
  608fd4:	e1530000 	cmp	r3, r0
  608fd8:	0a00000f 	beq	60901c <_ZN14ScriptCommands16ObjectFindRandom6updateEi+0x32c>
  608fdc:	e1a01003 	mov	r1, r3
  608fe0:	e1a0c003 	mov	ip, r3
  608fe4:	e3520000 	cmp	r2, #0	; 0x0
  608fe8:	15913000 	ldrne	r3, [r1]
  608fec:	e2811004 	add	r1, r1, #4	; 0x4
  608ff0:	15823000 	strne	r3, [r2]
  608ff4:	e1500001 	cmp	r0, r1
  608ff8:	e2822004 	add	r2, r2, #4	; 0x4
  608ffc:	1afffff8 	bne	608fe4 <_ZN14ScriptCommands16ObjectFindRandom6updateEi+0x2f4>
  609000:	e28c3004 	add	r3, ip, #4	; 0x4
  609004:	e59d2008 	ldr	r2, [sp, #8]
  609008:	e0633000 	rsb	r3, r3, r0
  60900c:	e3c33003 	bic	r3, r3, #3	; 0x3
  609010:	e2833004 	add	r3, r3, #4	; 0x4
  609014:	e0822003 	add	r2, r2, r3
  609018:	e58d2008 	str	r2, [sp, #8]
  60901c:	e59d002c 	ldr	r0, [sp, #44]
  609020:	e3500000 	cmp	r0, #0	; 0x0
  609024:	0a000001 	beq	609030 <_ZN14ScriptCommands16ObjectFindRandom6updateEi+0x340>
  609028:	e3a01000 	mov	r1, #0	; 0x0
  60902c:	ebf60cd3 	bl	38c380 <_Z10CustomFreePvi>
  609030:	e59d200c 	ldr	r2, [sp, #12]
  609034:	e58da02c 	str	sl, [sp, #44]
  609038:	e08a3002 	add	r3, sl, r2
  60903c:	e59d2008 	ldr	r2, [sp, #8]
  609040:	e58d3034 	str	r3, [sp, #52]
  609044:	e58d2030 	str	r2, [sp, #48]
  609048:	eaffff49 	b	608d74 <_ZN14ScriptCommands16ObjectFindRandom6updateEi+0x84>
  60904c:	e59d000c 	ldr	r0, [sp, #12]
  609050:	e58d2004 	str	r2, [sp, #4]
  609054:	e58d3000 	str	r3, [sp]
  609058:	ebf60cc2 	bl	38c368 <_Z11CustomAllocj>
  60905c:	e59d3000 	ldr	r3, [sp]
  609060:	e59d2004 	ldr	r2, [sp, #4]
  609064:	e1a0a000 	mov	sl, r0
  609068:	eaffffc1 	b	608f74 <_ZN14ScriptCommands16ObjectFindRandom6updateEi+0x284>
  60906c:	e59f0010 	ldr	r0, [pc, #16]	; 609084 <_ZN14ScriptCommands16ObjectFindRandom6updateEi+0x394>
  609070:	e08f0000 	add	r0, pc, r0
  609074:	eb18c12d 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  609078:	0087c7a4 	.word	0x0087c7a4
  60907c:	00003748 	.word	0x00003748
  609080:	00003600 	.word	0x00003600
  609084:	00720e2c 	.word	0x00720e2c
