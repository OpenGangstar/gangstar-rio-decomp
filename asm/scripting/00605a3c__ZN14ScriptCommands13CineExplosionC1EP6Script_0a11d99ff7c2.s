/* _ZN14ScriptCommands13CineExplosionC1EP6Script
 * ScriptCommands::CineExplosion::CineExplosion(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33237
 * Address: 0x00605a3c  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 33237
 * Status: analysis listing
 */

00605a3c <_ZN14ScriptCommands13CineExplosionC1EP6Script>:
  605a3c:	e59f2040 	ldr	r2, [pc, #64]	; 605a84 <_ZN14ScriptCommands13CineExplosionC1EP6Script+0x48>
  605a40:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  605a44:	e59fc03c 	ldr	ip, [pc, #60]	; 605a88 <_ZN14ScriptCommands13CineExplosionC1EP6Script+0x4c>
  605a48:	e59f403c 	ldr	r4, [pc, #60]	; 605a8c <_ZN14ScriptCommands13CineExplosionC1EP6Script+0x50>
  605a4c:	e08f2002 	add	r2, pc, r2
  605a50:	e5801004 	str	r1, [r0, #4]
  605a54:	e792c00c 	ldr	ip, [r2, ip]
  605a58:	e7924004 	ldr	r4, [r2, r4]
  605a5c:	e3a02000 	mov	r2, #0	; 0x0
  605a60:	e580200c 	str	r2, [r0, #12]
  605a64:	e28c2040 	add	r2, ip, #64	; 0x40
  605a68:	e284400c 	add	r4, r4, #12	; 0xc
  605a6c:	e28cc008 	add	ip, ip, #8	; 0x8
  605a70:	e5804010 	str	r4, [r0, #16]
  605a74:	e5802008 	str	r2, [r0, #8]
  605a78:	e580c000 	str	ip, [r0]
  605a7c:	e8bd0010 	pop	{r4}
  605a80:	e12fff1e 	bx	lr
  605a84:	0087fa58 	.word	0x0087fa58
  605a88:	00002878 	.word	0x00002878
  605a8c:	000041b8 	.word	0x000041b8
