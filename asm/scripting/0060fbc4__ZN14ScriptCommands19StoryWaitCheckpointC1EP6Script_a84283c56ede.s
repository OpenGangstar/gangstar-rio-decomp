/* _ZN14ScriptCommands19StoryWaitCheckpointC1EP6Script
 * ScriptCommands::StoryWaitCheckpoint::StoryWaitCheckpoint(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13497
 * Address: 0x0060fbc4  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 13497
 * Status: analysis listing
 */

0060fbc4 <_ZN14ScriptCommands19StoryWaitCheckpointC1EP6Script>:
  60fbc4:	e59fc050 	ldr	ip, [pc, #80]	; 60fc1c <_ZN14ScriptCommands19StoryWaitCheckpointC1EP6Script+0x58>
  60fbc8:	e3a02000 	mov	r2, #0	; 0x0
  60fbcc:	e92d0030 	push	{r4, r5}
  60fbd0:	e59f5048 	ldr	r5, [pc, #72]	; 60fc20 <_ZN14ScriptCommands19StoryWaitCheckpointC1EP6Script+0x5c>
  60fbd4:	e59f4048 	ldr	r4, [pc, #72]	; 60fc24 <_ZN14ScriptCommands19StoryWaitCheckpointC1EP6Script+0x60>
  60fbd8:	e08fc00c 	add	ip, pc, ip
  60fbdc:	e5801004 	str	r1, [r0, #4]
  60fbe0:	e79c5005 	ldr	r5, [ip, r5]
  60fbe4:	e79c4004 	ldr	r4, [ip, r4]
  60fbe8:	e285500c 	add	r5, r5, #12	; 0xc
  60fbec:	e5c0201d 	strb	r2, [r0, #29]
  60fbf0:	e2841040 	add	r1, r4, #64	; 0x40
  60fbf4:	e5805010 	str	r5, [r0, #16]
  60fbf8:	e2844008 	add	r4, r4, #8	; 0x8
  60fbfc:	e5801008 	str	r1, [r0, #8]
  60fc00:	e5804000 	str	r4, [r0]
  60fc04:	e580200c 	str	r2, [r0, #12]
  60fc08:	e5802014 	str	r2, [r0, #20]
  60fc0c:	e5802018 	str	r2, [r0, #24]
  60fc10:	e5c0201c 	strb	r2, [r0, #28]
  60fc14:	e8bd0030 	pop	{r4, r5}
  60fc18:	e12fff1e 	bx	lr
  60fc1c:	008758cc 	.word	0x008758cc
  60fc20:	000041b8 	.word	0x000041b8
  60fc24:	000033cc 	.word	0x000033cc
