/* _ZNK15TouchScreenBase14getTouchIDListEv
 * TouchScreenBase::getTouchIDList() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32942
 * Address: 0x00530a50  Size: 0x3f8
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenBase
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32942
 * Status: analysis listing
 */

00530a50 <_ZNK15TouchScreenBase14getTouchIDListEv>:
  530a50:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  530a54:	e1a0b000 	mov	fp, r0
  530a58:	e24ddf83 	sub	sp, sp, #524	; 0x20c
  530a5c:	e1a04001 	mov	r4, r1
  530a60:	e58b0000 	str	r0, [fp]
  530a64:	e58b0004 	str	r0, [fp, #4]
  530a68:	e5d13034 	ldrb	r3, [r1, #52]
  530a6c:	e3530000 	cmp	r3, #0	; 0x0
  530a70:	0a000006 	beq	530a90 <_ZNK15TouchScreenBase14getTouchIDListEv+0x40>
  530a74:	e3a0000c 	mov	r0, #12	; 0xc
  530a78:	ebf96e3a 	bl	38c368 <_Z11CustomAllocj>
  530a7c:	e1a0100b 	mov	r1, fp
  530a80:	e3700008 	cmn	r0, #8	; 0x8
  530a84:	13a03000 	movne	r3, #0	; 0x0
  530a88:	15803008 	strne	r3, [r0, #8]
  530a8c:	eb1c2a63 	bl	c3b420 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32e4>
  530a90:	e5d4306c 	ldrb	r3, [r4, #108]
  530a94:	e3530000 	cmp	r3, #0	; 0x0
  530a98:	0a000006 	beq	530ab8 <_ZNK15TouchScreenBase14getTouchIDListEv+0x68>
  530a9c:	e3a0000c 	mov	r0, #12	; 0xc
  530aa0:	ebf96e30 	bl	38c368 <_Z11CustomAllocj>
  530aa4:	e1a0100b 	mov	r1, fp
  530aa8:	e3700008 	cmn	r0, #8	; 0x8
  530aac:	13a03001 	movne	r3, #1	; 0x1
  530ab0:	15803008 	strne	r3, [r0, #8]
  530ab4:	eb1c2a59 	bl	c3b420 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32e4>
  530ab8:	e5d430a4 	ldrb	r3, [r4, #164]
  530abc:	e3530000 	cmp	r3, #0	; 0x0
  530ac0:	0a000006 	beq	530ae0 <_ZNK15TouchScreenBase14getTouchIDListEv+0x90>
  530ac4:	e3a0000c 	mov	r0, #12	; 0xc
  530ac8:	ebf96e26 	bl	38c368 <_Z11CustomAllocj>
  530acc:	e1a0100b 	mov	r1, fp
  530ad0:	e3700008 	cmn	r0, #8	; 0x8
  530ad4:	13a03002 	movne	r3, #2	; 0x2
  530ad8:	15803008 	strne	r3, [r0, #8]
  530adc:	eb1c2a4f 	bl	c3b420 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32e4>
  530ae0:	e5d430dc 	ldrb	r3, [r4, #220]
  530ae4:	e3530000 	cmp	r3, #0	; 0x0
  530ae8:	0a000006 	beq	530b08 <_ZNK15TouchScreenBase14getTouchIDListEv+0xb8>
  530aec:	e3a0000c 	mov	r0, #12	; 0xc
  530af0:	ebf96e1c 	bl	38c368 <_Z11CustomAllocj>
  530af4:	e1a0100b 	mov	r1, fp
  530af8:	e3700008 	cmn	r0, #8	; 0x8
  530afc:	13a03003 	movne	r3, #3	; 0x3
  530b00:	15803008 	strne	r3, [r0, #8]
  530b04:	eb1c2a45 	bl	c3b420 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32e4>
  530b08:	e5d43114 	ldrb	r3, [r4, #276]
  530b0c:	e3530000 	cmp	r3, #0	; 0x0
  530b10:	0a000006 	beq	530b30 <_ZNK15TouchScreenBase14getTouchIDListEv+0xe0>
  530b14:	e3a0000c 	mov	r0, #12	; 0xc
  530b18:	ebf96e12 	bl	38c368 <_Z11CustomAllocj>
  530b1c:	e1a0100b 	mov	r1, fp
  530b20:	e3700008 	cmn	r0, #8	; 0x8
  530b24:	13a03004 	movne	r3, #4	; 0x4
  530b28:	15803008 	strne	r3, [r0, #8]
  530b2c:	eb1c2a3b 	bl	c3b420 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32e4>
  530b30:	e5d4314c 	ldrb	r3, [r4, #332]
  530b34:	e3530000 	cmp	r3, #0	; 0x0
  530b38:	0a000006 	beq	530b58 <_ZNK15TouchScreenBase14getTouchIDListEv+0x108>
  530b3c:	e3a0000c 	mov	r0, #12	; 0xc
  530b40:	ebf96e08 	bl	38c368 <_Z11CustomAllocj>
  530b44:	e1a0100b 	mov	r1, fp
  530b48:	e3700008 	cmn	r0, #8	; 0x8
  530b4c:	13a03005 	movne	r3, #5	; 0x5
  530b50:	15803008 	strne	r3, [r0, #8]
  530b54:	eb1c2a31 	bl	c3b420 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32e4>
  530b58:	e5d43184 	ldrb	r3, [r4, #388]
  530b5c:	e3530000 	cmp	r3, #0	; 0x0
  530b60:	0a000006 	beq	530b80 <_ZNK15TouchScreenBase14getTouchIDListEv+0x130>
  530b64:	e3a0000c 	mov	r0, #12	; 0xc
  530b68:	ebf96dfe 	bl	38c368 <_Z11CustomAllocj>
  530b6c:	e1a0100b 	mov	r1, fp
  530b70:	e3700008 	cmn	r0, #8	; 0x8
  530b74:	13a03006 	movne	r3, #6	; 0x6
  530b78:	15803008 	strne	r3, [r0, #8]
  530b7c:	eb1c2a27 	bl	c3b420 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32e4>
  530b80:	e5d431bc 	ldrb	r3, [r4, #444]
  530b84:	e3530000 	cmp	r3, #0	; 0x0
  530b88:	0a000006 	beq	530ba8 <_ZNK15TouchScreenBase14getTouchIDListEv+0x158>
  530b8c:	e3a0000c 	mov	r0, #12	; 0xc
  530b90:	ebf96df4 	bl	38c368 <_Z11CustomAllocj>
  530b94:	e1a0100b 	mov	r1, fp
  530b98:	e3700008 	cmn	r0, #8	; 0x8
  530b9c:	13a03007 	movne	r3, #7	; 0x7
  530ba0:	15803008 	strne	r3, [r0, #8]
  530ba4:	eb1c2a1d 	bl	c3b420 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32e4>
  530ba8:	e59b1000 	ldr	r1, [fp]
  530bac:	e15b0001 	cmp	fp, r1
  530bb0:	0a000099 	beq	530e1c <_ZNK15TouchScreenBase14getTouchIDListEv+0x3cc>
  530bb4:	e5913000 	ldr	r3, [r1]
  530bb8:	e15b0003 	cmp	fp, r3
  530bbc:	0a000096 	beq	530e1c <_ZNK15TouchScreenBase14getTouchIDListEv+0x3cc>
  530bc0:	e28d4c02 	add	r4, sp, #512	; 0x200
  530bc4:	e1a0900d 	mov	r9, sp
  530bc8:	e1a0300d 	mov	r3, sp
  530bcc:	e1a02004 	mov	r2, r4
  530bd0:	e58d4200 	str	r4, [sp, #512]
  530bd4:	e58d4204 	str	r4, [sp, #516]
  530bd8:	e5833000 	str	r3, [r3]
  530bdc:	e5833004 	str	r3, [r3, #4]
  530be0:	e2833008 	add	r3, r3, #8	; 0x8
  530be4:	e1530002 	cmp	r3, r2
  530be8:	1afffffa 	bne	530bd8 <_ZNK15TouchScreenBase14getTouchIDListEv+0x188>
  530bec:	e1a0800d 	mov	r8, sp
  530bf0:	e59d0200 	ldr	r0, [sp, #512]
  530bf4:	e5912000 	ldr	r2, [r1]
  530bf8:	e1500001 	cmp	r0, r1
  530bfc:	0a000002 	beq	530c0c <_ZNK15TouchScreenBase14getTouchIDListEv+0x1bc>
  530c00:	e1500002 	cmp	r0, r2
  530c04:	0a000000 	beq	530c0c <_ZNK15TouchScreenBase14getTouchIDListEv+0x1bc>
  530c08:	eb1c29ed 	bl	c3b3c4 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3288>
  530c0c:	e1580009 	cmp	r8, r9
  530c10:	02888008 	addeq	r8, r8, #8	; 0x8
  530c14:	01a07009 	moveq	r7, r9
  530c18:	0a00002c 	beq	530cd0 <_ZNK15TouchScreenBase14getTouchIDListEv+0x280>
  530c1c:	e59d3000 	ldr	r3, [sp]
  530c20:	e1530009 	cmp	r3, r9
  530c24:	11a07009 	movne	r7, r9
  530c28:	0a00007e 	beq	530e28 <_ZNK15TouchScreenBase14getTouchIDListEv+0x3d8>
  530c2c:	e1570004 	cmp	r7, r4
  530c30:	0a00001d 	beq	530cac <_ZNK15TouchScreenBase14getTouchIDListEv+0x25c>
  530c34:	e5975000 	ldr	r5, [r7]
  530c38:	e59d3200 	ldr	r3, [sp, #512]
  530c3c:	e1550007 	cmp	r5, r7
  530c40:	0a000013 	beq	530c94 <_ZNK15TouchScreenBase14getTouchIDListEv+0x244>
  530c44:	e1530004 	cmp	r3, r4
  530c48:	1a000002 	bne	530c58 <_ZNK15TouchScreenBase14getTouchIDListEv+0x208>
  530c4c:	ea000016 	b	530cac <_ZNK15TouchScreenBase14getTouchIDListEv+0x25c>
  530c50:	e1560004 	cmp	r6, r4
  530c54:	0a000014 	beq	530cac <_ZNK15TouchScreenBase14getTouchIDListEv+0x25c>
  530c58:	e5952008 	ldr	r2, [r5, #8]
  530c5c:	e1a06003 	mov	r6, r3
  530c60:	e5931008 	ldr	r1, [r3, #8]
  530c64:	e1510002 	cmp	r1, r2
  530c68:	a5955000 	ldrge	r5, [r5]
  530c6c:	aa000004 	bge	530c84 <_ZNK15TouchScreenBase14getTouchIDListEv+0x234>
  530c70:	e5936000 	ldr	r6, [r3]
  530c74:	e1a01003 	mov	r1, r3
  530c78:	e1a00005 	mov	r0, r5
  530c7c:	e1a02006 	mov	r2, r6
  530c80:	eb1c29cf 	bl	c3b3c4 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3288>
  530c84:	e1570005 	cmp	r7, r5
  530c88:	e1a03006 	mov	r3, r6
  530c8c:	1affffef 	bne	530c50 <_ZNK15TouchScreenBase14getTouchIDListEv+0x200>
  530c90:	e1a03006 	mov	r3, r6
  530c94:	e1530004 	cmp	r3, r4
  530c98:	0a000003 	beq	530cac <_ZNK15TouchScreenBase14getTouchIDListEv+0x25c>
  530c9c:	e1a01003 	mov	r1, r3
  530ca0:	e1a00007 	mov	r0, r7
  530ca4:	e1a02004 	mov	r2, r4
  530ca8:	eb1c29c5 	bl	c3b3c4 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3288>
  530cac:	e1a01007 	mov	r1, r7
  530cb0:	e1a00004 	mov	r0, r4
  530cb4:	e2877008 	add	r7, r7, #8	; 0x8
  530cb8:	eb1c2997 	bl	c3b31c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31e0>
  530cbc:	e1570008 	cmp	r7, r8
  530cc0:	0a000044 	beq	530dd8 <_ZNK15TouchScreenBase14getTouchIDListEv+0x388>
  530cc4:	e5973000 	ldr	r3, [r7]
  530cc8:	e1530007 	cmp	r3, r7
  530ccc:	1affffd6 	bne	530c2c <_ZNK15TouchScreenBase14getTouchIDListEv+0x1dc>
  530cd0:	e1a01007 	mov	r1, r7
  530cd4:	e1a00004 	mov	r0, r4
  530cd8:	eb1c298f 	bl	c3b31c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31e0>
  530cdc:	e59b1000 	ldr	r1, [fp]
  530ce0:	e15b0001 	cmp	fp, r1
  530ce4:	1affffc1 	bne	530bf0 <_ZNK15TouchScreenBase14getTouchIDListEv+0x1a0>
  530ce8:	e2897008 	add	r7, r9, #8	; 0x8
  530cec:	e1580007 	cmp	r8, r7
  530cf0:	01a07008 	moveq	r7, r8
  530cf4:	0a000021 	beq	530d80 <_ZNK15TouchScreenBase14getTouchIDListEv+0x330>
  530cf8:	e5975000 	ldr	r5, [r7]
  530cfc:	e247a008 	sub	sl, r7, #8	; 0x8
  530d00:	e5173008 	ldr	r3, [r7, #-8]
  530d04:	e1550007 	cmp	r5, r7
  530d08:	0a000013 	beq	530d5c <_ZNK15TouchScreenBase14getTouchIDListEv+0x30c>
  530d0c:	e153000a 	cmp	r3, sl
  530d10:	1a000002 	bne	530d20 <_ZNK15TouchScreenBase14getTouchIDListEv+0x2d0>
  530d14:	ea000016 	b	530d74 <_ZNK15TouchScreenBase14getTouchIDListEv+0x324>
  530d18:	e15a0006 	cmp	sl, r6
  530d1c:	0a000014 	beq	530d74 <_ZNK15TouchScreenBase14getTouchIDListEv+0x324>
  530d20:	e5952008 	ldr	r2, [r5, #8]
  530d24:	e1a06003 	mov	r6, r3
  530d28:	e5931008 	ldr	r1, [r3, #8]
  530d2c:	e1510002 	cmp	r1, r2
  530d30:	a5955000 	ldrge	r5, [r5]
  530d34:	aa000004 	bge	530d4c <_ZNK15TouchScreenBase14getTouchIDListEv+0x2fc>
  530d38:	e5936000 	ldr	r6, [r3]
  530d3c:	e1a01003 	mov	r1, r3
  530d40:	e1a00005 	mov	r0, r5
  530d44:	e1a02006 	mov	r2, r6
  530d48:	eb1c299d 	bl	c3b3c4 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3288>
  530d4c:	e1550007 	cmp	r5, r7
  530d50:	e1a03006 	mov	r3, r6
  530d54:	1affffef 	bne	530d18 <_ZNK15TouchScreenBase14getTouchIDListEv+0x2c8>
  530d58:	e1a03006 	mov	r3, r6
  530d5c:	e15a0003 	cmp	sl, r3
  530d60:	0a000003 	beq	530d74 <_ZNK15TouchScreenBase14getTouchIDListEv+0x324>
  530d64:	e1a01003 	mov	r1, r3
  530d68:	e1a0200a 	mov	r2, sl
  530d6c:	e1a00007 	mov	r0, r7
  530d70:	eb1c2993 	bl	c3b3c4 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3288>
  530d74:	e2877008 	add	r7, r7, #8	; 0x8
  530d78:	e1570008 	cmp	r7, r8
  530d7c:	1affffdd 	bne	530cf8 <_ZNK15TouchScreenBase14getTouchIDListEv+0x2a8>
  530d80:	e2471008 	sub	r1, r7, #8	; 0x8
  530d84:	e1a0000b 	mov	r0, fp
  530d88:	eb1c2963 	bl	c3b31c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31e0>
  530d8c:	e2895c02 	add	r5, r9, #512	; 0x200
  530d90:	ea000001 	b	530d9c <_ZNK15TouchScreenBase14getTouchIDListEv+0x34c>
  530d94:	e1550009 	cmp	r5, r9
  530d98:	0a000016 	beq	530df8 <_ZNK15TouchScreenBase14getTouchIDListEv+0x3a8>
  530d9c:	e5350008 	ldr	r0, [r5, #-8]!
  530da0:	e1550000 	cmp	r5, r0
  530da4:	0afffffa 	beq	530d94 <_ZNK15TouchScreenBase14getTouchIDListEv+0x344>
  530da8:	e5906000 	ldr	r6, [r0]
  530dac:	e3a01000 	mov	r1, #0	; 0x0
  530db0:	ebf96d72 	bl	38c380 <_Z10CustomFreePvi>
  530db4:	e1550006 	cmp	r5, r6
  530db8:	0afffff5 	beq	530d94 <_ZNK15TouchScreenBase14getTouchIDListEv+0x344>
  530dbc:	e1a00006 	mov	r0, r6
  530dc0:	e3a01000 	mov	r1, #0	; 0x0
  530dc4:	e5906000 	ldr	r6, [r0]
  530dc8:	ebf96d6c 	bl	38c380 <_Z10CustomFreePvi>
  530dcc:	e1550006 	cmp	r5, r6
  530dd0:	0affffef 	beq	530d94 <_ZNK15TouchScreenBase14getTouchIDListEv+0x344>
  530dd4:	eafffff8 	b	530dbc <_ZNK15TouchScreenBase14getTouchIDListEv+0x36c>
  530dd8:	e1a01007 	mov	r1, r7
  530ddc:	e1a00004 	mov	r0, r4
  530de0:	eb1c294d 	bl	c3b31c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31e0>
  530de4:	e59b1000 	ldr	r1, [fp]
  530de8:	e2878008 	add	r8, r7, #8	; 0x8
  530dec:	e15b0001 	cmp	fp, r1
  530df0:	1affff7e 	bne	530bf0 <_ZNK15TouchScreenBase14getTouchIDListEv+0x1a0>
  530df4:	eaffffbb 	b	530ce8 <_ZNK15TouchScreenBase14getTouchIDListEv+0x298>
  530df8:	e59d0200 	ldr	r0, [sp, #512]
  530dfc:	e1500004 	cmp	r0, r4
  530e00:	0a000005 	beq	530e1c <_ZNK15TouchScreenBase14getTouchIDListEv+0x3cc>
  530e04:	e5905000 	ldr	r5, [r0]
  530e08:	e3a01000 	mov	r1, #0	; 0x0
  530e0c:	ebf96d5b 	bl	38c380 <_Z10CustomFreePvi>
  530e10:	e1550004 	cmp	r5, r4
  530e14:	e1a00005 	mov	r0, r5
  530e18:	1afffff9 	bne	530e04 <_ZNK15TouchScreenBase14getTouchIDListEv+0x3b4>
  530e1c:	e1a0000b 	mov	r0, fp
  530e20:	e28ddf83 	add	sp, sp, #524	; 0x20c
  530e24:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  530e28:	e1a0700d 	mov	r7, sp
  530e2c:	e1a00004 	mov	r0, r4
  530e30:	e1a01007 	mov	r1, r7
  530e34:	eb1c2938 	bl	c3b31c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31e0>
  530e38:	e59b1000 	ldr	r1, [fp]
  530e3c:	e15b0001 	cmp	fp, r1
  530e40:	1affff6a 	bne	530bf0 <_ZNK15TouchScreenBase14getTouchIDListEv+0x1a0>
  530e44:	eaffffa7 	b	530ce8 <_ZNK15TouchScreenBase14getTouchIDListEv+0x298>
