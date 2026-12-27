/* _ZNK8SaveGame14MiniSaveExistsEv
 * SaveGame::MiniSaveExists() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29667
 * Address: 0x0045c81c  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29667
 * Status: analysis listing
 */

0045c81c <_ZNK8SaveGame14MiniSaveExistsEv>:
  45c81c:	e59f3008 	ldr	r3, [pc, #8]	; 45c82c <_ZNK8SaveGame14MiniSaveExistsEv+0x10>
  45c820:	e79f3003 	ldr	r3, [pc, r3]
  45c824:	e5d3002c 	ldrb	r0, [r3, #44]
  45c828:	e12fff1e 	bx	lr
  45c82c:	00a2b740 	.word	0x00a2b740
