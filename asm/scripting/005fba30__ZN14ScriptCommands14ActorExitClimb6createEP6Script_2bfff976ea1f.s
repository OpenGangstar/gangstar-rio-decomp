/* _ZN14ScriptCommands14ActorExitClimb6createEP6Script
 * ScriptCommands::ActorExitClimb::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16967
 * Address: 0x005fba30  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 16967
 * Status: analysis listing
 */

005fba30 <_ZN14ScriptCommands14ActorExitClimb6createEP6Script>:
  5fba30:	e59f102c 	ldr	r1, [pc, #44]	; 5fba64 <_ZN14ScriptCommands14ActorExitClimb6createEP6Script+0x34>
  5fba34:	e300224e 	movw	r2, #590	; 0x24e
  5fba38:	e92d4070 	push	{r4, r5, r6, lr}
  5fba3c:	e3a03001 	mov	r3, #1	; 0x1
  5fba40:	e1a04000 	mov	r4, r0
  5fba44:	e08f1001 	add	r1, pc, r1
  5fba48:	e3a00014 	mov	r0, #20	; 0x14
  5fba4c:	ebf64216 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5fba50:	e1a01004 	mov	r1, r4
  5fba54:	e1a05000 	mov	r5, r0
  5fba58:	eb00001b 	bl	5fbacc <_ZN14ScriptCommands14ActorExitClimbC1EP6Script>
  5fba5c:	e1a00005 	mov	r0, r5
  5fba60:	e8bd8070 	pop	{r4, r5, r6, pc}
  5fba64:	007579a0 	.word	0x007579a0
