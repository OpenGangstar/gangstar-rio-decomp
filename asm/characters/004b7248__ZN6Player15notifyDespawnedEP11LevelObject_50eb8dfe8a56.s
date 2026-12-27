/* _ZN6Player15notifyDespawnedEP11LevelObject
 * Player::notifyDespawned(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 675
 * Address: 0x004b7248  Size: 0x110
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 675
 * Status: analysis listing
 */

004b7248 <_ZN6Player15notifyDespawnedEP11LevelObject>:
  4b7248:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4b724c:	e1a04001 	mov	r4, r1
  4b7250:	e1a05000 	mov	r5, r0
  4b7254:	ebffb721 	bl	4a4ee0 <_ZN4Lock11getInstanceEv>
  4b7258:	e5903004 	ldr	r3, [r0, #4]
  4b725c:	e1540003 	cmp	r4, r3
  4b7260:	0a00002d 	beq	4b731c <_ZN6Player15notifyDespawnedEP11LevelObject+0xd4>
  4b7264:	e5953960 	ldr	r3, [r5, #2400]
  4b7268:	e1540003 	cmp	r4, r3
  4b726c:	0a00002f 	beq	4b7330 <_ZN6Player15notifyDespawnedEP11LevelObject+0xe8>
  4b7270:	e5953b8c 	ldr	r3, [r5, #2956]
  4b7274:	e1540003 	cmp	r4, r3
  4b7278:	0a000031 	beq	4b7344 <_ZN6Player15notifyDespawnedEP11LevelObject+0xfc>
  4b727c:	e5953cf8 	ldr	r3, [r5, #3320]
  4b7280:	e1540003 	cmp	r4, r3
  4b7284:	03a03000 	moveq	r3, #0	; 0x0
  4b7288:	05853cf8 	streq	r3, [r5, #3320]
  4b728c:	e5953cfc 	ldr	r3, [r5, #3324]
  4b7290:	e1530004 	cmp	r3, r4
  4b7294:	03a03000 	moveq	r3, #0	; 0x0
  4b7298:	05853cfc 	streq	r3, [r5, #3324]
  4b729c:	e5953d00 	ldr	r3, [r5, #3328]
  4b72a0:	e1530004 	cmp	r3, r4
  4b72a4:	03a03000 	moveq	r3, #0	; 0x0
  4b72a8:	05853d00 	streq	r3, [r5, #3328]
  4b72ac:	e5953d04 	ldr	r3, [r5, #3332]
  4b72b0:	e1530004 	cmp	r3, r4
  4b72b4:	03a03000 	moveq	r3, #0	; 0x0
  4b72b8:	05853d04 	streq	r3, [r5, #3332]
  4b72bc:	e3540000 	cmp	r4, #0	; 0x0
  4b72c0:	0a00000d 	beq	4b72fc <_ZN6Player15notifyDespawnedEP11LevelObject+0xb4>
  4b72c4:	e594304c 	ldr	r3, [r4, #76]
  4b72c8:	e3a01000 	mov	r1, #0	; 0x0
  4b72cc:	e3a00002 	mov	r0, #2	; 0x2
  4b72d0:	e1c361d8 	ldrd	r6, [r3, #24]
  4b72d4:	e0062000 	and	r2, r6, r0
  4b72d8:	e0073001 	and	r3, r7, r1
  4b72dc:	e1921003 	orrs	r1, r2, r3
  4b72e0:	0a000005 	beq	4b72fc <_ZN6Player15notifyDespawnedEP11LevelObject+0xb4>
  4b72e4:	e59f2068 	ldr	r2, [pc, #104]	; 4b7354 <_ZN6Player15notifyDespawnedEP11LevelObject+0x10c>
  4b72e8:	e5943850 	ldr	r3, [r4, #2128]
  4b72ec:	e79f2002 	ldr	r2, [pc, r2]
  4b72f0:	e5922000 	ldr	r2, [r2]
  4b72f4:	e1520003 	cmp	r2, r3
  4b72f8:	0a000003 	beq	4b730c <_ZN6Player15notifyDespawnedEP11LevelObject+0xc4>
  4b72fc:	e1a00005 	mov	r0, r5
  4b7300:	e1a01004 	mov	r1, r4
  4b7304:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  4b7308:	ea036981 	b	591914 <_ZN9Character15notifyDespawnedEP11LevelObject>
  4b730c:	e1a00004 	mov	r0, r4
  4b7310:	e3a01000 	mov	r1, #0	; 0x0
  4b7314:	eb036a4c 	bl	591c4c <_ZN9Character15setFollowTargetEP11LevelObject>
  4b7318:	eafffff7 	b	4b72fc <_ZN6Player15notifyDespawnedEP11LevelObject+0xb4>
  4b731c:	ebffb6ef 	bl	4a4ee0 <_ZN4Lock11getInstanceEv>
  4b7320:	e3a01000 	mov	r1, #0	; 0x0
  4b7324:	e3a02001 	mov	r2, #1	; 0x1
  4b7328:	ebffbade 	bl	4a5ea8 <_ZN4Lock9setTargetEP11LevelObjectb>
  4b732c:	eaffffcc 	b	4b7264 <_ZN6Player15notifyDespawnedEP11LevelObject+0x1c>
  4b7330:	e3a03000 	mov	r3, #0	; 0x0
  4b7334:	e1a00005 	mov	r0, r5
  4b7338:	e5853960 	str	r3, [r5, #2400]
  4b733c:	ebffe1f1 	bl	4afb08 <_ZN6Player12delockTargetEv>
  4b7340:	eaffffca 	b	4b7270 <_ZN6Player15notifyDespawnedEP11LevelObject+0x28>
  4b7344:	e1a00005 	mov	r0, r5
  4b7348:	e3a01000 	mov	r1, #0	; 0x0
  4b734c:	ebffea59 	bl	4b1cb8 <_ZN6Player18setLastUsedVehicleEP7Vehicle>
  4b7350:	eaffffc9 	b	4b727c <_ZN6Player15notifyDespawnedEP11LevelObject+0x34>
  4b7354:	009d1900 	.word	0x009d1900
