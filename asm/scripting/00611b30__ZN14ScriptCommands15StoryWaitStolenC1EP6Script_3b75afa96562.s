/* _ZN14ScriptCommands15StoryWaitStolenC1EP6Script
 * ScriptCommands::StoryWaitStolen::StoryWaitStolen(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15905
 * Address: 0x00611b30  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 15905
 * Status: analysis listing
 */

00611b30 <_ZN14ScriptCommands15StoryWaitStolenC1EP6Script>:
  611b30:	e59f2044 	ldr	r2, [pc, #68]	; 611b7c <_ZN14ScriptCommands15StoryWaitStolenC1EP6Script+0x4c>
  611b34:	e92d0030 	push	{r4, r5}
  611b38:	e59fc040 	ldr	ip, [pc, #64]	; 611b80 <_ZN14ScriptCommands15StoryWaitStolenC1EP6Script+0x50>
  611b3c:	e59f4040 	ldr	r4, [pc, #64]	; 611b84 <_ZN14ScriptCommands15StoryWaitStolenC1EP6Script+0x54>
  611b40:	e08f2002 	add	r2, pc, r2
  611b44:	e3a05000 	mov	r5, #0	; 0x0
  611b48:	e5801004 	str	r1, [r0, #4]
  611b4c:	e792c00c 	ldr	ip, [r2, ip]
  611b50:	e7924004 	ldr	r4, [r2, r4]
  611b54:	e5c05010 	strb	r5, [r0, #16]
  611b58:	e28c2040 	add	r2, ip, #64	; 0x40
  611b5c:	e284400c 	add	r4, r4, #12	; 0xc
  611b60:	e28cc008 	add	ip, ip, #8	; 0x8
  611b64:	e5804014 	str	r4, [r0, #20]
  611b68:	e5802008 	str	r2, [r0, #8]
  611b6c:	e580c000 	str	ip, [r0]
  611b70:	e580500c 	str	r5, [r0, #12]
  611b74:	e8bd0030 	pop	{r4, r5}
  611b78:	e12fff1e 	bx	lr
  611b7c:	00873964 	.word	0x00873964
  611b80:	00004380 	.word	0x00004380
  611b84:	000041b8 	.word	0x000041b8
