/* _ZN13WeaponManager16initCarryingListER11WeaponInfos
 * WeaponManager::initCarryingList(WeaponInfos&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4929
 * Address: 0x0044b80c  Size: 0x8c
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 4929
 * Status: analysis listing
 */

0044b80c <_ZN13WeaponManager16initCarryingListER11WeaponInfos>:
  44b80c:	e92d4070 	push	{r4, r5, r6, lr}
  44b810:	e1a04001 	mov	r4, r1
  44b814:	e1a06000 	mov	r6, r0
  44b818:	e3a05000 	mov	r5, #0	; 0x0
  44b81c:	ebffffe8 	bl	44b7c4 <_ZN13WeaponManager11initWeaponsER11WeaponInfos>
  44b820:	e3a01001 	mov	r1, #1	; 0x1
  44b824:	e1a02004 	mov	r2, r4
  44b828:	e58450b0 	str	r5, [r4, #176]
  44b82c:	e58450b4 	str	r5, [r4, #180]
  44b830:	e1a00006 	mov	r0, r6
  44b834:	e58450b8 	str	r5, [r4, #184]
  44b838:	e58450bc 	str	r5, [r4, #188]
  44b83c:	e58450c0 	str	r5, [r4, #192]
  44b840:	e58450c4 	str	r5, [r4, #196]
  44b844:	eb000207 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  44b848:	ebfff9e8 	bl	449ff0 <_ZN6Weapon6unlockEv>
  44b84c:	e1a02004 	mov	r2, r4
  44b850:	e3a01001 	mov	r1, #1	; 0x1
  44b854:	e1a00006 	mov	r0, r6
  44b858:	eb000202 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  44b85c:	e1a01004 	mov	r1, r4
  44b860:	e58400b0 	str	r0, [r4, #176]
  44b864:	e1a00006 	mov	r0, r6
  44b868:	eb00001b 	bl	44b8dc <_ZN13WeaponManager6encodeER11WeaponInfos>
  44b86c:	e28430c4 	add	r3, r4, #196	; 0xc4
  44b870:	e1a02005 	mov	r2, r5
  44b874:	e2855001 	add	r5, r5, #1	; 0x1
  44b878:	e5a32004 	str	r2, [r3, #4]!
  44b87c:	e3550017 	cmp	r5, #23	; 0x17
  44b880:	1afffffb 	bne	44b874 <_ZN13WeaponManager16initCarryingListER11WeaponInfos+0x68>
  44b884:	e5d43128 	ldrb	r3, [r4, #296]
  44b888:	e5c42129 	strb	r2, [r4, #297]
  44b88c:	e5842130 	str	r2, [r4, #304]
  44b890:	e5843124 	str	r3, [r4, #292]
  44b894:	e8bd8070 	pop	{r4, r5, r6, pc}
