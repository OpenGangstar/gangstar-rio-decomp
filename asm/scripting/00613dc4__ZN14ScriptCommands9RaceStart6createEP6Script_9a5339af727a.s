/* _ZN14ScriptCommands9RaceStart6createEP6Script
 * ScriptCommands::RaceStart::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21674
 * Address: 0x00613dc4  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 21674
 * Status: analysis listing
 */

00613dc4 <_ZN14ScriptCommands9RaceStart6createEP6Script>:
  613dc4:	e59f102c 	ldr	r1, [pc, #44]	; 613df8 <_ZN14ScriptCommands9RaceStart6createEP6Script+0x34>
  613dc8:	e3012e2b 	movw	r2, #7723	; 0x1e2b
  613dcc:	e92d4070 	push	{r4, r5, r6, lr}
  613dd0:	e3a03001 	mov	r3, #1	; 0x1
  613dd4:	e1a04000 	mov	r4, r0
  613dd8:	e08f1001 	add	r1, pc, r1
  613ddc:	e3a00014 	mov	r0, #20	; 0x14
  613de0:	ebf5e131 	bl	38c2ac <_Z11CustomAllocjPKcii>
  613de4:	e1a01004 	mov	r1, r4
  613de8:	e1a05000 	mov	r5, r0
  613dec:	eb00001b 	bl	613e60 <_ZN14ScriptCommands9RaceStartC1EP6Script>
  613df0:	e1a00005 	mov	r0, r5
  613df4:	e8bd8070 	pop	{r4, r5, r6, pc}
  613df8:	0073f60c 	.word	0x0073f60c
