/* _ZN9Character15notifyDespawnedEP11LevelObject
 * Character::notifyDespawned(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2916
 * Address: 0x00591914  Size: 0x338
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 2916
 * Status: analysis listing
 */

00591914 <_ZN9Character15notifyDespawnedEP11LevelObject>:
  591914:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  591918:	e59036f8 	ldr	r3, [r0, #1784]
  59191c:	e1a05000 	mov	r5, r0
  591920:	e1a04001 	mov	r4, r1
  591924:	e1530001 	cmp	r3, r1
  591928:	03a03000 	moveq	r3, #0	; 0x0
  59192c:	058036f8 	streq	r3, [r0, #1784]
  591930:	e5903840 	ldr	r3, [r0, #2112]
  591934:	e1530001 	cmp	r3, r1
  591938:	03a03000 	moveq	r3, #0	; 0x0
  59193c:	05803840 	streq	r3, [r0, #2112]
  591940:	e5903964 	ldr	r3, [r0, #2404]
  591944:	e1530001 	cmp	r3, r1
  591948:	03a03000 	moveq	r3, #0	; 0x0
  59194c:	05803964 	streq	r3, [r0, #2404]
  591950:	e59036f0 	ldr	r3, [r0, #1776]
  591954:	e1530001 	cmp	r3, r1
  591958:	03a03000 	moveq	r3, #0	; 0x0
  59195c:	058036f0 	streq	r3, [r0, #1776]
  591960:	e59036f4 	ldr	r3, [r0, #1780]
  591964:	e1530001 	cmp	r3, r1
  591968:	03a03000 	moveq	r3, #0	; 0x0
  59196c:	058036f4 	streq	r3, [r0, #1780]
  591970:	e5903834 	ldr	r3, [r0, #2100]
  591974:	e1530001 	cmp	r3, r1
  591978:	03a03000 	moveq	r3, #0	; 0x0
  59197c:	05803834 	streq	r3, [r0, #2100]
  591980:	e5903850 	ldr	r3, [r0, #2128]
  591984:	e1530001 	cmp	r3, r1
  591988:	0a000052 	beq	591ad8 <_ZN9Character15notifyDespawnedEP11LevelObject+0x1c4>
  59198c:	e5953838 	ldr	r3, [r5, #2104]
  591990:	e1530004 	cmp	r3, r4
  591994:	0a000052 	beq	591ae4 <_ZN9Character15notifyDespawnedEP11LevelObject+0x1d0>
  591998:	e5953888 	ldr	r3, [r5, #2184]
  59199c:	e1a00005 	mov	r0, r5
  5919a0:	e1540003 	cmp	r4, r3
  5919a4:	03a03000 	moveq	r3, #0	; 0x0
  5919a8:	05853888 	streq	r3, [r5, #2184]
  5919ac:	e595388c 	ldr	r3, [r5, #2188]
  5919b0:	e1540003 	cmp	r4, r3
  5919b4:	03a03000 	moveq	r3, #0	; 0x0
  5919b8:	0585388c 	streq	r3, [r5, #2188]
  5919bc:	e5953960 	ldr	r3, [r5, #2400]
  5919c0:	e1540003 	cmp	r4, r3
  5919c4:	03a03000 	moveq	r3, #0	; 0x0
  5919c8:	05853960 	streq	r3, [r5, #2400]
  5919cc:	e5953000 	ldr	r3, [r5]
  5919d0:	e1a0e00f 	mov	lr, pc
  5919d4:	e593f140 	ldr	pc, [r3, #320]
  5919d8:	e1540000 	cmp	r4, r0
  5919dc:	0a000044 	beq	591af4 <_ZN9Character15notifyDespawnedEP11LevelObject+0x1e0>
  5919e0:	e595376c 	ldr	r3, [r5, #1900]
  5919e4:	e1530004 	cmp	r3, r4
  5919e8:	03a03000 	moveq	r3, #0	; 0x0
  5919ec:	0585376c 	streq	r3, [r5, #1900]
  5919f0:	05c53aaf 	strbeq	r3, [r5, #2735]
  5919f4:	e5953770 	ldr	r3, [r5, #1904]
  5919f8:	e1530004 	cmp	r3, r4
  5919fc:	03a03000 	moveq	r3, #0	; 0x0
  591a00:	05853770 	streq	r3, [r5, #1904]
  591a04:	e5953844 	ldr	r3, [r5, #2116]
  591a08:	e1530004 	cmp	r3, r4
  591a0c:	0a000061 	beq	591b98 <_ZN9Character15notifyDespawnedEP11LevelObject+0x284>
  591a10:	e595383c 	ldr	r3, [r5, #2108]
  591a14:	e1530004 	cmp	r3, r4
  591a18:	0a000023 	beq	591aac <_ZN9Character15notifyDespawnedEP11LevelObject+0x198>
  591a1c:	e59535ac 	ldr	r3, [r5, #1452]
  591a20:	e3530000 	cmp	r3, #0	; 0x0
  591a24:	0a000007 	beq	591a48 <_ZN9Character15notifyDespawnedEP11LevelObject+0x134>
  591a28:	e5942000 	ldr	r2, [r4]
  591a2c:	e1a00004 	mov	r0, r4
  591a30:	e5936020 	ldr	r6, [r3, #32]
  591a34:	e1a0e00f 	mov	lr, pc
  591a38:	e592f08c 	ldr	pc, [r2, #140]
  591a3c:	e1560000 	cmp	r6, r0
  591a40:	03a03000 	moveq	r3, #0	; 0x0
  591a44:	058535ac 	streq	r3, [r5, #1452]
  591a48:	e5953abc 	ldr	r3, [r5, #2748]
  591a4c:	e1530004 	cmp	r3, r4
  591a50:	0a000054 	beq	591ba8 <_ZN9Character15notifyDespawnedEP11LevelObject+0x294>
  591a54:	e5950ac4 	ldr	r0, [r5, #2756]
  591a58:	e5952ac8 	ldr	r2, [r5, #2760]
  591a5c:	e1500002 	cmp	r0, r2
  591a60:	1a000003 	bne	591a74 <_ZN9Character15notifyDespawnedEP11LevelObject+0x160>
  591a64:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  591a68:	e4903004 	ldr	r3, [r0], #4
  591a6c:	e1540003 	cmp	r4, r3
  591a70:	0a000002 	beq	591a80 <_ZN9Character15notifyDespawnedEP11LevelObject+0x16c>
  591a74:	e1520000 	cmp	r2, r0
  591a78:	1afffffa 	bne	591a68 <_ZN9Character15notifyDespawnedEP11LevelObject+0x154>
  591a7c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  591a80:	e1a01000 	mov	r1, r0
  591a84:	e2400004 	sub	r0, r0, #4	; 0x4
  591a88:	e1520001 	cmp	r2, r1
  591a8c:	0a000003 	beq	591aa0 <_ZN9Character15notifyDespawnedEP11LevelObject+0x18c>
  591a90:	e0612002 	rsb	r2, r1, r2
  591a94:	e3c22003 	bic	r2, r2, #3	; 0x3
  591a98:	ebf77ae4 	bl	370630 <_ZN3glf11GlobalsBaseD1Ev-0xf18>
  591a9c:	e5951ac8 	ldr	r1, [r5, #2760]
  591aa0:	e2411004 	sub	r1, r1, #4	; 0x4
  591aa4:	e5851ac8 	str	r1, [r5, #2760]
  591aa8:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  591aac:	e3540000 	cmp	r4, #0	; 0x0
  591ab0:	0a000004 	beq	591ac8 <_ZN9Character15notifyDespawnedEP11LevelObject+0x1b4>
  591ab4:	e5953670 	ldr	r3, [r5, #1648]
  591ab8:	e3130002 	tst	r3, #2	; 0x2
  591abc:	1a000056 	bne	591c1c <_ZN9Character15notifyDespawnedEP11LevelObject+0x308>
  591ac0:	e3130004 	tst	r3, #4	; 0x4
  591ac4:	1a00005b 	bne	591c38 <_ZN9Character15notifyDespawnedEP11LevelObject+0x324>
  591ac8:	e1a00005 	mov	r0, r5
  591acc:	e3a01000 	mov	r1, #0	; 0x0
  591ad0:	ebffb1a7 	bl	57e174 <_ZN9Character12aiSetVehicleEP11LevelObject>
  591ad4:	eaffffd0 	b	591a1c <_ZN9Character15notifyDespawnedEP11LevelObject+0x108>
  591ad8:	e3a01000 	mov	r1, #0	; 0x0
  591adc:	eb00005a 	bl	591c4c <_ZN9Character15setFollowTargetEP11LevelObject>
  591ae0:	eaffffa9 	b	59198c <_ZN9Character15notifyDespawnedEP11LevelObject+0x78>
  591ae4:	e1a00005 	mov	r0, r5
  591ae8:	e3a01000 	mov	r1, #0	; 0x0
  591aec:	ebff8fd7 	bl	575a50 <_ZN9Character16aiSetDestinationEP11LevelObject>
  591af0:	eaffffa8 	b	591998 <_ZN9Character15notifyDespawnedEP11LevelObject+0x84>
  591af4:	e5953000 	ldr	r3, [r5]
  591af8:	e1a00005 	mov	r0, r5
  591afc:	e1a0e00f 	mov	lr, pc
  591b00:	e593f140 	ldr	pc, [r3, #320]
  591b04:	e3500000 	cmp	r0, #0	; 0x0
  591b08:	0a000011 	beq	591b54 <_ZN9Character15notifyDespawnedEP11LevelObject+0x240>
  591b0c:	e5953670 	ldr	r3, [r5, #1648]
  591b10:	e3130002 	tst	r3, #2	; 0x2
  591b14:	1a000026 	bne	591bb4 <_ZN9Character15notifyDespawnedEP11LevelObject+0x2a0>
  591b18:	e3130004 	tst	r3, #4	; 0x4
  591b1c:	0a00000c 	beq	591b54 <_ZN9Character15notifyDespawnedEP11LevelObject+0x240>
  591b20:	e5953000 	ldr	r3, [r5]
  591b24:	e1a00005 	mov	r0, r5
  591b28:	e1a0e00f 	mov	lr, pc
  591b2c:	e593f1e0 	ldr	pc, [r3, #480]
  591b30:	e1a00005 	mov	r0, r5
  591b34:	ebf8e7b8 	bl	3cba1c <_ZNK11LevelObject7isActorEv>
  591b38:	e3500000 	cmp	r0, #0	; 0x0
  591b3c:	1a000004 	bne	591b54 <_ZN9Character15notifyDespawnedEP11LevelObject+0x240>
  591b40:	e5953000 	ldr	r3, [r5]
  591b44:	e1a00005 	mov	r0, r5
  591b48:	e3a01001 	mov	r1, #1	; 0x1
  591b4c:	e1a0e00f 	mov	lr, pc
  591b50:	e593f0dc 	ldr	pc, [r3, #220]
  591b54:	e5953884 	ldr	r3, [r5, #2180]
  591b58:	e3530000 	cmp	r3, #0	; 0x0
  591b5c:	0a000007 	beq	591b80 <_ZN9Character15notifyDespawnedEP11LevelObject+0x26c>
  591b60:	e30038b8 	movw	r3, #2232	; 0x8b8
  591b64:	e3a00c01 	mov	r0, #256	; 0x100
  591b68:	e3a01000 	mov	r1, #0	; 0x0
  591b6c:	e18560d3 	ldrd	r6, [r5, r3]
  591b70:	e0062000 	and	r2, r6, r0
  591b74:	e0073001 	and	r3, r7, r1
  591b78:	e3520c01 	cmp	r2, #256	; 0x100
  591b7c:	0a000016 	beq	591bdc <_ZN9Character15notifyDespawnedEP11LevelObject+0x2c8>
  591b80:	e5953000 	ldr	r3, [r5]
  591b84:	e1a00005 	mov	r0, r5
  591b88:	e3a01000 	mov	r1, #0	; 0x0
  591b8c:	e1a0e00f 	mov	lr, pc
  591b90:	e593f13c 	ldr	pc, [r3, #316]
  591b94:	eaffff91 	b	5919e0 <_ZN9Character15notifyDespawnedEP11LevelObject+0xcc>
  591b98:	e1a00005 	mov	r0, r5
  591b9c:	e3a01000 	mov	r1, #0	; 0x0
  591ba0:	ebffb187 	bl	57e1c4 <_ZN9Character16setTaggedVehicleEP7Vehicle>
  591ba4:	eaffff99 	b	591a10 <_ZN9Character15notifyDespawnedEP11LevelObject+0xfc>
  591ba8:	e1a00005 	mov	r0, r5
  591bac:	eb000204 	bl	5923c4 <_ZN9Character16resetCombatTokenEv>
  591bb0:	eaffffa7 	b	591a54 <_ZN9Character15notifyDespawnedEP11LevelObject+0x140>
  591bb4:	e5953000 	ldr	r3, [r5]
  591bb8:	e1a00005 	mov	r0, r5
  591bbc:	e59361dc 	ldr	r6, [r3, #476]
  591bc0:	e1a0e00f 	mov	lr, pc
  591bc4:	e593f140 	ldr	pc, [r3, #320]
  591bc8:	e3a02001 	mov	r2, #1	; 0x1
  591bcc:	e1a01000 	mov	r1, r0
  591bd0:	e1a00005 	mov	r0, r5
  591bd4:	e12fff36 	blx	r6
  591bd8:	eaffffdd 	b	591b54 <_ZN9Character15notifyDespawnedEP11LevelObject+0x240>
  591bdc:	e3530000 	cmp	r3, #0	; 0x0
  591be0:	1affffe6 	bne	591b80 <_ZN9Character15notifyDespawnedEP11LevelObject+0x26c>
  591be4:	e5953000 	ldr	r3, [r5]
  591be8:	e1a00005 	mov	r0, r5
  591bec:	e1a0e00f 	mov	lr, pc
  591bf0:	e593f1e0 	ldr	pc, [r3, #480]
  591bf4:	e1a00005 	mov	r0, r5
  591bf8:	ebf8e787 	bl	3cba1c <_ZNK11LevelObject7isActorEv>
  591bfc:	e3500000 	cmp	r0, #0	; 0x0
  591c00:	1affffde 	bne	591b80 <_ZN9Character15notifyDespawnedEP11LevelObject+0x26c>
  591c04:	e5953000 	ldr	r3, [r5]
  591c08:	e1a00005 	mov	r0, r5
  591c0c:	e3a01001 	mov	r1, #1	; 0x1
  591c10:	e1a0e00f 	mov	lr, pc
  591c14:	e593f0dc 	ldr	pc, [r3, #220]
  591c18:	eaffffd8 	b	591b80 <_ZN9Character15notifyDespawnedEP11LevelObject+0x26c>
  591c1c:	e5953000 	ldr	r3, [r5]
  591c20:	e1a00005 	mov	r0, r5
  591c24:	e1a01004 	mov	r1, r4
  591c28:	e3a02001 	mov	r2, #1	; 0x1
  591c2c:	e1a0e00f 	mov	lr, pc
  591c30:	e593f1dc 	ldr	pc, [r3, #476]
  591c34:	eaffffa3 	b	591ac8 <_ZN9Character15notifyDespawnedEP11LevelObject+0x1b4>
  591c38:	e5953000 	ldr	r3, [r5]
  591c3c:	e1a00005 	mov	r0, r5
  591c40:	e1a0e00f 	mov	lr, pc
  591c44:	e593f1e0 	ldr	pc, [r3, #480]
  591c48:	eaffff9e 	b	591ac8 <_ZN9Character15notifyDespawnedEP11LevelObject+0x1b4>
