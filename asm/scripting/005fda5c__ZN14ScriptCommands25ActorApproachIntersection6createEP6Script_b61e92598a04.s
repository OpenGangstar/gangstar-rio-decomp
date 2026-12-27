/* _ZN14ScriptCommands25ActorApproachIntersection6createEP6Script
 * ScriptCommands::ActorApproachIntersection::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21129
 * Address: 0x005fda5c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 21129
 * Status: analysis listing
 */

005fda5c <_ZN14ScriptCommands25ActorApproachIntersection6createEP6Script>:
  5fda5c:	e59f102c 	ldr	r1, [pc, #44]	; 5fda90 <_ZN14ScriptCommands25ActorApproachIntersection6createEP6Script+0x34>
  5fda60:	e3002499 	movw	r2, #1177	; 0x499
  5fda64:	e92d4070 	push	{r4, r5, r6, lr}
  5fda68:	e3a03001 	mov	r3, #1	; 0x1
  5fda6c:	e1a04000 	mov	r4, r0
  5fda70:	e08f1001 	add	r1, pc, r1
  5fda74:	e3a00018 	mov	r0, #24	; 0x18
  5fda78:	ebf63a0b 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5fda7c:	e1a01004 	mov	r1, r4
  5fda80:	e1a05000 	mov	r5, r0
  5fda84:	eb00001c 	bl	5fdafc <_ZN14ScriptCommands25ActorApproachIntersectionC1EP6Script>
  5fda88:	e1a00005 	mov	r0, r5
  5fda8c:	e8bd8070 	pop	{r4, r5, r6, pc}
  5fda90:	00755974 	.word	0x00755974
