/* _ZN14ScriptCommands13ActorWaitStop6createEP6Script
 * ScriptCommands::ActorWaitStop::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3996
 * Address: 0x00601dcc  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 3996
 * Status: analysis listing
 */

00601dcc <_ZN14ScriptCommands13ActorWaitStop6createEP6Script>:
  601dcc:	e59f102c 	ldr	r1, [pc, #44]	; 601e00 <_ZN14ScriptCommands13ActorWaitStop6createEP6Script+0x34>
  601dd0:	e30028d4 	movw	r2, #2260	; 0x8d4
  601dd4:	e92d4070 	push	{r4, r5, r6, lr}
  601dd8:	e3a03001 	mov	r3, #1	; 0x1
  601ddc:	e1a04000 	mov	r4, r0
  601de0:	e08f1001 	add	r1, pc, r1
  601de4:	e3a00018 	mov	r0, #24	; 0x18
  601de8:	ebf6292f 	bl	38c2ac <_Z11CustomAllocjPKcii>
  601dec:	e1a01004 	mov	r1, r4
  601df0:	e1a05000 	mov	r5, r0
  601df4:	eb00001b 	bl	601e68 <_ZN14ScriptCommands13ActorWaitStopC1EP6Script>
  601df8:	e1a00005 	mov	r0, r5
  601dfc:	e8bd8070 	pop	{r4, r5, r6, pc}
  601e00:	00751604 	.word	0x00751604
