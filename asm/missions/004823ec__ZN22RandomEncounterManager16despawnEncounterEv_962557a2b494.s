/* _ZN22RandomEncounterManager16despawnEncounterEv
 * RandomEncounterManager::despawnEncounter()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10277
 * Address: 0x004823ec  Size: 0xdc
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:RandomEncounterManager; source candidate from embedded path
 * Source file candidate: RandomEncounterManager.cpp
 * Section: .text
 * Alias symbol indices: 10277
 * Status: analysis listing
 */

004823ec <_ZN22RandomEncounterManager16despawnEncounterEv>:
  4823ec:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4823f0:	e5903020 	ldr	r3, [r0, #32]
  4823f4:	e59f50bc 	ldr	r5, [pc, #188]	; 4824b8 <_ZN22RandomEncounterManager16despawnEncounterEv+0xcc>
  4823f8:	e1a04000 	mov	r4, r0
  4823fc:	e3530000 	cmp	r3, #0	; 0x0
  482400:	e08f5005 	add	r5, pc, r5
  482404:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  482408:	e5903024 	ldr	r3, [r0, #36]
  48240c:	e3530000 	cmp	r3, #0	; 0x0
  482410:	0a000015 	beq	48246c <_ZN22RandomEncounterManager16despawnEncounterEv+0x80>
  482414:	e59f30a0 	ldr	r3, [pc, #160]	; 4824bc <_ZN22RandomEncounterManager16despawnEncounterEv+0xd0>
  482418:	e7956003 	ldr	r6, [r5, r3]
  48241c:	e5d63000 	ldrb	r3, [r6]
  482420:	e3530000 	cmp	r3, #0	; 0x0
  482424:	1a000014 	bne	48247c <_ZN22RandomEncounterManager16despawnEncounterEv+0x90>
  482428:	e59f6090 	ldr	r6, [pc, #144]	; 4824c0 <_ZN22RandomEncounterManager16despawnEncounterEv+0xd4>
  48242c:	ebfc39fb 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  482430:	e1a07000 	mov	r7, r0
  482434:	ebfc39f9 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  482438:	e5943028 	ldr	r3, [r4, #40]
  48243c:	e3a02000 	mov	r2, #0	; 0x0
  482440:	e593101c 	ldr	r1, [r3, #28]
  482444:	eb0350ad 	bl	556700 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  482448:	e1a01000 	mov	r1, r0
  48244c:	e1a00007 	mov	r0, r7
  482450:	eb034ae5 	bl	554fec <_ZN13ScriptManager10lockScriptEP6Script>
  482454:	e7950006 	ldr	r0, [r5, r6]
  482458:	e5941024 	ldr	r1, [r4, #36]
  48245c:	e3a02000 	mov	r2, #0	; 0x0
  482460:	eb0572f3 	bl	5df034 <_ZN17GameObjectManager7disableEP11LevelObjectb>
  482464:	e3a03000 	mov	r3, #0	; 0x0
  482468:	e5843024 	str	r3, [r4, #36]
  48246c:	e3a03000 	mov	r3, #0	; 0x0
  482470:	e5843028 	str	r3, [r4, #40]
  482474:	e5843020 	str	r3, [r4, #32]
  482478:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  48247c:	ebfc39e7 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  482480:	e5943028 	ldr	r3, [r4, #40]
  482484:	e593101c 	ldr	r1, [r3, #28]
  482488:	eb0362e0 	bl	55b010 <_ZNK13ScriptManager19getScriptNameFromIDEi>
  48248c:	e1a01000 	mov	r1, r0
  482490:	e59f002c 	ldr	r0, [pc, #44]	; 4824c4 <_ZN22RandomEncounterManager16despawnEncounterEv+0xd8>
  482494:	e08f0000 	add	r0, pc, r0
  482498:	eb120a9a 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48249c:	e5d63000 	ldrb	r3, [r6]
  4824a0:	e3530000 	cmp	r3, #0	; 0x0
  4824a4:	0affffdf 	beq	482428 <_ZN22RandomEncounterManager16despawnEncounterEv+0x3c>
  4824a8:	e59f6010 	ldr	r6, [pc, #16]	; 4824c0 <_ZN22RandomEncounterManager16despawnEncounterEv+0xd4>
  4824ac:	e7950006 	ldr	r0, [r5, r6]
  4824b0:	eb0571a4 	bl	5deb48 <_ZNK17GameObjectManager10printAliasEv>
  4824b4:	eaffffdc 	b	48242c <_ZN22RandomEncounterManager16despawnEncounterEv+0x40>
  4824b8:	00a030a4 	.word	0x00a030a4
  4824bc:	00001f98 	.word	0x00001f98
  4824c0:	00003600 	.word	0x00003600
  4824c4:	008b67dc 	.word	0x008b67dc
