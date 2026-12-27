/* _ZN14ScriptCommands17ActorUpdateHurdle6createEP6Script
 * ScriptCommands::ActorUpdateHurdle::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33841
 * Address: 0x005fb568  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 33841
 * Status: analysis listing
 */

005fb568 <_ZN14ScriptCommands17ActorUpdateHurdle6createEP6Script>:
  5fb568:	e59f102c 	ldr	r1, [pc, #44]	; 5fb59c <_ZN14ScriptCommands17ActorUpdateHurdle6createEP6Script+0x34>
  5fb56c:	e3a02f7d 	mov	r2, #500	; 0x1f4
  5fb570:	e92d4070 	push	{r4, r5, r6, lr}
  5fb574:	e3a03001 	mov	r3, #1	; 0x1
  5fb578:	e1a04000 	mov	r4, r0
  5fb57c:	e08f1001 	add	r1, pc, r1
  5fb580:	e3a00014 	mov	r0, #20	; 0x14
  5fb584:	ebf64348 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5fb588:	e1a01004 	mov	r1, r4
  5fb58c:	e1a05000 	mov	r5, r0
  5fb590:	eb00001b 	bl	5fb604 <_ZN14ScriptCommands17ActorUpdateHurdleC1EP6Script>
  5fb594:	e1a00005 	mov	r0, r5
  5fb598:	e8bd8070 	pop	{r4, r5, r6, pc}
  5fb59c:	00757e68 	.word	0x00757e68
