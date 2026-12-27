/* _ZN13WeaponManagerD1Ev
 * WeaponManager::~WeaponManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12135
 * Address: 0x0044bc7c  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 12135
 * Status: analysis listing
 */

0044bc7c <_ZN13WeaponManagerD1Ev>:
  44bc7c:	e92d4010 	push	{r4, lr}
  44bc80:	e1a04000 	mov	r4, r0
  44bc84:	eb0003d6 	bl	44cbe4 <_ZN13WeaponManager20deleteWeaponInfoPoolEv>
  44bc88:	e5940000 	ldr	r0, [r4]
  44bc8c:	e3500000 	cmp	r0, #0	; 0x0
  44bc90:	0a000001 	beq	44bc9c <_ZN13WeaponManagerD1Ev+0x20>
  44bc94:	e3a01000 	mov	r1, #0	; 0x0
  44bc98:	ebfd01b8 	bl	38c380 <_Z10CustomFreePvi>
  44bc9c:	e1a00004 	mov	r0, r4
  44bca0:	e8bd8010 	pop	{r4, pc}
