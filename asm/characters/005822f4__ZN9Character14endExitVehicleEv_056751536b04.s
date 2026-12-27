/* _ZN9Character14endExitVehicleEv
 * Character::endExitVehicle()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6710
 * Address: 0x005822f4  Size: 0x248
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 6710
 * Status: analysis listing
 */

005822f4 <_ZN9Character14endExitVehicleEv>:
  5822f4:	e92d43f0 	push	{r4, r5, r6, r7, r8, r9, lr}
  5822f8:	e5903884 	ldr	r3, [r0, #2180]
  5822fc:	e59f522c 	ldr	r5, [pc, #556]	; 582530 <_ZN9Character14endExitVehicleEv+0x23c>
  582300:	e24dd00c 	sub	sp, sp, #12	; 0xc
  582304:	e3530000 	cmp	r3, #0	; 0x0
  582308:	e1a04000 	mov	r4, r0
  58230c:	e08f5005 	add	r5, pc, r5
  582310:	0a00005e 	beq	582490 <_ZN9Character14endExitVehicleEv+0x19c>
  582314:	e3a01001 	mov	r1, #1	; 0x1
  582318:	ebffc544 	bl	573830 <_ZN9Character15reparentToWorldEb>
  58231c:	e1a00004 	mov	r0, r4
  582320:	ebffb5fb 	bl	56fb14 <_ZN9Character15resetCollisionsEv>
  582324:	e59438a8 	ldr	r3, [r4, #2216]
  582328:	e3530000 	cmp	r3, #0	; 0x0
  58232c:	da000010 	ble	582374 <_ZN9Character14endExitVehicleEv+0x80>
  582330:	e5940884 	ldr	r0, [r4, #2180]
  582334:	e59f21f8 	ldr	r2, [pc, #504]	; 582534 <_ZN9Character14endExitVehicleEv+0x240>
  582338:	e5903050 	ldr	r3, [r0, #80]
  58233c:	e7951002 	ldr	r1, [r5, r2]
  582340:	e1a02303 	lsl	r2, r3, #6
  582344:	e5911010 	ldr	r1, [r1, #16]
  582348:	e0422183 	sub	r2, r2, r3, lsl #3
  58234c:	e0812002 	add	r2, r1, r2
  582350:	e5922010 	ldr	r2, [r2, #16]
  582354:	e3520005 	cmp	r2, #5	; 0x5
  582358:	0a000006 	beq	582378 <_ZN9Character14endExitVehicleEv+0x84>
  58235c:	e3530005 	cmp	r3, #5	; 0x5
  582360:	0a000004 	beq	582378 <_ZN9Character14endExitVehicleEv+0x84>
  582364:	e1a00003 	mov	r0, r3
  582368:	eb0161a5 	bl	5daa04 <_ZN17GameObjectManager9isJetpackEi>
  58236c:	e3500000 	cmp	r0, #0	; 0x0
  582370:	0a000067 	beq	582514 <_ZN9Character14endExitVehicleEv+0x220>
  582374:	e5940884 	ldr	r0, [r4, #2180]
  582378:	e5943708 	ldr	r3, [r4, #1800]
  58237c:	e5942670 	ldr	r2, [r4, #1648]
  582380:	e3530000 	cmp	r3, #0	; 0x0
  582384:	e3c22004 	bic	r2, r2, #4	; 0x4
  582388:	e5842670 	str	r2, [r4, #1648]
  58238c:	ba000006 	blt	5823ac <_ZN9Character14endExitVehicleEv+0xb8>
  582390:	e59027d0 	ldr	r2, [r0, #2000]
  582394:	e1530002 	cmp	r3, r2
  582398:	b0833103 	addlt	r3, r3, r3, lsl #2
  58239c:	b3a01000 	movlt	r1, #0	; 0x0
  5823a0:	b59027dc 	ldrlt	r2, [r0, #2012]
  5823a4:	b7821103 	strlt	r1, [r2, r3, lsl #2]
  5823a8:	b5940884 	ldrlt	r0, [r4, #2180]
  5823ac:	e5d037d8 	ldrb	r3, [r0, #2008]
  5823b0:	e3530000 	cmp	r3, #0	; 0x0
  5823b4:	1a00003a 	bne	5824a4 <_ZN9Character14endExitVehicleEv+0x1b0>
  5823b8:	e30038b8 	movw	r3, #2232	; 0x8b8
  5823bc:	e3e00000 	mvn	r0, #0	; 0x0
  5823c0:	e3e01004 	mvn	r1, #4	; 0x4
  5823c4:	e18480d3 	ldrd	r8, [r4, r3]
  5823c8:	e0086000 	and	r6, r8, r0
  5823cc:	e3a00000 	mov	r0, #0	; 0x0
  5823d0:	e0062000 	and	r2, r6, r0
  5823d4:	e0097001 	and	r7, r9, r1
  5823d8:	e3520000 	cmp	r2, #0	; 0x0
  5823dc:	e3a01004 	mov	r1, #4	; 0x4
  5823e0:	e18460f3 	strd	r6, [r4, r3]
  5823e4:	e0073001 	and	r3, r7, r1
  5823e8:	0a00002a 	beq	582498 <_ZN9Character14endExitVehicleEv+0x1a4>
  5823ec:	e3a01000 	mov	r1, #0	; 0x0
  5823f0:	e1a00004 	mov	r0, r4
  5823f4:	ebffef5e 	bl	57e174 <_ZN9Character12aiSetVehicleEP11LevelObject>
  5823f8:	e1a00004 	mov	r0, r4
  5823fc:	e3e03000 	mvn	r3, #0	; 0x0
  582400:	e5843704 	str	r3, [r4, #1796]
  582404:	e5943000 	ldr	r3, [r4]
  582408:	e1a0e00f 	mov	lr, pc
  58240c:	e593f1fc 	ldr	pc, [r3, #508]
  582410:	e5940884 	ldr	r0, [r4, #2180]
  582414:	eb029bac 	bl	6292cc <_ZNK7Vehicle9isOnWaterEv>
  582418:	e2506000 	subs	r6, r0, #0	; 0x0
  58241c:	0a00002c 	beq	5824d4 <_ZN9Character14endExitVehicleEv+0x1e0>
  582420:	e59fc110 	ldr	ip, [pc, #272]	; 582538 <_ZN9Character14endExitVehicleEv+0x244>
  582424:	e1a00004 	mov	r0, r4
  582428:	e3a010a1 	mov	r1, #161	; 0xa1
  58242c:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  582430:	e3a0307d 	mov	r3, #125	; 0x7d
  582434:	e3a0e000 	mov	lr, #0	; 0x0
  582438:	e795c00c 	ldr	ip, [r5, ip]
  58243c:	e88d5000 	stm	sp, {ip, lr}
  582440:	ebffd38e 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  582444:	e5940884 	ldr	r0, [r4, #2180]
  582448:	eb0297b4 	bl	628320 <_ZN7Vehicle8mobilizeEv>
  58244c:	e5943028 	ldr	r3, [r4, #40]
  582450:	e3530000 	cmp	r3, #0	; 0x0
  582454:	0a000005 	beq	582470 <_ZN9Character14endExitVehicleEv+0x17c>
  582458:	e3e01000 	mvn	r1, #0	; 0x0
  58245c:	e5940884 	ldr	r0, [r4, #2180]
  582460:	ebf92466 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  582464:	e1a00004 	mov	r0, r4
  582468:	e3a01001 	mov	r1, #1	; 0x1
  58246c:	ebf9252d 	bl	3cb928 <_ZN11LevelObject19setHighlightVisibleEb>
  582470:	e5942884 	ldr	r2, [r4, #2180]
  582474:	e3a03000 	mov	r3, #0	; 0x0
  582478:	e1a01003 	mov	r1, r3
  58247c:	e1a00004 	mov	r0, r4
  582480:	e5c23350 	strb	r3, [r2, #848]
  582484:	e5943000 	ldr	r3, [r4]
  582488:	e1a0e00f 	mov	lr, pc
  58248c:	e593f13c 	ldr	pc, [r3, #316]
  582490:	e28dd00c 	add	sp, sp, #12	; 0xc
  582494:	e8bd83f0 	pop	{r4, r5, r6, r7, r8, r9, pc}
  582498:	e3530004 	cmp	r3, #4	; 0x4
  58249c:	1affffd2 	bne	5823ec <_ZN9Character14endExitVehicleEv+0xf8>
  5824a0:	eaffffe7 	b	582444 <_ZN9Character14endExitVehicleEv+0x150>
  5824a4:	eb029b88 	bl	6292cc <_ZNK7Vehicle9isOnWaterEv>
  5824a8:	e3500000 	cmp	r0, #0	; 0x0
  5824ac:	1affffc1 	bne	5823b8 <_ZN9Character14endExitVehicleEv+0xc4>
  5824b0:	e30038b8 	movw	r3, #2232	; 0x8b8
  5824b4:	e3a00000 	mov	r0, #0	; 0x0
  5824b8:	e3a01004 	mov	r1, #4	; 0x4
  5824bc:	e18460d3 	ldrd	r6, [r4, r3]
  5824c0:	e0062000 	and	r2, r6, r0
  5824c4:	e0073001 	and	r3, r7, r1
  5824c8:	e3520000 	cmp	r2, #0	; 0x0
  5824cc:	1affffc6 	bne	5823ec <_ZN9Character14endExitVehicleEv+0xf8>
  5824d0:	eafffff0 	b	582498 <_ZN9Character14endExitVehicleEv+0x1a4>
  5824d4:	e59fc05c 	ldr	ip, [pc, #92]	; 582538 <_ZN9Character14endExitVehicleEv+0x244>
  5824d8:	e3a0104f 	mov	r1, #79	; 0x4f
  5824dc:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  5824e0:	e3a0307d 	mov	r3, #125	; 0x7d
  5824e4:	e1a00004 	mov	r0, r4
  5824e8:	e58d6004 	str	r6, [sp, #4]
  5824ec:	e795500c 	ldr	r5, [r5, ip]
  5824f0:	e58d5000 	str	r5, [sp]
  5824f4:	ebffd361 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  5824f8:	e1a00004 	mov	r0, r4
  5824fc:	e3a01059 	mov	r1, #89	; 0x59
  582500:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  582504:	e3a0307d 	mov	r3, #125	; 0x7d
  582508:	e88d0060 	stm	sp, {r5, r6}
  58250c:	ebffd35b 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  582510:	eaffffcb 	b	582444 <_ZN9Character14endExitVehicleEv+0x150>
  582514:	e5940884 	ldr	r0, [r4, #2180]
  582518:	e5903050 	ldr	r3, [r0, #80]
  58251c:	e3530f66 	cmp	r3, #408	; 0x198
  582520:	0affff94 	beq	582378 <_ZN9Character14endExitVehicleEv+0x84>
  582524:	e1a00004 	mov	r0, r4
  582528:	ebffcbae 	bl	5753e8 <_ZN9Character22triggerShieldParticlesEv>
  58252c:	eaffff90 	b	582374 <_ZN9Character14endExitVehicleEv+0x80>
  582530:	00903198 	.word	0x00903198
  582534:	00003600 	.word	0x00003600
  582538:	00002340 	.word	0x00002340
