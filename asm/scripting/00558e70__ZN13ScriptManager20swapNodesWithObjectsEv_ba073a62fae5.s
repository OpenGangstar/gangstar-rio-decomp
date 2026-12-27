/* _ZN13ScriptManager20swapNodesWithObjectsEv
 * ScriptManager::swapNodesWithObjects()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18435
 * Address: 0x00558e70  Size: 0x498
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 18435
 * Status: analysis listing
 */

00558e70 <_ZN13ScriptManager20swapNodesWithObjectsEv>:
  558e70:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  558e74:	e59f346c 	ldr	r3, [pc, #1132]	; 5592e8 <_ZN13ScriptManager20swapNodesWithObjectsEv+0x478>
  558e78:	e24dd034 	sub	sp, sp, #52	; 0x34
  558e7c:	e3a07000 	mov	r7, #0	; 0x0
  558e80:	e08f3003 	add	r3, pc, r3
  558e84:	e1a06000 	mov	r6, r0
  558e88:	e58d3010 	str	r3, [sp, #16]
  558e8c:	e1a08007 	mov	r8, r7
  558e90:	e59f3454 	ldr	r3, [pc, #1108]	; 5592ec <_ZN13ScriptManager20swapNodesWithObjectsEv+0x47c>
  558e94:	e08f3003 	add	r3, pc, r3
  558e98:	e58d3014 	str	r3, [sp, #20]
  558e9c:	e59f344c 	ldr	r3, [pc, #1100]	; 5592f0 <_ZN13ScriptManager20swapNodesWithObjectsEv+0x480>
  558ea0:	e08f3003 	add	r3, pc, r3
  558ea4:	e58d3018 	str	r3, [sp, #24]
  558ea8:	e59f3444 	ldr	r3, [pc, #1092]	; 5592f4 <_ZN13ScriptManager20swapNodesWithObjectsEv+0x484>
  558eac:	e08f3003 	add	r3, pc, r3
  558eb0:	e58d301c 	str	r3, [sp, #28]
  558eb4:	e59d9010 	ldr	r9, [sp, #16]
  558eb8:	e1a01008 	mov	r1, r8
  558ebc:	e5990000 	ldr	r0, [r9]
  558ec0:	eb021386 	bl	5ddce0 <_ZNK17GameObjectManager8GetFirstEi>
  558ec4:	e2504000 	subs	r4, r0, #0	; 0x0
  558ec8:	0a000074 	beq	5590a0 <_ZN13ScriptManager20swapNodesWithObjectsEv+0x230>
  558ecc:	e28d002c 	add	r0, sp, #44	; 0x2c
  558ed0:	e28d3028 	add	r3, sp, #40	; 0x28
  558ed4:	e58d0008 	str	r0, [sp, #8]
  558ed8:	e58d300c 	str	r3, [sp, #12]
  558edc:	e58d8004 	str	r8, [sp, #4]
  558ee0:	e1a00004 	mov	r0, r4
  558ee4:	e5945014 	ldr	r5, [r4, #20]
  558ee8:	ebf9cacb 	bl	3cba1c <_ZNK11LevelObject7isActorEv>
  558eec:	e3500000 	cmp	r0, #0	; 0x0
  558ef0:	0a00005a 	beq	559060 <_ZN13ScriptManager20swapNodesWithObjectsEv+0x1f0>
  558ef4:	e594104c 	ldr	r1, [r4, #76]
  558ef8:	e3a09000 	mov	r9, #0	; 0x0
  558efc:	e3a08002 	mov	r8, #2	; 0x2
  558f00:	e1c1a1d8 	ldrd	sl, [r1, #24]
  558f04:	e00a2008 	and	r2, sl, r8
  558f08:	e00b3009 	and	r3, fp, r9
  558f0c:	e1929003 	orrs	r9, r2, r3
  558f10:	1a000002 	bne	558f20 <_ZN13ScriptManager20swapNodesWithObjectsEv+0xb0>
  558f14:	e5d13020 	ldrb	r3, [r1, #32]
  558f18:	e3530000 	cmp	r3, #0	; 0x0
  558f1c:	0a00004f 	beq	559060 <_ZN13ScriptManager20swapNodesWithObjectsEv+0x1f0>
  558f20:	e5942030 	ldr	r2, [r4, #48]
  558f24:	e5d23000 	ldrb	r3, [r2]
  558f28:	e3530000 	cmp	r3, #0	; 0x0
  558f2c:	0a00004b 	beq	559060 <_ZN13ScriptManager20swapNodesWithObjectsEv+0x1f0>
  558f30:	e5961540 	ldr	r1, [r6, #1344]
  558f34:	e3510000 	cmp	r1, #0	; 0x0
  558f38:	0a0000be 	beq	559238 <_ZN13ScriptManager20swapNodesWithObjectsEv+0x3c8>
  558f3c:	e59d0008 	ldr	r0, [sp, #8]
  558f40:	eb04fe82 	bl	698950 <_ZN6glitch5scene10ISceneNode20getSceneNodeFromNameEPKc>
  558f44:	e59da02c 	ldr	sl, [sp, #44]
  558f48:	e35a0000 	cmp	sl, #0	; 0x0
  558f4c:	0a000005 	beq	558f68 <_ZN13ScriptManager20swapNodesWithObjectsEv+0xf8>
  558f50:	e59a3000 	ldr	r3, [sl]
  558f54:	e3a01001 	mov	r1, #1	; 0x1
  558f58:	e513000c 	ldr	r0, [r3, #-12]
  558f5c:	e2800004 	add	r0, r0, #4	; 0x4
  558f60:	e08a0000 	add	r0, sl, r0
  558f64:	ebf8b735 	bl	386c40 <__aeabi_uwrite8+0x610>
  558f68:	e3570000 	cmp	r7, #0	; 0x0
  558f6c:	0a00000f 	beq	558fb0 <_ZN13ScriptManager20swapNodesWithObjectsEv+0x140>
  558f70:	e5973000 	ldr	r3, [r7]
  558f74:	e3a01001 	mov	r1, #1	; 0x1
  558f78:	e513b00c 	ldr	fp, [r3, #-12]
  558f7c:	e087900b 	add	r9, r7, fp
  558f80:	e2890004 	add	r0, r9, #4	; 0x4
  558f84:	ebf8b73b 	bl	386c78 <__aeabi_uwrite8+0x648>
  558f88:	e3500000 	cmp	r0, #0	; 0x0
  558f8c:	1a000007 	bne	558fb0 <_ZN13ScriptManager20swapNodesWithObjectsEv+0x140>
  558f90:	e1a00009 	mov	r0, r9
  558f94:	e797300b 	ldr	r3, [r7, fp]
  558f98:	e1a0e00f 	mov	lr, pc
  558f9c:	e593f008 	ldr	pc, [r3, #8]
  558fa0:	e797300b 	ldr	r3, [r7, fp]
  558fa4:	e1a00009 	mov	r0, r9
  558fa8:	e1a0e00f 	mov	lr, pc
  558fac:	e593f004 	ldr	pc, [r3, #4]
  558fb0:	e59d702c 	ldr	r7, [sp, #44]
  558fb4:	e3570000 	cmp	r7, #0	; 0x0
  558fb8:	0a00000f 	beq	558ffc <_ZN13ScriptManager20swapNodesWithObjectsEv+0x18c>
  558fbc:	e5973000 	ldr	r3, [r7]
  558fc0:	e3a01001 	mov	r1, #1	; 0x1
  558fc4:	e513b00c 	ldr	fp, [r3, #-12]
  558fc8:	e087900b 	add	r9, r7, fp
  558fcc:	e2890004 	add	r0, r9, #4	; 0x4
  558fd0:	ebf8b728 	bl	386c78 <__aeabi_uwrite8+0x648>
  558fd4:	e3500000 	cmp	r0, #0	; 0x0
  558fd8:	1a000007 	bne	558ffc <_ZN13ScriptManager20swapNodesWithObjectsEv+0x18c>
  558fdc:	e1a00009 	mov	r0, r9
  558fe0:	e797300b 	ldr	r3, [r7, fp]
  558fe4:	e1a0e00f 	mov	lr, pc
  558fe8:	e593f008 	ldr	pc, [r3, #8]
  558fec:	e797300b 	ldr	r3, [r7, fp]
  558ff0:	e1a00009 	mov	r0, r9
  558ff4:	e1a0e00f 	mov	lr, pc
  558ff8:	e593f004 	ldr	pc, [r3, #4]
  558ffc:	e35a0000 	cmp	sl, #0	; 0x0
  559000:	e58da028 	str	sl, [sp, #40]
  559004:	0a000005 	beq	559020 <_ZN13ScriptManager20swapNodesWithObjectsEv+0x1b0>
  559008:	e59a3000 	ldr	r3, [sl]
  55900c:	e3a01001 	mov	r1, #1	; 0x1
  559010:	e513000c 	ldr	r0, [r3, #-12]
  559014:	e2800004 	add	r0, r0, #4	; 0x4
  559018:	e08a0000 	add	r0, sl, r0
  55901c:	ebf8b707 	bl	386c40 <__aeabi_uwrite8+0x610>
  559020:	e1a02004 	mov	r2, r4
  559024:	e1a00006 	mov	r0, r6
  559028:	e59d100c 	ldr	r1, [sp, #12]
  55902c:	ebfffef6 	bl	558c0c <_ZN13ScriptManager18swapNodeWithObjectEN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEP11LevelObject>
  559030:	e59d4028 	ldr	r4, [sp, #40]
  559034:	e3540000 	cmp	r4, #0	; 0x0
  559038:	0a000007 	beq	55905c <_ZN13ScriptManager20swapNodesWithObjectsEv+0x1ec>
  55903c:	e5943000 	ldr	r3, [r4]
  559040:	e3a01001 	mov	r1, #1	; 0x1
  559044:	e513900c 	ldr	r9, [r3, #-12]
  559048:	e0847009 	add	r7, r4, r9
  55904c:	e2870004 	add	r0, r7, #4	; 0x4
  559050:	ebf8b708 	bl	386c78 <__aeabi_uwrite8+0x648>
  559054:	e3500000 	cmp	r0, #0	; 0x0
  559058:	0a000004 	beq	559070 <_ZN13ScriptManager20swapNodesWithObjectsEv+0x200>
  55905c:	e1a0700a 	mov	r7, sl
  559060:	e3550000 	cmp	r5, #0	; 0x0
  559064:	0a00000c 	beq	55909c <_ZN13ScriptManager20swapNodesWithObjectsEv+0x22c>
  559068:	e1a04005 	mov	r4, r5
  55906c:	eaffff9b 	b	558ee0 <_ZN13ScriptManager20swapNodesWithObjectsEv+0x70>
  559070:	e1a00007 	mov	r0, r7
  559074:	e7943009 	ldr	r3, [r4, r9]
  559078:	e1a0e00f 	mov	lr, pc
  55907c:	e593f008 	ldr	pc, [r3, #8]
  559080:	e1a00007 	mov	r0, r7
  559084:	e7943009 	ldr	r3, [r4, r9]
  559088:	e1a0700a 	mov	r7, sl
  55908c:	e1a0e00f 	mov	lr, pc
  559090:	e593f004 	ldr	pc, [r3, #4]
  559094:	e3550000 	cmp	r5, #0	; 0x0
  559098:	1afffff2 	bne	559068 <_ZN13ScriptManager20swapNodesWithObjectsEv+0x1f8>
  55909c:	e59d8004 	ldr	r8, [sp, #4]
  5590a0:	e2888001 	add	r8, r8, #1	; 0x1
  5590a4:	e3580003 	cmp	r8, #3	; 0x3
  5590a8:	1affff81 	bne	558eb4 <_ZN13ScriptManager20swapNodesWithObjectsEv+0x44>
  5590ac:	e5961540 	ldr	r1, [r6, #1344]
  5590b0:	e59f3240 	ldr	r3, [pc, #576]	; 5592f8 <_ZN13ScriptManager20swapNodesWithObjectsEv+0x488>
  5590b4:	e3510000 	cmp	r1, #0	; 0x0
  5590b8:	e79f3003 	ldr	r3, [pc, r3]
  5590bc:	e5934000 	ldr	r4, [r3]
  5590c0:	0a00007e 	beq	5592c0 <_ZN13ScriptManager20swapNodesWithObjectsEv+0x450>
  5590c4:	e28d0024 	add	r0, sp, #36	; 0x24
  5590c8:	e5942030 	ldr	r2, [r4, #48]
  5590cc:	eb04fe1f 	bl	698950 <_ZN6glitch5scene10ISceneNode20getSceneNodeFromNameEPKc>
  5590d0:	e59d5024 	ldr	r5, [sp, #36]
  5590d4:	e3550000 	cmp	r5, #0	; 0x0
  5590d8:	0a000005 	beq	5590f4 <_ZN13ScriptManager20swapNodesWithObjectsEv+0x284>
  5590dc:	e5953000 	ldr	r3, [r5]
  5590e0:	e3a01001 	mov	r1, #1	; 0x1
  5590e4:	e513000c 	ldr	r0, [r3, #-12]
  5590e8:	e2800004 	add	r0, r0, #4	; 0x4
  5590ec:	e0850000 	add	r0, r5, r0
  5590f0:	ebf8b6d2 	bl	386c40 <__aeabi_uwrite8+0x610>
  5590f4:	e3570000 	cmp	r7, #0	; 0x0
  5590f8:	0a000007 	beq	55911c <_ZN13ScriptManager20swapNodesWithObjectsEv+0x2ac>
  5590fc:	e5973000 	ldr	r3, [r7]
  559100:	e3a01001 	mov	r1, #1	; 0x1
  559104:	e513a00c 	ldr	sl, [r3, #-12]
  559108:	e087800a 	add	r8, r7, sl
  55910c:	e2880004 	add	r0, r8, #4	; 0x4
  559110:	ebf8b6d8 	bl	386c78 <__aeabi_uwrite8+0x648>
  559114:	e3500000 	cmp	r0, #0	; 0x0
  559118:	0a00005f 	beq	55929c <_ZN13ScriptManager20swapNodesWithObjectsEv+0x42c>
  55911c:	e59d7024 	ldr	r7, [sp, #36]
  559120:	e3570000 	cmp	r7, #0	; 0x0
  559124:	0a000007 	beq	559148 <_ZN13ScriptManager20swapNodesWithObjectsEv+0x2d8>
  559128:	e5973000 	ldr	r3, [r7]
  55912c:	e3a01001 	mov	r1, #1	; 0x1
  559130:	e513a00c 	ldr	sl, [r3, #-12]
  559134:	e087800a 	add	r8, r7, sl
  559138:	e2880004 	add	r0, r8, #4	; 0x4
  55913c:	ebf8b6cd 	bl	386c78 <__aeabi_uwrite8+0x648>
  559140:	e3500000 	cmp	r0, #0	; 0x0
  559144:	0a00004b 	beq	559278 <_ZN13ScriptManager20swapNodesWithObjectsEv+0x408>
  559148:	e3550000 	cmp	r5, #0	; 0x0
  55914c:	0a000012 	beq	55919c <_ZN13ScriptManager20swapNodesWithObjectsEv+0x32c>
  559150:	e28d7030 	add	r7, sp, #48	; 0x30
  559154:	e3a01001 	mov	r1, #1	; 0x1
  559158:	e5275010 	str	r5, [r7, #-16]!
  55915c:	e5953000 	ldr	r3, [r5]
  559160:	e513000c 	ldr	r0, [r3, #-12]
  559164:	e2800004 	add	r0, r0, #4	; 0x4
  559168:	e0850000 	add	r0, r5, r0
  55916c:	ebf8b6b3 	bl	386c40 <__aeabi_uwrite8+0x610>
  559170:	e1a00006 	mov	r0, r6
  559174:	e1a01007 	mov	r1, r7
  559178:	e1a02004 	mov	r2, r4
  55917c:	ebfffea2 	bl	558c0c <_ZN13ScriptManager18swapNodeWithObjectEN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEP11LevelObject>
  559180:	e59d3020 	ldr	r3, [sp, #32]
  559184:	e3530000 	cmp	r3, #0	; 0x0
  559188:	0a000003 	beq	55919c <_ZN13ScriptManager20swapNodesWithObjectsEv+0x32c>
  55918c:	e5932000 	ldr	r2, [r3]
  559190:	e512000c 	ldr	r0, [r2, #-12]
  559194:	e0830000 	add	r0, r3, r0
  559198:	ebf8c10f 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  55919c:	e1a07006 	mov	r7, r6
  5591a0:	e5b735a0 	ldr	r3, [r7, #1440]!
  5591a4:	e1530007 	cmp	r3, r7
  5591a8:	0a00000d 	beq	5591e4 <_ZN13ScriptManager20swapNodesWithObjectsEv+0x374>
  5591ac:	e5933008 	ldr	r3, [r3, #8]
  5591b0:	e3a01000 	mov	r1, #0	; 0x0
  5591b4:	e1a00003 	mov	r0, r3
  5591b8:	e5933000 	ldr	r3, [r3]
  5591bc:	e1a0e00f 	mov	lr, pc
  5591c0:	e593f0e0 	ldr	pc, [r3, #224]
  5591c4:	e59685a0 	ldr	r8, [r6, #1440]
  5591c8:	e1a00008 	mov	r0, r8
  5591cc:	eb1b8899 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  5591d0:	e1a00008 	mov	r0, r8
  5591d4:	ebf8cd22 	bl	38c664 <_ZdlPv>
  5591d8:	e59635a0 	ldr	r3, [r6, #1440]
  5591dc:	e1530007 	cmp	r3, r7
  5591e0:	1afffff1 	bne	5591ac <_ZN13ScriptManager20swapNodesWithObjectsEv+0x33c>
  5591e4:	e5943000 	ldr	r3, [r4]
  5591e8:	e1a00004 	mov	r0, r4
  5591ec:	e1a0e00f 	mov	lr, pc
  5591f0:	e593f140 	ldr	pc, [r3, #320]
  5591f4:	e2503000 	subs	r3, r0, #0	; 0x0
  5591f8:	0a000002 	beq	559208 <_ZN13ScriptManager20swapNodesWithObjectsEv+0x398>
  5591fc:	e5933000 	ldr	r3, [r3]
  559200:	e1a0e00f 	mov	lr, pc
  559204:	e593f118 	ldr	pc, [r3, #280]
  559208:	e3550000 	cmp	r5, #0	; 0x0
  55920c:	0a000007 	beq	559230 <_ZN13ScriptManager20swapNodesWithObjectsEv+0x3c0>
  559210:	e5953000 	ldr	r3, [r5]
  559214:	e3a01001 	mov	r1, #1	; 0x1
  559218:	e513600c 	ldr	r6, [r3, #-12]
  55921c:	e0854006 	add	r4, r5, r6
  559220:	e2840004 	add	r0, r4, #4	; 0x4
  559224:	ebf8b693 	bl	386c78 <__aeabi_uwrite8+0x648>
  559228:	e3500000 	cmp	r0, #0	; 0x0
  55922c:	0a000008 	beq	559254 <_ZN13ScriptManager20swapNodesWithObjectsEv+0x3e4>
  559230:	e28dd034 	add	sp, sp, #52	; 0x34
  559234:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  559238:	e3a010a6 	mov	r1, #166	; 0xa6
  55923c:	e28d0014 	add	r0, sp, #20	; 0x14
  559240:	e890000d 	ldm	r0, {r0, r2, r3}
  559244:	ebf8604d 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  559248:	e5942030 	ldr	r2, [r4, #48]
  55924c:	e5961540 	ldr	r1, [r6, #1344]
  559250:	eaffff39 	b	558f3c <_ZN13ScriptManager20swapNodesWithObjectsEv+0xcc>
  559254:	e1a00004 	mov	r0, r4
  559258:	e7953006 	ldr	r3, [r5, r6]
  55925c:	e1a0e00f 	mov	lr, pc
  559260:	e593f008 	ldr	pc, [r3, #8]
  559264:	e7953006 	ldr	r3, [r5, r6]
  559268:	e1a00004 	mov	r0, r4
  55926c:	e1a0e00f 	mov	lr, pc
  559270:	e593f004 	ldr	pc, [r3, #4]
  559274:	eaffffed 	b	559230 <_ZN13ScriptManager20swapNodesWithObjectsEv+0x3c0>
  559278:	e1a00008 	mov	r0, r8
  55927c:	e797300a 	ldr	r3, [r7, sl]
  559280:	e1a0e00f 	mov	lr, pc
  559284:	e593f008 	ldr	pc, [r3, #8]
  559288:	e797300a 	ldr	r3, [r7, sl]
  55928c:	e1a00008 	mov	r0, r8
  559290:	e1a0e00f 	mov	lr, pc
  559294:	e593f004 	ldr	pc, [r3, #4]
  559298:	eaffffaa 	b	559148 <_ZN13ScriptManager20swapNodesWithObjectsEv+0x2d8>
  55929c:	e1a00008 	mov	r0, r8
  5592a0:	e797300a 	ldr	r3, [r7, sl]
  5592a4:	e1a0e00f 	mov	lr, pc
  5592a8:	e593f008 	ldr	pc, [r3, #8]
  5592ac:	e797300a 	ldr	r3, [r7, sl]
  5592b0:	e1a00008 	mov	r0, r8
  5592b4:	e1a0e00f 	mov	lr, pc
  5592b8:	e593f004 	ldr	pc, [r3, #4]
  5592bc:	eaffff96 	b	55911c <_ZN13ScriptManager20swapNodesWithObjectsEv+0x2ac>
  5592c0:	e59f0034 	ldr	r0, [pc, #52]	; 5592fc <_ZN13ScriptManager20swapNodesWithObjectsEv+0x48c>
  5592c4:	e3a010a6 	mov	r1, #166	; 0xa6
  5592c8:	e59f2030 	ldr	r2, [pc, #48]	; 559300 <_ZN13ScriptManager20swapNodesWithObjectsEv+0x490>
  5592cc:	e59f3030 	ldr	r3, [pc, #48]	; 559304 <_ZN13ScriptManager20swapNodesWithObjectsEv+0x494>
  5592d0:	e08f0000 	add	r0, pc, r0
  5592d4:	e08f2002 	add	r2, pc, r2
  5592d8:	e08f3003 	add	r3, pc, r3
  5592dc:	ebf86027 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5592e0:	e5961540 	ldr	r1, [r6, #1344]
  5592e4:	eaffff76 	b	5590c4 <_ZN13ScriptManager20swapNodesWithObjectsEv+0x254>
  5592e8:	0092fc24 	.word	0x0092fc24
  5592ec:	007d0f00 	.word	0x007d0f00
  5592f0:	007f3214 	.word	0x007f3214
  5592f4:	007d0f24 	.word	0x007d0f24
  5592f8:	0092fb34 	.word	0x0092fb34
  5592fc:	007d0ac4 	.word	0x007d0ac4
  559300:	007f2de0 	.word	0x007f2de0
  559304:	007d0af8 	.word	0x007d0af8
