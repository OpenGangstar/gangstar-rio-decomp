/* _ZN14ScriptCommands11ActorWalkToC1EP6Script
 * ScriptCommands::ActorWalkTo::ActorWalkTo(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3104
 * Address: 0x005fe47c  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 3104
 * Status: analysis listing
 */

005fe47c <_ZN14ScriptCommands11ActorWalkToC1EP6Script>:
  5fe47c:	e59f2044 	ldr	r2, [pc, #68]	; 5fe4c8 <_ZN14ScriptCommands11ActorWalkToC1EP6Script+0x4c>
  5fe480:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  5fe484:	e59fc040 	ldr	ip, [pc, #64]	; 5fe4cc <_ZN14ScriptCommands11ActorWalkToC1EP6Script+0x50>
  5fe488:	e59f4040 	ldr	r4, [pc, #64]	; 5fe4d0 <_ZN14ScriptCommands11ActorWalkToC1EP6Script+0x54>
  5fe48c:	e08f2002 	add	r2, pc, r2
  5fe490:	e5801004 	str	r1, [r0, #4]
  5fe494:	e792c00c 	ldr	ip, [r2, ip]
  5fe498:	e7924004 	ldr	r4, [r2, r4]
  5fe49c:	e3a02000 	mov	r2, #0	; 0x0
  5fe4a0:	e580200c 	str	r2, [r0, #12]
  5fe4a4:	e28c2040 	add	r2, ip, #64	; 0x40
  5fe4a8:	e284400c 	add	r4, r4, #12	; 0xc
  5fe4ac:	e28cc008 	add	ip, ip, #8	; 0x8
  5fe4b0:	e5804014 	str	r4, [r0, #20]
  5fe4b4:	e5802008 	str	r2, [r0, #8]
  5fe4b8:	e580c000 	str	ip, [r0]
  5fe4bc:	e5804010 	str	r4, [r0, #16]
  5fe4c0:	e8bd0010 	pop	{r4}
  5fe4c4:	e12fff1e 	bx	lr
  5fe4c8:	00887018 	.word	0x00887018
  5fe4cc:	000048dc 	.word	0x000048dc
  5fe4d0:	000041b8 	.word	0x000041b8
