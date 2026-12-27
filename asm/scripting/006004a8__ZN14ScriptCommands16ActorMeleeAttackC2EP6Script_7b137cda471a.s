/* _ZN14ScriptCommands16ActorMeleeAttackC2EP6Script
 * ScriptCommands::ActorMeleeAttack::ActorMeleeAttack(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15251
 * Address: 0x006004a8  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 15251
 * Status: analysis listing
 */

006004a8 <_ZN14ScriptCommands16ActorMeleeAttackC2EP6Script>:
  6004a8:	e59f2040 	ldr	r2, [pc, #64]	; 6004f0 <_ZN14ScriptCommands16ActorMeleeAttackC2EP6Script+0x48>
  6004ac:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  6004b0:	e59fc03c 	ldr	ip, [pc, #60]	; 6004f4 <_ZN14ScriptCommands16ActorMeleeAttackC2EP6Script+0x4c>
  6004b4:	e59f403c 	ldr	r4, [pc, #60]	; 6004f8 <_ZN14ScriptCommands16ActorMeleeAttackC2EP6Script+0x50>
  6004b8:	e08f2002 	add	r2, pc, r2
  6004bc:	e5801004 	str	r1, [r0, #4]
  6004c0:	e792c00c 	ldr	ip, [r2, ip]
  6004c4:	e7924004 	ldr	r4, [r2, r4]
  6004c8:	e3a02000 	mov	r2, #0	; 0x0
  6004cc:	e580200c 	str	r2, [r0, #12]
  6004d0:	e28c2040 	add	r2, ip, #64	; 0x40
  6004d4:	e284400c 	add	r4, r4, #12	; 0xc
  6004d8:	e28cc008 	add	ip, ip, #8	; 0x8
  6004dc:	e5804010 	str	r4, [r0, #16]
  6004e0:	e5802008 	str	r2, [r0, #8]
  6004e4:	e580c000 	str	ip, [r0]
  6004e8:	e8bd0010 	pop	{r4}
  6004ec:	e12fff1e 	bx	lr
  6004f0:	00884fec 	.word	0x00884fec
  6004f4:	00000e0c 	.word	0x00000e0c
  6004f8:	000041b8 	.word	0x000041b8
