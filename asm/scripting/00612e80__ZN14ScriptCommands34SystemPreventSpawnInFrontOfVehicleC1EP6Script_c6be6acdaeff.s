/* _ZN14ScriptCommands34SystemPreventSpawnInFrontOfVehicleC1EP6Script
 * ScriptCommands::SystemPreventSpawnInFrontOfVehicle::SystemPreventSpawnInFrontOfVehicle(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30260
 * Address: 0x00612e80  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 30260
 * Status: analysis listing
 */

00612e80 <_ZN14ScriptCommands34SystemPreventSpawnInFrontOfVehicleC1EP6Script>:
  612e80:	e59f2044 	ldr	r2, [pc, #68]	; 612ecc <_ZN14ScriptCommands34SystemPreventSpawnInFrontOfVehicleC1EP6Script+0x4c>
  612e84:	e92d0030 	push	{r4, r5}
  612e88:	e59fc040 	ldr	ip, [pc, #64]	; 612ed0 <_ZN14ScriptCommands34SystemPreventSpawnInFrontOfVehicleC1EP6Script+0x50>
  612e8c:	e59f4040 	ldr	r4, [pc, #64]	; 612ed4 <_ZN14ScriptCommands34SystemPreventSpawnInFrontOfVehicleC1EP6Script+0x54>
  612e90:	e08f2002 	add	r2, pc, r2
  612e94:	e3a05000 	mov	r5, #0	; 0x0
  612e98:	e5801004 	str	r1, [r0, #4]
  612e9c:	e792c00c 	ldr	ip, [r2, ip]
  612ea0:	e7924004 	ldr	r4, [r2, r4]
  612ea4:	e5c05010 	strb	r5, [r0, #16]
  612ea8:	e28c2040 	add	r2, ip, #64	; 0x40
  612eac:	e284400c 	add	r4, r4, #12	; 0xc
  612eb0:	e28cc008 	add	ip, ip, #8	; 0x8
  612eb4:	e5804014 	str	r4, [r0, #20]
  612eb8:	e5802008 	str	r2, [r0, #8]
  612ebc:	e580c000 	str	ip, [r0]
  612ec0:	e580500c 	str	r5, [r0, #12]
  612ec4:	e8bd0030 	pop	{r4, r5}
  612ec8:	e12fff1e 	bx	lr
  612ecc:	00872614 	.word	0x00872614
  612ed0:	0000069c 	.word	0x0000069c
  612ed4:	000041b8 	.word	0x000041b8
