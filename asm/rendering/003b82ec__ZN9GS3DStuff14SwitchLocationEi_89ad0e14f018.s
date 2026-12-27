/* _ZN9GS3DStuff14SwitchLocationEi
 * GS3DStuff::SwitchLocation(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2802
 * Address: 0x003b82ec  Size: 0x1c4
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 2802
 * Status: analysis listing
 */

003b82ec <_ZN9GS3DStuff14SwitchLocationEi>:
  3b82ec:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  3b82f0:	e59f41a4 	ldr	r4, [pc, #420]	; 3b849c <_ZN9GS3DStuff14SwitchLocationEi+0x1b0>
  3b82f4:	e59f71a4 	ldr	r7, [pc, #420]	; 3b84a0 <_ZN9GS3DStuff14SwitchLocationEi+0x1b4>
  3b82f8:	e24dd010 	sub	sp, sp, #16	; 0x10
  3b82fc:	e08f4004 	add	r4, pc, r4
  3b8300:	e1a05000 	mov	r5, r0
  3b8304:	e7943007 	ldr	r3, [r4, r7]
  3b8308:	e5933000 	ldr	r3, [r3]
  3b830c:	e1530000 	cmp	r3, r0
  3b8310:	0a000049 	beq	3b843c <_ZN9GS3DStuff14SwitchLocationEi+0x150>
  3b8314:	e59f3188 	ldr	r3, [pc, #392]	; 3b84a4 <_ZN9GS3DStuff14SwitchLocationEi+0x1b8>
  3b8318:	e1a01000 	mov	r1, r0
  3b831c:	e7948003 	ldr	r8, [r4, r3]
  3b8320:	e1a00008 	mov	r0, r8
  3b8324:	eb00df33 	bl	3efff8 <_ZNK5World11GetLocationEi>
  3b8328:	e3a01002 	mov	r1, #2	; 0x2
  3b832c:	e1a06000 	mov	r6, r0
  3b8330:	e1a00008 	mov	r0, r8
  3b8334:	eb00df2f 	bl	3efff8 <_ZNK5World11GetLocationEi>
  3b8338:	e1a01005 	mov	r1, r5
  3b833c:	e1a08000 	mov	r8, r0
  3b8340:	e1a00006 	mov	r0, r6
  3b8344:	eb01ef1f 	bl	433fc8 <_ZN3Map7loadMapERKN7Structs8LocationEi>
  3b8348:	e3a01002 	mov	r1, #2	; 0x2
  3b834c:	e1a00008 	mov	r0, r8
  3b8350:	eb01ef1c 	bl	433fc8 <_ZN3Map7loadMapERKN7Structs8LocationEi>
  3b8354:	e1a00005 	mov	r0, r5
  3b8358:	eb01ef14 	bl	433fb0 <_ZN3Map6getMapEi>
  3b835c:	eb01eaa1 	bl	432de8 <_ZN3Map7initMapEPS_>
  3b8360:	ebff49e4 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3b8364:	e1a08000 	mov	r8, r0
  3b8368:	e1a00005 	mov	r0, r5
  3b836c:	eb01ef0f 	bl	433fb0 <_ZN3Map6getMapEi>
  3b8370:	e1a01000 	mov	r1, r0
  3b8374:	e1a00008 	mov	r0, r8
  3b8378:	eb01b19d 	bl	4249f4 <_ZN11CHudManager10setMinimapEP3Map>
  3b837c:	eb01e3d0 	bl	4312c4 <_ZN10GPSManager11getInstanceEv>
  3b8380:	e1a08000 	mov	r8, r0
  3b8384:	e1a00005 	mov	r0, r5
  3b8388:	eb01ef08 	bl	433fb0 <_ZN3Map6getMapEi>
  3b838c:	e5983000 	ldr	r3, [r8]
  3b8390:	e5880008 	str	r0, [r8, #8]
  3b8394:	e5830004 	str	r0, [r3, #4]
  3b8398:	e5983004 	ldr	r3, [r8, #4]
  3b839c:	e5830004 	str	r0, [r3, #4]
  3b83a0:	e5d68008 	ldrb	r8, [r6, #8]
  3b83a4:	e3580000 	cmp	r8, #0	; 0x0
  3b83a8:	0a000025 	beq	3b8444 <_ZN9GS3DStuff14SwitchLocationEi+0x158>
  3b83ac:	eb05247c 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  3b83b0:	e3a01001 	mov	r1, #1	; 0x1
  3b83b4:	eb052f05 	bl	503fd0 <_ZN13CameraManager13setFollowModeEN12FollowCamera11eFollowModeE>
  3b83b8:	e3a08001 	mov	r8, #1	; 0x1
  3b83bc:	ebffb8ea 	bl	3a676c <_ZN7DayTime3GetEv>
  3b83c0:	e59f30e0 	ldr	r3, [pc, #224]	; 3b84a8 <_ZN9GS3DStuff14SwitchLocationEi+0x1bc>
  3b83c4:	e3a02000 	mov	r2, #0	; 0x0
  3b83c8:	e5c08034 	strb	r8, [r0, #52]
  3b83cc:	e7940003 	ldr	r0, [r4, r3]
  3b83d0:	e5961004 	ldr	r1, [r6, #4]
  3b83d4:	eb0894d2 	bl	5dd724 <_ZNK17GameObjectManager19GetGameObjectByNameEPKcb>
  3b83d8:	e2509000 	subs	r9, r0, #0	; 0x0
  3b83dc:	0a000025 	beq	3b8478 <_ZN9GS3DStuff14SwitchLocationEi+0x18c>
  3b83e0:	ebff6189 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3b83e4:	e5c080dc 	strb	r8, [r0, #220]
  3b83e8:	ebff6187 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3b83ec:	e1a01009 	mov	r1, r9
  3b83f0:	e5993000 	ldr	r3, [r9]
  3b83f4:	e1a0a000 	mov	sl, r0
  3b83f8:	e28d0004 	add	r0, sp, #4	; 0x4
  3b83fc:	e1a0e00f 	mov	lr, pc
  3b8400:	e593f06c 	ldr	pc, [r3, #108]
  3b8404:	e59f30a0 	ldr	r3, [pc, #160]	; 3b84ac <_ZN9GS3DStuff14SwitchLocationEi+0x1c0>
  3b8408:	e5ca80cd 	strb	r8, [sl, #205]
  3b840c:	e7942007 	ldr	r2, [r4, r7]
  3b8410:	eddd7a01 	flds	s15, [sp, #4]
  3b8414:	e7943003 	ldr	r3, [r4, r3]
  3b8418:	edca7a34 	fsts	s15, [sl, #208]
  3b841c:	eddd7a02 	flds	s15, [sp, #8]
  3b8420:	edca7a35 	fsts	s15, [sl, #212]
  3b8424:	eddd7a03 	flds	s15, [sp, #12]
  3b8428:	edca7a36 	fsts	s15, [sl, #216]
  3b842c:	e5825000 	str	r5, [r2]
  3b8430:	e5930000 	ldr	r0, [r3]
  3b8434:	e5d61000 	ldrb	r1, [r6]
  3b8438:	eb03fdc0 	bl	4b7b40 <_ZN6Player25toggleFollowersVisibilityEb>
  3b843c:	e28dd010 	add	sp, sp, #16	; 0x10
  3b8440:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  3b8444:	eb052456 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  3b8448:	e1a01008 	mov	r1, r8
  3b844c:	eb052edf 	bl	503fd0 <_ZN13CameraManager13setFollowModeEN12FollowCamera11eFollowModeE>
  3b8450:	ebffb8c5 	bl	3a676c <_ZN7DayTime3GetEv>
  3b8454:	e5c08034 	strb	r8, [r0, #52]
  3b8458:	ebff616b 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3b845c:	e5c080dc 	strb	r8, [r0, #220]
  3b8460:	ebff6169 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3b8464:	eddf7a0b 	flds	s15, [pc, #44]
  3b8468:	e5c080cd 	strb	r8, [r0, #205]
  3b846c:	edc07a36 	fsts	s15, [r0, #216]
  3b8470:	edc07a34 	fsts	s15, [r0, #208]
  3b8474:	edc07a35 	fsts	s15, [r0, #212]
  3b8478:	e59f302c 	ldr	r3, [pc, #44]	; 3b84ac <_ZN9GS3DStuff14SwitchLocationEi+0x1c0>
  3b847c:	e7942007 	ldr	r2, [r4, r7]
  3b8480:	e7943003 	ldr	r3, [r4, r3]
  3b8484:	e5825000 	str	r5, [r2]
  3b8488:	e5d61000 	ldrb	r1, [r6]
  3b848c:	e5930000 	ldr	r0, [r3]
  3b8490:	eb03fdaa 	bl	4b7b40 <_ZN6Player25toggleFollowersVisibilityEb>
  3b8494:	eaffffe8 	b	3b843c <_ZN9GS3DStuff14SwitchLocationEi+0x150>
  3b8498:	00000000 	.word	0x00000000
  3b849c:	00acd1a8 	.word	0x00acd1a8
  3b84a0:	00000fcc 	.word	0x00000fcc
  3b84a4:	000025b4 	.word	0x000025b4
  3b84a8:	00003600 	.word	0x00003600
  3b84ac:	00003748 	.word	0x00003748
