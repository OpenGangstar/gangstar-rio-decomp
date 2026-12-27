/* _ZN6Player9updateHUDEv
 * Player::updateHUD()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19031
 * Address: 0x004affcc  Size: 0xc04
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 19031
 * Status: analysis listing
 */

004affcc <_ZN6Player9updateHUDEv>:
  4affcc:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4affd0:	ed2d8b02 	vstmdb	sp!, {d8}
  4affd4:	e5d0377e 	ldrb	r3, [r0, #1918]
  4affd8:	e59f58b0 	ldr	r5, [pc, #2224]	; 4b0890 <_ZN6Player9updateHUDEv+0x8c4>
  4affdc:	e24dd07c 	sub	sp, sp, #124	; 0x7c
  4affe0:	e3530000 	cmp	r3, #0	; 0x0
  4affe4:	e1a04000 	mov	r4, r0
  4affe8:	e08f5005 	add	r5, pc, r5
  4affec:	1a0000ed 	bne	4b03a8 <_ZN6Player9updateHUDEv+0x3dc>
  4afff0:	e5d0377c 	ldrb	r3, [r0, #1916]
  4afff4:	e3530000 	cmp	r3, #0	; 0x0
  4afff8:	1a0000ea 	bne	4b03a8 <_ZN6Player9updateHUDEv+0x3dc>
  4afffc:	ebfb6abd 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b0000:	ebfdc974 	bl	4225d8 <_ZN11CHudManager9hideGetupEv>
  4b0004:	ebfb8280 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4b0008:	e5903004 	ldr	r3, [r0, #4]
  4b000c:	e3530000 	cmp	r3, #0	; 0x0
  4b0010:	0a00001b 	beq	4b0084 <_ZN6Player9updateHUDEv+0xb8>
  4b0014:	e5946b64 	ldr	r6, [r4, #2916]
  4b0018:	e3560002 	cmp	r6, #2	; 0x2
  4b001c:	0a00020d 	beq	4b0858 <_ZN6Player9updateHUDEv+0x88c>
  4b0020:	e3560003 	cmp	r6, #3	; 0x3
  4b0024:	0a000166 	beq	4b05c4 <_ZN6Player9updateHUDEv+0x5f8>
  4b0028:	e3560001 	cmp	r6, #1	; 0x1
  4b002c:	0a000159 	beq	4b0598 <_ZN6Player9updateHUDEv+0x5cc>
  4b0030:	e5943000 	ldr	r3, [r4]
  4b0034:	e1a00004 	mov	r0, r4
  4b0038:	e1a0e00f 	mov	lr, pc
  4b003c:	e593f164 	ldr	pc, [r3, #356]
  4b0040:	ebfe6735 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  4b0044:	e350001b 	cmp	r0, #27	; 0x1b
  4b0048:	0a000219 	beq	4b08b4 <_ZN6Player9updateHUDEv+0x8e8>
  4b004c:	e5943000 	ldr	r3, [r4]
  4b0050:	e1a00004 	mov	r0, r4
  4b0054:	e1a0e00f 	mov	lr, pc
  4b0058:	e593f164 	ldr	pc, [r3, #356]
  4b005c:	ebfe672e 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  4b0060:	e3500007 	cmp	r0, #7	; 0x7
  4b0064:	0a000224 	beq	4b08fc <_ZN6Player9updateHUDEv+0x930>
  4b0068:	e5943000 	ldr	r3, [r4]
  4b006c:	e1a00004 	mov	r0, r4
  4b0070:	e1a0e00f 	mov	lr, pc
  4b0074:	e593f164 	ldr	pc, [r3, #356]
  4b0078:	ebfe6727 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  4b007c:	e3500012 	cmp	r0, #18	; 0x12
  4b0080:	0a00022f 	beq	4b0944 <_ZN6Player9updateHUDEv+0x978>
  4b0084:	e5d4377e 	ldrb	r3, [r4, #1918]
  4b0088:	e3530000 	cmp	r3, #0	; 0x0
  4b008c:	1a000002 	bne	4b009c <_ZN6Player9updateHUDEv+0xd0>
  4b0090:	e5d4377d 	ldrb	r3, [r4, #1917]
  4b0094:	e3530000 	cmp	r3, #0	; 0x0
  4b0098:	0a00012f 	beq	4b055c <_ZN6Player9updateHUDEv+0x590>
  4b009c:	ebfb6a95 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b00a0:	e3a01000 	mov	r1, #0	; 0x0
  4b00a4:	ebfdca29 	bl	422950 <_ZN11CHudManager10hideSprintEb>
  4b00a8:	ebfb6a92 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b00ac:	e5943770 	ldr	r3, [r4, #1904]
  4b00b0:	e3530000 	cmp	r3, #0	; 0x0
  4b00b4:	e1a06000 	mov	r6, r0
  4b00b8:	0a0000c8 	beq	4b03e0 <_ZN6Player9updateHUDEv+0x414>
  4b00bc:	e5943b90 	ldr	r3, [r4, #2960]
  4b00c0:	e3530000 	cmp	r3, #0	; 0x0
  4b00c4:	0a00002f 	beq	4b0188 <_ZN6Player9updateHUDEv+0x1bc>
  4b00c8:	e1a01003 	mov	r1, r3
  4b00cc:	e28d006c 	add	r0, sp, #108	; 0x6c
  4b00d0:	e5933000 	ldr	r3, [r3]
  4b00d4:	e1a0e00f 	mov	lr, pc
  4b00d8:	e593f06c 	ldr	pc, [r3, #108]
  4b00dc:	e28d0060 	add	r0, sp, #96	; 0x60
  4b00e0:	e1a01004 	mov	r1, r4
  4b00e4:	e5943000 	ldr	r3, [r4]
  4b00e8:	e1a0e00f 	mov	lr, pc
  4b00ec:	e593f06c 	ldr	pc, [r3, #108]
  4b00f0:	ed9d7a1c 	flds	s14, [sp, #112]
  4b00f4:	eddd7a19 	flds	s15, [sp, #100]
  4b00f8:	ee777a67 	fsubs	s15, s14, s15
  4b00fc:	ed9d7a1b 	flds	s14, [sp, #108]
  4b0100:	e5943770 	ldr	r3, [r4, #1904]
  4b0104:	e28d0054 	add	r0, sp, #84	; 0x54
  4b0108:	e1a01003 	mov	r1, r3
  4b010c:	e5933000 	ldr	r3, [r3]
  4b0110:	ee278aa7 	fmuls	s16, s15, s15
  4b0114:	eddd7a18 	flds	s15, [sp, #96]
  4b0118:	ee777a67 	fsubs	s15, s14, s15
  4b011c:	ed9d7a1d 	flds	s14, [sp, #116]
  4b0120:	ee078aa7 	fmacs	s16, s15, s15
  4b0124:	eddd7a1a 	flds	s15, [sp, #104]
  4b0128:	ee777a67 	fsubs	s15, s14, s15
  4b012c:	ee078aa7 	fmacs	s16, s15, s15
  4b0130:	e1a0e00f 	mov	lr, pc
  4b0134:	e593f06c 	ldr	pc, [r3, #108]
  4b0138:	e5943000 	ldr	r3, [r4]
  4b013c:	e28d0048 	add	r0, sp, #72	; 0x48
  4b0140:	e1a01004 	mov	r1, r4
  4b0144:	e1a0e00f 	mov	lr, pc
  4b0148:	e593f06c 	ldr	pc, [r3, #108]
  4b014c:	ed9d7a16 	flds	s14, [sp, #88]
  4b0150:	eddd7a13 	flds	s15, [sp, #76]
  4b0154:	eddd6a15 	flds	s13, [sp, #84]
  4b0158:	ee777a67 	fsubs	s15, s14, s15
  4b015c:	ed9d7a12 	flds	s14, [sp, #72]
  4b0160:	ee677aa7 	fmuls	s15, s15, s15
  4b0164:	ee367ac7 	fsubs	s14, s13, s14
  4b0168:	eddd6a17 	flds	s13, [sp, #92]
  4b016c:	ee477a07 	fmacs	s15, s14, s14
  4b0170:	ed9d7a14 	flds	s14, [sp, #80]
  4b0174:	ee367ac7 	fsubs	s14, s13, s14
  4b0178:	ee477a07 	fmacs	s15, s14, s14
  4b017c:	eeb48ae7 	fcmpes	s16, s15
  4b0180:	eef1fa10 	fmstat
  4b0184:	da000095 	ble	4b03e0 <_ZN6Player9updateHUDEv+0x414>
  4b0188:	e1a00006 	mov	r0, r6
  4b018c:	e3a07000 	mov	r7, #0	; 0x0
  4b0190:	ebfdc8b9 	bl	42247c <_ZN11CHudManager7nearCarEv>
  4b0194:	e1a00006 	mov	r0, r6
  4b0198:	ebfdc959 	bl	422704 <_ZNK11CHudManager10isNearShopEv>
  4b019c:	e3500000 	cmp	r0, #0	; 0x0
  4b01a0:	1a00024b 	bne	4b0ad4 <_ZN6Player9updateHUDEv+0xb08>
  4b01a4:	e3570000 	cmp	r7, #0	; 0x0
  4b01a8:	0a0000b6 	beq	4b0488 <_ZN6Player9updateHUDEv+0x4bc>
  4b01ac:	e5941b94 	ldr	r1, [r4, #2964]
  4b01b0:	e3510000 	cmp	r1, #0	; 0x0
  4b01b4:	0a0000b3 	beq	4b0488 <_ZN6Player9updateHUDEv+0x4bc>
  4b01b8:	e1a00006 	mov	r0, r6
  4b01bc:	e3a07000 	mov	r7, #0	; 0x0
  4b01c0:	ebfdc911 	bl	42260c <_ZN11CHudManager19nearSwappableWeaponEP4Item>
  4b01c4:	e1a00006 	mov	r0, r6
  4b01c8:	ebfdc971 	bl	422794 <_ZNK11CHudManager10isNearItemEv>
  4b01cc:	e3500000 	cmp	r0, #0	; 0x0
  4b01d0:	1a000247 	bne	4b0af4 <_ZN6Player9updateHUDEv+0xb28>
  4b01d4:	e3570000 	cmp	r7, #0	; 0x0
  4b01d8:	0a0000d8 	beq	4b0540 <_ZN6Player9updateHUDEv+0x574>
  4b01dc:	e5943cd0 	ldr	r3, [r4, #3280]
  4b01e0:	e3530000 	cmp	r3, #0	; 0x0
  4b01e4:	0a0000d5 	beq	4b0540 <_ZN6Player9updateHUDEv+0x574>
  4b01e8:	e1a00006 	mov	r0, r6
  4b01ec:	e5931008 	ldr	r1, [r3, #8]
  4b01f0:	ebfdc9a0 	bl	422878 <_ZN11CHudManager18setInteractionIconEi>
  4b01f4:	e1a00006 	mov	r0, r6
  4b01f8:	ebfdc97a 	bl	4227e8 <_ZN11CHudManager15nearInteractionEv>
  4b01fc:	e1a00004 	mov	r0, r4
  4b0200:	eb02e59e 	bl	569880 <_ZNK9Character9isInWaterEv>
  4b0204:	e3500000 	cmp	r0, #0	; 0x0
  4b0208:	1a000005 	bne	4b0224 <_ZN6Player9updateHUDEv+0x258>
  4b020c:	e5d43623 	ldrb	r3, [r4, #1571]
  4b0210:	e3530000 	cmp	r3, #0	; 0x0
  4b0214:	1a000002 	bne	4b0224 <_ZN6Player9updateHUDEv+0x258>
  4b0218:	e5d43624 	ldrb	r3, [r4, #1572]
  4b021c:	e3530000 	cmp	r3, #0	; 0x0
  4b0220:	0a0001d3 	beq	4b0974 <_ZN6Player9updateHUDEv+0x9a8>
  4b0224:	e5d43554 	ldrb	r3, [r4, #1364]
  4b0228:	e3530000 	cmp	r3, #0	; 0x0
  4b022c:	0a00015c 	beq	4b07a4 <_ZN6Player9updateHUDEv+0x7d8>
  4b0230:	ebfb6a30 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b0234:	e5d41554 	ldrb	r1, [r4, #1364]
  4b0238:	ebfdc8b3 	bl	42250c <_ZN11CHudManager9nearCoverEb>
  4b023c:	e5946884 	ldr	r6, [r4, #2180]
  4b0240:	e3560000 	cmp	r6, #0	; 0x0
  4b0244:	0a000009 	beq	4b0270 <_ZN6Player9updateHUDEv+0x2a4>
  4b0248:	e30038b8 	movw	r3, #2232	; 0x8b8
  4b024c:	e3a00c01 	mov	r0, #256	; 0x100
  4b0250:	e3a01000 	mov	r1, #0	; 0x0
  4b0254:	e3a06000 	mov	r6, #0	; 0x0
  4b0258:	e18480d3 	ldrd	r8, [r4, r3]
  4b025c:	e0082000 	and	r2, r8, r0
  4b0260:	e0093001 	and	r3, r9, r1
  4b0264:	e3520c01 	cmp	r2, #256	; 0x100
  4b0268:	0a0000e8 	beq	4b0610 <_ZN6Player9updateHUDEv+0x644>
  4b026c:	e6ef6076 	uxtb	r6, r6
  4b0270:	e1a00004 	mov	r0, r4
  4b0274:	eb038814 	bl	5922cc <_ZNK9Character10isInTurretEv>
  4b0278:	e30038b8 	movw	r3, #2232	; 0x8b8
  4b027c:	e3a01000 	mov	r1, #0	; 0x0
  4b0280:	e18480d3 	ldrd	r8, [r4, r3]
  4b0284:	e0093001 	and	r3, r9, r1
  4b0288:	e1a0a000 	mov	sl, r0
  4b028c:	e3a00c01 	mov	r0, #256	; 0x100
  4b0290:	e0082000 	and	r2, r8, r0
  4b0294:	e3520c01 	cmp	r2, #256	; 0x100
  4b0298:	0a0000d6 	beq	4b05f8 <_ZN6Player9updateHUDEv+0x62c>
  4b029c:	e3a09000 	mov	r9, #0	; 0x0
  4b02a0:	e1a00004 	mov	r0, r4
  4b02a4:	eb032548 	bl	5797cc <_ZNK9Character9canAttackEv>
  4b02a8:	e1a0b000 	mov	fp, r0
  4b02ac:	e1a00004 	mov	r0, r4
  4b02b0:	eb00186e 	bl	4b6470 <_ZN6Player18showWeaponSelectorEv>
  4b02b4:	e1a08000 	mov	r8, r0
  4b02b8:	ebfb82d9 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  4b02bc:	e1a01004 	mov	r1, r4
  4b02c0:	ebfe7517 	bl	44d724 <_ZN13WeaponManager10hasGrenadeEP9Character>
  4b02c4:	e58d0008 	str	r0, [sp, #8]
  4b02c8:	e1a00004 	mov	r0, r4
  4b02cc:	e5943000 	ldr	r3, [r4]
  4b02d0:	e1a0e00f 	mov	lr, pc
  4b02d4:	e593f164 	ldr	pc, [r3, #356]
  4b02d8:	e3560000 	cmp	r6, #0	; 0x0
  4b02dc:	e1a07000 	mov	r7, r0
  4b02e0:	0a0000cd 	beq	4b061c <_ZN6Player9updateHUDEv+0x650>
  4b02e4:	e5943000 	ldr	r3, [r4]
  4b02e8:	e1a00004 	mov	r0, r4
  4b02ec:	e1a0e00f 	mov	lr, pc
  4b02f0:	e593f140 	ldr	pc, [r3, #320]
  4b02f4:	e59027d0 	ldr	r2, [r0, #2000]
  4b02f8:	e1a03000 	mov	r3, r0
  4b02fc:	e3520000 	cmp	r2, #0	; 0x0
  4b0300:	da0001ef 	ble	4b0ac4 <_ZN6Player9updateHUDEv+0xaf8>
  4b0304:	e59027dc 	ldr	r2, [r0, #2012]
  4b0308:	e5920000 	ldr	r0, [r2]
  4b030c:	e3500000 	cmp	r0, #0	; 0x0
  4b0310:	0a0001eb 	beq	4b0ac4 <_ZN6Player9updateHUDEv+0xaf8>
  4b0314:	e58d3000 	str	r3, [sp]
  4b0318:	ebfc6dbf 	bl	3cba1c <_ZNK11LevelObject7isActorEv>
  4b031c:	e59d3000 	ldr	r3, [sp]
  4b0320:	e3500000 	cmp	r0, #0	; 0x0
  4b0324:	058d0014 	streq	r0, [sp, #20]
  4b0328:	13a02001 	movne	r2, #1	; 0x1
  4b032c:	03a02001 	moveq	r2, #1	; 0x1
  4b0330:	158d2010 	strne	r2, [sp, #16]
  4b0334:	058d2010 	streq	r2, [sp, #16]
  4b0338:	158d2014 	strne	r2, [sp, #20]
  4b033c:	e5d3270c 	ldrb	r2, [r3, #1804]
  4b0340:	e58d2004 	str	r2, [sp, #4]
  4b0344:	e5d334f4 	ldrb	r3, [r3, #1268]
  4b0348:	e58d300c 	str	r3, [sp, #12]
  4b034c:	ebfb69e9 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b0350:	e1a01009 	mov	r1, r9
  4b0354:	ebfdd0d9 	bl	4246c0 <_ZN11CHudManager20toggleDrivingButtonsEb>
  4b0358:	e3590000 	cmp	r9, #0	; 0x0
  4b035c:	0a000128 	beq	4b0804 <_ZN6Player9updateHUDEv+0x838>
  4b0360:	e59d3004 	ldr	r3, [sp, #4]
  4b0364:	e3530000 	cmp	r3, #0	; 0x0
  4b0368:	0a000194 	beq	4b09c0 <_ZN6Player9updateHUDEv+0x9f4>
  4b036c:	ebfb69e1 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b0370:	e3a01001 	mov	r1, #1	; 0x1
  4b0374:	ebfdd0b8 	bl	42465c <_ZN11CHudManager15toggleCarButtonEb>
  4b0378:	ebfb69de 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b037c:	e59d200c 	ldr	r2, [sp, #12]
  4b0380:	e3520000 	cmp	r2, #0	; 0x0
  4b0384:	1a000109 	bne	4b07b0 <_ZN6Player9updateHUDEv+0x7e4>
  4b0388:	e59d3004 	ldr	r3, [sp, #4]
  4b038c:	e3530000 	cmp	r3, #0	; 0x0
  4b0390:	1a00017e 	bne	4b0990 <_ZN6Player9updateHUDEv+0x9c4>
  4b0394:	e3a01001 	mov	r1, #1	; 0x1
  4b0398:	ebfdd3c4 	bl	4252b0 <_ZN11CHudManager16toggleVehicleBarEb>
  4b039c:	ebfb69d5 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b03a0:	e59d1004 	ldr	r1, [sp, #4]
  4b03a4:	ea000105 	b	4b07c0 <_ZN6Player9updateHUDEv+0x7f4>
  4b03a8:	e5d4377d 	ldrb	r3, [r4, #1917]
  4b03ac:	e3530000 	cmp	r3, #0	; 0x0
  4b03b0:	1affff11 	bne	4afffc <_ZN6Player9updateHUDEv+0x30>
  4b03b4:	e5943778 	ldr	r3, [r4, #1912]
  4b03b8:	e3530000 	cmp	r3, #0	; 0x0
  4b03bc:	1affff0e 	bne	4afffc <_ZN6Player9updateHUDEv+0x30>
  4b03c0:	e59f64cc 	ldr	r6, [pc, #1228]	; 4b0894 <_ZN6Player9updateHUDEv+0x8c8>
  4b03c4:	e7953006 	ldr	r3, [r5, r6]
  4b03c8:	e5d37000 	ldrb	r7, [r3]
  4b03cc:	e3570000 	cmp	r7, #0	; 0x0
  4b03d0:	0a0001cc 	beq	4b0b08 <_ZN6Player9updateHUDEv+0xb3c>
  4b03d4:	ebfb69c7 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b03d8:	ebfdc871 	bl	4225a4 <_ZN11CHudManager9showGetupEv>
  4b03dc:	eaffff08 	b	4b0004 <_ZN6Player9updateHUDEv+0x38>
  4b03e0:	e59f34b0 	ldr	r3, [pc, #1200]	; 4b0898 <_ZN6Player9updateHUDEv+0x8cc>
  4b03e4:	e7953003 	ldr	r3, [r5, r3]
  4b03e8:	e5933000 	ldr	r3, [r3]
  4b03ec:	e5937670 	ldr	r7, [r3, #1648]
  4b03f0:	e2177002 	ands	r7, r7, #2	; 0x2
  4b03f4:	1affff63 	bne	4b0188 <_ZN6Player9updateHUDEv+0x1bc>
  4b03f8:	e1a00006 	mov	r0, r6
  4b03fc:	ebfdc82a 	bl	4224ac <_ZN11CHudManager10notNearCarEv>
  4b0400:	e5943b90 	ldr	r3, [r4, #2960]
  4b0404:	e3530000 	cmp	r3, #0	; 0x0
  4b0408:	0a0001a2 	beq	4b0a98 <_ZN6Player9updateHUDEv+0xacc>
  4b040c:	e5932088 	ldr	r2, [r3, #136]
  4b0410:	e1a01003 	mov	r1, r3
  4b0414:	e28d003c 	add	r0, sp, #60	; 0x3c
  4b0418:	e5933000 	ldr	r3, [r3]
  4b041c:	e0020292 	mul	r2, r2, r2
  4b0420:	ee082a10 	fmsr	s16, r2
  4b0424:	e1a0e00f 	mov	lr, pc
  4b0428:	e593f06c 	ldr	pc, [r3, #108]
  4b042c:	e5943000 	ldr	r3, [r4]
  4b0430:	e28d0030 	add	r0, sp, #48	; 0x30
  4b0434:	e1a01004 	mov	r1, r4
  4b0438:	e1a0e00f 	mov	lr, pc
  4b043c:	e593f06c 	ldr	pc, [r3, #108]
  4b0440:	ed9d7a10 	flds	s14, [sp, #64]
  4b0444:	eddd7a0d 	flds	s15, [sp, #52]
  4b0448:	ee777a67 	fsubs	s15, s14, s15
  4b044c:	eddd6a0f 	flds	s13, [sp, #60]
  4b0450:	ed9d7a0c 	flds	s14, [sp, #48]
  4b0454:	ee677aa7 	fmuls	s15, s15, s15
  4b0458:	ee367ac7 	fsubs	s14, s13, s14
  4b045c:	eddd6a11 	flds	s13, [sp, #68]
  4b0460:	ee477a07 	fmacs	s15, s14, s14
  4b0464:	ed9d7a0e 	flds	s14, [sp, #56]
  4b0468:	ee367ac7 	fsubs	s14, s13, s14
  4b046c:	ee477a07 	fmacs	s15, s14, s14
  4b0470:	eeb88ac8 	fsitos	s16, s16
  4b0474:	eeb48ae7 	fcmpes	s16, s15
  4b0478:	eef1fa10 	fmstat
  4b047c:	da0000ef 	ble	4b0840 <_ZN6Player9updateHUDEv+0x874>
  4b0480:	e1a00006 	mov	r0, r6
  4b0484:	ebfdc886 	bl	4226a4 <_ZN11CHudManager8nearShopEv>
  4b0488:	e1a00006 	mov	r0, r6
  4b048c:	ebfdc878 	bl	422674 <_ZNK11CHudManager21isNearSwappableWeaponEv>
  4b0490:	e3500000 	cmp	r0, #0	; 0x0
  4b0494:	1a000193 	bne	4b0ae8 <_ZN6Player9updateHUDEv+0xb1c>
  4b0498:	e3570000 	cmp	r7, #0	; 0x0
  4b049c:	0affff48 	beq	4b01c4 <_ZN6Player9updateHUDEv+0x1f8>
  4b04a0:	e5943b98 	ldr	r3, [r4, #2968]
  4b04a4:	e3530000 	cmp	r3, #0	; 0x0
  4b04a8:	0affff45 	beq	4b01c4 <_ZN6Player9updateHUDEv+0x1f8>
  4b04ac:	e1a00003 	mov	r0, r3
  4b04b0:	e5933000 	ldr	r3, [r3]
  4b04b4:	e1a0e00f 	mov	lr, pc
  4b04b8:	e593f118 	ldr	pc, [r3, #280]
  4b04bc:	ee070a90 	fmsr	s15, r0
  4b04c0:	eef57a40 	fcmpzs	s15
  4b04c4:	eef1fa10 	fmstat
  4b04c8:	1affff3d 	bne	4b01c4 <_ZN6Player9updateHUDEv+0x1f8>
  4b04cc:	e5943b98 	ldr	r3, [r4, #2968]
  4b04d0:	e28d0024 	add	r0, sp, #36	; 0x24
  4b04d4:	e1a01003 	mov	r1, r3
  4b04d8:	e5933000 	ldr	r3, [r3]
  4b04dc:	e1a0e00f 	mov	lr, pc
  4b04e0:	e593f06c 	ldr	pc, [r3, #108]
  4b04e4:	e5943000 	ldr	r3, [r4]
  4b04e8:	e28d0018 	add	r0, sp, #24	; 0x18
  4b04ec:	e1a01004 	mov	r1, r4
  4b04f0:	e1a0e00f 	mov	lr, pc
  4b04f4:	e593f06c 	ldr	pc, [r3, #108]
  4b04f8:	ed9d7a0a 	flds	s14, [sp, #40]
  4b04fc:	eddd7a07 	flds	s15, [sp, #28]
  4b0500:	ee777a67 	fsubs	s15, s14, s15
  4b0504:	eddd6a09 	flds	s13, [sp, #36]
  4b0508:	ed9d7a06 	flds	s14, [sp, #24]
  4b050c:	ee677aa7 	fmuls	s15, s15, s15
  4b0510:	ee367ac7 	fsubs	s14, s13, s14
  4b0514:	eddd6a0b 	flds	s13, [sp, #44]
  4b0518:	ee477a07 	fmacs	s15, s14, s14
  4b051c:	ed9d7a08 	flds	s14, [sp, #32]
  4b0520:	ee367ac7 	fsubs	s14, s13, s14
  4b0524:	ee477a07 	fmacs	s15, s14, s14
  4b0528:	ed9f7ad7 	flds	s14, [pc, #860]
  4b052c:	eef47ac7 	fcmpes	s15, s14
  4b0530:	eef1fa10 	fmstat
  4b0534:	5a000159 	bpl	4b0aa0 <_ZN6Player9updateHUDEv+0xad4>
  4b0538:	e1a00006 	mov	r0, r6
  4b053c:	ebfdc87c 	bl	422734 <_ZN11CHudManager8nearItemEv>
  4b0540:	e1a00006 	mov	r0, r6
  4b0544:	ebfdc8bf 	bl	422848 <_ZNK11CHudManager17isNearInteractionEv>
  4b0548:	e3500000 	cmp	r0, #0	; 0x0
  4b054c:	0affff2a 	beq	4b01fc <_ZN6Player9updateHUDEv+0x230>
  4b0550:	e1a00006 	mov	r0, r6
  4b0554:	ebfdc8af 	bl	422818 <_ZN11CHudManager18notNearInteractionEv>
  4b0558:	eaffff27 	b	4b01fc <_ZN6Player9updateHUDEv+0x230>
  4b055c:	e5d4377c 	ldrb	r3, [r4, #1916]
  4b0560:	e3530000 	cmp	r3, #0	; 0x0
  4b0564:	1afffecc 	bne	4b009c <_ZN6Player9updateHUDEv+0xd0>
  4b0568:	e5943000 	ldr	r3, [r4]
  4b056c:	e1a00004 	mov	r0, r4
  4b0570:	e1a0e00f 	mov	lr, pc
  4b0574:	e593f144 	ldr	pc, [r3, #324]
  4b0578:	e3500000 	cmp	r0, #0	; 0x0
  4b057c:	1afffec6 	bne	4b009c <_ZN6Player9updateHUDEv+0xd0>
  4b0580:	e5943b40 	ldr	r3, [r4, #2880]
  4b0584:	e3530000 	cmp	r3, #0	; 0x0
  4b0588:	cafffec3 	bgt	4b009c <_ZN6Player9updateHUDEv+0xd0>
  4b058c:	ebfb6959 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b0590:	ebfdc8cf 	bl	4228d4 <_ZN11CHudManager10showSprintEv>
  4b0594:	eafffec3 	b	4b00a8 <_ZN6Player9updateHUDEv+0xdc>
  4b0598:	e5d47b6a 	ldrb	r7, [r4, #2922]
  4b059c:	e3570000 	cmp	r7, #0	; 0x0
  4b05a0:	1afffea2 	bne	4b0030 <_ZN6Player9updateHUDEv+0x64>
  4b05a4:	ebfb8118 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4b05a8:	e1a03007 	mov	r3, r7
  4b05ac:	e303114c 	movw	r1, #12620	; 0x314c
  4b05b0:	e303214d 	movw	r2, #12621	; 0x314d
  4b05b4:	e5900004 	ldr	r0, [r0, #4]
  4b05b8:	eb043738 	bl	5be2a0 <_ZN16InGameTextLayout12showTutorialEiii>
  4b05bc:	e5c46b6a 	strb	r6, [r4, #2922]
  4b05c0:	eafffe9a 	b	4b0030 <_ZN6Player9updateHUDEv+0x64>
  4b05c4:	e5d46b69 	ldrb	r6, [r4, #2921]
  4b05c8:	e3560000 	cmp	r6, #0	; 0x0
  4b05cc:	1afffe97 	bne	4b0030 <_ZN6Player9updateHUDEv+0x64>
  4b05d0:	ebfb810d 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4b05d4:	e1a03006 	mov	r3, r6
  4b05d8:	e3031149 	movw	r1, #12617	; 0x3149
  4b05dc:	e303214a 	movw	r2, #12618	; 0x314a
  4b05e0:	e5900004 	ldr	r0, [r0, #4]
  4b05e4:	eb04372d 	bl	5be2a0 <_ZN16InGameTextLayout12showTutorialEiii>
  4b05e8:	e3a03001 	mov	r3, #1	; 0x1
  4b05ec:	e5946b64 	ldr	r6, [r4, #2916]
  4b05f0:	e5c43b69 	strb	r3, [r4, #2921]
  4b05f4:	eafffe8b 	b	4b0028 <_ZN6Player9updateHUDEv+0x5c>
  4b05f8:	e3530000 	cmp	r3, #0	; 0x0
  4b05fc:	1affff26 	bne	4b029c <_ZN6Player9updateHUDEv+0x2d0>
  4b0600:	e5949708 	ldr	r9, [r4, #1800]
  4b0604:	e2799001 	rsbs	r9, r9, #1	; 0x1
  4b0608:	33a09000 	movcc	r9, #0	; 0x0
  4b060c:	eaffff23 	b	4b02a0 <_ZN6Player9updateHUDEv+0x2d4>
  4b0610:	e3530000 	cmp	r3, #0	; 0x0
  4b0614:	03a06001 	moveq	r6, #1	; 0x1
  4b0618:	eaffff13 	b	4b026c <_ZN6Player9updateHUDEv+0x2a0>
  4b061c:	ebfb6935 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b0620:	e3a01001 	mov	r1, #1	; 0x1
  4b0624:	ebfdd2c3 	bl	425138 <_ZN11CHudManager24toggleConsumableSelectorEb>
  4b0628:	ebfb6932 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b062c:	e1a01006 	mov	r1, r6
  4b0630:	ebfdd2fc 	bl	425228 <_ZN11CHudManager17toggleNitroButtonEb>
  4b0634:	ebfb692f 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b0638:	e1a01006 	mov	r1, r6
  4b063c:	ebfdd2df 	bl	4251c0 <_ZN11CHudManager26toggleNitroIndicatorButtonEb>
  4b0640:	e35b0000 	cmp	fp, #0	; 0x0
  4b0644:	0a00003c 	beq	4b073c <_ZN6Player9updateHUDEv+0x770>
  4b0648:	e3570000 	cmp	r7, #0	; 0x0
  4b064c:	0a000001 	beq	4b0658 <_ZN6Player9updateHUDEv+0x68c>
  4b0650:	e1a00007 	mov	r0, r7
  4b0654:	ebfe6676 	bl	44a034 <_ZN6Weapon4showEv>
  4b0658:	ebfb6926 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b065c:	e5d43aad 	ldrb	r3, [r4, #2733]
  4b0660:	e3530000 	cmp	r3, #0	; 0x0
  4b0664:	1a00005a 	bne	4b07d4 <_ZN6Player9updateHUDEv+0x808>
  4b0668:	e59f722c 	ldr	r7, [pc, #556]	; 4b089c <_ZN6Player9updateHUDEv+0x8d0>
  4b066c:	e3560000 	cmp	r6, #0	; 0x0
  4b0670:	03a08001 	moveq	r8, #1	; 0x1
  4b0674:	e1a01008 	mov	r1, r8
  4b0678:	ebfdcfac 	bl	424530 <_ZN11CHudManager18toggleAttackButtonEb>
  4b067c:	ebfb691d 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b0680:	e7953007 	ldr	r3, [r5, r7]
  4b0684:	e5d33000 	ldrb	r3, [r3]
  4b0688:	e3530000 	cmp	r3, #0	; 0x0
  4b068c:	1a000002 	bne	4b069c <_ZN6Player9updateHUDEv+0x6d0>
  4b0690:	e59d2008 	ldr	r2, [sp, #8]
  4b0694:	e3520000 	cmp	r2, #0	; 0x0
  4b0698:	1a0000c4 	bne	4b09b0 <_ZN6Player9updateHUDEv+0x9e4>
  4b069c:	e3a01000 	mov	r1, #0	; 0x0
  4b06a0:	ebfdd23e 	bl	424fa0 <_ZN11CHudManager19toggleGrenadeButtonEb>
  4b06a4:	ebfb6913 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b06a8:	e7953007 	ldr	r3, [r5, r7]
  4b06ac:	e5d33000 	ldrb	r3, [r3]
  4b06b0:	e3530000 	cmp	r3, #0	; 0x0
  4b06b4:	1a000002 	bne	4b06c4 <_ZN6Player9updateHUDEv+0x6f8>
  4b06b8:	e59d3008 	ldr	r3, [sp, #8]
  4b06bc:	e3530000 	cmp	r3, #0	; 0x0
  4b06c0:	1a0000b7 	bne	4b09a4 <_ZN6Player9updateHUDEv+0x9d8>
  4b06c4:	e3a0a000 	mov	sl, #0	; 0x0
  4b06c8:	e1a0100a 	mov	r1, sl
  4b06cc:	ebfdd255 	bl	425028 <_ZN11CHudManager14toggleThrowBarEb>
  4b06d0:	e1a00004 	mov	r0, r4
  4b06d4:	e5943000 	ldr	r3, [r4]
  4b06d8:	e1a0e00f 	mov	lr, pc
  4b06dc:	e593f184 	ldr	pc, [r3, #388]
  4b06e0:	e3500000 	cmp	r0, #0	; 0x0
  4b06e4:	0a000011 	beq	4b0730 <_ZN6Player9updateHUDEv+0x764>
  4b06e8:	ebfb6902 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b06ec:	e3a01000 	mov	r1, #0	; 0x0
  4b06f0:	ebfdcf8e 	bl	424530 <_ZN11CHudManager18toggleAttackButtonEb>
  4b06f4:	ebfb68ff 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b06f8:	e3a01000 	mov	r1, #0	; 0x0
  4b06fc:	ebfdd227 	bl	424fa0 <_ZN11CHudManager19toggleGrenadeButtonEb>
  4b0700:	ebfb68fc 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b0704:	e3a01000 	mov	r1, #0	; 0x0
  4b0708:	ebfdd268 	bl	4250b0 <_ZN11CHudManager20toggleWeaponSelectorEb>
  4b070c:	ebfb68f9 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b0710:	e3a01000 	mov	r1, #0	; 0x0
  4b0714:	ebfdd287 	bl	425138 <_ZN11CHudManager24toggleConsumableSelectorEb>
  4b0718:	ebfb68f6 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b071c:	e3a01000 	mov	r1, #0	; 0x0
  4b0720:	ebfdd2f1 	bl	4252ec <_ZN11CHudManager15toggleHealthBarEb>
  4b0724:	ebfb68f3 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b0728:	e3a01000 	mov	r1, #0	; 0x0
  4b072c:	ebfdd23d 	bl	425028 <_ZN11CHudManager14toggleThrowBarEb>
  4b0730:	e28dd07c 	add	sp, sp, #124	; 0x7c
  4b0734:	ecbd8b02 	vldmia	sp!, {d8}
  4b0738:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4b073c:	e5d43aac 	ldrb	r3, [r4, #2732]
  4b0740:	e3530000 	cmp	r3, #0	; 0x0
  4b0744:	1a000010 	bne	4b078c <_ZN6Player9updateHUDEv+0x7c0>
  4b0748:	e5d43aad 	ldrb	r3, [r4, #2733]
  4b074c:	e3530000 	cmp	r3, #0	; 0x0
  4b0750:	1a00000d 	bne	4b078c <_ZN6Player9updateHUDEv+0x7c0>
  4b0754:	e3570000 	cmp	r7, #0	; 0x0
  4b0758:	0a000001 	beq	4b0764 <_ZN6Player9updateHUDEv+0x798>
  4b075c:	e1a00007 	mov	r0, r7
  4b0760:	ebfe66bc 	bl	44a258 <_ZN6Weapon4hideEv>
  4b0764:	ebfb68e3 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b0768:	e3a01000 	mov	r1, #0	; 0x0
  4b076c:	ebfdcf6f 	bl	424530 <_ZN11CHudManager18toggleAttackButtonEb>
  4b0770:	ebfb68e0 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b0774:	e3a01000 	mov	r1, #0	; 0x0
  4b0778:	ebfdd208 	bl	424fa0 <_ZN11CHudManager19toggleGrenadeButtonEb>
  4b077c:	ebfb68dd 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b0780:	e3a01000 	mov	r1, #0	; 0x0
  4b0784:	ebfdd227 	bl	425028 <_ZN11CHudManager14toggleThrowBarEb>
  4b0788:	eaffffd0 	b	4b06d0 <_ZN6Player9updateHUDEv+0x704>
  4b078c:	e1a00004 	mov	r0, r4
  4b0790:	eb0323ec 	bl	579748 <_ZN9Character12stopShootingEv>
  4b0794:	e3a03000 	mov	r3, #0	; 0x0
  4b0798:	e5c43aad 	strb	r3, [r4, #2733]
  4b079c:	e5c43aac 	strb	r3, [r4, #2732]
  4b07a0:	eaffffeb 	b	4b0754 <_ZN6Player9updateHUDEv+0x788>
  4b07a4:	ebfb68d3 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b07a8:	ebfdc765 	bl	422544 <_ZN11CHudManager12notNearCoverEv>
  4b07ac:	eafffea2 	b	4b023c <_ZN6Player9updateHUDEv+0x270>
  4b07b0:	e3a01000 	mov	r1, #0	; 0x0
  4b07b4:	ebfdd2bd 	bl	4252b0 <_ZN11CHudManager16toggleVehicleBarEb>
  4b07b8:	ebfb68ce 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b07bc:	e3a01001 	mov	r1, #1	; 0x1
  4b07c0:	ebfdd2c9 	bl	4252ec <_ZN11CHudManager15toggleHealthBarEb>
  4b07c4:	ebfb68cb 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b07c8:	e59d1004 	ldr	r1, [sp, #4]
  4b07cc:	ebfdd259 	bl	425138 <_ZN11CHudManager24toggleConsumableSelectorEb>
  4b07d0:	eaffff9a 	b	4b0640 <_ZN6Player9updateHUDEv+0x674>
  4b07d4:	e59f70c0 	ldr	r7, [pc, #192]	; 4b089c <_ZN6Player9updateHUDEv+0x8d0>
  4b07d8:	e7953007 	ldr	r3, [r5, r7]
  4b07dc:	e5d33000 	ldrb	r3, [r3]
  4b07e0:	e3530000 	cmp	r3, #0	; 0x0
  4b07e4:	1affffa0 	bne	4b066c <_ZN6Player9updateHUDEv+0x6a0>
  4b07e8:	e59f30b0 	ldr	r3, [pc, #176]	; 4b08a0 <_ZN6Player9updateHUDEv+0x8d4>
  4b07ec:	e7953003 	ldr	r3, [r5, r3]
  4b07f0:	e5d33000 	ldrb	r3, [r3]
  4b07f4:	e3530000 	cmp	r3, #0	; 0x0
  4b07f8:	01a08003 	moveq	r8, r3
  4b07fc:	0affff9c 	beq	4b0674 <_ZN6Player9updateHUDEv+0x6a8>
  4b0800:	eaffff99 	b	4b066c <_ZN6Player9updateHUDEv+0x6a0>
  4b0804:	ebfb68bb 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b0808:	e59d2010 	ldr	r2, [sp, #16]
  4b080c:	e3520000 	cmp	r2, #0	; 0x0
  4b0810:	0a000008 	beq	4b0838 <_ZN6Player9updateHUDEv+0x86c>
  4b0814:	e59d3014 	ldr	r3, [sp, #20]
  4b0818:	e3530000 	cmp	r3, #0	; 0x0
  4b081c:	0a000005 	beq	4b0838 <_ZN6Player9updateHUDEv+0x86c>
  4b0820:	e59f307c 	ldr	r3, [pc, #124]	; 4b08a4 <_ZN6Player9updateHUDEv+0x8d8>
  4b0824:	e7953003 	ldr	r3, [r5, r3]
  4b0828:	e5d33000 	ldrb	r3, [r3]
  4b082c:	e3530000 	cmp	r3, #0	; 0x0
  4b0830:	11a01009 	movne	r1, r9
  4b0834:	1afffece 	bne	4b0374 <_ZN6Player9updateHUDEv+0x3a8>
  4b0838:	e3a01001 	mov	r1, #1	; 0x1
  4b083c:	eafffecc 	b	4b0374 <_ZN6Player9updateHUDEv+0x3a8>
  4b0840:	e1a00006 	mov	r0, r6
  4b0844:	ebfdc7ae 	bl	422704 <_ZNK11CHudManager10isNearShopEv>
  4b0848:	e3500000 	cmp	r0, #0	; 0x0
  4b084c:	1a00008c 	bne	4b0a84 <_ZN6Player9updateHUDEv+0xab8>
  4b0850:	e3a07001 	mov	r7, #1	; 0x1
  4b0854:	eafffe54 	b	4b01ac <_ZN6Player9updateHUDEv+0x1e0>
  4b0858:	e5d46b68 	ldrb	r6, [r4, #2920]
  4b085c:	e3560000 	cmp	r6, #0	; 0x0
  4b0860:	1afffdf2 	bne	4b0030 <_ZN6Player9updateHUDEv+0x64>
  4b0864:	ebfb8068 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4b0868:	e1a03006 	mov	r3, r6
  4b086c:	e3031146 	movw	r1, #12614	; 0x3146
  4b0870:	e3032147 	movw	r2, #12615	; 0x3147
  4b0874:	e5900004 	ldr	r0, [r0, #4]
  4b0878:	eb043688 	bl	5be2a0 <_ZN16InGameTextLayout12showTutorialEiii>
  4b087c:	e3a03001 	mov	r3, #1	; 0x1
  4b0880:	e5946b64 	ldr	r6, [r4, #2916]
  4b0884:	e5c43b68 	strb	r3, [r4, #2920]
  4b0888:	eafffde4 	b	4b0020 <_ZN6Player9updateHUDEv+0x54>
  4b088c:	47afc800 	.word	0x47afc800
  4b0890:	009d54bc 	.word	0x009d54bc
  4b0894:	00002d28 	.word	0x00002d28
  4b0898:	00003748 	.word	0x00003748
  4b089c:	000045fc 	.word	0x000045fc
  4b08a0:	00002344 	.word	0x00002344
  4b08a4:	0000457c 	.word	0x0000457c
  4b08a8:	00003600 	.word	0x00003600
  4b08ac:	000047e0 	.word	0x000047e0
  4b08b0:	00000e30 	.word	0x00000e30
  4b08b4:	e5d46b6b 	ldrb	r6, [r4, #2923]
  4b08b8:	e3560000 	cmp	r6, #0	; 0x0
  4b08bc:	1afffde2 	bne	4b004c <_ZN6Player9updateHUDEv+0x80>
  4b08c0:	ebfb8051 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4b08c4:	e303114f 	movw	r1, #12623	; 0x314f
  4b08c8:	e3032150 	movw	r2, #12624	; 0x3150
  4b08cc:	e1a03006 	mov	r3, r6
  4b08d0:	e5900004 	ldr	r0, [r0, #4]
  4b08d4:	eb043671 	bl	5be2a0 <_ZN16InGameTextLayout12showTutorialEiii>
  4b08d8:	e3a03001 	mov	r3, #1	; 0x1
  4b08dc:	e1a00004 	mov	r0, r4
  4b08e0:	e5c43b6b 	strb	r3, [r4, #2923]
  4b08e4:	e5943000 	ldr	r3, [r4]
  4b08e8:	e1a0e00f 	mov	lr, pc
  4b08ec:	e593f164 	ldr	pc, [r3, #356]
  4b08f0:	ebfe6509 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  4b08f4:	e3500007 	cmp	r0, #7	; 0x7
  4b08f8:	1afffdda 	bne	4b0068 <_ZN6Player9updateHUDEv+0x9c>
  4b08fc:	e5d46b6c 	ldrb	r6, [r4, #2924]
  4b0900:	e3560000 	cmp	r6, #0	; 0x0
  4b0904:	1afffdd7 	bne	4b0068 <_ZN6Player9updateHUDEv+0x9c>
  4b0908:	ebfb803f 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4b090c:	e3a01dc5 	mov	r1, #12608	; 0x3140
  4b0910:	e3032141 	movw	r2, #12609	; 0x3141
  4b0914:	e1a03006 	mov	r3, r6
  4b0918:	e5900004 	ldr	r0, [r0, #4]
  4b091c:	eb04365f 	bl	5be2a0 <_ZN16InGameTextLayout12showTutorialEiii>
  4b0920:	e3a03001 	mov	r3, #1	; 0x1
  4b0924:	e1a00004 	mov	r0, r4
  4b0928:	e5c43b6c 	strb	r3, [r4, #2924]
  4b092c:	e5943000 	ldr	r3, [r4]
  4b0930:	e1a0e00f 	mov	lr, pc
  4b0934:	e593f164 	ldr	pc, [r3, #356]
  4b0938:	ebfe64f7 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  4b093c:	e3500012 	cmp	r0, #18	; 0x12
  4b0940:	1afffdcf 	bne	4b0084 <_ZN6Player9updateHUDEv+0xb8>
  4b0944:	e5d46b6d 	ldrb	r6, [r4, #2925]
  4b0948:	e3560000 	cmp	r6, #0	; 0x0
  4b094c:	1afffdcc 	bne	4b0084 <_ZN6Player9updateHUDEv+0xb8>
  4b0950:	ebfb802d 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4b0954:	e1a03006 	mov	r3, r6
  4b0958:	e3031143 	movw	r1, #12611	; 0x3143
  4b095c:	e3032144 	movw	r2, #12612	; 0x3144
  4b0960:	e5900004 	ldr	r0, [r0, #4]
  4b0964:	eb04364d 	bl	5be2a0 <_ZN16InGameTextLayout12showTutorialEiii>
  4b0968:	e3a03001 	mov	r3, #1	; 0x1
  4b096c:	e5c43b6d 	strb	r3, [r4, #2925]
  4b0970:	eafffdc3 	b	4b0084 <_ZN6Player9updateHUDEv+0xb8>
  4b0974:	e5943000 	ldr	r3, [r4]
  4b0978:	e1a00004 	mov	r0, r4
  4b097c:	e1a0e00f 	mov	lr, pc
  4b0980:	e593f210 	ldr	pc, [r3, #528]
  4b0984:	e3500000 	cmp	r0, #0	; 0x0
  4b0988:	1afffe28 	bne	4b0230 <_ZN6Player9updateHUDEv+0x264>
  4b098c:	eafffe24 	b	4b0224 <_ZN6Player9updateHUDEv+0x258>
  4b0990:	e1a01002 	mov	r1, r2
  4b0994:	ebfdd245 	bl	4252b0 <_ZN11CHudManager16toggleVehicleBarEb>
  4b0998:	ebfb6856 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b099c:	e3a01001 	mov	r1, #1	; 0x1
  4b09a0:	eaffff86 	b	4b07c0 <_ZN6Player9updateHUDEv+0x7f4>
  4b09a4:	e3560000 	cmp	r6, #0	; 0x0
  4b09a8:	03a0a001 	moveq	sl, #1	; 0x1
  4b09ac:	eaffff45 	b	4b06c8 <_ZN6Player9updateHUDEv+0x6fc>
  4b09b0:	e3560000 	cmp	r6, #0	; 0x0
  4b09b4:	11a0100a 	movne	r1, sl
  4b09b8:	03a01001 	moveq	r1, #1	; 0x1
  4b09bc:	eaffff37 	b	4b06a0 <_ZN6Player9updateHUDEv+0x6d4>
  4b09c0:	e5943000 	ldr	r3, [r4]
  4b09c4:	e1a00004 	mov	r0, r4
  4b09c8:	e1a0e00f 	mov	lr, pc
  4b09cc:	e593f140 	ldr	pc, [r3, #320]
  4b09d0:	e51f3130 	ldr	r3, [pc, #-304]	; 4b08a8 <_ZN6Player9updateHUDEv+0x8dc>
  4b09d4:	e7959003 	ldr	r9, [r5, r3]
  4b09d8:	e5993010 	ldr	r3, [r9, #16]
  4b09dc:	e5902050 	ldr	r2, [r0, #80]
  4b09e0:	e1a01302 	lsl	r1, r2, #6
  4b09e4:	e0412182 	sub	r2, r1, r2, lsl #3
  4b09e8:	e0833002 	add	r3, r3, r2
  4b09ec:	e5933010 	ldr	r3, [r3, #16]
  4b09f0:	e3530004 	cmp	r3, #4	; 0x4
  4b09f4:	0a00000d 	beq	4b0a30 <_ZN6Player9updateHUDEv+0xa64>
  4b09f8:	e5943000 	ldr	r3, [r4]
  4b09fc:	e1a00004 	mov	r0, r4
  4b0a00:	e1a0e00f 	mov	lr, pc
  4b0a04:	e593f140 	ldr	pc, [r3, #320]
  4b0a08:	e5993010 	ldr	r3, [r9, #16]
  4b0a0c:	e5902050 	ldr	r2, [r0, #80]
  4b0a10:	e1a01302 	lsl	r1, r2, #6
  4b0a14:	e0411182 	sub	r1, r1, r2, lsl #3
  4b0a18:	e0833001 	add	r3, r3, r1
  4b0a1c:	e5933010 	ldr	r3, [r3, #16]
  4b0a20:	e3530005 	cmp	r3, #5	; 0x5
  4b0a24:	0a000001 	beq	4b0a30 <_ZN6Player9updateHUDEv+0xa64>
  4b0a28:	e3520005 	cmp	r2, #5	; 0x5
  4b0a2c:	1afffe4e 	bne	4b036c <_ZN6Player9updateHUDEv+0x3a0>
  4b0a30:	ebfb6830 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b0a34:	e1a09000 	mov	r9, r0
  4b0a38:	e1a00004 	mov	r0, r4
  4b0a3c:	eb001264 	bl	4b53d4 <_ZN6Player6decodeEv>
  4b0a40:	e5941b3c 	ldr	r1, [r4, #2876]
  4b0a44:	e1a00009 	mov	r0, r9
  4b0a48:	e3510000 	cmp	r1, #0	; 0x0
  4b0a4c:	d3a01000 	movle	r1, #0	; 0x0
  4b0a50:	c3a01001 	movgt	r1, #1	; 0x1
  4b0a54:	ebfdd1f3 	bl	425228 <_ZN11CHudManager17toggleNitroButtonEb>
  4b0a58:	ebfb6826 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b0a5c:	e1a09000 	mov	r9, r0
  4b0a60:	e1a00004 	mov	r0, r4
  4b0a64:	eb00125a 	bl	4b53d4 <_ZN6Player6decodeEv>
  4b0a68:	e5941b3c 	ldr	r1, [r4, #2876]
  4b0a6c:	e1a00009 	mov	r0, r9
  4b0a70:	e3510000 	cmp	r1, #0	; 0x0
  4b0a74:	d3a01000 	movle	r1, #0	; 0x0
  4b0a78:	c3a01001 	movgt	r1, #1	; 0x1
  4b0a7c:	ebfdd1cf 	bl	4251c0 <_ZN11CHudManager26toggleNitroIndicatorButtonEb>
  4b0a80:	eafffe39 	b	4b036c <_ZN6Player9updateHUDEv+0x3a0>
  4b0a84:	e1a00006 	mov	r0, r6
  4b0a88:	ebfdc711 	bl	4226d4 <_ZN11CHudManager11notNearShopEv>
  4b0a8c:	e5847b90 	str	r7, [r4, #2960]
  4b0a90:	e3a07001 	mov	r7, #1	; 0x1
  4b0a94:	eafffdc4 	b	4b01ac <_ZN6Player9updateHUDEv+0x1e0>
  4b0a98:	e3a07001 	mov	r7, #1	; 0x1
  4b0a9c:	eafffdbc 	b	4b0194 <_ZN6Player9updateHUDEv+0x1c8>
  4b0aa0:	e1a00006 	mov	r0, r6
  4b0aa4:	ebfdc73a 	bl	422794 <_ZNK11CHudManager10isNearItemEv>
  4b0aa8:	e3500000 	cmp	r0, #0	; 0x0
  4b0aac:	0afffdca 	beq	4b01dc <_ZN6Player9updateHUDEv+0x210>
  4b0ab0:	e1a00006 	mov	r0, r6
  4b0ab4:	ebfdc72a 	bl	422764 <_ZN11CHudManager11notNearItemEv>
  4b0ab8:	e3a03000 	mov	r3, #0	; 0x0
  4b0abc:	e5843b98 	str	r3, [r4, #2968]
  4b0ac0:	eafffdc5 	b	4b01dc <_ZN6Player9updateHUDEv+0x210>
  4b0ac4:	e3a02000 	mov	r2, #0	; 0x0
  4b0ac8:	e58d2010 	str	r2, [sp, #16]
  4b0acc:	e58d2014 	str	r2, [sp, #20]
  4b0ad0:	eafffe19 	b	4b033c <_ZN6Player9updateHUDEv+0x370>
  4b0ad4:	e1a00006 	mov	r0, r6
  4b0ad8:	ebfdc6fd 	bl	4226d4 <_ZN11CHudManager11notNearShopEv>
  4b0adc:	e3a03000 	mov	r3, #0	; 0x0
  4b0ae0:	e5843b90 	str	r3, [r4, #2960]
  4b0ae4:	eafffdae 	b	4b01a4 <_ZN6Player9updateHUDEv+0x1d8>
  4b0ae8:	e1a00006 	mov	r0, r6
  4b0aec:	ebfdc6d4 	bl	422644 <_ZN11CHudManager22notNearSwappableWeaponEv>
  4b0af0:	eafffe68 	b	4b0498 <_ZN6Player9updateHUDEv+0x4cc>
  4b0af4:	e1a00006 	mov	r0, r6
  4b0af8:	ebfdc719 	bl	422764 <_ZN11CHudManager11notNearItemEv>
  4b0afc:	e3a03000 	mov	r3, #0	; 0x0
  4b0b00:	e5843b98 	str	r3, [r4, #2968]
  4b0b04:	eafffdb2 	b	4b01d4 <_ZN6Player9updateHUDEv+0x208>
  4b0b08:	ebfb7fbf 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4b0b0c:	e5903004 	ldr	r3, [r0, #4]
  4b0b10:	e3530000 	cmp	r3, #0	; 0x0
  4b0b14:	0a00000c 	beq	4b0b4c <_ZN6Player9updateHUDEv+0xb80>
  4b0b18:	e51f3274 	ldr	r3, [pc, #-628]	; 4b08ac <_ZN6Player9updateHUDEv+0x8e0>
  4b0b1c:	e7953003 	ldr	r3, [r5, r3]
  4b0b20:	e5930000 	ldr	r0, [r3]
  4b0b24:	ebfb8381 	bl	391930 <_ZN11Application18getPowerAConnectedEv>
  4b0b28:	e3500000 	cmp	r0, #0	; 0x0
  4b0b2c:	1a000016 	bne	4b0b8c <_ZN6Player9updateHUDEv+0xbc0>
  4b0b30:	e51f7288 	ldr	r7, [pc, #-648]	; 4b08b0 <_ZN6Player9updateHUDEv+0x8e4>
  4b0b34:	e7953007 	ldr	r3, [r5, r7]
  4b0b38:	e5d38000 	ldrb	r8, [r3]
  4b0b3c:	e3580000 	cmp	r8, #0	; 0x0
  4b0b40:	0a000005 	beq	4b0b5c <_ZN6Player9updateHUDEv+0xb90>
  4b0b44:	e3a02000 	mov	r2, #0	; 0x0
  4b0b48:	e5c32000 	strb	r2, [r3]
  4b0b4c:	e7953006 	ldr	r3, [r5, r6]
  4b0b50:	e3a02001 	mov	r2, #1	; 0x1
  4b0b54:	e5c32000 	strb	r2, [r3]
  4b0b58:	eafffe1d 	b	4b03d4 <_ZN6Player9updateHUDEv+0x408>
  4b0b5c:	ebfb11f6 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  4b0b60:	ebfb1225 	bl	3753fc <_ZNK3glf3App8isXperiaEv>
  4b0b64:	e250a000 	subs	sl, r0, #0	; 0x0
  4b0b68:	0a000010 	beq	4b0bb0 <_ZN6Player9updateHUDEv+0xbe4>
  4b0b6c:	ebfb7fa6 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4b0b70:	e1a03008 	mov	r3, r8
  4b0b74:	e303113a 	movw	r1, #12602	; 0x313a
  4b0b78:	e303226f 	movw	r2, #12911	; 0x326f
  4b0b7c:	e5900004 	ldr	r0, [r0, #4]
  4b0b80:	eb0435c6 	bl	5be2a0 <_ZN16InGameTextLayout12showTutorialEiii>
  4b0b84:	e7953007 	ldr	r3, [r5, r7]
  4b0b88:	eaffffed 	b	4b0b44 <_ZN6Player9updateHUDEv+0xb78>
  4b0b8c:	ebfb7f9e 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4b0b90:	e1a03007 	mov	r3, r7
  4b0b94:	e51f72ec 	ldr	r7, [pc, #-748]	; 4b08b0 <_ZN6Player9updateHUDEv+0x8e4>
  4b0b98:	e303113a 	movw	r1, #12602	; 0x313a
  4b0b9c:	e303228b 	movw	r2, #12939	; 0x328b
  4b0ba0:	e5900004 	ldr	r0, [r0, #4]
  4b0ba4:	eb0435bd 	bl	5be2a0 <_ZN16InGameTextLayout12showTutorialEiii>
  4b0ba8:	e7953007 	ldr	r3, [r5, r7]
  4b0bac:	eaffffe4 	b	4b0b44 <_ZN6Player9updateHUDEv+0xb78>
  4b0bb0:	ebfb7f95 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4b0bb4:	e1a0300a 	mov	r3, sl
  4b0bb8:	e303113a 	movw	r1, #12602	; 0x313a
  4b0bbc:	e303213b 	movw	r2, #12603	; 0x313b
  4b0bc0:	e5900004 	ldr	r0, [r0, #4]
  4b0bc4:	eb0435b5 	bl	5be2a0 <_ZN16InGameTextLayout12showTutorialEiii>
  4b0bc8:	e7953007 	ldr	r3, [r5, r7]
  4b0bcc:	eaffffdc 	b	4b0b44 <_ZN6Player9updateHUDEv+0xb78>
