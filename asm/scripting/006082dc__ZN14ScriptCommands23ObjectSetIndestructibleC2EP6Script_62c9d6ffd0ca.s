/* _ZN14ScriptCommands23ObjectSetIndestructibleC2EP6Script
 * ScriptCommands::ObjectSetIndestructible::ObjectSetIndestructible(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2580
 * Address: 0x006082dc  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 2580
 * Status: analysis listing
 */

006082dc <_ZN14ScriptCommands23ObjectSetIndestructibleC2EP6Script>:
  6082dc:	e59f2044 	ldr	r2, [pc, #68]	; 608328 <_ZN14ScriptCommands23ObjectSetIndestructibleC2EP6Script+0x4c>
  6082e0:	e92d0030 	push	{r4, r5}
  6082e4:	e59fc040 	ldr	ip, [pc, #64]	; 60832c <_ZN14ScriptCommands23ObjectSetIndestructibleC2EP6Script+0x50>
  6082e8:	e59f4040 	ldr	r4, [pc, #64]	; 608330 <_ZN14ScriptCommands23ObjectSetIndestructibleC2EP6Script+0x54>
  6082ec:	e08f2002 	add	r2, pc, r2
  6082f0:	e3a05000 	mov	r5, #0	; 0x0
  6082f4:	e5801004 	str	r1, [r0, #4]
  6082f8:	e792c00c 	ldr	ip, [r2, ip]
  6082fc:	e7924004 	ldr	r4, [r2, r4]
  608300:	e5c05010 	strb	r5, [r0, #16]
  608304:	e28c2040 	add	r2, ip, #64	; 0x40
  608308:	e284400c 	add	r4, r4, #12	; 0xc
  60830c:	e28cc008 	add	ip, ip, #8	; 0x8
  608310:	e5804014 	str	r4, [r0, #20]
  608314:	e5802008 	str	r2, [r0, #8]
  608318:	e580c000 	str	ip, [r0]
  60831c:	e580500c 	str	r5, [r0, #12]
  608320:	e8bd0030 	pop	{r4, r5}
  608324:	e12fff1e 	bx	lr
  608328:	0087d1b8 	.word	0x0087d1b8
  60832c:	00002f30 	.word	0x00002f30
  608330:	000041b8 	.word	0x000041b8
