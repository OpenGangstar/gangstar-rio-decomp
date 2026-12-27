/* _ZN14ScriptCommands18SystemSetLightZoneC2EP6Script
 * ScriptCommands::SystemSetLightZone::SystemSetLightZone(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23390
 * Address: 0x00613b2c  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 23390
 * Status: analysis listing
 */

00613b2c <_ZN14ScriptCommands18SystemSetLightZoneC2EP6Script>:
  613b2c:	e59f2044 	ldr	r2, [pc, #68]	; 613b78 <_ZN14ScriptCommands18SystemSetLightZoneC2EP6Script+0x4c>
  613b30:	e92d0030 	push	{r4, r5}
  613b34:	e59fc040 	ldr	ip, [pc, #64]	; 613b7c <_ZN14ScriptCommands18SystemSetLightZoneC2EP6Script+0x50>
  613b38:	e59f4040 	ldr	r4, [pc, #64]	; 613b80 <_ZN14ScriptCommands18SystemSetLightZoneC2EP6Script+0x54>
  613b3c:	e08f2002 	add	r2, pc, r2
  613b40:	e3a05000 	mov	r5, #0	; 0x0
  613b44:	e5801004 	str	r1, [r0, #4]
  613b48:	e792c00c 	ldr	ip, [r2, ip]
  613b4c:	e7924004 	ldr	r4, [r2, r4]
  613b50:	e5805010 	str	r5, [r0, #16]
  613b54:	e28c2040 	add	r2, ip, #64	; 0x40
  613b58:	e284400c 	add	r4, r4, #12	; 0xc
  613b5c:	e28cc008 	add	ip, ip, #8	; 0x8
  613b60:	e5804014 	str	r4, [r0, #20]
  613b64:	e5802008 	str	r2, [r0, #8]
  613b68:	e580c000 	str	ip, [r0]
  613b6c:	e580500c 	str	r5, [r0, #12]
  613b70:	e8bd0030 	pop	{r4, r5}
  613b74:	e12fff1e 	bx	lr
  613b78:	00871968 	.word	0x00871968
  613b7c:	00001da4 	.word	0x00001da4
  613b80:	000041b8 	.word	0x000041b8
