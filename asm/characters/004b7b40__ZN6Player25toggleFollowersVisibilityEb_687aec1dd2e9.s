/* _ZN6Player25toggleFollowersVisibilityEb
 * Player::toggleFollowersVisibility(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28020
 * Address: 0x004b7b40  Size: 0x110
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 28020
 * Status: analysis listing
 */

004b7b40 <_ZN6Player25toggleFollowersVisibilityEb>:
  4b7b40:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4b7b44:	e2804ec9 	add	r4, r0, #3216	; 0xc90
  4b7b48:	e1a08001 	mov	r8, r1
  4b7b4c:	e284400c 	add	r4, r4, #12	; 0xc
  4b7b50:	e3a07000 	mov	r7, #0	; 0x0
  4b7b54:	e5143004 	ldr	r3, [r4, #-4]
  4b7b58:	e5942000 	ldr	r2, [r4]
  4b7b5c:	e0632002 	rsb	r2, r3, r2
  4b7b60:	e1b02122 	lsrs	r2, r2, #2
  4b7b64:	0a00001c 	beq	4b7bdc <_ZN6Player25toggleFollowersVisibilityEb+0x9c>
  4b7b68:	e3580000 	cmp	r8, #0	; 0x0
  4b7b6c:	13a05000 	movne	r5, #0	; 0x0
  4b7b70:	11a06005 	movne	r6, r5
  4b7b74:	1a00001d 	bne	4b7bf0 <_ZN6Player25toggleFollowersVisibilityEb+0xb0>
  4b7b78:	e1a06008 	mov	r6, r8
  4b7b7c:	e1a05008 	mov	r5, r8
  4b7b80:	e7933106 	ldr	r3, [r3, r6, lsl #2]
  4b7b84:	e3a01000 	mov	r1, #0	; 0x0
  4b7b88:	e2855001 	add	r5, r5, #1	; 0x1
  4b7b8c:	e1a00003 	mov	r0, r3
  4b7b90:	e5933000 	ldr	r3, [r3]
  4b7b94:	e1a0e00f 	mov	lr, pc
  4b7b98:	e593f0dc 	ldr	pc, [r3, #220]
  4b7b9c:	e5143004 	ldr	r3, [r4, #-4]
  4b7ba0:	e3a01002 	mov	r1, #2	; 0x2
  4b7ba4:	e7930106 	ldr	r0, [r3, r6, lsl #2]
  4b7ba8:	ebfc4c4c 	bl	3cace0 <_ZN11LevelObject18switchFrameActionsEi>
  4b7bac:	e5143004 	ldr	r3, [r4, #-4]
  4b7bb0:	e7933106 	ldr	r3, [r3, r6, lsl #2]
  4b7bb4:	e1a06005 	mov	r6, r5
  4b7bb8:	e1a00003 	mov	r0, r3
  4b7bbc:	e5933000 	ldr	r3, [r3]
  4b7bc0:	e1a0e00f 	mov	lr, pc
  4b7bc4:	e593f130 	ldr	pc, [r3, #304]
  4b7bc8:	e5143004 	ldr	r3, [r4, #-4]
  4b7bcc:	e5942000 	ldr	r2, [r4]
  4b7bd0:	e0632002 	rsb	r2, r3, r2
  4b7bd4:	e1550142 	cmp	r5, r2, asr #2
  4b7bd8:	3affffe8 	bcc	4b7b80 <_ZN6Player25toggleFollowersVisibilityEb+0x40>
  4b7bdc:	e2877001 	add	r7, r7, #1	; 0x1
  4b7be0:	e284400c 	add	r4, r4, #12	; 0xc
  4b7be4:	e3570003 	cmp	r7, #3	; 0x3
  4b7be8:	1affffd9 	bne	4b7b54 <_ZN6Player25toggleFollowersVisibilityEb+0x14>
  4b7bec:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4b7bf0:	e7933105 	ldr	r3, [r3, r5, lsl #2]
  4b7bf4:	e3a01000 	mov	r1, #0	; 0x0
  4b7bf8:	e2866001 	add	r6, r6, #1	; 0x1
  4b7bfc:	e1a00003 	mov	r0, r3
  4b7c00:	e5933000 	ldr	r3, [r3]
  4b7c04:	e1a0e00f 	mov	lr, pc
  4b7c08:	e593f0e0 	ldr	pc, [r3, #224]
  4b7c0c:	e5143004 	ldr	r3, [r4, #-4]
  4b7c10:	e3a01000 	mov	r1, #0	; 0x0
  4b7c14:	e7930105 	ldr	r0, [r3, r5, lsl #2]
  4b7c18:	ebfc4c30 	bl	3cace0 <_ZN11LevelObject18switchFrameActionsEi>
  4b7c1c:	e5143004 	ldr	r3, [r4, #-4]
  4b7c20:	e7933105 	ldr	r3, [r3, r5, lsl #2]
  4b7c24:	e1a05006 	mov	r5, r6
  4b7c28:	e1a00003 	mov	r0, r3
  4b7c2c:	e5933000 	ldr	r3, [r3]
  4b7c30:	e1a0e00f 	mov	lr, pc
  4b7c34:	e593f130 	ldr	pc, [r3, #304]
  4b7c38:	e5143004 	ldr	r3, [r4, #-4]
  4b7c3c:	e5942000 	ldr	r2, [r4]
  4b7c40:	e0632002 	rsb	r2, r3, r2
  4b7c44:	e1560142 	cmp	r6, r2, asr #2
  4b7c48:	3affffe8 	bcc	4b7bf0 <_ZN6Player25toggleFollowersVisibilityEb+0xb0>
  4b7c4c:	eaffffe2 	b	4b7bdc <_ZN6Player25toggleFollowersVisibilityEb+0x9c>
