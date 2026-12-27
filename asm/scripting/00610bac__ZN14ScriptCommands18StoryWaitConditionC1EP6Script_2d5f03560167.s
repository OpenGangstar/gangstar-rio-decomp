/* _ZN14ScriptCommands18StoryWaitConditionC1EP6Script
 * ScriptCommands::StoryWaitCondition::StoryWaitCondition(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3946
 * Address: 0x00610bac  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 3946
 * Status: analysis listing
 */

00610bac <_ZN14ScriptCommands18StoryWaitConditionC1EP6Script>:
  610bac:	e92d4070 	push	{r4, r5, r6, lr}
  610bb0:	e59f4028 	ldr	r4, [pc, #40]	; 610be0 <_ZN14ScriptCommands18StoryWaitConditionC1EP6Script+0x34>
  610bb4:	e1a05000 	mov	r5, r0
  610bb8:	eb001592 	bl	616208 <_ZN13ScriptCommandIN4Data18StoryWaitConditionEEC2EP6Script>
  610bbc:	e59f3020 	ldr	r3, [pc, #32]	; 610be4 <_ZN14ScriptCommands18StoryWaitConditionC1EP6Script+0x38>
  610bc0:	e08f4004 	add	r4, pc, r4
  610bc4:	e1a00005 	mov	r0, r5
  610bc8:	e7943003 	ldr	r3, [r4, r3]
  610bcc:	e2832040 	add	r2, r3, #64	; 0x40
  610bd0:	e2833008 	add	r3, r3, #8	; 0x8
  610bd4:	e5852008 	str	r2, [r5, #8]
  610bd8:	e5853000 	str	r3, [r5]
  610bdc:	e8bd8070 	pop	{r4, r5, r6, pc}
  610be0:	008748e4 	.word	0x008748e4
  610be4:	00003100 	.word	0x00003100
