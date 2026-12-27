/* _ZN14ScriptCommands26ObjectSetRandomDestinationC1EP6Script
 * ScriptCommands::ObjectSetRandomDestination::ObjectSetRandomDestination(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8540
 * Address: 0x00609fc0  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 8540
 * Status: analysis listing
 */

00609fc0 <_ZN14ScriptCommands26ObjectSetRandomDestinationC1EP6Script>:
  609fc0:	e59f2040 	ldr	r2, [pc, #64]	; 60a008 <_ZN14ScriptCommands26ObjectSetRandomDestinationC1EP6Script+0x48>
  609fc4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  609fc8:	e59fc03c 	ldr	ip, [pc, #60]	; 60a00c <_ZN14ScriptCommands26ObjectSetRandomDestinationC1EP6Script+0x4c>
  609fcc:	e59f403c 	ldr	r4, [pc, #60]	; 60a010 <_ZN14ScriptCommands26ObjectSetRandomDestinationC1EP6Script+0x50>
  609fd0:	e08f2002 	add	r2, pc, r2
  609fd4:	e5801004 	str	r1, [r0, #4]
  609fd8:	e792c00c 	ldr	ip, [r2, ip]
  609fdc:	e7924004 	ldr	r4, [r2, r4]
  609fe0:	e3a02000 	mov	r2, #0	; 0x0
  609fe4:	e580200c 	str	r2, [r0, #12]
  609fe8:	e28c2040 	add	r2, ip, #64	; 0x40
  609fec:	e284400c 	add	r4, r4, #12	; 0xc
  609ff0:	e28cc008 	add	ip, ip, #8	; 0x8
  609ff4:	e5804010 	str	r4, [r0, #16]
  609ff8:	e5802008 	str	r2, [r0, #8]
  609ffc:	e580c000 	str	ip, [r0]
  60a000:	e8bd0010 	pop	{r4}
  60a004:	e12fff1e 	bx	lr
  60a008:	0087b4d4 	.word	0x0087b4d4
  60a00c:	00002b0c 	.word	0x00002b0c
  60a010:	000041b8 	.word	0x000041b8
