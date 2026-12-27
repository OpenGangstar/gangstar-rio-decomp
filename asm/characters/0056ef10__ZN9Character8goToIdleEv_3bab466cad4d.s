/* _ZN9Character8goToIdleEv
 * Character::goToIdle()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7072
 * Address: 0x0056ef10  Size: 0x128
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 7072
 * Status: analysis listing
 */

0056ef10 <_ZN9Character8goToIdleEv>:
  56ef10:	e92d40d0 	push	{r4, r6, r7, lr}
  56ef14:	e5903884 	ldr	r3, [r0, #2180]
  56ef18:	e24dd008 	sub	sp, sp, #8	; 0x8
  56ef1c:	e1a04000 	mov	r4, r0
  56ef20:	e3530000 	cmp	r3, #0	; 0x0
  56ef24:	0a00003c 	beq	56f01c <_ZN9Character8goToIdleEv+0x10c>
  56ef28:	e30038b8 	movw	r3, #2232	; 0x8b8
  56ef2c:	e3a06c01 	mov	r6, #256	; 0x100
  56ef30:	e3a07000 	mov	r7, #0	; 0x0
  56ef34:	e18320d0 	ldrd	r2, [r3, r0]
  56ef38:	e0020006 	and	r0, r2, r6
  56ef3c:	e0031007 	and	r1, r3, r7
  56ef40:	e3500c01 	cmp	r0, #256	; 0x100
  56ef44:	0a000021 	beq	56efd0 <_ZN9Character8goToIdleEv+0xc0>
  56ef48:	e3a06102 	mov	r6, #-2147483648	; 0x80000000
  56ef4c:	e3a07000 	mov	r7, #0	; 0x0
  56ef50:	e0020006 	and	r0, r2, r6
  56ef54:	e0031007 	and	r1, r3, r7
  56ef58:	e3500102 	cmp	r0, #-2147483648	; 0x80000000
  56ef5c:	0a000023 	beq	56eff0 <_ZN9Character8goToIdleEv+0xe0>
  56ef60:	e3a06000 	mov	r6, #0	; 0x0
  56ef64:	e3a07001 	mov	r7, #1	; 0x1
  56ef68:	e0020006 	and	r0, r2, r6
  56ef6c:	e0031007 	and	r1, r3, r7
  56ef70:	e3500000 	cmp	r0, #0	; 0x0
  56ef74:	0a000025 	beq	56f010 <_ZN9Character8goToIdleEv+0x100>
  56ef78:	e3a06000 	mov	r6, #0	; 0x0
  56ef7c:	e3a07004 	mov	r7, #4	; 0x4
  56ef80:	e0020006 	and	r0, r2, r6
  56ef84:	e0031007 	and	r1, r3, r7
  56ef88:	e3500000 	cmp	r0, #0	; 0x0
  56ef8c:	0a000025 	beq	56f028 <_ZN9Character8goToIdleEv+0x118>
  56ef90:	e284006c 	add	r0, r4, #108	; 0x6c
  56ef94:	e3a0104f 	mov	r1, #79	; 0x4f
  56ef98:	ebfd78f8 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  56ef9c:	e250c000 	subs	ip, r0, #0	; 0x0
  56efa0:	1a000008 	bne	56efc8 <_ZN9Character8goToIdleEv+0xb8>
  56efa4:	e58dc004 	str	ip, [sp, #4]
  56efa8:	e1a00004 	mov	r0, r4
  56efac:	e59fc080 	ldr	ip, [pc, #128]	; 56f034 <_ZN9Character8goToIdleEv+0x124>
  56efb0:	e3a0104f 	mov	r1, #79	; 0x4f
  56efb4:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  56efb8:	e3a0307d 	mov	r3, #125	; 0x7d
  56efbc:	e79fc00c 	ldr	ip, [pc, ip]
  56efc0:	e58dc000 	str	ip, [sp]
  56efc4:	eb0020ad 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  56efc8:	e28dd008 	add	sp, sp, #8	; 0x8
  56efcc:	e8bd80d0 	pop	{r4, r6, r7, pc}
  56efd0:	e3510000 	cmp	r1, #0	; 0x0
  56efd4:	0afffffb 	beq	56efc8 <_ZN9Character8goToIdleEv+0xb8>
  56efd8:	e3a06102 	mov	r6, #-2147483648	; 0x80000000
  56efdc:	e3a07000 	mov	r7, #0	; 0x0
  56efe0:	e0020006 	and	r0, r2, r6
  56efe4:	e0031007 	and	r1, r3, r7
  56efe8:	e3500102 	cmp	r0, #-2147483648	; 0x80000000
  56efec:	1affffdb 	bne	56ef60 <_ZN9Character8goToIdleEv+0x50>
  56eff0:	e3510000 	cmp	r1, #0	; 0x0
  56eff4:	0afffff3 	beq	56efc8 <_ZN9Character8goToIdleEv+0xb8>
  56eff8:	e3a06000 	mov	r6, #0	; 0x0
  56effc:	e3a07001 	mov	r7, #1	; 0x1
  56f000:	e0020006 	and	r0, r2, r6
  56f004:	e0031007 	and	r1, r3, r7
  56f008:	e3500000 	cmp	r0, #0	; 0x0
  56f00c:	1affffd9 	bne	56ef78 <_ZN9Character8goToIdleEv+0x68>
  56f010:	e3510001 	cmp	r1, #1	; 0x1
  56f014:	1affffd7 	bne	56ef78 <_ZN9Character8goToIdleEv+0x68>
  56f018:	eaffffea 	b	56efc8 <_ZN9Character8goToIdleEv+0xb8>
  56f01c:	e30038b8 	movw	r3, #2232	; 0x8b8
  56f020:	e18320d0 	ldrd	r2, [r3, r0]
  56f024:	eaffffc7 	b	56ef48 <_ZN9Character8goToIdleEv+0x38>
  56f028:	e3510004 	cmp	r1, #4	; 0x4
  56f02c:	1affffd7 	bne	56ef90 <_ZN9Character8goToIdleEv+0x80>
  56f030:	eaffffe4 	b	56efc8 <_ZN9Character8goToIdleEv+0xb8>
  56f034:	00918828 	.word	0x00918828
