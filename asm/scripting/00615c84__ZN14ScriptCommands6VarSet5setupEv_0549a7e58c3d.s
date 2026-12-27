/* _ZN14ScriptCommands6VarSet5setupEv
 * ScriptCommands::VarSet::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7788
 * Address: 0x00615c84  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 7788
 * Status: analysis listing
 */

00615c84 <_ZN14ScriptCommands6VarSet5setupEv>:
  615c84:	e92d4010 	push	{r4, lr}
  615c88:	e1a04000 	mov	r4, r0
  615c8c:	ebf5ebe3 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  615c90:	e5942010 	ldr	r2, [r4, #16]
  615c94:	e5943014 	ldr	r3, [r4, #20]
  615c98:	e0802102 	add	r2, r0, r2, lsl #2
  615c9c:	e58235ac 	str	r3, [r2, #1452]
  615ca0:	e8bd8010 	pop	{r4, pc}
