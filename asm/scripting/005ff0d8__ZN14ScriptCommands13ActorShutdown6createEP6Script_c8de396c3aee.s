/* _ZN14ScriptCommands13ActorShutdown6createEP6Script
 * ScriptCommands::ActorShutdown::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22788
 * Address: 0x005ff0d8  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 22788
 * Status: analysis listing
 */

005ff0d8 <_ZN14ScriptCommands13ActorShutdown6createEP6Script>:
  5ff0d8:	e59f102c 	ldr	r1, [pc, #44]	; 5ff10c <_ZN14ScriptCommands13ActorShutdown6createEP6Script+0x34>
  5ff0dc:	e3002627 	movw	r2, #1575	; 0x627
  5ff0e0:	e92d4070 	push	{r4, r5, r6, lr}
  5ff0e4:	e3a03001 	mov	r3, #1	; 0x1
  5ff0e8:	e1a04000 	mov	r4, r0
  5ff0ec:	e08f1001 	add	r1, pc, r1
  5ff0f0:	e3a00014 	mov	r0, #20	; 0x14
  5ff0f4:	ebf6346c 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5ff0f8:	e1a01004 	mov	r1, r4
  5ff0fc:	e1a05000 	mov	r5, r0
  5ff100:	eb00001b 	bl	5ff174 <_ZN14ScriptCommands13ActorShutdownC1EP6Script>
  5ff104:	e1a00005 	mov	r0, r5
  5ff108:	e8bd8070 	pop	{r4, r5, r6, pc}
  5ff10c:	007542f8 	.word	0x007542f8
