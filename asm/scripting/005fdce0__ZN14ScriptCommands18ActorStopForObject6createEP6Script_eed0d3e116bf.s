/* _ZN14ScriptCommands18ActorStopForObject6createEP6Script
 * ScriptCommands::ActorStopForObject::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29644
 * Address: 0x005fdce0  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 29644
 * Status: analysis listing
 */

005fdce0 <_ZN14ScriptCommands18ActorStopForObject6createEP6Script>:
  5fdce0:	e59f102c 	ldr	r1, [pc, #44]	; 5fdd14 <_ZN14ScriptCommands18ActorStopForObject6createEP6Script+0x34>
  5fdce4:	e30024b8 	movw	r2, #1208	; 0x4b8
  5fdce8:	e92d4070 	push	{r4, r5, r6, lr}
  5fdcec:	e3a03001 	mov	r3, #1	; 0x1
  5fdcf0:	e1a04000 	mov	r4, r0
  5fdcf4:	e08f1001 	add	r1, pc, r1
  5fdcf8:	e3a00014 	mov	r0, #20	; 0x14
  5fdcfc:	ebf6396a 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5fdd00:	e1a01004 	mov	r1, r4
  5fdd04:	e1a05000 	mov	r5, r0
  5fdd08:	eb00001b 	bl	5fdd7c <_ZN14ScriptCommands18ActorStopForObjectC1EP6Script>
  5fdd0c:	e1a00005 	mov	r0, r5
  5fdd10:	e8bd8070 	pop	{r4, r5, r6, pc}
  5fdd14:	007556f0 	.word	0x007556f0
