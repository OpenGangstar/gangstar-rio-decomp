/* _ZN14ScriptCommands20ActorDriveRecklesslyC1EP6Script
 * ScriptCommands::ActorDriveRecklessly::ActorDriveRecklessly(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18152
 * Address: 0x005fd140  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 18152
 * Status: analysis listing
 */

005fd140 <_ZN14ScriptCommands20ActorDriveRecklesslyC1EP6Script>:
  5fd140:	e59f2044 	ldr	r2, [pc, #68]	; 5fd18c <_ZN14ScriptCommands20ActorDriveRecklesslyC1EP6Script+0x4c>
  5fd144:	e92d0030 	push	{r4, r5}
  5fd148:	e59fc040 	ldr	ip, [pc, #64]	; 5fd190 <_ZN14ScriptCommands20ActorDriveRecklesslyC1EP6Script+0x50>
  5fd14c:	e59f4040 	ldr	r4, [pc, #64]	; 5fd194 <_ZN14ScriptCommands20ActorDriveRecklesslyC1EP6Script+0x54>
  5fd150:	e08f2002 	add	r2, pc, r2
  5fd154:	e3a05000 	mov	r5, #0	; 0x0
  5fd158:	e5801004 	str	r1, [r0, #4]
  5fd15c:	e792c00c 	ldr	ip, [r2, ip]
  5fd160:	e7924004 	ldr	r4, [r2, r4]
  5fd164:	e5c05010 	strb	r5, [r0, #16]
  5fd168:	e28c2040 	add	r2, ip, #64	; 0x40
  5fd16c:	e284400c 	add	r4, r4, #12	; 0xc
  5fd170:	e28cc008 	add	ip, ip, #8	; 0x8
  5fd174:	e5804014 	str	r4, [r0, #20]
  5fd178:	e5802008 	str	r2, [r0, #8]
  5fd17c:	e580c000 	str	ip, [r0]
  5fd180:	e580500c 	str	r5, [r0, #12]
  5fd184:	e8bd0030 	pop	{r4, r5}
  5fd188:	e12fff1e 	bx	lr
  5fd18c:	00888354 	.word	0x00888354
  5fd190:	00003308 	.word	0x00003308
  5fd194:	000041b8 	.word	0x000041b8
