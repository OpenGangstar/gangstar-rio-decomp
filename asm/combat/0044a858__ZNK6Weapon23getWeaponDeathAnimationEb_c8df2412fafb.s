/* _ZNK6Weapon23getWeaponDeathAnimationEb
 * Weapon::getWeaponDeathAnimation(bool) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23050
 * Address: 0x0044a858  Size: 0x16c
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23050
 * Status: analysis listing
 */

0044a858 <_ZNK6Weapon23getWeaponDeathAnimationEb>:
  44a858:	e3510000 	cmp	r1, #0	; 0x0
  44a85c:	e92d4010 	push	{r4, lr}
  44a860:	1a000028 	bne	44a908 <_ZNK6Weapon23getWeaponDeathAnimationEb+0xb0>
  44a864:	ebfffd2c 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  44a868:	e2400008 	sub	r0, r0, #8	; 0x8
  44a86c:	e3500023 	cmp	r0, #35	; 0x23
  44a870:	908ff100 	addls	pc, pc, r0, lsl #2
  44a874:	ea000027 	b	44a918 <_ZNK6Weapon23getWeaponDeathAnimationEb+0xc0>
  44a878:	ea00002c 	b	44a930 <_ZNK6Weapon23getWeaponDeathAnimationEb+0xd8>
  44a87c:	ea00002b 	b	44a930 <_ZNK6Weapon23getWeaponDeathAnimationEb+0xd8>
  44a880:	ea00002a 	b	44a930 <_ZNK6Weapon23getWeaponDeathAnimationEb+0xd8>
  44a884:	ea000029 	b	44a930 <_ZNK6Weapon23getWeaponDeathAnimationEb+0xd8>
  44a888:	ea000028 	b	44a930 <_ZNK6Weapon23getWeaponDeathAnimationEb+0xd8>
  44a88c:	ea000027 	b	44a930 <_ZNK6Weapon23getWeaponDeathAnimationEb+0xd8>
  44a890:	ea000026 	b	44a930 <_ZNK6Weapon23getWeaponDeathAnimationEb+0xd8>
  44a894:	ea000025 	b	44a930 <_ZNK6Weapon23getWeaponDeathAnimationEb+0xd8>
  44a898:	ea000024 	b	44a930 <_ZNK6Weapon23getWeaponDeathAnimationEb+0xd8>
  44a89c:	ea000023 	b	44a930 <_ZNK6Weapon23getWeaponDeathAnimationEb+0xd8>
  44a8a0:	ea000022 	b	44a930 <_ZNK6Weapon23getWeaponDeathAnimationEb+0xd8>
  44a8a4:	ea00002a 	b	44a954 <_ZNK6Weapon23getWeaponDeathAnimationEb+0xfc>
  44a8a8:	ea000029 	b	44a954 <_ZNK6Weapon23getWeaponDeathAnimationEb+0xfc>
  44a8ac:	ea000028 	b	44a954 <_ZNK6Weapon23getWeaponDeathAnimationEb+0xfc>
  44a8b0:	ea00001e 	b	44a930 <_ZNK6Weapon23getWeaponDeathAnimationEb+0xd8>
  44a8b4:	ea00001d 	b	44a930 <_ZNK6Weapon23getWeaponDeathAnimationEb+0xd8>
  44a8b8:	ea00001c 	b	44a930 <_ZNK6Weapon23getWeaponDeathAnimationEb+0xd8>
  44a8bc:	ea00001b 	b	44a930 <_ZNK6Weapon23getWeaponDeathAnimationEb+0xd8>
  44a8c0:	ea00002c 	b	44a978 <_ZNK6Weapon23getWeaponDeathAnimationEb+0x120>
  44a8c4:	ea000019 	b	44a930 <_ZNK6Weapon23getWeaponDeathAnimationEb+0xd8>
  44a8c8:	ea000021 	b	44a954 <_ZNK6Weapon23getWeaponDeathAnimationEb+0xfc>
  44a8cc:	ea000020 	b	44a954 <_ZNK6Weapon23getWeaponDeathAnimationEb+0xfc>
  44a8d0:	ea00001f 	b	44a954 <_ZNK6Weapon23getWeaponDeathAnimationEb+0xfc>
  44a8d4:	ea00001e 	b	44a954 <_ZNK6Weapon23getWeaponDeathAnimationEb+0xfc>
  44a8d8:	ea00002f 	b	44a99c <_ZNK6Weapon23getWeaponDeathAnimationEb+0x144>
  44a8dc:	ea00001c 	b	44a954 <_ZNK6Weapon23getWeaponDeathAnimationEb+0xfc>
  44a8e0:	ea00001b 	b	44a954 <_ZNK6Weapon23getWeaponDeathAnimationEb+0xfc>
  44a8e4:	ea00002c 	b	44a99c <_ZNK6Weapon23getWeaponDeathAnimationEb+0x144>
  44a8e8:	ea00002b 	b	44a99c <_ZNK6Weapon23getWeaponDeathAnimationEb+0x144>
  44a8ec:	ea00002a 	b	44a99c <_ZNK6Weapon23getWeaponDeathAnimationEb+0x144>
  44a8f0:	ea000029 	b	44a99c <_ZNK6Weapon23getWeaponDeathAnimationEb+0x144>
  44a8f4:	ea000028 	b	44a99c <_ZNK6Weapon23getWeaponDeathAnimationEb+0x144>
  44a8f8:	ea000015 	b	44a954 <_ZNK6Weapon23getWeaponDeathAnimationEb+0xfc>
  44a8fc:	ea000014 	b	44a954 <_ZNK6Weapon23getWeaponDeathAnimationEb+0xfc>
  44a900:	ea000013 	b	44a954 <_ZNK6Weapon23getWeaponDeathAnimationEb+0xfc>
  44a904:	ea000024 	b	44a99c <_ZNK6Weapon23getWeaponDeathAnimationEb+0x144>
  44a908:	ebfffd03 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  44a90c:	e2400013 	sub	r0, r0, #19	; 0x13
  44a910:	e350000c 	cmp	r0, #12	; 0xc
  44a914:	9a000001 	bls	44a920 <_ZNK6Weapon23getWeaponDeathAnimationEb+0xc8>
  44a918:	e3a00057 	mov	r0, #87	; 0x57
  44a91c:	e8bd8010 	pop	{r4, pc}
  44a920:	e59f3098 	ldr	r3, [pc, #152]	; 44a9c0 <_ZNK6Weapon23getWeaponDeathAnimationEb+0x168>
  44a924:	e08f3003 	add	r3, pc, r3
  44a928:	e7930100 	ldr	r0, [r3, r0, lsl #2]
  44a92c:	e8bd8010 	pop	{r4, pc}
  44a930:	ebfc9aec 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  44a934:	e3053556 	movw	r3, #21846	; 0x5556
  44a938:	e3453555 	movt	r3, #21845	; 0x5555
  44a93c:	e0c32093 	smull	r2, r3, r3, r0
  44a940:	e0433fc0 	sub	r3, r3, r0, asr #31
  44a944:	e0833083 	add	r3, r3, r3, lsl #1
  44a948:	e0630000 	rsb	r0, r3, r0
  44a94c:	e28000e4 	add	r0, r0, #228	; 0xe4
  44a950:	e8bd8010 	pop	{r4, pc}
  44a954:	ebfc9ae3 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  44a958:	e3053556 	movw	r3, #21846	; 0x5556
  44a95c:	e3453555 	movt	r3, #21845	; 0x5555
  44a960:	e0c32093 	smull	r2, r3, r3, r0
  44a964:	e0433fc0 	sub	r3, r3, r0, asr #31
  44a968:	e0833083 	add	r3, r3, r3, lsl #1
  44a96c:	e0630000 	rsb	r0, r3, r0
  44a970:	e28000de 	add	r0, r0, #222	; 0xde
  44a974:	e8bd8010 	pop	{r4, pc}
  44a978:	ebfc9ada 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  44a97c:	e3053556 	movw	r3, #21846	; 0x5556
  44a980:	e3453555 	movt	r3, #21845	; 0x5555
  44a984:	e0c32093 	smull	r2, r3, r3, r0
  44a988:	e0433fc0 	sub	r3, r3, r0, asr #31
  44a98c:	e0833083 	add	r3, r3, r3, lsl #1
  44a990:	e0630000 	rsb	r0, r3, r0
  44a994:	e28000e8 	add	r0, r0, #232	; 0xe8
  44a998:	e8bd8010 	pop	{r4, pc}
  44a99c:	ebfc9ad1 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  44a9a0:	e3053556 	movw	r3, #21846	; 0x5556
  44a9a4:	e3453555 	movt	r3, #21845	; 0x5555
  44a9a8:	e0c32093 	smull	r2, r3, r3, r0
  44a9ac:	e0433fc0 	sub	r3, r3, r0, asr #31
  44a9b0:	e0833083 	add	r3, r3, r3, lsl #1
  44a9b4:	e0630000 	rsb	r0, r3, r0
  44a9b8:	e28000e1 	add	r0, r0, #225	; 0xe1
  44a9bc:	e8bd8010 	pop	{r4, pc}
  44a9c0:	008ecc48 	.word	0x008ecc48
