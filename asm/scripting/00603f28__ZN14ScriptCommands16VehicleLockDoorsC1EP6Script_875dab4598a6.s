/* _ZN14ScriptCommands16VehicleLockDoorsC1EP6Script
 * ScriptCommands::VehicleLockDoors::VehicleLockDoors(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34306
 * Address: 0x00603f28  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 34306
 * Status: analysis listing
 */

00603f28 <_ZN14ScriptCommands16VehicleLockDoorsC1EP6Script>:
  603f28:	e59f2040 	ldr	r2, [pc, #64]	; 603f70 <_ZN14ScriptCommands16VehicleLockDoorsC1EP6Script+0x48>
  603f2c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  603f30:	e59fc03c 	ldr	ip, [pc, #60]	; 603f74 <_ZN14ScriptCommands16VehicleLockDoorsC1EP6Script+0x4c>
  603f34:	e59f403c 	ldr	r4, [pc, #60]	; 603f78 <_ZN14ScriptCommands16VehicleLockDoorsC1EP6Script+0x50>
  603f38:	e08f2002 	add	r2, pc, r2
  603f3c:	e5801004 	str	r1, [r0, #4]
  603f40:	e792c00c 	ldr	ip, [r2, ip]
  603f44:	e7924004 	ldr	r4, [r2, r4]
  603f48:	e3a02000 	mov	r2, #0	; 0x0
  603f4c:	e580200c 	str	r2, [r0, #12]
  603f50:	e28c2040 	add	r2, ip, #64	; 0x40
  603f54:	e284400c 	add	r4, r4, #12	; 0xc
  603f58:	e28cc008 	add	ip, ip, #8	; 0x8
  603f5c:	e5804010 	str	r4, [r0, #16]
  603f60:	e5802008 	str	r2, [r0, #8]
  603f64:	e580c000 	str	ip, [r0]
  603f68:	e8bd0010 	pop	{r4}
  603f6c:	e12fff1e 	bx	lr
  603f70:	0088156c 	.word	0x0088156c
  603f74:	00002104 	.word	0x00002104
  603f78:	000041b8 	.word	0x000041b8
