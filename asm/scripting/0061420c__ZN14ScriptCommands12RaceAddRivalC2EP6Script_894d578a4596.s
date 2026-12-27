/* _ZN14ScriptCommands12RaceAddRivalC2EP6Script
 * ScriptCommands::RaceAddRival::RaceAddRival(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10979
 * Address: 0x0061420c  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 10979
 * Status: analysis listing
 */

0061420c <_ZN14ScriptCommands12RaceAddRivalC2EP6Script>:
  61420c:	e59f2048 	ldr	r2, [pc, #72]	; 61425c <_ZN14ScriptCommands12RaceAddRivalC2EP6Script+0x50>
  614210:	e92d0030 	push	{r4, r5}
  614214:	e59fc044 	ldr	ip, [pc, #68]	; 614260 <_ZN14ScriptCommands12RaceAddRivalC2EP6Script+0x54>
  614218:	e59f4044 	ldr	r4, [pc, #68]	; 614264 <_ZN14ScriptCommands12RaceAddRivalC2EP6Script+0x58>
  61421c:	e08f2002 	add	r2, pc, r2
  614220:	e3a05000 	mov	r5, #0	; 0x0
  614224:	e5801004 	str	r1, [r0, #4]
  614228:	e792c00c 	ldr	ip, [r2, ip]
  61422c:	e7924004 	ldr	r4, [r2, r4]
  614230:	e5805018 	str	r5, [r0, #24]
  614234:	e28c2040 	add	r2, ip, #64	; 0x40
  614238:	e284400c 	add	r4, r4, #12	; 0xc
  61423c:	e28cc008 	add	ip, ip, #8	; 0x8
  614240:	e5804014 	str	r4, [r0, #20]
  614244:	e5802008 	str	r2, [r0, #8]
  614248:	e580c000 	str	ip, [r0]
  61424c:	e580500c 	str	r5, [r0, #12]
  614250:	e5804010 	str	r4, [r0, #16]
  614254:	e8bd0030 	pop	{r4, r5}
  614258:	e12fff1e 	bx	lr
  61425c:	00871288 	.word	0x00871288
  614260:	0000087c 	.word	0x0000087c
  614264:	000041b8 	.word	0x000041b8
