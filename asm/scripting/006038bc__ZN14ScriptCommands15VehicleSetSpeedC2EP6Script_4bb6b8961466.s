/* _ZN14ScriptCommands15VehicleSetSpeedC2EP6Script
 * ScriptCommands::VehicleSetSpeed::VehicleSetSpeed(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2908
 * Address: 0x006038bc  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 2908
 * Status: analysis listing
 */

006038bc <_ZN14ScriptCommands15VehicleSetSpeedC2EP6Script>:
  6038bc:	e59f2044 	ldr	r2, [pc, #68]	; 603908 <_ZN14ScriptCommands15VehicleSetSpeedC2EP6Script+0x4c>
  6038c0:	e92d0030 	push	{r4, r5}
  6038c4:	e59fc040 	ldr	ip, [pc, #64]	; 60390c <_ZN14ScriptCommands15VehicleSetSpeedC2EP6Script+0x50>
  6038c8:	e59f4040 	ldr	r4, [pc, #64]	; 603910 <_ZN14ScriptCommands15VehicleSetSpeedC2EP6Script+0x54>
  6038cc:	e08f2002 	add	r2, pc, r2
  6038d0:	e3a05000 	mov	r5, #0	; 0x0
  6038d4:	e5801004 	str	r1, [r0, #4]
  6038d8:	e792c00c 	ldr	ip, [r2, ip]
  6038dc:	e7924004 	ldr	r4, [r2, r4]
  6038e0:	e5805010 	str	r5, [r0, #16]
  6038e4:	e28c2040 	add	r2, ip, #64	; 0x40
  6038e8:	e284400c 	add	r4, r4, #12	; 0xc
  6038ec:	e28cc008 	add	ip, ip, #8	; 0x8
  6038f0:	e5804014 	str	r4, [r0, #20]
  6038f4:	e5802008 	str	r2, [r0, #8]
  6038f8:	e580c000 	str	ip, [r0]
  6038fc:	e580500c 	str	r5, [r0, #12]
  603900:	e8bd0030 	pop	{r4, r5}
  603904:	e12fff1e 	bx	lr
  603908:	00881bd8 	.word	0x00881bd8
  60390c:	00003f28 	.word	0x00003f28
  603910:	000041b8 	.word	0x000041b8
