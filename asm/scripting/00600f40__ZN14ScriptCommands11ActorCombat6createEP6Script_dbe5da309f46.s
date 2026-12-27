/* _ZN14ScriptCommands11ActorCombat6createEP6Script
 * ScriptCommands::ActorCombat::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22907
 * Address: 0x00600f40  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 22907
 * Status: analysis listing
 */

00600f40 <_ZN14ScriptCommands11ActorCombat6createEP6Script>:
  600f40:	e59f102c 	ldr	r1, [pc, #44]	; 600f74 <_ZN14ScriptCommands11ActorCombat6createEP6Script+0x34>
  600f44:	e3a02e7f 	mov	r2, #2032	; 0x7f0
  600f48:	e92d4070 	push	{r4, r5, r6, lr}
  600f4c:	e3a03001 	mov	r3, #1	; 0x1
  600f50:	e1a04000 	mov	r4, r0
  600f54:	e08f1001 	add	r1, pc, r1
  600f58:	e3a00014 	mov	r0, #20	; 0x14
  600f5c:	ebf62cd2 	bl	38c2ac <_Z11CustomAllocjPKcii>
  600f60:	e1a01004 	mov	r1, r4
  600f64:	e1a05000 	mov	r5, r0
  600f68:	eb00001b 	bl	600fdc <_ZN14ScriptCommands11ActorCombatC1EP6Script>
  600f6c:	e1a00005 	mov	r0, r5
  600f70:	e8bd8070 	pop	{r4, r5, r6, pc}
  600f74:	00752490 	.word	0x00752490
