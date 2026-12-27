/* _ZN14ScriptCommands15StoryWaitBeatenC2EP6Script
 * ScriptCommands::StoryWaitBeaten::StoryWaitBeaten(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10402
 * Address: 0x0060f72c  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 10402
 * Status: analysis listing
 */

0060f72c <_ZN14ScriptCommands15StoryWaitBeatenC2EP6Script>:
  60f72c:	e59f205c 	ldr	r2, [pc, #92]	; 60f790 <_ZN14ScriptCommands15StoryWaitBeatenC2EP6Script+0x64>
  60f730:	e3a0c000 	mov	ip, #0	; 0x0
  60f734:	e92d0030 	push	{r4, r5}
  60f738:	e59f5054 	ldr	r5, [pc, #84]	; 60f794 <_ZN14ScriptCommands15StoryWaitBeatenC2EP6Script+0x68>
  60f73c:	e59f4054 	ldr	r4, [pc, #84]	; 60f798 <_ZN14ScriptCommands15StoryWaitBeatenC2EP6Script+0x6c>
  60f740:	e08f2002 	add	r2, pc, r2
  60f744:	e580c02c 	str	ip, [r0, #44]
  60f748:	e7925005 	ldr	r5, [r2, r5]
  60f74c:	e7924004 	ldr	r4, [r2, r4]
  60f750:	e285500c 	add	r5, r5, #12	; 0xc
  60f754:	e5801004 	str	r1, [r0, #4]
  60f758:	e2842040 	add	r2, r4, #64	; 0x40
  60f75c:	e5805020 	str	r5, [r0, #32]
  60f760:	e2844008 	add	r4, r4, #8	; 0x8
  60f764:	e5802008 	str	r2, [r0, #8]
  60f768:	e5804000 	str	r4, [r0]
  60f76c:	e580c00c 	str	ip, [r0, #12]
  60f770:	e5805010 	str	r5, [r0, #16]
  60f774:	e5805014 	str	r5, [r0, #20]
  60f778:	e5805018 	str	r5, [r0, #24]
  60f77c:	e580501c 	str	r5, [r0, #28]
  60f780:	e580c024 	str	ip, [r0, #36]
  60f784:	e580c028 	str	ip, [r0, #40]
  60f788:	e8bd0030 	pop	{r4, r5}
  60f78c:	e12fff1e 	bx	lr
  60f790:	00875d64 	.word	0x00875d64
  60f794:	000041b8 	.word	0x000041b8
  60f798:	00000d6c 	.word	0x00000d6c
