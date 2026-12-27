/* _ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE
 * Script::findObject(std::basic_string<char, std::char_traits<char>, GameAllocator<char> > const&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5719
 * Address: 0x00482a7c  Size: 0x338
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:Script; source candidate from embedded path
 * Source file candidate: Script.cpp
 * Section: .text
 * Alias symbol indices: 5719
 * Status: analysis listing
 */

00482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>:
  482a7c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  482a80:	e1a04001 	mov	r4, r1
  482a84:	e1a05000 	mov	r5, r0
  482a88:	e1a00001 	mov	r0, r1
  482a8c:	e59f12e4 	ldr	r1, [pc, #740]	; 482d78 <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x2fc>
  482a90:	e08f1001 	add	r1, pc, r1
  482a94:	ebfdd582 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  482a98:	e3500000 	cmp	r0, #0	; 0x0
  482a9c:	1a000003 	bne	482ab0 <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x34>
  482aa0:	e59f32d4 	ldr	r3, [pc, #724]	; 482d7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x300>
  482aa4:	e79f3003 	ldr	r3, [pc, r3]
  482aa8:	e5930000 	ldr	r0, [r3]
  482aac:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  482ab0:	e59f12c8 	ldr	r1, [pc, #712]	; 482d80 <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x304>
  482ab4:	e1a00004 	mov	r0, r4
  482ab8:	e08f1001 	add	r1, pc, r1
  482abc:	ebfdd578 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  482ac0:	e3500000 	cmp	r0, #0	; 0x0
  482ac4:	1a000001 	bne	482ad0 <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x54>
  482ac8:	e3a00000 	mov	r0, #0	; 0x0
  482acc:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  482ad0:	e59f12ac 	ldr	r1, [pc, #684]	; 482d84 <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x308>
  482ad4:	e1a00004 	mov	r0, r4
  482ad8:	e08f1001 	add	r1, pc, r1
  482adc:	ebfdd570 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  482ae0:	e3500000 	cmp	r0, #0	; 0x0
  482ae4:	05950018 	ldreq	r0, [r5, #24]
  482ae8:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  482aec:	e59f1294 	ldr	r1, [pc, #660]	; 482d88 <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x30c>
  482af0:	e1a00004 	mov	r0, r4
  482af4:	e08f1001 	add	r1, pc, r1
  482af8:	ebfdd569 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  482afc:	e3500000 	cmp	r0, #0	; 0x0
  482b00:	1a000004 	bne	482b18 <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x9c>
  482b04:	e5953018 	ldr	r3, [r5, #24]
  482b08:	e3530000 	cmp	r3, #0	; 0x0
  482b0c:	15930834 	ldrne	r0, [r3, #2100]
  482b10:	18bd81f0 	popne	{r4, r5, r6, r7, r8, pc}
  482b14:	eaffffeb 	b	482ac8 <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x4c>
  482b18:	e59f126c 	ldr	r1, [pc, #620]	; 482d8c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x310>
  482b1c:	e1a00004 	mov	r0, r4
  482b20:	e08f1001 	add	r1, pc, r1
  482b24:	ebfdd55e 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  482b28:	e3500000 	cmp	r0, #0	; 0x0
  482b2c:	1a000004 	bne	482b44 <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xc8>
  482b30:	e5953018 	ldr	r3, [r5, #24]
  482b34:	e3530000 	cmp	r3, #0	; 0x0
  482b38:	15930838 	ldrne	r0, [r3, #2104]
  482b3c:	18bd81f0 	popne	{r4, r5, r6, r7, r8, pc}
  482b40:	eaffffe0 	b	482ac8 <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x4c>
  482b44:	e59f1244 	ldr	r1, [pc, #580]	; 482d90 <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x314>
  482b48:	e1a00004 	mov	r0, r4
  482b4c:	e08f1001 	add	r1, pc, r1
  482b50:	ebfdd553 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  482b54:	e3500000 	cmp	r0, #0	; 0x0
  482b58:	1a00000c 	bne	482b90 <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x114>
  482b5c:	e5950018 	ldr	r0, [r5, #24]
  482b60:	e3500000 	cmp	r0, #0	; 0x0
  482b64:	0affffd7 	beq	482ac8 <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x4c>
  482b68:	e590304c 	ldr	r3, [r0, #76]
  482b6c:	e3a04002 	mov	r4, #2	; 0x2
  482b70:	e3a05000 	mov	r5, #0	; 0x0
  482b74:	e1c361d8 	ldrd	r6, [r3, #24]
  482b78:	e0062004 	and	r2, r6, r4
  482b7c:	e0073005 	and	r3, r7, r5
  482b80:	e1921003 	orrs	r1, r2, r3
  482b84:	0affffcf 	beq	482ac8 <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x4c>
  482b88:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  482b8c:	ea03ef56 	b	57e8ec <_ZN9Character12getGuardZoneEv>
  482b90:	e59f11fc 	ldr	r1, [pc, #508]	; 482d94 <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x318>
  482b94:	e1a00004 	mov	r0, r4
  482b98:	e08f1001 	add	r1, pc, r1
  482b9c:	ebfdd540 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  482ba0:	e3500000 	cmp	r0, #0	; 0x0
  482ba4:	0affffc7 	beq	482ac8 <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x4c>
  482ba8:	e59f11e8 	ldr	r1, [pc, #488]	; 482d98 <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x31c>
  482bac:	e1a00004 	mov	r0, r4
  482bb0:	e08f1001 	add	r1, pc, r1
  482bb4:	ebfdd53a 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  482bb8:	e3500000 	cmp	r0, #0	; 0x0
  482bbc:	0a00000a 	beq	482bec <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x170>
  482bc0:	e59f11d4 	ldr	r1, [pc, #468]	; 482d9c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x320>
  482bc4:	e1a00004 	mov	r0, r4
  482bc8:	e08f1001 	add	r1, pc, r1
  482bcc:	ebfdd534 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  482bd0:	e3500000 	cmp	r0, #0	; 0x0
  482bd4:	1a000009 	bne	482c00 <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x184>
  482bd8:	e5953018 	ldr	r3, [r5, #24]
  482bdc:	e3530000 	cmp	r3, #0	; 0x0
  482be0:	1593083c 	ldrne	r0, [r3, #2108]
  482be4:	18bd81f0 	popne	{r4, r5, r6, r7, r8, pc}
  482be8:	eaffffb6 	b	482ac8 <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x4c>
  482bec:	e5953018 	ldr	r3, [r5, #24]
  482bf0:	e3530000 	cmp	r3, #0	; 0x0
  482bf4:	0affffb3 	beq	482ac8 <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x4c>
  482bf8:	e5930960 	ldr	r0, [r3, #2400]
  482bfc:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  482c00:	e59f1198 	ldr	r1, [pc, #408]	; 482da0 <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x324>
  482c04:	e1a00004 	mov	r0, r4
  482c08:	e08f1001 	add	r1, pc, r1
  482c0c:	ebfdd524 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  482c10:	e3500000 	cmp	r0, #0	; 0x0
  482c14:	0a000016 	beq	482c74 <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1f8>
  482c18:	e59f1184 	ldr	r1, [pc, #388]	; 482da4 <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x328>
  482c1c:	e1a00004 	mov	r0, r4
  482c20:	e08f1001 	add	r1, pc, r1
  482c24:	ebfdd51e 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  482c28:	e3500000 	cmp	r0, #0	; 0x0
  482c2c:	0a00002f 	beq	482cf0 <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x274>
  482c30:	e59f1170 	ldr	r1, [pc, #368]	; 482da8 <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x32c>
  482c34:	e1a00004 	mov	r0, r4
  482c38:	e08f1001 	add	r1, pc, r1
  482c3c:	ebfdd518 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  482c40:	e3500000 	cmp	r0, #0	; 0x0
  482c44:	0a000018 	beq	482cac <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x230>
  482c48:	e59f115c 	ldr	r1, [pc, #348]	; 482dac <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x330>
  482c4c:	e1a00004 	mov	r0, r4
  482c50:	e08f1001 	add	r1, pc, r1
  482c54:	ebfdd512 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  482c58:	e3500000 	cmp	r0, #0	; 0x0
  482c5c:	1a00000f 	bne	482ca0 <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x224>
  482c60:	e59f3148 	ldr	r3, [pc, #328]	; 482db0 <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x334>
  482c64:	e79f3003 	ldr	r3, [pc, r3]
  482c68:	e5933000 	ldr	r3, [r3]
  482c6c:	e5930bec 	ldr	r0, [r3, #3052]
  482c70:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  482c74:	e5953018 	ldr	r3, [r5, #24]
  482c78:	e3a04002 	mov	r4, #2	; 0x2
  482c7c:	e3a05000 	mov	r5, #0	; 0x0
  482c80:	e593204c 	ldr	r2, [r3, #76]
  482c84:	e1c261d8 	ldrd	r6, [r2, #24]
  482c88:	e0060004 	and	r0, r6, r4
  482c8c:	e0071005 	and	r1, r7, r5
  482c90:	e1902001 	orrs	r2, r0, r1
  482c94:	15930850 	ldrne	r0, [r3, #2128]
  482c98:	18bd81f0 	popne	{r4, r5, r6, r7, r8, pc}
  482c9c:	eaffff89 	b	482ac8 <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x4c>
  482ca0:	e1a00004 	mov	r0, r4
  482ca4:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  482ca8:	ea034e48 	b	5565d0 <_ZN13ScriptManager10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  482cac:	e5953018 	ldr	r3, [r5, #24]
  482cb0:	e3a04002 	mov	r4, #2	; 0x2
  482cb4:	e3a05000 	mov	r5, #0	; 0x0
  482cb8:	e593204c 	ldr	r2, [r3, #76]
  482cbc:	e1c261d8 	ldrd	r6, [r2, #24]
  482cc0:	e0060004 	and	r0, r6, r4
  482cc4:	e0071005 	and	r1, r7, r5
  482cc8:	e1902001 	orrs	r2, r0, r1
  482ccc:	0affff7d 	beq	482ac8 <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x4c>
  482cd0:	e5933850 	ldr	r3, [r3, #2128]
  482cd4:	e593204c 	ldr	r2, [r3, #76]
  482cd8:	e1c261d8 	ldrd	r6, [r2, #24]
  482cdc:	e0060004 	and	r0, r6, r4
  482ce0:	e0071005 	and	r1, r7, r5
  482ce4:	e1902001 	orrs	r2, r0, r1
  482ce8:	0affff76 	beq	482ac8 <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x4c>
  482cec:	eaffffc1 	b	482bf8 <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x17c>
  482cf0:	e5953018 	ldr	r3, [r5, #24]
  482cf4:	e3a04002 	mov	r4, #2	; 0x2
  482cf8:	e3a05000 	mov	r5, #0	; 0x0
  482cfc:	e593204c 	ldr	r2, [r3, #76]
  482d00:	e1c261d8 	ldrd	r6, [r2, #24]
  482d04:	e0060004 	and	r0, r6, r4
  482d08:	e0071005 	and	r1, r7, r5
  482d0c:	e1902001 	orrs	r2, r0, r1
  482d10:	0affff6c 	beq	482ac8 <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x4c>
  482d14:	e5933850 	ldr	r3, [r3, #2128]
  482d18:	e593204c 	ldr	r2, [r3, #76]
  482d1c:	e1c261d8 	ldrd	r6, [r2, #24]
  482d20:	e0060004 	and	r0, r6, r4
  482d24:	e0071005 	and	r1, r7, r5
  482d28:	e1902001 	orrs	r2, r0, r1
  482d2c:	0affff65 	beq	482ac8 <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x4c>
  482d30:	e5932884 	ldr	r2, [r3, #2180]
  482d34:	e3520000 	cmp	r2, #0	; 0x0
  482d38:	0affff62 	beq	482ac8 <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x4c>
  482d3c:	e30028b8 	movw	r2, #2232	; 0x8b8
  482d40:	e3a04c01 	mov	r4, #256	; 0x100
  482d44:	e3a05000 	mov	r5, #0	; 0x0
  482d48:	e18360d2 	ldrd	r6, [r3, r2]
  482d4c:	e0060004 	and	r0, r6, r4
  482d50:	e0071005 	and	r1, r7, r5
  482d54:	e3500c01 	cmp	r0, #256	; 0x100
  482d58:	1affff5a 	bne	482ac8 <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x4c>
  482d5c:	e3510000 	cmp	r1, #0	; 0x0
  482d60:	1affff58 	bne	482ac8 <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x4c>
  482d64:	e1a00003 	mov	r0, r3
  482d68:	e5933000 	ldr	r3, [r3]
  482d6c:	e1a0e00f 	mov	lr, pc
  482d70:	e593f140 	ldr	pc, [r3, #320]
  482d74:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  482d78:	008d133c 	.word	0x008d133c
  482d7c:	00a06148 	.word	0x00a06148
  482d80:	008b625c 	.word	0x008b625c
  482d84:	008b6244 	.word	0x008b6244
  482d88:	008b6230 	.word	0x008b6230
  482d8c:	008d1178 	.word	0x008d1178
  482d90:	008b61e0 	.word	0x008b61e0
  482d94:	008cb530 	.word	0x008cb530
  482d98:	008cb2e0 	.word	0x008cb2e0
  482d9c:	008cc780 	.word	0x008cc780
  482da0:	008cafdc 	.word	0x008cafdc
  482da4:	008b6118 	.word	0x008b6118
  482da8:	008b6114 	.word	0x008b6114
  482dac:	008b6110 	.word	0x008b6110
  482db0:	00a05f88 	.word	0x00a05f88
