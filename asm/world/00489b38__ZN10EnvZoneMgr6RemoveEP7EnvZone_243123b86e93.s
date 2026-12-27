/* _ZN10EnvZoneMgr6RemoveEP7EnvZone
 * EnvZoneMgr::Remove(EnvZone*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19032
 * Address: 0x00489b38  Size: 0x1ec
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:EnvZoneMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19032
 * Status: analysis listing
 */

00489b38 <_ZN10EnvZoneMgr6RemoveEP7EnvZone>:
  489b38:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  489b3c:	e590c020 	ldr	ip, [r0, #32]
  489b40:	e5906024 	ldr	r6, [r0, #36]
  489b44:	e1a04000 	mov	r4, r0
  489b48:	e06c6006 	rsb	r6, ip, r6
  489b4c:	e1b06146 	asrs	r6, r6, #2
  489b50:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  489b54:	e59c3000 	ldr	r3, [ip]
  489b58:	e1530001 	cmp	r3, r1
  489b5c:	03a05000 	moveq	r5, #0	; 0x0
  489b60:	0a000009 	beq	489b8c <_ZN10EnvZoneMgr6RemoveEP7EnvZone+0x54>
  489b64:	e3a03000 	mov	r3, #0	; 0x0
  489b68:	ea000002 	b	489b78 <_ZN10EnvZoneMgr6RemoveEP7EnvZone+0x40>
  489b6c:	e79c2103 	ldr	r2, [ip, r3, lsl #2]
  489b70:	e1520001 	cmp	r2, r1
  489b74:	0a000004 	beq	489b8c <_ZN10EnvZoneMgr6RemoveEP7EnvZone+0x54>
  489b78:	e2833001 	add	r3, r3, #1	; 0x1
  489b7c:	e1530006 	cmp	r3, r6
  489b80:	e1a05103 	lsl	r5, r3, #2
  489b84:	1afffff8 	bne	489b6c <_ZN10EnvZoneMgr6RemoveEP7EnvZone+0x34>
  489b88:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  489b8c:	e1a00001 	mov	r0, r1
  489b90:	e3a01000 	mov	r1, #0	; 0x0
  489b94:	ebfffd1a 	bl	489004 <_ZN7EnvZone10DeactivateEi>
  489b98:	e5943020 	ldr	r3, [r4, #32]
  489b9c:	e2466001 	sub	r6, r6, #1	; 0x1
  489ba0:	e7931106 	ldr	r1, [r3, r6, lsl #2]
  489ba4:	e1a00106 	lsl	r0, r6, #2
  489ba8:	e7831005 	str	r1, [r3, r5]
  489bac:	e5942020 	ldr	r2, [r4, #32]
  489bb0:	e5945024 	ldr	r5, [r4, #36]
  489bb4:	e0623005 	rsb	r3, r2, r5
  489bb8:	e1a03143 	asr	r3, r3, #2
  489bbc:	e1560003 	cmp	r6, r3
  489bc0:	30822000 	addcc	r2, r2, r0
  489bc4:	35842024 	strcc	r2, [r4, #36]
  489bc8:	38bd87f0 	popcc	{r4, r5, r6, r7, r8, r9, sl, pc}
  489bcc:	e0566003 	subs	r6, r6, r3
  489bd0:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  489bd4:	e5943028 	ldr	r3, [r4, #40]
  489bd8:	e0653003 	rsb	r3, r5, r3
  489bdc:	e1560143 	cmp	r6, r3, asr #2
  489be0:	8a00000a 	bhi	489c10 <_ZN10EnvZoneMgr6RemoveEP7EnvZone+0xd8>
  489be4:	e1a03006 	mov	r3, r6
  489be8:	e3a02000 	mov	r2, #0	; 0x0
  489bec:	e3550000 	cmp	r5, #0	; 0x0
  489bf0:	15852000 	strne	r2, [r5]
  489bf4:	e2533001 	subs	r3, r3, #1	; 0x1
  489bf8:	e2855004 	add	r5, r5, #4	; 0x4
  489bfc:	1afffffa 	bne	489bec <_ZN10EnvZoneMgr6RemoveEP7EnvZone+0xb4>
  489c00:	e5943024 	ldr	r3, [r4, #36]
  489c04:	e0836106 	add	r6, r3, r6, lsl #2
  489c08:	e5846024 	str	r6, [r4, #36]
  489c0c:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  489c10:	e59f2108 	ldr	r2, [pc, #264]	; 489d20 <_ZN10EnvZoneMgr6RemoveEP7EnvZone+0x1e8>
  489c14:	e2840020 	add	r0, r4, #32	; 0x20
  489c18:	e1a01006 	mov	r1, r6
  489c1c:	e08f2002 	add	r2, pc, r2
  489c20:	eb002a35 	bl	4944fc <_ZNKSt6vectorIP7EnvZone13GameAllocatorIS1_EE12_M_check_lenEjPKc>
  489c24:	e594a020 	ldr	sl, [r4, #32]
  489c28:	e06aa005 	rsb	sl, sl, r5
  489c2c:	e1a0a14a 	asr	sl, sl, #2
  489c30:	e2508000 	subs	r8, r0, #0	; 0x0
  489c34:	01a07008 	moveq	r7, r8
  489c38:	1a000033 	bne	489d0c <_ZN10EnvZoneMgr6RemoveEP7EnvZone+0x1d4>
  489c3c:	e087a10a 	add	sl, r7, sl, lsl #2
  489c40:	e1a03006 	mov	r3, r6
  489c44:	e3a02000 	mov	r2, #0	; 0x0
  489c48:	e35a0000 	cmp	sl, #0	; 0x0
  489c4c:	158a2000 	strne	r2, [sl]
  489c50:	e2533001 	subs	r3, r3, #1	; 0x1
  489c54:	e28aa004 	add	sl, sl, #4	; 0x4
  489c58:	1afffffa 	bne	489c48 <_ZN10EnvZoneMgr6RemoveEP7EnvZone+0x110>
  489c5c:	e5942020 	ldr	r2, [r4, #32]
  489c60:	e1520005 	cmp	r2, r5
  489c64:	01a03007 	moveq	r3, r7
  489c68:	0a00000c 	beq	489ca0 <_ZN10EnvZoneMgr6RemoveEP7EnvZone+0x168>
  489c6c:	e2820004 	add	r0, r2, #4	; 0x4
  489c70:	e0600005 	rsb	r0, r0, r5
  489c74:	e3c00003 	bic	r0, r0, #3	; 0x3
  489c78:	e2800004 	add	r0, r0, #4	; 0x4
  489c7c:	e0871003 	add	r1, r7, r3
  489c80:	e3510000 	cmp	r1, #0	; 0x0
  489c84:	17921003 	ldrne	r1, [r2, r3]
  489c88:	17871003 	strne	r1, [r7, r3]
  489c8c:	e2833004 	add	r3, r3, #4	; 0x4
  489c90:	e1530000 	cmp	r3, r0
  489c94:	1afffff8 	bne	489c7c <_ZN10EnvZoneMgr6RemoveEP7EnvZone+0x144>
  489c98:	e0822003 	add	r2, r2, r3
  489c9c:	e0873003 	add	r3, r7, r3
  489ca0:	e5941024 	ldr	r1, [r4, #36]
  489ca4:	e0836106 	add	r6, r3, r6, lsl #2
  489ca8:	e1510002 	cmp	r1, r2
  489cac:	0a00000c 	beq	489ce4 <_ZN10EnvZoneMgr6RemoveEP7EnvZone+0x1ac>
  489cb0:	e2820004 	add	r0, r2, #4	; 0x4
  489cb4:	e3a03000 	mov	r3, #0	; 0x0
  489cb8:	e0601001 	rsb	r1, r0, r1
  489cbc:	e3c10003 	bic	r0, r1, #3	; 0x3
  489cc0:	e2800004 	add	r0, r0, #4	; 0x4
  489cc4:	e0861003 	add	r1, r6, r3
  489cc8:	e3510000 	cmp	r1, #0	; 0x0
  489ccc:	17921003 	ldrne	r1, [r2, r3]
  489cd0:	17861003 	strne	r1, [r6, r3]
  489cd4:	e2833004 	add	r3, r3, #4	; 0x4
  489cd8:	e1530000 	cmp	r3, r0
  489cdc:	1afffff8 	bne	489cc4 <_ZN10EnvZoneMgr6RemoveEP7EnvZone+0x18c>
  489ce0:	e0866003 	add	r6, r6, r3
  489ce4:	e5940020 	ldr	r0, [r4, #32]
  489ce8:	e3500000 	cmp	r0, #0	; 0x0
  489cec:	0a000001 	beq	489cf8 <_ZN10EnvZoneMgr6RemoveEP7EnvZone+0x1c0>
  489cf0:	e3a01000 	mov	r1, #0	; 0x0
  489cf4:	ebfc09a1 	bl	38c380 <_Z10CustomFreePvi>
  489cf8:	e0878008 	add	r8, r7, r8
  489cfc:	e5846024 	str	r6, [r4, #36]
  489d00:	e5848028 	str	r8, [r4, #40]
  489d04:	e5847020 	str	r7, [r4, #32]
  489d08:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  489d0c:	e1a08108 	lsl	r8, r8, #2
  489d10:	e1a00008 	mov	r0, r8
  489d14:	ebfc0993 	bl	38c368 <_Z11CustomAllocj>
  489d18:	e1a07000 	mov	r7, r0
  489d1c:	eaffffc6 	b	489c3c <_ZN10EnvZoneMgr6RemoveEP7EnvZone+0x104>
  489d20:	00805b8c 	.word	0x00805b8c
