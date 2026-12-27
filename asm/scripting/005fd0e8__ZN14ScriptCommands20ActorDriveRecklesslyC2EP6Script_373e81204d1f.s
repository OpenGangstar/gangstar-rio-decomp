/* _ZN14ScriptCommands20ActorDriveRecklesslyC2EP6Script
 * ScriptCommands::ActorDriveRecklessly::ActorDriveRecklessly(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11504
 * Address: 0x005fd0e8  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 11504
 * Status: analysis listing
 */

005fd0e8 <_ZN14ScriptCommands20ActorDriveRecklesslyC2EP6Script>:
  5fd0e8:	e59f2044 	ldr	r2, [pc, #68]	; 5fd134 <_ZN14ScriptCommands20ActorDriveRecklesslyC2EP6Script+0x4c>
  5fd0ec:	e92d0030 	push	{r4, r5}
  5fd0f0:	e59fc040 	ldr	ip, [pc, #64]	; 5fd138 <_ZN14ScriptCommands20ActorDriveRecklesslyC2EP6Script+0x50>
  5fd0f4:	e59f4040 	ldr	r4, [pc, #64]	; 5fd13c <_ZN14ScriptCommands20ActorDriveRecklesslyC2EP6Script+0x54>
  5fd0f8:	e08f2002 	add	r2, pc, r2
  5fd0fc:	e3a05000 	mov	r5, #0	; 0x0
  5fd100:	e5801004 	str	r1, [r0, #4]
  5fd104:	e792c00c 	ldr	ip, [r2, ip]
  5fd108:	e7924004 	ldr	r4, [r2, r4]
  5fd10c:	e5c05010 	strb	r5, [r0, #16]
  5fd110:	e28c2040 	add	r2, ip, #64	; 0x40
  5fd114:	e284400c 	add	r4, r4, #12	; 0xc
  5fd118:	e28cc008 	add	ip, ip, #8	; 0x8
  5fd11c:	e5804014 	str	r4, [r0, #20]
  5fd120:	e5802008 	str	r2, [r0, #8]
  5fd124:	e580c000 	str	ip, [r0]
  5fd128:	e580500c 	str	r5, [r0, #12]
  5fd12c:	e8bd0030 	pop	{r4, r5}
  5fd130:	e12fff1e 	bx	lr
  5fd134:	008883ac 	.word	0x008883ac
  5fd138:	00003308 	.word	0x00003308
  5fd13c:	000041b8 	.word	0x000041b8
