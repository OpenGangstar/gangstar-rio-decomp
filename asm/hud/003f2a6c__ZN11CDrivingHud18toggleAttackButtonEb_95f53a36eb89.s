/* _ZN11CDrivingHud18toggleAttackButtonEb
 * CDrivingHud::toggleAttackButton(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6555
 * Address: 0x003f2a6c  Size: 0x190
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CDrivingHud
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6555
 * Status: analysis listing
 */

003f2a6c <_ZN11CDrivingHud18toggleAttackButtonEb>:
  3f2a6c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3f2a70:	e5d03004 	ldrb	r3, [r0, #4]
  3f2a74:	e3530000 	cmp	r3, #0	; 0x0
  3f2a78:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  3f2a7c:	e3510000 	cmp	r1, #0	; 0x0
  3f2a80:	0a000016 	beq	3f2ae0 <_ZN11CDrivingHud18toggleAttackButtonEb+0x74>
  3f2a84:	e5901010 	ldr	r1, [r0, #16]
  3f2a88:	e5913024 	ldr	r3, [r1, #36]
  3f2a8c:	e3530807 	cmp	r3, #458752	; 0x70000
  3f2a90:	0a00004d 	beq	3f2bcc <_ZN11CDrivingHud18toggleAttackButtonEb+0x160>
  3f2a94:	e3002008 	movw	r2, #8	; 0x8
  3f2a98:	e3402030 	movt	r2, #48	; 0x30
  3f2a9c:	e1530002 	cmp	r3, r2
  3f2aa0:	0a000025 	beq	3f2b3c <_ZN11CDrivingHud18toggleAttackButtonEb+0xd0>
  3f2aa4:	e30c2004 	movw	r2, #49156	; 0xc004
  3f2aa8:	e1530002 	cmp	r3, r2
  3f2aac:	18bd81f0 	popne	{r4, r5, r6, r7, r8, pc}
  3f2ab0:	e1c060d8 	ldrd	r6, [r0, #8]
  3f2ab4:	e3a04901 	mov	r4, #16384	; 0x4000
  3f2ab8:	e3a05000 	mov	r5, #0	; 0x0
  3f2abc:	e1873005 	orr	r3, r7, r5
  3f2ac0:	e1862004 	orr	r2, r6, r4
  3f2ac4:	e1c020f8 	strd	r2, [r0, #8]
  3f2ac8:	e5913044 	ldr	r3, [r1, #68]
  3f2acc:	e1a00003 	mov	r0, r3
  3f2ad0:	e5933000 	ldr	r3, [r3]
  3f2ad4:	e1a0e00f 	mov	lr, pc
  3f2ad8:	e593f014 	ldr	pc, [r3, #20]
  3f2adc:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3f2ae0:	e5901010 	ldr	r1, [r0, #16]
  3f2ae4:	e5913024 	ldr	r3, [r1, #36]
  3f2ae8:	e3530807 	cmp	r3, #458752	; 0x70000
  3f2aec:	0a00002a 	beq	3f2b9c <_ZN11CDrivingHud18toggleAttackButtonEb+0x130>
  3f2af0:	e3002008 	movw	r2, #8	; 0x8
  3f2af4:	e3402030 	movt	r2, #48	; 0x30
  3f2af8:	e1530002 	cmp	r3, r2
  3f2afc:	0a00001a 	beq	3f2b6c <_ZN11CDrivingHud18toggleAttackButtonEb+0x100>
  3f2b00:	e30c2004 	movw	r2, #49156	; 0xc004
  3f2b04:	e1530002 	cmp	r3, r2
  3f2b08:	18bd81f0 	popne	{r4, r5, r6, r7, r8, pc}
  3f2b0c:	e1c060d8 	ldrd	r6, [r0, #8]
  3f2b10:	e3e04901 	mvn	r4, #16384	; 0x4000
  3f2b14:	e3e05000 	mvn	r5, #0	; 0x0
  3f2b18:	e0073005 	and	r3, r7, r5
  3f2b1c:	e0062004 	and	r2, r6, r4
  3f2b20:	e1c020f8 	strd	r2, [r0, #8]
  3f2b24:	e5913044 	ldr	r3, [r1, #68]
  3f2b28:	e1a00003 	mov	r0, r3
  3f2b2c:	e5933000 	ldr	r3, [r3]
  3f2b30:	e1a0e00f 	mov	lr, pc
  3f2b34:	e593f010 	ldr	pc, [r3, #16]
  3f2b38:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3f2b3c:	e1c060d8 	ldrd	r6, [r0, #8]
  3f2b40:	e3a04601 	mov	r4, #1048576	; 0x100000
  3f2b44:	e3a05000 	mov	r5, #0	; 0x0
  3f2b48:	e1873005 	orr	r3, r7, r5
  3f2b4c:	e1862004 	orr	r2, r6, r4
  3f2b50:	e1c020f8 	strd	r2, [r0, #8]
  3f2b54:	e5913080 	ldr	r3, [r1, #128]
  3f2b58:	e1a00003 	mov	r0, r3
  3f2b5c:	e5933000 	ldr	r3, [r3]
  3f2b60:	e1a0e00f 	mov	lr, pc
  3f2b64:	e593f014 	ldr	pc, [r3, #20]
  3f2b68:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3f2b6c:	e1c060d8 	ldrd	r6, [r0, #8]
  3f2b70:	e3e04601 	mvn	r4, #1048576	; 0x100000
  3f2b74:	e3e05000 	mvn	r5, #0	; 0x0
  3f2b78:	e0073005 	and	r3, r7, r5
  3f2b7c:	e0062004 	and	r2, r6, r4
  3f2b80:	e1c020f8 	strd	r2, [r0, #8]
  3f2b84:	e5913080 	ldr	r3, [r1, #128]
  3f2b88:	e1a00003 	mov	r0, r3
  3f2b8c:	e5933000 	ldr	r3, [r3]
  3f2b90:	e1a0e00f 	mov	lr, pc
  3f2b94:	e593f010 	ldr	pc, [r3, #16]
  3f2b98:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3f2b9c:	e1c060d8 	ldrd	r6, [r0, #8]
  3f2ba0:	e3e04801 	mvn	r4, #65536	; 0x10000
  3f2ba4:	e3e05000 	mvn	r5, #0	; 0x0
  3f2ba8:	e0073005 	and	r3, r7, r5
  3f2bac:	e0062004 	and	r2, r6, r4
  3f2bb0:	e1c020f8 	strd	r2, [r0, #8]
  3f2bb4:	e5913078 	ldr	r3, [r1, #120]
  3f2bb8:	e1a00003 	mov	r0, r3
  3f2bbc:	e5933000 	ldr	r3, [r3]
  3f2bc0:	e1a0e00f 	mov	lr, pc
  3f2bc4:	e593f010 	ldr	pc, [r3, #16]
  3f2bc8:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3f2bcc:	e1c060d8 	ldrd	r6, [r0, #8]
  3f2bd0:	e3a04801 	mov	r4, #65536	; 0x10000
  3f2bd4:	e3a05000 	mov	r5, #0	; 0x0
  3f2bd8:	e1873005 	orr	r3, r7, r5
  3f2bdc:	e1862004 	orr	r2, r6, r4
  3f2be0:	e1c020f8 	strd	r2, [r0, #8]
  3f2be4:	e5913078 	ldr	r3, [r1, #120]
  3f2be8:	e1a00003 	mov	r0, r3
  3f2bec:	e5933000 	ldr	r3, [r3]
  3f2bf0:	e1a0e00f 	mov	lr, pc
  3f2bf4:	e593f014 	ldr	pc, [r3, #20]
  3f2bf8:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
