/* _ZN14ScriptCommands17ActorAllowCatchup6createEP6Script
 * ScriptCommands::ActorAllowCatchup::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19116
 * Address: 0x005fd5ec  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 19116
 * Status: analysis listing
 */

005fd5ec <_ZN14ScriptCommands17ActorAllowCatchup6createEP6Script>:
  5fd5ec:	e59f102c 	ldr	r1, [pc, #44]	; 5fd620 <_ZN14ScriptCommands17ActorAllowCatchup6createEP6Script+0x34>
  5fd5f0:	e300246d 	movw	r2, #1133	; 0x46d
  5fd5f4:	e92d4070 	push	{r4, r5, r6, lr}
  5fd5f8:	e3a03001 	mov	r3, #1	; 0x1
  5fd5fc:	e1a04000 	mov	r4, r0
  5fd600:	e08f1001 	add	r1, pc, r1
  5fd604:	e3a00014 	mov	r0, #20	; 0x14
  5fd608:	ebf63b27 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5fd60c:	e1a01004 	mov	r1, r4
  5fd610:	e1a05000 	mov	r5, r0
  5fd614:	eb00001b 	bl	5fd688 <_ZN14ScriptCommands17ActorAllowCatchupC1EP6Script>
  5fd618:	e1a00005 	mov	r0, r5
  5fd61c:	e8bd8070 	pop	{r4, r5, r6, pc}
  5fd620:	00755de4 	.word	0x00755de4
