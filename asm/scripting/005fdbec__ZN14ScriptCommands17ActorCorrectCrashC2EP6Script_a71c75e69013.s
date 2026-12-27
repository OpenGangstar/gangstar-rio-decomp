/* _ZN14ScriptCommands17ActorCorrectCrashC2EP6Script
 * ScriptCommands::ActorCorrectCrash::ActorCorrectCrash(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12531
 * Address: 0x005fdbec  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 12531
 * Status: analysis listing
 */

005fdbec <_ZN14ScriptCommands17ActorCorrectCrashC2EP6Script>:
  5fdbec:	e59f2040 	ldr	r2, [pc, #64]	; 5fdc34 <_ZN14ScriptCommands17ActorCorrectCrashC2EP6Script+0x48>
  5fdbf0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  5fdbf4:	e59fc03c 	ldr	ip, [pc, #60]	; 5fdc38 <_ZN14ScriptCommands17ActorCorrectCrashC2EP6Script+0x4c>
  5fdbf8:	e59f403c 	ldr	r4, [pc, #60]	; 5fdc3c <_ZN14ScriptCommands17ActorCorrectCrashC2EP6Script+0x50>
  5fdbfc:	e08f2002 	add	r2, pc, r2
  5fdc00:	e5801004 	str	r1, [r0, #4]
  5fdc04:	e792c00c 	ldr	ip, [r2, ip]
  5fdc08:	e7924004 	ldr	r4, [r2, r4]
  5fdc0c:	e3a02000 	mov	r2, #0	; 0x0
  5fdc10:	e580200c 	str	r2, [r0, #12]
  5fdc14:	e28c2040 	add	r2, ip, #64	; 0x40
  5fdc18:	e284400c 	add	r4, r4, #12	; 0xc
  5fdc1c:	e28cc008 	add	ip, ip, #8	; 0x8
  5fdc20:	e5804010 	str	r4, [r0, #16]
  5fdc24:	e5802008 	str	r2, [r0, #8]
  5fdc28:	e580c000 	str	ip, [r0]
  5fdc2c:	e8bd0010 	pop	{r4}
  5fdc30:	e12fff1e 	bx	lr
  5fdc34:	008878a8 	.word	0x008878a8
  5fdc38:	00001190 	.word	0x00001190
  5fdc3c:	000041b8 	.word	0x000041b8
