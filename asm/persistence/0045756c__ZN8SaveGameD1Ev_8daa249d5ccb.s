/* _ZN8SaveGameD1Ev
 * SaveGame::~SaveGame()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12211
 * Address: 0x0045756c  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12211
 * Status: analysis listing
 */

0045756c <_ZN8SaveGameD1Ev>:
  45756c:	e59f3024 	ldr	r3, [pc, #36]	; 457598 <_ZN8SaveGameD1Ev+0x2c>
  457570:	e59f2024 	ldr	r2, [pc, #36]	; 45759c <_ZN8SaveGameD1Ev+0x30>
  457574:	e08f3003 	add	r3, pc, r3
  457578:	e92d4010 	push	{r4, lr}
  45757c:	e7932002 	ldr	r2, [r3, r2]
  457580:	e1a04000 	mov	r4, r0
  457584:	e2822008 	add	r2, r2, #8	; 0x8
  457588:	e5802000 	str	r2, [r0]
  45758c:	ebffe9e7 	bl	451d30 <_ZN11PersistenceD2Ev>
  457590:	e1a00004 	mov	r0, r4
  457594:	e8bd8010 	pop	{r4, pc}
  457598:	00a2df30 	.word	0x00a2df30
  45759c:	000017b4 	.word	0x000017b4
