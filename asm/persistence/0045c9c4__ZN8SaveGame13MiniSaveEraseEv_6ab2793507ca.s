/* _ZN8SaveGame13MiniSaveEraseEv
 * SaveGame::MiniSaveErase()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19009
 * Address: 0x0045c9c4  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19009
 * Status: analysis listing
 */

0045c9c4 <_ZN8SaveGame13MiniSaveEraseEv>:
  45c9c4:	e59f300c 	ldr	r3, [pc, #12]	; 45c9d8 <_ZN8SaveGame13MiniSaveEraseEv+0x14>
  45c9c8:	e3a02000 	mov	r2, #0	; 0x0
  45c9cc:	e79f3003 	ldr	r3, [pc, r3]
  45c9d0:	e5c3202c 	strb	r2, [r3, #44]
  45c9d4:	e12fff1e 	bx	lr
  45c9d8:	00a2b594 	.word	0x00a2b594
