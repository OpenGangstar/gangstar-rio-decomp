/* _ZN14ScriptCommands9ActorWalk6createEP6Script
 * ScriptCommands::ActorWalk::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22474
 * Address: 0x00601178  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 22474
 * Status: analysis listing
 */

00601178 <_ZN14ScriptCommands9ActorWalk6createEP6Script>:
  601178:	e59f102c 	ldr	r1, [pc, #44]	; 6011ac <_ZN14ScriptCommands9ActorWalk6createEP6Script+0x34>
  60117c:	e3002811 	movw	r2, #2065	; 0x811
  601180:	e92d4070 	push	{r4, r5, r6, lr}
  601184:	e3a03001 	mov	r3, #1	; 0x1
  601188:	e1a04000 	mov	r4, r0
  60118c:	e08f1001 	add	r1, pc, r1
  601190:	e3a00014 	mov	r0, #20	; 0x14
  601194:	ebf62c44 	bl	38c2ac <_Z11CustomAllocjPKcii>
  601198:	e1a01004 	mov	r1, r4
  60119c:	e1a05000 	mov	r5, r0
  6011a0:	eb00001b 	bl	601214 <_ZN14ScriptCommands9ActorWalkC1EP6Script>
  6011a4:	e1a00005 	mov	r0, r5
  6011a8:	e8bd8070 	pop	{r4, r5, r6, pc}
  6011ac:	00752258 	.word	0x00752258
