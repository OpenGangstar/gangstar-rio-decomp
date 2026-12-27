/* _ZN14ScriptCommands12ObjectEnable5setupEv
 * ScriptCommands::ObjectEnable::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17637
 * Address: 0x00607d30  Size: 0x29c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 17637
 * Status: analysis listing
 */

00607d30 <_ZN14ScriptCommands12ObjectEnable5setupEv>:
  607d30:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  607d34:	e2801018 	add	r1, r0, #24	; 0x18
  607d38:	e24dd018 	sub	sp, sp, #24	; 0x18
  607d3c:	e1a05000 	mov	r5, r0
  607d40:	e5900004 	ldr	r0, [r0, #4]
  607d44:	ebf9eb4c 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  607d48:	e59f626c 	ldr	r6, [pc, #620]	; 607fbc <_ZN14ScriptCommands12ObjectEnable5setupEv+0x28c>
  607d4c:	e08f6006 	add	r6, pc, r6
  607d50:	e2504000 	subs	r4, r0, #0	; 0x0
  607d54:	0a000005 	beq	607d70 <_ZN14ScriptCommands12ObjectEnable5setupEv+0x40>
  607d58:	e594304c 	ldr	r3, [r4, #76]
  607d5c:	e5933010 	ldr	r3, [r3, #16]
  607d60:	e353000f 	cmp	r3, #15	; 0xf
  607d64:	03a03001 	moveq	r3, #1	; 0x1
  607d68:	05c430e4 	strbeq	r3, [r4, #228]
  607d6c:	0a000063 	beq	607f00 <_ZN14ScriptCommands12ObjectEnable5setupEv+0x1d0>
  607d70:	e5953004 	ldr	r3, [r5, #4]
  607d74:	e2851014 	add	r1, r5, #20	; 0x14
  607d78:	e5834018 	str	r4, [r3, #24]
  607d7c:	e5950004 	ldr	r0, [r5, #4]
  607d80:	ebf9eb3d 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  607d84:	e1a07000 	mov	r7, r0
  607d88:	e1a00004 	mov	r0, r4
  607d8c:	ebf71118 	bl	3cc1f4 <_ZNK11LevelObject9isEnabledEv>
  607d90:	e3500000 	cmp	r0, #0	; 0x0
  607d94:	1a000065 	bne	607f30 <_ZN14ScriptCommands12ObjectEnable5setupEv+0x200>
  607d98:	e5943008 	ldr	r3, [r4, #8]
  607d9c:	e3c33b02 	bic	r3, r3, #2048	; 0x800
  607da0:	e5843008 	str	r3, [r4, #8]
  607da4:	e5d5201c 	ldrb	r2, [r5, #28]
  607da8:	e3520000 	cmp	r2, #0	; 0x0
  607dac:	e30021f9 	movw	r2, #505	; 0x1f9
  607db0:	13833601 	orrne	r3, r3, #1048576	; 0x100000
  607db4:	03c33601 	biceq	r3, r3, #1048576	; 0x100000
  607db8:	e5843008 	str	r3, [r4, #8]
  607dbc:	e5943050 	ldr	r3, [r4, #80]
  607dc0:	e1530002 	cmp	r3, r2
  607dc4:	0a000020 	beq	607e4c <_ZN14ScriptCommands12ObjectEnable5setupEv+0x11c>
  607dc8:	e35300d6 	cmp	r3, #214	; 0xd6
  607dcc:	0a00005c 	beq	607f44 <_ZN14ScriptCommands12ObjectEnable5setupEv+0x214>
  607dd0:	e3530f56 	cmp	r3, #344	; 0x158
  607dd4:	0a00001c 	beq	607e4c <_ZN14ScriptCommands12ObjectEnable5setupEv+0x11c>
  607dd8:	e35300ec 	cmp	r3, #236	; 0xec
  607ddc:	0a00001a 	beq	607e4c <_ZN14ScriptCommands12ObjectEnable5setupEv+0x11c>
  607de0:	e353004d 	cmp	r3, #77	; 0x4d
  607de4:	0a000018 	beq	607e4c <_ZN14ScriptCommands12ObjectEnable5setupEv+0x11c>
  607de8:	e59f31d0 	ldr	r3, [pc, #464]	; 607fc0 <_ZN14ScriptCommands12ObjectEnable5setupEv+0x290>
  607dec:	e1a01004 	mov	r1, r4
  607df0:	e28d800c 	add	r8, sp, #12	; 0xc
  607df4:	e7960003 	ldr	r0, [r6, r3]
  607df8:	ebff5c64 	bl	5def90 <_ZN17GameObjectManager6enableEP11LevelObject>
  607dfc:	e5942000 	ldr	r2, [r4]
  607e00:	e5973000 	ldr	r3, [r7]
  607e04:	e1a00007 	mov	r0, r7
  607e08:	e592a084 	ldr	sl, [r2, #132]
  607e0c:	e1a0e00f 	mov	lr, pc
  607e10:	e593f070 	ldr	pc, [r3, #112]
  607e14:	e1a01000 	mov	r1, r0
  607e18:	e1a00004 	mov	r0, r4
  607e1c:	e12fff3a 	blx	sl
  607e20:	e5942000 	ldr	r2, [r4]
  607e24:	e1a01007 	mov	r1, r7
  607e28:	e5973000 	ldr	r3, [r7]
  607e2c:	e1a00008 	mov	r0, r8
  607e30:	e592707c 	ldr	r7, [r2, #124]
  607e34:	e1a0e00f 	mov	lr, pc
  607e38:	e593f06c 	ldr	pc, [r3, #108]
  607e3c:	e1a00004 	mov	r0, r4
  607e40:	e1a01008 	mov	r1, r8
  607e44:	e12fff37 	blx	r7
  607e48:	ea000002 	b	607e58 <_ZN14ScriptCommands12ObjectEnable5setupEv+0x128>
  607e4c:	e5973050 	ldr	r3, [r7, #80]
  607e50:	e35300d6 	cmp	r3, #214	; 0xd6
  607e54:	0a000046 	beq	607f74 <_ZN14ScriptCommands12ObjectEnable5setupEv+0x244>
  607e58:	e594702c 	ldr	r7, [r4, #44]
  607e5c:	e3570000 	cmp	r7, #0	; 0x0
  607e60:	0a00004e 	beq	607fa0 <_ZN14ScriptCommands12ObjectEnable5setupEv+0x270>
  607e64:	e1a01004 	mov	r1, r4
  607e68:	e1a0000d 	mov	r0, sp
  607e6c:	e5943000 	ldr	r3, [r4]
  607e70:	e1a0e00f 	mov	lr, pc
  607e74:	e593f06c 	ldr	pc, [r3, #108]
  607e78:	e5943000 	ldr	r3, [r4]
  607e7c:	e1a00004 	mov	r0, r4
  607e80:	e1a0e00f 	mov	lr, pc
  607e84:	e593f0bc 	ldr	pc, [r3, #188]
  607e88:	e1a0100d 	mov	r1, sp
  607e8c:	e1a03000 	mov	r3, r0
  607e90:	edd07a02 	flds	s15, [r0, #8]
  607e94:	ed937a05 	flds	s14, [r3, #20]
  607e98:	ee777a67 	fsubs	s15, s14, s15
  607e9c:	e1a00007 	mov	r0, r7
  607ea0:	ee172a90 	fmrs	r2, s15
  607ea4:	ebf73c39 	bl	3d6f90 <_ZN16PhysicAttributes4InitERKN6glitch4core8vector3dIfEEf>
  607ea8:	e594304c 	ldr	r3, [r4, #76]
  607eac:	e3a01000 	mov	r1, #0	; 0x0
  607eb0:	e3a00002 	mov	r0, #2	; 0x2
  607eb4:	e1c381d8 	ldrd	r8, [r3, #24]
  607eb8:	e0093001 	and	r3, r9, r1
  607ebc:	e0082000 	and	r2, r8, r0
  607ec0:	e1921003 	orrs	r1, r2, r3
  607ec4:	15d5301d 	ldrbne	r3, [r5, #29]
  607ec8:	15c43774 	strbne	r3, [r4, #1908]
  607ecc:	e5951010 	ldr	r1, [r5, #16]
  607ed0:	e1d130d0 	ldrsb	r3, [r1]
  607ed4:	e3530000 	cmp	r3, #0	; 0x0
  607ed8:	1a00000a 	bne	607f08 <_ZN14ScriptCommands12ObjectEnable5setupEv+0x1d8>
  607edc:	e59f30e0 	ldr	r3, [pc, #224]	; 607fc4 <_ZN14ScriptCommands12ObjectEnable5setupEv+0x294>
  607ee0:	e7963003 	ldr	r3, [r6, r3]
  607ee4:	e5d33000 	ldrb	r3, [r3]
  607ee8:	e3530000 	cmp	r3, #0	; 0x0
  607eec:	0a000003 	beq	607f00 <_ZN14ScriptCommands12ObjectEnable5setupEv+0x1d0>
  607ef0:	e1a00004 	mov	r0, r4
  607ef4:	e5943000 	ldr	r3, [r4]
  607ef8:	e1a0e00f 	mov	lr, pc
  607efc:	e593f0fc 	ldr	pc, [r3, #252]
  607f00:	e28dd018 	add	sp, sp, #24	; 0x18
  607f04:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  607f08:	e59f30b0 	ldr	r3, [pc, #176]	; 607fc0 <_ZN14ScriptCommands12ObjectEnable5setupEv+0x290>
  607f0c:	e1a02004 	mov	r2, r4
  607f10:	e7967003 	ldr	r7, [r6, r3]
  607f14:	e1a00007 	mov	r0, r7
  607f18:	ebff5983 	bl	5de52c <_ZN17GameObjectManager9MakeAliasEPKcP11LevelObject>
  607f1c:	e1a00007 	mov	r0, r7
  607f20:	e1a01004 	mov	r1, r4
  607f24:	e5952004 	ldr	r2, [r5, #4]
  607f28:	ebff5b32 	bl	5debf8 <_ZN17GameObjectManager16RequestOwnershipEP11LevelObjectP16LevelObjectOwner>
  607f2c:	eaffffea 	b	607edc <_ZN14ScriptCommands12ObjectEnable5setupEv+0x1ac>
  607f30:	e59f3088 	ldr	r3, [pc, #136]	; 607fc0 <_ZN14ScriptCommands12ObjectEnable5setupEv+0x290>
  607f34:	e1a01004 	mov	r1, r4
  607f38:	e7960003 	ldr	r0, [r6, r3]
  607f3c:	ebff5d30 	bl	5df404 <_ZN17GameObjectManager14removeFromGameEP11LevelObject>
  607f40:	eaffff94 	b	607d98 <_ZN14ScriptCommands12ObjectEnable5setupEv+0x68>
  607f44:	e5973050 	ldr	r3, [r7, #80]
  607f48:	e3002159 	movw	r2, #345	; 0x159
  607f4c:	e1530002 	cmp	r3, r2
  607f50:	1affffbe 	bne	607e50 <_ZN14ScriptCommands12ObjectEnable5setupEv+0x120>
  607f54:	e1a00004 	mov	r0, r4
  607f58:	e1a01007 	mov	r1, r7
  607f5c:	ebfbce6a 	bl	4fb90c <_ZN9EngineCar7SetPathEP4Path>
  607f60:	e5943000 	ldr	r3, [r4]
  607f64:	e1a00004 	mov	r0, r4
  607f68:	e1a0e00f 	mov	lr, pc
  607f6c:	e593f010 	ldr	pc, [r3, #16]
  607f70:	eaffffb8 	b	607e58 <_ZN14ScriptCommands12ObjectEnable5setupEv+0x128>
  607f74:	e1a00007 	mov	r0, r7
  607f78:	e1a01004 	mov	r1, r4
  607f7c:	e3a02000 	mov	r2, #0	; 0x0
  607f80:	ebfbcefb 	bl	4fbb74 <_ZN9EngineCar9AppendCarEP8TrainCarb>
  607f84:	e1a00004 	mov	r0, r4
  607f88:	e5943000 	ldr	r3, [r4]
  607f8c:	e1a0e00f 	mov	lr, pc
  607f90:	e593f010 	ldr	pc, [r3, #16]
  607f94:	e1a00007 	mov	r0, r7
  607f98:	ebfbcf13 	bl	4fbbec <_ZN9EngineCar13resetPositionEv>
  607f9c:	eaffffad 	b	607e58 <_ZN14ScriptCommands12ObjectEnable5setupEv+0x128>
  607fa0:	e59f0020 	ldr	r0, [pc, #32]	; 607fc8 <_ZN14ScriptCommands12ObjectEnable5setupEv+0x298>
  607fa4:	e08f0000 	add	r0, pc, r0
  607fa8:	eb0bf3d6 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  607fac:	e594702c 	ldr	r7, [r4, #44]
  607fb0:	e3570000 	cmp	r7, #0	; 0x0
  607fb4:	0affffbb 	beq	607ea8 <_ZN14ScriptCommands12ObjectEnable5setupEv+0x178>
  607fb8:	eaffffa9 	b	607e64 <_ZN14ScriptCommands12ObjectEnable5setupEv+0x134>
  607fbc:	0087d758 	.word	0x0087d758
  607fc0:	00003600 	.word	0x00003600
  607fc4:	00003b7c 	.word	0x00003b7c
  607fc8:	0076c540 	.word	0x0076c540
