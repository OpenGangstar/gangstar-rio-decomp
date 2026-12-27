/* _ZN14ScriptCommands15StoryWaitKilledC2EP6Script
 * ScriptCommands::StoryWaitKilled::StoryWaitKilled(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6793
 * Address: 0x00610f0c  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 6793
 * Status: analysis listing
 */

00610f0c <_ZN14ScriptCommands15StoryWaitKilledC2EP6Script>:
  610f0c:	e92d4070 	push	{r4, r5, r6, lr}
  610f10:	e59f5038 	ldr	r5, [pc, #56]	; 610f50 <_ZN14ScriptCommands15StoryWaitKilledC2EP6Script+0x44>
  610f14:	e1a04000 	mov	r4, r0
  610f18:	eb0014d9 	bl	616284 <_ZN13ScriptCommandIN4Data15StoryWaitKilledEEC2EP6Script>
  610f1c:	e59f3030 	ldr	r3, [pc, #48]	; 610f54 <_ZN14ScriptCommands15StoryWaitKilledC2EP6Script+0x48>
  610f20:	e08f5005 	add	r5, pc, r5
  610f24:	e3a02000 	mov	r2, #0	; 0x0
  610f28:	e1a00004 	mov	r0, r4
  610f2c:	e5842044 	str	r2, [r4, #68]
  610f30:	e7953003 	ldr	r3, [r5, r3]
  610f34:	e584203c 	str	r2, [r4, #60]
  610f38:	e2831040 	add	r1, r3, #64	; 0x40
  610f3c:	e5842040 	str	r2, [r4, #64]
  610f40:	e2833008 	add	r3, r3, #8	; 0x8
  610f44:	e5841008 	str	r1, [r4, #8]
  610f48:	e5843000 	str	r3, [r4]
  610f4c:	e8bd8070 	pop	{r4, r5, r6, pc}
  610f50:	00874584 	.word	0x00874584
  610f54:	00003994 	.word	0x00003994
