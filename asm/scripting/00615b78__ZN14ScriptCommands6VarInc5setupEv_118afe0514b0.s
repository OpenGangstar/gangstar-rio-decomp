/* _ZN14ScriptCommands6VarInc5setupEv
 * ScriptCommands::VarInc::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33754
 * Address: 0x00615b78  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 33754
 * Status: analysis listing
 */

00615b78 <_ZN14ScriptCommands6VarInc5setupEv>:
  615b78:	e92d4070 	push	{r4, r5, r6, lr}
  615b7c:	e1a04000 	mov	r4, r0
  615b80:	ebf5ec26 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  615b84:	e5943010 	ldr	r3, [r4, #16]
  615b88:	e0803103 	add	r3, r0, r3, lsl #2
  615b8c:	e59355ac 	ldr	r5, [r3, #1452]
  615b90:	ebf5ec22 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  615b94:	e5942010 	ldr	r2, [r4, #16]
  615b98:	e5943014 	ldr	r3, [r4, #20]
  615b9c:	e0853003 	add	r3, r5, r3
  615ba0:	e0802102 	add	r2, r0, r2, lsl #2
  615ba4:	e58235ac 	str	r3, [r2, #1452]
  615ba8:	e8bd8070 	pop	{r4, r5, r6, pc}
