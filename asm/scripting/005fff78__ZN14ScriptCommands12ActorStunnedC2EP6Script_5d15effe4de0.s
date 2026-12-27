/* _ZN14ScriptCommands12ActorStunnedC2EP6Script
 * ScriptCommands::ActorStunned::ActorStunned(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8861
 * Address: 0x005fff78  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 8861
 * Status: analysis listing
 */

005fff78 <_ZN14ScriptCommands12ActorStunnedC2EP6Script>:
  5fff78:	e59f2040 	ldr	r2, [pc, #64]	; 5fffc0 <_ZN14ScriptCommands12ActorStunnedC2EP6Script+0x48>
  5fff7c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  5fff80:	e59fc03c 	ldr	ip, [pc, #60]	; 5fffc4 <_ZN14ScriptCommands12ActorStunnedC2EP6Script+0x4c>
  5fff84:	e59f403c 	ldr	r4, [pc, #60]	; 5fffc8 <_ZN14ScriptCommands12ActorStunnedC2EP6Script+0x50>
  5fff88:	e08f2002 	add	r2, pc, r2
  5fff8c:	e5801004 	str	r1, [r0, #4]
  5fff90:	e792c00c 	ldr	ip, [r2, ip]
  5fff94:	e7924004 	ldr	r4, [r2, r4]
  5fff98:	e3a02000 	mov	r2, #0	; 0x0
  5fff9c:	e580200c 	str	r2, [r0, #12]
  5fffa0:	e28c2040 	add	r2, ip, #64	; 0x40
  5fffa4:	e284400c 	add	r4, r4, #12	; 0xc
  5fffa8:	e28cc008 	add	ip, ip, #8	; 0x8
  5fffac:	e5804010 	str	r4, [r0, #16]
  5fffb0:	e5802008 	str	r2, [r0, #8]
  5fffb4:	e580c000 	str	ip, [r0]
  5fffb8:	e8bd0010 	pop	{r4}
  5fffbc:	e12fff1e 	bx	lr
  5fffc0:	0088551c 	.word	0x0088551c
  5fffc4:	00000cc8 	.word	0x00000cc8
  5fffc8:	000041b8 	.word	0x000041b8
