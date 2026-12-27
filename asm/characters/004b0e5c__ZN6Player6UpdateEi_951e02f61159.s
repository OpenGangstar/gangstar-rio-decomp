/* _ZN6Player6UpdateEi
 * Player::Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14750
 * Address: 0x004b0e5c  Size: 0x654
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 14750
 * Status: analysis listing
 */

004b0e5c <_ZN6Player6UpdateEi>:
  4b0e5c:	e92d43f0 	push	{r4, r5, r6, r7, r8, r9, lr}
  4b0e60:	e24dd0b4 	sub	sp, sp, #180	; 0xb4
  4b0e64:	e1a06001 	mov	r6, r1
  4b0e68:	e1a04000 	mov	r4, r0
  4b0e6c:	eb02e7a4 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  4b0e70:	e59f54c8 	ldr	r5, [pc, #1224]	; 4b1340 <_ZN6Player6UpdateEi+0x4e4>
  4b0e74:	e08f5005 	add	r5, pc, r5
  4b0e78:	e3500000 	cmp	r0, #0	; 0x0
  4b0e7c:	0a0000d3 	beq	4b11d0 <_ZN6Player6UpdateEi+0x374>
  4b0e80:	e1a01006 	mov	r1, r6
  4b0e84:	e1a00004 	mov	r0, r4
  4b0e88:	eb0021d4 	bl	4b95e0 <_ZN6Player15updateBloodlustEi>
  4b0e8c:	e1a00004 	mov	r0, r4
  4b0e90:	ebffff4e 	bl	4b0bd0 <_ZN6Player18updateControlsLockEv>
  4b0e94:	e1a00004 	mov	r0, r4
  4b0e98:	e1a01006 	mov	r1, r6
  4b0e9c:	e3a08a02 	mov	r8, #8192	; 0x2000
  4b0ea0:	eb02e85a 	bl	56b010 <_ZN9Character6UpdateEi>
  4b0ea4:	e30038b8 	movw	r3, #2232	; 0x8b8
  4b0ea8:	e3a09000 	mov	r9, #0	; 0x0
  4b0eac:	e18400d3 	ldrd	r0, [r4, r3]
  4b0eb0:	e0002008 	and	r2, r0, r8
  4b0eb4:	e0013009 	and	r3, r1, r9
  4b0eb8:	e3520a02 	cmp	r2, #8192	; 0x2000
  4b0ebc:	0a0000e4 	beq	4b1254 <_ZN6Player6UpdateEi+0x3f8>
  4b0ec0:	ebfb8027 	bl	390f64 <_ZN18WantedLevelManager11getInstanceEv>
  4b0ec4:	e5901004 	ldr	r1, [r0, #4]
  4b0ec8:	e3510005 	cmp	r1, #5	; 0x5
  4b0ecc:	0a000165 	beq	4b1468 <_ZN6Player6UpdateEi+0x60c>
  4b0ed0:	e5943000 	ldr	r3, [r4]
  4b0ed4:	e1a00004 	mov	r0, r4
  4b0ed8:	e1a0e00f 	mov	lr, pc
  4b0edc:	e593f144 	ldr	pc, [r3, #324]
  4b0ee0:	e3500000 	cmp	r0, #0	; 0x0
  4b0ee4:	0a000005 	beq	4b0f00 <_ZN6Player6UpdateEi+0xa4>
  4b0ee8:	e5943c64 	ldr	r3, [r4, #3172]
  4b0eec:	e0866003 	add	r6, r6, r3
  4b0ef0:	e30e3a60 	movw	r3, #60000	; 0xea60
  4b0ef4:	e1560003 	cmp	r6, r3
  4b0ef8:	e5846c64 	str	r6, [r4, #3172]
  4b0efc:	ca000107 	bgt	4b1320 <_ZN6Player6UpdateEi+0x4c4>
  4b0f00:	e5d4397e 	ldrb	r3, [r4, #2430]
  4b0f04:	e3530000 	cmp	r3, #0	; 0x0
  4b0f08:	1a0000b5 	bne	4b11e4 <_ZN6Player6UpdateEi+0x388>
  4b0f0c:	e59f6430 	ldr	r6, [pc, #1072]	; 4b1344 <_ZN6Player6UpdateEi+0x4e8>
  4b0f10:	e5943884 	ldr	r3, [r4, #2180]
  4b0f14:	e3530000 	cmp	r3, #0	; 0x0
  4b0f18:	0a000007 	beq	4b0f3c <_ZN6Player6UpdateEi+0xe0>
  4b0f1c:	e30038b8 	movw	r3, #2232	; 0x8b8
  4b0f20:	e3a00c01 	mov	r0, #256	; 0x100
  4b0f24:	e3a01000 	mov	r1, #0	; 0x0
  4b0f28:	e18480d3 	ldrd	r8, [r4, r3]
  4b0f2c:	e0082000 	and	r2, r8, r0
  4b0f30:	e0093001 	and	r3, r9, r1
  4b0f34:	e3520c01 	cmp	r2, #256	; 0x100
  4b0f38:	0a00013a 	beq	4b1428 <_ZN6Player6UpdateEi+0x5cc>
  4b0f3c:	e28d00a4 	add	r0, sp, #164	; 0xa4
  4b0f40:	e1a01004 	mov	r1, r4
  4b0f44:	e5943000 	ldr	r3, [r4]
  4b0f48:	e1a0e00f 	mov	lr, pc
  4b0f4c:	e593f06c 	ldr	pc, [r3, #108]
  4b0f50:	e2843ec6 	add	r3, r4, #3168	; 0xc60
  4b0f54:	ed9d6a29 	flds	s12, [sp, #164]
  4b0f58:	e283300c 	add	r3, r3, #12	; 0xc
  4b0f5c:	edd36a00 	flds	s13, [r3]
  4b0f60:	ee766a66 	fsubs	s13, s12, s13
  4b0f64:	e2843ec7 	add	r3, r4, #3184	; 0xc70
  4b0f68:	e2842ec7 	add	r2, r4, #3184	; 0xc70
  4b0f6c:	e2833004 	add	r3, r3, #4	; 0x4
  4b0f70:	ed927a00 	flds	s14, [r2]
  4b0f74:	edd37a00 	flds	s15, [r3]
  4b0f78:	ed9d6a2a 	flds	s12, [sp, #168]
  4b0f7c:	e28d0080 	add	r0, sp, #128	; 0x80
  4b0f80:	ee367a47 	fsubs	s14, s12, s14
  4b0f84:	edcd6a20 	fsts	s13, [sp, #128]
  4b0f88:	eddd6a2b 	flds	s13, [sp, #172]
  4b0f8c:	ee767ae7 	fsubs	s15, s13, s15
  4b0f90:	ed8d7a21 	fsts	s14, [sp, #132]
  4b0f94:	edcd7a22 	fsts	s15, [sp, #136]
  4b0f98:	ebfd1691 	bl	3f69e4 <_ZNK6glitch4core8vector3dIfE9getLengthEv>
  4b0f9c:	ed9f7ae6 	flds	s14, [pc, #920]
  4b0fa0:	ee070a90 	fmsr	s15, r0
  4b0fa4:	eef47ac7 	fcmpes	s15, s14
  4b0fa8:	eef1fa10 	fmstat
  4b0fac:	4a0000a0 	bmi	4b1234 <_ZN6Player6UpdateEi+0x3d8>
  4b0fb0:	e28d0098 	add	r0, sp, #152	; 0x98
  4b0fb4:	e1a01004 	mov	r1, r4
  4b0fb8:	e5943000 	ldr	r3, [r4]
  4b0fbc:	e1a0e00f 	mov	lr, pc
  4b0fc0:	e593f06c 	ldr	pc, [r3, #108]
  4b0fc4:	ed9d7a27 	flds	s14, [sp, #156]
  4b0fc8:	eddd7a28 	flds	s15, [sp, #160]
  4b0fcc:	eddd6a26 	flds	s13, [sp, #152]
  4b0fd0:	ee173a10 	fmrs	r3, s14
  4b0fd4:	ee162a90 	fmrs	r2, s13
  4b0fd8:	e5843c70 	str	r3, [r4, #3184]
  4b0fdc:	e5842c6c 	str	r2, [r4, #3180]
  4b0fe0:	ee172a90 	fmrs	r2, s15
  4b0fe4:	e5842c74 	str	r2, [r4, #3188]
  4b0fe8:	ebfc2173 	bl	3b95bc <_ZN9GS3DStuff8isInGameEv>
  4b0fec:	e3500000 	cmp	r0, #0	; 0x0
  4b0ff0:	1a000106 	bne	4b1410 <_ZN6Player6UpdateEi+0x5b4>
  4b0ff4:	e1a00004 	mov	r0, r4
  4b0ff8:	eb02e221 	bl	569884 <_ZNK9Character13isInDeepWaterEv>
  4b0ffc:	e3500000 	cmp	r0, #0	; 0x0
  4b1000:	0a000004 	beq	4b1018 <_ZN6Player6UpdateEi+0x1bc>
  4b1004:	e59f333c 	ldr	r3, [pc, #828]	; 4b1348 <_ZN6Player6UpdateEi+0x4ec>
  4b1008:	e7953003 	ldr	r3, [r5, r3]
  4b100c:	e5d32000 	ldrb	r2, [r3]
  4b1010:	e3520000 	cmp	r2, #0	; 0x0
  4b1014:	1a0000a0 	bne	4b129c <_ZN6Player6UpdateEi+0x440>
  4b1018:	e30038b8 	movw	r3, #2232	; 0x8b8
  4b101c:	e3a08a01 	mov	r8, #4096	; 0x1000
  4b1020:	e3a09000 	mov	r9, #0	; 0x0
  4b1024:	e18320d4 	ldrd	r2, [r3, r4]
  4b1028:	e0020008 	and	r0, r2, r8
  4b102c:	e0031009 	and	r1, r3, r9
  4b1030:	e3500a01 	cmp	r0, #4096	; 0x1000
  4b1034:	0a0000f8 	beq	4b141c <_ZN6Player6UpdateEi+0x5c0>
  4b1038:	e3a08102 	mov	r8, #-2147483648	; 0x80000000
  4b103c:	e3a09000 	mov	r9, #0	; 0x0
  4b1040:	e0020008 	and	r0, r2, r8
  4b1044:	e0031009 	and	r1, r3, r9
  4b1048:	e3500102 	cmp	r0, #-2147483648	; 0x80000000
  4b104c:	0a0000f8 	beq	4b1434 <_ZN6Player6UpdateEi+0x5d8>
  4b1050:	e3a08000 	mov	r8, #0	; 0x0
  4b1054:	e3a09001 	mov	r9, #1	; 0x1
  4b1058:	e0020008 	and	r0, r2, r8
  4b105c:	e0031009 	and	r1, r3, r9
  4b1060:	e3500000 	cmp	r0, #0	; 0x0
  4b1064:	0a000089 	beq	4b1290 <_ZN6Player6UpdateEi+0x434>
  4b1068:	e1a00004 	mov	r0, r4
  4b106c:	eb02e204 	bl	569884 <_ZNK9Character13isInDeepWaterEv>
  4b1070:	e3500000 	cmp	r0, #0	; 0x0
  4b1074:	0a000102 	beq	4b1484 <_ZN6Player6UpdateEi+0x628>
  4b1078:	e5d436b0 	ldrb	r3, [r4, #1712]
  4b107c:	e3530000 	cmp	r3, #0	; 0x0
  4b1080:	0a0000bc 	beq	4b1378 <_ZN6Player6UpdateEi+0x51c>
  4b1084:	e5943884 	ldr	r3, [r4, #2180]
  4b1088:	e3530000 	cmp	r3, #0	; 0x0
  4b108c:	0a000007 	beq	4b10b0 <_ZN6Player6UpdateEi+0x254>
  4b1090:	e30038b8 	movw	r3, #2232	; 0x8b8
  4b1094:	e3a00c01 	mov	r0, #256	; 0x100
  4b1098:	e3a01000 	mov	r1, #0	; 0x0
  4b109c:	e18480d3 	ldrd	r8, [r4, r3]
  4b10a0:	e0082000 	and	r2, r8, r0
  4b10a4:	e0093001 	and	r3, r9, r1
  4b10a8:	e3520c01 	cmp	r2, #256	; 0x100
  4b10ac:	0a0000af 	beq	4b1370 <_ZN6Player6UpdateEi+0x514>
  4b10b0:	e5943000 	ldr	r3, [r4]
  4b10b4:	e1a00004 	mov	r0, r4
  4b10b8:	e1a0e00f 	mov	lr, pc
  4b10bc:	e593f148 	ldr	pc, [r3, #328]
  4b10c0:	e7952006 	ldr	r2, [r5, r6]
  4b10c4:	e3073af4 	movw	r3, #31476	; 0x7af4
  4b10c8:	e3403001 	movt	r3, #1	; 0x1
  4b10cc:	e5922000 	ldr	r2, [r2]
  4b10d0:	e7920003 	ldr	r0, [r2, r3]
  4b10d4:	ebfe35a4 	bl	43e76c <_ZNK15CControlManager8isLockedEv>
  4b10d8:	e3500000 	cmp	r0, #0	; 0x0
  4b10dc:	1a000007 	bne	4b1100 <_ZN6Player6UpdateEi+0x2a4>
  4b10e0:	e5d43aae 	ldrb	r3, [r4, #2734]
  4b10e4:	e3530000 	cmp	r3, #0	; 0x0
  4b10e8:	1a000004 	bne	4b1100 <_ZN6Player6UpdateEi+0x2a4>
  4b10ec:	e5d4397e 	ldrb	r3, [r4, #2430]
  4b10f0:	e3530000 	cmp	r3, #0	; 0x0
  4b10f4:	0a000001 	beq	4b1100 <_ZN6Player6UpdateEi+0x2a4>
  4b10f8:	e1a00004 	mov	r0, r4
  4b10fc:	eb033c5d 	bl	580278 <_ZN9Character13stopSprintingEv>
  4b1100:	e5943000 	ldr	r3, [r4]
  4b1104:	e1a00004 	mov	r0, r4
  4b1108:	e1a0e00f 	mov	lr, pc
  4b110c:	e593f138 	ldr	pc, [r3, #312]
  4b1110:	e1a00004 	mov	r0, r4
  4b1114:	eb000364 	bl	4b1eac <_ZN6Player23updateSafehouseVehiclesEv>
  4b1118:	e5943024 	ldr	r3, [r4, #36]
  4b111c:	e3530000 	cmp	r3, #0	; 0x0
  4b1120:	0a0000c6 	beq	4b1440 <_ZN6Player6UpdateEi+0x5e4>
  4b1124:	e1a00003 	mov	r0, r3
  4b1128:	e5933000 	ldr	r3, [r3]
  4b112c:	e1a0e00f 	mov	lr, pc
  4b1130:	e593f050 	ldr	pc, [r3, #80]
  4b1134:	e1a01000 	mov	r1, r0
  4b1138:	e28d0014 	add	r0, sp, #20	; 0x14
  4b113c:	eb01b079 	bl	51d328 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x246c>
  4b1140:	e5d45b0d 	ldrb	r5, [r4, #2829]
  4b1144:	e3550000 	cmp	r5, #0	; 0x0
  4b1148:	1a0000a5 	bne	4b13e4 <_ZN6Player6UpdateEi+0x588>
  4b114c:	eef77a00 	fconsts	s15, #112
  4b1150:	e5cd5054 	strb	r5, [sp, #84]
  4b1154:	e594302c 	ldr	r3, [r4, #44]
  4b1158:	ed937a02 	flds	s14, [r3, #8]
  4b115c:	ee777a67 	fsubs	s15, s14, s15
  4b1160:	ed9d7a13 	flds	s14, [sp, #76]
  4b1164:	eeb47ae7 	fcmpes	s14, s15
  4b1168:	eef1fa10 	fmstat
  4b116c:	8a00001a 	bhi	4b11dc <_ZN6Player6UpdateEi+0x380>
  4b1170:	ebfb7eee 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4b1174:	e28d708c 	add	r7, sp, #140	; 0x8c
  4b1178:	e1a01004 	mov	r1, r4
  4b117c:	e5943000 	ldr	r3, [r4]
  4b1180:	e28d6058 	add	r6, sp, #88	; 0x58
  4b1184:	e1a08000 	mov	r8, r0
  4b1188:	e1a00007 	mov	r0, r7
  4b118c:	e1a0e00f 	mov	lr, pc
  4b1190:	e593f06c 	ldr	pc, [r3, #108]
  4b1194:	e59f21b0 	ldr	r2, [pc, #432]	; 4b134c <_ZN6Player6UpdateEi+0x4f0>
  4b1198:	e1a01008 	mov	r1, r8
  4b119c:	e1a03007 	mov	r3, r7
  4b11a0:	e08f2002 	add	r2, pc, r2
  4b11a4:	e1a00006 	mov	r0, r6
  4b11a8:	eddf7a6f 	flds	s15, [pc, #444]
  4b11ac:	e58d5000 	str	r5, [sp]
  4b11b0:	edcd7a02 	fsts	s15, [sp, #8]
  4b11b4:	e3a05001 	mov	r5, #1	; 0x1
  4b11b8:	e58d5004 	str	r5, [sp, #4]
  4b11bc:	eb01b029 	bl	51d268 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x23ac>
  4b11c0:	e1a00006 	mov	r0, r6
  4b11c4:	eb119d8b 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4b11c8:	e5c45b0d 	strb	r5, [r4, #2829]
  4b11cc:	ea000002 	b	4b11dc <_ZN6Player6UpdateEi+0x380>
  4b11d0:	e284006c 	add	r0, r4, #108	; 0x6c
  4b11d4:	e1a01006 	mov	r1, r6
  4b11d8:	eb0073bb 	bl	4ce0cc <_ZN17CharacterAnimator15updateAnimationEi>
  4b11dc:	e28dd0b4 	add	sp, sp, #180	; 0xb4
  4b11e0:	e8bd83f0 	pop	{r4, r5, r6, r7, r8, r9, pc}
  4b11e4:	e59f6158 	ldr	r6, [pc, #344]	; 4b1344 <_ZN6Player6UpdateEi+0x4e8>
  4b11e8:	e3073b50 	movw	r3, #31568	; 0x7b50
  4b11ec:	e3403001 	movt	r3, #1	; 0x1
  4b11f0:	e5942c68 	ldr	r2, [r4, #3176]
  4b11f4:	e7951006 	ldr	r1, [r5, r6]
  4b11f8:	e5911000 	ldr	r1, [r1]
  4b11fc:	e7913003 	ldr	r3, [r1, r3]
  4b1200:	e0833002 	add	r3, r3, r2
  4b1204:	e30e2a60 	movw	r2, #60000	; 0xea60
  4b1208:	e1530002 	cmp	r3, r2
  4b120c:	e5843c68 	str	r3, [r4, #3176]
  4b1210:	daffff3e 	ble	4b0f10 <_ZN6Player6UpdateEi+0xb4>
  4b1214:	e2433cea 	sub	r3, r3, #59904	; 0xea00
  4b1218:	e3a01001 	mov	r1, #1	; 0x1
  4b121c:	e2433060 	sub	r3, r3, #96	; 0x60
  4b1220:	e5843c68 	str	r3, [r4, #3176]
  4b1224:	e59f313c 	ldr	r3, [pc, #316]	; 4b1368 <_ZN6Player6UpdateEi+0x50c>
  4b1228:	e7950003 	ldr	r0, [r5, r3]
  4b122c:	ebfeb64d 	bl	45eb68 <_ZN18AchievementManager19recordTimeSprintingEi>
  4b1230:	eaffff36 	b	4b0f10 <_ZN6Player6UpdateEi+0xb4>
  4b1234:	eef57ac0 	fcmpezs	s15
  4b1238:	eef1fa10 	fmstat
  4b123c:	daffff5b 	ble	4b0fb0 <_ZN6Player6UpdateEi+0x154>
  4b1240:	ee171a90 	fmrs	r1, s15
  4b1244:	e1a00004 	mov	r0, r4
  4b1248:	e3a02000 	mov	r2, #0	; 0x0
  4b124c:	eb0010b5 	bl	4b5528 <_ZN6Player20addDistanceTravelledEfi>
  4b1250:	eaffff56 	b	4b0fb0 <_ZN6Player6UpdateEi+0x154>
  4b1254:	e3530000 	cmp	r3, #0	; 0x0
  4b1258:	1affff18 	bne	4b0ec0 <_ZN6Player6UpdateEi+0x64>
  4b125c:	e3a08a01 	mov	r8, #4096	; 0x1000
  4b1260:	e3a09000 	mov	r9, #0	; 0x0
  4b1264:	e0002008 	and	r2, r0, r8
  4b1268:	e0013009 	and	r3, r1, r9
  4b126c:	e3520a01 	cmp	r2, #4096	; 0x1000
  4b1270:	0a000080 	beq	4b1478 <_ZN6Player6UpdateEi+0x61c>
  4b1274:	e5943000 	ldr	r3, [r4]
  4b1278:	e1a00004 	mov	r0, r4
  4b127c:	e1a0e00f 	mov	lr, pc
  4b1280:	e593f184 	ldr	pc, [r3, #388]
  4b1284:	e3500000 	cmp	r0, #0	; 0x0
  4b1288:	1affff0c 	bne	4b0ec0 <_ZN6Player6UpdateEi+0x64>
  4b128c:	eaffff0f 	b	4b0ed0 <_ZN6Player6UpdateEi+0x74>
  4b1290:	e3510001 	cmp	r1, #1	; 0x1
  4b1294:	1affff73 	bne	4b1068 <_ZN6Player6UpdateEi+0x20c>
  4b1298:	eaffff76 	b	4b1078 <_ZN6Player6UpdateEi+0x21c>
  4b129c:	e59f20ac 	ldr	r2, [pc, #172]	; 4b1350 <_ZN6Player6UpdateEi+0x4f4>
  4b12a0:	e3a0c000 	mov	ip, #0	; 0x0
  4b12a4:	e3a08001 	mov	r8, #1	; 0x1
  4b12a8:	e5c3c000 	strb	ip, [r3]
  4b12ac:	e7957002 	ldr	r7, [r5, r2]
  4b12b0:	e59f209c 	ldr	r2, [pc, #156]	; 4b1354 <_ZN6Player6UpdateEi+0x4f8>
  4b12b4:	e5970000 	ldr	r0, [r7]
  4b12b8:	e7951002 	ldr	r1, [r5, r2]
  4b12bc:	e59f2094 	ldr	r2, [pc, #148]	; 4b1358 <_ZN6Player6UpdateEi+0x4fc>
  4b12c0:	e5c18000 	strb	r8, [r1]
  4b12c4:	e7952002 	ldr	r2, [r5, r2]
  4b12c8:	e5c28000 	strb	r8, [r2]
  4b12cc:	eb001ed5 	bl	4b8e28 <_ZN6Player15grenadeReleasedEv>
  4b12d0:	ebfb6608 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b12d4:	e1a01008 	mov	r1, r8
  4b12d8:	ebfdcc94 	bl	424530 <_ZN11CHudManager18toggleAttackButtonEb>
  4b12dc:	e5978000 	ldr	r8, [r7]
  4b12e0:	e5943000 	ldr	r3, [r4]
  4b12e4:	e1a00004 	mov	r0, r4
  4b12e8:	e5982000 	ldr	r2, [r8]
  4b12ec:	e5927120 	ldr	r7, [r2, #288]
  4b12f0:	e1a0e00f 	mov	lr, pc
  4b12f4:	e593f164 	ldr	pc, [r3, #356]
  4b12f8:	ebfe6287 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  4b12fc:	e1a01000 	mov	r1, r0
  4b1300:	e1a00008 	mov	r0, r8
  4b1304:	e12fff37 	blx	r7
  4b1308:	e5943000 	ldr	r3, [r4]
  4b130c:	e1a00004 	mov	r0, r4
  4b1310:	e1a0e00f 	mov	lr, pc
  4b1314:	e593f164 	ldr	pc, [r3, #356]
  4b1318:	ebfe63ce 	bl	44a258 <_ZN6Weapon4hideEv>
  4b131c:	eaffff3d 	b	4b1018 <_ZN6Player6UpdateEi+0x1bc>
  4b1320:	e3a03000 	mov	r3, #0	; 0x0
  4b1324:	e5843c64 	str	r3, [r4, #3172]
  4b1328:	e59f3038 	ldr	r3, [pc, #56]	; 4b1368 <_ZN6Player6UpdateEi+0x50c>
  4b132c:	e3a01001 	mov	r1, #1	; 0x1
  4b1330:	e7950003 	ldr	r0, [r5, r3]
  4b1334:	ebfeb608 	bl	45eb5c <_ZN18AchievementManager17recordTimeInCoverEi>
  4b1338:	eafffef0 	b	4b0f00 <_ZN6Player6UpdateEi+0xa4>
  4b133c:	43960000 	.word	0x43960000
  4b1340:	009d4630 	.word	0x009d4630
  4b1344:	000047e0 	.word	0x000047e0
  4b1348:	00003768 	.word	0x00003768
  4b134c:	00889c6c 	.word	0x00889c6c
  4b1350:	00003748 	.word	0x00003748
  4b1354:	000029d4 	.word	0x000029d4
  4b1358:	00002344 	.word	0x00002344
  4b135c:	00878944 	.word	0x00878944
  4b1360:	0089362c 	.word	0x0089362c
  4b1364:	00878978 	.word	0x00878978
  4b1368:	00001670 	.word	0x00001670
  4b136c:	00000000 	.word	0x00000000
  4b1370:	e3530000 	cmp	r3, #0	; 0x0
  4b1374:	1affff4d 	bne	4b10b0 <_ZN6Player6UpdateEi+0x254>
  4b1378:	e5d43554 	ldrb	r3, [r4, #1364]
  4b137c:	e3530000 	cmp	r3, #0	; 0x0
  4b1380:	0a000007 	beq	4b13a4 <_ZN6Player6UpdateEi+0x548>
  4b1384:	e59435ac 	ldr	r3, [r4, #1452]
  4b1388:	e3530000 	cmp	r3, #0	; 0x0
  4b138c:	0a000004 	beq	4b13a4 <_ZN6Player6UpdateEi+0x548>
  4b1390:	e5d3203a 	ldrb	r2, [r3, #58]
  4b1394:	e3520000 	cmp	r2, #0	; 0x0
  4b1398:	05933020 	ldreq	r3, [r3, #32]
  4b139c:	059330a4 	ldreq	r3, [r3, #164]
  4b13a0:	0583200c 	streq	r2, [r3, #12]
  4b13a4:	e3a03000 	mov	r3, #0	; 0x0
  4b13a8:	e3a02001 	mov	r2, #1	; 0x1
  4b13ac:	ed5f7a12 	flds	s15, [pc, #-72]
  4b13b0:	e5c42557 	strb	r2, [r4, #1367]
  4b13b4:	e5c435b0 	strb	r3, [r4, #1456]
  4b13b8:	e3a02004 	mov	r2, #4	; 0x4
  4b13bc:	e5c43554 	strb	r3, [r4, #1364]
  4b13c0:	e584255c 	str	r2, [r4, #1372]
  4b13c4:	e3e02000 	mvn	r2, #0	; 0x0
  4b13c8:	e5c43558 	strb	r3, [r4, #1368]
  4b13cc:	e5842560 	str	r2, [r4, #1376]
  4b13d0:	ee172a90 	fmrs	r2, s15
  4b13d4:	e5c43559 	strb	r3, [r4, #1369]
  4b13d8:	e5842564 	str	r2, [r4, #1380]
  4b13dc:	e58435ac 	str	r3, [r4, #1452]
  4b13e0:	eaffff36 	b	4b10c0 <_ZN6Player6UpdateEi+0x264>
  4b13e4:	eef77a00 	fconsts	s15, #112
  4b13e8:	e3a03000 	mov	r3, #0	; 0x0
  4b13ec:	e5cd3054 	strb	r3, [sp, #84]
  4b13f0:	e594202c 	ldr	r2, [r4, #44]
  4b13f4:	ed927a02 	flds	s14, [r2, #8]
  4b13f8:	ee777a27 	fadds	s15, s14, s15
  4b13fc:	ed9d7a13 	flds	s14, [sp, #76]
  4b1400:	eeb47ae7 	fcmpes	s14, s15
  4b1404:	eef1fa10 	fmstat
  4b1408:	c5c43b0d 	strbgt	r3, [r4, #2829]
  4b140c:	eaffff72 	b	4b11dc <_ZN6Player6UpdateEi+0x380>
  4b1410:	e1a00004 	mov	r0, r4
  4b1414:	ebfffaec 	bl	4affcc <_ZN6Player9updateHUDEv>
  4b1418:	eafffef5 	b	4b0ff4 <_ZN6Player6UpdateEi+0x198>
  4b141c:	e3510000 	cmp	r1, #0	; 0x0
  4b1420:	0affff14 	beq	4b1078 <_ZN6Player6UpdateEi+0x21c>
  4b1424:	eaffff03 	b	4b1038 <_ZN6Player6UpdateEi+0x1dc>
  4b1428:	e3530000 	cmp	r3, #0	; 0x0
  4b142c:	1afffec2 	bne	4b0f3c <_ZN6Player6UpdateEi+0xe0>
  4b1430:	eafffede 	b	4b0fb0 <_ZN6Player6UpdateEi+0x154>
  4b1434:	e3510000 	cmp	r1, #0	; 0x0
  4b1438:	0affff0e 	beq	4b1078 <_ZN6Player6UpdateEi+0x21c>
  4b143c:	eaffff03 	b	4b1050 <_ZN6Player6UpdateEi+0x1f4>
  4b1440:	e51f00ec 	ldr	r0, [pc, #-236]	; 4b135c <_ZN6Player6UpdateEi+0x500>
  4b1444:	e3a010a6 	mov	r1, #166	; 0xa6
  4b1448:	e51f20f0 	ldr	r2, [pc, #-240]	; 4b1360 <_ZN6Player6UpdateEi+0x504>
  4b144c:	e51f30f0 	ldr	r3, [pc, #-240]	; 4b1364 <_ZN6Player6UpdateEi+0x508>
  4b1450:	e08f0000 	add	r0, pc, r0
  4b1454:	e08f2002 	add	r2, pc, r2
  4b1458:	e08f3003 	add	r3, pc, r3
  4b145c:	ebfaffc7 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4b1460:	e5943024 	ldr	r3, [r4, #36]
  4b1464:	eaffff2e 	b	4b1124 <_ZN6Player6UpdateEi+0x2c8>
  4b1468:	e51f3108 	ldr	r3, [pc, #-264]	; 4b1368 <_ZN6Player6UpdateEi+0x50c>
  4b146c:	e7950003 	ldr	r0, [r5, r3]
  4b1470:	ebfebc26 	bl	460510 <_ZN18AchievementManager17recordWantedLevelEi>
  4b1474:	eafffe95 	b	4b0ed0 <_ZN6Player6UpdateEi+0x74>
  4b1478:	e3530000 	cmp	r3, #0	; 0x0
  4b147c:	0afffe8f 	beq	4b0ec0 <_ZN6Player6UpdateEi+0x64>
  4b1480:	eaffff7b 	b	4b1274 <_ZN6Player6UpdateEi+0x418>
  4b1484:	e7952006 	ldr	r2, [r5, r6]
  4b1488:	e3073af4 	movw	r3, #31476	; 0x7af4
  4b148c:	e3403001 	movt	r3, #1	; 0x1
  4b1490:	e5922000 	ldr	r2, [r2]
  4b1494:	e7920003 	ldr	r0, [r2, r3]
  4b1498:	ebfe340d 	bl	43e4d4 <_ZN15CControlManager14isInTransitionEv>
  4b149c:	e3500000 	cmp	r0, #0	; 0x0
  4b14a0:	1afffef4 	bne	4b1078 <_ZN6Player6UpdateEi+0x21c>
  4b14a4:	e1a00004 	mov	r0, r4
  4b14a8:	ebfff9d8 	bl	4afc10 <_ZN6Player16updateLockTargetEv>
  4b14ac:	eafffef1 	b	4b1078 <_ZN6Player6UpdateEi+0x21c>
