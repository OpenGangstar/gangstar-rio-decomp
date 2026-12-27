/* _ZN14ScriptCommands15StoryWaitBeatenC1EP6Script
 * ScriptCommands::StoryWaitBeaten::StoryWaitBeaten(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35916
 * Address: 0x0060f79c  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 35916
 * Status: analysis listing
 */

0060f79c <_ZN14ScriptCommands15StoryWaitBeatenC1EP6Script>:
  60f79c:	e59f205c 	ldr	r2, [pc, #92]	; 60f800 <_ZN14ScriptCommands15StoryWaitBeatenC1EP6Script+0x64>
  60f7a0:	e3a0c000 	mov	ip, #0	; 0x0
  60f7a4:	e92d0030 	push	{r4, r5}
  60f7a8:	e59f5054 	ldr	r5, [pc, #84]	; 60f804 <_ZN14ScriptCommands15StoryWaitBeatenC1EP6Script+0x68>
  60f7ac:	e59f4054 	ldr	r4, [pc, #84]	; 60f808 <_ZN14ScriptCommands15StoryWaitBeatenC1EP6Script+0x6c>
  60f7b0:	e08f2002 	add	r2, pc, r2
  60f7b4:	e580c02c 	str	ip, [r0, #44]
  60f7b8:	e7925005 	ldr	r5, [r2, r5]
  60f7bc:	e7924004 	ldr	r4, [r2, r4]
  60f7c0:	e285500c 	add	r5, r5, #12	; 0xc
  60f7c4:	e5801004 	str	r1, [r0, #4]
  60f7c8:	e2842040 	add	r2, r4, #64	; 0x40
  60f7cc:	e5805020 	str	r5, [r0, #32]
  60f7d0:	e2844008 	add	r4, r4, #8	; 0x8
  60f7d4:	e5802008 	str	r2, [r0, #8]
  60f7d8:	e5804000 	str	r4, [r0]
  60f7dc:	e580c00c 	str	ip, [r0, #12]
  60f7e0:	e5805010 	str	r5, [r0, #16]
  60f7e4:	e5805014 	str	r5, [r0, #20]
  60f7e8:	e5805018 	str	r5, [r0, #24]
  60f7ec:	e580501c 	str	r5, [r0, #28]
  60f7f0:	e580c024 	str	ip, [r0, #36]
  60f7f4:	e580c028 	str	ip, [r0, #40]
  60f7f8:	e8bd0030 	pop	{r4, r5}
  60f7fc:	e12fff1e 	bx	lr
  60f800:	00875cf4 	.word	0x00875cf4
  60f804:	000041b8 	.word	0x000041b8
  60f808:	00000d6c 	.word	0x00000d6c
