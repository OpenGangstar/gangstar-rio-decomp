/* _ZN12StoryManager12missionAbortEv
 * StoryManager::missionAbort()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7894
 * Address: 0x00461b2c  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager; source candidate from embedded path
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Alias symbol indices: 7894
 * Status: analysis listing
 */

00461b2c <_ZN12StoryManager12missionAbortEv>:
  461b2c:	e92d4070 	push	{r4, r5, r6, lr}
  461b30:	ebfcbc3a 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  461b34:	e3e01000 	mvn	r1, #0	; 0x0
  461b38:	eb03d5ae 	bl	5571f8 <_ZN13ScriptManager20rewindRunningScriptsEi>
  461b3c:	ebff3de0 	bl	4312c4 <_ZN10GPSManager11getInstanceEv>
  461b40:	e1a04000 	mov	r4, r0
  461b44:	e5900000 	ldr	r0, [r0]
  461b48:	ebff3a7e 	bl	430548 <_ZN3GPS5cleanEv>
  461b4c:	e59f2048 	ldr	r2, [pc, #72]	; 461b9c <_ZN12StoryManager12missionAbortEv+0x70>
  461b50:	e5943044 	ldr	r3, [r4, #68]
  461b54:	e79f5002 	ldr	r5, [pc, r2]
  461b58:	e5843048 	str	r3, [r4, #72]
  461b5c:	e59f303c 	ldr	r3, [pc, #60]	; 461ba0 <_ZN12StoryManager12missionAbortEv+0x74>
  461b60:	e5954000 	ldr	r4, [r5]
  461b64:	e79f3003 	ldr	r3, [pc, r3]
  461b68:	e5930000 	ldr	r0, [r3]
  461b6c:	eb014870 	bl	4b3d34 <_ZN6Player12switchPlayerEPS_>
  461b70:	e5953000 	ldr	r3, [r5]
  461b74:	e1540003 	cmp	r4, r3
  461b78:	0a000004 	beq	461b90 <_ZN12StoryManager12missionAbortEv+0x64>
  461b7c:	e59f3020 	ldr	r3, [pc, #32]	; 461ba4 <_ZN12StoryManager12missionAbortEv+0x78>
  461b80:	e1a01004 	mov	r1, r4
  461b84:	e3a02000 	mov	r2, #0	; 0x0
  461b88:	e79f0003 	ldr	r0, [pc, r3]
  461b8c:	eb05f528 	bl	5df034 <_ZN17GameObjectManager7disableEP11LevelObjectb>
  461b90:	ebfd1317 	bl	3a67f4 <_ZN22RandomEncounterManager11getInstanceEv>
  461b94:	e8bd4070 	pop	{r4, r5, r6, lr}
  461b98:	ea008342 	b	4828a8 <_ZN22RandomEncounterManager5StartEv>
  461b9c:	00a27098 	.word	0x00a27098
  461ba0:	00a27f4c 	.word	0x00a27f4c
  461ba4:	00a26f1c 	.word	0x00a26f1c
