/* _ZN14ScriptCommands22StoryWaitObjectReleaseC1EP6Script
 * ScriptCommands::StoryWaitObjectRelease::StoryWaitObjectRelease(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35520
 * Address: 0x006114dc  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 35520
 * Status: analysis listing
 */

006114dc <_ZN14ScriptCommands22StoryWaitObjectReleaseC1EP6Script>:
  6114dc:	e59f2040 	ldr	r2, [pc, #64]	; 611524 <_ZN14ScriptCommands22StoryWaitObjectReleaseC1EP6Script+0x48>
  6114e0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  6114e4:	e59fc03c 	ldr	ip, [pc, #60]	; 611528 <_ZN14ScriptCommands22StoryWaitObjectReleaseC1EP6Script+0x4c>
  6114e8:	e59f403c 	ldr	r4, [pc, #60]	; 61152c <_ZN14ScriptCommands22StoryWaitObjectReleaseC1EP6Script+0x50>
  6114ec:	e08f2002 	add	r2, pc, r2
  6114f0:	e5801004 	str	r1, [r0, #4]
  6114f4:	e792c00c 	ldr	ip, [r2, ip]
  6114f8:	e7924004 	ldr	r4, [r2, r4]
  6114fc:	e3a02000 	mov	r2, #0	; 0x0
  611500:	e580200c 	str	r2, [r0, #12]
  611504:	e28c2040 	add	r2, ip, #64	; 0x40
  611508:	e284400c 	add	r4, r4, #12	; 0xc
  61150c:	e28cc008 	add	ip, ip, #8	; 0x8
  611510:	e5804010 	str	r4, [r0, #16]
  611514:	e5802008 	str	r2, [r0, #8]
  611518:	e580c000 	str	ip, [r0]
  61151c:	e8bd0010 	pop	{r4}
  611520:	e12fff1e 	bx	lr
  611524:	00873fb8 	.word	0x00873fb8
  611528:	000016d8 	.word	0x000016d8
  61152c:	000041b8 	.word	0x000041b8
