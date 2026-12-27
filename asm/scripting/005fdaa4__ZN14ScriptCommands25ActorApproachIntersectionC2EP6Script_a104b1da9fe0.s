/* _ZN14ScriptCommands25ActorApproachIntersectionC2EP6Script
 * ScriptCommands::ActorApproachIntersection::ActorApproachIntersection(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34535
 * Address: 0x005fdaa4  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 34535
 * Status: analysis listing
 */

005fdaa4 <_ZN14ScriptCommands25ActorApproachIntersectionC2EP6Script>:
  5fdaa4:	e59f2044 	ldr	r2, [pc, #68]	; 5fdaf0 <_ZN14ScriptCommands25ActorApproachIntersectionC2EP6Script+0x4c>
  5fdaa8:	e92d0030 	push	{r4, r5}
  5fdaac:	e59fc040 	ldr	ip, [pc, #64]	; 5fdaf4 <_ZN14ScriptCommands25ActorApproachIntersectionC2EP6Script+0x50>
  5fdab0:	e59f4040 	ldr	r4, [pc, #64]	; 5fdaf8 <_ZN14ScriptCommands25ActorApproachIntersectionC2EP6Script+0x54>
  5fdab4:	e08f2002 	add	r2, pc, r2
  5fdab8:	e3a05000 	mov	r5, #0	; 0x0
  5fdabc:	e5801004 	str	r1, [r0, #4]
  5fdac0:	e792c00c 	ldr	ip, [r2, ip]
  5fdac4:	e7924004 	ldr	r4, [r2, r4]
  5fdac8:	e5c05010 	strb	r5, [r0, #16]
  5fdacc:	e28c2040 	add	r2, ip, #64	; 0x40
  5fdad0:	e284400c 	add	r4, r4, #12	; 0xc
  5fdad4:	e28cc008 	add	ip, ip, #8	; 0x8
  5fdad8:	e5804014 	str	r4, [r0, #20]
  5fdadc:	e5802008 	str	r2, [r0, #8]
  5fdae0:	e580c000 	str	ip, [r0]
  5fdae4:	e580500c 	str	r5, [r0, #12]
  5fdae8:	e8bd0030 	pop	{r4, r5}
  5fdaec:	e12fff1e 	bx	lr
  5fdaf0:	008879f0 	.word	0x008879f0
  5fdaf4:	00000e00 	.word	0x00000e00
  5fdaf8:	000041b8 	.word	0x000041b8
