/* _ZN6Weapon5shootEP9Character
 * Weapon::shoot(Character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4693
 * Address: 0x004490a4  Size: 0x6f0
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4693
 * Status: analysis listing
 */

004490a4 <_ZN6Weapon5shootEP9Character>:
  4490a4:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4490a8:	e1a05000 	mov	r5, r0
  4490ac:	e24ddf4b 	sub	sp, sp, #300	; 0x12c
  4490b0:	e1a00001 	mov	r0, r1
  4490b4:	e1a06001 	mov	r6, r1
  4490b8:	eb04870b 	bl	56acec <_ZNK9Character8isPlayerEv>
  4490bc:	e59f46b8 	ldr	r4, [pc, #1720]	; 44977c <_ZN6Weapon5shootEP9Character+0x6d8>
  4490c0:	e08f4004 	add	r4, pc, r4
  4490c4:	e3500000 	cmp	r0, #0	; 0x0
  4490c8:	0a000038 	beq	4491b0 <_ZN6Weapon5shootEP9Character+0x10c>
  4490cc:	e1a00005 	mov	r0, r5
  4490d0:	eb000390 	bl	449f18 <_ZNK6Weapon9isGrenadeEv>
  4490d4:	e3500000 	cmp	r0, #0	; 0x0
  4490d8:	0a000034 	beq	4491b0 <_ZN6Weapon5shootEP9Character+0x10c>
  4490dc:	e1a00005 	mov	r0, r5
  4490e0:	eb00038c 	bl	449f18 <_ZNK6Weapon9isGrenadeEv>
  4490e4:	e2507000 	subs	r7, r0, #0	; 0x0
  4490e8:	1a000002 	bne	4490f8 <_ZN6Weapon5shootEP9Character+0x54>
  4490ec:	e595309c 	ldr	r3, [r5, #156]
  4490f0:	e3530000 	cmp	r3, #0	; 0x0
  4490f4:	da0000af 	ble	4493b8 <_ZN6Weapon5shootEP9Character+0x314>
  4490f8:	e1a00005 	mov	r0, r5
  4490fc:	eb000337 	bl	449de0 <_ZNK6Weapon15alternatesShotsEv>
  449100:	e3500000 	cmp	r0, #0	; 0x0
  449104:	0a000031 	beq	4491d0 <_ZN6Weapon5shootEP9Character+0x12c>
  449108:	e5d53189 	ldrb	r3, [r5, #393]
  44910c:	e3530000 	cmp	r3, #0	; 0x0
  449110:	0a00002e 	beq	4491d0 <_ZN6Weapon5shootEP9Character+0x12c>
  449114:	e28d7f49 	add	r7, sp, #292	; 0x124
  449118:	e5958164 	ldr	r8, [r5, #356]
  44911c:	e1a00007 	mov	r0, r7
  449120:	e2851e16 	add	r1, r5, #352	; 0x160
  449124:	eb0025ab 	bl	4527d8 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEC1ERKS4_>
  449128:	e1a01008 	mov	r1, r8
  44912c:	e1a02007 	mov	r2, r7
  449130:	e1a00005 	mov	r0, r5
  449134:	ebfff6b2 	bl	446c04 <_ZN6Weapon15drawMuzzleFlashEPN6glitch5scene19ITimelineControllerEN5boost13intrusive_ptrINS1_10ISceneNodeEEE>
  449138:	e28d80f8 	add	r8, sp, #248	; 0xf8
  44913c:	e1a00007 	mov	r0, r7
  449140:	e28d70ec 	add	r7, sp, #236	; 0xec
  449144:	ebfeaedd 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  449148:	e1a00008 	mov	r0, r8
  44914c:	e1a01005 	mov	r1, r5
  449150:	e3a03000 	mov	r3, #0	; 0x0
  449154:	e5c53189 	strb	r3, [r5, #393]
  449158:	ebfff62c 	bl	446a10 <_ZNK6Weapon25getSecondWeaponShootStartEv>
  44915c:	e1a00007 	mov	r0, r7
  449160:	e1a01005 	mov	r1, r5
  449164:	ebfff65b 	bl	446ad8 <_ZNK6Weapon29getSecondWeaponShootDirectionEv>
  449168:	e1a00005 	mov	r0, r5
  44916c:	e1a01006 	mov	r1, r6
  449170:	e1a02008 	mov	r2, r8
  449174:	e1a03007 	mov	r3, r7
  449178:	ebfff96e 	bl	447738 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_>
  44917c:	e59f35fc 	ldr	r3, [pc, #1532]	; 449780 <_ZN6Weapon5shootEP9Character+0x6dc>
  449180:	e3a01000 	mov	r1, #0	; 0x0
  449184:	e59f25f8 	ldr	r2, [pc, #1528]	; 449784 <_ZN6Weapon5shootEP9Character+0x6e0>
  449188:	e794c003 	ldr	ip, [r4, r3]
  44918c:	e59f35f4 	ldr	r3, [pc, #1524]	; 449788 <_ZN6Weapon5shootEP9Character+0x6e4>
  449190:	e7942002 	ldr	r2, [r4, r2]
  449194:	e58c6000 	str	r6, [ip]
  449198:	e7940003 	ldr	r0, [r4, r3]
  44919c:	e59f35e8 	ldr	r3, [pc, #1512]	; 44978c <_ZN6Weapon5shootEP9Character+0x6e8>
  4491a0:	e7943003 	ldr	r3, [r4, r3]
  4491a4:	eb0654c8 	bl	5de4cc <_ZN17GameObjectManager15testGameObjectsEiPFbP11LevelObjectEPFvS1_E>
  4491a8:	e3a00001 	mov	r0, #1	; 0x1
  4491ac:	ea000005 	b	4491c8 <_ZN6Weapon5shootEP9Character+0x124>
  4491b0:	e1a00005 	mov	r0, r5
  4491b4:	e5961a28 	ldr	r1, [r6, #2600]
  4491b8:	eb000465 	bl	44a354 <_ZN6Weapon7isReadyEf>
  4491bc:	e3500000 	cmp	r0, #0	; 0x0
  4491c0:	1affffc5 	bne	4490dc <_ZN6Weapon5shootEP9Character+0x38>
  4491c4:	e3a00000 	mov	r0, #0	; 0x0
  4491c8:	e28ddf4b 	add	sp, sp, #300	; 0x12c
  4491cc:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4491d0:	e1a00005 	mov	r0, r5
  4491d4:	eb0002fe 	bl	449dd4 <_ZNK6Weapon8isDoubleEv>
  4491d8:	e3500000 	cmp	r0, #0	; 0x0
  4491dc:	1a000040 	bne	4492e4 <_ZN6Weapon5shootEP9Character+0x240>
  4491e0:	e5953080 	ldr	r3, [r5, #128]
  4491e4:	e2438021 	sub	r8, r3, #33	; 0x21
  4491e8:	e3530028 	cmp	r3, #40	; 0x28
  4491ec:	13580001 	cmpne	r8, #1	; 0x1
  4491f0:	83a08000 	movhi	r8, #0	; 0x0
  4491f4:	93a08001 	movls	r8, #1	; 0x1
  4491f8:	9a000025 	bls	449294 <_ZN6Weapon5shootEP9Character+0x1f0>
  4491fc:	e3530029 	cmp	r3, #41	; 0x29
  449200:	0a000023 	beq	449294 <_ZN6Weapon5shootEP9Character+0x1f0>
  449204:	e353002a 	cmp	r3, #42	; 0x2a
  449208:	0a000021 	beq	449294 <_ZN6Weapon5shootEP9Character+0x1f0>
  44920c:	e243301c 	sub	r3, r3, #28	; 0x1c
  449210:	e3530002 	cmp	r3, #2	; 0x2
  449214:	8a0000b0 	bhi	4494dc <_ZN6Weapon5shootEP9Character+0x438>
  449218:	e59f9570 	ldr	r9, [pc, #1392]	; 449790 <_ZN6Weapon5shootEP9Character+0x6ec>
  44921c:	e3077abc 	movw	r7, #31420	; 0x7abc
  449220:	e3407001 	movt	r7, #1	; 0x1
  449224:	e794a009 	ldr	sl, [r4, r9]
  449228:	e59a3000 	ldr	r3, [sl]
  44922c:	e7933007 	ldr	r3, [r3, r7]
  449230:	e593301c 	ldr	r3, [r3, #28]
  449234:	e1a00003 	mov	r0, r3
  449238:	e5933000 	ldr	r3, [r3]
  44923c:	e1a0e00f 	mov	lr, pc
  449240:	e593f010 	ldr	pc, [r3, #16]
  449244:	e59520fc 	ldr	r2, [r5, #252]
  449248:	e59530f8 	ldr	r3, [r5, #248]
  44924c:	e0622000 	rsb	r2, r2, r0
  449250:	e1520003 	cmp	r2, r3
  449254:	8a0000bd 	bhi	449550 <_ZN6Weapon5shootEP9Character+0x4ac>
  449258:	e5d53188 	ldrb	r3, [r5, #392]
  44925c:	e3530000 	cmp	r3, #0	; 0x0
  449260:	1a000130 	bne	449728 <_ZN6Weapon5shootEP9Character+0x684>
  449264:	e7942009 	ldr	r2, [r4, r9]
  449268:	e3073abc 	movw	r3, #31420	; 0x7abc
  44926c:	e3403001 	movt	r3, #1	; 0x1
  449270:	e5922000 	ldr	r2, [r2]
  449274:	e7923003 	ldr	r3, [r2, r3]
  449278:	e593301c 	ldr	r3, [r3, #28]
  44927c:	e1a00003 	mov	r0, r3
  449280:	e5933000 	ldr	r3, [r3]
  449284:	e1a0e00f 	mov	lr, pc
  449288:	e593f010 	ldr	pc, [r3, #16]
  44928c:	e58500fc 	str	r0, [r5, #252]
  449290:	eaffffb9 	b	44917c <_ZN6Weapon5shootEP9Character+0xd8>
  449294:	e28d7f46 	add	r7, sp, #280	; 0x118
  449298:	e595815c 	ldr	r8, [r5, #348]
  44929c:	e1a00007 	mov	r0, r7
  4492a0:	e2851024 	add	r1, r5, #36	; 0x24
  4492a4:	eb00254b 	bl	4527d8 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEC1ERKS4_>
  4492a8:	e1a01008 	mov	r1, r8
  4492ac:	e1a02007 	mov	r2, r7
  4492b0:	e1a00005 	mov	r0, r5
  4492b4:	ebfff652 	bl	446c04 <_ZN6Weapon15drawMuzzleFlashEPN6glitch5scene19ITimelineControllerEN5boost13intrusive_ptrINS1_10ISceneNodeEEE>
  4492b8:	e28d80b0 	add	r8, sp, #176	; 0xb0
  4492bc:	e1a00007 	mov	r0, r7
  4492c0:	e28d70a4 	add	r7, sp, #164	; 0xa4
  4492c4:	ebfeae7d 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  4492c8:	e1a00008 	mov	r0, r8
  4492cc:	e1a01005 	mov	r1, r5
  4492d0:	ebfff5bb 	bl	4469c4 <_ZNK6Weapon19getWeaponShootStartEv>
  4492d4:	e1a00007 	mov	r0, r7
  4492d8:	e1a01005 	mov	r1, r5
  4492dc:	ebfff5d7 	bl	446a40 <_ZNK6Weapon23getWeaponShootDirectionEv>
  4492e0:	eaffffa0 	b	449168 <_ZN6Weapon5shootEP9Character+0xc4>
  4492e4:	e1a00005 	mov	r0, r5
  4492e8:	eb0002bc 	bl	449de0 <_ZNK6Weapon15alternatesShotsEv>
  4492ec:	e3500000 	cmp	r0, #0	; 0x0
  4492f0:	1affffba 	bne	4491e0 <_ZN6Weapon5shootEP9Character+0x13c>
  4492f4:	e28d7e12 	add	r7, sp, #288	; 0x120
  4492f8:	e595815c 	ldr	r8, [r5, #348]
  4492fc:	e2851024 	add	r1, r5, #36	; 0x24
  449300:	e1a00007 	mov	r0, r7
  449304:	eb002533 	bl	4527d8 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEC1ERKS4_>
  449308:	e1a02007 	mov	r2, r7
  44930c:	e1a01008 	mov	r1, r8
  449310:	e1a00005 	mov	r0, r5
  449314:	ebfff63a 	bl	446c04 <_ZN6Weapon15drawMuzzleFlashEPN6glitch5scene19ITimelineControllerEN5boost13intrusive_ptrINS1_10ISceneNodeEEE>
  449318:	e28d90e0 	add	r9, sp, #224	; 0xe0
  44931c:	e1a00007 	mov	r0, r7
  449320:	e28da0d4 	add	sl, sp, #212	; 0xd4
  449324:	ebfeae65 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  449328:	e1a00009 	mov	r0, r9
  44932c:	e1a01005 	mov	r1, r5
  449330:	e28d7f47 	add	r7, sp, #284	; 0x11c
  449334:	ebfff5a2 	bl	4469c4 <_ZNK6Weapon19getWeaponShootStartEv>
  449338:	e1a0000a 	mov	r0, sl
  44933c:	e1a01005 	mov	r1, r5
  449340:	e28d80c8 	add	r8, sp, #200	; 0xc8
  449344:	ebfff5bd 	bl	446a40 <_ZNK6Weapon23getWeaponShootDirectionEv>
  449348:	e1a0300a 	mov	r3, sl
  44934c:	e1a02009 	mov	r2, r9
  449350:	e1a00005 	mov	r0, r5
  449354:	e1a01006 	mov	r1, r6
  449358:	e28da0bc 	add	sl, sp, #188	; 0xbc
  44935c:	ebfff8f5 	bl	447738 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_>
  449360:	e5959164 	ldr	r9, [r5, #356]
  449364:	e2851e16 	add	r1, r5, #352	; 0x160
  449368:	e1a00007 	mov	r0, r7
  44936c:	eb002519 	bl	4527d8 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEC1ERKS4_>
  449370:	e1a02007 	mov	r2, r7
  449374:	e1a01009 	mov	r1, r9
  449378:	e1a00005 	mov	r0, r5
  44937c:	ebfff620 	bl	446c04 <_ZN6Weapon15drawMuzzleFlashEPN6glitch5scene19ITimelineControllerEN5boost13intrusive_ptrINS1_10ISceneNodeEEE>
  449380:	e1a00007 	mov	r0, r7
  449384:	ebfeae4d 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  449388:	e1a00008 	mov	r0, r8
  44938c:	e1a01005 	mov	r1, r5
  449390:	ebfff59e 	bl	446a10 <_ZNK6Weapon25getSecondWeaponShootStartEv>
  449394:	e1a0000a 	mov	r0, sl
  449398:	e1a01005 	mov	r1, r5
  44939c:	ebfff5cd 	bl	446ad8 <_ZNK6Weapon29getSecondWeaponShootDirectionEv>
  4493a0:	e1a00005 	mov	r0, r5
  4493a4:	e1a01006 	mov	r1, r6
  4493a8:	e1a02008 	mov	r2, r8
  4493ac:	e1a0300a 	mov	r3, sl
  4493b0:	ebfff8e0 	bl	447738 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_>
  4493b4:	eaffff70 	b	44917c <_ZN6Weapon5shootEP9Character+0xd8>
  4493b8:	e1a00006 	mov	r0, r6
  4493bc:	eb04864a 	bl	56acec <_ZNK9Character8isPlayerEv>
  4493c0:	e3500000 	cmp	r0, #0	; 0x0
  4493c4:	0affff4b 	beq	4490f8 <_ZN6Weapon5shootEP9Character+0x54>
  4493c8:	e59f23c0 	ldr	r2, [pc, #960]	; 449790 <_ZN6Weapon5shootEP9Character+0x6ec>
  4493cc:	e3073abc 	movw	r3, #31420	; 0x7abc
  4493d0:	e3403001 	movt	r3, #1	; 0x1
  4493d4:	e7942002 	ldr	r2, [r4, r2]
  4493d8:	e5922000 	ldr	r2, [r2]
  4493dc:	e7923003 	ldr	r3, [r2, r3]
  4493e0:	e593301c 	ldr	r3, [r3, #28]
  4493e4:	e1a00003 	mov	r0, r3
  4493e8:	e5933000 	ldr	r3, [r3]
  4493ec:	e1a0e00f 	mov	lr, pc
  4493f0:	e593f010 	ldr	pc, [r3, #16]
  4493f4:	e5d53188 	ldrb	r3, [r5, #392]
  4493f8:	e3530000 	cmp	r3, #0	; 0x0
  4493fc:	e58500f4 	str	r0, [r5, #244]
  449400:	0a000003 	beq	449414 <_ZN6Weapon5shootEP9Character+0x370>
  449404:	e1a00005 	mov	r0, r5
  449408:	e1a01006 	mov	r1, r6
  44940c:	ebfff792 	bl	44725c <_ZN6Weapon12playDrySoundEP9Character>
  449410:	e5c57188 	strb	r7, [r5, #392]
  449414:	e595309c 	ldr	r3, [r5, #156]
  449418:	e3530000 	cmp	r3, #0	; 0x0
  44941c:	caffff68 	bgt	4491c4 <_ZN6Weapon5shootEP9Character+0x120>
  449420:	e3560000 	cmp	r6, #0	; 0x0
  449424:	0a00000a 	beq	449454 <_ZN6Weapon5shootEP9Character+0x3b0>
  449428:	e5963884 	ldr	r3, [r6, #2180]
  44942c:	e3530000 	cmp	r3, #0	; 0x0
  449430:	0a000007 	beq	449454 <_ZN6Weapon5shootEP9Character+0x3b0>
  449434:	e30038b8 	movw	r3, #2232	; 0x8b8
  449438:	e3a00c01 	mov	r0, #256	; 0x100
  44943c:	e3a01000 	mov	r1, #0	; 0x0
  449440:	e18680d3 	ldrd	r8, [r6, r3]
  449444:	e0082000 	and	r2, r8, r0
  449448:	e0093001 	and	r3, r9, r1
  44944c:	e3520c01 	cmp	r2, #256	; 0x100
  449450:	0a00002e 	beq	449510 <_ZN6Weapon5shootEP9Character+0x46c>
  449454:	e5953000 	ldr	r3, [r5]
  449458:	e28d002c 	add	r0, sp, #44	; 0x2c
  44945c:	e1a01005 	mov	r1, r5
  449460:	e1a0e00f 	mov	lr, pc
  449464:	e593f06c 	ldr	pc, [r3, #108]
  449468:	eddd6a0b 	flds	s13, [sp, #44]
  44946c:	ed9d7a0c 	flds	s14, [sp, #48]
  449470:	eddd7a0d 	flds	s15, [sp, #52]
  449474:	e28d1020 	add	r1, sp, #32	; 0x20
  449478:	e1a02006 	mov	r2, r6
  44947c:	e1a00005 	mov	r0, r5
  449480:	edcd6a08 	fsts	s13, [sp, #32]
  449484:	ed8d7a09 	fsts	s14, [sp, #36]
  449488:	edcd7a0a 	fsts	s15, [sp, #40]
  44948c:	ebfff620 	bl	446d14 <_ZN6Weapon14stopShootSoundEN6glitch4core8vector3dIfEEP9Character>
  449490:	e1a00005 	mov	r0, r5
  449494:	eb00029f 	bl	449f18 <_ZNK6Weapon9isGrenadeEv>
  449498:	e3500000 	cmp	r0, #0	; 0x0
  44949c:	0affff48 	beq	4491c4 <_ZN6Weapon5shootEP9Character+0x120>
  4494a0:	e595309c 	ldr	r3, [r5, #156]
  4494a4:	e3530000 	cmp	r3, #0	; 0x0
  4494a8:	1affff45 	bne	4491c4 <_ZN6Weapon5shootEP9Character+0x120>
  4494ac:	e1a00005 	mov	r0, r5
  4494b0:	e5961700 	ldr	r1, [r6, #1792]
  4494b4:	eb0000b7 	bl	449798 <_ZNK6Weapon7hasAmmoEP11WeaponInfos>
  4494b8:	e2504000 	subs	r4, r0, #0	; 0x0
  4494bc:	1affff40 	bne	4491c4 <_ZN6Weapon5shootEP9Character+0x120>
  4494c0:	e1a00006 	mov	r0, r6
  4494c4:	e5963000 	ldr	r3, [r6]
  4494c8:	e3a01001 	mov	r1, #1	; 0x1
  4494cc:	e1a0e00f 	mov	lr, pc
  4494d0:	e593f120 	ldr	pc, [r3, #288]
  4494d4:	e1a00004 	mov	r0, r4
  4494d8:	eaffff3a 	b	4491c8 <_ZN6Weapon5shootEP9Character+0x124>
  4494dc:	e5963000 	ldr	r3, [r6]
  4494e0:	e1a00006 	mov	r0, r6
  4494e4:	e1a0e00f 	mov	lr, pc
  4494e8:	e593f184 	ldr	pc, [r3, #388]
  4494ec:	e3500000 	cmp	r0, #0	; 0x0
  4494f0:	0a000080 	beq	4496f8 <_ZN6Weapon5shootEP9Character+0x654>
  4494f4:	e28d8050 	add	r8, sp, #80	; 0x50
  4494f8:	e3a03001 	mov	r3, #1	; 0x1
  4494fc:	e1a01005 	mov	r1, r5
  449500:	e1a00008 	mov	r0, r8
  449504:	e28d7044 	add	r7, sp, #68	; 0x44
  449508:	e5c53189 	strb	r3, [r5, #393]
  44950c:	eaffff6f 	b	4492d0 <_ZN6Weapon5shootEP9Character+0x22c>
  449510:	e3530000 	cmp	r3, #0	; 0x0
  449514:	1affffce 	bne	449454 <_ZN6Weapon5shootEP9Character+0x3b0>
  449518:	e5963000 	ldr	r3, [r6]
  44951c:	e1a00006 	mov	r0, r6
  449520:	e1a0e00f 	mov	lr, pc
  449524:	e593f140 	ldr	pc, [r3, #320]
  449528:	e1a03000 	mov	r3, r0
  44952c:	e1a01000 	mov	r1, r0
  449530:	e28d0038 	add	r0, sp, #56	; 0x38
  449534:	e5933000 	ldr	r3, [r3]
  449538:	e1a0e00f 	mov	lr, pc
  44953c:	e593f06c 	ldr	pc, [r3, #108]
  449540:	eddd6a0e 	flds	s13, [sp, #56]
  449544:	ed9d7a0f 	flds	s14, [sp, #60]
  449548:	eddd7a10 	flds	s15, [sp, #64]
  44954c:	eaffffc8 	b	449474 <_ZN6Weapon5shootEP9Character+0x3d0>
  449550:	e595315c 	ldr	r3, [r5, #348]
  449554:	e28dbf45 	add	fp, sp, #276	; 0x114
  449558:	e2851024 	add	r1, r5, #36	; 0x24
  44955c:	e1a0000b 	mov	r0, fp
  449560:	e58d3004 	str	r3, [sp, #4]
  449564:	eb00249b 	bl	4527d8 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEC1ERKS4_>
  449568:	e59d3004 	ldr	r3, [sp, #4]
  44956c:	e1a0200b 	mov	r2, fp
  449570:	e1a00005 	mov	r0, r5
  449574:	e1a01003 	mov	r1, r3
  449578:	ebfff5a1 	bl	446c04 <_ZN6Weapon15drawMuzzleFlashEPN6glitch5scene19ITimelineControllerEN5boost13intrusive_ptrINS1_10ISceneNodeEEE>
  44957c:	e1a0000b 	mov	r0, fp
  449580:	ebfeadce 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  449584:	e1a00006 	mov	r0, r6
  449588:	eb0485dd 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  44958c:	e3500000 	cmp	r0, #0	; 0x0
  449590:	0a000069 	beq	44973c <_ZN6Weapon5shootEP9Character+0x698>
  449594:	e28dbf41 	add	fp, sp, #260	; 0x104
  449598:	e59a0000 	ldr	r0, [sl]
  44959c:	e1a0100b 	mov	r1, fp
  4495a0:	e58d8108 	str	r8, [sp, #264]
  4495a4:	e58d8104 	str	r8, [sp, #260]
  4495a8:	ebfd3e39 	bl	398e94 <_ZNK11Application15getScreenCenterERN6glitch4core8vector2dIiEE>
  4495ac:	e59a3000 	ldr	r3, [sl]
  4495b0:	e7933007 	ldr	r3, [r3, r7]
  4495b4:	e5933018 	ldr	r3, [r3, #24]
  4495b8:	e5938024 	ldr	r8, [r3, #36]
  4495bc:	e5983000 	ldr	r3, [r8]
  4495c0:	e5937014 	ldr	r7, [r3, #20]
  4495c4:	eb02dff6 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  4495c8:	eb02ea7a 	bl	503fb8 <_ZNK13CameraManager9getCameraEv>
  4495cc:	e3500000 	cmp	r0, #0	; 0x0
  4495d0:	e58d0110 	str	r0, [sp, #272]
  4495d4:	0a000005 	beq	4495f0 <_ZN6Weapon5shootEP9Character+0x54c>
  4495d8:	e5903000 	ldr	r3, [r0]
  4495dc:	e3a01001 	mov	r1, #1	; 0x1
  4495e0:	e513300c 	ldr	r3, [r3, #-12]
  4495e4:	e2833004 	add	r3, r3, #4	; 0x4
  4495e8:	e0800003 	add	r0, r0, r3
  4495ec:	ebfcf593 	bl	386c40 <__aeabi_uwrite8+0x610>
  4495f0:	e1a01008 	mov	r1, r8
  4495f4:	e1a0200b 	mov	r2, fp
  4495f8:	e28d0008 	add	r0, sp, #8	; 0x8
  4495fc:	e28d3e11 	add	r3, sp, #272	; 0x110
  449600:	e12fff37 	blx	r7
  449604:	e59d7110 	ldr	r7, [sp, #272]
  449608:	e3570000 	cmp	r7, #0	; 0x0
  44960c:	0a00000f 	beq	449650 <_ZN6Weapon5shootEP9Character+0x5ac>
  449610:	e5973000 	ldr	r3, [r7]
  449614:	e3a01001 	mov	r1, #1	; 0x1
  449618:	e513a00c 	ldr	sl, [r3, #-12]
  44961c:	e087800a 	add	r8, r7, sl
  449620:	e2880004 	add	r0, r8, #4	; 0x4
  449624:	ebfcf593 	bl	386c78 <__aeabi_uwrite8+0x648>
  449628:	e3500000 	cmp	r0, #0	; 0x0
  44962c:	1a000007 	bne	449650 <_ZN6Weapon5shootEP9Character+0x5ac>
  449630:	e1a00008 	mov	r0, r8
  449634:	e797300a 	ldr	r3, [r7, sl]
  449638:	e1a0e00f 	mov	lr, pc
  44963c:	e593f008 	ldr	pc, [r3, #8]
  449640:	e797300a 	ldr	r3, [r7, sl]
  449644:	e1a00008 	mov	r0, r8
  449648:	e1a0e00f 	mov	lr, pc
  44964c:	e593f004 	ldr	pc, [r3, #4]
  449650:	e28d7098 	add	r7, sp, #152	; 0x98
  449654:	e1a01005 	mov	r1, r5
  449658:	e1a00007 	mov	r0, r7
  44965c:	ebfff4d8 	bl	4469c4 <_ZNK6Weapon19getWeaponShootStartEv>
  449660:	e1a01006 	mov	r1, r6
  449664:	e5963000 	ldr	r3, [r6]
  449668:	e28d008c 	add	r0, sp, #140	; 0x8c
  44966c:	e1a0e00f 	mov	lr, pc
  449670:	e593f06c 	ldr	pc, [r3, #108]
  449674:	ed9d7a05 	flds	s14, [sp, #20]
  449678:	eddd7a23 	flds	s15, [sp, #140]
  44967c:	ee777a67 	fsubs	s15, s14, s15
  449680:	eddd6a06 	flds	s13, [sp, #24]
  449684:	ed9d7a24 	flds	s14, [sp, #144]
  449688:	e28d0080 	add	r0, sp, #128	; 0x80
  44968c:	ee367ac7 	fsubs	s14, s13, s14
  449690:	edcd7a20 	fsts	s15, [sp, #128]
  449694:	eddd6a07 	flds	s13, [sp, #28]
  449698:	eddd7a25 	flds	s15, [sp, #148]
  44969c:	ee767ae7 	fsubs	s15, s13, s15
  4496a0:	ed8d7a21 	fsts	s14, [sp, #132]
  4496a4:	edcd7a22 	fsts	s15, [sp, #136]
  4496a8:	ebfeac4a 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4496ac:	e1a02007 	mov	r2, r7
  4496b0:	e1a01006 	mov	r1, r6
  4496b4:	e28d3074 	add	r3, sp, #116	; 0x74
  4496b8:	e1a0c000 	mov	ip, r0
  4496bc:	e1a00005 	mov	r0, r5
  4496c0:	eddc7a00 	flds	s15, [ip]
  4496c4:	edcd7a1d 	fsts	s15, [sp, #116]
  4496c8:	eddc7a01 	flds	s15, [ip, #4]
  4496cc:	edcd7a1e 	fsts	s15, [sp, #120]
  4496d0:	eddc7a02 	flds	s15, [ip, #8]
  4496d4:	edcd7a1f 	fsts	s15, [sp, #124]
  4496d8:	ebfff816 	bl	447738 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_>
  4496dc:	e1a00005 	mov	r0, r5
  4496e0:	eb00020c 	bl	449f18 <_ZNK6Weapon9isGrenadeEv>
  4496e4:	e3500000 	cmp	r0, #0	; 0x0
  4496e8:	0afffedd 	beq	449264 <_ZN6Weapon5shootEP9Character+0x1c0>
  4496ec:	e1a00005 	mov	r0, r5
  4496f0:	eb0002d8 	bl	44a258 <_ZN6Weapon4hideEv>
  4496f4:	eafffeda 	b	449264 <_ZN6Weapon5shootEP9Character+0x1c0>
  4496f8:	e28d7f43 	add	r7, sp, #268	; 0x10c
  4496fc:	e595815c 	ldr	r8, [r5, #348]
  449700:	e2851024 	add	r1, r5, #36	; 0x24
  449704:	e1a00007 	mov	r0, r7
  449708:	eb002432 	bl	4527d8 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEC1ERKS4_>
  44970c:	e1a00005 	mov	r0, r5
  449710:	e1a01008 	mov	r1, r8
  449714:	e1a02007 	mov	r2, r7
  449718:	ebfff539 	bl	446c04 <_ZN6Weapon15drawMuzzleFlashEPN6glitch5scene19ITimelineControllerEN5boost13intrusive_ptrINS1_10ISceneNodeEEE>
  44971c:	e1a00007 	mov	r0, r7
  449720:	ebfead66 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  449724:	eaffff72 	b	4494f4 <_ZN6Weapon5shootEP9Character+0x450>
  449728:	e1a00005 	mov	r0, r5
  44972c:	e1a01006 	mov	r1, r6
  449730:	ebfff6c9 	bl	44725c <_ZN6Weapon12playDrySoundEP9Character>
  449734:	e5c58188 	strb	r8, [r5, #392]
  449738:	eafffec9 	b	449264 <_ZN6Weapon5shootEP9Character+0x1c0>
  44973c:	e28d8068 	add	r8, sp, #104	; 0x68
  449740:	e1a01005 	mov	r1, r5
  449744:	e1a00008 	mov	r0, r8
  449748:	e28d705c 	add	r7, sp, #92	; 0x5c
  44974c:	ebfff49c 	bl	4469c4 <_ZNK6Weapon19getWeaponShootStartEv>
  449750:	e5963000 	ldr	r3, [r6]
  449754:	e1a00007 	mov	r0, r7
  449758:	e1a01006 	mov	r1, r6
  44975c:	e1a0e00f 	mov	lr, pc
  449760:	e593f078 	ldr	pc, [r3, #120]
  449764:	e1a00005 	mov	r0, r5
  449768:	e1a01006 	mov	r1, r6
  44976c:	e1a02008 	mov	r2, r8
  449770:	e1a03007 	mov	r3, r7
  449774:	ebfff7ef 	bl	447738 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_>
  449778:	eafffeb9 	b	449264 <_ZN6Weapon5shootEP9Character+0x1c0>
  44977c:	00a3c3e4 	.word	0x00a3c3e4
  449780:	000032c8 	.word	0x000032c8
  449784:	00004710 	.word	0x00004710
  449788:	00003600 	.word	0x00003600
  44978c:	00002b8c 	.word	0x00002b8c
  449790:	000047e0 	.word	0x000047e0
