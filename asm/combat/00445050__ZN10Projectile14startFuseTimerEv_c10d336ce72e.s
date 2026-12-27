/* _ZN10Projectile14startFuseTimerEv
 * Projectile::startFuseTimer()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5203
 * Address: 0x00445050  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Projectile; source candidate from embedded path
 * Source file candidate: Projectile.cpp
 * Section: .text
 * Alias symbol indices: 5203
 * Status: analysis listing
 */

00445050 <_ZN10Projectile14startFuseTimerEv>:
  445050:	e59f2034 	ldr	r2, [pc, #52]	; 44508c <_ZN10Projectile14startFuseTimerEv+0x3c>
  445054:	e3073abc 	movw	r3, #31420	; 0x7abc
  445058:	e92d4010 	push	{r4, lr}
  44505c:	e79f2002 	ldr	r2, [pc, r2]
  445060:	e3403001 	movt	r3, #1	; 0x1
  445064:	e1a04000 	mov	r4, r0
  445068:	e5922000 	ldr	r2, [r2]
  44506c:	e7923003 	ldr	r3, [r2, r3]
  445070:	e593301c 	ldr	r3, [r3, #28]
  445074:	e1a00003 	mov	r0, r3
  445078:	e5933000 	ldr	r3, [r3]
  44507c:	e1a0e00f 	mov	lr, pc
  445080:	e593f010 	ldr	pc, [r3, #16]
  445084:	e5840098 	str	r0, [r4, #152]
  445088:	e8bd8010 	pop	{r4, pc}
  44508c:	00a44c28 	.word	0x00a44c28
