/* _ZN14ScriptCommands17SystemSpawnEnable5setupEv
 * ScriptCommands::SystemSpawnEnable::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33060
 * Address: 0x00612da4  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 33060
 * Status: analysis listing
 */

00612da4 <_ZN14ScriptCommands17SystemSpawnEnable5setupEv>:
  612da4:	e59f3008 	ldr	r3, [pc, #8]	; 612db4 <_ZN14ScriptCommands17SystemSpawnEnable5setupEv+0x10>
  612da8:	e5d01010 	ldrb	r1, [r0, #16]
  612dac:	e79f0003 	ldr	r0, [pc, r3]
  612db0:	eafabdcf 	b	4c24f4 <_ZN8SpawnMgr12EnableSpawnsEb>
  612db4:	008750ec 	.word	0x008750ec
