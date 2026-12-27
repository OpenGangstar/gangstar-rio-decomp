/* _ZN8SaveGameC1Ev
 * SaveGame::SaveGame()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28800
 * Address: 0x00457500  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28800
 * Status: analysis listing
 */

00457500 <_ZN8SaveGameC1Ev>:
  457500:	e92d4070 	push	{r4, r5, r6, lr}
  457504:	e59f4024 	ldr	r4, [pc, #36]	; 457530 <_ZN8SaveGameC1Ev+0x30>
  457508:	e1a05000 	mov	r5, r0
  45750c:	ebffe9f1 	bl	451cd8 <_ZN11PersistenceC2Ev>
  457510:	e59f301c 	ldr	r3, [pc, #28]	; 457534 <_ZN8SaveGameC1Ev+0x34>
  457514:	e08f4004 	add	r4, pc, r4
  457518:	e7943003 	ldr	r3, [r4, r3]
  45751c:	e2833008 	add	r3, r3, #8	; 0x8
  457520:	e5853000 	str	r3, [r5]
  457524:	ebffffce 	bl	457464 <_Z17InitEncryptionKeyv>
  457528:	e1a00005 	mov	r0, r5
  45752c:	e8bd8070 	pop	{r4, r5, r6, pc}
  457530:	00a2df90 	.word	0x00a2df90
  457534:	000017b4 	.word	0x000017b4
