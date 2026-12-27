/* _ZN14ScriptCommands17SystemSpawnEnable6revertEv
 * ScriptCommands::SystemSpawnEnable::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32620
 * Address: 0x00612dcc  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 32620
 * Status: analysis listing
 */

00612dcc <_ZN14ScriptCommands17SystemSpawnEnable6revertEv>:
  612dcc:	e59f3008 	ldr	r3, [pc, #8]	; 612ddc <_ZN14ScriptCommands17SystemSpawnEnable6revertEv+0x10>
  612dd0:	e3a01001 	mov	r1, #1	; 0x1
  612dd4:	e79f0003 	ldr	r0, [pc, r3]
  612dd8:	eafabdc5 	b	4c24f4 <_ZN8SpawnMgr12EnableSpawnsEb>
  612ddc:	008750c4 	.word	0x008750c4
