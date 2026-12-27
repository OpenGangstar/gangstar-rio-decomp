/* _ZN14ScriptCommands15ActorFollowPath6createEP6Script
 * ScriptCommands::ActorFollowPath::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23908
 * Address: 0x005fadf0  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 23908
 * Status: analysis listing
 */

005fadf0 <_ZN14ScriptCommands15ActorFollowPath6createEP6Script>:
  5fadf0:	e59f102c 	ldr	r1, [pc, #44]	; 5fae24 <_ZN14ScriptCommands15ActorFollowPath6createEP6Script+0x34>
  5fadf4:	e3002152 	movw	r2, #338	; 0x152
  5fadf8:	e92d4070 	push	{r4, r5, r6, lr}
  5fadfc:	e3a03001 	mov	r3, #1	; 0x1
  5fae00:	e1a04000 	mov	r4, r0
  5fae04:	e08f1001 	add	r1, pc, r1
  5fae08:	e3a00014 	mov	r0, #20	; 0x14
  5fae0c:	ebf64526 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5fae10:	e1a01004 	mov	r1, r4
  5fae14:	e1a05000 	mov	r5, r0
  5fae18:	eb00001b 	bl	5fae8c <_ZN14ScriptCommands15ActorFollowPathC1EP6Script>
  5fae1c:	e1a00005 	mov	r0, r5
  5fae20:	e8bd8070 	pop	{r4, r5, r6, pc}
  5fae24:	007585e0 	.word	0x007585e0
