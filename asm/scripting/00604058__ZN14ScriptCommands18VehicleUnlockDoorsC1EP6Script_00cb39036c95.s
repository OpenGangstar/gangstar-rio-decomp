/* _ZN14ScriptCommands18VehicleUnlockDoorsC1EP6Script
 * ScriptCommands::VehicleUnlockDoors::VehicleUnlockDoors(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1719
 * Address: 0x00604058  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 1719
 * Status: analysis listing
 */

00604058 <_ZN14ScriptCommands18VehicleUnlockDoorsC1EP6Script>:
  604058:	e59f2040 	ldr	r2, [pc, #64]	; 6040a0 <_ZN14ScriptCommands18VehicleUnlockDoorsC1EP6Script+0x48>
  60405c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  604060:	e59fc03c 	ldr	ip, [pc, #60]	; 6040a4 <_ZN14ScriptCommands18VehicleUnlockDoorsC1EP6Script+0x4c>
  604064:	e59f403c 	ldr	r4, [pc, #60]	; 6040a8 <_ZN14ScriptCommands18VehicleUnlockDoorsC1EP6Script+0x50>
  604068:	e08f2002 	add	r2, pc, r2
  60406c:	e5801004 	str	r1, [r0, #4]
  604070:	e792c00c 	ldr	ip, [r2, ip]
  604074:	e7924004 	ldr	r4, [r2, r4]
  604078:	e3a02000 	mov	r2, #0	; 0x0
  60407c:	e580200c 	str	r2, [r0, #12]
  604080:	e28c2040 	add	r2, ip, #64	; 0x40
  604084:	e284400c 	add	r4, r4, #12	; 0xc
  604088:	e28cc008 	add	ip, ip, #8	; 0x8
  60408c:	e5804010 	str	r4, [r0, #16]
  604090:	e5802008 	str	r2, [r0, #8]
  604094:	e580c000 	str	ip, [r0]
  604098:	e8bd0010 	pop	{r4}
  60409c:	e12fff1e 	bx	lr
  6040a0:	0088143c 	.word	0x0088143c
  6040a4:	00002888 	.word	0x00002888
  6040a8:	000041b8 	.word	0x000041b8
