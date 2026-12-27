/* _ZN6Player9addHealthEib
 * Player::addHealth(int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24211
 * Address: 0x004b5434  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 24211
 * Status: analysis listing
 */

004b5434 <_ZN6Player9addHealthEib>:
  4b5434:	e92d4070 	push	{r4, r5, r6, lr}
  4b5438:	e1a04001 	mov	r4, r1
  4b543c:	e1a06002 	mov	r6, r2
  4b5440:	e1a05000 	mov	r5, r0
  4b5444:	ebfb55ab 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b5448:	e3a01001 	mov	r1, #1	; 0x1
  4b544c:	ebfdbcd2 	bl	42479c <_ZN11CHudManager13pokeHealthBarEb>
  4b5450:	e1a00005 	mov	r0, r5
  4b5454:	e1a01004 	mov	r1, r4
  4b5458:	e1a02006 	mov	r2, r6
  4b545c:	e8bd4070 	pop	{r4, r5, r6, lr}
  4b5460:	ea036b19 	b	5900cc <_ZN9Character9addHealthEib>
