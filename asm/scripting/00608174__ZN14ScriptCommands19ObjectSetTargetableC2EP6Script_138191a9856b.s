/* _ZN14ScriptCommands19ObjectSetTargetableC2EP6Script
 * ScriptCommands::ObjectSetTargetable::ObjectSetTargetable(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34262
 * Address: 0x00608174  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 34262
 * Status: analysis listing
 */

00608174 <_ZN14ScriptCommands19ObjectSetTargetableC2EP6Script>:
  608174:	e59f2044 	ldr	r2, [pc, #68]	; 6081c0 <_ZN14ScriptCommands19ObjectSetTargetableC2EP6Script+0x4c>
  608178:	e92d0030 	push	{r4, r5}
  60817c:	e59fc040 	ldr	ip, [pc, #64]	; 6081c4 <_ZN14ScriptCommands19ObjectSetTargetableC2EP6Script+0x50>
  608180:	e59f4040 	ldr	r4, [pc, #64]	; 6081c8 <_ZN14ScriptCommands19ObjectSetTargetableC2EP6Script+0x54>
  608184:	e08f2002 	add	r2, pc, r2
  608188:	e3a05000 	mov	r5, #0	; 0x0
  60818c:	e5801004 	str	r1, [r0, #4]
  608190:	e792c00c 	ldr	ip, [r2, ip]
  608194:	e7924004 	ldr	r4, [r2, r4]
  608198:	e5c05014 	strb	r5, [r0, #20]
  60819c:	e28c2040 	add	r2, ip, #64	; 0x40
  6081a0:	e284400c 	add	r4, r4, #12	; 0xc
  6081a4:	e28cc008 	add	ip, ip, #8	; 0x8
  6081a8:	e5804010 	str	r4, [r0, #16]
  6081ac:	e5802008 	str	r2, [r0, #8]
  6081b0:	e580c000 	str	ip, [r0]
  6081b4:	e580500c 	str	r5, [r0, #12]
  6081b8:	e8bd0030 	pop	{r4, r5}
  6081bc:	e12fff1e 	bx	lr
  6081c0:	0087d320 	.word	0x0087d320
  6081c4:	00000da4 	.word	0x00000da4
  6081c8:	000041b8 	.word	0x000041b8
