/* _ZN14ScriptCommands14VehicleSetLockC2EP6Script
 * ScriptCommands::VehicleSetLock::VehicleSetLock(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13942
 * Address: 0x00603c24  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 13942
 * Status: analysis listing
 */

00603c24 <_ZN14ScriptCommands14VehicleSetLockC2EP6Script>:
  603c24:	e59f2044 	ldr	r2, [pc, #68]	; 603c70 <_ZN14ScriptCommands14VehicleSetLockC2EP6Script+0x4c>
  603c28:	e92d0030 	push	{r4, r5}
  603c2c:	e59fc040 	ldr	ip, [pc, #64]	; 603c74 <_ZN14ScriptCommands14VehicleSetLockC2EP6Script+0x50>
  603c30:	e59f4040 	ldr	r4, [pc, #64]	; 603c78 <_ZN14ScriptCommands14VehicleSetLockC2EP6Script+0x54>
  603c34:	e08f2002 	add	r2, pc, r2
  603c38:	e3a05000 	mov	r5, #0	; 0x0
  603c3c:	e5801004 	str	r1, [r0, #4]
  603c40:	e792c00c 	ldr	ip, [r2, ip]
  603c44:	e7924004 	ldr	r4, [r2, r4]
  603c48:	e5c05010 	strb	r5, [r0, #16]
  603c4c:	e28c2040 	add	r2, ip, #64	; 0x40
  603c50:	e284400c 	add	r4, r4, #12	; 0xc
  603c54:	e28cc008 	add	ip, ip, #8	; 0x8
  603c58:	e5804014 	str	r4, [r0, #20]
  603c5c:	e5802008 	str	r2, [r0, #8]
  603c60:	e580c000 	str	ip, [r0]
  603c64:	e580500c 	str	r5, [r0, #12]
  603c68:	e8bd0030 	pop	{r4, r5}
  603c6c:	e12fff1e 	bx	lr
  603c70:	00881870 	.word	0x00881870
  603c74:	00004334 	.word	0x00004334
  603c78:	000041b8 	.word	0x000041b8
