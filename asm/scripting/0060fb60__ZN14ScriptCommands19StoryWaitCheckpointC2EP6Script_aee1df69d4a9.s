/* _ZN14ScriptCommands19StoryWaitCheckpointC2EP6Script
 * ScriptCommands::StoryWaitCheckpoint::StoryWaitCheckpoint(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11354
 * Address: 0x0060fb60  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 11354
 * Status: analysis listing
 */

0060fb60 <_ZN14ScriptCommands19StoryWaitCheckpointC2EP6Script>:
  60fb60:	e59fc050 	ldr	ip, [pc, #80]	; 60fbb8 <_ZN14ScriptCommands19StoryWaitCheckpointC2EP6Script+0x58>
  60fb64:	e3a02000 	mov	r2, #0	; 0x0
  60fb68:	e92d0030 	push	{r4, r5}
  60fb6c:	e59f5048 	ldr	r5, [pc, #72]	; 60fbbc <_ZN14ScriptCommands19StoryWaitCheckpointC2EP6Script+0x5c>
  60fb70:	e59f4048 	ldr	r4, [pc, #72]	; 60fbc0 <_ZN14ScriptCommands19StoryWaitCheckpointC2EP6Script+0x60>
  60fb74:	e08fc00c 	add	ip, pc, ip
  60fb78:	e5801004 	str	r1, [r0, #4]
  60fb7c:	e79c5005 	ldr	r5, [ip, r5]
  60fb80:	e79c4004 	ldr	r4, [ip, r4]
  60fb84:	e285500c 	add	r5, r5, #12	; 0xc
  60fb88:	e5c0201d 	strb	r2, [r0, #29]
  60fb8c:	e2841040 	add	r1, r4, #64	; 0x40
  60fb90:	e5805010 	str	r5, [r0, #16]
  60fb94:	e2844008 	add	r4, r4, #8	; 0x8
  60fb98:	e5801008 	str	r1, [r0, #8]
  60fb9c:	e5804000 	str	r4, [r0]
  60fba0:	e580200c 	str	r2, [r0, #12]
  60fba4:	e5802014 	str	r2, [r0, #20]
  60fba8:	e5802018 	str	r2, [r0, #24]
  60fbac:	e5c0201c 	strb	r2, [r0, #28]
  60fbb0:	e8bd0030 	pop	{r4, r5}
  60fbb4:	e12fff1e 	bx	lr
  60fbb8:	00875930 	.word	0x00875930
  60fbbc:	000041b8 	.word	0x000041b8
  60fbc0:	000033cc 	.word	0x000033cc
