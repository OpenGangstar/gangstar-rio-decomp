/* _ZN7Vehicle5cleanEv
 * Vehicle::clean()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8239
 * Address: 0x0062a310  Size: 0x1ec
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 8239
 * Status: analysis listing
 */

0062a310 <_ZN7Vehicle5cleanEv>:
  62a310:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  62a314:	e59022dc 	ldr	r2, [r0, #732]
  62a318:	e59f71c0 	ldr	r7, [pc, #448]	; 62a4e0 <_ZN7Vehicle5cleanEv+0x1d0>
  62a31c:	e1a04000 	mov	r4, r0
  62a320:	e3520000 	cmp	r2, #0	; 0x0
  62a324:	e08f7007 	add	r7, pc, r7
  62a328:	da000017 	ble	62a38c <_ZN7Vehicle5cleanEv+0x7c>
  62a32c:	e3a05000 	mov	r5, #0	; 0x0
  62a330:	e59fa1ac 	ldr	sl, [pc, #428]	; 62a4e4 <_ZN7Vehicle5cleanEv+0x1d4>
  62a334:	e1a06005 	mov	r6, r5
  62a338:	e1a08005 	mov	r8, r5
  62a33c:	e59432e0 	ldr	r3, [r4, #736]
  62a340:	e2866001 	add	r6, r6, #1	; 0x1
  62a344:	e0833005 	add	r3, r3, r5
  62a348:	e5933004 	ldr	r3, [r3, #4]
  62a34c:	e3530000 	cmp	r3, #0	; 0x0
  62a350:	0a00000a 	beq	62a380 <_ZN7Vehicle5cleanEv+0x70>
  62a354:	ebf6ed23 	bl	3e57e8 <_ZN16SceneNodeManager11getInstanceEv>
  62a358:	e59432e0 	ldr	r3, [r4, #736]
  62a35c:	e797200a 	ldr	r2, [r7, sl]
  62a360:	e0833005 	add	r3, r3, r5
  62a364:	e5921000 	ldr	r1, [r2]
  62a368:	e5932004 	ldr	r2, [r3, #4]
  62a36c:	ebf6f150 	bl	3e68b4 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE>
  62a370:	e59432e0 	ldr	r3, [r4, #736]
  62a374:	e0833005 	add	r3, r3, r5
  62a378:	e5838004 	str	r8, [r3, #4]
  62a37c:	e59422dc 	ldr	r2, [r4, #732]
  62a380:	e1560002 	cmp	r6, r2
  62a384:	e2855050 	add	r5, r5, #80	; 0x50
  62a388:	baffffeb 	blt	62a33c <_ZN7Vehicle5cleanEv+0x2c>
  62a38c:	e5943184 	ldr	r3, [r4, #388]
  62a390:	e3530000 	cmp	r3, #0	; 0x0
  62a394:	0a00001a 	beq	62a404 <_ZN7Vehicle5cleanEv+0xf4>
  62a398:	e1a00004 	mov	r0, r4
  62a39c:	e5943000 	ldr	r3, [r4]
  62a3a0:	e1a0e00f 	mov	lr, pc
  62a3a4:	e593f140 	ldr	pc, [r3, #320]
  62a3a8:	e59f3138 	ldr	r3, [pc, #312]	; 62a4e8 <_ZN7Vehicle5cleanEv+0x1d8>
  62a3ac:	e2841f61 	add	r1, r4, #388	; 0x184
  62a3b0:	e3a02001 	mov	r2, #1	; 0x1
  62a3b4:	e7973003 	ldr	r3, [r7, r3]
  62a3b8:	e5930000 	ldr	r0, [r3]
  62a3bc:	ebf6950f 	bl	3cf800 <_Z11DestroyBodyP7b2WorldRP6b2Bodyb>
  62a3c0:	e59430e0 	ldr	r3, [r4, #224]
  62a3c4:	e3530000 	cmp	r3, #0	; 0x0
  62a3c8:	0a000004 	beq	62a3e0 <_ZN7Vehicle5cleanEv+0xd0>
  62a3cc:	e1a00003 	mov	r0, r3
  62a3d0:	e3a01000 	mov	r1, #0	; 0x0
  62a3d4:	e5933000 	ldr	r3, [r3]
  62a3d8:	e1a0e00f 	mov	lr, pc
  62a3dc:	e593f054 	ldr	pc, [r3, #84]
  62a3e0:	e594502c 	ldr	r5, [r4, #44]
  62a3e4:	e3550000 	cmp	r5, #0	; 0x0
  62a3e8:	0a000005 	beq	62a404 <_ZN7Vehicle5cleanEv+0xf4>
  62a3ec:	e1a00005 	mov	r0, r5
  62a3f0:	ebf6b299 	bl	3d6e5c <_ZN16PhysicAttributesD1Ev>
  62a3f4:	e1a00005 	mov	r0, r5
  62a3f8:	ebf58899 	bl	38c664 <_ZdlPv>
  62a3fc:	e3a03000 	mov	r3, #0	; 0x0
  62a400:	e584302c 	str	r3, [r4, #44]
  62a404:	e59f30e0 	ldr	r3, [pc, #224]	; 62a4ec <_ZN7Vehicle5cleanEv+0x1dc>
  62a408:	e7976003 	ldr	r6, [r7, r3]
  62a40c:	e5963000 	ldr	r3, [r6]
  62a410:	e3130001 	tst	r3, #1	; 0x1
  62a414:	0a000019 	beq	62a480 <_ZN7Vehicle5cleanEv+0x170>
  62a418:	e59f50d0 	ldr	r5, [pc, #208]	; 62a4f0 <_ZN7Vehicle5cleanEv+0x1e0>
  62a41c:	e7973005 	ldr	r3, [r7, r5]
  62a420:	e59334ac 	ldr	r3, [r3, #1196]
  62a424:	e1540003 	cmp	r4, r3
  62a428:	0a000028 	beq	62a4d0 <_ZN7Vehicle5cleanEv+0x1c0>
  62a42c:	e5943518 	ldr	r3, [r4, #1304]
  62a430:	e3a05000 	mov	r5, #0	; 0x0
  62a434:	e1a01005 	mov	r1, r5
  62a438:	e2840f89 	add	r0, r4, #548	; 0x224
  62a43c:	e3c33202 	bic	r3, r3, #536870912	; 0x20000000
  62a440:	e58454e4 	str	r5, [r4, #1252]
  62a444:	e5843518 	str	r3, [r4, #1304]
  62a448:	e5c457d9 	strb	r5, [r4, #2009]
  62a44c:	ebffbd95 	bl	619aa8 <_ZN7Vehicle13LightNodeInfo10SetVisibleEb>
  62a450:	e1a00004 	mov	r0, r4
  62a454:	ebffe91e 	bl	6248d4 <_ZN7Vehicle10cleanSeatsEv>
  62a458:	e1a00004 	mov	r0, r4
  62a45c:	ebffe92a 	bl	62490c <_ZN7Vehicle10cleanDoorsEv>
  62a460:	e1a00004 	mov	r0, r4
  62a464:	e5943000 	ldr	r3, [r4]
  62a468:	e1a0e00f 	mov	lr, pc
  62a46c:	e593f100 	ldr	pc, [r3, #256]
  62a470:	e1a00004 	mov	r0, r4
  62a474:	e1a01005 	mov	r1, r5
  62a478:	e8bd47f0 	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
  62a47c:	ea000b60 	b	62d204 <_ZN7Vehicle11setAttackedEb>
  62a480:	e1a00006 	mov	r0, r6
  62a484:	ebf51a8b 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  62a488:	e3500000 	cmp	r0, #0	; 0x0
  62a48c:	0affffe1 	beq	62a418 <_ZN7Vehicle5cleanEv+0x108>
  62a490:	e59f5058 	ldr	r5, [pc, #88]	; 62a4f0 <_ZN7Vehicle5cleanEv+0x1e0>
  62a494:	e7978005 	ldr	r8, [r7, r5]
  62a498:	e1a00008 	mov	r0, r8
  62a49c:	ebfc9b4f 	bl	5511e0 <_ZN13ScriptManagerC1Ev>
  62a4a0:	e1a00006 	mov	r0, r6
  62a4a4:	ebf51b31 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  62a4a8:	e59f3044 	ldr	r3, [pc, #68]	; 62a4f4 <_ZN7Vehicle5cleanEv+0x1e4>
  62a4ac:	e1a00008 	mov	r0, r8
  62a4b0:	e7971003 	ldr	r1, [r7, r3]
  62a4b4:	e59f303c 	ldr	r3, [pc, #60]	; 62a4f8 <_ZN7Vehicle5cleanEv+0x1e8>
  62a4b8:	e7972003 	ldr	r2, [r7, r3]
  62a4bc:	ebf51957 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  62a4c0:	e7973005 	ldr	r3, [r7, r5]
  62a4c4:	e59334ac 	ldr	r3, [r3, #1196]
  62a4c8:	e1540003 	cmp	r4, r3
  62a4cc:	1affffd6 	bne	62a42c <_ZN7Vehicle5cleanEv+0x11c>
  62a4d0:	ebf599d2 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  62a4d4:	e3a01000 	mov	r1, #0	; 0x0
  62a4d8:	ebfcb603 	bl	557cec <_ZN13ScriptManager16setLockedVehicleEP7Vehicle>
  62a4dc:	eaffffd2 	b	62a42c <_ZN7Vehicle5cleanEv+0x11c>
  62a4e0:	0085b180 	.word	0x0085b180
  62a4e4:	00002fcc 	.word	0x00002fcc
  62a4e8:	0000192c 	.word	0x0000192c
  62a4ec:	00001684 	.word	0x00001684
  62a4f0:	00000e9c 	.word	0x00000e9c
  62a4f4:	00004830 	.word	0x00004830
  62a4f8:	00001838 	.word	0x00001838
