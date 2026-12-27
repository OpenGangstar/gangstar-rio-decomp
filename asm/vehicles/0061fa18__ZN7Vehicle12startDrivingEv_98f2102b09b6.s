/* _ZN7Vehicle12startDrivingEv
 * Vehicle::startDriving()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19886
 * Address: 0x0061fa18  Size: 0x15c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 19886
 * Status: analysis listing
 */

0061fa18 <_ZN7Vehicle12startDrivingEv>:
  61fa18:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  61fa1c:	e1a04000 	mov	r4, r0
  61fa20:	eb000072 	bl	61fbf0 <_ZNK7Vehicle13isPlayerInCarEv>
  61fa24:	e3500000 	cmp	r0, #0	; 0x0
  61fa28:	0a000006 	beq	61fa48 <_ZN7Vehicle12startDrivingEv+0x30>
  61fa2c:	e5942584 	ldr	r2, [r4, #1412]
  61fa30:	e3a03001 	mov	r3, #1	; 0x1
  61fa34:	e3a01002 	mov	r1, #2	; 0x2
  61fa38:	e5c437e0 	strb	r3, [r4, #2016]
  61fa3c:	e5841590 	str	r1, [r4, #1424]
  61fa40:	e584258c 	str	r2, [r4, #1420]
  61fa44:	e5c43594 	strb	r3, [r4, #1428]
  61fa48:	e59437d0 	ldr	r3, [r4, #2000]
  61fa4c:	e3530000 	cmp	r3, #0	; 0x0
  61fa50:	da000006 	ble	61fa70 <_ZN7Vehicle12startDrivingEv+0x58>
  61fa54:	e59437dc 	ldr	r3, [r4, #2012]
  61fa58:	e5932000 	ldr	r2, [r3]
  61fa5c:	e59f3108 	ldr	r3, [pc, #264]	; 61fb6c <_ZN7Vehicle12startDrivingEv+0x154>
  61fa60:	e79f3003 	ldr	r3, [pc, r3]
  61fa64:	e5933000 	ldr	r3, [r3]
  61fa68:	e1520003 	cmp	r2, r3
  61fa6c:	0a000031 	beq	61fb38 <_ZN7Vehicle12startDrivingEv+0x120>
  61fa70:	e5943518 	ldr	r3, [r4, #1304]
  61fa74:	e3130801 	tst	r3, #65536	; 0x10000
  61fa78:	1a000013 	bne	61facc <_ZN7Vehicle12startDrivingEv+0xb4>
  61fa7c:	e3833010 	orr	r3, r3, #16	; 0x10
  61fa80:	eddf7a38 	flds	s15, [pc, #224]
  61fa84:	e5843518 	str	r3, [r4, #1304]
  61fa88:	edc47a40 	fsts	s15, [r4, #256]
  61fa8c:	e3a03000 	mov	r3, #0	; 0x0
  61fa90:	e1a00004 	mov	r0, r4
  61fa94:	e5c430fc 	strb	r3, [r4, #252]
  61fa98:	eb000054 	bl	61fbf0 <_ZNK7Vehicle13isPlayerInCarEv>
  61fa9c:	e3500000 	cmp	r0, #0	; 0x0
  61faa0:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  61faa4:	ebf620f5 	bl	3a7e80 <_ZN9GS3DStuff11GetTrailMgrEv>
  61faa8:	e3500000 	cmp	r0, #0	; 0x0
  61faac:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  61fab0:	ebf620f2 	bl	3a7e80 <_ZN9GS3DStuff11GetTrailMgrEv>
  61fab4:	e5944484 	ldr	r4, [r4, #1156]
  61fab8:	ee074a90 	fmsr	s15, r4
  61fabc:	eef87a67 	fuitos	s15, s15
  61fac0:	ee171a90 	fmrs	r1, s15
  61fac4:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  61fac8:	eaf91899 	b	465d34 <_ZN8TrailMgr15SetSegmentWidthEf>
  61facc:	e3e01000 	mvn	r1, #0	; 0x0
  61fad0:	e1a00004 	mov	r0, r4
  61fad4:	ebf6aec9 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  61fad8:	e1a00004 	mov	r0, r4
  61fadc:	e3a01000 	mov	r1, #0	; 0x0
  61fae0:	e3a02001 	mov	r2, #1	; 0x1
  61fae4:	ebf80287 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  61fae8:	ebf5c3c7 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  61faec:	e1a06000 	mov	r6, r0
  61faf0:	e5b670fc 	ldr	r7, [r6, #252]!
  61faf4:	e1570006 	cmp	r7, r6
  61faf8:	0a000006 	beq	61fb18 <_ZN7Vehicle12startDrivingEv+0x100>
  61fafc:	e5973008 	ldr	r3, [r7, #8]
  61fb00:	e5975000 	ldr	r5, [r7]
  61fb04:	e1540003 	cmp	r4, r3
  61fb08:	0a000004 	beq	61fb20 <_ZN7Vehicle12startDrivingEv+0x108>
  61fb0c:	e1560005 	cmp	r6, r5
  61fb10:	e1a07005 	mov	r7, r5
  61fb14:	1afffff8 	bne	61fafc <_ZN7Vehicle12startDrivingEv+0xe4>
  61fb18:	e5943518 	ldr	r3, [r4, #1304]
  61fb1c:	eaffffd6 	b	61fa7c <_ZN7Vehicle12startDrivingEv+0x64>
  61fb20:	e1a00007 	mov	r0, r7
  61fb24:	eb186e43 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  61fb28:	e1a00007 	mov	r0, r7
  61fb2c:	e3a01000 	mov	r1, #0	; 0x0
  61fb30:	ebf5b212 	bl	38c380 <_Z10CustomFreePvi>
  61fb34:	eafffff4 	b	61fb0c <_ZN7Vehicle12startDrivingEv+0xf4>
  61fb38:	e59f3030 	ldr	r3, [pc, #48]	; 61fb70 <_ZN7Vehicle12startDrivingEv+0x158>
  61fb3c:	e79f3003 	ldr	r3, [pc, r3]
  61fb40:	e5d33000 	ldrb	r3, [r3]
  61fb44:	e3530000 	cmp	r3, #0	; 0x0
  61fb48:	0affffc8 	beq	61fa70 <_ZN7Vehicle12startDrivingEv+0x58>
  61fb4c:	ebf5c433 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  61fb50:	ebfcdb6d 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  61fb54:	e3500000 	cmp	r0, #0	; 0x0
  61fb58:	1affffc4 	bne	61fa70 <_ZN7Vehicle12startDrivingEv+0x58>
  61fb5c:	ebf5c473 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  61fb60:	ebfc8f52 	bl	5438b0 <_ZN12SoundManager23resetRadioListeningTimeEv>
  61fb64:	eaffffc1 	b	61fa70 <_ZN7Vehicle12startDrivingEv+0x58>
  61fb68:	00000000 	.word	0x00000000
  61fb6c:	0086918c 	.word	0x0086918c
  61fb70:	00865f20 	.word	0x00865f20
