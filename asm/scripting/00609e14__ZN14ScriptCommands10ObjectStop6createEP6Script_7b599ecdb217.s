/* _ZN14ScriptCommands10ObjectStop6createEP6Script
 * ScriptCommands::ObjectStop::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1653
 * Address: 0x00609e14  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 1653
 * Status: analysis listing
 */

00609e14 <_ZN14ScriptCommands10ObjectStop6createEP6Script>:
  609e14:	e59f102c 	ldr	r1, [pc, #44]	; 609e48 <_ZN14ScriptCommands10ObjectStop6createEP6Script+0x34>
  609e18:	e301226d 	movw	r2, #4717	; 0x126d
  609e1c:	e92d4070 	push	{r4, r5, r6, lr}
  609e20:	e3a03001 	mov	r3, #1	; 0x1
  609e24:	e1a04000 	mov	r4, r0
  609e28:	e08f1001 	add	r1, pc, r1
  609e2c:	e3a00014 	mov	r0, #20	; 0x14
  609e30:	ebf6091d 	bl	38c2ac <_Z11CustomAllocjPKcii>
  609e34:	e1a01004 	mov	r1, r4
  609e38:	e1a05000 	mov	r5, r0
  609e3c:	eb00001b 	bl	609eb0 <_ZN14ScriptCommands10ObjectStopC1EP6Script>
  609e40:	e1a00005 	mov	r0, r5
  609e44:	e8bd8070 	pop	{r4, r5, r6, pc}
  609e48:	007495bc 	.word	0x007495bc
