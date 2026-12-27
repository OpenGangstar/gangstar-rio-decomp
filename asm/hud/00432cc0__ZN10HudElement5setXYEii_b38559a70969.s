/* _ZN10HudElement5setXYEii
 * HudElement::setXY(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4691
 * Address: 0x00432cc0  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudElement
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4691
 * Status: analysis listing
 */

00432cc0 <_ZN10HudElement5setXYEii>:
  432cc0:	edd07a16 	flds	s15, [r0, #88]
  432cc4:	edd06a19 	flds	s13, [r0, #100]
  432cc8:	ed907a18 	flds	s14, [r0, #96]
  432ccc:	ee377a67 	fsubs	s14, s14, s15
  432cd0:	edd07a17 	flds	s15, [r0, #92]
  432cd4:	e5903020 	ldr	r3, [r0, #32]
  432cd8:	e590c01c 	ldr	ip, [r0, #28]
  432cdc:	e0633002 	rsb	r3, r3, r2
  432ce0:	e5803018 	str	r3, [r0, #24]
  432ce4:	e06cc001 	rsb	ip, ip, r1
  432ce8:	e580c014 	str	ip, [r0, #20]
  432cec:	ee767ae7 	fsubs	s15, s13, s15
  432cf0:	ee061a90 	fmsr	s13, r1
  432cf4:	eebd7ac7 	ftosizs	s14, s14
  432cf8:	eefd7ae7 	ftosizs	s15, s15
  432cfc:	ee173a10 	fmrs	r3, s14
  432d00:	e0813003 	add	r3, r1, r3
  432d04:	ee073a10 	fmsr	s14, r3
  432d08:	ee173a90 	fmrs	r3, s15
  432d0c:	eeb87ac7 	fsitos	s14, s14
  432d10:	e0823003 	add	r3, r2, r3
  432d14:	ee073a90 	fmsr	s15, r3
  432d18:	eef87ae7 	fsitos	s15, s15
  432d1c:	ed807a18 	fsts	s14, [r0, #96]
  432d20:	edc07a19 	fsts	s15, [r0, #100]
  432d24:	eeb87ae6 	fsitos	s14, s13
  432d28:	ee062a90 	fmsr	s13, r2
  432d2c:	eef87ae6 	fsitos	s15, s13
  432d30:	ed807a16 	fsts	s14, [r0, #88]
  432d34:	edc07a17 	fsts	s15, [r0, #92]
  432d38:	e12fff1e 	bx	lr
