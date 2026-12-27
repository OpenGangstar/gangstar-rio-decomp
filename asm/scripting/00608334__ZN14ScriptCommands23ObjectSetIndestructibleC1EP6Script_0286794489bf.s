/* _ZN14ScriptCommands23ObjectSetIndestructibleC1EP6Script
 * ScriptCommands::ObjectSetIndestructible::ObjectSetIndestructible(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33657
 * Address: 0x00608334  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 33657
 * Status: analysis listing
 */

00608334 <_ZN14ScriptCommands23ObjectSetIndestructibleC1EP6Script>:
  608334:	e59f2044 	ldr	r2, [pc, #68]	; 608380 <_ZN14ScriptCommands23ObjectSetIndestructibleC1EP6Script+0x4c>
  608338:	e92d0030 	push	{r4, r5}
  60833c:	e59fc040 	ldr	ip, [pc, #64]	; 608384 <_ZN14ScriptCommands23ObjectSetIndestructibleC1EP6Script+0x50>
  608340:	e59f4040 	ldr	r4, [pc, #64]	; 608388 <_ZN14ScriptCommands23ObjectSetIndestructibleC1EP6Script+0x54>
  608344:	e08f2002 	add	r2, pc, r2
  608348:	e3a05000 	mov	r5, #0	; 0x0
  60834c:	e5801004 	str	r1, [r0, #4]
  608350:	e792c00c 	ldr	ip, [r2, ip]
  608354:	e7924004 	ldr	r4, [r2, r4]
  608358:	e5c05010 	strb	r5, [r0, #16]
  60835c:	e28c2040 	add	r2, ip, #64	; 0x40
  608360:	e284400c 	add	r4, r4, #12	; 0xc
  608364:	e28cc008 	add	ip, ip, #8	; 0x8
  608368:	e5804014 	str	r4, [r0, #20]
  60836c:	e5802008 	str	r2, [r0, #8]
  608370:	e580c000 	str	ip, [r0]
  608374:	e580500c 	str	r5, [r0, #12]
  608378:	e8bd0030 	pop	{r4, r5}
  60837c:	e12fff1e 	bx	lr
  608380:	0087d160 	.word	0x0087d160
  608384:	00002f30 	.word	0x00002f30
  608388:	000041b8 	.word	0x000041b8
