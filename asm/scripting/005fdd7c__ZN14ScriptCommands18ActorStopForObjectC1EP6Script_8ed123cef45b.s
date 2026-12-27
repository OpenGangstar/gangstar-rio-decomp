/* _ZN14ScriptCommands18ActorStopForObjectC1EP6Script
 * ScriptCommands::ActorStopForObject::ActorStopForObject(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21356
 * Address: 0x005fdd7c  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 21356
 * Status: analysis listing
 */

005fdd7c <_ZN14ScriptCommands18ActorStopForObjectC1EP6Script>:
  5fdd7c:	e59f2040 	ldr	r2, [pc, #64]	; 5fddc4 <_ZN14ScriptCommands18ActorStopForObjectC1EP6Script+0x48>
  5fdd80:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  5fdd84:	e59fc03c 	ldr	ip, [pc, #60]	; 5fddc8 <_ZN14ScriptCommands18ActorStopForObjectC1EP6Script+0x4c>
  5fdd88:	e59f403c 	ldr	r4, [pc, #60]	; 5fddcc <_ZN14ScriptCommands18ActorStopForObjectC1EP6Script+0x50>
  5fdd8c:	e08f2002 	add	r2, pc, r2
  5fdd90:	e5801004 	str	r1, [r0, #4]
  5fdd94:	e792c00c 	ldr	ip, [r2, ip]
  5fdd98:	e7924004 	ldr	r4, [r2, r4]
  5fdd9c:	e3a02000 	mov	r2, #0	; 0x0
  5fdda0:	e580200c 	str	r2, [r0, #12]
  5fdda4:	e28c2040 	add	r2, ip, #64	; 0x40
  5fdda8:	e284400c 	add	r4, r4, #12	; 0xc
  5fddac:	e28cc008 	add	ip, ip, #8	; 0x8
  5fddb0:	e5804010 	str	r4, [r0, #16]
  5fddb4:	e5802008 	str	r2, [r0, #8]
  5fddb8:	e580c000 	str	ip, [r0]
  5fddbc:	e8bd0010 	pop	{r4}
  5fddc0:	e12fff1e 	bx	lr
  5fddc4:	00887718 	.word	0x00887718
  5fddc8:	00003f78 	.word	0x00003f78
  5fddcc:	000041b8 	.word	0x000041b8
