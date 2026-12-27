/* _ZN22RandomEncounterManager14spawnEncounterEv
 * RandomEncounterManager::spawnEncounter()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15154
 * Address: 0x004822d8  Size: 0x114
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:RandomEncounterManager; source candidate from embedded path
 * Source file candidate: RandomEncounterManager.cpp
 * Section: .text
 * Alias symbol indices: 15154
 * Status: analysis listing
 */

004822d8 <_ZN22RandomEncounterManager14spawnEncounterEv>:
  4822d8:	e92d4070 	push	{r4, r5, r6, lr}
  4822dc:	e1a04000 	mov	r4, r0
  4822e0:	e24dd020 	sub	sp, sp, #32	; 0x20
  4822e4:	e5943020 	ldr	r3, [r4, #32]
  4822e8:	e28d6014 	add	r6, sp, #20	; 0x14
  4822ec:	e1a00006 	mov	r0, r6
  4822f0:	e28d5004 	add	r5, sp, #4	; 0x4
  4822f4:	e1a01003 	mov	r1, r3
  4822f8:	e5933000 	ldr	r3, [r3]
  4822fc:	e1a0e00f 	mov	lr, pc
  482300:	e593f06c 	ldr	pc, [r3, #108]
  482304:	e5943020 	ldr	r3, [r4, #32]
  482308:	e1a00003 	mov	r0, r3
  48230c:	e5933000 	ldr	r3, [r3]
  482310:	e1a0e00f 	mov	lr, pc
  482314:	e593f070 	ldr	pc, [r3, #112]
  482318:	e594c024 	ldr	ip, [r4, #36]
  48231c:	e890000f 	ldm	r0, {r0, r1, r2, r3}
  482320:	e885000f 	stm	r5, {r0, r1, r2, r3}
  482324:	e1a0000c 	mov	r0, ip
  482328:	e59c3000 	ldr	r3, [ip]
  48232c:	e1a01006 	mov	r1, r6
  482330:	e1a0e00f 	mov	lr, pc
  482334:	e593f07c 	ldr	pc, [r3, #124]
  482338:	e5943024 	ldr	r3, [r4, #36]
  48233c:	e1a01005 	mov	r1, r5
  482340:	e1a00003 	mov	r0, r3
  482344:	e5933000 	ldr	r3, [r3]
  482348:	e1a0e00f 	mov	lr, pc
  48234c:	e593f084 	ldr	pc, [r3, #132]
  482350:	e59f308c 	ldr	r3, [pc, #140]	; 4823e4 <_ZN22RandomEncounterManager14spawnEncounterEv+0x10c>
  482354:	e79f3003 	ldr	r3, [pc, r3]
  482358:	e5d33000 	ldrb	r3, [r3]
  48235c:	e3530000 	cmp	r3, #0	; 0x0
  482360:	0a000007 	beq	482384 <_ZN22RandomEncounterManager14spawnEncounterEv+0xac>
  482364:	ebfc3a2d 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  482368:	e5943028 	ldr	r3, [r4, #40]
  48236c:	e593101c 	ldr	r1, [r3, #28]
  482370:	eb036326 	bl	55b010 <_ZNK13ScriptManager19getScriptNameFromIDEi>
  482374:	e1a01000 	mov	r1, r0
  482378:	e59f0068 	ldr	r0, [pc, #104]	; 4823e8 <_ZN22RandomEncounterManager14spawnEncounterEv+0x110>
  48237c:	e08f0000 	add	r0, pc, r0
  482380:	eb120ae0 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  482384:	e5943024 	ldr	r3, [r4, #36]
  482388:	e1a00003 	mov	r0, r3
  48238c:	e5933000 	ldr	r3, [r3]
  482390:	e1a0e00f 	mov	lr, pc
  482394:	e593f010 	ldr	pc, [r3, #16]
  482398:	ebfc3a20 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  48239c:	e5943028 	ldr	r3, [r4, #40]
  4823a0:	e3a02000 	mov	r2, #0	; 0x0
  4823a4:	e593101c 	ldr	r1, [r3, #28]
  4823a8:	eb0350d4 	bl	556700 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  4823ac:	e1a05000 	mov	r5, r0
  4823b0:	eb0004b5 	bl	48368c <_ZN6Script3runEv>
  4823b4:	e3a01000 	mov	r1, #0	; 0x0
  4823b8:	e1a00005 	mov	r0, r5
  4823bc:	eb00039c 	bl	483234 <_ZN6Script6updateEi>
  4823c0:	eb00f93c 	bl	4c08b8 <_ZN8SpawnMgr3GetEv>
  4823c4:	e3a01000 	mov	r1, #0	; 0x0
  4823c8:	e1a03001 	mov	r3, r1
  4823cc:	e1a02001 	mov	r2, r1
  4823d0:	eb00f0e3 	bl	4be764 <_ZN8SpawnMgr7ReserveEiii>
  4823d4:	e3a03000 	mov	r3, #0	; 0x0
  4823d8:	e5c43011 	strb	r3, [r4, #17]
  4823dc:	e28dd020 	add	sp, sp, #32	; 0x20
  4823e0:	e8bd8070 	pop	{r4, r5, r6, pc}
  4823e4:	00a050e8 	.word	0x00a050e8
  4823e8:	008b68d4 	.word	0x008b68d4
