/* _ZN17GameObjectManager13delayedDeleteEP11LevelObject
 * GameObjectManager::delayedDelete(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12234
 * Address: 0x005df1f4  Size: 0x1b0
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager; source candidate from embedded path
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Alias symbol indices: 12234
 * Status: analysis listing
 */

005df1f4 <_ZN17GameObjectManager13delayedDeleteEP11LevelObject>:
  5df1f4:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5df1f8:	e24dd004 	sub	sp, sp, #4	; 0x4
  5df1fc:	e1a04001 	mov	r4, r1
  5df200:	e1a06000 	mov	r6, r0
  5df204:	ebfb1735 	bl	4a4ee0 <_ZN4Lock11getInstanceEv>
  5df208:	e59f5180 	ldr	r5, [pc, #384]	; 5df390 <_ZN17GameObjectManager13delayedDeleteEP11LevelObject+0x19c>
  5df20c:	e08f5005 	add	r5, pc, r5
  5df210:	e5903004 	ldr	r3, [r0, #4]
  5df214:	e1540003 	cmp	r4, r3
  5df218:	0a000057 	beq	5df37c <_ZN17GameObjectManager13delayedDeleteEP11LevelObject+0x188>
  5df21c:	e5943024 	ldr	r3, [r4, #36]
  5df220:	e3530000 	cmp	r3, #0	; 0x0
  5df224:	0a000004 	beq	5df23c <_ZN17GameObjectManager13delayedDeleteEP11LevelObject+0x48>
  5df228:	e5943000 	ldr	r3, [r4]
  5df22c:	e1a00004 	mov	r0, r4
  5df230:	e3a01001 	mov	r1, #1	; 0x1
  5df234:	e1a0e00f 	mov	lr, pc
  5df238:	e593f0dc 	ldr	pc, [r3, #220]
  5df23c:	e5943050 	ldr	r3, [r4, #80]
  5df240:	e30021f9 	movw	r2, #505	; 0x1f9
  5df244:	e1530002 	cmp	r3, r2
  5df248:	0a00003f 	beq	5df34c <_ZN17GameObjectManager13delayedDeleteEP11LevelObject+0x158>
  5df24c:	e35300d6 	cmp	r3, #214	; 0xd6
  5df250:	0a00003d 	beq	5df34c <_ZN17GameObjectManager13delayedDeleteEP11LevelObject+0x158>
  5df254:	e3530f56 	cmp	r3, #344	; 0x158
  5df258:	0a00003b 	beq	5df34c <_ZN17GameObjectManager13delayedDeleteEP11LevelObject+0x158>
  5df25c:	e35300ec 	cmp	r3, #236	; 0xec
  5df260:	0a000039 	beq	5df34c <_ZN17GameObjectManager13delayedDeleteEP11LevelObject+0x158>
  5df264:	e353004d 	cmp	r3, #77	; 0x4d
  5df268:	0a000037 	beq	5df34c <_ZN17GameObjectManager13delayedDeleteEP11LevelObject+0x158>
  5df26c:	e594304c 	ldr	r3, [r4, #76]
  5df270:	e5d31020 	ldrb	r1, [r3, #32]
  5df274:	e3510000 	cmp	r1, #0	; 0x0
  5df278:	1a000039 	bne	5df364 <_ZN17GameObjectManager13delayedDeleteEP11LevelObject+0x170>
  5df27c:	e1c3a1d8 	ldrd	sl, [r3, #24]
  5df280:	e3a08002 	mov	r8, #2	; 0x2
  5df284:	e3a09000 	mov	r9, #0	; 0x0
  5df288:	e00a2008 	and	r2, sl, r8
  5df28c:	e00b3009 	and	r3, fp, r9
  5df290:	e1920003 	orrs	r0, r2, r3
  5df294:	1a000035 	bne	5df370 <_ZN17GameObjectManager13delayedDeleteEP11LevelObject+0x17c>
  5df298:	e59f20f4 	ldr	r2, [pc, #244]	; 5df394 <_ZN17GameObjectManager13delayedDeleteEP11LevelObject+0x1a0>
  5df29c:	e5943008 	ldr	r3, [r4, #8]
  5df2a0:	e7958002 	ldr	r8, [r5, r2]
  5df2a4:	e3c33020 	bic	r3, r3, #32	; 0x20
  5df2a8:	e5843008 	str	r3, [r4, #8]
  5df2ac:	e5983000 	ldr	r3, [r8]
  5df2b0:	e3130001 	tst	r3, #1	; 0x1
  5df2b4:	0a000013 	beq	5df308 <_ZN17GameObjectManager13delayedDeleteEP11LevelObject+0x114>
  5df2b8:	e59f70d8 	ldr	r7, [pc, #216]	; 5df398 <_ZN17GameObjectManager13delayedDeleteEP11LevelObject+0x1a4>
  5df2bc:	e7953007 	ldr	r3, [r5, r7]
  5df2c0:	e59300c8 	ldr	r0, [r3, #200]
  5df2c4:	e3500000 	cmp	r0, #0	; 0x0
  5df2c8:	0a000001 	beq	5df2d4 <_ZN17GameObjectManager13delayedDeleteEP11LevelObject+0xe0>
  5df2cc:	e1a01004 	mov	r1, r4
  5df2d0:	ebf956e4 	bl	434e68 <_ZN7MiniMap24deregisterForMapTrackingEP11LevelObject>
  5df2d4:	e1a00004 	mov	r0, r4
  5df2d8:	ebf7ba8c 	bl	3cdd10 <_ZN11LevelObject26notifyLevelObjectOfDespawnEv>
  5df2dc:	e1a01004 	mov	r1, r4
  5df2e0:	e5963000 	ldr	r3, [r6]
  5df2e4:	e1a00006 	mov	r0, r6
  5df2e8:	e1a0e00f 	mov	lr, pc
  5df2ec:	e593f008 	ldr	pc, [r3, #8]
  5df2f0:	e1a00006 	mov	r0, r6
  5df2f4:	e1a01004 	mov	r1, r4
  5df2f8:	e3a02004 	mov	r2, #4	; 0x4
  5df2fc:	e28dd004 	add	sp, sp, #4	; 0x4
  5df300:	e8bd4ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5df304:	eafffa53 	b	5ddc58 <_ZN17GameObjectManager3AddEP11LevelObjecti>
  5df308:	e1a00008 	mov	r0, r8
  5df30c:	ebf646e9 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  5df310:	e3500000 	cmp	r0, #0	; 0x0
  5df314:	0affffe7 	beq	5df2b8 <_ZN17GameObjectManager13delayedDeleteEP11LevelObject+0xc4>
  5df318:	e59f7078 	ldr	r7, [pc, #120]	; 5df398 <_ZN17GameObjectManager13delayedDeleteEP11LevelObject+0x1a4>
  5df31c:	e795a007 	ldr	sl, [r5, r7]
  5df320:	e1a0000a 	mov	r0, sl
  5df324:	ebf903f3 	bl	4202f8 <_ZN11CHudManagerC1Ev>
  5df328:	e1a00008 	mov	r0, r8
  5df32c:	ebf6478f 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  5df330:	e59f3064 	ldr	r3, [pc, #100]	; 5df39c <_ZN17GameObjectManager13delayedDeleteEP11LevelObject+0x1a8>
  5df334:	e1a0000a 	mov	r0, sl
  5df338:	e7951003 	ldr	r1, [r5, r3]
  5df33c:	e59f305c 	ldr	r3, [pc, #92]	; 5df3a0 <_ZN17GameObjectManager13delayedDeleteEP11LevelObject+0x1ac>
  5df340:	e7952003 	ldr	r2, [r5, r3]
  5df344:	ebf645b5 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  5df348:	eaffffdb 	b	5df2bc <_ZN17GameObjectManager13delayedDeleteEP11LevelObject+0xc8>
  5df34c:	e1a00004 	mov	r0, r4
  5df350:	ebfc6efa 	bl	4faf40 <_ZN8TrainCar16removeCollisionsEv>
  5df354:	e594304c 	ldr	r3, [r4, #76]
  5df358:	e5d31020 	ldrb	r1, [r3, #32]
  5df35c:	e3510000 	cmp	r1, #0	; 0x0
  5df360:	0affffc5 	beq	5df27c <_ZN17GameObjectManager13delayedDeleteEP11LevelObject+0x88>
  5df364:	e1a00004 	mov	r0, r4
  5df368:	eb011428 	bl	624410 <_ZN7Vehicle16removeCollisionsEv>
  5df36c:	eaffffc9 	b	5df298 <_ZN17GameObjectManager13delayedDeleteEP11LevelObject+0xa4>
  5df370:	e1a00004 	mov	r0, r4
  5df374:	ebfe41c6 	bl	56fa94 <_ZN9Character16removeCollisionsEb>
  5df378:	eaffffc6 	b	5df298 <_ZN17GameObjectManager13delayedDeleteEP11LevelObject+0xa4>
  5df37c:	ebfb16d7 	bl	4a4ee0 <_ZN4Lock11getInstanceEv>
  5df380:	e3a01000 	mov	r1, #0	; 0x0
  5df384:	e3a02001 	mov	r2, #1	; 0x1
  5df388:	ebfb1ac6 	bl	4a5ea8 <_ZN4Lock9setTargetEP11LevelObjectb>
  5df38c:	eaffffa2 	b	5df21c <_ZN17GameObjectManager13delayedDeleteEP11LevelObject+0x28>
  5df390:	008a6298 	.word	0x008a6298
  5df394:	00002200 	.word	0x00002200
  5df398:	00002558 	.word	0x00002558
  5df39c:	00002714 	.word	0x00002714
  5df3a0:	00001838 	.word	0x00001838
