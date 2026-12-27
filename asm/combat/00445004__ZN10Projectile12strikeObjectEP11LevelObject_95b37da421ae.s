/* _ZN10Projectile12strikeObjectEP11LevelObject
 * Projectile::strikeObject(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10476
 * Address: 0x00445004  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Projectile; source candidate from embedded path
 * Source file candidate: Projectile.cpp
 * Section: .text
 * Alias symbol indices: 10476
 * Status: analysis listing
 */

00445004 <_ZN10Projectile12strikeObjectEP11LevelObject>:
  445004:	e52de004 	push	{lr}		; (str lr, [sp, #-4]!)
  445008:	e251c000 	subs	ip, r1, #0	; 0x0
  44500c:	e5902008 	ldr	r2, [r0, #8]
  445010:	e24dd00c 	sub	sp, sp, #12	; 0xc
  445014:	e1a03000 	mov	r3, r0
  445018:	e3822010 	orr	r2, r2, #16	; 0x10
  44501c:	e5802008 	str	r2, [r0, #8]
  445020:	0a000008 	beq	445048 <_ZN10Projectile12strikeObjectEP11LevelObject+0x44>
  445024:	e590e050 	ldr	lr, [r0, #80]
  445028:	e3a02001 	mov	r2, #1	; 0x1
  44502c:	e593107c 	ldr	r1, [r3, #124]
  445030:	e1a0000c 	mov	r0, ip
  445034:	e5933074 	ldr	r3, [r3, #116]
  445038:	e59cc000 	ldr	ip, [ip]
  44503c:	e58de000 	str	lr, [sp]
  445040:	e1a0e00f 	mov	lr, pc
  445044:	e59cf0d0 	ldr	pc, [ip, #208]
  445048:	e28dd00c 	add	sp, sp, #12	; 0xc
  44504c:	e8bd8000 	pop	{pc}
