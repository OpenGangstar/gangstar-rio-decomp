/* _ZN14ScriptCommands6VarSet10skipInGameEv
 * ScriptCommands::VarSet::skipInGame()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25900
 * Address: 0x00615ca4  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 25900
 * Status: analysis listing
 */

00615ca4 <_ZN14ScriptCommands6VarSet10skipInGameEv>:
  615ca4:	e92d4010 	push	{r4, lr}
  615ca8:	e1a04000 	mov	r4, r0
  615cac:	ebf5ebdb 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  615cb0:	e5942010 	ldr	r2, [r4, #16]
  615cb4:	e5943014 	ldr	r3, [r4, #20]
  615cb8:	e0802102 	add	r2, r0, r2, lsl #2
  615cbc:	e58235ac 	str	r3, [r2, #1452]
  615cc0:	e8bd8010 	pop	{r4, pc}
