/* _ZN14ScriptCommands12RaceAddRivalC1EP6Script
 * ScriptCommands::RaceAddRival::RaceAddRival(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9584
 * Address: 0x00614268  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 9584
 * Status: analysis listing
 */

00614268 <_ZN14ScriptCommands12RaceAddRivalC1EP6Script>:
  614268:	e59f2048 	ldr	r2, [pc, #72]	; 6142b8 <_ZN14ScriptCommands12RaceAddRivalC1EP6Script+0x50>
  61426c:	e92d0030 	push	{r4, r5}
  614270:	e59fc044 	ldr	ip, [pc, #68]	; 6142bc <_ZN14ScriptCommands12RaceAddRivalC1EP6Script+0x54>
  614274:	e59f4044 	ldr	r4, [pc, #68]	; 6142c0 <_ZN14ScriptCommands12RaceAddRivalC1EP6Script+0x58>
  614278:	e08f2002 	add	r2, pc, r2
  61427c:	e3a05000 	mov	r5, #0	; 0x0
  614280:	e5801004 	str	r1, [r0, #4]
  614284:	e792c00c 	ldr	ip, [r2, ip]
  614288:	e7924004 	ldr	r4, [r2, r4]
  61428c:	e5805018 	str	r5, [r0, #24]
  614290:	e28c2040 	add	r2, ip, #64	; 0x40
  614294:	e284400c 	add	r4, r4, #12	; 0xc
  614298:	e28cc008 	add	ip, ip, #8	; 0x8
  61429c:	e5804014 	str	r4, [r0, #20]
  6142a0:	e5802008 	str	r2, [r0, #8]
  6142a4:	e580c000 	str	ip, [r0]
  6142a8:	e580500c 	str	r5, [r0, #12]
  6142ac:	e5804010 	str	r4, [r0, #16]
  6142b0:	e8bd0030 	pop	{r4, r5}
  6142b4:	e12fff1e 	bx	lr
  6142b8:	0087122c 	.word	0x0087122c
  6142bc:	0000087c 	.word	0x0000087c
  6142c0:	000041b8 	.word	0x000041b8
