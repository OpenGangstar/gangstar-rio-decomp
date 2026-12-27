/* _ZN14ScriptCommands14VehicleDestroyC2EP6Script
 * ScriptCommands::VehicleDestroy::VehicleDestroy(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32319
 * Address: 0x00603550  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 32319
 * Status: analysis listing
 */

00603550 <_ZN14ScriptCommands14VehicleDestroyC2EP6Script>:
  603550:	e59f2048 	ldr	r2, [pc, #72]	; 6035a0 <_ZN14ScriptCommands14VehicleDestroyC2EP6Script+0x50>
  603554:	e92d0030 	push	{r4, r5}
  603558:	e59fc044 	ldr	ip, [pc, #68]	; 6035a4 <_ZN14ScriptCommands14VehicleDestroyC2EP6Script+0x54>
  60355c:	e59f5044 	ldr	r5, [pc, #68]	; 6035a8 <_ZN14ScriptCommands14VehicleDestroyC2EP6Script+0x58>
  603560:	e08f2002 	add	r2, pc, r2
  603564:	e3a04000 	mov	r4, #0	; 0x0
  603568:	e5801004 	str	r1, [r0, #4]
  60356c:	e792c00c 	ldr	ip, [r2, ip]
  603570:	e7925005 	ldr	r5, [r2, r5]
  603574:	e5c04011 	strb	r4, [r0, #17]
  603578:	e28c2040 	add	r2, ip, #64	; 0x40
  60357c:	e285500c 	add	r5, r5, #12	; 0xc
  603580:	e28cc008 	add	ip, ip, #8	; 0x8
  603584:	e5805014 	str	r5, [r0, #20]
  603588:	e5802008 	str	r2, [r0, #8]
  60358c:	e580c000 	str	ip, [r0]
  603590:	e580400c 	str	r4, [r0, #12]
  603594:	e5c04010 	strb	r4, [r0, #16]
  603598:	e8bd0030 	pop	{r4, r5}
  60359c:	e12fff1e 	bx	lr
  6035a0:	00881f44 	.word	0x00881f44
  6035a4:	00004acc 	.word	0x00004acc
  6035a8:	000041b8 	.word	0x000041b8
