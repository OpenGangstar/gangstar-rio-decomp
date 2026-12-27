/* _ZN14ScriptCommands14StoryWaitPhotoC1EP6Script
 * ScriptCommands::StoryWaitPhoto::StoryWaitPhoto(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8772
 * Address: 0x00611780  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 8772
 * Status: analysis listing
 */

00611780 <_ZN14ScriptCommands14StoryWaitPhotoC1EP6Script>:
  611780:	e59f2040 	ldr	r2, [pc, #64]	; 6117c8 <_ZN14ScriptCommands14StoryWaitPhotoC1EP6Script+0x48>
  611784:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  611788:	e59fc03c 	ldr	ip, [pc, #60]	; 6117cc <_ZN14ScriptCommands14StoryWaitPhotoC1EP6Script+0x4c>
  61178c:	e59f403c 	ldr	r4, [pc, #60]	; 6117d0 <_ZN14ScriptCommands14StoryWaitPhotoC1EP6Script+0x50>
  611790:	e08f2002 	add	r2, pc, r2
  611794:	e5801004 	str	r1, [r0, #4]
  611798:	e792c00c 	ldr	ip, [r2, ip]
  61179c:	e7924004 	ldr	r4, [r2, r4]
  6117a0:	e3a02000 	mov	r2, #0	; 0x0
  6117a4:	e580200c 	str	r2, [r0, #12]
  6117a8:	e28c2040 	add	r2, ip, #64	; 0x40
  6117ac:	e284400c 	add	r4, r4, #12	; 0xc
  6117b0:	e28cc008 	add	ip, ip, #8	; 0x8
  6117b4:	e5804010 	str	r4, [r0, #16]
  6117b8:	e5802008 	str	r2, [r0, #8]
  6117bc:	e580c000 	str	ip, [r0]
  6117c0:	e8bd0010 	pop	{r4}
  6117c4:	e12fff1e 	bx	lr
  6117c8:	00873d14 	.word	0x00873d14
  6117cc:	00002078 	.word	0x00002078
  6117d0:	000041b8 	.word	0x000041b8
