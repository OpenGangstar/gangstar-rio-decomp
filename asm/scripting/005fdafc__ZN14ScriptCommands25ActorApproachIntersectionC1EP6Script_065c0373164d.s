/* _ZN14ScriptCommands25ActorApproachIntersectionC1EP6Script
 * ScriptCommands::ActorApproachIntersection::ActorApproachIntersection(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23809
 * Address: 0x005fdafc  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 23809
 * Status: analysis listing
 */

005fdafc <_ZN14ScriptCommands25ActorApproachIntersectionC1EP6Script>:
  5fdafc:	e59f2044 	ldr	r2, [pc, #68]	; 5fdb48 <_ZN14ScriptCommands25ActorApproachIntersectionC1EP6Script+0x4c>
  5fdb00:	e92d0030 	push	{r4, r5}
  5fdb04:	e59fc040 	ldr	ip, [pc, #64]	; 5fdb4c <_ZN14ScriptCommands25ActorApproachIntersectionC1EP6Script+0x50>
  5fdb08:	e59f4040 	ldr	r4, [pc, #64]	; 5fdb50 <_ZN14ScriptCommands25ActorApproachIntersectionC1EP6Script+0x54>
  5fdb0c:	e08f2002 	add	r2, pc, r2
  5fdb10:	e3a05000 	mov	r5, #0	; 0x0
  5fdb14:	e5801004 	str	r1, [r0, #4]
  5fdb18:	e792c00c 	ldr	ip, [r2, ip]
  5fdb1c:	e7924004 	ldr	r4, [r2, r4]
  5fdb20:	e5c05010 	strb	r5, [r0, #16]
  5fdb24:	e28c2040 	add	r2, ip, #64	; 0x40
  5fdb28:	e284400c 	add	r4, r4, #12	; 0xc
  5fdb2c:	e28cc008 	add	ip, ip, #8	; 0x8
  5fdb30:	e5804014 	str	r4, [r0, #20]
  5fdb34:	e5802008 	str	r2, [r0, #8]
  5fdb38:	e580c000 	str	ip, [r0]
  5fdb3c:	e580500c 	str	r5, [r0, #12]
  5fdb40:	e8bd0030 	pop	{r4, r5}
  5fdb44:	e12fff1e 	bx	lr
  5fdb48:	00887998 	.word	0x00887998
  5fdb4c:	00000e00 	.word	0x00000e00
  5fdb50:	000041b8 	.word	0x000041b8
