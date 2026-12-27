/* _ZN8SaveGameD2Ev
 * SaveGame::~SaveGame()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10456
 * Address: 0x00457538  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10456
 * Status: analysis listing
 */

00457538 <_ZN8SaveGameD2Ev>:
  457538:	e59f3024 	ldr	r3, [pc, #36]	; 457564 <_ZN8SaveGameD2Ev+0x2c>
  45753c:	e59f2024 	ldr	r2, [pc, #36]	; 457568 <_ZN8SaveGameD2Ev+0x30>
  457540:	e08f3003 	add	r3, pc, r3
  457544:	e92d4010 	push	{r4, lr}
  457548:	e7932002 	ldr	r2, [r3, r2]
  45754c:	e1a04000 	mov	r4, r0
  457550:	e2822008 	add	r2, r2, #8	; 0x8
  457554:	e5802000 	str	r2, [r0]
  457558:	ebffe9f4 	bl	451d30 <_ZN11PersistenceD2Ev>
  45755c:	e1a00004 	mov	r0, r4
  457560:	e8bd8010 	pop	{r4, pc}
  457564:	00a2df64 	.word	0x00a2df64
  457568:	000017b4 	.word	0x000017b4
