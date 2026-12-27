/* _ZN22RandomEncounterManager17preSpawnEncounterEv
 * RandomEncounterManager::preSpawnEncounter()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12742
 * Address: 0x00482208  Size: 0xd0
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:RandomEncounterManager; source candidate from embedded path
 * Source file candidate: RandomEncounterManager.cpp
 * Section: .text
 * Alias symbol indices: 12742
 * Status: analysis listing
 */

00482208 <_ZN22RandomEncounterManager17preSpawnEncounterEv>:
  482208:	e59f30c4 	ldr	r3, [pc, #196]	; 4822d4 <_ZN22RandomEncounterManager17preSpawnEncounterEv+0xcc>
  48220c:	e92d4030 	push	{r4, r5, lr}
  482210:	e79f3003 	ldr	r3, [pc, r3]
  482214:	e24dd014 	sub	sp, sp, #20	; 0x14
  482218:	e1a04000 	mov	r4, r0
  48221c:	e5933000 	ldr	r3, [r3]
  482220:	e28d5004 	add	r5, sp, #4	; 0x4
  482224:	e1a00005 	mov	r0, r5
  482228:	e1a01003 	mov	r1, r3
  48222c:	e5933000 	ldr	r3, [r3]
  482230:	e1a0e00f 	mov	lr, pc
  482234:	e593f06c 	ldr	pc, [r3, #108]
  482238:	e1a01005 	mov	r1, r5
  48223c:	e1a00004 	mov	r0, r4
  482240:	eb0000a0 	bl	4824c8 <_ZNK22RandomEncounterManager30findClosestRandomEncounterSpotERKN6glitch4core8vector3dIfEE>
  482244:	e2505000 	subs	r5, r0, #0	; 0x0
  482248:	0a00001b 	beq	4822bc <_ZN22RandomEncounterManager17preSpawnEncounterEv+0xb4>
  48224c:	e1a00004 	mov	r0, r4
  482250:	e1a01005 	mov	r1, r5
  482254:	ebffff12 	bl	481ea4 <_ZNK22RandomEncounterManager19findRandomEncounterEP11LevelObject>
  482258:	e3700001 	cmn	r0, #1	; 0x1
  48225c:	0a000016 	beq	4822bc <_ZN22RandomEncounterManager17preSpawnEncounterEv+0xb4>
  482260:	e5943014 	ldr	r3, [r4, #20]
  482264:	e0933280 	adds	r3, r3, r0, lsl #5
  482268:	0a000013 	beq	4822bc <_ZN22RandomEncounterManager17preSpawnEncounterEv+0xb4>
  48226c:	e5845020 	str	r5, [r4, #32]
  482270:	e1a00004 	mov	r0, r4
  482274:	e5843028 	str	r3, [r4, #40]
  482278:	e5931014 	ldr	r1, [r3, #20]
  48227c:	ebffff9f 	bl	482100 <_ZNK22RandomEncounterManager31findRandomEncounterParentMarkerEi>
  482280:	e3500000 	cmp	r0, #0	; 0x0
  482284:	e5840024 	str	r0, [r4, #36]
  482288:	0a00000e 	beq	4822c8 <_ZN22RandomEncounterManager17preSpawnEncounterEv+0xc0>
  48228c:	e5903050 	ldr	r3, [r0, #80]
  482290:	e584300c 	str	r3, [r4, #12]
  482294:	eb00f987 	bl	4c08b8 <_ZN8SpawnMgr3GetEv>
  482298:	e5942028 	ldr	r2, [r4, #40]
  48229c:	e592300c 	ldr	r3, [r2, #12]
  4822a0:	e5921008 	ldr	r1, [r2, #8]
  4822a4:	e5922010 	ldr	r2, [r2, #16]
  4822a8:	eb00f12d 	bl	4be764 <_ZN8SpawnMgr7ReserveEiii>
  4822ac:	e3a03001 	mov	r3, #1	; 0x1
  4822b0:	e5c43011 	strb	r3, [r4, #17]
  4822b4:	e28dd014 	add	sp, sp, #20	; 0x14
  4822b8:	e8bd8030 	pop	{r4, r5, pc}
  4822bc:	e5940024 	ldr	r0, [r4, #36]
  4822c0:	e3500000 	cmp	r0, #0	; 0x0
  4822c4:	1afffff0 	bne	48228c <_ZN22RandomEncounterManager17preSpawnEncounterEv+0x84>
  4822c8:	e1a00004 	mov	r0, r4
  4822cc:	eb000046 	bl	4823ec <_ZN22RandomEncounterManager16despawnEncounterEv>
  4822d0:	eafffff7 	b	4822b4 <_ZN22RandomEncounterManager17preSpawnEncounterEv+0xac>
  4822d4:	00a069dc 	.word	0x00a069dc
