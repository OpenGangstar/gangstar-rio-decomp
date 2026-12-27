/* _ZN14ScriptCommands16ActorStartHurdle6createEP6Script
 * ScriptCommands::ActorStartHurdle::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29512
 * Address: 0x005fb424  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 29512
 * Status: analysis listing
 */

005fb424 <_ZN14ScriptCommands16ActorStartHurdle6createEP6Script>:
  5fb424:	e59f102c 	ldr	r1, [pc, #44]	; 5fb458 <_ZN14ScriptCommands16ActorStartHurdle6createEP6Script+0x34>
  5fb428:	e3a02f79 	mov	r2, #484	; 0x1e4
  5fb42c:	e92d4070 	push	{r4, r5, r6, lr}
  5fb430:	e3a03001 	mov	r3, #1	; 0x1
  5fb434:	e1a04000 	mov	r4, r0
  5fb438:	e08f1001 	add	r1, pc, r1
  5fb43c:	e3a00014 	mov	r0, #20	; 0x14
  5fb440:	ebf64399 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5fb444:	e1a01004 	mov	r1, r4
  5fb448:	e1a05000 	mov	r5, r0
  5fb44c:	eb00001b 	bl	5fb4c0 <_ZN14ScriptCommands16ActorStartHurdleC1EP6Script>
  5fb450:	e1a00005 	mov	r0, r5
  5fb454:	e8bd8070 	pop	{r4, r5, r6, pc}
  5fb458:	00757fac 	.word	0x00757fac
