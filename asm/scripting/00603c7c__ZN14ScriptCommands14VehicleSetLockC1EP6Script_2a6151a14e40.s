/* _ZN14ScriptCommands14VehicleSetLockC1EP6Script
 * ScriptCommands::VehicleSetLock::VehicleSetLock(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15188
 * Address: 0x00603c7c  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 15188
 * Status: analysis listing
 */

00603c7c <_ZN14ScriptCommands14VehicleSetLockC1EP6Script>:
  603c7c:	e59f2044 	ldr	r2, [pc, #68]	; 603cc8 <_ZN14ScriptCommands14VehicleSetLockC1EP6Script+0x4c>
  603c80:	e92d0030 	push	{r4, r5}
  603c84:	e59fc040 	ldr	ip, [pc, #64]	; 603ccc <_ZN14ScriptCommands14VehicleSetLockC1EP6Script+0x50>
  603c88:	e59f4040 	ldr	r4, [pc, #64]	; 603cd0 <_ZN14ScriptCommands14VehicleSetLockC1EP6Script+0x54>
  603c8c:	e08f2002 	add	r2, pc, r2
  603c90:	e3a05000 	mov	r5, #0	; 0x0
  603c94:	e5801004 	str	r1, [r0, #4]
  603c98:	e792c00c 	ldr	ip, [r2, ip]
  603c9c:	e7924004 	ldr	r4, [r2, r4]
  603ca0:	e5c05010 	strb	r5, [r0, #16]
  603ca4:	e28c2040 	add	r2, ip, #64	; 0x40
  603ca8:	e284400c 	add	r4, r4, #12	; 0xc
  603cac:	e28cc008 	add	ip, ip, #8	; 0x8
  603cb0:	e5804014 	str	r4, [r0, #20]
  603cb4:	e5802008 	str	r2, [r0, #8]
  603cb8:	e580c000 	str	ip, [r0]
  603cbc:	e580500c 	str	r5, [r0, #12]
  603cc0:	e8bd0030 	pop	{r4, r5}
  603cc4:	e12fff1e 	bx	lr
  603cc8:	00881818 	.word	0x00881818
  603ccc:	00004334 	.word	0x00004334
  603cd0:	000041b8 	.word	0x000041b8
