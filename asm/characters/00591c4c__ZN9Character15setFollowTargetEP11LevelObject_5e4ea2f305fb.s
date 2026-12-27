/* _ZN9Character15setFollowTargetEP11LevelObject
 * Character::setFollowTarget(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12836
 * Address: 0x00591c4c  Size: 0xc8
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 12836
 * Status: analysis listing
 */

00591c4c <_ZN9Character15setFollowTargetEP11LevelObject>:
  591c4c:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  591c50:	e1a05001 	mov	r5, r1
  591c54:	e1a04000 	mov	r4, r0
  591c58:	ebf8e76f 	bl	3cba1c <_ZNK11LevelObject7isActorEv>
  591c5c:	e59f60a8 	ldr	r6, [pc, #168]	; 591d0c <_ZN9Character15setFollowTargetEP11LevelObject+0xc0>
  591c60:	e08f6006 	add	r6, pc, r6
  591c64:	e3500000 	cmp	r0, #0	; 0x0
  591c68:	1a000006 	bne	591c88 <_ZN9Character15setFollowTargetEP11LevelObject+0x3c>
  591c6c:	e59f709c 	ldr	r7, [pc, #156]	; 591d10 <_ZN9Character15setFollowTargetEP11LevelObject+0xc4>
  591c70:	e7968007 	ldr	r8, [r6, r7]
  591c74:	e5983000 	ldr	r3, [r8]
  591c78:	e1530005 	cmp	r3, r5
  591c7c:	0a00001b 	beq	591cf0 <_ZN9Character15setFollowTargetEP11LevelObject+0xa4>
  591c80:	e3550000 	cmp	r5, #0	; 0x0
  591c84:	0a000011 	beq	591cd0 <_ZN9Character15setFollowTargetEP11LevelObject+0x84>
  591c88:	e1a00004 	mov	r0, r4
  591c8c:	e3a01000 	mov	r1, #0	; 0x0
  591c90:	e5845850 	str	r5, [r4, #2128]
  591c94:	ebff8f6d 	bl	575a50 <_ZN9Character16aiSetDestinationEP11LevelObject>
  591c98:	e5943850 	ldr	r3, [r4, #2128]
  591c9c:	e3530000 	cmp	r3, #0	; 0x0
  591ca0:	e30038b8 	movw	r3, #2232	; 0x8b8
  591ca4:	13a06401 	movne	r6, #16777216	; 0x1000000
  591ca8:	13a07000 	movne	r7, #0	; 0x0
  591cac:	e18480d3 	ldrd	r8, [r4, r3]
  591cb0:	03e06401 	mvneq	r6, #16777216	; 0x1000000
  591cb4:	03e07000 	mvneq	r7, #0	; 0x0
  591cb8:	11880006 	orrne	r0, r8, r6
  591cbc:	11891007 	orrne	r1, r9, r7
  591cc0:	00080006 	andeq	r0, r8, r6
  591cc4:	00091007 	andeq	r1, r9, r7
  591cc8:	e18400f3 	strd	r0, [r4, r3]
  591ccc:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  591cd0:	e7963007 	ldr	r3, [r6, r7]
  591cd4:	e5940850 	ldr	r0, [r4, #2128]
  591cd8:	e5933000 	ldr	r3, [r3]
  591cdc:	e1500003 	cmp	r0, r3
  591ce0:	1affffe8 	bne	591c88 <_ZN9Character15setFollowTargetEP11LevelObject+0x3c>
  591ce4:	e1a01004 	mov	r1, r4
  591ce8:	ebfc98f8 	bl	4b80d0 <_ZN6Player14removeFollowerEP9Character>
  591cec:	eaffffe5 	b	591c88 <_ZN9Character15setFollowTargetEP11LevelObject+0x3c>
  591cf0:	ebf89e31 	bl	3b95bc <_ZN9GS3DStuff8isInGameEv>
  591cf4:	e3500000 	cmp	r0, #0	; 0x0
  591cf8:	0affffe0 	beq	591c80 <_ZN9Character15setFollowTargetEP11LevelObject+0x34>
  591cfc:	e5980000 	ldr	r0, [r8]
  591d00:	e1a01004 	mov	r1, r4
  591d04:	ebfc9821 	bl	4b7d90 <_ZN6Player11addFollowerEP9Character>
  591d08:	eaffffde 	b	591c88 <_ZN9Character15setFollowTargetEP11LevelObject+0x3c>
  591d0c:	008f3844 	.word	0x008f3844
  591d10:	00003748 	.word	0x00003748
