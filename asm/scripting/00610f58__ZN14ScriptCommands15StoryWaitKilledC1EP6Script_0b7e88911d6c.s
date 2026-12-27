/* _ZN14ScriptCommands15StoryWaitKilledC1EP6Script
 * ScriptCommands::StoryWaitKilled::StoryWaitKilled(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28219
 * Address: 0x00610f58  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 28219
 * Status: analysis listing
 */

00610f58 <_ZN14ScriptCommands15StoryWaitKilledC1EP6Script>:
  610f58:	e92d4070 	push	{r4, r5, r6, lr}
  610f5c:	e59f5038 	ldr	r5, [pc, #56]	; 610f9c <_ZN14ScriptCommands15StoryWaitKilledC1EP6Script+0x44>
  610f60:	e1a04000 	mov	r4, r0
  610f64:	eb0014c6 	bl	616284 <_ZN13ScriptCommandIN4Data15StoryWaitKilledEEC2EP6Script>
  610f68:	e59f3030 	ldr	r3, [pc, #48]	; 610fa0 <_ZN14ScriptCommands15StoryWaitKilledC1EP6Script+0x48>
  610f6c:	e08f5005 	add	r5, pc, r5
  610f70:	e3a02000 	mov	r2, #0	; 0x0
  610f74:	e1a00004 	mov	r0, r4
  610f78:	e5842044 	str	r2, [r4, #68]
  610f7c:	e7953003 	ldr	r3, [r5, r3]
  610f80:	e584203c 	str	r2, [r4, #60]
  610f84:	e2831040 	add	r1, r3, #64	; 0x40
  610f88:	e5842040 	str	r2, [r4, #64]
  610f8c:	e2833008 	add	r3, r3, #8	; 0x8
  610f90:	e5841008 	str	r1, [r4, #8]
  610f94:	e5843000 	str	r3, [r4]
  610f98:	e8bd8070 	pop	{r4, r5, r6, pc}
  610f9c:	00874538 	.word	0x00874538
  610fa0:	00003994 	.word	0x00003994
