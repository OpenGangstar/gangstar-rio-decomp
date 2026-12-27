/* _ZN14ScriptCommands15VehicleSetSpeedC1EP6Script
 * ScriptCommands::VehicleSetSpeed::VehicleSetSpeed(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25219
 * Address: 0x00603914  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 25219
 * Status: analysis listing
 */

00603914 <_ZN14ScriptCommands15VehicleSetSpeedC1EP6Script>:
  603914:	e59f2044 	ldr	r2, [pc, #68]	; 603960 <_ZN14ScriptCommands15VehicleSetSpeedC1EP6Script+0x4c>
  603918:	e92d0030 	push	{r4, r5}
  60391c:	e59fc040 	ldr	ip, [pc, #64]	; 603964 <_ZN14ScriptCommands15VehicleSetSpeedC1EP6Script+0x50>
  603920:	e59f4040 	ldr	r4, [pc, #64]	; 603968 <_ZN14ScriptCommands15VehicleSetSpeedC1EP6Script+0x54>
  603924:	e08f2002 	add	r2, pc, r2
  603928:	e3a05000 	mov	r5, #0	; 0x0
  60392c:	e5801004 	str	r1, [r0, #4]
  603930:	e792c00c 	ldr	ip, [r2, ip]
  603934:	e7924004 	ldr	r4, [r2, r4]
  603938:	e5805010 	str	r5, [r0, #16]
  60393c:	e28c2040 	add	r2, ip, #64	; 0x40
  603940:	e284400c 	add	r4, r4, #12	; 0xc
  603944:	e28cc008 	add	ip, ip, #8	; 0x8
  603948:	e5804014 	str	r4, [r0, #20]
  60394c:	e5802008 	str	r2, [r0, #8]
  603950:	e580c000 	str	ip, [r0]
  603954:	e580500c 	str	r5, [r0, #12]
  603958:	e8bd0030 	pop	{r4, r5}
  60395c:	e12fff1e 	bx	lr
  603960:	00881b80 	.word	0x00881b80
  603964:	00003f28 	.word	0x00003f28
  603968:	000041b8 	.word	0x000041b8
