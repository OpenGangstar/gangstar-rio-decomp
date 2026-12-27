/* _ZN14ScriptCommands26ObjectSetRandomDestinationC2EP6Script
 * ScriptCommands::ObjectSetRandomDestination::ObjectSetRandomDestination(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21222
 * Address: 0x00609f6c  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 21222
 * Status: analysis listing
 */

00609f6c <_ZN14ScriptCommands26ObjectSetRandomDestinationC2EP6Script>:
  609f6c:	e59f2040 	ldr	r2, [pc, #64]	; 609fb4 <_ZN14ScriptCommands26ObjectSetRandomDestinationC2EP6Script+0x48>
  609f70:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  609f74:	e59fc03c 	ldr	ip, [pc, #60]	; 609fb8 <_ZN14ScriptCommands26ObjectSetRandomDestinationC2EP6Script+0x4c>
  609f78:	e59f403c 	ldr	r4, [pc, #60]	; 609fbc <_ZN14ScriptCommands26ObjectSetRandomDestinationC2EP6Script+0x50>
  609f7c:	e08f2002 	add	r2, pc, r2
  609f80:	e5801004 	str	r1, [r0, #4]
  609f84:	e792c00c 	ldr	ip, [r2, ip]
  609f88:	e7924004 	ldr	r4, [r2, r4]
  609f8c:	e3a02000 	mov	r2, #0	; 0x0
  609f90:	e580200c 	str	r2, [r0, #12]
  609f94:	e28c2040 	add	r2, ip, #64	; 0x40
  609f98:	e284400c 	add	r4, r4, #12	; 0xc
  609f9c:	e28cc008 	add	ip, ip, #8	; 0x8
  609fa0:	e5804010 	str	r4, [r0, #16]
  609fa4:	e5802008 	str	r2, [r0, #8]
  609fa8:	e580c000 	str	ip, [r0]
  609fac:	e8bd0010 	pop	{r4}
  609fb0:	e12fff1e 	bx	lr
  609fb4:	0087b528 	.word	0x0087b528
  609fb8:	00002b0c 	.word	0x00002b0c
  609fbc:	000041b8 	.word	0x000041b8
