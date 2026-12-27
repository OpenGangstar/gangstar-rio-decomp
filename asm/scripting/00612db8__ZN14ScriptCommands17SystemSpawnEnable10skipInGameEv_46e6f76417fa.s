/* _ZN14ScriptCommands17SystemSpawnEnable10skipInGameEv
 * ScriptCommands::SystemSpawnEnable::skipInGame()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8152
 * Address: 0x00612db8  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 8152
 * Status: analysis listing
 */

00612db8 <_ZN14ScriptCommands17SystemSpawnEnable10skipInGameEv>:
  612db8:	e59f3008 	ldr	r3, [pc, #8]	; 612dc8 <_ZN14ScriptCommands17SystemSpawnEnable10skipInGameEv+0x10>
  612dbc:	e3a01001 	mov	r1, #1	; 0x1
  612dc0:	e79f0003 	ldr	r0, [pc, r3]
  612dc4:	eafabdca 	b	4c24f4 <_ZN8SpawnMgr12EnableSpawnsEb>
  612dc8:	008750d8 	.word	0x008750d8
