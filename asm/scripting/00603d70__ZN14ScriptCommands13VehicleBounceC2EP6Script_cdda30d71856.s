/* _ZN14ScriptCommands13VehicleBounceC2EP6Script
 * ScriptCommands::VehicleBounce::VehicleBounce(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3875
 * Address: 0x00603d70  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 3875
 * Status: analysis listing
 */

00603d70 <_ZN14ScriptCommands13VehicleBounceC2EP6Script>:
  603d70:	e59f2048 	ldr	r2, [pc, #72]	; 603dc0 <_ZN14ScriptCommands13VehicleBounceC2EP6Script+0x50>
  603d74:	e92d0030 	push	{r4, r5}
  603d78:	e59fc044 	ldr	ip, [pc, #68]	; 603dc4 <_ZN14ScriptCommands13VehicleBounceC2EP6Script+0x54>
  603d7c:	e59f5044 	ldr	r5, [pc, #68]	; 603dc8 <_ZN14ScriptCommands13VehicleBounceC2EP6Script+0x58>
  603d80:	e08f2002 	add	r2, pc, r2
  603d84:	e3a04000 	mov	r4, #0	; 0x0
  603d88:	e5801004 	str	r1, [r0, #4]
  603d8c:	e792c00c 	ldr	ip, [r2, ip]
  603d90:	e7925005 	ldr	r5, [r2, r5]
  603d94:	e5804014 	str	r4, [r0, #20]
  603d98:	e28c2040 	add	r2, ip, #64	; 0x40
  603d9c:	e285500c 	add	r5, r5, #12	; 0xc
  603da0:	e28cc008 	add	ip, ip, #8	; 0x8
  603da4:	e5805018 	str	r5, [r0, #24]
  603da8:	e5802008 	str	r2, [r0, #8]
  603dac:	e580c000 	str	ip, [r0]
  603db0:	e580400c 	str	r4, [r0, #12]
  603db4:	e5804010 	str	r4, [r0, #16]
  603db8:	e8bd0030 	pop	{r4, r5}
  603dbc:	e12fff1e 	bx	lr
  603dc0:	00881724 	.word	0x00881724
  603dc4:	00003284 	.word	0x00003284
  603dc8:	000041b8 	.word	0x000041b8
