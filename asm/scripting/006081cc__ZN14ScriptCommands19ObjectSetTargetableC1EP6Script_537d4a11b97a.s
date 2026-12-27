/* _ZN14ScriptCommands19ObjectSetTargetableC1EP6Script
 * ScriptCommands::ObjectSetTargetable::ObjectSetTargetable(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23402
 * Address: 0x006081cc  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 23402
 * Status: analysis listing
 */

006081cc <_ZN14ScriptCommands19ObjectSetTargetableC1EP6Script>:
  6081cc:	e59f2044 	ldr	r2, [pc, #68]	; 608218 <_ZN14ScriptCommands19ObjectSetTargetableC1EP6Script+0x4c>
  6081d0:	e92d0030 	push	{r4, r5}
  6081d4:	e59fc040 	ldr	ip, [pc, #64]	; 60821c <_ZN14ScriptCommands19ObjectSetTargetableC1EP6Script+0x50>
  6081d8:	e59f4040 	ldr	r4, [pc, #64]	; 608220 <_ZN14ScriptCommands19ObjectSetTargetableC1EP6Script+0x54>
  6081dc:	e08f2002 	add	r2, pc, r2
  6081e0:	e3a05000 	mov	r5, #0	; 0x0
  6081e4:	e5801004 	str	r1, [r0, #4]
  6081e8:	e792c00c 	ldr	ip, [r2, ip]
  6081ec:	e7924004 	ldr	r4, [r2, r4]
  6081f0:	e5c05014 	strb	r5, [r0, #20]
  6081f4:	e28c2040 	add	r2, ip, #64	; 0x40
  6081f8:	e284400c 	add	r4, r4, #12	; 0xc
  6081fc:	e28cc008 	add	ip, ip, #8	; 0x8
  608200:	e5804010 	str	r4, [r0, #16]
  608204:	e5802008 	str	r2, [r0, #8]
  608208:	e580c000 	str	ip, [r0]
  60820c:	e580500c 	str	r5, [r0, #12]
  608210:	e8bd0030 	pop	{r4, r5}
  608214:	e12fff1e 	bx	lr
  608218:	0087d2c8 	.word	0x0087d2c8
  60821c:	00000da4 	.word	0x00000da4
  608220:	000041b8 	.word	0x000041b8
