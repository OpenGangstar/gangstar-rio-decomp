/* _ZN14ScriptCommands15StoryWaitStolenC2EP6Script
 * ScriptCommands::StoryWaitStolen::StoryWaitStolen(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16531
 * Address: 0x00611ad8  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 16531
 * Status: analysis listing
 */

00611ad8 <_ZN14ScriptCommands15StoryWaitStolenC2EP6Script>:
  611ad8:	e59f2044 	ldr	r2, [pc, #68]	; 611b24 <_ZN14ScriptCommands15StoryWaitStolenC2EP6Script+0x4c>
  611adc:	e92d0030 	push	{r4, r5}
  611ae0:	e59fc040 	ldr	ip, [pc, #64]	; 611b28 <_ZN14ScriptCommands15StoryWaitStolenC2EP6Script+0x50>
  611ae4:	e59f4040 	ldr	r4, [pc, #64]	; 611b2c <_ZN14ScriptCommands15StoryWaitStolenC2EP6Script+0x54>
  611ae8:	e08f2002 	add	r2, pc, r2
  611aec:	e3a05000 	mov	r5, #0	; 0x0
  611af0:	e5801004 	str	r1, [r0, #4]
  611af4:	e792c00c 	ldr	ip, [r2, ip]
  611af8:	e7924004 	ldr	r4, [r2, r4]
  611afc:	e5c05010 	strb	r5, [r0, #16]
  611b00:	e28c2040 	add	r2, ip, #64	; 0x40
  611b04:	e284400c 	add	r4, r4, #12	; 0xc
  611b08:	e28cc008 	add	ip, ip, #8	; 0x8
  611b0c:	e5804014 	str	r4, [r0, #20]
  611b10:	e5802008 	str	r2, [r0, #8]
  611b14:	e580c000 	str	ip, [r0]
  611b18:	e580500c 	str	r5, [r0, #12]
  611b1c:	e8bd0030 	pop	{r4, r5}
  611b20:	e12fff1e 	bx	lr
  611b24:	008739bc 	.word	0x008739bc
  611b28:	00004380 	.word	0x00004380
  611b2c:	000041b8 	.word	0x000041b8
