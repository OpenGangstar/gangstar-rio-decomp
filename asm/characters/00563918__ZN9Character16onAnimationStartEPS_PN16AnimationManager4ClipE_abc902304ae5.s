/* _ZN9Character16onAnimationStartEPS_PN16AnimationManager4ClipE
 * Character::onAnimationStart(Character*, AnimationManager::Clip*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3631
 * Address: 0x00563918  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 3631
 * Status: analysis listing
 */

00563918 <_ZN9Character16onAnimationStartEPS_PN16AnimationManager4ClipE>:
  563918:	e92d4030 	push	{r4, r5, lr}
  56391c:	e5913018 	ldr	r3, [r1, #24]
  563920:	e24dd00c 	sub	sp, sp, #12	; 0xc
  563924:	e1a04000 	mov	r4, r0
  563928:	e3530077 	cmp	r3, #119	; 0x77
  56392c:	0a00000f 	beq	563970 <_ZN9Character16onAnimationStartEPS_PN16AnimationManager4ClipE+0x58>
  563930:	e35300d4 	cmp	r3, #212	; 0xd4
  563934:	0a00000d 	beq	563970 <_ZN9Character16onAnimationStartEPS_PN16AnimationManager4ClipE+0x58>
  563938:	e3500000 	cmp	r0, #0	; 0x0
  56393c:	0a00000b 	beq	563970 <_ZN9Character16onAnimationStartEPS_PN16AnimationManager4ClipE+0x58>
  563940:	e5903000 	ldr	r3, [r0]
  563944:	e1a0e00f 	mov	lr, pc
  563948:	e593f164 	ldr	pc, [r3, #356]
  56394c:	e3500000 	cmp	r0, #0	; 0x0
  563950:	0a000006 	beq	563970 <_ZN9Character16onAnimationStartEPS_PN16AnimationManager4ClipE+0x58>
  563954:	e5943000 	ldr	r3, [r4]
  563958:	e1a00004 	mov	r0, r4
  56395c:	e1a0e00f 	mov	lr, pc
  563960:	e593f164 	ldr	pc, [r3, #356]
  563964:	e5903050 	ldr	r3, [r0, #80]
  563968:	e3530050 	cmp	r3, #80	; 0x50
  56396c:	0a000001 	beq	563978 <_ZN9Character16onAnimationStartEPS_PN16AnimationManager4ClipE+0x60>
  563970:	e28dd00c 	add	sp, sp, #12	; 0xc
  563974:	e8bd8030 	pop	{r4, r5, pc}
  563978:	e5943000 	ldr	r3, [r4]
  56397c:	e1a00004 	mov	r0, r4
  563980:	e1a0e00f 	mov	lr, pc
  563984:	e593f164 	ldr	pc, [r3, #356]
  563988:	e59f1058 	ldr	r1, [pc, #88]	; 5639e8 <_ZN9Character16onAnimationStartEPS_PN16AnimationManager4ClipE+0xd0>
  56398c:	e28d2004 	add	r2, sp, #4	; 0x4
  563990:	e08f1001 	add	r1, pc, r1
  563994:	e1a05000 	mov	r5, r0
  563998:	e1a0000d 	mov	r0, sp
  56399c:	ebfa45a9 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5639a0:	e1a00005 	mov	r0, r5
  5639a4:	e1a0100d 	mov	r1, sp
  5639a8:	ebfb8b6e 	bl	446768 <_ZN6Weapon14changeVxnStateERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5639ac:	e59d4000 	ldr	r4, [sp]
  5639b0:	e59f3034 	ldr	r3, [pc, #52]	; 5639ec <_ZN9Character16onAnimationStartEPS_PN16AnimationManager4ClipE+0xd4>
  5639b4:	e244400c 	sub	r4, r4, #12	; 0xc
  5639b8:	e79f3003 	ldr	r3, [pc, r3]
  5639bc:	e1540003 	cmp	r4, r3
  5639c0:	0affffea 	beq	563970 <_ZN9Character16onAnimationStartEPS_PN16AnimationManager4ClipE+0x58>
  5639c4:	e2840008 	add	r0, r4, #8	; 0x8
  5639c8:	e3e01000 	mvn	r1, #0	; 0x0
  5639cc:	eb1c8143 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5639d0:	e3500000 	cmp	r0, #0	; 0x0
  5639d4:	caffffe5 	bgt	563970 <_ZN9Character16onAnimationStartEPS_PN16AnimationManager4ClipE+0x58>
  5639d8:	e1a00004 	mov	r0, r4
  5639dc:	e3a01000 	mov	r1, #0	; 0x0
  5639e0:	ebf8a266 	bl	38c380 <_Z10CustomFreePvi>
  5639e4:	eaffffe1 	b	563970 <_ZN9Character16onAnimationStartEPS_PN16AnimationManager4ClipE+0x58>
  5639e8:	007def8c 	.word	0x007def8c
  5639ec:	00925ca4 	.word	0x00925ca4
