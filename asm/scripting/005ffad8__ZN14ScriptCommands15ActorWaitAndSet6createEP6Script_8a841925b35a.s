/* _ZN14ScriptCommands15ActorWaitAndSet6createEP6Script
 * ScriptCommands::ActorWaitAndSet::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14969
 * Address: 0x005ffad8  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 14969
 * Status: analysis listing
 */

005ffad8 <_ZN14ScriptCommands15ActorWaitAndSet6createEP6Script>:
  5ffad8:	e59f102c 	ldr	r1, [pc, #44]	; 5ffb0c <_ZN14ScriptCommands15ActorWaitAndSet6createEP6Script+0x34>
  5ffadc:	e30026b4 	movw	r2, #1716	; 0x6b4
  5ffae0:	e92d4070 	push	{r4, r5, r6, lr}
  5ffae4:	e3a03001 	mov	r3, #1	; 0x1
  5ffae8:	e1a04000 	mov	r4, r0
  5ffaec:	e08f1001 	add	r1, pc, r1
  5ffaf0:	e3a00024 	mov	r0, #36	; 0x24
  5ffaf4:	ebf631ec 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5ffaf8:	e1a01004 	mov	r1, r4
  5ffafc:	e1a05000 	mov	r5, r0
  5ffb00:	eb000021 	bl	5ffb8c <_ZN14ScriptCommands15ActorWaitAndSetC1EP6Script>
  5ffb04:	e1a00005 	mov	r0, r5
  5ffb08:	e8bd8070 	pop	{r4, r5, r6, pc}
  5ffb0c:	007538f8 	.word	0x007538f8
