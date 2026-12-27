/* _ZN6Player14addPhotoTargetEP11LevelObject
 * Player::addPhotoTarget(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36028
 * Address: 0x004b5b68  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 36028
 * Status: analysis listing
 */

004b5b68 <_ZN6Player14addPhotoTargetEP11LevelObject>:
  4b5b68:	e52de004 	push	{lr}		; (str lr, [sp, #-4]!)
  4b5b6c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  4b5b70:	e28d3008 	add	r3, sp, #8	; 0x8
  4b5b74:	e2800d32 	add	r0, r0, #3200	; 0xc80
  4b5b78:	e280000c 	add	r0, r0, #12	; 0xc
  4b5b7c:	e5231004 	str	r1, [r3, #-4]!
  4b5b80:	e1a01003 	mov	r1, r3
  4b5b84:	ebff5c36 	bl	48cc64 <_ZNSt6vectorIP11LevelObject13GameAllocatorIS1_EE9push_backERKS1_>
  4b5b88:	e28dd00c 	add	sp, sp, #12	; 0xc
  4b5b8c:	e8bd8000 	pop	{pc}
