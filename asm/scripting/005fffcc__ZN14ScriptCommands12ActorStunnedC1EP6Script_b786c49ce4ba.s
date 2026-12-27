/* _ZN14ScriptCommands12ActorStunnedC1EP6Script
 * ScriptCommands::ActorStunned::ActorStunned(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12883
 * Address: 0x005fffcc  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 12883
 * Status: analysis listing
 */

005fffcc <_ZN14ScriptCommands12ActorStunnedC1EP6Script>:
  5fffcc:	e59f2040 	ldr	r2, [pc, #64]	; 600014 <_ZN14ScriptCommands12ActorStunnedC1EP6Script+0x48>
  5fffd0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  5fffd4:	e59fc03c 	ldr	ip, [pc, #60]	; 600018 <_ZN14ScriptCommands12ActorStunnedC1EP6Script+0x4c>
  5fffd8:	e59f403c 	ldr	r4, [pc, #60]	; 60001c <_ZN14ScriptCommands12ActorStunnedC1EP6Script+0x50>
  5fffdc:	e08f2002 	add	r2, pc, r2
  5fffe0:	e5801004 	str	r1, [r0, #4]
  5fffe4:	e792c00c 	ldr	ip, [r2, ip]
  5fffe8:	e7924004 	ldr	r4, [r2, r4]
  5fffec:	e3a02000 	mov	r2, #0	; 0x0
  5ffff0:	e580200c 	str	r2, [r0, #12]
  5ffff4:	e28c2040 	add	r2, ip, #64	; 0x40
  5ffff8:	e284400c 	add	r4, r4, #12	; 0xc
  5ffffc:	e28cc008 	add	ip, ip, #8	; 0x8
  600000:	e5804010 	str	r4, [r0, #16]
  600004:	e5802008 	str	r2, [r0, #8]
  600008:	e580c000 	str	ip, [r0]
  60000c:	e8bd0010 	pop	{r4}
  600010:	e12fff1e 	bx	lr
  600014:	008854c8 	.word	0x008854c8
  600018:	00000cc8 	.word	0x00000cc8
  60001c:	000041b8 	.word	0x000041b8
