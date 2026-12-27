/* _ZN9Character31onMeleeFlinchReturnAnimationEndEPS_N16AnimationManager4ClipE
 * Character::onMeleeFlinchReturnAnimationEnd(Character*, AnimationManager::Clip)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7337
 * Address: 0x0057ca80  Size: 0xdc
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 7337
 * Status: analysis listing
 */

0057ca80 <_ZN9Character31onMeleeFlinchReturnAnimationEndEPS_N16AnimationManager4ClipE>:
  57ca80:	e24dd010 	sub	sp, sp, #16	; 0x10
  57ca84:	e92d4070 	push	{r4, r5, r6, lr}
  57ca88:	e59f50c0 	ldr	r5, [pc, #192]	; 57cb50 <_ZN9Character31onMeleeFlinchReturnAnimationEndEPS_N16AnimationManager4ClipE+0xd0>
  57ca8c:	e59fe0c0 	ldr	lr, [pc, #192]	; 57cb54 <_ZN9Character31onMeleeFlinchReturnAnimationEndEPS_N16AnimationManager4ClipE+0xd4>
  57ca90:	e24dd008 	sub	sp, sp, #8	; 0x8
  57ca94:	e08f5005 	add	r5, pc, r5
  57ca98:	e1a04000 	mov	r4, r0
  57ca9c:	e28dc01c 	add	ip, sp, #28	; 0x1c
  57caa0:	e3a00000 	mov	r0, #0	; 0x0
  57caa4:	e795e00e 	ldr	lr, [r5, lr]
  57caa8:	e5c408de 	strb	r0, [r4, #2270]
  57caac:	e3070abc 	movw	r0, #31420	; 0x7abc
  57cab0:	e88c000e 	stm	ip, {r1, r2, r3}
  57cab4:	e59e3000 	ldr	r3, [lr]
  57cab8:	e3400001 	movt	r0, #1	; 0x1
  57cabc:	e7933000 	ldr	r3, [r3, r0]
  57cac0:	e593301c 	ldr	r3, [r3, #28]
  57cac4:	e1a00003 	mov	r0, r3
  57cac8:	e5933000 	ldr	r3, [r3]
  57cacc:	e1a0e00f 	mov	lr, pc
  57cad0:	e593f010 	ldr	pc, [r3, #16]
  57cad4:	e5943000 	ldr	r3, [r4]
  57cad8:	e58408e4 	str	r0, [r4, #2276]
  57cadc:	e1a00004 	mov	r0, r4
  57cae0:	e1a0e00f 	mov	lr, pc
  57cae4:	e593f164 	ldr	pc, [r3, #356]
  57cae8:	ebfb34fc 	bl	449ee0 <_ZNK6Weapon7isMeleeEv>
  57caec:	e250c000 	subs	ip, r0, #0	; 0x0
  57caf0:	0a00000c 	beq	57cb28 <_ZN9Character31onMeleeFlinchReturnAnimationEndEPS_N16AnimationManager4ClipE+0xa8>
  57caf4:	e59f605c 	ldr	r6, [pc, #92]	; 57cb58 <_ZN9Character31onMeleeFlinchReturnAnimationEndEPS_N16AnimationManager4ClipE+0xd8>
  57caf8:	e795c006 	ldr	ip, [r5, r6]
  57cafc:	e1a00004 	mov	r0, r4
  57cb00:	e3a0108e 	mov	r1, #142	; 0x8e
  57cb04:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  57cb08:	e3a0307d 	mov	r3, #125	; 0x7d
  57cb0c:	e58dc028 	str	ip, [sp, #40]
  57cb10:	e3a0c000 	mov	ip, #0	; 0x0
  57cb14:	e58dc02c 	str	ip, [sp, #44]
  57cb18:	e28dd008 	add	sp, sp, #8	; 0x8
  57cb1c:	e8bd4070 	pop	{r4, r5, r6, lr}
  57cb20:	e28dd010 	add	sp, sp, #16	; 0x10
  57cb24:	eaffe9d5 	b	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  57cb28:	e59f6028 	ldr	r6, [pc, #40]	; 57cb58 <_ZN9Character31onMeleeFlinchReturnAnimationEndEPS_N16AnimationManager4ClipE+0xd8>
  57cb2c:	e1a00004 	mov	r0, r4
  57cb30:	e58dc004 	str	ip, [sp, #4]
  57cb34:	e3a0104f 	mov	r1, #79	; 0x4f
  57cb38:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  57cb3c:	e3a0307d 	mov	r3, #125	; 0x7d
  57cb40:	e795c006 	ldr	ip, [r5, r6]
  57cb44:	e58dc000 	str	ip, [sp]
  57cb48:	ebffe9cc 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  57cb4c:	eaffffe9 	b	57caf8 <_ZN9Character31onMeleeFlinchReturnAnimationEndEPS_N16AnimationManager4ClipE+0x78>
  57cb50:	00908a10 	.word	0x00908a10
  57cb54:	000047e0 	.word	0x000047e0
  57cb58:	00002340 	.word	0x00002340
