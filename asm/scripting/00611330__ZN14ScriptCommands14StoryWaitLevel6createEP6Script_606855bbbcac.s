/* _ZN14ScriptCommands14StoryWaitLevel6createEP6Script
 * ScriptCommands::StoryWaitLevel::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4511
 * Address: 0x00611330  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 4511
 * Status: analysis listing
 */

00611330 <_ZN14ScriptCommands14StoryWaitLevel6createEP6Script>:
  611330:	e59f102c 	ldr	r1, [pc, #44]	; 611364 <_ZN14ScriptCommands14StoryWaitLevel6createEP6Script+0x34>
  611334:	e3a02c1b 	mov	r2, #6912	; 0x1b00
  611338:	e92d4070 	push	{r4, r5, r6, lr}
  61133c:	e3a03001 	mov	r3, #1	; 0x1
  611340:	e1a04000 	mov	r4, r0
  611344:	e08f1001 	add	r1, pc, r1
  611348:	e3a00014 	mov	r0, #20	; 0x14
  61134c:	ebf5ebd6 	bl	38c2ac <_Z11CustomAllocjPKcii>
  611350:	e1a01004 	mov	r1, r4
  611354:	e1a05000 	mov	r5, r0
  611358:	eb000017 	bl	6113bc <_ZN14ScriptCommands14StoryWaitLevelC1EP6Script>
  61135c:	e1a00005 	mov	r0, r5
  611360:	e8bd8070 	pop	{r4, r5, r6, pc}
  611364:	007420a0 	.word	0x007420a0
