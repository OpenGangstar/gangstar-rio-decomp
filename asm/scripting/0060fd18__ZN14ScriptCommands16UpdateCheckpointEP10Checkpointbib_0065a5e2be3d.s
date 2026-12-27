/* _ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib
 * ScriptCommands::UpdateCheckpoint(Checkpoint*, bool, int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25920
 * Address: 0x0060fd18  Size: 0x5b4
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 25920
 * Status: analysis listing
 */

0060fd18 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib>:
  60fd18:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  60fd1c:	e59f559c 	ldr	r5, [pc, #1436]	; 6102c0 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x5a8>
  60fd20:	e59f659c 	ldr	r6, [pc, #1436]	; 6102c4 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x5ac>
  60fd24:	e24dd044 	sub	sp, sp, #68	; 0x44
  60fd28:	e08f5005 	add	r5, pc, r5
  60fd2c:	e1a04000 	mov	r4, r0
  60fd30:	e58d2004 	str	r2, [sp, #4]
  60fd34:	e1a07001 	mov	r7, r1
  60fd38:	e7952006 	ldr	r2, [r5, r6]
  60fd3c:	e3a0a102 	mov	sl, #-2147483648	; 0x80000000
  60fd40:	e58d3000 	str	r3, [sp]
  60fd44:	e3a0b000 	mov	fp, #0	; 0x0
  60fd48:	e5923000 	ldr	r3, [r2]
  60fd4c:	e30028b8 	movw	r2, #2232	; 0x8b8
  60fd50:	e18300d2 	ldrd	r0, [r3, r2]
  60fd54:	e000800a 	and	r8, r0, sl
  60fd58:	e001900b 	and	r9, r1, fp
  60fd5c:	e3580102 	cmp	r8, #-2147483648	; 0x80000000
  60fd60:	e1cd81f0 	strd	r8, [sp, #16]
  60fd64:	0a0000b0 	beq	61002c <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x314>
  60fd68:	e3a0a000 	mov	sl, #0	; 0x0
  60fd6c:	e3a0b001 	mov	fp, #1	; 0x1
  60fd70:	e000800a 	and	r8, r0, sl
  60fd74:	e001900b 	and	r9, r1, fp
  60fd78:	e3580000 	cmp	r8, #0	; 0x0
  60fd7c:	e1cd81f0 	strd	r8, [sp, #16]
  60fd80:	0a000006 	beq	60fda0 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x88>
  60fd84:	e5932670 	ldr	r2, [r3, #1648]
  60fd88:	e3120004 	tst	r2, #4	; 0x4
  60fd8c:	0a000008 	beq	60fdb4 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x9c>
  60fd90:	e3a08000 	mov	r8, #0	; 0x0
  60fd94:	e1a00008 	mov	r0, r8
  60fd98:	e28dd044 	add	sp, sp, #68	; 0x44
  60fd9c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  60fda0:	e3590001 	cmp	r9, #1	; 0x1
  60fda4:	0afffff9 	beq	60fd90 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x78>
  60fda8:	e5932670 	ldr	r2, [r3, #1648]
  60fdac:	e3120004 	tst	r2, #4	; 0x4
  60fdb0:	1afffff6 	bne	60fd90 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x78>
  60fdb4:	e3a0a000 	mov	sl, #0	; 0x0
  60fdb8:	e3a0b004 	mov	fp, #4	; 0x4
  60fdbc:	e000800a 	and	r8, r0, sl
  60fdc0:	e001900b 	and	r9, r1, fp
  60fdc4:	e3580000 	cmp	r8, #0	; 0x0
  60fdc8:	e1cd81f0 	strd	r8, [sp, #16]
  60fdcc:	0a000099 	beq	610038 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x320>
  60fdd0:	e3120008 	tst	r2, #8	; 0x8
  60fdd4:	1affffed 	bne	60fd90 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x78>
  60fdd8:	e5d3277c 	ldrb	r2, [r3, #1916]
  60fddc:	e3520000 	cmp	r2, #0	; 0x0
  60fde0:	1affffea 	bne	60fd90 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x78>
  60fde4:	e5d3277d 	ldrb	r2, [r3, #1917]
  60fde8:	e3520000 	cmp	r2, #0	; 0x0
  60fdec:	1affffe7 	bne	60fd90 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x78>
  60fdf0:	e5d3277e 	ldrb	r2, [r3, #1918]
  60fdf4:	e3520000 	cmp	r2, #0	; 0x0
  60fdf8:	1affffe4 	bne	60fd90 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x78>
  60fdfc:	e1a00003 	mov	r0, r3
  60fe00:	e5933000 	ldr	r3, [r3]
  60fe04:	e1a0e00f 	mov	lr, pc
  60fe08:	e593f094 	ldr	pc, [r3, #148]
  60fe0c:	e3500000 	cmp	r0, #0	; 0x0
  60fe10:	daffffde 	ble	60fd90 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x78>
  60fe14:	e7953006 	ldr	r3, [r5, r6]
  60fe18:	e5933000 	ldr	r3, [r3]
  60fe1c:	e5932884 	ldr	r2, [r3, #2180]
  60fe20:	e3520000 	cmp	r2, #0	; 0x0
  60fe24:	0a000007 	beq	60fe48 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x130>
  60fe28:	e30018b8 	movw	r1, #2232	; 0x8b8
  60fe2c:	e3a0ac01 	mov	sl, #256	; 0x100
  60fe30:	e3a0b000 	mov	fp, #0	; 0x0
  60fe34:	e18380d1 	ldrd	r8, [r3, r1]
  60fe38:	e008000a 	and	r0, r8, sl
  60fe3c:	e009100b 	and	r1, r9, fp
  60fe40:	e3500c01 	cmp	r0, #256	; 0x100
  60fe44:	0a000112 	beq	610294 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x57c>
  60fe48:	e5931778 	ldr	r1, [r3, #1912]
  60fe4c:	e3510000 	cmp	r1, #0	; 0x0
  60fe50:	1affffce 	bne	60fd90 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x78>
  60fe54:	e3520000 	cmp	r2, #0	; 0x0
  60fe58:	e1a02003 	mov	r2, r3
  60fe5c:	0a000007 	beq	60fe80 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x168>
  60fe60:	e30018b8 	movw	r1, #2232	; 0x8b8
  60fe64:	e3a0ac01 	mov	sl, #256	; 0x100
  60fe68:	e3a0b000 	mov	fp, #0	; 0x0
  60fe6c:	e18380d1 	ldrd	r8, [r3, r1]
  60fe70:	e008000a 	and	r0, r8, sl
  60fe74:	e009100b 	and	r1, r9, fp
  60fe78:	e3500c01 	cmp	r0, #256	; 0x100
  60fe7c:	0a00010c 	beq	6102b4 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x59c>
  60fe80:	e1a01002 	mov	r1, r2
  60fe84:	e5923000 	ldr	r3, [r2]
  60fe88:	e28d0034 	add	r0, sp, #52	; 0x34
  60fe8c:	e1a0e00f 	mov	lr, pc
  60fe90:	e593f06c 	ldr	pc, [r3, #108]
  60fe94:	e5943000 	ldr	r3, [r4]
  60fe98:	e28d0028 	add	r0, sp, #40	; 0x28
  60fe9c:	e1a01004 	mov	r1, r4
  60fea0:	e1a0e00f 	mov	lr, pc
  60fea4:	e593f06c 	ldr	pc, [r3, #108]
  60fea8:	ed9d7a0e 	flds	s14, [sp, #56]
  60feac:	eddd7a0b 	flds	s15, [sp, #44]
  60feb0:	ee777a67 	fsubs	s15, s14, s15
  60feb4:	eddd6a0d 	flds	s13, [sp, #52]
  60feb8:	ed9d7a0a 	flds	s14, [sp, #40]
  60febc:	e594304c 	ldr	r3, [r4, #76]
  60fec0:	e5933010 	ldr	r3, [r3, #16]
  60fec4:	e3530015 	cmp	r3, #21	; 0x15
  60fec8:	ee677aa7 	fmuls	s15, s15, s15
  60fecc:	ee367ac7 	fsubs	s14, s13, s14
  60fed0:	eddd6a0f 	flds	s13, [sp, #60]
  60fed4:	ee477a07 	fmacs	s15, s14, s14
  60fed8:	ed9d7a0c 	flds	s14, [sp, #48]
  60fedc:	ee367ac7 	fsubs	s14, s13, s14
  60fee0:	ee477a07 	fmacs	s15, s14, s14
  60fee4:	eef17ae7 	fsqrts	s15, s15
  60fee8:	0a000095 	beq	610144 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x42c>
  60feec:	ed947a22 	flds	s14, [r4, #136]
  60fef0:	eeb87ac7 	fsitos	s14, s14
  60fef4:	e5943050 	ldr	r3, [r4, #80]
  60fef8:	eeb47ae7 	fcmpes	s14, s15
  60fefc:	eef1fa10 	fmstat
  60ff00:	d3a02000 	movle	r2, #0	; 0x0
  60ff04:	c3a02001 	movgt	r2, #1	; 0x1
  60ff08:	e3530064 	cmp	r3, #100	; 0x64
  60ff0c:	0a000079 	beq	6100f8 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x3e0>
  60ff10:	e353009b 	cmp	r3, #155	; 0x9b
  60ff14:	0a000062 	beq	6100a4 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x38c>
  60ff18:	e3520000 	cmp	r2, #0	; 0x0
  60ff1c:	0a000072 	beq	6100ec <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x3d4>
  60ff20:	e795a006 	ldr	sl, [r5, r6]
  60ff24:	e59a3000 	ldr	r3, [sl]
  60ff28:	e5d32623 	ldrb	r2, [r3, #1571]
  60ff2c:	e3520000 	cmp	r2, #0	; 0x0
  60ff30:	1a00006d 	bne	6100ec <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x3d4>
  60ff34:	e5d3b668 	ldrb	fp, [r3, #1640]
  60ff38:	e35b0000 	cmp	fp, #0	; 0x0
  60ff3c:	1a00006a 	bne	6100ec <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x3d4>
  60ff40:	e3570000 	cmp	r7, #0	; 0x0
  60ff44:	1a000084 	bne	61015c <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x444>
  60ff48:	e3e0a000 	mvn	sl, #0	; 0x0
  60ff4c:	e3a08001 	mov	r8, #1	; 0x1
  60ff50:	e5d43096 	ldrb	r3, [r4, #150]
  60ff54:	e3530000 	cmp	r3, #0	; 0x0
  60ff58:	0a00003b 	beq	61004c <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x334>
  60ff5c:	e59db000 	ldr	fp, [sp]
  60ff60:	e35b0000 	cmp	fp, #0	; 0x0
  60ff64:	0a000038 	beq	61004c <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x334>
  60ff68:	e3580000 	cmp	r8, #0	; 0x0
  60ff6c:	1a000034 	bne	610044 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x32c>
  60ff70:	ebf602a5 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  60ff74:	e1a01004 	mov	r1, r4
  60ff78:	ebf91661 	bl	455904 <_ZN7MenuMgr15AddTrackingSpotEP11LevelObject>
  60ff7c:	e5d43096 	ldrb	r3, [r4, #150]
  60ff80:	e3a01001 	mov	r1, #1	; 0x1
  60ff84:	e3530000 	cmp	r3, #0	; 0x0
  60ff88:	1a000036 	bne	610068 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x350>
  60ff8c:	e3580000 	cmp	r8, #0	; 0x0
  60ff90:	0a000039 	beq	61007c <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x364>
  60ff94:	e3570000 	cmp	r7, #0	; 0x0
  60ff98:	0a000037 	beq	61007c <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x364>
  60ff9c:	e5d43094 	ldrb	r3, [r4, #148]
  60ffa0:	e3530000 	cmp	r3, #0	; 0x0
  60ffa4:	1a0000ac 	bne	61025c <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x544>
  60ffa8:	e594304c 	ldr	r3, [r4, #76]
  60ffac:	e5933010 	ldr	r3, [r3, #16]
  60ffb0:	e3530015 	cmp	r3, #21	; 0x15
  60ffb4:	0a000006 	beq	60ffd4 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x2bc>
  60ffb8:	e3530016 	cmp	r3, #22	; 0x16
  60ffbc:	0a000004 	beq	60ffd4 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x2bc>
  60ffc0:	e59f3300 	ldr	r3, [pc, #768]	; 6102c8 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x5b0>
  60ffc4:	e1a01004 	mov	r1, r4
  60ffc8:	e3a02000 	mov	r2, #0	; 0x0
  60ffcc:	e7950003 	ldr	r0, [r5, r3]
  60ffd0:	ebff3c17 	bl	5df034 <_ZN17GameObjectManager7disableEP11LevelObjectb>
  60ffd4:	ebf60311 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  60ffd8:	e3e01000 	mvn	r1, #0	; 0x0
  60ffdc:	ebfd1404 	bl	554ff4 <_ZN13ScriptManager7messageEi>
  60ffe0:	ebf6030e 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  60ffe4:	e7953006 	ldr	r3, [r5, r6]
  60ffe8:	e3e02000 	mvn	r2, #0	; 0x0
  60ffec:	e28d501c 	add	r5, sp, #28	; 0x1c
  60fff0:	e5802004 	str	r2, [r0, #4]
  60fff4:	e3a02000 	mov	r2, #0	; 0x0
  60fff8:	e5933000 	ldr	r3, [r3]
  60fffc:	e5832770 	str	r2, [r3, #1904]
  610000:	ebf884af 	bl	4312c4 <_ZN10GPSManager11getInstanceEv>
  610004:	e1a01004 	mov	r1, r4
  610008:	e5943000 	ldr	r3, [r4]
  61000c:	e1a06000 	mov	r6, r0
  610010:	e1a00005 	mov	r0, r5
  610014:	e1a0e00f 	mov	lr, pc
  610018:	e593f06c 	ldr	pc, [r3, #108]
  61001c:	e1a00006 	mov	r0, r6
  610020:	e1a01005 	mov	r1, r5
  610024:	ebf884ef 	bl	4313e8 <_ZN10GPSManager23unsetMissionDestinationERKN6glitch4core8vector3dIfEE>
  610028:	eaffff59 	b	60fd94 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x7c>
  61002c:	e3590000 	cmp	r9, #0	; 0x0
  610030:	0affff56 	beq	60fd90 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x78>
  610034:	eaffff4b 	b	60fd68 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x50>
  610038:	e3590004 	cmp	r9, #4	; 0x4
  61003c:	1affff63 	bne	60fdd0 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0xb8>
  610040:	eaffff52 	b	60fd90 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x78>
  610044:	e3570000 	cmp	r7, #0	; 0x0
  610048:	0affffc8 	beq	60ff70 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x258>
  61004c:	ebf6026e 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  610050:	e1a01004 	mov	r1, r4
  610054:	ebf91650 	bl	45599c <_ZN7MenuMgr19ReleaseTrackingSpotEP11LevelObject>
  610058:	e5d43096 	ldrb	r3, [r4, #150]
  61005c:	e3a01000 	mov	r1, #0	; 0x0
  610060:	e3530000 	cmp	r3, #0	; 0x0
  610064:	0affffc8 	beq	60ff8c <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x274>
  610068:	e1a00004 	mov	r0, r4
  61006c:	e3a02001 	mov	r2, #1	; 0x1
  610070:	ebf84124 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  610074:	e3580000 	cmp	r8, #0	; 0x0
  610078:	1affffc5 	bne	60ff94 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x27c>
  61007c:	e37a0001 	cmn	sl, #1	; 0x1
  610080:	0a000002 	beq	610090 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x378>
  610084:	ebf602e5 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  610088:	e1a0100a 	mov	r1, sl
  61008c:	ebfd13d8 	bl	554ff4 <_ZN13ScriptManager7messageEi>
  610090:	e3580000 	cmp	r8, #0	; 0x0
  610094:	0affff3e 	beq	60fd94 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x7c>
  610098:	e3570000 	cmp	r7, #0	; 0x0
  61009c:	0affff3c 	beq	60fd94 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x7c>
  6100a0:	eaffffce 	b	60ffe0 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x2c8>
  6100a4:	e7953006 	ldr	r3, [r5, r6]
  6100a8:	e5933000 	ldr	r3, [r3]
  6100ac:	e5931884 	ldr	r1, [r3, #2180]
  6100b0:	e3510000 	cmp	r1, #0	; 0x0
  6100b4:	0affff97 	beq	60ff18 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x200>
  6100b8:	e30018b8 	movw	r1, #2232	; 0x8b8
  6100bc:	e3a0ac01 	mov	sl, #256	; 0x100
  6100c0:	e3a0b000 	mov	fp, #0	; 0x0
  6100c4:	e18380d1 	ldrd	r8, [r3, r1]
  6100c8:	e008000a 	and	r0, r8, sl
  6100cc:	e009100b 	and	r1, r9, fp
  6100d0:	e3500c01 	cmp	r0, #256	; 0x100
  6100d4:	1affff8f 	bne	60ff18 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x200>
  6100d8:	e3510000 	cmp	r1, #0	; 0x0
  6100dc:	1affff8d 	bne	60ff18 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x200>
  6100e0:	e3520000 	cmp	r2, #0	; 0x0
  6100e4:	1303a01c 	movwne	sl, #12316	; 0x301c
  6100e8:	1a000000 	bne	6100f0 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x3d8>
  6100ec:	e3e0a000 	mvn	sl, #0	; 0x0
  6100f0:	e3a08000 	mov	r8, #0	; 0x0
  6100f4:	eaffff95 	b	60ff50 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x238>
  6100f8:	e7953006 	ldr	r3, [r5, r6]
  6100fc:	e5933000 	ldr	r3, [r3]
  610100:	e5931884 	ldr	r1, [r3, #2180]
  610104:	e3510000 	cmp	r1, #0	; 0x0
  610108:	0a000009 	beq	610134 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x41c>
  61010c:	e30018b8 	movw	r1, #2232	; 0x8b8
  610110:	e183a0d1 	ldrd	sl, [r3, r1]
  610114:	e1cda1f0 	strd	sl, [sp, #16]
  610118:	e3a0ac01 	mov	sl, #256	; 0x100
  61011c:	e1cd01d0 	ldrd	r0, [sp, #16]
  610120:	e3a0b000 	mov	fp, #0	; 0x0
  610124:	e000000a 	and	r0, r0, sl
  610128:	e001100b 	and	r1, r1, fp
  61012c:	e3500c01 	cmp	r0, #256	; 0x100
  610130:	0a000046 	beq	610250 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x538>
  610134:	e3520000 	cmp	r2, #0	; 0x0
  610138:	1303a01b 	movwne	sl, #12315	; 0x301b
  61013c:	03e0a000 	mvneq	sl, #0	; 0x0
  610140:	eaffffea 	b	6100f0 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x3d8>
  610144:	e1a00004 	mov	r0, r4
  610148:	eb007e87 	bl	62fb6c <_ZN4Shop6unlockEv>
  61014c:	e1a00004 	mov	r0, r4
  610150:	eb007fae 	bl	630010 <_ZNK4Shop9triggeredEv>
  610154:	e1a08000 	mov	r8, r0
  610158:	eaffffcc 	b	610090 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x378>
  61015c:	e5943090 	ldr	r3, [r4, #144]
  610160:	e594208c 	ldr	r2, [r4, #140]
  610164:	e58d3008 	str	r3, [sp, #8]
  610168:	e58d200c 	str	r2, [sp, #12]
  61016c:	ebf6037c 	bl	390f64 <_ZN18WantedLevelManager11getInstanceEv>
  610170:	e59d3008 	ldr	r3, [sp, #8]
  610174:	e59d200c 	ldr	r2, [sp, #12]
  610178:	e5901004 	ldr	r1, [r0, #4]
  61017c:	e3730001 	cmn	r3, #1	; 0x1
  610180:	11530001 	cmpne	r3, r1
  610184:	ba00003b 	blt	610278 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x560>
  610188:	e3720001 	cmn	r2, #1	; 0x1
  61018c:	11520001 	cmpne	r2, r1
  610190:	ca00002b 	bgt	610244 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x52c>
  610194:	ebf94340 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  610198:	e1a03000 	mov	r3, r0
  61019c:	e59a0000 	ldr	r0, [sl]
  6101a0:	e58d3008 	str	r3, [sp, #8]
  6101a4:	ebfa9d48 	bl	4b76cc <_ZN6Player13getReputationEv>
  6101a8:	e59d3008 	ldr	r3, [sp, #8]
  6101ac:	e1a01000 	mov	r1, r0
  6101b0:	e1a00003 	mov	r0, r3
  6101b4:	ebf94b7c 	bl	462fac <_ZNK12StoryManager8getLevelEi>
  6101b8:	e59d9004 	ldr	r9, [sp, #4]
  6101bc:	e1500009 	cmp	r0, r9
  6101c0:	b1a0800b 	movlt	r8, fp
  6101c4:	b303a01d 	movwlt	sl, #12317	; 0x301d
  6101c8:	baffff60 	blt	60ff50 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x238>
  6101cc:	e5d43095 	ldrb	r3, [r4, #149]
  6101d0:	e3530000 	cmp	r3, #0	; 0x0
  6101d4:	0affff5b 	beq	60ff48 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x230>
  6101d8:	e59a3000 	ldr	r3, [sl]
  6101dc:	e1a00003 	mov	r0, r3
  6101e0:	e5933000 	ldr	r3, [r3]
  6101e4:	e1a0e00f 	mov	lr, pc
  6101e8:	e593f140 	ldr	pc, [r3, #320]
  6101ec:	e3500000 	cmp	r0, #0	; 0x0
  6101f0:	0affff54 	beq	60ff48 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x230>
  6101f4:	e59a3000 	ldr	r3, [sl]
  6101f8:	e1a00003 	mov	r0, r3
  6101fc:	e5933000 	ldr	r3, [r3]
  610200:	e1a0e00f 	mov	lr, pc
  610204:	e593f140 	ldr	pc, [r3, #320]
  610208:	eb0063eb 	bl	6291bc <_ZNK7Vehicle20isCompletelyGroundedEv>
  61020c:	e3500000 	cmp	r0, #0	; 0x0
  610210:	1affff4c 	bne	60ff48 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x230>
  610214:	e7953006 	ldr	r3, [r5, r6]
  610218:	e5933000 	ldr	r3, [r3]
  61021c:	e1a00003 	mov	r0, r3
  610220:	e5933000 	ldr	r3, [r3]
  610224:	e1a0e00f 	mov	lr, pc
  610228:	e593f140 	ldr	pc, [r3, #320]
  61022c:	eb006426 	bl	6292cc <_ZNK7Vehicle9isOnWaterEv>
  610230:	e3500000 	cmp	r0, #0	; 0x0
  610234:	01a08000 	moveq	r8, r0
  610238:	03e0a000 	mvneq	sl, #0	; 0x0
  61023c:	0affff43 	beq	60ff50 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x238>
  610240:	eaffff40 	b	60ff48 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x230>
  610244:	e303a01a 	movw	sl, #12314	; 0x301a
  610248:	e3a08000 	mov	r8, #0	; 0x0
  61024c:	eaffff3f 	b	60ff50 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x238>
  610250:	e3510000 	cmp	r1, #0	; 0x0
  610254:	1affffb6 	bne	610134 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x41c>
  610258:	eaffff2e 	b	60ff18 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x200>
  61025c:	e7953006 	ldr	r3, [r5, r6]
  610260:	e5933000 	ldr	r3, [r3]
  610264:	e1a00003 	mov	r0, r3
  610268:	e5933000 	ldr	r3, [r3]
  61026c:	e1a0e00f 	mov	lr, pc
  610270:	e593f0c4 	ldr	pc, [r3, #196]
  610274:	eaffff4b 	b	60ffa8 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x290>
  610278:	e1520001 	cmp	r2, r1
  61027c:	cafffff0 	bgt	610244 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x52c>
  610280:	e1530001 	cmp	r3, r1
  610284:	e303a019 	movw	sl, #12313	; 0x3019
  610288:	a3e0a000 	mvnge	sl, #0	; 0x0
  61028c:	e3a08000 	mov	r8, #0	; 0x0
  610290:	eaffff2e 	b	60ff50 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x238>
  610294:	e3510000 	cmp	r1, #0	; 0x0
  610298:	1afffeea 	bne	60fe48 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x130>
  61029c:	e1a00003 	mov	r0, r3
  6102a0:	e5933000 	ldr	r3, [r3]
  6102a4:	e1a0e00f 	mov	lr, pc
  6102a8:	e593f140 	ldr	pc, [r3, #320]
  6102ac:	e1a02000 	mov	r2, r0
  6102b0:	eafffef2 	b	60fe80 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x168>
  6102b4:	e3510000 	cmp	r1, #0	; 0x0
  6102b8:	1afffef0 	bne	60fe80 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x168>
  6102bc:	eafffff6 	b	61029c <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib+0x584>
  6102c0:	0087577c 	.word	0x0087577c
  6102c4:	00003748 	.word	0x00003748
  6102c8:	00003600 	.word	0x00003600
