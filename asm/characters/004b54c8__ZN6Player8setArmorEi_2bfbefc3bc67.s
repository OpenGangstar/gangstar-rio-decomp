/* _ZN6Player8setArmorEi
 * Player::setArmor(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36386
 * Address: 0x004b54c8  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 36386
 * Status: analysis listing
 */

004b54c8 <_ZN6Player8setArmorEi>:
  4b54c8:	e92d4070 	push	{r4, r5, r6, lr}
  4b54cc:	e1a05001 	mov	r5, r1
  4b54d0:	e1a04000 	mov	r4, r0
  4b54d4:	ebfb5587 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b54d8:	e309199a 	movw	r1, #39322	; 0x999a
  4b54dc:	e3431f99 	movt	r1, #16281	; 0x3f99
  4b54e0:	e59000d4 	ldr	r0, [r0, #212]
  4b54e4:	ebfdd48b 	bl	42a718 <_ZN5Gauge16setBarWidthScaleEf>
  4b54e8:	ebfb5582 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b54ec:	e3a01001 	mov	r1, #1	; 0x1
  4b54f0:	ebfdbcd5 	bl	42484c <_ZN11CHudManager12pokeArmorBarEb>
  4b54f4:	e58458a4 	str	r5, [r4, #2212]
  4b54f8:	e58458a0 	str	r5, [r4, #2208]
  4b54fc:	e8bd8070 	pop	{r4, r5, r6, pc}
