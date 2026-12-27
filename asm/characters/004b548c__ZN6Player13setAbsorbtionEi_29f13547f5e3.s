/* _ZN6Player13setAbsorbtionEi
 * Player::setAbsorbtion(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33365
 * Address: 0x004b548c  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 33365
 * Status: analysis listing
 */

004b548c <_ZN6Player13setAbsorbtionEi>:
  4b548c:	e92d4070 	push	{r4, r5, r6, lr}
  4b5490:	e1a04000 	mov	r4, r0
  4b5494:	e1a05001 	mov	r5, r1
  4b5498:	ebfb5596 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b549c:	e3a015fe 	mov	r1, #1065353216	; 0x3f800000
  4b54a0:	e59000d0 	ldr	r0, [r0, #208]
  4b54a4:	ebfdd49b 	bl	42a718 <_ZN5Gauge16setBarWidthScaleEf>
  4b54a8:	ebfb5592 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b54ac:	e3a01001 	mov	r1, #1	; 0x1
  4b54b0:	ebfdbccf 	bl	4247f4 <_ZN11CHudManager17pokeAbsorbtionBarEb>
  4b54b4:	e58458ac 	str	r5, [r4, #2220]
  4b54b8:	e58458a8 	str	r5, [r4, #2216]
  4b54bc:	e1a00004 	mov	r0, r4
  4b54c0:	e8bd4070 	pop	{r4, r5, r6, lr}
  4b54c4:	ea02ffc7 	b	5753e8 <_ZN9Character22triggerShieldParticlesEv>
