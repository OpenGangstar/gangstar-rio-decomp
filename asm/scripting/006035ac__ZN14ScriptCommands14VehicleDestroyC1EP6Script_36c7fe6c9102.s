/* _ZN14ScriptCommands14VehicleDestroyC1EP6Script
 * ScriptCommands::VehicleDestroy::VehicleDestroy(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7178
 * Address: 0x006035ac  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 7178
 * Status: analysis listing
 */

006035ac <_ZN14ScriptCommands14VehicleDestroyC1EP6Script>:
  6035ac:	e59f2048 	ldr	r2, [pc, #72]	; 6035fc <_ZN14ScriptCommands14VehicleDestroyC1EP6Script+0x50>
  6035b0:	e92d0030 	push	{r4, r5}
  6035b4:	e59fc044 	ldr	ip, [pc, #68]	; 603600 <_ZN14ScriptCommands14VehicleDestroyC1EP6Script+0x54>
  6035b8:	e59f5044 	ldr	r5, [pc, #68]	; 603604 <_ZN14ScriptCommands14VehicleDestroyC1EP6Script+0x58>
  6035bc:	e08f2002 	add	r2, pc, r2
  6035c0:	e3a04000 	mov	r4, #0	; 0x0
  6035c4:	e5801004 	str	r1, [r0, #4]
  6035c8:	e792c00c 	ldr	ip, [r2, ip]
  6035cc:	e7925005 	ldr	r5, [r2, r5]
  6035d0:	e5c04011 	strb	r4, [r0, #17]
  6035d4:	e28c2040 	add	r2, ip, #64	; 0x40
  6035d8:	e285500c 	add	r5, r5, #12	; 0xc
  6035dc:	e28cc008 	add	ip, ip, #8	; 0x8
  6035e0:	e5805014 	str	r5, [r0, #20]
  6035e4:	e5802008 	str	r2, [r0, #8]
  6035e8:	e580c000 	str	ip, [r0]
  6035ec:	e580400c 	str	r4, [r0, #12]
  6035f0:	e5c04010 	strb	r4, [r0, #16]
  6035f4:	e8bd0030 	pop	{r4, r5}
  6035f8:	e12fff1e 	bx	lr
  6035fc:	00881ee8 	.word	0x00881ee8
  603600:	00004acc 	.word	0x00004acc
  603604:	000041b8 	.word	0x000041b8
