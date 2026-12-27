/* _ZN14ScriptCommands13VehicleBounceC1EP6Script
 * ScriptCommands::VehicleBounce::VehicleBounce(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18667
 * Address: 0x00603dcc  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 18667
 * Status: analysis listing
 */

00603dcc <_ZN14ScriptCommands13VehicleBounceC1EP6Script>:
  603dcc:	e59f2048 	ldr	r2, [pc, #72]	; 603e1c <_ZN14ScriptCommands13VehicleBounceC1EP6Script+0x50>
  603dd0:	e92d0030 	push	{r4, r5}
  603dd4:	e59fc044 	ldr	ip, [pc, #68]	; 603e20 <_ZN14ScriptCommands13VehicleBounceC1EP6Script+0x54>
  603dd8:	e59f5044 	ldr	r5, [pc, #68]	; 603e24 <_ZN14ScriptCommands13VehicleBounceC1EP6Script+0x58>
  603ddc:	e08f2002 	add	r2, pc, r2
  603de0:	e3a04000 	mov	r4, #0	; 0x0
  603de4:	e5801004 	str	r1, [r0, #4]
  603de8:	e792c00c 	ldr	ip, [r2, ip]
  603dec:	e7925005 	ldr	r5, [r2, r5]
  603df0:	e5804014 	str	r4, [r0, #20]
  603df4:	e28c2040 	add	r2, ip, #64	; 0x40
  603df8:	e285500c 	add	r5, r5, #12	; 0xc
  603dfc:	e28cc008 	add	ip, ip, #8	; 0x8
  603e00:	e5805018 	str	r5, [r0, #24]
  603e04:	e5802008 	str	r2, [r0, #8]
  603e08:	e580c000 	str	ip, [r0]
  603e0c:	e580400c 	str	r4, [r0, #12]
  603e10:	e5804010 	str	r4, [r0, #16]
  603e14:	e8bd0030 	pop	{r4, r5}
  603e18:	e12fff1e 	bx	lr
  603e1c:	008816c8 	.word	0x008816c8
  603e20:	00003284 	.word	0x00003284
  603e24:	000041b8 	.word	0x000041b8
