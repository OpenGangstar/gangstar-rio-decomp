/* _ZN22VoodooScrollConsumable3useEv
 * VoodooScrollConsumable::use()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6479
 * Address: 0x004b9a38  Size: 0x80
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:VoodooScrollConsumable
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6479
 * Status: analysis listing
 */

004b9a38 <_ZN22VoodooScrollConsumable3useEv>:
  4b9a38:	e92d4070 	push	{r4, r5, r6, lr}
  4b9a3c:	e24dd030 	sub	sp, sp, #48	; 0x30
  4b9a40:	e1a04000 	mov	r4, r0
  4b9a44:	ebff34f4 	bl	486e1c <_ZN14ConsumableItem7isEmptyEv>
  4b9a48:	e2506000 	subs	r6, r0, #0	; 0x0
  4b9a4c:	1a000014 	bne	4b9aa4 <_ZN22VoodooScrollConsumable3useEv+0x6c>
  4b9a50:	e59f3058 	ldr	r3, [pc, #88]	; 4b9ab0 <_ZN22VoodooScrollConsumable3useEv+0x78>
  4b9a54:	e3a02001 	mov	r2, #1	; 0x1
  4b9a58:	e28d5008 	add	r5, sp, #8	; 0x8
  4b9a5c:	e79f3003 	ldr	r3, [pc, r3]
  4b9a60:	e5c32000 	strb	r2, [r3]
  4b9a64:	eb001b93 	bl	4c08b8 <_ZN8SpawnMgr3GetEv>
  4b9a68:	e594100c 	ldr	r1, [r4, #12]
  4b9a6c:	eb003016 	bl	4c5acc <_ZN8SpawnMgr21spawnAlliedZombiesForEP9Character>
  4b9a70:	ebfb5cae 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4b9a74:	e59f2038 	ldr	r2, [pc, #56]	; 4b9ab4 <_ZN22VoodooScrollConsumable3useEv+0x7c>
  4b9a78:	e1a03006 	mov	r3, r6
  4b9a7c:	eddf7a0a 	flds	s15, [pc, #40]
  4b9a80:	e08f2002 	add	r2, pc, r2
  4b9a84:	edcd7a00 	fsts	s15, [sp]
  4b9a88:	e1a01000 	mov	r1, r0
  4b9a8c:	e1a00005 	mov	r0, r5
  4b9a90:	eb018dc6 	bl	51d1b0 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x22f4>
  4b9a94:	e1a00005 	mov	r0, r5
  4b9a98:	eb117b56 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4b9a9c:	e1a00004 	mov	r0, r4
  4b9aa0:	ebff34be 	bl	486da0 <_ZN14ConsumableItem6subOneEv>
  4b9aa4:	e28dd030 	add	sp, sp, #48	; 0x30
  4b9aa8:	e8bd8070 	pop	{r4, r5, r6, pc}
  4b9aac:	00000000 	.word	0x00000000
  4b9ab0:	009cc0f8 	.word	0x009cc0f8
  4b9ab4:	008815e0 	.word	0x008815e0
