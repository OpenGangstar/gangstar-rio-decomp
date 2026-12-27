/* _ZN6Weapon17startGrenadeTimerEv
 * Weapon::startGrenadeTimer()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28620
 * Address: 0x004471fc  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28620
 * Status: analysis listing
 */

004471fc <_ZN6Weapon17startGrenadeTimerEv>:
  4471fc:	e92d4010 	push	{r4, lr}
  447200:	e1a04000 	mov	r4, r0
  447204:	eb000ac4 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  447208:	e350001c 	cmp	r0, #28	; 0x1c
  44720c:	18bd8010 	popne	{r4, pc}
  447210:	e5940100 	ldr	r0, [r4, #256]
  447214:	e3500000 	cmp	r0, #0	; 0x0
  447218:	08bd8010 	popeq	{r4, pc}
  44721c:	e8bd4010 	pop	{r4, lr}
  447220:	eafff78a 	b	445050 <_ZN10Projectile14startFuseTimerEv>
