/* _ZN14ScriptCommands16IngameTextSetVar6revertEv
 * ScriptCommands::IngameTextSetVar::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31584
 * Address: 0x006068a4  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 31584
 * Status: analysis listing
 */

006068a4 <_ZN14ScriptCommands16IngameTextSetVar6revertEv>:
  6068a4:	e92d4010 	push	{r4, lr}
  6068a8:	ebf628dc 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  6068ac:	e8bd4010 	pop	{r4, lr}
  6068b0:	eafd5204 	b	55b0c8 <_ZN13ScriptManager19resetVariableStringEv>
