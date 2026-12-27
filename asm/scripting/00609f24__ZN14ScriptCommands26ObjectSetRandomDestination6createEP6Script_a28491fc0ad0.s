/* _ZN14ScriptCommands26ObjectSetRandomDestination6createEP6Script
 * ScriptCommands::ObjectSetRandomDestination::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6078
 * Address: 0x00609f24  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 6078
 * Status: analysis listing
 */

00609f24 <_ZN14ScriptCommands26ObjectSetRandomDestination6createEP6Script>:
  609f24:	e59f102c 	ldr	r1, [pc, #44]	; 609f58 <_ZN14ScriptCommands26ObjectSetRandomDestination6createEP6Script+0x34>
  609f28:	e3012279 	movw	r2, #4729	; 0x1279
  609f2c:	e92d4070 	push	{r4, r5, r6, lr}
  609f30:	e3a03001 	mov	r3, #1	; 0x1
  609f34:	e1a04000 	mov	r4, r0
  609f38:	e08f1001 	add	r1, pc, r1
  609f3c:	e3a00014 	mov	r0, #20	; 0x14
  609f40:	ebf608d9 	bl	38c2ac <_Z11CustomAllocjPKcii>
  609f44:	e1a01004 	mov	r1, r4
  609f48:	e1a05000 	mov	r5, r0
  609f4c:	eb00001b 	bl	609fc0 <_ZN14ScriptCommands26ObjectSetRandomDestinationC1EP6Script>
  609f50:	e1a00005 	mov	r0, r5
  609f54:	e8bd8070 	pop	{r4, r5, r6, pc}
  609f58:	007494ac 	.word	0x007494ac
