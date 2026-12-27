/* _ZN16CustomShopLayoutC1Ev
 * CustomShopLayout::CustomShopLayout()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21210
 * Address: 0x005c0cb0  Size: 0x504
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomShopLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21210
 * Status: analysis listing
 */

005c0cb0 <_ZN16CustomShopLayoutC1Ev>:
  5c0cb0:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5c0cb4:	ed2d8b02 	vstmdb	sp!, {d8}
  5c0cb8:	e59f44b8 	ldr	r4, [pc, #1208]	; 5c1178 <_ZN16CustomShopLayoutC1Ev+0x4c8>
  5c0cbc:	e59f94b8 	ldr	r9, [pc, #1208]	; 5c117c <_ZN16CustomShopLayoutC1Ev+0x4cc>
  5c0cc0:	e24dd084 	sub	sp, sp, #132	; 0x84
  5c0cc4:	e08f4004 	add	r4, pc, r4
  5c0cc8:	e1a05000 	mov	r5, r0
  5c0ccc:	e3a06000 	mov	r6, #0	; 0x0
  5c0cd0:	e28d8058 	add	r8, sp, #88	; 0x58
  5c0cd4:	e7943009 	ldr	r3, [r4, r9]
  5c0cd8:	e28d7034 	add	r7, sp, #52	; 0x34
  5c0cdc:	e59fa49c 	ldr	sl, [pc, #1180]	; 5c1180 <_ZN16CustomShopLayoutC1Ev+0x4d0>
  5c0ce0:	e5933000 	ldr	r3, [r3]
  5c0ce4:	e58d307c 	str	r3, [sp, #124]
  5c0ce8:	ebf73f47 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5c0cec:	eb001327 	bl	5c5990 <_ZN7MenuMgr13GetShopsFlashEv>
  5c0cf0:	e59f348c 	ldr	r3, [pc, #1164]	; 5c1184 <_ZN16CustomShopLayoutC1Ev+0x4d4>
  5c0cf4:	e59f148c 	ldr	r1, [pc, #1164]	; 5c1188 <_ZN16CustomShopLayoutC1Ev+0x4d8>
  5c0cf8:	e1a02006 	mov	r2, r6
  5c0cfc:	e5c56008 	strb	r6, [r5, #8]
  5c0d00:	e7943003 	ldr	r3, [r4, r3]
  5c0d04:	e08f1001 	add	r1, pc, r1
  5c0d08:	e2833008 	add	r3, r3, #8	; 0x8
  5c0d0c:	e5853000 	str	r3, [r5]
  5c0d10:	e59f3474 	ldr	r3, [pc, #1140]	; 5c118c <_ZN16CustomShopLayoutC1Ev+0x4dc>
  5c0d14:	e5850004 	str	r0, [r5, #4]
  5c0d18:	e7940003 	ldr	r0, [r4, r3]
  5c0d1c:	eb007280 	bl	5dd724 <_ZNK17GameObjectManager19GetGameObjectByNameEPKcb>
  5c0d20:	e1a01006 	mov	r1, r6
  5c0d24:	e595b004 	ldr	fp, [r5, #4]
  5c0d28:	e585000c 	str	r0, [r5, #12]
  5c0d2c:	e1a00008 	mov	r0, r8
  5c0d30:	eb0f6304 	bl	999948 <_ZN7gameswf15CharacterHandleC1EPNS_9CharacterE>
  5c0d34:	e59f2454 	ldr	r2, [pc, #1108]	; 5c1190 <_ZN16CustomShopLayoutC1Ev+0x4e0>
  5c0d38:	e1a0100b 	mov	r1, fp
  5c0d3c:	e1a03008 	mov	r3, r8
  5c0d40:	e1a00007 	mov	r0, r7
  5c0d44:	e08f2002 	add	r2, pc, r2
  5c0d48:	eb117750 	bl	a1ea90 <_ZN7gameswf8RenderFX4findEPKcNS_15CharacterHandleE>
  5c0d4c:	e59f3440 	ldr	r3, [pc, #1088]	; 5c1194 <_ZN16CustomShopLayoutC1Ev+0x4e4>
  5c0d50:	e1a02005 	mov	r2, r5
  5c0d54:	e1a00007 	mov	r0, r7
  5c0d58:	e7941003 	ldr	r1, [r4, r3]
  5c0d5c:	eb0f677e 	bl	99ab5c <_ZN7gameswf15CharacterHandle23registerDisplayCallbackEPFvRNS_11RenderStateEPvES3_>
  5c0d60:	e1a00007 	mov	r0, r7
  5c0d64:	eb0f631f 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5c0d68:	e1a00008 	mov	r0, r8
  5c0d6c:	eb0f631d 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5c0d70:	e595000c 	ldr	r0, [r5, #12]
  5c0d74:	ebfbd930 	bl	4b723c <_ZNK6Player10getCustomsEv>
  5c0d78:	e59f3418 	ldr	r3, [pc, #1048]	; 5c1198 <_ZN16CustomShopLayoutC1Ev+0x4e8>
  5c0d7c:	e7947003 	ldr	r7, [r4, r3]
  5c0d80:	e1a08000 	mov	r8, r0
  5c0d84:	e5970000 	ldr	r0, [r7]
  5c0d88:	ebfbd92b 	bl	4b723c <_ZNK6Player10getCustomsEv>
  5c0d8c:	e1a01000 	mov	r1, r0
  5c0d90:	e1a00008 	mov	r0, r8
  5c0d94:	ebfb1a66 	bl	487734 <_ZN13PlayerCustoms8CopyFromERS_>
  5c0d98:	e595000c 	ldr	r0, [r5, #12]
  5c0d9c:	ebfbd926 	bl	4b723c <_ZNK6Player10getCustomsEv>
  5c0da0:	e1a08000 	mov	r8, r0
  5c0da4:	e5970000 	ldr	r0, [r7]
  5c0da8:	ebfbd923 	bl	4b723c <_ZNK6Player10getCustomsEv>
  5c0dac:	e2801004 	add	r1, r0, #4	; 0x4
  5c0db0:	e1a00008 	mov	r0, r8
  5c0db4:	ebffdb59 	bl	5b7b20 <_ZN13PlayerCustoms8SetBonusERKSt6vectorIi13GameAllocatorIiEE>
  5c0db8:	ebf73f98 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  5c0dbc:	e59f13d8 	ldr	r1, [pc, #984]	; 5c119c <_ZN16CustomShopLayoutC1Ev+0x4ec>
  5c0dc0:	e1a02006 	mov	r2, r6
  5c0dc4:	e08f1001 	add	r1, pc, r1
  5c0dc8:	ebfe5659 	bl	556734 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE>
  5c0dcc:	e1a07000 	mov	r7, r0
  5c0dd0:	ebfb0a2d 	bl	48368c <_ZN6Script3runEv>
  5c0dd4:	e1a01006 	mov	r1, r6
  5c0dd8:	e1a00007 	mov	r0, r7
  5c0ddc:	ebfb0914 	bl	483234 <_ZN6Script6updateEi>
  5c0de0:	ebfd01ef 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  5c0de4:	ebfd0c73 	bl	503fb8 <_ZNK13CameraManager9getCameraEv>
  5c0de8:	e794700a 	ldr	r7, [r4, sl]
  5c0dec:	e597b000 	ldr	fp, [r7]
  5c0df0:	e59b2000 	ldr	r2, [fp]
  5c0df4:	e5928154 	ldr	r8, [r2, #340]
  5c0df8:	e5903000 	ldr	r3, [r0]
  5c0dfc:	e1a06000 	mov	r6, r0
  5c0e00:	e1a0e00f 	mov	lr, pc
  5c0e04:	e593f150 	ldr	pc, [r3, #336]
  5c0e08:	e1a01000 	mov	r1, r0
  5c0e0c:	e1a0000b 	mov	r0, fp
  5c0e10:	e12fff38 	blx	r8
  5c0e14:	e597b000 	ldr	fp, [r7]
  5c0e18:	e5963000 	ldr	r3, [r6]
  5c0e1c:	e1a00006 	mov	r0, r6
  5c0e20:	e59b2000 	ldr	r2, [fp]
  5c0e24:	e5928134 	ldr	r8, [r2, #308]
  5c0e28:	e1a0e00f 	mov	lr, pc
  5c0e2c:	e593f120 	ldr	pc, [r3, #288]
  5c0e30:	e1a01000 	mov	r1, r0
  5c0e34:	e1a0000b 	mov	r0, fp
  5c0e38:	e12fff38 	blx	r8
  5c0e3c:	e597b000 	ldr	fp, [r7]
  5c0e40:	e5963000 	ldr	r3, [r6]
  5c0e44:	e1a00006 	mov	r0, r6
  5c0e48:	e59b2000 	ldr	r2, [fp]
  5c0e4c:	e592812c 	ldr	r8, [r2, #300]
  5c0e50:	e1a0e00f 	mov	lr, pc
  5c0e54:	e593f118 	ldr	pc, [r3, #280]
  5c0e58:	e1a01000 	mov	r1, r0
  5c0e5c:	e1a0000b 	mov	r0, fp
  5c0e60:	e12fff38 	blx	r8
  5c0e64:	e597b000 	ldr	fp, [r7]
  5c0e68:	e5963000 	ldr	r3, [r6]
  5c0e6c:	e1a00006 	mov	r0, r6
  5c0e70:	e59b2000 	ldr	r2, [fp]
  5c0e74:	e5928128 	ldr	r8, [r2, #296]
  5c0e78:	e1a0e00f 	mov	lr, pc
  5c0e7c:	e593f114 	ldr	pc, [r3, #276]
  5c0e80:	e1a01000 	mov	r1, r0
  5c0e84:	e1a0000b 	mov	r0, fp
  5c0e88:	e12fff38 	blx	r8
  5c0e8c:	e597b000 	ldr	fp, [r7]
  5c0e90:	e5963000 	ldr	r3, [r6]
  5c0e94:	e1a00006 	mov	r0, r6
  5c0e98:	e59b2000 	ldr	r2, [fp]
  5c0e9c:	e5928130 	ldr	r8, [r2, #304]
  5c0ea0:	e1a0e00f 	mov	lr, pc
  5c0ea4:	e593f11c 	ldr	pc, [r3, #284]
  5c0ea8:	e1a01000 	mov	r1, r0
  5c0eac:	e1a0000b 	mov	r0, fp
  5c0eb0:	e12fff38 	blx	r8
  5c0eb4:	e5973000 	ldr	r3, [r7]
  5c0eb8:	eddf7aa9 	flds	s15, [pc, #676]
  5c0ebc:	e28d1024 	add	r1, sp, #36	; 0x24
  5c0ec0:	e1a00003 	mov	r0, r3
  5c0ec4:	e5933000 	ldr	r3, [r3]
  5c0ec8:	e593310c 	ldr	r3, [r3, #268]
  5c0ecc:	edcd7a0a 	fsts	s15, [sp, #40]
  5c0ed0:	edcd7a09 	fsts	s15, [sp, #36]
  5c0ed4:	eef77a00 	fconsts	s15, #112
  5c0ed8:	edcd7a0b 	fsts	s15, [sp, #44]
  5c0edc:	e12fff33 	blx	r3
  5c0ee0:	e5963000 	ldr	r3, [r6]
  5c0ee4:	e1a00006 	mov	r0, r6
  5c0ee8:	e5977000 	ldr	r7, [r7]
  5c0eec:	e1a0e00f 	mov	lr, pc
  5c0ef0:	e593f050 	ldr	pc, [r3, #80]
  5c0ef4:	e1a01000 	mov	r1, r0
  5c0ef8:	e1a00007 	mov	r0, r7
  5c0efc:	eb035ae0 	bl	697a84 <_ZN6glitch5scene10ISceneNode25setAbsoluteTransformationERKNS_4core8CMatrix4IfEE>
  5c0f00:	ebf73ff5 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5c0f04:	e5902010 	ldr	r2, [r0, #16]
  5c0f08:	e5903014 	ldr	r3, [r0, #20]
  5c0f0c:	e0622003 	rsb	r2, r2, r3
  5c0f10:	e1b02122 	lsrs	r2, r2, #2
  5c0f14:	0a000013 	beq	5c0f68 <_ZN16CustomShopLayoutC1Ev+0x2b8>
  5c0f18:	e5137004 	ldr	r7, [r3, #-4]
  5c0f1c:	e3570000 	cmp	r7, #0	; 0x0
  5c0f20:	0a000010 	beq	5c0f68 <_ZN16CustomShopLayoutC1Ev+0x2b8>
  5c0f24:	e5973000 	ldr	r3, [r7]
  5c0f28:	e1a00007 	mov	r0, r7
  5c0f2c:	e1a0e00f 	mov	lr, pc
  5c0f30:	e593f008 	ldr	pc, [r3, #8]
  5c0f34:	e3500000 	cmp	r0, #0	; 0x0
  5c0f38:	0a00000a 	beq	5c0f68 <_ZN16CustomShopLayoutC1Ev+0x2b8>
  5c0f3c:	e59f225c 	ldr	r2, [pc, #604]	; 5c11a0 <_ZN16CustomShopLayoutC1Ev+0x4f0>
  5c0f40:	e7943002 	ldr	r3, [r4, r2]
  5c0f44:	e1500003 	cmp	r0, r3
  5c0f48:	1a000003 	bne	5c0f5c <_ZN16CustomShopLayoutC1Ev+0x2ac>
  5c0f4c:	ea000006 	b	5c0f6c <_ZN16CustomShopLayoutC1Ev+0x2bc>
  5c0f50:	e7943002 	ldr	r3, [r4, r2]
  5c0f54:	e1500003 	cmp	r0, r3
  5c0f58:	0a000003 	beq	5c0f6c <_ZN16CustomShopLayoutC1Ev+0x2bc>
  5c0f5c:	e5900004 	ldr	r0, [r0, #4]
  5c0f60:	e3500000 	cmp	r0, #0	; 0x0
  5c0f64:	1afffff9 	bne	5c0f50 <_ZN16CustomShopLayoutC1Ev+0x2a0>
  5c0f68:	e3a07000 	mov	r7, #0	; 0x0
  5c0f6c:	e1a00006 	mov	r0, r6
  5c0f70:	e5963000 	ldr	r3, [r6]
  5c0f74:	e1a0e00f 	mov	lr, pc
  5c0f78:	e593f11c 	ldr	pc, [r3, #284]
  5c0f7c:	eef77a08 	fconsts	s15, #120
  5c0f80:	ee070a10 	fmsr	s14, r0
  5c0f84:	ee777a67 	fsubs	s15, s14, s15
  5c0f88:	eef57ac0 	fcmpezs	s15
  5c0f8c:	eef1fa10 	fmstat
  5c0f90:	da000058 	ble	5c10f8 <_ZN16CustomShopLayoutC1Ev+0x448>
  5c0f94:	e5d73050 	ldrb	r3, [r7, #80]
  5c0f98:	e3530000 	cmp	r3, #0	; 0x0
  5c0f9c:	0a00004e 	beq	5c10dc <_ZN16CustomShopLayoutC1Ev+0x42c>
  5c0fa0:	eeb28a04 	fconsts	s16, #36
  5c0fa4:	ed9f7a6f 	flds	s14, [pc, #444]
  5c0fa8:	eddf8a6f 	flds	s17, [pc, #444]
  5c0fac:	ee478a87 	fmacs	s17, s15, s14
  5c0fb0:	ed9f7a6e 	flds	s14, [pc, #440]
  5c0fb4:	ee078a87 	fmacs	s16, s15, s14
  5c0fb8:	e794300a 	ldr	r3, [r4, sl]
  5c0fbc:	e5937000 	ldr	r7, [r3]
  5c0fc0:	e5973000 	ldr	r3, [r7]
  5c0fc4:	e59360a8 	ldr	r6, [r3, #168]
  5c0fc8:	ebfd0175 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  5c0fcc:	e28d1018 	add	r1, sp, #24	; 0x18
  5c0fd0:	edd07a14 	flds	s15, [r0, #80]
  5c0fd4:	ed907a16 	flds	s14, [r0, #88]
  5c0fd8:	ee378a88 	fadds	s16, s15, s16
  5c0fdc:	edd07a15 	flds	s15, [r0, #84]
  5c0fe0:	e1a00007 	mov	r0, r7
  5c0fe4:	ee778aa8 	fadds	s17, s15, s17
  5c0fe8:	eddf7a5d 	flds	s15, [pc, #372]
  5c0fec:	ed8d8a06 	fsts	s16, [sp, #24]
  5c0ff0:	ee777a27 	fadds	s15, s14, s15
  5c0ff4:	edcd8a07 	fsts	s17, [sp, #28]
  5c0ff8:	edcd7a08 	fsts	s15, [sp, #32]
  5c0ffc:	e12fff36 	blx	r6
  5c1000:	e794600a 	ldr	r6, [r4, sl]
  5c1004:	e5968000 	ldr	r8, [r6]
  5c1008:	e5983000 	ldr	r3, [r8]
  5c100c:	e5937100 	ldr	r7, [r3, #256]
  5c1010:	ebfd0163 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  5c1014:	e1a0100d 	mov	r1, sp
  5c1018:	e1a03000 	mov	r3, r0
  5c101c:	e1a00008 	mov	r0, r8
  5c1020:	edd37a21 	flds	s15, [r3, #132]
  5c1024:	edcd7a00 	fsts	s15, [sp]
  5c1028:	edd37a22 	flds	s15, [r3, #136]
  5c102c:	edcd7a01 	fsts	s15, [sp, #4]
  5c1030:	edd37a23 	flds	s15, [r3, #140]
  5c1034:	edcd7a02 	fsts	s15, [sp, #8]
  5c1038:	e12fff37 	blx	r7
  5c103c:	e5960000 	ldr	r0, [r6]
  5c1040:	eb030142 	bl	681550 <_ZN6glitch5scene16CCameraSceneNode19recalculateMatricesEv>
  5c1044:	e59f3158 	ldr	r3, [pc, #344]	; 5c11a4 <_ZN16CustomShopLayoutC1Ev+0x4f4>
  5c1048:	e7943003 	ldr	r3, [r4, r3]
  5c104c:	e5936000 	ldr	r6, [r3]
  5c1050:	e5967004 	ldr	r7, [r6, #4]
  5c1054:	e3570000 	cmp	r7, #0	; 0x0
  5c1058:	0a000036 	beq	5c1138 <_ZN16CustomShopLayoutC1Ev+0x488>
  5c105c:	e595300c 	ldr	r3, [r5, #12]
  5c1060:	e5972000 	ldr	r2, [r7]
  5c1064:	e5933024 	ldr	r3, [r3, #36]
  5c1068:	e5926070 	ldr	r6, [r2, #112]
  5c106c:	e3530000 	cmp	r3, #0	; 0x0
  5c1070:	e58d3030 	str	r3, [sp, #48]
  5c1074:	0a000005 	beq	5c1090 <_ZN16CustomShopLayoutC1Ev+0x3e0>
  5c1078:	e5932000 	ldr	r2, [r3]
  5c107c:	e3a01001 	mov	r1, #1	; 0x1
  5c1080:	e512000c 	ldr	r0, [r2, #-12]
  5c1084:	e2800004 	add	r0, r0, #4	; 0x4
  5c1088:	e0830000 	add	r0, r3, r0
  5c108c:	ebf716eb 	bl	386c40 <__aeabi_uwrite8+0x610>
  5c1090:	e1a00007 	mov	r0, r7
  5c1094:	e28d1030 	add	r1, sp, #48	; 0x30
  5c1098:	e12fff36 	blx	r6
  5c109c:	e59d3030 	ldr	r3, [sp, #48]
  5c10a0:	e3530000 	cmp	r3, #0	; 0x0
  5c10a4:	0a000003 	beq	5c10b8 <_ZN16CustomShopLayoutC1Ev+0x408>
  5c10a8:	e5932000 	ldr	r2, [r3]
  5c10ac:	e512000c 	ldr	r0, [r2, #-12]
  5c10b0:	e0830000 	add	r0, r3, r0
  5c10b4:	ebf72148 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  5c10b8:	e7943009 	ldr	r3, [r4, r9]
  5c10bc:	e1a00005 	mov	r0, r5
  5c10c0:	e59d207c 	ldr	r2, [sp, #124]
  5c10c4:	e5933000 	ldr	r3, [r3]
  5c10c8:	e1520003 	cmp	r2, r3
  5c10cc:	1a000023 	bne	5c1160 <_ZN16CustomShopLayoutC1Ev+0x4b0>
  5c10d0:	e28dd084 	add	sp, sp, #132	; 0x84
  5c10d4:	ecbd8b02 	vldmia	sp!, {d8}
  5c10d8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5c10dc:	ed9f7a24 	flds	s14, [pc, #144]
  5c10e0:	ee677a87 	fmuls	s15, s15, s14
  5c10e4:	eef38a0e 	fconsts	s17, #62
  5c10e8:	eeb28a04 	fconsts	s16, #36
  5c10ec:	ee778aa8 	fadds	s17, s15, s17
  5c10f0:	ee378a88 	fadds	s16, s15, s16
  5c10f4:	eaffffaf 	b	5c0fb8 <_ZN16CustomShopLayoutC1Ev+0x308>
  5c10f8:	e794300a 	ldr	r3, [r4, sl]
  5c10fc:	e5937000 	ldr	r7, [r3]
  5c1100:	e5973000 	ldr	r3, [r7]
  5c1104:	e59360a8 	ldr	r6, [r3, #168]
  5c1108:	ebfd0125 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  5c110c:	e28d100c 	add	r1, sp, #12	; 0xc
  5c1110:	e1a03000 	mov	r3, r0
  5c1114:	e1a00007 	mov	r0, r7
  5c1118:	edd37a14 	flds	s15, [r3, #80]
  5c111c:	edcd7a03 	fsts	s15, [sp, #12]
  5c1120:	edd37a15 	flds	s15, [r3, #84]
  5c1124:	edcd7a04 	fsts	s15, [sp, #16]
  5c1128:	edd37a16 	flds	s15, [r3, #88]
  5c112c:	edcd7a05 	fsts	s15, [sp, #20]
  5c1130:	e12fff36 	blx	r6
  5c1134:	eaffffb1 	b	5c1000 <_ZN16CustomShopLayoutC1Ev+0x350>
  5c1138:	e59f0068 	ldr	r0, [pc, #104]	; 5c11a8 <_ZN16CustomShopLayoutC1Ev+0x4f8>
  5c113c:	e3a010a6 	mov	r1, #166	; 0xa6
  5c1140:	e59f2064 	ldr	r2, [pc, #100]	; 5c11ac <_ZN16CustomShopLayoutC1Ev+0x4fc>
  5c1144:	e59f3064 	ldr	r3, [pc, #100]	; 5c11b0 <_ZN16CustomShopLayoutC1Ev+0x500>
  5c1148:	e08f0000 	add	r0, pc, r0
  5c114c:	e08f2002 	add	r2, pc, r2
  5c1150:	e08f3003 	add	r3, pc, r3
  5c1154:	ebf6c089 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5c1158:	e5967004 	ldr	r7, [r6, #4]
  5c115c:	eaffffbe 	b	5c105c <_ZN16CustomShopLayoutC1Ev+0x3ac>
  5c1160:	ebf6be31 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5c1164:	00000000 	.word	0x00000000
  5c1168:	42f00000 	.word	0x42f00000
  5c116c:	42480000 	.word	0x42480000
  5c1170:	428c0000 	.word	0x428c0000
  5c1174:	42700000 	.word	0x42700000
  5c1178:	008c47e0 	.word	0x008c47e0
  5c117c:	00004038 	.word	0x00004038
  5c1180:	00001f5c 	.word	0x00001f5c
  5c1184:	000016ec 	.word	0x000016ec
  5c1188:	0077a420 	.word	0x0077a420
  5c118c:	00003600 	.word	0x00003600
  5c1190:	00790e58 	.word	0x00790e58
  5c1194:	00000cb8 	.word	0x00000cb8
  5c1198:	00003748 	.word	0x00003748
  5c119c:	00790df4 	.word	0x00790df4
  5c11a0:	00003ae4 	.word	0x00003ae4
  5c11a4:	00000618 	.word	0x00000618
  5c11a8:	00768c4c 	.word	0x00768c4c
  5c11ac:	00790e4c 	.word	0x00790e4c
  5c11b0:	00768c80 	.word	0x00768c80
