/* _ZN14ScriptCommands11ActorWalkToC2EP6Script
 * ScriptCommands::ActorWalkTo::ActorWalkTo(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23164
 * Address: 0x005fe424  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 23164
 * Status: analysis listing
 */

005fe424 <_ZN14ScriptCommands11ActorWalkToC2EP6Script>:
  5fe424:	e59f2044 	ldr	r2, [pc, #68]	; 5fe470 <_ZN14ScriptCommands11ActorWalkToC2EP6Script+0x4c>
  5fe428:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  5fe42c:	e59fc040 	ldr	ip, [pc, #64]	; 5fe474 <_ZN14ScriptCommands11ActorWalkToC2EP6Script+0x50>
  5fe430:	e59f4040 	ldr	r4, [pc, #64]	; 5fe478 <_ZN14ScriptCommands11ActorWalkToC2EP6Script+0x54>
  5fe434:	e08f2002 	add	r2, pc, r2
  5fe438:	e5801004 	str	r1, [r0, #4]
  5fe43c:	e792c00c 	ldr	ip, [r2, ip]
  5fe440:	e7924004 	ldr	r4, [r2, r4]
  5fe444:	e3a02000 	mov	r2, #0	; 0x0
  5fe448:	e580200c 	str	r2, [r0, #12]
  5fe44c:	e28c2040 	add	r2, ip, #64	; 0x40
  5fe450:	e284400c 	add	r4, r4, #12	; 0xc
  5fe454:	e28cc008 	add	ip, ip, #8	; 0x8
  5fe458:	e5804014 	str	r4, [r0, #20]
  5fe45c:	e5802008 	str	r2, [r0, #8]
  5fe460:	e580c000 	str	ip, [r0]
  5fe464:	e5804010 	str	r4, [r0, #16]
  5fe468:	e8bd0010 	pop	{r4}
  5fe46c:	e12fff1e 	bx	lr
  5fe470:	00887070 	.word	0x00887070
  5fe474:	000048dc 	.word	0x000048dc
  5fe478:	000041b8 	.word	0x000041b8
