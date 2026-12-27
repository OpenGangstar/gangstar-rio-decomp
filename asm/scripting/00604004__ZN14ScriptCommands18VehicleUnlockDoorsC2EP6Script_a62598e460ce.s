/* _ZN14ScriptCommands18VehicleUnlockDoorsC2EP6Script
 * ScriptCommands::VehicleUnlockDoors::VehicleUnlockDoors(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2519
 * Address: 0x00604004  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 2519
 * Status: analysis listing
 */

00604004 <_ZN14ScriptCommands18VehicleUnlockDoorsC2EP6Script>:
  604004:	e59f2040 	ldr	r2, [pc, #64]	; 60404c <_ZN14ScriptCommands18VehicleUnlockDoorsC2EP6Script+0x48>
  604008:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60400c:	e59fc03c 	ldr	ip, [pc, #60]	; 604050 <_ZN14ScriptCommands18VehicleUnlockDoorsC2EP6Script+0x4c>
  604010:	e59f403c 	ldr	r4, [pc, #60]	; 604054 <_ZN14ScriptCommands18VehicleUnlockDoorsC2EP6Script+0x50>
  604014:	e08f2002 	add	r2, pc, r2
  604018:	e5801004 	str	r1, [r0, #4]
  60401c:	e792c00c 	ldr	ip, [r2, ip]
  604020:	e7924004 	ldr	r4, [r2, r4]
  604024:	e3a02000 	mov	r2, #0	; 0x0
  604028:	e580200c 	str	r2, [r0, #12]
  60402c:	e28c2040 	add	r2, ip, #64	; 0x40
  604030:	e284400c 	add	r4, r4, #12	; 0xc
  604034:	e28cc008 	add	ip, ip, #8	; 0x8
  604038:	e5804010 	str	r4, [r0, #16]
  60403c:	e5802008 	str	r2, [r0, #8]
  604040:	e580c000 	str	ip, [r0]
  604044:	e8bd0010 	pop	{r4}
  604048:	e12fff1e 	bx	lr
  60404c:	00881490 	.word	0x00881490
  604050:	00002888 	.word	0x00002888
  604054:	000041b8 	.word	0x000041b8
