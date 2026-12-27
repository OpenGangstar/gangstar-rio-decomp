/* _ZN14ScriptCommands16ActorSetInTurretC2EP6Script
 * ScriptCommands::ActorSetInTurret::ActorSetInTurret(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2189
 * Address: 0x00602f50  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 2189
 * Status: analysis listing
 */

00602f50 <_ZN14ScriptCommands16ActorSetInTurretC2EP6Script>:
  602f50:	e59f2044 	ldr	r2, [pc, #68]	; 602f9c <_ZN14ScriptCommands16ActorSetInTurretC2EP6Script+0x4c>
  602f54:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  602f58:	e59fc040 	ldr	ip, [pc, #64]	; 602fa0 <_ZN14ScriptCommands16ActorSetInTurretC2EP6Script+0x50>
  602f5c:	e59f4040 	ldr	r4, [pc, #64]	; 602fa4 <_ZN14ScriptCommands16ActorSetInTurretC2EP6Script+0x54>
  602f60:	e08f2002 	add	r2, pc, r2
  602f64:	e5801004 	str	r1, [r0, #4]
  602f68:	e792c00c 	ldr	ip, [r2, ip]
  602f6c:	e7924004 	ldr	r4, [r2, r4]
  602f70:	e3a02000 	mov	r2, #0	; 0x0
  602f74:	e580200c 	str	r2, [r0, #12]
  602f78:	e28c2040 	add	r2, ip, #64	; 0x40
  602f7c:	e284400c 	add	r4, r4, #12	; 0xc
  602f80:	e28cc008 	add	ip, ip, #8	; 0x8
  602f84:	e5804014 	str	r4, [r0, #20]
  602f88:	e5802008 	str	r2, [r0, #8]
  602f8c:	e580c000 	str	ip, [r0]
  602f90:	e5804010 	str	r4, [r0, #16]
  602f94:	e8bd0010 	pop	{r4}
  602f98:	e12fff1e 	bx	lr
  602f9c:	00882544 	.word	0x00882544
  602fa0:	000023b0 	.word	0x000023b0
  602fa4:	000041b8 	.word	0x000041b8
