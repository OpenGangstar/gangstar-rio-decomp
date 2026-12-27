/* _ZN14ScriptCommands7VarWait6updateEi
 * ScriptCommands::VarWait::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16833
 * Address: 0x00615da8  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 16833
 * Status: analysis listing
 */

00615da8 <_ZN14ScriptCommands7VarWait6updateEi>:
  615da8:	e92d4070 	push	{r4, r5, r6, lr}
  615dac:	e1a04000 	mov	r4, r0
  615db0:	ebf5eb9a 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  615db4:	e5942014 	ldr	r2, [r4, #20]
  615db8:	e5943018 	ldr	r3, [r4, #24]
  615dbc:	e0802102 	add	r2, r0, r2, lsl #2
  615dc0:	e59225ac 	ldr	r2, [r2, #1452]
  615dc4:	e1530002 	cmp	r3, r2
  615dc8:	0a000003 	beq	615ddc <_ZN14ScriptCommands7VarWait6updateEi+0x34>
  615dcc:	ebf5eb93 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  615dd0:	ebfcf4ad 	bl	55308c <_ZN13ScriptManager17haveToSkipVarWaitEv>
  615dd4:	e2505000 	subs	r5, r0, #0	; 0x0
  615dd8:	0a000001 	beq	615de4 <_ZN14ScriptCommands7VarWait6updateEi+0x3c>
  615ddc:	e3a00001 	mov	r0, #1	; 0x1
  615de0:	e8bd8070 	pop	{r4, r5, r6, pc}
  615de4:	ebf5eb8d 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  615de8:	e5942014 	ldr	r2, [r4, #20]
  615dec:	e5943018 	ldr	r3, [r4, #24]
  615df0:	e0802102 	add	r2, r0, r2, lsl #2
  615df4:	e59225ac 	ldr	r2, [r2, #1452]
  615df8:	e1530002 	cmp	r3, r2
  615dfc:	a1a00005 	movge	r0, r5
  615e00:	b5d40010 	ldrblt	r0, [r4, #16]
  615e04:	e8bd8070 	pop	{r4, r5, r6, pc}
