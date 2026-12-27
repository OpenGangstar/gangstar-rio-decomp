/* _ZN14ScriptCommands23ObjectDisableCollisionsC2EP6Script
 * ScriptCommands::ObjectDisableCollisions::ObjectDisableCollisions(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24130
 * Address: 0x0060abf4  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 24130
 * Status: analysis listing
 */

0060abf4 <_ZN14ScriptCommands23ObjectDisableCollisionsC2EP6Script>:
  60abf4:	e59f2040 	ldr	r2, [pc, #64]	; 60ac3c <_ZN14ScriptCommands23ObjectDisableCollisionsC2EP6Script+0x48>
  60abf8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60abfc:	e59fc03c 	ldr	ip, [pc, #60]	; 60ac40 <_ZN14ScriptCommands23ObjectDisableCollisionsC2EP6Script+0x4c>
  60ac00:	e59f403c 	ldr	r4, [pc, #60]	; 60ac44 <_ZN14ScriptCommands23ObjectDisableCollisionsC2EP6Script+0x50>
  60ac04:	e08f2002 	add	r2, pc, r2
  60ac08:	e5801004 	str	r1, [r0, #4]
  60ac0c:	e792c00c 	ldr	ip, [r2, ip]
  60ac10:	e7924004 	ldr	r4, [r2, r4]
  60ac14:	e3a02000 	mov	r2, #0	; 0x0
  60ac18:	e580200c 	str	r2, [r0, #12]
  60ac1c:	e28c2040 	add	r2, ip, #64	; 0x40
  60ac20:	e284400c 	add	r4, r4, #12	; 0xc
  60ac24:	e28cc008 	add	ip, ip, #8	; 0x8
  60ac28:	e5804010 	str	r4, [r0, #16]
  60ac2c:	e5802008 	str	r2, [r0, #8]
  60ac30:	e580c000 	str	ip, [r0]
  60ac34:	e8bd0010 	pop	{r4}
  60ac38:	e12fff1e 	bx	lr
  60ac3c:	0087a8a0 	.word	0x0087a8a0
  60ac40:	00001ca0 	.word	0x00001ca0
  60ac44:	000041b8 	.word	0x000041b8
