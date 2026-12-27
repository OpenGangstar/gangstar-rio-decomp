/* _ZN14ScriptCommands18SystemSetLightZoneC1EP6Script
 * ScriptCommands::SystemSetLightZone::SystemSetLightZone(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15618
 * Address: 0x00613b84  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 15618
 * Status: analysis listing
 */

00613b84 <_ZN14ScriptCommands18SystemSetLightZoneC1EP6Script>:
  613b84:	e59f2044 	ldr	r2, [pc, #68]	; 613bd0 <_ZN14ScriptCommands18SystemSetLightZoneC1EP6Script+0x4c>
  613b88:	e92d0030 	push	{r4, r5}
  613b8c:	e59fc040 	ldr	ip, [pc, #64]	; 613bd4 <_ZN14ScriptCommands18SystemSetLightZoneC1EP6Script+0x50>
  613b90:	e59f4040 	ldr	r4, [pc, #64]	; 613bd8 <_ZN14ScriptCommands18SystemSetLightZoneC1EP6Script+0x54>
  613b94:	e08f2002 	add	r2, pc, r2
  613b98:	e3a05000 	mov	r5, #0	; 0x0
  613b9c:	e5801004 	str	r1, [r0, #4]
  613ba0:	e792c00c 	ldr	ip, [r2, ip]
  613ba4:	e7924004 	ldr	r4, [r2, r4]
  613ba8:	e5805010 	str	r5, [r0, #16]
  613bac:	e28c2040 	add	r2, ip, #64	; 0x40
  613bb0:	e284400c 	add	r4, r4, #12	; 0xc
  613bb4:	e28cc008 	add	ip, ip, #8	; 0x8
  613bb8:	e5804014 	str	r4, [r0, #20]
  613bbc:	e5802008 	str	r2, [r0, #8]
  613bc0:	e580c000 	str	ip, [r0]
  613bc4:	e580500c 	str	r5, [r0, #12]
  613bc8:	e8bd0030 	pop	{r4, r5}
  613bcc:	e12fff1e 	bx	lr
  613bd0:	00871910 	.word	0x00871910
  613bd4:	00001da4 	.word	0x00001da4
  613bd8:	000041b8 	.word	0x000041b8
