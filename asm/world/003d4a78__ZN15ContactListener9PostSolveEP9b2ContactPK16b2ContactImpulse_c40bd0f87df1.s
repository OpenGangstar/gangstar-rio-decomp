/* _ZN15ContactListener9PostSolveEP9b2ContactPK16b2ContactImpulse
 * ContactListener::PostSolve(b2Contact*, b2ContactImpulse const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9065
 * Address: 0x003d4a78  Size: 0x178
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:ContactListener
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9065
 * Status: analysis listing
 */

003d4a78 <_ZN15ContactListener9PostSolveEP9b2ContactPK16b2ContactImpulse>:
  3d4a78:	e92d4070 	push	{r4, r5, r6, lr}
  3d4a7c:	e5912030 	ldr	r2, [r1, #48]
  3d4a80:	e5913034 	ldr	r3, [r1, #52]
  3d4a84:	e1a06001 	mov	r6, r1
  3d4a88:	e5922020 	ldr	r2, [r2, #32]
  3d4a8c:	e5933020 	ldr	r3, [r3, #32]
  3d4a90:	e59220a4 	ldr	r2, [r2, #164]
  3d4a94:	e59330a4 	ldr	r3, [r3, #164]
  3d4a98:	e5924000 	ldr	r4, [r2]
  3d4a9c:	e5935000 	ldr	r5, [r3]
  3d4aa0:	e3540000 	cmp	r4, #0	; 0x0
  3d4aa4:	0a000023 	beq	3d4b38 <_ZN15ContactListener9PostSolveEP9b2ContactPK16b2ContactImpulse+0xc0>
  3d4aa8:	e594304c 	ldr	r3, [r4, #76]
  3d4aac:	e5d33020 	ldrb	r3, [r3, #32]
  3d4ab0:	e3530000 	cmp	r3, #0	; 0x0
  3d4ab4:	0a00001f 	beq	3d4b38 <_ZN15ContactListener9PostSolveEP9b2ContactPK16b2ContactImpulse+0xc0>
  3d4ab8:	e5943000 	ldr	r3, [r4]
  3d4abc:	e1a00004 	mov	r0, r4
  3d4ac0:	e1a0e00f 	mov	lr, pc
  3d4ac4:	e593f1b0 	ldr	pc, [r3, #432]
  3d4ac8:	e3500000 	cmp	r0, #0	; 0x0
  3d4acc:	1a00003e 	bne	3d4bcc <_ZN15ContactListener9PostSolveEP9b2ContactPK16b2ContactImpulse+0x154>
  3d4ad0:	e5963034 	ldr	r3, [r6, #52]
  3d4ad4:	e5933020 	ldr	r3, [r3, #32]
  3d4ad8:	e5933000 	ldr	r3, [r3]
  3d4adc:	e3530000 	cmp	r3, #0	; 0x0
  3d4ae0:	0a000012 	beq	3d4b30 <_ZN15ContactListener9PostSolveEP9b2ContactPK16b2ContactImpulse+0xb8>
  3d4ae4:	e59437d0 	ldr	r3, [r4, #2000]
  3d4ae8:	e3530000 	cmp	r3, #0	; 0x0
  3d4aec:	da000011 	ble	3d4b38 <_ZN15ContactListener9PostSolveEP9b2ContactPK16b2ContactImpulse+0xc0>
  3d4af0:	e59437dc 	ldr	r3, [r4, #2012]
  3d4af4:	e5933000 	ldr	r3, [r3]
  3d4af8:	e3530000 	cmp	r3, #0	; 0x0
  3d4afc:	0a00000d 	beq	3d4b38 <_ZN15ContactListener9PostSolveEP9b2ContactPK16b2ContactImpulse+0xc0>
  3d4b00:	e3550000 	cmp	r5, #0	; 0x0
  3d4b04:	08bd8070 	popeq	{r4, r5, r6, pc}
  3d4b08:	e595204c 	ldr	r2, [r5, #76]
  3d4b0c:	e5d22020 	ldrb	r2, [r2, #32]
  3d4b10:	e3520000 	cmp	r2, #0	; 0x0
  3d4b14:	08bd8070 	popeq	{r4, r5, r6, pc}
  3d4b18:	e583576c 	str	r5, [r3, #1900]
  3d4b1c:	e595304c 	ldr	r3, [r5, #76]
  3d4b20:	e5d33020 	ldrb	r3, [r3, #32]
  3d4b24:	e3530000 	cmp	r3, #0	; 0x0
  3d4b28:	08bd8070 	popeq	{r4, r5, r6, pc}
  3d4b2c:	ea000007 	b	3d4b50 <_ZN15ContactListener9PostSolveEP9b2ContactPK16b2ContactImpulse+0xd8>
  3d4b30:	e1a00004 	mov	r0, r4
  3d4b34:	eb094bc3 	bl	627a48 <_ZN7Vehicle10setCrashedEv>
  3d4b38:	e3550000 	cmp	r5, #0	; 0x0
  3d4b3c:	08bd8070 	popeq	{r4, r5, r6, pc}
  3d4b40:	e595304c 	ldr	r3, [r5, #76]
  3d4b44:	e5d33020 	ldrb	r3, [r3, #32]
  3d4b48:	e3530000 	cmp	r3, #0	; 0x0
  3d4b4c:	08bd8070 	popeq	{r4, r5, r6, pc}
  3d4b50:	e5953000 	ldr	r3, [r5]
  3d4b54:	e1a00005 	mov	r0, r5
  3d4b58:	e1a0e00f 	mov	lr, pc
  3d4b5c:	e593f1b0 	ldr	pc, [r3, #432]
  3d4b60:	e3500000 	cmp	r0, #0	; 0x0
  3d4b64:	1a000012 	bne	3d4bb4 <_ZN15ContactListener9PostSolveEP9b2ContactPK16b2ContactImpulse+0x13c>
  3d4b68:	e5963030 	ldr	r3, [r6, #48]
  3d4b6c:	e5933020 	ldr	r3, [r3, #32]
  3d4b70:	e5933000 	ldr	r3, [r3]
  3d4b74:	e3530000 	cmp	r3, #0	; 0x0
  3d4b78:	0a000019 	beq	3d4be4 <_ZN15ContactListener9PostSolveEP9b2ContactPK16b2ContactImpulse+0x16c>
  3d4b7c:	e59537d0 	ldr	r3, [r5, #2000]
  3d4b80:	e3530000 	cmp	r3, #0	; 0x0
  3d4b84:	d8bd8070 	pople	{r4, r5, r6, pc}
  3d4b88:	e59537dc 	ldr	r3, [r5, #2012]
  3d4b8c:	e5933000 	ldr	r3, [r3]
  3d4b90:	e3530000 	cmp	r3, #0	; 0x0
  3d4b94:	08bd8070 	popeq	{r4, r5, r6, pc}
  3d4b98:	e3540000 	cmp	r4, #0	; 0x0
  3d4b9c:	08bd8070 	popeq	{r4, r5, r6, pc}
  3d4ba0:	e594204c 	ldr	r2, [r4, #76]
  3d4ba4:	e5d22020 	ldrb	r2, [r2, #32]
  3d4ba8:	e3520000 	cmp	r2, #0	; 0x0
  3d4bac:	1583476c 	strne	r4, [r3, #1900]
  3d4bb0:	e8bd8070 	pop	{r4, r5, r6, pc}
  3d4bb4:	e5953000 	ldr	r3, [r5]
  3d4bb8:	e1a00005 	mov	r0, r5
  3d4bbc:	e5961040 	ldr	r1, [r6, #64]
  3d4bc0:	e1a0e00f 	mov	lr, pc
  3d4bc4:	e593f1b4 	ldr	pc, [r3, #436]
  3d4bc8:	eaffffe6 	b	3d4b68 <_ZN15ContactListener9PostSolveEP9b2ContactPK16b2ContactImpulse+0xf0>
  3d4bcc:	e5943000 	ldr	r3, [r4]
  3d4bd0:	e1a00004 	mov	r0, r4
  3d4bd4:	e5961040 	ldr	r1, [r6, #64]
  3d4bd8:	e1a0e00f 	mov	lr, pc
  3d4bdc:	e593f1b4 	ldr	pc, [r3, #436]
  3d4be0:	eaffffba 	b	3d4ad0 <_ZN15ContactListener9PostSolveEP9b2ContactPK16b2ContactImpulse+0x58>
  3d4be4:	e1a00005 	mov	r0, r5
  3d4be8:	e8bd4070 	pop	{r4, r5, r6, lr}
  3d4bec:	ea094b95 	b	627a48 <_ZN7Vehicle10setCrashedEv>
