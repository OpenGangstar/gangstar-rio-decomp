/* _ZN14ScriptCommands17StoryWaitDetected6createEP6Script
 * ScriptCommands::StoryWaitDetected::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12231
 * Address: 0x0061069c  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 12231
 * Status: analysis listing
 */

0061069c <_ZN14ScriptCommands17StoryWaitDetected6createEP6Script>:
  61069c:	e59f1048 	ldr	r1, [pc, #72]	; 6106ec <_ZN14ScriptCommands17StoryWaitDetected6createEP6Script+0x50>
  6106a0:	e30129c2 	movw	r2, #6594	; 0x19c2
  6106a4:	e92d4070 	push	{r4, r5, r6, lr}
  6106a8:	e08f1001 	add	r1, pc, r1
  6106ac:	e1a05000 	mov	r5, r0
  6106b0:	e3a03001 	mov	r3, #1	; 0x1
  6106b4:	e3a00010 	mov	r0, #16	; 0x10
  6106b8:	e59f4030 	ldr	r4, [pc, #48]	; 6106f0 <_ZN14ScriptCommands17StoryWaitDetected6createEP6Script+0x54>
  6106bc:	ebf5eefa 	bl	38c2ac <_Z11CustomAllocjPKcii>
  6106c0:	e59f202c 	ldr	r2, [pc, #44]	; 6106f4 <_ZN14ScriptCommands17StoryWaitDetected6createEP6Script+0x58>
  6106c4:	e08f4004 	add	r4, pc, r4
  6106c8:	e3a01000 	mov	r1, #0	; 0x0
  6106cc:	e7942002 	ldr	r2, [r4, r2]
  6106d0:	e580100c 	str	r1, [r0, #12]
  6106d4:	e2821044 	add	r1, r2, #68	; 0x44
  6106d8:	e5805004 	str	r5, [r0, #4]
  6106dc:	e2822008 	add	r2, r2, #8	; 0x8
  6106e0:	e5801008 	str	r1, [r0, #8]
  6106e4:	e5802000 	str	r2, [r0]
  6106e8:	e8bd8070 	pop	{r4, r5, r6, pc}
  6106ec:	00742d3c 	.word	0x00742d3c
  6106f0:	00874de0 	.word	0x00874de0
  6106f4:	0000482c 	.word	0x0000482c
