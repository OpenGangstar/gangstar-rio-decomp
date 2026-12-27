/* _Z15buyUnlockClothsb
 * buyUnlockCloths(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32580
 * Address: 0x003ba9c8  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:buyUnlockCloths
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32580
 * Status: analysis listing
 */

003ba9c8 <_Z15buyUnlockClothsb>:
  3ba9c8:	e59f2014 	ldr	r2, [pc, #20]	; 3ba9e4 <_Z15buyUnlockClothsb+0x1c>
  3ba9cc:	e3073aec 	movw	r3, #31468	; 0x7aec
  3ba9d0:	e3403001 	movt	r3, #1	; 0x1
  3ba9d4:	e79f2002 	ldr	r2, [pc, r2]
  3ba9d8:	e5922000 	ldr	r2, [r2]
  3ba9dc:	e7920003 	ldr	r0, [r2, r3]
  3ba9e0:	ea00ba6a 	b	3e9390 <_ZN15ShopItemManager15UnlockAllClothsEv>
  3ba9e4:	00acf2b0 	.word	0x00acf2b0
