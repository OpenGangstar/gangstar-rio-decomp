/* _ZN14ScriptCommands9CineStart5setupEv
 * ScriptCommands::CineStart::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17629
 * Address: 0x0060496c  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 17629
 * Status: analysis listing
 */

0060496c <_ZN14ScriptCommands9CineStart5setupEv>:
  60496c:	e59f3034 	ldr	r3, [pc, #52]	; 6049a8 <_ZN14ScriptCommands9CineStart5setupEv+0x3c>
  604970:	e3a01078 	mov	r1, #120	; 0x78
  604974:	e92d4010 	push	{r4, lr}
  604978:	e79f3003 	ldr	r3, [pc, r3]
  60497c:	e5d0c010 	ldrb	ip, [r0, #16]
  604980:	e3a02001 	mov	r2, #1	; 0x1
  604984:	e59f0020 	ldr	r0, [pc, #32]	; 6049ac <_ZN14ScriptCommands9CineStart5setupEv+0x40>
  604988:	e5933000 	ldr	r3, [r3]
  60498c:	e79f0000 	ldr	r0, [pc, r0]
  604990:	e5c0c000 	strb	ip, [r0]
  604994:	e1a00003 	mov	r0, r3
  604998:	e5933000 	ldr	r3, [r3]
  60499c:	e1a0e00f 	mov	lr, pc
  6049a0:	e593f028 	ldr	pc, [r3, #40]
  6049a4:	e8bd8010 	pop	{r4, pc}
  6049a8:	00884274 	.word	0x00884274
  6049ac:	00882178 	.word	0x00882178
