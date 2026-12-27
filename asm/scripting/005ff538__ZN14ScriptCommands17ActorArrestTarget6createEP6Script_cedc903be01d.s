/* _ZN14ScriptCommands17ActorArrestTarget6createEP6Script
 * ScriptCommands::ActorArrestTarget::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28669
 * Address: 0x005ff538  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 28669
 * Status: analysis listing
 */

005ff538 <_ZN14ScriptCommands17ActorArrestTarget6createEP6Script>:
  5ff538:	e59f102c 	ldr	r1, [pc, #44]	; 5ff56c <_ZN14ScriptCommands17ActorArrestTarget6createEP6Script+0x34>
  5ff53c:	e3002651 	movw	r2, #1617	; 0x651
  5ff540:	e92d4070 	push	{r4, r5, r6, lr}
  5ff544:	e3a03001 	mov	r3, #1	; 0x1
  5ff548:	e1a04000 	mov	r4, r0
  5ff54c:	e08f1001 	add	r1, pc, r1
  5ff550:	e3a00014 	mov	r0, #20	; 0x14
  5ff554:	ebf63354 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5ff558:	e1a01004 	mov	r1, r4
  5ff55c:	e1a05000 	mov	r5, r0
  5ff560:	eb00001b 	bl	5ff5d4 <_ZN14ScriptCommands17ActorArrestTargetC1EP6Script>
  5ff564:	e1a00005 	mov	r0, r5
  5ff568:	e8bd8070 	pop	{r4, r5, r6, pc}
  5ff56c:	00753e98 	.word	0x00753e98
