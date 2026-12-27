/* _ZN14ScriptCommands18ActorStopForObjectC2EP6Script
 * ScriptCommands::ActorStopForObject::ActorStopForObject(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18674
 * Address: 0x005fdd28  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 18674
 * Status: analysis listing
 */

005fdd28 <_ZN14ScriptCommands18ActorStopForObjectC2EP6Script>:
  5fdd28:	e59f2040 	ldr	r2, [pc, #64]	; 5fdd70 <_ZN14ScriptCommands18ActorStopForObjectC2EP6Script+0x48>
  5fdd2c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  5fdd30:	e59fc03c 	ldr	ip, [pc, #60]	; 5fdd74 <_ZN14ScriptCommands18ActorStopForObjectC2EP6Script+0x4c>
  5fdd34:	e59f403c 	ldr	r4, [pc, #60]	; 5fdd78 <_ZN14ScriptCommands18ActorStopForObjectC2EP6Script+0x50>
  5fdd38:	e08f2002 	add	r2, pc, r2
  5fdd3c:	e5801004 	str	r1, [r0, #4]
  5fdd40:	e792c00c 	ldr	ip, [r2, ip]
  5fdd44:	e7924004 	ldr	r4, [r2, r4]
  5fdd48:	e3a02000 	mov	r2, #0	; 0x0
  5fdd4c:	e580200c 	str	r2, [r0, #12]
  5fdd50:	e28c2040 	add	r2, ip, #64	; 0x40
  5fdd54:	e284400c 	add	r4, r4, #12	; 0xc
  5fdd58:	e28cc008 	add	ip, ip, #8	; 0x8
  5fdd5c:	e5804010 	str	r4, [r0, #16]
  5fdd60:	e5802008 	str	r2, [r0, #8]
  5fdd64:	e580c000 	str	ip, [r0]
  5fdd68:	e8bd0010 	pop	{r4}
  5fdd6c:	e12fff1e 	bx	lr
  5fdd70:	0088776c 	.word	0x0088776c
  5fdd74:	00003f78 	.word	0x00003f78
  5fdd78:	000041b8 	.word	0x000041b8
