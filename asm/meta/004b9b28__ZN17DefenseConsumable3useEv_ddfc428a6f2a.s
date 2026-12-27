/* _ZN17DefenseConsumable3useEv
 * DefenseConsumable::use()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29803
 * Address: 0x004b9b28  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:DefenseConsumable
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29803
 * Status: analysis listing
 */

004b9b28 <_ZN17DefenseConsumable3useEv>:
  4b9b28:	e92d4030 	push	{r4, r5, lr}
  4b9b2c:	e24dd034 	sub	sp, sp, #52	; 0x34
  4b9b30:	e1a04000 	mov	r4, r0
  4b9b34:	ebff34b8 	bl	486e1c <_ZN14ConsumableItem7isEmptyEv>
  4b9b38:	e3500000 	cmp	r0, #0	; 0x0
  4b9b3c:	1a000013 	bne	4b9b90 <_ZN17DefenseConsumable3useEv+0x68>
  4b9b40:	e594000c 	ldr	r0, [r4, #12]
  4b9b44:	e59038ac 	ldr	r3, [r0, #2220]
  4b9b48:	e3530000 	cmp	r3, #0	; 0x0
  4b9b4c:	1a000011 	bne	4b9b98 <_ZN17DefenseConsumable3useEv+0x70>
  4b9b50:	e3a01f4b 	mov	r1, #300	; 0x12c
  4b9b54:	e28d5008 	add	r5, sp, #8	; 0x8
  4b9b58:	ebffee4b 	bl	4b548c <_ZN6Player13setAbsorbtionEi>
  4b9b5c:	ebfb5c73 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4b9b60:	e59f2044 	ldr	r2, [pc, #68]	; 4b9bac <_ZN17DefenseConsumable3useEv+0x84>
  4b9b64:	e3a03000 	mov	r3, #0	; 0x0
  4b9b68:	eddf7a0e 	flds	s15, [pc, #56]
  4b9b6c:	e08f2002 	add	r2, pc, r2
  4b9b70:	edcd7a00 	fsts	s15, [sp]
  4b9b74:	e1a01000 	mov	r1, r0
  4b9b78:	e1a00005 	mov	r0, r5
  4b9b7c:	eb018d8b 	bl	51d1b0 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x22f4>
  4b9b80:	e1a00005 	mov	r0, r5
  4b9b84:	eb117b1b 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4b9b88:	e1a00004 	mov	r0, r4
  4b9b8c:	ebff3483 	bl	486da0 <_ZN14ConsumableItem6subOneEv>
  4b9b90:	e28dd034 	add	sp, sp, #52	; 0x34
  4b9b94:	e8bd8030 	pop	{r4, r5, pc}
  4b9b98:	e59028a8 	ldr	r2, [r0, #2216]
  4b9b9c:	e1530002 	cmp	r3, r2
  4b9ba0:	dafffffa 	ble	4b9b90 <_ZN17DefenseConsumable3useEv+0x68>
  4b9ba4:	eaffffe9 	b	4b9b50 <_ZN17DefenseConsumable3useEv+0x28>
  4b9ba8:	00000000 	.word	0x00000000
  4b9bac:	00881508 	.word	0x00881508
