/* _ZN14ScriptCommands17ActorCorrectCrashC1EP6Script
 * ScriptCommands::ActorCorrectCrash::ActorCorrectCrash(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34025
 * Address: 0x005fdc40  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 34025
 * Status: analysis listing
 */

005fdc40 <_ZN14ScriptCommands17ActorCorrectCrashC1EP6Script>:
  5fdc40:	e59f2040 	ldr	r2, [pc, #64]	; 5fdc88 <_ZN14ScriptCommands17ActorCorrectCrashC1EP6Script+0x48>
  5fdc44:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  5fdc48:	e59fc03c 	ldr	ip, [pc, #60]	; 5fdc8c <_ZN14ScriptCommands17ActorCorrectCrashC1EP6Script+0x4c>
  5fdc4c:	e59f403c 	ldr	r4, [pc, #60]	; 5fdc90 <_ZN14ScriptCommands17ActorCorrectCrashC1EP6Script+0x50>
  5fdc50:	e08f2002 	add	r2, pc, r2
  5fdc54:	e5801004 	str	r1, [r0, #4]
  5fdc58:	e792c00c 	ldr	ip, [r2, ip]
  5fdc5c:	e7924004 	ldr	r4, [r2, r4]
  5fdc60:	e3a02000 	mov	r2, #0	; 0x0
  5fdc64:	e580200c 	str	r2, [r0, #12]
  5fdc68:	e28c2040 	add	r2, ip, #64	; 0x40
  5fdc6c:	e284400c 	add	r4, r4, #12	; 0xc
  5fdc70:	e28cc008 	add	ip, ip, #8	; 0x8
  5fdc74:	e5804010 	str	r4, [r0, #16]
  5fdc78:	e5802008 	str	r2, [r0, #8]
  5fdc7c:	e580c000 	str	ip, [r0]
  5fdc80:	e8bd0010 	pop	{r4}
  5fdc84:	e12fff1e 	bx	lr
  5fdc88:	00887854 	.word	0x00887854
  5fdc8c:	00001190 	.word	0x00001190
  5fdc90:	000041b8 	.word	0x000041b8
