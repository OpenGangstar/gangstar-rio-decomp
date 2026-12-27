/* _ZN14ScriptCommands34SystemPreventSpawnInFrontOfVehicleC2EP6Script
 * ScriptCommands::SystemPreventSpawnInFrontOfVehicle::SystemPreventSpawnInFrontOfVehicle(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8975
 * Address: 0x00612e28  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 8975
 * Status: analysis listing
 */

00612e28 <_ZN14ScriptCommands34SystemPreventSpawnInFrontOfVehicleC2EP6Script>:
  612e28:	e59f2044 	ldr	r2, [pc, #68]	; 612e74 <_ZN14ScriptCommands34SystemPreventSpawnInFrontOfVehicleC2EP6Script+0x4c>
  612e2c:	e92d0030 	push	{r4, r5}
  612e30:	e59fc040 	ldr	ip, [pc, #64]	; 612e78 <_ZN14ScriptCommands34SystemPreventSpawnInFrontOfVehicleC2EP6Script+0x50>
  612e34:	e59f4040 	ldr	r4, [pc, #64]	; 612e7c <_ZN14ScriptCommands34SystemPreventSpawnInFrontOfVehicleC2EP6Script+0x54>
  612e38:	e08f2002 	add	r2, pc, r2
  612e3c:	e3a05000 	mov	r5, #0	; 0x0
  612e40:	e5801004 	str	r1, [r0, #4]
  612e44:	e792c00c 	ldr	ip, [r2, ip]
  612e48:	e7924004 	ldr	r4, [r2, r4]
  612e4c:	e5c05010 	strb	r5, [r0, #16]
  612e50:	e28c2040 	add	r2, ip, #64	; 0x40
  612e54:	e284400c 	add	r4, r4, #12	; 0xc
  612e58:	e28cc008 	add	ip, ip, #8	; 0x8
  612e5c:	e5804014 	str	r4, [r0, #20]
  612e60:	e5802008 	str	r2, [r0, #8]
  612e64:	e580c000 	str	ip, [r0]
  612e68:	e580500c 	str	r5, [r0, #12]
  612e6c:	e8bd0030 	pop	{r4, r5}
  612e70:	e12fff1e 	bx	lr
  612e74:	0087266c 	.word	0x0087266c
  612e78:	0000069c 	.word	0x0000069c
  612e7c:	000041b8 	.word	0x000041b8
