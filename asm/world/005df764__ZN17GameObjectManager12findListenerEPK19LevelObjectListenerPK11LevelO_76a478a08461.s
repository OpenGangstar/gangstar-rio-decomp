/* _ZN17GameObjectManager12findListenerEPK19LevelObjectListenerPK11LevelObject
 * GameObjectManager::findListener(LevelObjectListener const*, LevelObject const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19021
 * Address: 0x005df764  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager; source candidate from embedded path
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Alias symbol indices: 19021
 * Status: analysis listing
 */

005df764 <_ZN17GameObjectManager12findListenerEPK19LevelObjectListenerPK11LevelObject>:
  5df764:	e92d0070 	push	{r4, r5, r6}
  5df768:	e5903044 	ldr	r3, [r0, #68]
  5df76c:	e5904040 	ldr	r4, [r0, #64]
  5df770:	e0643003 	rsb	r3, r4, r3
  5df774:	e1a03143 	asr	r3, r3, #2
  5df778:	e0836103 	add	r6, r3, r3, lsl #2
  5df77c:	e0866206 	add	r6, r6, r6, lsl #4
  5df780:	e0866406 	add	r6, r6, r6, lsl #8
  5df784:	e0866806 	add	r6, r6, r6, lsl #16
  5df788:	e0936086 	adds	r6, r3, r6, lsl #1
  5df78c:	0a000010 	beq	5df7d4 <_ZN17GameObjectManager12findListenerEPK19LevelObjectListenerPK11LevelObject+0x70>
  5df790:	e3a0c000 	mov	ip, #0	; 0x0
  5df794:	e1a0300c 	mov	r3, ip
  5df798:	ea000001 	b	5df7a4 <_ZN17GameObjectManager12findListenerEPK19LevelObjectListenerPK11LevelObject+0x40>
  5df79c:	e1530006 	cmp	r3, r6
  5df7a0:	0a00000b 	beq	5df7d4 <_ZN17GameObjectManager12findListenerEPK19LevelObjectListenerPK11LevelObject+0x70>
  5df7a4:	e08c008c 	add	r0, ip, ip, lsl #1
  5df7a8:	e2833001 	add	r3, r3, #1	; 0x1
  5df7ac:	e1a0c003 	mov	ip, r3
  5df7b0:	e7945100 	ldr	r5, [r4, r0, lsl #2]
  5df7b4:	e0840100 	add	r0, r4, r0, lsl #2
  5df7b8:	e1550001 	cmp	r5, r1
  5df7bc:	1afffff6 	bne	5df79c <_ZN17GameObjectManager12findListenerEPK19LevelObjectListenerPK11LevelObject+0x38>
  5df7c0:	e5905004 	ldr	r5, [r0, #4]
  5df7c4:	e1550002 	cmp	r5, r2
  5df7c8:	1afffff3 	bne	5df79c <_ZN17GameObjectManager12findListenerEPK19LevelObjectListenerPK11LevelObject+0x38>
  5df7cc:	e8bd0070 	pop	{r4, r5, r6}
  5df7d0:	e12fff1e 	bx	lr
  5df7d4:	e3a00000 	mov	r0, #0	; 0x0
  5df7d8:	eafffffb 	b	5df7cc <_ZN17GameObjectManager12findListenerEPK19LevelObjectListenerPK11LevelObject+0x68>
