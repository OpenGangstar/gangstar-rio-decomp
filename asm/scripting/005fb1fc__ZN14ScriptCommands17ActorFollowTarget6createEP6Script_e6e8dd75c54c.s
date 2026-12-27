/* _ZN14ScriptCommands17ActorFollowTarget6createEP6Script
 * ScriptCommands::ActorFollowTarget::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25420
 * Address: 0x005fb1fc  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 25420
 * Status: analysis listing
 */

005fb1fc <_ZN14ScriptCommands17ActorFollowTarget6createEP6Script>:
  5fb1fc:	e59f102c 	ldr	r1, [pc, #44]	; 5fb230 <_ZN14ScriptCommands17ActorFollowTarget6createEP6Script+0x34>
  5fb200:	e30021a3 	movw	r2, #419	; 0x1a3
  5fb204:	e92d4070 	push	{r4, r5, r6, lr}
  5fb208:	e3a03001 	mov	r3, #1	; 0x1
  5fb20c:	e1a04000 	mov	r4, r0
  5fb210:	e08f1001 	add	r1, pc, r1
  5fb214:	e3a00014 	mov	r0, #20	; 0x14
  5fb218:	ebf64423 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5fb21c:	e1a01004 	mov	r1, r4
  5fb220:	e1a05000 	mov	r5, r0
  5fb224:	eb00001b 	bl	5fb298 <_ZN14ScriptCommands17ActorFollowTargetC1EP6Script>
  5fb228:	e1a00005 	mov	r0, r5
  5fb22c:	e8bd8070 	pop	{r4, r5, r6, pc}
  5fb230:	007581d4 	.word	0x007581d4
