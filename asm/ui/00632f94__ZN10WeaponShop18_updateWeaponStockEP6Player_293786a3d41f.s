/* _ZN10WeaponShop18_updateWeaponStockEP6Player
 * WeaponShop::_updateWeaponStock(Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26957
 * Address: 0x00632f94  Size: 0x790
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponShop
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26957
 * Status: analysis listing
 */

00632f94 <_ZN10WeaponShop18_updateWeaponStockEP6Player>:
  632f94:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  632f98:	e59f9764 	ldr	r9, [pc, #1892]	; 633704 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x770>
  632f9c:	e59f2764 	ldr	r2, [pc, #1892]	; 633708 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x774>
  632fa0:	e24dd024 	sub	sp, sp, #36	; 0x24
  632fa4:	e08f9009 	add	r9, pc, r9
  632fa8:	e5903024 	ldr	r3, [r0, #36]
  632fac:	e1a05000 	mov	r5, r0
  632fb0:	e1a08001 	mov	r8, r1
  632fb4:	e7994002 	ldr	r4, [r9, r2]
  632fb8:	e5803028 	str	r3, [r0, #40]
  632fbc:	e5943000 	ldr	r3, [r4]
  632fc0:	e3130001 	tst	r3, #1	; 0x1
  632fc4:	0a000128 	beq	63346c <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x4d8>
  632fc8:	e1a00008 	mov	r0, r8
  632fcc:	e3073aec 	movw	r3, #31468	; 0x7aec
  632fd0:	e3403001 	movt	r3, #1	; 0x1
  632fd4:	e285c024 	add	ip, r5, #36	; 0x24
  632fd8:	e58d3014 	str	r3, [sp, #20]
  632fdc:	e598b700 	ldr	fp, [r8, #1792]
  632fe0:	e58dc01c 	str	ip, [sp, #28]
  632fe4:	ebfa08d2 	bl	4b5334 <_ZN6Player7getCashEv>
  632fe8:	e59f071c 	ldr	r0, [pc, #1820]	; 63370c <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x778>
  632fec:	e59f371c 	ldr	r3, [pc, #1820]	; 633710 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x77c>
  632ff0:	e58d000c 	str	r0, [sp, #12]
  632ff4:	e595700c 	ldr	r7, [r5, #12]
  632ff8:	e58d3018 	str	r3, [sp, #24]
  632ffc:	e5953010 	ldr	r3, [r5, #16]
  633000:	e1530007 	cmp	r3, r7
  633004:	0a000060 	beq	63318c <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x1f8>
  633008:	e4974004 	ldr	r4, [r7], #4
  63300c:	e59dc00c 	ldr	ip, [sp, #12]
  633010:	e5946048 	ldr	r6, [r4, #72]
  633014:	e799a00c 	ldr	sl, [r9, ip]
  633018:	e1a01006 	mov	r1, r6
  63301c:	e1a0000a 	mov	r0, sl
  633020:	ebf86890 	bl	44d268 <_ZN13WeaponManager25getWeaponTypeFromMetatypeEi>
  633024:	e3700001 	cmn	r0, #1	; 0x1
  633028:	e1a01000 	mov	r1, r0
  63302c:	03a0a000 	moveq	sl, #0	; 0x0
  633030:	0a000012 	beq	633080 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0xec>
  633034:	e1a0000a 	mov	r0, sl
  633038:	e1a0200b 	mov	r2, fp
  63303c:	ebf86409 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  633040:	e250a000 	subs	sl, r0, #0	; 0x0
  633044:	0a00000d 	beq	633080 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0xec>
  633048:	ebf85b5a 	bl	449db8 <_ZNK6Weapon8isLockedEv>
  63304c:	e3500000 	cmp	r0, #0	; 0x0
  633050:	1a00000a 	bne	633080 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0xec>
  633054:	e1a00004 	mov	r0, r4
  633058:	e1a01008 	mov	r1, r8
  63305c:	e5943000 	ldr	r3, [r4]
  633060:	e1a0e00f 	mov	lr, pc
  633064:	e593f014 	ldr	pc, [r3, #20]
  633068:	e5943000 	ldr	r3, [r4]
  63306c:	e1a00004 	mov	r0, r4
  633070:	e1a01008 	mov	r1, r8
  633074:	e3a02001 	mov	r2, #1	; 0x1
  633078:	e1a0e00f 	mov	lr, pc
  63307c:	e593f004 	ldr	pc, [r3, #4]
  633080:	e5943000 	ldr	r3, [r4]
  633084:	e1a00004 	mov	r0, r4
  633088:	e1a01008 	mov	r1, r8
  63308c:	e1a0e00f 	mov	lr, pc
  633090:	e593f000 	ldr	pc, [r3]
  633094:	e2502000 	subs	r2, r0, #0	; 0x0
  633098:	0a00003d 	beq	633194 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x200>
  63309c:	e35a0000 	cmp	sl, #0	; 0x0
  6330a0:	0a000061 	beq	63322c <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x298>
  6330a4:	e1a0000a 	mov	r0, sl
  6330a8:	ebf85b1f 	bl	449d2c <_ZNK6Weapon11getAmmoTypeEv>
  6330ac:	e3700001 	cmn	r0, #1	; 0x1
  6330b0:	0affffd1 	beq	632ffc <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x68>
  6330b4:	e595c01c 	ldr	ip, [r5, #28]
  6330b8:	e5953018 	ldr	r3, [r5, #24]
  6330bc:	ea000003 	b	6330d0 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x13c>
  6330c0:	e4932004 	ldr	r2, [r3], #4
  6330c4:	e5921038 	ldr	r1, [r2, #56]
  6330c8:	e1500001 	cmp	r0, r1
  6330cc:	0a0000de 	beq	63344c <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x4b8>
  6330d0:	e15c0003 	cmp	ip, r3
  6330d4:	1afffff9 	bne	6330c0 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x12c>
  6330d8:	e5950028 	ldr	r0, [r5, #40]
  6330dc:	e5953024 	ldr	r3, [r5, #36]
  6330e0:	e1500003 	cmp	r0, r3
  6330e4:	0a0000d5 	beq	633440 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x4ac>
  6330e8:	e4932004 	ldr	r2, [r3], #4
  6330ec:	e5921048 	ldr	r1, [r2, #72]
  6330f0:	e3710001 	cmn	r1, #1	; 0x1
  6330f4:	1afffff9 	bne	6330e0 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x14c>
  6330f8:	e5921038 	ldr	r1, [r2, #56]
  6330fc:	e5942038 	ldr	r2, [r4, #56]
  633100:	e1510002 	cmp	r1, r2
  633104:	1afffff5 	bne	6330e0 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x14c>
  633108:	e3a00001 	mov	r0, #1	; 0x1
  63310c:	e58d0010 	str	r0, [sp, #16]
  633110:	e5943000 	ldr	r3, [r4]
  633114:	e1a00004 	mov	r0, r4
  633118:	e1a01008 	mov	r1, r8
  63311c:	e1a0e00f 	mov	lr, pc
  633120:	e593f040 	ldr	pc, [r3, #64]
  633124:	e1a0000a 	mov	r0, sl
  633128:	e1a0100b 	mov	r1, fp
  63312c:	ebf859ce 	bl	44986c <_ZNK6Weapon11hasFullAmmoEP11WeaponInfos>
  633130:	e3500000 	cmp	r0, #0	; 0x0
  633134:	0a000042 	beq	633244 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x2b0>
  633138:	e5943000 	ldr	r3, [r4]
  63313c:	e1a00004 	mov	r0, r4
  633140:	e1a01008 	mov	r1, r8
  633144:	e1a0e00f 	mov	lr, pc
  633148:	e593f03c 	ldr	pc, [r3, #60]
  63314c:	e59d3010 	ldr	r3, [sp, #16]
  633150:	e3530000 	cmp	r3, #0	; 0x0
  633154:	1affffa8 	bne	632ffc <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x68>
  633158:	e595a028 	ldr	sl, [r5, #40]
  63315c:	e595302c 	ldr	r3, [r5, #44]
  633160:	e15a0003 	cmp	sl, r3
  633164:	0a00010b 	beq	633598 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x604>
  633168:	e35a0000 	cmp	sl, #0	; 0x0
  63316c:	158a4000 	strne	r4, [sl]
  633170:	059d3010 	ldreq	r3, [sp, #16]
  633174:	15953028 	ldrne	r3, [r5, #40]
  633178:	e2833004 	add	r3, r3, #4	; 0x4
  63317c:	e5853028 	str	r3, [r5, #40]
  633180:	e5953010 	ldr	r3, [r5, #16]
  633184:	e1530007 	cmp	r3, r7
  633188:	1affff9e 	bne	633008 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x74>
  63318c:	e28dd024 	add	sp, sp, #36	; 0x24
  633190:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  633194:	e594104c 	ldr	r1, [r4, #76]
  633198:	e3710001 	cmn	r1, #1	; 0x1
  63319c:	0a000007 	beq	6331c0 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x22c>
  6331a0:	e59d0018 	ldr	r0, [sp, #24]
  6331a4:	e59dc014 	ldr	ip, [sp, #20]
  6331a8:	e7993000 	ldr	r3, [r9, r0]
  6331ac:	e5933000 	ldr	r3, [r3]
  6331b0:	e793000c 	ldr	r0, [r3, ip]
  6331b4:	ebf6d5e9 	bl	3e8960 <_ZN15ShopItemManager14IsBoughtByNameEiP6Player>
  6331b8:	e3500000 	cmp	r0, #0	; 0x0
  6331bc:	0affff8e 	beq	632ffc <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x68>
  6331c0:	e5943000 	ldr	r3, [r4]
  6331c4:	e1a00004 	mov	r0, r4
  6331c8:	e1a01008 	mov	r1, r8
  6331cc:	e1a0e00f 	mov	lr, pc
  6331d0:	e593f040 	ldr	pc, [r3, #64]
  6331d4:	e35a0000 	cmp	sl, #0	; 0x0
  6331d8:	0a00002d 	beq	633294 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x300>
  6331dc:	e1a0000a 	mov	r0, sl
  6331e0:	e1a0100b 	mov	r1, fp
  6331e4:	ebf859a0 	bl	44986c <_ZNK6Weapon11hasFullAmmoEP11WeaponInfos>
  6331e8:	e3500000 	cmp	r0, #0	; 0x0
  6331ec:	0a000028 	beq	633294 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x300>
  6331f0:	e5943000 	ldr	r3, [r4]
  6331f4:	e1a00004 	mov	r0, r4
  6331f8:	e1a01008 	mov	r1, r8
  6331fc:	e1a0e00f 	mov	lr, pc
  633200:	e593f03c 	ldr	pc, [r3, #60]
  633204:	e595a028 	ldr	sl, [r5, #40]
  633208:	e595302c 	ldr	r3, [r5, #44]
  63320c:	e15a0003 	cmp	sl, r3
  633210:	0a000036 	beq	6332f0 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x35c>
  633214:	e35a0000 	cmp	sl, #0	; 0x0
  633218:	158a4000 	strne	r4, [sl]
  63321c:	1595a028 	ldrne	sl, [r5, #40]
  633220:	e28aa004 	add	sl, sl, #4	; 0x4
  633224:	e585a028 	str	sl, [r5, #40]
  633228:	eaffff73 	b	632ffc <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x68>
  63322c:	e5943000 	ldr	r3, [r4]
  633230:	e1a00004 	mov	r0, r4
  633234:	e1a01008 	mov	r1, r8
  633238:	e58da010 	str	sl, [sp, #16]
  63323c:	e1a0e00f 	mov	lr, pc
  633240:	e593f040 	ldr	pc, [r3, #64]
  633244:	e3003111 	movw	r3, #273	; 0x111
  633248:	e1560003 	cmp	r6, r3
  63324c:	0a000097 	beq	6334b0 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x51c>
  633250:	e3560035 	cmp	r6, #53	; 0x35
  633254:	0a0000ad 	beq	633510 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x57c>
  633258:	e35600b5 	cmp	r6, #181	; 0xb5
  63325c:	0a000099 	beq	6334c8 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x534>
  633260:	e300c20a 	movw	ip, #522	; 0x20a
  633264:	e156000c 	cmp	r6, ip
  633268:	0a0000af 	beq	63352c <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x598>
  63326c:	e3560e15 	cmp	r6, #336	; 0x150
  633270:	0a0000c2 	beq	633580 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x5ec>
  633274:	e3560011 	cmp	r6, #17	; 0x11
  633278:	13560013 	cmpne	r6, #19	; 0x13
  63327c:	1a000074 	bne	633454 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x4c0>
  633280:	e59828a0 	ldr	r2, [r8, #2208]
  633284:	e5943040 	ldr	r3, [r4, #64]
  633288:	e1520003 	cmp	r2, r3
  63328c:	1affffae 	bne	63314c <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x1b8>
  633290:	eaffffa8 	b	633138 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x1a4>
  633294:	e3560e15 	cmp	r6, #336	; 0x150
  633298:	0a00008f 	beq	6334dc <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x548>
  63329c:	e3000111 	movw	r0, #273	; 0x111
  6332a0:	e1560000 	cmp	r6, r0
  6332a4:	0a0000a5 	beq	633540 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x5ac>
  6332a8:	e3560035 	cmp	r6, #53	; 0x35
  6332ac:	0a0000ae 	beq	63356c <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x5d8>
  6332b0:	e35600b5 	cmp	r6, #181	; 0xb5
  6332b4:	0a0000a7 	beq	633558 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x5c4>
  6332b8:	e300320a 	movw	r3, #522	; 0x20a
  6332bc:	e1560003 	cmp	r6, r3
  6332c0:	0a00008d 	beq	6334fc <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x568>
  6332c4:	e3560011 	cmp	r6, #17	; 0x11
  6332c8:	13560013 	cmpne	r6, #19	; 0x13
  6332cc:	1a000063 	bne	633460 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x4cc>
  6332d0:	e59828a0 	ldr	r2, [r8, #2208]
  6332d4:	e5943040 	ldr	r3, [r4, #64]
  6332d8:	e1520003 	cmp	r2, r3
  6332dc:	aaffffc3 	bge	6331f0 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x25c>
  6332e0:	e595a028 	ldr	sl, [r5, #40]
  6332e4:	e595302c 	ldr	r3, [r5, #44]
  6332e8:	e15a0003 	cmp	sl, r3
  6332ec:	1affffc8 	bne	633214 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x280>
  6332f0:	e59d001c 	ldr	r0, [sp, #28]
  6332f4:	eb0006cb 	bl	634e28 <_ZNKSt6vectorIP10WeaponItem13GameAllocatorIS1_EE4sizeEv>
  6332f8:	e3700107 	cmn	r0, #-1073741823	; 0xc0000001
  6332fc:	0a0000fd 	beq	6336f8 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x764>
  633300:	e59d001c 	ldr	r0, [sp, #28]
  633304:	eb0006c7 	bl	634e28 <_ZNKSt6vectorIP10WeaponItem13GameAllocatorIS1_EE4sizeEv>
  633308:	e1a06000 	mov	r6, r0
  63330c:	e59d001c 	ldr	r0, [sp, #28]
  633310:	eb0006c4 	bl	634e28 <_ZNKSt6vectorIP10WeaponItem13GameAllocatorIS1_EE4sizeEv>
  633314:	e3500001 	cmp	r0, #1	; 0x1
  633318:	20866000 	addcs	r6, r6, r0
  63331c:	32866001 	addcc	r6, r6, #1	; 0x1
  633320:	e59d001c 	ldr	r0, [sp, #28]
  633324:	eb0006bf 	bl	634e28 <_ZNKSt6vectorIP10WeaponItem13GameAllocatorIS1_EE4sizeEv>
  633328:	e1560000 	cmp	r6, r0
  63332c:	33e06103 	mvncc	r6, #-1073741824	; 0xc0000000
  633330:	3a000002 	bcc	633340 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x3ac>
  633334:	e3e00103 	mvn	r0, #-1073741824	; 0xc0000000
  633338:	e1560000 	cmp	r6, r0
  63333c:	21a06000 	movcs	r6, r0
  633340:	e5953024 	ldr	r3, [r5, #36]
  633344:	e3560000 	cmp	r6, #0	; 0x0
  633348:	01a0c006 	moveq	ip, r6
  63334c:	e063300a 	rsb	r3, r3, sl
  633350:	e1a03143 	asr	r3, r3, #2
  633354:	0a000006 	beq	633374 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x3e0>
  633358:	e1a0c106 	lsl	ip, r6, #2
  63335c:	e58d3004 	str	r3, [sp, #4]
  633360:	e1a0000c 	mov	r0, ip
  633364:	e58dc008 	str	ip, [sp, #8]
  633368:	ebf563fe 	bl	38c368 <_Z11CustomAllocj>
  63336c:	e99d1008 	ldmib	sp, {r3, ip}
  633370:	e1a06000 	mov	r6, r0
  633374:	e0862103 	add	r2, r6, r3, lsl #2
  633378:	e3520000 	cmp	r2, #0	; 0x0
  63337c:	17864103 	strne	r4, [r6, r3, lsl #2]
  633380:	e5951024 	ldr	r1, [r5, #36]
  633384:	e15a0001 	cmp	sl, r1
  633388:	01a03006 	moveq	r3, r6
  63338c:	0a00000d 	beq	6333c8 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x434>
  633390:	e2812004 	add	r2, r1, #4	; 0x4
  633394:	e3a03000 	mov	r3, #0	; 0x0
  633398:	e062200a 	rsb	r2, r2, sl
  63339c:	e3c20003 	bic	r0, r2, #3	; 0x3
  6333a0:	e2800004 	add	r0, r0, #4	; 0x4
  6333a4:	e0862003 	add	r2, r6, r3
  6333a8:	e3520000 	cmp	r2, #0	; 0x0
  6333ac:	17912003 	ldrne	r2, [r1, r3]
  6333b0:	17862003 	strne	r2, [r6, r3]
  6333b4:	e2833004 	add	r3, r3, #4	; 0x4
  6333b8:	e1530000 	cmp	r3, r0
  6333bc:	1afffff8 	bne	6333a4 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x410>
  6333c0:	e081a003 	add	sl, r1, r3
  6333c4:	e0863003 	add	r3, r6, r3
  6333c8:	e5950028 	ldr	r0, [r5, #40]
  6333cc:	e2834004 	add	r4, r3, #4	; 0x4
  6333d0:	e150000a 	cmp	r0, sl
  6333d4:	0a00000d 	beq	633410 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x47c>
  6333d8:	e1a0200a 	mov	r2, sl
  6333dc:	e1a03004 	mov	r3, r4
  6333e0:	e3530000 	cmp	r3, #0	; 0x0
  6333e4:	15921000 	ldrne	r1, [r2]
  6333e8:	e2822004 	add	r2, r2, #4	; 0x4
  6333ec:	15831000 	strne	r1, [r3]
  6333f0:	e1500002 	cmp	r0, r2
  6333f4:	e2833004 	add	r3, r3, #4	; 0x4
  6333f8:	1afffff8 	bne	6333e0 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x44c>
  6333fc:	e28aa004 	add	sl, sl, #4	; 0x4
  633400:	e06a3000 	rsb	r3, sl, r0
  633404:	e3c33003 	bic	r3, r3, #3	; 0x3
  633408:	e2833004 	add	r3, r3, #4	; 0x4
  63340c:	e0844003 	add	r4, r4, r3
  633410:	e5950024 	ldr	r0, [r5, #36]
  633414:	e3500000 	cmp	r0, #0	; 0x0
  633418:	0a000003 	beq	63342c <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x498>
  63341c:	e3a01000 	mov	r1, #0	; 0x0
  633420:	e58dc008 	str	ip, [sp, #8]
  633424:	ebf563d5 	bl	38c380 <_Z10CustomFreePvi>
  633428:	e59dc008 	ldr	ip, [sp, #8]
  63342c:	e086c00c 	add	ip, r6, ip
  633430:	e5854028 	str	r4, [r5, #40]
  633434:	e585c02c 	str	ip, [r5, #44]
  633438:	e5856024 	str	r6, [r5, #36]
  63343c:	eafffeee 	b	632ffc <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x68>
  633440:	e3a0c000 	mov	ip, #0	; 0x0
  633444:	e58dc010 	str	ip, [sp, #16]
  633448:	eaffff30 	b	633110 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x17c>
  63344c:	e1a04002 	mov	r4, r2
  633450:	eaffff20 	b	6330d8 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x144>
  633454:	e3560012 	cmp	r6, #18	; 0x12
  633458:	1affff3b 	bne	63314c <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x1b8>
  63345c:	eaffff87 	b	633280 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x2ec>
  633460:	e3560012 	cmp	r6, #18	; 0x12
  633464:	1affff66 	bne	633204 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x270>
  633468:	eaffff98 	b	6332d0 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x33c>
  63346c:	e1a00004 	mov	r0, r4
  633470:	ebf4f690 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  633474:	e3500000 	cmp	r0, #0	; 0x0
  633478:	0afffed2 	beq	632fc8 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x34>
  63347c:	e59f3288 	ldr	r3, [pc, #648]	; 63370c <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x778>
  633480:	e7996003 	ldr	r6, [r9, r3]
  633484:	e1a00006 	mov	r0, r6
  633488:	ebf85edd 	bl	44b004 <_ZN13WeaponManagerC1Ev>
  63348c:	e1a00004 	mov	r0, r4
  633490:	ebf4f736 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  633494:	e59f3278 	ldr	r3, [pc, #632]	; 633714 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x780>
  633498:	e1a00006 	mov	r0, r6
  63349c:	e7991003 	ldr	r1, [r9, r3]
  6334a0:	e59f3270 	ldr	r3, [pc, #624]	; 633718 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x784>
  6334a4:	e7992003 	ldr	r2, [r9, r3]
  6334a8:	ebf4f55c 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  6334ac:	eafffec5 	b	632fc8 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x34>
  6334b0:	e5980b54 	ldr	r0, [r8, #2900]
  6334b4:	ebf94e4b 	bl	486de8 <_ZN14ConsumableItem9getAmountEv>
  6334b8:	e3500004 	cmp	r0, #4	; 0x4
  6334bc:	caffff1d 	bgt	633138 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x1a4>
  6334c0:	e35600b5 	cmp	r6, #181	; 0xb5
  6334c4:	1affff65 	bne	633260 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x2cc>
  6334c8:	e5980b60 	ldr	r0, [r8, #2912]
  6334cc:	ebf94e45 	bl	486de8 <_ZN14ConsumableItem9getAmountEv>
  6334d0:	e3500004 	cmp	r0, #4	; 0x4
  6334d4:	daffff66 	ble	633274 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x2e0>
  6334d8:	eaffff16 	b	633138 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x1a4>
  6334dc:	e1a00008 	mov	r0, r8
  6334e0:	ebfa07bb 	bl	4b53d4 <_ZN6Player6decodeEv>
  6334e4:	e5983b3c 	ldr	r3, [r8, #2876]
  6334e8:	e3530009 	cmp	r3, #9	; 0x9
  6334ec:	caffff3f 	bgt	6331f0 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x25c>
  6334f0:	e300320a 	movw	r3, #522	; 0x20a
  6334f4:	e1560003 	cmp	r6, r3
  6334f8:	1affff71 	bne	6332c4 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x330>
  6334fc:	e5980b5c 	ldr	r0, [r8, #2908]
  633500:	ebf94e38 	bl	486de8 <_ZN14ConsumableItem9getAmountEv>
  633504:	e3500004 	cmp	r0, #4	; 0x4
  633508:	daffff6d 	ble	6332c4 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x330>
  63350c:	eaffff37 	b	6331f0 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x25c>
  633510:	e5980b58 	ldr	r0, [r8, #2904]
  633514:	ebf94e33 	bl	486de8 <_ZN14ConsumableItem9getAmountEv>
  633518:	e3500004 	cmp	r0, #4	; 0x4
  63351c:	caffff05 	bgt	633138 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x1a4>
  633520:	e300c20a 	movw	ip, #522	; 0x20a
  633524:	e156000c 	cmp	r6, ip
  633528:	1affff4f 	bne	63326c <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x2d8>
  63352c:	e5980b5c 	ldr	r0, [r8, #2908]
  633530:	ebf94e2c 	bl	486de8 <_ZN14ConsumableItem9getAmountEv>
  633534:	e3500004 	cmp	r0, #4	; 0x4
  633538:	daffff4d 	ble	633274 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x2e0>
  63353c:	eafffefd 	b	633138 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x1a4>
  633540:	e5980b54 	ldr	r0, [r8, #2900]
  633544:	ebf94e27 	bl	486de8 <_ZN14ConsumableItem9getAmountEv>
  633548:	e3500004 	cmp	r0, #4	; 0x4
  63354c:	caffff27 	bgt	6331f0 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x25c>
  633550:	e35600b5 	cmp	r6, #181	; 0xb5
  633554:	1affff57 	bne	6332b8 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x324>
  633558:	e5980b60 	ldr	r0, [r8, #2912]
  63355c:	ebf94e21 	bl	486de8 <_ZN14ConsumableItem9getAmountEv>
  633560:	e3500004 	cmp	r0, #4	; 0x4
  633564:	daffff56 	ble	6332c4 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x330>
  633568:	eaffff20 	b	6331f0 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x25c>
  63356c:	e5980b58 	ldr	r0, [r8, #2904]
  633570:	ebf94e1c 	bl	486de8 <_ZN14ConsumableItem9getAmountEv>
  633574:	e3500004 	cmp	r0, #4	; 0x4
  633578:	daffff4e 	ble	6332b8 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x324>
  63357c:	eaffff1b 	b	6331f0 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x25c>
  633580:	e1a00008 	mov	r0, r8
  633584:	ebfa0792 	bl	4b53d4 <_ZN6Player6decodeEv>
  633588:	e5983b3c 	ldr	r3, [r8, #2876]
  63358c:	e3530009 	cmp	r3, #9	; 0x9
  633590:	daffff37 	ble	633274 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x2e0>
  633594:	eafffee7 	b	633138 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x1a4>
  633598:	e59d001c 	ldr	r0, [sp, #28]
  63359c:	eb000621 	bl	634e28 <_ZNKSt6vectorIP10WeaponItem13GameAllocatorIS1_EE4sizeEv>
  6335a0:	e3700107 	cmn	r0, #-1073741823	; 0xc0000001
  6335a4:	0a000050 	beq	6336ec <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x758>
  6335a8:	e59d001c 	ldr	r0, [sp, #28]
  6335ac:	eb00061d 	bl	634e28 <_ZNKSt6vectorIP10WeaponItem13GameAllocatorIS1_EE4sizeEv>
  6335b0:	e1a06000 	mov	r6, r0
  6335b4:	e59d001c 	ldr	r0, [sp, #28]
  6335b8:	eb00061a 	bl	634e28 <_ZNKSt6vectorIP10WeaponItem13GameAllocatorIS1_EE4sizeEv>
  6335bc:	e3500001 	cmp	r0, #1	; 0x1
  6335c0:	20866000 	addcs	r6, r6, r0
  6335c4:	32866001 	addcc	r6, r6, #1	; 0x1
  6335c8:	e59d001c 	ldr	r0, [sp, #28]
  6335cc:	eb000615 	bl	634e28 <_ZNKSt6vectorIP10WeaponItem13GameAllocatorIS1_EE4sizeEv>
  6335d0:	e1560000 	cmp	r6, r0
  6335d4:	33e06103 	mvncc	r6, #-1073741824	; 0xc0000000
  6335d8:	3a000002 	bcc	6335e8 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x654>
  6335dc:	e3e0c103 	mvn	ip, #-1073741824	; 0xc0000000
  6335e0:	e156000c 	cmp	r6, ip
  6335e4:	21a0600c 	movcs	r6, ip
  6335e8:	e5952024 	ldr	r2, [r5, #36]
  6335ec:	e3560000 	cmp	r6, #0	; 0x0
  6335f0:	01a03006 	moveq	r3, r6
  6335f4:	e062200a 	rsb	r2, r2, sl
  6335f8:	e1a02142 	asr	r2, r2, #2
  6335fc:	0a000007 	beq	633620 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x68c>
  633600:	e1a03106 	lsl	r3, r6, #2
  633604:	e58d2008 	str	r2, [sp, #8]
  633608:	e1a00003 	mov	r0, r3
  63360c:	e58d3004 	str	r3, [sp, #4]
  633610:	ebf56354 	bl	38c368 <_Z11CustomAllocj>
  633614:	e59d3004 	ldr	r3, [sp, #4]
  633618:	e59d2008 	ldr	r2, [sp, #8]
  63361c:	e1a06000 	mov	r6, r0
  633620:	e0861102 	add	r1, r6, r2, lsl #2
  633624:	e3510000 	cmp	r1, #0	; 0x0
  633628:	17864102 	strne	r4, [r6, r2, lsl #2]
  63362c:	e5951024 	ldr	r1, [r5, #36]
  633630:	e15a0001 	cmp	sl, r1
  633634:	01a02006 	moveq	r2, r6
  633638:	0a00000d 	beq	633674 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x6e0>
  63363c:	e2810004 	add	r0, r1, #4	; 0x4
  633640:	e3a02000 	mov	r2, #0	; 0x0
  633644:	e060000a 	rsb	r0, r0, sl
  633648:	e3c0c003 	bic	ip, r0, #3	; 0x3
  63364c:	e28cc004 	add	ip, ip, #4	; 0x4
  633650:	e0860002 	add	r0, r6, r2
  633654:	e3500000 	cmp	r0, #0	; 0x0
  633658:	17910002 	ldrne	r0, [r1, r2]
  63365c:	17860002 	strne	r0, [r6, r2]
  633660:	e2822004 	add	r2, r2, #4	; 0x4
  633664:	e152000c 	cmp	r2, ip
  633668:	1afffff8 	bne	633650 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x6bc>
  63366c:	e081a002 	add	sl, r1, r2
  633670:	e0862002 	add	r2, r6, r2
  633674:	e5950028 	ldr	r0, [r5, #40]
  633678:	e2824004 	add	r4, r2, #4	; 0x4
  63367c:	e15a0000 	cmp	sl, r0
  633680:	0a00000d 	beq	6336bc <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x728>
  633684:	e1a0100a 	mov	r1, sl
  633688:	e1a02004 	mov	r2, r4
  63368c:	e3520000 	cmp	r2, #0	; 0x0
  633690:	1591c000 	ldrne	ip, [r1]
  633694:	e2811004 	add	r1, r1, #4	; 0x4
  633698:	1582c000 	strne	ip, [r2]
  63369c:	e1500001 	cmp	r0, r1
  6336a0:	e2822004 	add	r2, r2, #4	; 0x4
  6336a4:	1afffff8 	bne	63368c <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x6f8>
  6336a8:	e28aa004 	add	sl, sl, #4	; 0x4
  6336ac:	e06a2000 	rsb	r2, sl, r0
  6336b0:	e3c22003 	bic	r2, r2, #3	; 0x3
  6336b4:	e2822004 	add	r2, r2, #4	; 0x4
  6336b8:	e0844002 	add	r4, r4, r2
  6336bc:	e5950024 	ldr	r0, [r5, #36]
  6336c0:	e3500000 	cmp	r0, #0	; 0x0
  6336c4:	0a000003 	beq	6336d8 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x744>
  6336c8:	e3a01000 	mov	r1, #0	; 0x0
  6336cc:	e58d3004 	str	r3, [sp, #4]
  6336d0:	ebf5632a 	bl	38c380 <_Z10CustomFreePvi>
  6336d4:	e59d3004 	ldr	r3, [sp, #4]
  6336d8:	e0863003 	add	r3, r6, r3
  6336dc:	e5854028 	str	r4, [r5, #40]
  6336e0:	e585302c 	str	r3, [r5, #44]
  6336e4:	e5856024 	str	r6, [r5, #36]
  6336e8:	eafffe43 	b	632ffc <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x68>
  6336ec:	e59f0028 	ldr	r0, [pc, #40]	; 63371c <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x788>
  6336f0:	e08f0000 	add	r0, pc, r0
  6336f4:	eb18178d 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  6336f8:	e59f0020 	ldr	r0, [pc, #32]	; 633720 <_ZN10WeaponShop18_updateWeaponStockEP6Player+0x78c>
  6336fc:	e08f0000 	add	r0, pc, r0
  633700:	eb18178a 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  633704:	00852500 	.word	0x00852500
  633708:	000021d8 	.word	0x000021d8
  63370c:	000020f0 	.word	0x000020f0
  633710:	000047e0 	.word	0x000047e0
  633714:	00001e00 	.word	0x00001e00
  633718:	00001838 	.word	0x00001838
  63371c:	006f67ac 	.word	0x006f67ac
  633720:	006f67a0 	.word	0x006f67a0
