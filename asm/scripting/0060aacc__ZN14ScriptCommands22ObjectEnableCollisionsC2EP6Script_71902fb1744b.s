/* _ZN14ScriptCommands22ObjectEnableCollisionsC2EP6Script
 * ScriptCommands::ObjectEnableCollisions::ObjectEnableCollisions(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5967
 * Address: 0x0060aacc  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 5967
 * Status: analysis listing
 */

0060aacc <_ZN14ScriptCommands22ObjectEnableCollisionsC2EP6Script>:
  60aacc:	e59f2040 	ldr	r2, [pc, #64]	; 60ab14 <_ZN14ScriptCommands22ObjectEnableCollisionsC2EP6Script+0x48>
  60aad0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60aad4:	e59fc03c 	ldr	ip, [pc, #60]	; 60ab18 <_ZN14ScriptCommands22ObjectEnableCollisionsC2EP6Script+0x4c>
  60aad8:	e59f403c 	ldr	r4, [pc, #60]	; 60ab1c <_ZN14ScriptCommands22ObjectEnableCollisionsC2EP6Script+0x50>
  60aadc:	e08f2002 	add	r2, pc, r2
  60aae0:	e5801004 	str	r1, [r0, #4]
  60aae4:	e792c00c 	ldr	ip, [r2, ip]
  60aae8:	e7924004 	ldr	r4, [r2, r4]
  60aaec:	e3a02000 	mov	r2, #0	; 0x0
  60aaf0:	e580200c 	str	r2, [r0, #12]
  60aaf4:	e28c2040 	add	r2, ip, #64	; 0x40
  60aaf8:	e284400c 	add	r4, r4, #12	; 0xc
  60aafc:	e28cc008 	add	ip, ip, #8	; 0x8
  60ab00:	e5804010 	str	r4, [r0, #16]
  60ab04:	e5802008 	str	r2, [r0, #8]
  60ab08:	e580c000 	str	ip, [r0]
  60ab0c:	e8bd0010 	pop	{r4}
  60ab10:	e12fff1e 	bx	lr
  60ab14:	0087a9c8 	.word	0x0087a9c8
  60ab18:	0000172c 	.word	0x0000172c
  60ab1c:	000041b8 	.word	0x000041b8
