/* _ZN14ScriptCommands11ActorCombatC2EP6Script
 * ScriptCommands::ActorCombat::ActorCombat(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7752
 * Address: 0x00600f88  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 7752
 * Status: analysis listing
 */

00600f88 <_ZN14ScriptCommands11ActorCombatC2EP6Script>:
  600f88:	e59f2040 	ldr	r2, [pc, #64]	; 600fd0 <_ZN14ScriptCommands11ActorCombatC2EP6Script+0x48>
  600f8c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  600f90:	e59fc03c 	ldr	ip, [pc, #60]	; 600fd4 <_ZN14ScriptCommands11ActorCombatC2EP6Script+0x4c>
  600f94:	e59f403c 	ldr	r4, [pc, #60]	; 600fd8 <_ZN14ScriptCommands11ActorCombatC2EP6Script+0x50>
  600f98:	e08f2002 	add	r2, pc, r2
  600f9c:	e5801004 	str	r1, [r0, #4]
  600fa0:	e792c00c 	ldr	ip, [r2, ip]
  600fa4:	e7924004 	ldr	r4, [r2, r4]
  600fa8:	e3a02000 	mov	r2, #0	; 0x0
  600fac:	e580200c 	str	r2, [r0, #12]
  600fb0:	e28c2040 	add	r2, ip, #64	; 0x40
  600fb4:	e284400c 	add	r4, r4, #12	; 0xc
  600fb8:	e28cc008 	add	ip, ip, #8	; 0x8
  600fbc:	e5804010 	str	r4, [r0, #16]
  600fc0:	e5802008 	str	r2, [r0, #8]
  600fc4:	e580c000 	str	ip, [r0]
  600fc8:	e8bd0010 	pop	{r4}
  600fcc:	e12fff1e 	bx	lr
  600fd0:	0088450c 	.word	0x0088450c
  600fd4:	0000415c 	.word	0x0000415c
  600fd8:	000041b8 	.word	0x000041b8
