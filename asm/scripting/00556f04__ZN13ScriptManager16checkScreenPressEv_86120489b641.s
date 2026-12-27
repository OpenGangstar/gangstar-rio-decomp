/* _ZN13ScriptManager16checkScreenPressEv
 * ScriptManager::checkScreenPress()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17925
 * Address: 0x00556f04  Size: 0x8c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 17925
 * Status: analysis listing
 */

00556f04 <_ZN13ScriptManager16checkScreenPressEv>:
  556f04:	e59f307c 	ldr	r3, [pc, #124]	; 556f88 <_ZN13ScriptManager16checkScreenPressEv+0x84>
  556f08:	e92d4030 	push	{r4, r5, lr}
  556f0c:	e79f3003 	ldr	r3, [pc, r3]
  556f10:	e1a05000 	mov	r5, r0
  556f14:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  556f18:	e5930000 	ldr	r0, [r3]
  556f1c:	e28d2010 	add	r2, sp, #16	; 0x10
  556f20:	e59f3064 	ldr	r3, [pc, #100]	; 556f8c <_ZN13ScriptManager16checkScreenPressEv+0x88>
  556f24:	e28d1014 	add	r1, sp, #20	; 0x14
  556f28:	e79f3003 	ldr	r3, [pc, r3]
  556f2c:	e5934000 	ldr	r4, [r3]
  556f30:	ebf907cc 	bl	398e68 <_ZNK11Application19GetScreenDimensionsERiS0_>
  556f34:	eddf7a12 	flds	s15, [pc, #72]
  556f38:	ed9d7a05 	flds	s14, [sp, #20]
  556f3c:	edcd7a01 	fsts	s15, [sp, #4]
  556f40:	eeb87ac7 	fsitos	s14, s14
  556f44:	edcd7a00 	fsts	s15, [sp]
  556f48:	eddd7a04 	flds	s15, [sp, #16]
  556f4c:	e1a0100d 	mov	r1, sp
  556f50:	e1a00004 	mov	r0, r4
  556f54:	eef87ae7 	fsitos	s15, s15
  556f58:	ed8d7a02 	fsts	s14, [sp, #8]
  556f5c:	edcd7a03 	fsts	s15, [sp, #12]
  556f60:	e5943000 	ldr	r3, [r4]
  556f64:	e1a0e00f 	mov	lr, pc
  556f68:	e593f030 	ldr	pc, [r3, #48]
  556f6c:	e5c50018 	strb	r0, [r5, #24]
  556f70:	e1a00004 	mov	r0, r4
  556f74:	ebff6187 	bl	52f598 <_ZN15TouchScreenBase5clearEv>
  556f78:	e5d50018 	ldrb	r0, [r5, #24]
  556f7c:	e28dd01c 	add	sp, sp, #28	; 0x1c
  556f80:	e8bd8030 	pop	{r4, r5, pc}
  556f84:	00000000 	.word	0x00000000
  556f88:	00932d78 	.word	0x00932d78
  556f8c:	0092ebd0 	.word	0x0092ebd0
