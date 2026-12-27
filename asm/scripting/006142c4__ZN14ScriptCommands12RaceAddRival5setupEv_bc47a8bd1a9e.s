/* _ZN14ScriptCommands12RaceAddRival5setupEv
 * ScriptCommands::RaceAddRival::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1014
 * Address: 0x006142c4  Size: 0xdc
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 1014
 * Status: analysis listing
 */

006142c4 <_ZN14ScriptCommands12RaceAddRival5setupEv>:
  6142c4:	e59f30c8 	ldr	r3, [pc, #200]	; 614394 <_ZN14ScriptCommands12RaceAddRival5setupEv+0xd0>
  6142c8:	e92d4070 	push	{r4, r5, r6, lr}
  6142cc:	e79f3003 	ldr	r3, [pc, r3]
  6142d0:	e24dd008 	sub	sp, sp, #8	; 0x8
  6142d4:	e1a04000 	mov	r4, r0
  6142d8:	e5d33000 	ldrb	r3, [r3]
  6142dc:	e3530000 	cmp	r3, #0	; 0x0
  6142e0:	1a00001a 	bne	614350 <_ZN14ScriptCommands12RaceAddRival5setupEv+0x8c>
  6142e4:	e2841014 	add	r1, r4, #20	; 0x14
  6142e8:	e5940004 	ldr	r0, [r4, #4]
  6142ec:	ebf9b9e2 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  6142f0:	e2841010 	add	r1, r4, #16	; 0x10
  6142f4:	e1a06000 	mov	r6, r0
  6142f8:	e5940004 	ldr	r0, [r4, #4]
  6142fc:	ebf9b9de 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  614300:	e59037d0 	ldr	r3, [r0, #2000]
  614304:	e3530000 	cmp	r3, #0	; 0x0
  614308:	da000019 	ble	614374 <_ZN14ScriptCommands12RaceAddRival5setupEv+0xb0>
  61430c:	e59037dc 	ldr	r3, [r0, #2012]
  614310:	e5935000 	ldr	r5, [r3]
  614314:	e3550000 	cmp	r5, #0	; 0x0
  614318:	0a000015 	beq	614374 <_ZN14ScriptCommands12RaceAddRival5setupEv+0xb0>
  61431c:	ebf932de 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  614320:	edd47a06 	flds	s15, [r4, #24]
  614324:	eef87ae7 	fsitos	s15, s15
  614328:	e1a02006 	mov	r2, r6
  61432c:	e1a01005 	mov	r1, r5
  614330:	ee173a90 	fmrs	r3, s15
  614334:	e5900008 	ldr	r0, [r0, #8]
  614338:	ebf9aee7 	bl	47fedc <_ZN4Race11addOpponentEP9CharacterPK4Pathf>
  61433c:	e3a03000 	mov	r3, #0	; 0x0
  614340:	e5c538f5 	strb	r3, [r5, #2293]
  614344:	e5c538f4 	strb	r3, [r5, #2292]
  614348:	e28dd008 	add	sp, sp, #8	; 0x8
  61434c:	e8bd8070 	pop	{r4, r5, r6, pc}
  614350:	e5902014 	ldr	r2, [r0, #20]
  614354:	e1a01000 	mov	r1, r0
  614358:	e5903010 	ldr	r3, [r0, #16]
  61435c:	e594c018 	ldr	ip, [r4, #24]
  614360:	e59f0030 	ldr	r0, [pc, #48]	; 614398 <_ZN14ScriptCommands12RaceAddRival5setupEv+0xd4>
  614364:	e08f0000 	add	r0, pc, r0
  614368:	e58dc000 	str	ip, [sp]
  61436c:	eb0bc2e5 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  614370:	eaffffdb 	b	6142e4 <_ZN14ScriptCommands12RaceAddRival5setupEv+0x20>
  614374:	e1a01000 	mov	r1, r0
  614378:	e59f001c 	ldr	r0, [pc, #28]	; 61439c <_ZN14ScriptCommands12RaceAddRival5setupEv+0xd8>
  61437c:	e3e02000 	mvn	r2, #0	; 0x0
  614380:	e3a03000 	mov	r3, #0	; 0x0
  614384:	e79f0000 	ldr	r0, [pc, r0]
  614388:	ebff27d8 	bl	5de2f0 <_ZN17GameObjectManager17spawnNPCInVehicleEP7VehicleiP3NPC>
  61438c:	e1a05000 	mov	r5, r0
  614390:	eaffffe1 	b	61431c <_ZN14ScriptCommands12RaceAddRival5setupEv+0x58>
  614394:	008756bc 	.word	0x008756bc
  614398:	00740a3c 	.word	0x00740a3c
  61439c:	00874720 	.word	0x00874720
