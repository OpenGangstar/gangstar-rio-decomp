/* _ZN6Player15updateFollowersEv
 * Player::updateFollowers()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29813
 * Address: 0x004b7c50  Size: 0x140
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 29813
 * Status: analysis listing
 */

004b7c50 <_ZN6Player15updateFollowersEv>:
  4b7c50:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  4b7c54:	e3a05000 	mov	r5, #0	; 0x0
  4b7c58:	e24dd014 	sub	sp, sp, #20	; 0x14
  4b7c5c:	e5805cbc 	str	r5, [r0, #3260]
  4b7c60:	e5805cc0 	str	r5, [r0, #3264]
  4b7c64:	e1a04000 	mov	r4, r0
  4b7c68:	e5805cc4 	str	r5, [r0, #3268]
  4b7c6c:	e5805cc8 	str	r5, [r0, #3272]
  4b7c70:	ebfea489 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  4b7c74:	e1a06000 	mov	r6, r0
  4b7c78:	ebfea487 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  4b7c7c:	e59f3108 	ldr	r3, [pc, #264]	; 4b7d8c <_ZN6Player15updateFollowersEv+0x13c>
  4b7c80:	e79f3003 	ldr	r3, [pc, r3]
  4b7c84:	e1a07000 	mov	r7, r0
  4b7c88:	e5930000 	ldr	r0, [r3]
  4b7c8c:	ebfffe8e 	bl	4b76cc <_ZN6Player13getReputationEv>
  4b7c90:	e1a01000 	mov	r1, r0
  4b7c94:	e1a00007 	mov	r0, r7
  4b7c98:	ebfeacc3 	bl	462fac <_ZNK12StoryManager8getLevelEi>
  4b7c9c:	e1a01006 	mov	r1, r6
  4b7ca0:	e1a02000 	mov	r2, r0
  4b7ca4:	e28d0004 	add	r0, sp, #4	; 0x4
  4b7ca8:	ebfeacf4 	bl	463080 <_ZNK12StoryManager12getFollowersEi>
  4b7cac:	e99d000c 	ldmib	sp, {r2, r3}
  4b7cb0:	e0623003 	rsb	r3, r2, r3
  4b7cb4:	e1b03123 	lsrs	r3, r3, #2
  4b7cb8:	0a00000e 	beq	4b7cf8 <_ZN6Player15updateFollowersEv+0xa8>
  4b7cbc:	e1a03005 	mov	r3, r5
  4b7cc0:	e7922105 	ldr	r2, [r2, r5, lsl #2]
  4b7cc4:	e2833001 	add	r3, r3, #1	; 0x1
  4b7cc8:	e1a05003 	mov	r5, r3
  4b7ccc:	e2822fcb 	add	r2, r2, #812	; 0x32c
  4b7cd0:	e2822002 	add	r2, r2, #2	; 0x2
  4b7cd4:	e0842102 	add	r2, r4, r2, lsl #2
  4b7cd8:	e5921004 	ldr	r1, [r2, #4]
  4b7cdc:	e2811001 	add	r1, r1, #1	; 0x1
  4b7ce0:	e5821004 	str	r1, [r2, #4]
  4b7ce4:	e59d2004 	ldr	r2, [sp, #4]
  4b7ce8:	e59d1008 	ldr	r1, [sp, #8]
  4b7cec:	e0621001 	rsb	r1, r2, r1
  4b7cf0:	e1530141 	cmp	r3, r1, asr #2
  4b7cf4:	3afffff1 	bcc	4b7cc0 <_ZN6Player15updateFollowersEv+0x70>
  4b7cf8:	e5943cc8 	ldr	r3, [r4, #3272]
  4b7cfc:	e2846ecb 	add	r6, r4, #3248	; 0xcb0
  4b7d00:	e5942cbc 	ldr	r2, [r4, #3260]
  4b7d04:	e2845ec9 	add	r5, r4, #3216	; 0xc90
  4b7d08:	e5941cc0 	ldr	r1, [r4, #3264]
  4b7d0c:	e285500c 	add	r5, r5, #12	; 0xc
  4b7d10:	e0823003 	add	r3, r2, r3
  4b7d14:	e5942cc4 	ldr	r2, [r4, #3268]
  4b7d18:	e0833001 	add	r3, r3, r1
  4b7d1c:	e286600c 	add	r6, r6, #12	; 0xc
  4b7d20:	e0833002 	add	r3, r3, r2
  4b7d24:	e5843cc8 	str	r3, [r4, #3272]
  4b7d28:	e3a04000 	mov	r4, #0	; 0x0
  4b7d2c:	e815000a 	ldmda	r5, {r1, r3}
  4b7d30:	e4962004 	ldr	r2, [r6], #4
  4b7d34:	e0611003 	rsb	r1, r1, r3
  4b7d38:	e1520141 	cmp	r2, r1, asr #2
  4b7d3c:	2a000007 	bcs	4b7d60 <_ZN6Player15updateFollowersEv+0x110>
  4b7d40:	e5130004 	ldr	r0, [r3, #-4]
  4b7d44:	e3a01000 	mov	r1, #0	; 0x0
  4b7d48:	eb0367bf 	bl	591c4c <_ZN9Character15setFollowTargetEP11LevelObject>
  4b7d4c:	e815000a 	ldmda	r5, {r1, r3}
  4b7d50:	e5162004 	ldr	r2, [r6, #-4]
  4b7d54:	e0611003 	rsb	r1, r1, r3
  4b7d58:	e1520141 	cmp	r2, r1, asr #2
  4b7d5c:	3afffff7 	bcc	4b7d40 <_ZN6Player15updateFollowersEv+0xf0>
  4b7d60:	e2844001 	add	r4, r4, #1	; 0x1
  4b7d64:	e285500c 	add	r5, r5, #12	; 0xc
  4b7d68:	e3540003 	cmp	r4, #3	; 0x3
  4b7d6c:	1affffee 	bne	4b7d2c <_ZN6Player15updateFollowersEv+0xdc>
  4b7d70:	e59d0004 	ldr	r0, [sp, #4]
  4b7d74:	e3500000 	cmp	r0, #0	; 0x0
  4b7d78:	0a000001 	beq	4b7d84 <_ZN6Player15updateFollowersEv+0x134>
  4b7d7c:	e3a01000 	mov	r1, #0	; 0x0
  4b7d80:	ebfb517e 	bl	38c380 <_Z10CustomFreePvi>
  4b7d84:	e28dd014 	add	sp, sp, #20	; 0x14
  4b7d88:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  4b7d8c:	009d0f6c 	.word	0x009d0f6c
