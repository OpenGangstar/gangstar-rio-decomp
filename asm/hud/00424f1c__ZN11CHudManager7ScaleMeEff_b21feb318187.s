/* _ZN11CHudManager7ScaleMeEff
 * CHudManager::ScaleMe(float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26485
 * Address: 0x00424f1c  Size: 0x84
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 26485
 * Status: analysis listing
 */

00424f1c <_ZN11CHudManager7ScaleMeEff>:
  424f1c:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  424f20:	e24dd04c 	sub	sp, sp, #76	; 0x4c
  424f24:	e3a05000 	mov	r5, #0	; 0x0
  424f28:	e28d6004 	add	r6, sp, #4	; 0x4
  424f2c:	e3a07040 	mov	r7, #64	; 0x40
  424f30:	e1a04000 	mov	r4, r0
  424f34:	e5801028 	str	r1, [r0, #40]
  424f38:	e1a01005 	mov	r1, r5
  424f3c:	e580202c 	str	r2, [r0, #44]
  424f40:	e1a02007 	mov	r2, r7
  424f44:	e1a00006 	mov	r0, r6
  424f48:	ebfd2f08 	bl	370b70 <_ZN3glf11GlobalsBaseD1Ev-0x9d8>
  424f4c:	e1a02007 	mov	r2, r7
  424f50:	e1a01005 	mov	r1, r5
  424f54:	e1a00006 	mov	r0, r6
  424f58:	ebfd2f04 	bl	370b70 <_ZN3glf11GlobalsBaseD1Ev-0x9d8>
  424f5c:	eef77a00 	fconsts	s15, #112
  424f60:	e59f3034 	ldr	r3, [pc, #52]	; 424f9c <_ZN11CHudManager7ScaleMeEff+0x80>
  424f64:	e1a01006 	mov	r1, r6
  424f68:	e3a02041 	mov	r2, #65	; 0x41
  424f6c:	e5cd5044 	strb	r5, [sp, #68]
  424f70:	e79f0003 	ldr	r0, [pc, r3]
  424f74:	edcd7a10 	fsts	s15, [sp, #64]
  424f78:	edd47a0c 	flds	s15, [r4, #48]
  424f7c:	edcd7a0b 	fsts	s15, [sp, #44]
  424f80:	edd47a0a 	flds	s15, [r4, #40]
  424f84:	edcd7a01 	fsts	s15, [sp, #4]
  424f88:	edd47a0b 	flds	s15, [r4, #44]
  424f8c:	edcd7a06 	fsts	s15, [sp, #24]
  424f90:	ebfd3007 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  424f94:	e28dd04c 	add	sp, sp, #76	; 0x4c
  424f98:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  424f9c:	00a61ab8 	.word	0x00a61ab8
