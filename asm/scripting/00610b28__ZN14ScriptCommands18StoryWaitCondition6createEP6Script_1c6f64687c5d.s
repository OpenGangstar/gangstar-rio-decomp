/* _ZN14ScriptCommands18StoryWaitCondition6createEP6Script
 * ScriptCommands::StoryWaitCondition::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16557
 * Address: 0x00610b28  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 16557
 * Status: analysis listing
 */

00610b28 <_ZN14ScriptCommands18StoryWaitCondition6createEP6Script>:
  610b28:	e59f102c 	ldr	r1, [pc, #44]	; 610b5c <_ZN14ScriptCommands18StoryWaitCondition6createEP6Script+0x34>
  610b2c:	e3012a31 	movw	r2, #6705	; 0x1a31
  610b30:	e92d4070 	push	{r4, r5, r6, lr}
  610b34:	e3a03001 	mov	r3, #1	; 0x1
  610b38:	e1a04000 	mov	r4, r0
  610b3c:	e08f1001 	add	r1, pc, r1
  610b40:	e3a00068 	mov	r0, #104	; 0x68
  610b44:	ebf5edd8 	bl	38c2ac <_Z11CustomAllocjPKcii>
  610b48:	e1a01004 	mov	r1, r4
  610b4c:	e1a05000 	mov	r5, r0
  610b50:	eb000015 	bl	610bac <_ZN14ScriptCommands18StoryWaitConditionC1EP6Script>
  610b54:	e1a00005 	mov	r0, r5
  610b58:	e8bd8070 	pop	{r4, r5, r6, pc}
  610b5c:	007428a8 	.word	0x007428a8
