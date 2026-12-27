/* _ZN14ScriptCommands11ActorFollow6createEP6Script
 * ScriptCommands::ActorFollow::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9993
 * Address: 0x005fabd0  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 9993
 * Status: analysis listing
 */

005fabd0 <_ZN14ScriptCommands11ActorFollow6createEP6Script>:
  5fabd0:	e59f102c 	ldr	r1, [pc, #44]	; 5fac04 <_ZN14ScriptCommands11ActorFollow6createEP6Script+0x34>
  5fabd4:	e3a02f49 	mov	r2, #292	; 0x124
  5fabd8:	e92d4070 	push	{r4, r5, r6, lr}
  5fabdc:	e3a03001 	mov	r3, #1	; 0x1
  5fabe0:	e1a04000 	mov	r4, r0
  5fabe4:	e08f1001 	add	r1, pc, r1
  5fabe8:	e3a00018 	mov	r0, #24	; 0x18
  5fabec:	ebf645ae 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5fabf0:	e1a01004 	mov	r1, r4
  5fabf4:	e1a05000 	mov	r5, r0
  5fabf8:	eb00001c 	bl	5fac70 <_ZN14ScriptCommands11ActorFollowC1EP6Script>
  5fabfc:	e1a00005 	mov	r0, r5
  5fac00:	e8bd8070 	pop	{r4, r5, r6, pc}
  5fac04:	00758800 	.word	0x00758800
