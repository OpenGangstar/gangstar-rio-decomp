/* _ZN7Vehicle7destroyEv
 * Vehicle::destroy()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15327
 * Address: 0x006287e4  Size: 0x110
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 15327
 * Status: analysis listing
 */

006287e4 <_ZN7Vehicle7destroyEv>:
  6287e4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  6287e8:	e5d0556d 	ldrb	r5, [r0, #1389]
  6287ec:	e1a04000 	mov	r4, r0
  6287f0:	e3550000 	cmp	r5, #0	; 0x0
  6287f4:	18bd81f0 	popne	{r4, r5, r6, r7, r8, pc}
  6287f8:	ebffddfb 	bl	61ffec <_ZN7Vehicle13killOccupantsEv>
  6287fc:	e1a00004 	mov	r0, r4
  628800:	e5943000 	ldr	r3, [r4]
  628804:	e3a06001 	mov	r6, #1	; 0x1
  628808:	e1a0e00f 	mov	lr, pc
  62880c:	e593f11c 	ldr	pc, [r3, #284]
  628810:	e5943000 	ldr	r3, [r4]
  628814:	e1a00004 	mov	r0, r4
  628818:	e1a0e00f 	mov	lr, pc
  62881c:	e593f0c4 	ldr	pc, [r3, #196]
  628820:	e1a00004 	mov	r0, r4
  628824:	ebfff948 	bl	626d4c <_ZN7Vehicle9stopSirenEv>
  628828:	e5c4656d 	strb	r6, [r4, #1389]
  62882c:	e1a00004 	mov	r0, r4
  628830:	e3e01000 	mvn	r1, #0	; 0x0
  628834:	ebf68b71 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  628838:	e1a02006 	mov	r2, r6
  62883c:	e1a00004 	mov	r0, r4
  628840:	e1a01005 	mov	r1, r5
  628844:	ebf7df2f 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  628848:	ebf5a06f 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  62884c:	e1a06000 	mov	r6, r0
  628850:	e5b670fc 	ldr	r7, [r6, #252]!
  628854:	e1570006 	cmp	r7, r6
  628858:	0a000006 	beq	628878 <_ZN7Vehicle7destroyEv+0x94>
  62885c:	e5973008 	ldr	r3, [r7, #8]
  628860:	e5975000 	ldr	r5, [r7]
  628864:	e1540003 	cmp	r4, r3
  628868:	0a000013 	beq	6288bc <_ZN7Vehicle7destroyEv+0xd8>
  62886c:	e1560005 	cmp	r6, r5
  628870:	e1a07005 	mov	r7, r5
  628874:	1afffff8 	bne	62885c <_ZN7Vehicle7destroyEv+0x78>
  628878:	e59f3070 	ldr	r3, [pc, #112]	; 6288f0 <_ZN7Vehicle7destroyEv+0x10c>
  62887c:	e1a01004 	mov	r1, r4
  628880:	e3a05001 	mov	r5, #1	; 0x1
  628884:	e79f0003 	ldr	r0, [pc, r3]
  628888:	ebf8de5e 	bl	460208 <_ZN18AchievementManager22recordDestroyedVehicleERK7Vehicle>
  62888c:	e5c456c0 	strb	r5, [r4, #1728]
  628890:	e1a00004 	mov	r0, r4
  628894:	ebf68c60 	bl	3cba1c <_ZNK11LevelObject7isActorEv>
  628898:	e3500000 	cmp	r0, #0	; 0x0
  62889c:	0a00000c 	beq	6288d4 <_ZN7Vehicle7destroyEv+0xf0>
  6288a0:	e5943008 	ldr	r3, [r4, #8]
  6288a4:	e3a02001 	mov	r2, #1	; 0x1
  6288a8:	e5c4256d 	strb	r2, [r4, #1389]
  6288ac:	e3130702 	tst	r3, #524288	; 0x80000
  6288b0:	13833b02 	orrne	r3, r3, #2048	; 0x800
  6288b4:	15843008 	strne	r3, [r4, #8]
  6288b8:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  6288bc:	e1a00007 	mov	r0, r7
  6288c0:	eb184adc 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  6288c4:	e1a00007 	mov	r0, r7
  6288c8:	e3a01000 	mov	r1, #0	; 0x0
  6288cc:	ebf58eab 	bl	38c380 <_Z10CustomFreePvi>
  6288d0:	eaffffe5 	b	62886c <_ZN7Vehicle7destroyEv+0x88>
  6288d4:	e1a01005 	mov	r1, r5
  6288d8:	e5943000 	ldr	r3, [r4]
  6288dc:	e1a00004 	mov	r0, r4
  6288e0:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  6288e4:	e1a0e00f 	mov	lr, pc
  6288e8:	e593f14c 	ldr	pc, [r3, #332]
  6288ec:	eaffffeb 	b	6288a0 <_ZN7Vehicle7destroyEv+0xbc>
  6288f0:	0085e290 	.word	0x0085e290
