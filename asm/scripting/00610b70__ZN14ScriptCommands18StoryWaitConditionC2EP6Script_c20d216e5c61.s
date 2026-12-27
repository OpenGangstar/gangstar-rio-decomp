/* _ZN14ScriptCommands18StoryWaitConditionC2EP6Script
 * ScriptCommands::StoryWaitCondition::StoryWaitCondition(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25343
 * Address: 0x00610b70  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 25343
 * Status: analysis listing
 */

00610b70 <_ZN14ScriptCommands18StoryWaitConditionC2EP6Script>:
  610b70:	e92d4070 	push	{r4, r5, r6, lr}
  610b74:	e59f4028 	ldr	r4, [pc, #40]	; 610ba4 <_ZN14ScriptCommands18StoryWaitConditionC2EP6Script+0x34>
  610b78:	e1a05000 	mov	r5, r0
  610b7c:	eb0015a1 	bl	616208 <_ZN13ScriptCommandIN4Data18StoryWaitConditionEEC2EP6Script>
  610b80:	e59f3020 	ldr	r3, [pc, #32]	; 610ba8 <_ZN14ScriptCommands18StoryWaitConditionC2EP6Script+0x38>
  610b84:	e08f4004 	add	r4, pc, r4
  610b88:	e1a00005 	mov	r0, r5
  610b8c:	e7943003 	ldr	r3, [r4, r3]
  610b90:	e2832040 	add	r2, r3, #64	; 0x40
  610b94:	e2833008 	add	r3, r3, #8	; 0x8
  610b98:	e5852008 	str	r2, [r5, #8]
  610b9c:	e5853000 	str	r3, [r5]
  610ba0:	e8bd8070 	pop	{r4, r5, r6, pc}
  610ba4:	00874920 	.word	0x00874920
  610ba8:	00003100 	.word	0x00003100
