/* _ZN14ScriptCommands10PropAttachC2EP6Script
 * ScriptCommands::PropAttach::PropAttach(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14122
 * Address: 0x0060d630  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 14122
 * Status: analysis listing
 */

0060d630 <_ZN14ScriptCommands10PropAttachC2EP6Script>:
  60d630:	e59f2044 	ldr	r2, [pc, #68]	; 60d67c <_ZN14ScriptCommands10PropAttachC2EP6Script+0x4c>
  60d634:	e92d0030 	push	{r4, r5}
  60d638:	e59fc040 	ldr	ip, [pc, #64]	; 60d680 <_ZN14ScriptCommands10PropAttachC2EP6Script+0x50>
  60d63c:	e59f4040 	ldr	r4, [pc, #64]	; 60d684 <_ZN14ScriptCommands10PropAttachC2EP6Script+0x54>
  60d640:	e08f2002 	add	r2, pc, r2
  60d644:	e3a05000 	mov	r5, #0	; 0x0
  60d648:	e5801004 	str	r1, [r0, #4]
  60d64c:	e792c00c 	ldr	ip, [r2, ip]
  60d650:	e7924004 	ldr	r4, [r2, r4]
  60d654:	e5805010 	str	r5, [r0, #16]
  60d658:	e28c2040 	add	r2, ip, #64	; 0x40
  60d65c:	e284400c 	add	r4, r4, #12	; 0xc
  60d660:	e28cc008 	add	ip, ip, #8	; 0x8
  60d664:	e5804014 	str	r4, [r0, #20]
  60d668:	e5802008 	str	r2, [r0, #8]
  60d66c:	e580c000 	str	ip, [r0]
  60d670:	e580500c 	str	r5, [r0, #12]
  60d674:	e8bd0030 	pop	{r4, r5}
  60d678:	e12fff1e 	bx	lr
  60d67c:	00877e64 	.word	0x00877e64
  60d680:	00000748 	.word	0x00000748
  60d684:	000041b8 	.word	0x000041b8
