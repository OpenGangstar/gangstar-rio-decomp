/* _ZN14ScriptCommands13CineExplosionC2EP6Script
 * ScriptCommands::CineExplosion::CineExplosion(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21428
 * Address: 0x006059e8  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 21428
 * Status: analysis listing
 */

006059e8 <_ZN14ScriptCommands13CineExplosionC2EP6Script>:
  6059e8:	e59f2040 	ldr	r2, [pc, #64]	; 605a30 <_ZN14ScriptCommands13CineExplosionC2EP6Script+0x48>
  6059ec:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  6059f0:	e59fc03c 	ldr	ip, [pc, #60]	; 605a34 <_ZN14ScriptCommands13CineExplosionC2EP6Script+0x4c>
  6059f4:	e59f403c 	ldr	r4, [pc, #60]	; 605a38 <_ZN14ScriptCommands13CineExplosionC2EP6Script+0x50>
  6059f8:	e08f2002 	add	r2, pc, r2
  6059fc:	e5801004 	str	r1, [r0, #4]
  605a00:	e792c00c 	ldr	ip, [r2, ip]
  605a04:	e7924004 	ldr	r4, [r2, r4]
  605a08:	e3a02000 	mov	r2, #0	; 0x0
  605a0c:	e580200c 	str	r2, [r0, #12]
  605a10:	e28c2040 	add	r2, ip, #64	; 0x40
  605a14:	e284400c 	add	r4, r4, #12	; 0xc
  605a18:	e28cc008 	add	ip, ip, #8	; 0x8
  605a1c:	e5804010 	str	r4, [r0, #16]
  605a20:	e5802008 	str	r2, [r0, #8]
  605a24:	e580c000 	str	ip, [r0]
  605a28:	e8bd0010 	pop	{r4}
  605a2c:	e12fff1e 	bx	lr
  605a30:	0087faac 	.word	0x0087faac
  605a34:	00002878 	.word	0x00002878
  605a38:	000041b8 	.word	0x000041b8
