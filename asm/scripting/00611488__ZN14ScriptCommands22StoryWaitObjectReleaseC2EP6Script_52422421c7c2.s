/* _ZN14ScriptCommands22StoryWaitObjectReleaseC2EP6Script
 * ScriptCommands::StoryWaitObjectRelease::StoryWaitObjectRelease(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22865
 * Address: 0x00611488  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 22865
 * Status: analysis listing
 */

00611488 <_ZN14ScriptCommands22StoryWaitObjectReleaseC2EP6Script>:
  611488:	e59f2040 	ldr	r2, [pc, #64]	; 6114d0 <_ZN14ScriptCommands22StoryWaitObjectReleaseC2EP6Script+0x48>
  61148c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  611490:	e59fc03c 	ldr	ip, [pc, #60]	; 6114d4 <_ZN14ScriptCommands22StoryWaitObjectReleaseC2EP6Script+0x4c>
  611494:	e59f403c 	ldr	r4, [pc, #60]	; 6114d8 <_ZN14ScriptCommands22StoryWaitObjectReleaseC2EP6Script+0x50>
  611498:	e08f2002 	add	r2, pc, r2
  61149c:	e5801004 	str	r1, [r0, #4]
  6114a0:	e792c00c 	ldr	ip, [r2, ip]
  6114a4:	e7924004 	ldr	r4, [r2, r4]
  6114a8:	e3a02000 	mov	r2, #0	; 0x0
  6114ac:	e580200c 	str	r2, [r0, #12]
  6114b0:	e28c2040 	add	r2, ip, #64	; 0x40
  6114b4:	e284400c 	add	r4, r4, #12	; 0xc
  6114b8:	e28cc008 	add	ip, ip, #8	; 0x8
  6114bc:	e5804010 	str	r4, [r0, #16]
  6114c0:	e5802008 	str	r2, [r0, #8]
  6114c4:	e580c000 	str	ip, [r0]
  6114c8:	e8bd0010 	pop	{r4}
  6114cc:	e12fff1e 	bx	lr
  6114d0:	0087400c 	.word	0x0087400c
  6114d4:	000016d8 	.word	0x000016d8
  6114d8:	000041b8 	.word	0x000041b8
