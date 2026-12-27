/* _ZN14ScriptCommands12MissionStartC1EP6Script
 * ScriptCommands::MissionStart::MissionStart(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31528
 * Address: 0x00606e04  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 31528
 * Status: analysis listing
 */

00606e04 <_ZN14ScriptCommands12MissionStartC1EP6Script>:
  606e04:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  606e08:	e59f4038 	ldr	r4, [pc, #56]	; 606e48 <_ZN14ScriptCommands12MissionStartC1EP6Script+0x44>
  606e0c:	e59fc038 	ldr	ip, [pc, #56]	; 606e4c <_ZN14ScriptCommands12MissionStartC1EP6Script+0x48>
  606e10:	e3a02000 	mov	r2, #0	; 0x0
  606e14:	e08f4004 	add	r4, pc, r4
  606e18:	e5801004 	str	r1, [r0, #4]
  606e1c:	e5c02015 	strb	r2, [r0, #21]
  606e20:	e794c00c 	ldr	ip, [r4, ip]
  606e24:	e580200c 	str	r2, [r0, #12]
  606e28:	e28c1040 	add	r1, ip, #64	; 0x40
  606e2c:	e5802010 	str	r2, [r0, #16]
  606e30:	e28cc008 	add	ip, ip, #8	; 0x8
  606e34:	e5801008 	str	r1, [r0, #8]
  606e38:	e580c000 	str	ip, [r0]
  606e3c:	e5c02014 	strb	r2, [r0, #20]
  606e40:	e8bd0010 	pop	{r4}
  606e44:	e12fff1e 	bx	lr
  606e48:	0087e690 	.word	0x0087e690
  606e4c:	000006c4 	.word	0x000006c4
