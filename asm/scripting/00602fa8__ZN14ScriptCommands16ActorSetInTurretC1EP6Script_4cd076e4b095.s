/* _ZN14ScriptCommands16ActorSetInTurretC1EP6Script
 * ScriptCommands::ActorSetInTurret::ActorSetInTurret(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12828
 * Address: 0x00602fa8  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 12828
 * Status: analysis listing
 */

00602fa8 <_ZN14ScriptCommands16ActorSetInTurretC1EP6Script>:
  602fa8:	e59f2044 	ldr	r2, [pc, #68]	; 602ff4 <_ZN14ScriptCommands16ActorSetInTurretC1EP6Script+0x4c>
  602fac:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  602fb0:	e59fc040 	ldr	ip, [pc, #64]	; 602ff8 <_ZN14ScriptCommands16ActorSetInTurretC1EP6Script+0x50>
  602fb4:	e59f4040 	ldr	r4, [pc, #64]	; 602ffc <_ZN14ScriptCommands16ActorSetInTurretC1EP6Script+0x54>
  602fb8:	e08f2002 	add	r2, pc, r2
  602fbc:	e5801004 	str	r1, [r0, #4]
  602fc0:	e792c00c 	ldr	ip, [r2, ip]
  602fc4:	e7924004 	ldr	r4, [r2, r4]
  602fc8:	e3a02000 	mov	r2, #0	; 0x0
  602fcc:	e580200c 	str	r2, [r0, #12]
  602fd0:	e28c2040 	add	r2, ip, #64	; 0x40
  602fd4:	e284400c 	add	r4, r4, #12	; 0xc
  602fd8:	e28cc008 	add	ip, ip, #8	; 0x8
  602fdc:	e5804014 	str	r4, [r0, #20]
  602fe0:	e5802008 	str	r2, [r0, #8]
  602fe4:	e580c000 	str	ip, [r0]
  602fe8:	e5804010 	str	r4, [r0, #16]
  602fec:	e8bd0010 	pop	{r4}
  602ff0:	e12fff1e 	bx	lr
  602ff4:	008824ec 	.word	0x008824ec
  602ff8:	000023b0 	.word	0x000023b0
  602ffc:	000041b8 	.word	0x000041b8
