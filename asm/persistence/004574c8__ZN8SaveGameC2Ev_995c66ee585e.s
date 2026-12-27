/* _ZN8SaveGameC2Ev
 * SaveGame::SaveGame()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17763
 * Address: 0x004574c8  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17763
 * Status: analysis listing
 */

004574c8 <_ZN8SaveGameC2Ev>:
  4574c8:	e92d4070 	push	{r4, r5, r6, lr}
  4574cc:	e59f4024 	ldr	r4, [pc, #36]	; 4574f8 <_ZN8SaveGameC2Ev+0x30>
  4574d0:	e1a05000 	mov	r5, r0
  4574d4:	ebffe9ff 	bl	451cd8 <_ZN11PersistenceC2Ev>
  4574d8:	e59f301c 	ldr	r3, [pc, #28]	; 4574fc <_ZN8SaveGameC2Ev+0x34>
  4574dc:	e08f4004 	add	r4, pc, r4
  4574e0:	e7943003 	ldr	r3, [r4, r3]
  4574e4:	e2833008 	add	r3, r3, #8	; 0x8
  4574e8:	e5853000 	str	r3, [r5]
  4574ec:	ebffffdc 	bl	457464 <_Z17InitEncryptionKeyv>
  4574f0:	e1a00005 	mov	r0, r5
  4574f4:	e8bd8070 	pop	{r4, r5, r6, pc}
  4574f8:	00a2dfc8 	.word	0x00a2dfc8
  4574fc:	000017b4 	.word	0x000017b4
