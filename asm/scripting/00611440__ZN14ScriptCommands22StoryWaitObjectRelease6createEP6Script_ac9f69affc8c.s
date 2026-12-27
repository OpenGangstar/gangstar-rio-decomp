/* _ZN14ScriptCommands22StoryWaitObjectRelease6createEP6Script
 * ScriptCommands::StoryWaitObjectRelease::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10600
 * Address: 0x00611440  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 10600
 * Status: analysis listing
 */

00611440 <_ZN14ScriptCommands22StoryWaitObjectRelease6createEP6Script>:
  611440:	e59f102c 	ldr	r1, [pc, #44]	; 611474 <_ZN14ScriptCommands22StoryWaitObjectRelease6createEP6Script+0x34>
  611444:	e3012b16 	movw	r2, #6934	; 0x1b16
  611448:	e92d4070 	push	{r4, r5, r6, lr}
  61144c:	e3a03001 	mov	r3, #1	; 0x1
  611450:	e1a04000 	mov	r4, r0
  611454:	e08f1001 	add	r1, pc, r1
  611458:	e3a00014 	mov	r0, #20	; 0x14
  61145c:	ebf5eb92 	bl	38c2ac <_Z11CustomAllocjPKcii>
  611460:	e1a01004 	mov	r1, r4
  611464:	e1a05000 	mov	r5, r0
  611468:	eb00001b 	bl	6114dc <_ZN14ScriptCommands22StoryWaitObjectReleaseC1EP6Script>
  61146c:	e1a00005 	mov	r0, r5
  611470:	e8bd8070 	pop	{r4, r5, r6, pc}
  611474:	00741f90 	.word	0x00741f90
