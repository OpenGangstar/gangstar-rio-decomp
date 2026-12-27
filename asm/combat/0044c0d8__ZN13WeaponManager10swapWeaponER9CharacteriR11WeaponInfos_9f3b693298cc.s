/* _ZN13WeaponManager10swapWeaponER9CharacteriR11WeaponInfos
 * WeaponManager::swapWeapon(Character&, int, WeaponInfos&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19186
 * Address: 0x0044c0d8  Size: 0xec
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 19186
 * Status: analysis listing
 */

0044c0d8 <_ZN13WeaponManager10swapWeaponER9CharacteriR11WeaponInfos>:
  44c0d8:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  44c0dc:	e1a05001 	mov	r5, r1
  44c0e0:	e1a01003 	mov	r1, r3
  44c0e4:	e1a04003 	mov	r4, r3
  44c0e8:	e1a07002 	mov	r7, r2
  44c0ec:	e1a06000 	mov	r6, r0
  44c0f0:	eb000033 	bl	44c1c4 <_ZN13WeaponManager16getCurrentWeaponER11WeaponInfos>
  44c0f4:	e3500000 	cmp	r0, #0	; 0x0
  44c0f8:	0a000000 	beq	44c100 <_ZN13WeaponManager10swapWeaponER9CharacteriR11WeaponInfos+0x28>
  44c0fc:	ebfffb56 	bl	44ae5c <_ZN6Weapon13cleanupWeaponEv>
  44c100:	e5d43128 	ldrb	r3, [r4, #296]
  44c104:	e3530000 	cmp	r3, #0	; 0x0
  44c108:	15847124 	strne	r7, [r4, #292]
  44c10c:	0a000013 	beq	44c160 <_ZN13WeaponManager10swapWeaponER9CharacteriR11WeaponInfos+0x88>
  44c110:	e1a00005 	mov	r0, r5
  44c114:	eb047afa 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  44c118:	e3500000 	cmp	r0, #0	; 0x0
  44c11c:	0a00000a 	beq	44c14c <_ZN13WeaponManager10swapWeaponER9CharacteriR11WeaponInfos+0x74>
  44c120:	e5953884 	ldr	r3, [r5, #2180]
  44c124:	e3530000 	cmp	r3, #0	; 0x0
  44c128:	0a000007 	beq	44c14c <_ZN13WeaponManager10swapWeaponER9CharacteriR11WeaponInfos+0x74>
  44c12c:	e30038b8 	movw	r3, #2232	; 0x8b8
  44c130:	e3a00c01 	mov	r0, #256	; 0x100
  44c134:	e3a01000 	mov	r1, #0	; 0x0
  44c138:	e18580d3 	ldrd	r8, [r5, r3]
  44c13c:	e0082000 	and	r2, r8, r0
  44c140:	e0093001 	and	r3, r9, r1
  44c144:	e3520c01 	cmp	r2, #256	; 0x100
  44c148:	0a00000b 	beq	44c17c <_ZN13WeaponManager10swapWeaponER9CharacteriR11WeaponInfos+0xa4>
  44c14c:	e1a00006 	mov	r0, r6
  44c150:	e1a01005 	mov	r1, r5
  44c154:	e1a02004 	mov	r2, r4
  44c158:	e8bd47f0 	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
  44c15c:	eaffff95 	b	44bfb8 <_ZN13WeaponManager10swapWeaponER9CharacterR11WeaponInfos>
  44c160:	e1a01007 	mov	r1, r7
  44c164:	e1a02004 	mov	r2, r4
  44c168:	e1a00006 	mov	r0, r6
  44c16c:	ebffffbd 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  44c170:	ebfff6eb 	bl	449d24 <_ZNK6Weapon14getWeaponClassEv>
  44c174:	e5840124 	str	r0, [r4, #292]
  44c178:	eaffffe4 	b	44c110 <_ZN13WeaponManager10swapWeaponER9CharacteriR11WeaponInfos+0x38>
  44c17c:	e3530000 	cmp	r3, #0	; 0x0
  44c180:	1afffff1 	bne	44c14c <_ZN13WeaponManager10swapWeaponER9CharacteriR11WeaponInfos+0x74>
  44c184:	e1a01007 	mov	r1, r7
  44c188:	e1a02004 	mov	r2, r4
  44c18c:	e1a00006 	mov	r0, r6
  44c190:	ebffffb4 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  44c194:	e1a01005 	mov	r1, r5
  44c198:	e1a02000 	mov	r2, r0
  44c19c:	e1a00006 	mov	r0, r6
  44c1a0:	eb0001ca 	bl	44c8d0 <_ZN13WeaponManager14isWeaponUsableER9CharacterP6Weapon>
  44c1a4:	e3500000 	cmp	r0, #0	; 0x0
  44c1a8:	0affffe7 	beq	44c14c <_ZN13WeaponManager10swapWeaponER9CharacteriR11WeaponInfos+0x74>
  44c1ac:	e1a01007 	mov	r1, r7
  44c1b0:	e1a00006 	mov	r0, r6
  44c1b4:	e1a02004 	mov	r2, r4
  44c1b8:	ebffffaa 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  44c1bc:	e5840130 	str	r0, [r4, #304]
  44c1c0:	eaffffe1 	b	44c14c <_ZN13WeaponManager10swapWeaponER9CharacteriR11WeaponInfos+0x74>
