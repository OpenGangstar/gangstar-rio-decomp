/* _ZN14ScriptCommands12ObjectMoveTo6createEP6Script
 * ScriptCommands::ObjectMoveTo::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9063
 * Address: 0x00609088  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 9063
 * Status: analysis listing
 */

00609088 <_ZN14ScriptCommands12ObjectMoveTo6createEP6Script>:
  609088:	e59f102c 	ldr	r1, [pc, #44]	; 6090bc <_ZN14ScriptCommands12ObjectMoveTo6createEP6Script+0x34>
  60908c:	e3012182 	movw	r2, #4482	; 0x1182
  609090:	e92d4070 	push	{r4, r5, r6, lr}
  609094:	e3a03001 	mov	r3, #1	; 0x1
  609098:	e1a04000 	mov	r4, r0
  60909c:	e08f1001 	add	r1, pc, r1
  6090a0:	e3a00018 	mov	r0, #24	; 0x18
  6090a4:	ebf60c80 	bl	38c2ac <_Z11CustomAllocjPKcii>
  6090a8:	e1a01004 	mov	r1, r4
  6090ac:	e1a05000 	mov	r5, r0
  6090b0:	eb00001c 	bl	609128 <_ZN14ScriptCommands12ObjectMoveToC1EP6Script>
  6090b4:	e1a00005 	mov	r0, r5
  6090b8:	e8bd8070 	pop	{r4, r5, r6, pc}
  6090bc:	0074a348 	.word	0x0074a348
