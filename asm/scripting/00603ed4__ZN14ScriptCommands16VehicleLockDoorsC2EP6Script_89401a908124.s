/* _ZN14ScriptCommands16VehicleLockDoorsC2EP6Script
 * ScriptCommands::VehicleLockDoors::VehicleLockDoors(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28220
 * Address: 0x00603ed4  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 28220
 * Status: analysis listing
 */

00603ed4 <_ZN14ScriptCommands16VehicleLockDoorsC2EP6Script>:
  603ed4:	e59f2040 	ldr	r2, [pc, #64]	; 603f1c <_ZN14ScriptCommands16VehicleLockDoorsC2EP6Script+0x48>
  603ed8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  603edc:	e59fc03c 	ldr	ip, [pc, #60]	; 603f20 <_ZN14ScriptCommands16VehicleLockDoorsC2EP6Script+0x4c>
  603ee0:	e59f403c 	ldr	r4, [pc, #60]	; 603f24 <_ZN14ScriptCommands16VehicleLockDoorsC2EP6Script+0x50>
  603ee4:	e08f2002 	add	r2, pc, r2
  603ee8:	e5801004 	str	r1, [r0, #4]
  603eec:	e792c00c 	ldr	ip, [r2, ip]
  603ef0:	e7924004 	ldr	r4, [r2, r4]
  603ef4:	e3a02000 	mov	r2, #0	; 0x0
  603ef8:	e580200c 	str	r2, [r0, #12]
  603efc:	e28c2040 	add	r2, ip, #64	; 0x40
  603f00:	e284400c 	add	r4, r4, #12	; 0xc
  603f04:	e28cc008 	add	ip, ip, #8	; 0x8
  603f08:	e5804010 	str	r4, [r0, #16]
  603f0c:	e5802008 	str	r2, [r0, #8]
  603f10:	e580c000 	str	ip, [r0]
  603f14:	e8bd0010 	pop	{r4}
  603f18:	e12fff1e 	bx	lr
  603f1c:	008815c0 	.word	0x008815c0
  603f20:	00002104 	.word	0x00002104
  603f24:	000041b8 	.word	0x000041b8
