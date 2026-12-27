/* _ZN13WeaponManagerD2Ev
 * WeaponManager::~WeaponManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4707
 * Address: 0x0044bc54  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 4707
 * Status: analysis listing
 */

0044bc54 <_ZN13WeaponManagerD2Ev>:
  44bc54:	e92d4010 	push	{r4, lr}
  44bc58:	e1a04000 	mov	r4, r0
  44bc5c:	eb0003e0 	bl	44cbe4 <_ZN13WeaponManager20deleteWeaponInfoPoolEv>
  44bc60:	e5940000 	ldr	r0, [r4]
  44bc64:	e3500000 	cmp	r0, #0	; 0x0
  44bc68:	0a000001 	beq	44bc74 <_ZN13WeaponManagerD2Ev+0x20>
  44bc6c:	e3a01000 	mov	r1, #0	; 0x0
  44bc70:	ebfd01c2 	bl	38c380 <_Z10CustomFreePvi>
  44bc74:	e1a00004 	mov	r0, r4
  44bc78:	e8bd8010 	pop	{r4, pc}
