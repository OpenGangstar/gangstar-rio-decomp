/* _ZN14ScriptCommands7VarWait13setVariableIdEv
 * ScriptCommands::VarWait::setVariableId()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26660
 * Address: 0x00615e08  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 26660
 * Status: analysis listing
 */

00615e08 <_ZN14ScriptCommands7VarWait13setVariableIdEv>:
  615e08:	e92d4010 	push	{r4, lr}
  615e0c:	e1a04000 	mov	r4, r0
  615e10:	ebf5eb82 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  615e14:	e5942014 	ldr	r2, [r4, #20]
  615e18:	e5943018 	ldr	r3, [r4, #24]
  615e1c:	e0802102 	add	r2, r0, r2, lsl #2
  615e20:	e58235ac 	str	r3, [r2, #1452]
  615e24:	e8bd8010 	pop	{r4, pc}
