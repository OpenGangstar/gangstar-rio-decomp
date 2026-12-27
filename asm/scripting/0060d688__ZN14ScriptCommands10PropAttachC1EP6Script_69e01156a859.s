/* _ZN14ScriptCommands10PropAttachC1EP6Script
 * ScriptCommands::PropAttach::PropAttach(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27598
 * Address: 0x0060d688  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 27598
 * Status: analysis listing
 */

0060d688 <_ZN14ScriptCommands10PropAttachC1EP6Script>:
  60d688:	e59f2044 	ldr	r2, [pc, #68]	; 60d6d4 <_ZN14ScriptCommands10PropAttachC1EP6Script+0x4c>
  60d68c:	e92d0030 	push	{r4, r5}
  60d690:	e59fc040 	ldr	ip, [pc, #64]	; 60d6d8 <_ZN14ScriptCommands10PropAttachC1EP6Script+0x50>
  60d694:	e59f4040 	ldr	r4, [pc, #64]	; 60d6dc <_ZN14ScriptCommands10PropAttachC1EP6Script+0x54>
  60d698:	e08f2002 	add	r2, pc, r2
  60d69c:	e3a05000 	mov	r5, #0	; 0x0
  60d6a0:	e5801004 	str	r1, [r0, #4]
  60d6a4:	e792c00c 	ldr	ip, [r2, ip]
  60d6a8:	e7924004 	ldr	r4, [r2, r4]
  60d6ac:	e5805010 	str	r5, [r0, #16]
  60d6b0:	e28c2040 	add	r2, ip, #64	; 0x40
  60d6b4:	e284400c 	add	r4, r4, #12	; 0xc
  60d6b8:	e28cc008 	add	ip, ip, #8	; 0x8
  60d6bc:	e5804014 	str	r4, [r0, #20]
  60d6c0:	e5802008 	str	r2, [r0, #8]
  60d6c4:	e580c000 	str	ip, [r0]
  60d6c8:	e580500c 	str	r5, [r0, #12]
  60d6cc:	e8bd0030 	pop	{r4, r5}
  60d6d0:	e12fff1e 	bx	lr
  60d6d4:	00877e0c 	.word	0x00877e0c
  60d6d8:	00000748 	.word	0x00000748
  60d6dc:	000041b8 	.word	0x000041b8
