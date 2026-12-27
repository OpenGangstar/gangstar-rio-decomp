/* _ZN14ScriptCommands14StoryWaitPhotoC2EP6Script
 * ScriptCommands::StoryWaitPhoto::StoryWaitPhoto(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21150
 * Address: 0x0061172c  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 21150
 * Status: analysis listing
 */

0061172c <_ZN14ScriptCommands14StoryWaitPhotoC2EP6Script>:
  61172c:	e59f2040 	ldr	r2, [pc, #64]	; 611774 <_ZN14ScriptCommands14StoryWaitPhotoC2EP6Script+0x48>
  611730:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  611734:	e59fc03c 	ldr	ip, [pc, #60]	; 611778 <_ZN14ScriptCommands14StoryWaitPhotoC2EP6Script+0x4c>
  611738:	e59f403c 	ldr	r4, [pc, #60]	; 61177c <_ZN14ScriptCommands14StoryWaitPhotoC2EP6Script+0x50>
  61173c:	e08f2002 	add	r2, pc, r2
  611740:	e5801004 	str	r1, [r0, #4]
  611744:	e792c00c 	ldr	ip, [r2, ip]
  611748:	e7924004 	ldr	r4, [r2, r4]
  61174c:	e3a02000 	mov	r2, #0	; 0x0
  611750:	e580200c 	str	r2, [r0, #12]
  611754:	e28c2040 	add	r2, ip, #64	; 0x40
  611758:	e284400c 	add	r4, r4, #12	; 0xc
  61175c:	e28cc008 	add	ip, ip, #8	; 0x8
  611760:	e5804010 	str	r4, [r0, #16]
  611764:	e5802008 	str	r2, [r0, #8]
  611768:	e580c000 	str	ip, [r0]
  61176c:	e8bd0010 	pop	{r4}
  611770:	e12fff1e 	bx	lr
  611774:	00873d68 	.word	0x00873d68
  611778:	00002078 	.word	0x00002078
  61177c:	000041b8 	.word	0x000041b8
