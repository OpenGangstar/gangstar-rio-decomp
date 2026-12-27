/* _ZN13WeaponManager14toggleFullListER11WeaponInfos
 * WeaponManager::toggleFullList(WeaponInfos&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2879
 * Address: 0x0044b01c  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 2879
 * Status: analysis listing
 */

0044b01c <_ZN13WeaponManager14toggleFullListER11WeaponInfos>:
  44b01c:	e92d4010 	push	{r4, lr}
  44b020:	e5d13128 	ldrb	r3, [r1, #296]
  44b024:	e1a04001 	mov	r4, r1
  44b028:	e3530000 	cmp	r3, #0	; 0x0
  44b02c:	1a000007 	bne	44b050 <_ZN13WeaponManager14toggleFullListER11WeaponInfos+0x34>
  44b030:	e5913124 	ldr	r3, [r1, #292]
  44b034:	e283302c 	add	r3, r3, #44	; 0x2c
  44b038:	e7910103 	ldr	r0, [r1, r3, lsl #2]
  44b03c:	ebfffb36 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  44b040:	e3a03001 	mov	r3, #1	; 0x1
  44b044:	e5c43128 	strb	r3, [r4, #296]
  44b048:	e5840124 	str	r0, [r4, #292]
  44b04c:	e8bd8010 	pop	{r4, pc}
  44b050:	e5911124 	ldr	r1, [r1, #292]
  44b054:	e1a02004 	mov	r2, r4
  44b058:	eb000402 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  44b05c:	ebfffb30 	bl	449d24 <_ZNK6Weapon14getWeaponClassEv>
  44b060:	e3a03000 	mov	r3, #0	; 0x0
  44b064:	e5c43128 	strb	r3, [r4, #296]
  44b068:	e5840124 	str	r0, [r4, #292]
  44b06c:	e8bd8010 	pop	{r4, pc}
