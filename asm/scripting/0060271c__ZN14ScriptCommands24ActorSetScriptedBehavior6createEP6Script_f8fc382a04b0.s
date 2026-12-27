/* _ZN14ScriptCommands24ActorSetScriptedBehavior6createEP6Script
 * ScriptCommands::ActorSetScriptedBehavior::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15525
 * Address: 0x0060271c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 15525
 * Status: analysis listing
 */

0060271c <_ZN14ScriptCommands24ActorSetScriptedBehavior6createEP6Script>:
  60271c:	e59f102c 	ldr	r1, [pc, #44]	; 602750 <_ZN14ScriptCommands24ActorSetScriptedBehavior6createEP6Script+0x34>
  602720:	e300297b 	movw	r2, #2427	; 0x97b
  602724:	e92d4070 	push	{r4, r5, r6, lr}
  602728:	e3a03001 	mov	r3, #1	; 0x1
  60272c:	e1a04000 	mov	r4, r0
  602730:	e08f1001 	add	r1, pc, r1
  602734:	e3a00020 	mov	r0, #32	; 0x20
  602738:	ebf626db 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60273c:	e1a01004 	mov	r1, r4
  602740:	e1a05000 	mov	r5, r0
  602744:	eb00001e 	bl	6027c4 <_ZN14ScriptCommands24ActorSetScriptedBehaviorC1EP6Script>
  602748:	e1a00005 	mov	r0, r5
  60274c:	e8bd8070 	pop	{r4, r5, r6, pc}
  602750:	00750cb4 	.word	0x00750cb4
