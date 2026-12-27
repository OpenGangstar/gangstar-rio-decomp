/* _ZN14ScriptCommands10ScriptLock5setupEv
 * ScriptCommands::ScriptLock::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35114
 * Address: 0x0060dd78  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 35114
 * Status: analysis listing
 */

0060dd78 <_ZN14ScriptCommands10ScriptLock5setupEv>:
  60dd78:	e92d4010 	push	{r4, lr}
  60dd7c:	e1a04000 	mov	r4, r0
  60dd80:	ebf60ba6 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  60dd84:	e3a02000 	mov	r2, #0	; 0x0
  60dd88:	e5941010 	ldr	r1, [r4, #16]
  60dd8c:	ebfd225b 	bl	556700 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  60dd90:	e8bd4010 	pop	{r4, lr}
  60dd94:	eaf9d629 	b	483640 <_ZN6Script4lockEv>
