/* _ZN11CWalkingHud4showEv
 * CWalkingHud::show()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17378
 * Address: 0x00425afc  Size: 0x538
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CWalkingHud
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17378
 * Status: analysis listing
 */

00425afc <_ZN11CWalkingHud4showEv>:
  425afc:	e92d40d0 	push	{r4, r6, r7, lr}
  425b00:	e5903010 	ldr	r3, [r0, #16]
  425b04:	e1a04000 	mov	r4, r0
  425b08:	e3a06001 	mov	r6, #1	; 0x1
  425b0c:	e3a07000 	mov	r7, #0	; 0x0
  425b10:	e5933038 	ldr	r3, [r3, #56]
  425b14:	e1a00003 	mov	r0, r3
  425b18:	e5933000 	ldr	r3, [r3]
  425b1c:	e1a0e00f 	mov	lr, pc
  425b20:	e593f028 	ldr	pc, [r3, #40]
  425b24:	e1c420d8 	ldrd	r2, [r4, #8]
  425b28:	e3a0c001 	mov	ip, #1	; 0x1
  425b2c:	e5c4c004 	strb	ip, [r4, #4]
  425b30:	e0020006 	and	r0, r2, r6
  425b34:	e0031007 	and	r1, r3, r7
  425b38:	e190c001 	orrs	ip, r0, r1
  425b3c:	1a000134 	bne	426014 <_ZN11CWalkingHud4showEv+0x518>
  425b40:	e3a06020 	mov	r6, #32	; 0x20
  425b44:	e3a07000 	mov	r7, #0	; 0x0
  425b48:	e0020006 	and	r0, r2, r6
  425b4c:	e0031007 	and	r1, r3, r7
  425b50:	e190c001 	orrs	ip, r0, r1
  425b54:	1a000126 	bne	425ff4 <_ZN11CWalkingHud4showEv+0x4f8>
  425b58:	e3a06c02 	mov	r6, #512	; 0x200
  425b5c:	e3a07000 	mov	r7, #0	; 0x0
  425b60:	e0020006 	and	r0, r2, r6
  425b64:	e0031007 	and	r1, r3, r7
  425b68:	e190c001 	orrs	ip, r0, r1
  425b6c:	1a000118 	bne	425fd4 <_ZN11CWalkingHud4showEv+0x4d8>
  425b70:	e3a07040 	mov	r7, #64	; 0x40
  425b74:	e0031007 	and	r1, r3, r7
  425b78:	e3510000 	cmp	r1, #0	; 0x0
  425b7c:	1a00010c 	bne	425fb4 <_ZN11CWalkingHud4showEv+0x4b8>
  425b80:	e3a07080 	mov	r7, #128	; 0x80
  425b84:	e0031007 	and	r1, r3, r7
  425b88:	e3510000 	cmp	r1, #0	; 0x0
  425b8c:	1a000100 	bne	425f94 <_ZN11CWalkingHud4showEv+0x498>
  425b90:	e3a07004 	mov	r7, #4	; 0x4
  425b94:	e0031007 	and	r1, r3, r7
  425b98:	e3510000 	cmp	r1, #0	; 0x0
  425b9c:	1a0000f4 	bne	425f74 <_ZN11CWalkingHud4showEv+0x478>
  425ba0:	e3a06301 	mov	r6, #67108864	; 0x4000000
  425ba4:	e3a07000 	mov	r7, #0	; 0x0
  425ba8:	e0020006 	and	r0, r2, r6
  425bac:	e0031007 	and	r1, r3, r7
  425bb0:	e190c001 	orrs	ip, r0, r1
  425bb4:	1a0000e6 	bne	425f54 <_ZN11CWalkingHud4showEv+0x458>
  425bb8:	e3a06040 	mov	r6, #64	; 0x40
  425bbc:	e3a07000 	mov	r7, #0	; 0x0
  425bc0:	e0020006 	and	r0, r2, r6
  425bc4:	e0031007 	and	r1, r3, r7
  425bc8:	e190c001 	orrs	ip, r0, r1
  425bcc:	1a0000d8 	bne	425f34 <_ZN11CWalkingHud4showEv+0x438>
  425bd0:	e3a06080 	mov	r6, #128	; 0x80
  425bd4:	e3a07000 	mov	r7, #0	; 0x0
  425bd8:	e0020006 	and	r0, r2, r6
  425bdc:	e0031007 	and	r1, r3, r7
  425be0:	e190c001 	orrs	ip, r0, r1
  425be4:	1a0000ca 	bne	425f14 <_ZN11CWalkingHud4showEv+0x418>
  425be8:	e3a06b01 	mov	r6, #1024	; 0x400
  425bec:	e3a07000 	mov	r7, #0	; 0x0
  425bf0:	e0020006 	and	r0, r2, r6
  425bf4:	e0031007 	and	r1, r3, r7
  425bf8:	e190c001 	orrs	ip, r0, r1
  425bfc:	1a0000bc 	bne	425ef4 <_ZN11CWalkingHud4showEv+0x3f8>
  425c00:	e3a06202 	mov	r6, #536870912	; 0x20000000
  425c04:	e3a07000 	mov	r7, #0	; 0x0
  425c08:	e0020006 	and	r0, r2, r6
  425c0c:	e0031007 	and	r1, r3, r7
  425c10:	e190c001 	orrs	ip, r0, r1
  425c14:	1a0000ae 	bne	425ed4 <_ZN11CWalkingHud4showEv+0x3d8>
  425c18:	e3a07b01 	mov	r7, #1024	; 0x400
  425c1c:	e0031007 	and	r1, r3, r7
  425c20:	e3510000 	cmp	r1, #0	; 0x0
  425c24:	1a0000a2 	bne	425eb4 <_ZN11CWalkingHud4showEv+0x3b8>
  425c28:	e3a06302 	mov	r6, #134217728	; 0x8000000
  425c2c:	e3a07000 	mov	r7, #0	; 0x0
  425c30:	e0020006 	and	r0, r2, r6
  425c34:	e0031007 	and	r1, r3, r7
  425c38:	e190c001 	orrs	ip, r0, r1
  425c3c:	1a000094 	bne	425e94 <_ZN11CWalkingHud4showEv+0x398>
  425c40:	e3a07002 	mov	r7, #2	; 0x2
  425c44:	e0031007 	and	r1, r3, r7
  425c48:	e3510000 	cmp	r1, #0	; 0x0
  425c4c:	1a000088 	bne	425e74 <_ZN11CWalkingHud4showEv+0x378>
  425c50:	e3a06a02 	mov	r6, #8192	; 0x2000
  425c54:	e3a07000 	mov	r7, #0	; 0x0
  425c58:	e0020006 	and	r0, r2, r6
  425c5c:	e0031007 	and	r1, r3, r7
  425c60:	e190c001 	orrs	ip, r0, r1
  425c64:	1a00007a 	bne	425e54 <_ZN11CWalkingHud4showEv+0x358>
  425c68:	e3a06a01 	mov	r6, #4096	; 0x1000
  425c6c:	e3a07000 	mov	r7, #0	; 0x0
  425c70:	e0020006 	and	r0, r2, r6
  425c74:	e0031007 	and	r1, r3, r7
  425c78:	e190c001 	orrs	ip, r0, r1
  425c7c:	1a00006c 	bne	425e34 <_ZN11CWalkingHud4showEv+0x338>
  425c80:	e3a06c01 	mov	r6, #256	; 0x100
  425c84:	e3a07000 	mov	r7, #0	; 0x0
  425c88:	e0020006 	and	r0, r2, r6
  425c8c:	e0031007 	and	r1, r3, r7
  425c90:	e190c001 	orrs	ip, r0, r1
  425c94:	1a00005e 	bne	425e14 <_ZN11CWalkingHud4showEv+0x318>
  425c98:	e3a06501 	mov	r6, #4194304	; 0x400000
  425c9c:	e3a07000 	mov	r7, #0	; 0x0
  425ca0:	e0020006 	and	r0, r2, r6
  425ca4:	e0031007 	and	r1, r3, r7
  425ca8:	e190c001 	orrs	ip, r0, r1
  425cac:	1a000050 	bne	425df4 <_ZN11CWalkingHud4showEv+0x2f8>
  425cb0:	e3a06402 	mov	r6, #33554432	; 0x2000000
  425cb4:	e3a07000 	mov	r7, #0	; 0x0
  425cb8:	e0020006 	and	r0, r2, r6
  425cbc:	e0031007 	and	r1, r3, r7
  425cc0:	e190c001 	orrs	ip, r0, r1
  425cc4:	1a000042 	bne	425dd4 <_ZN11CWalkingHud4showEv+0x2d8>
  425cc8:	e3a06201 	mov	r6, #268435456	; 0x10000000
  425ccc:	e3a07000 	mov	r7, #0	; 0x0
  425cd0:	e0020006 	and	r0, r2, r6
  425cd4:	e0031007 	and	r1, r3, r7
  425cd8:	e190c001 	orrs	ip, r0, r1
  425cdc:	1a000034 	bne	425db4 <_ZN11CWalkingHud4showEv+0x2b8>
  425ce0:	e3a07001 	mov	r7, #1	; 0x1
  425ce4:	e0031007 	and	r1, r3, r7
  425ce8:	e3510000 	cmp	r1, #0	; 0x0
  425cec:	1a000028 	bne	425d94 <_ZN11CWalkingHud4showEv+0x298>
  425cf0:	e3a07008 	mov	r7, #8	; 0x8
  425cf4:	e0031007 	and	r1, r3, r7
  425cf8:	e3510000 	cmp	r1, #0	; 0x0
  425cfc:	1a00001c 	bne	425d74 <_ZN11CWalkingHud4showEv+0x278>
  425d00:	e3a07010 	mov	r7, #16	; 0x10
  425d04:	e0031007 	and	r1, r3, r7
  425d08:	e3510000 	cmp	r1, #0	; 0x0
  425d0c:	1a00000b 	bne	425d40 <_ZN11CWalkingHud4showEv+0x244>
  425d10:	e3a07020 	mov	r7, #32	; 0x20
  425d14:	e3a06000 	mov	r6, #0	; 0x0
  425d18:	e0031007 	and	r1, r3, r7
  425d1c:	e3510000 	cmp	r1, #0	; 0x0
  425d20:	08bd80d0 	popeq	{r4, r6, r7, pc}
  425d24:	e5943010 	ldr	r3, [r4, #16]
  425d28:	e59330c0 	ldr	r3, [r3, #192]
  425d2c:	e1a00003 	mov	r0, r3
  425d30:	e5933000 	ldr	r3, [r3]
  425d34:	e1a0e00f 	mov	lr, pc
  425d38:	e593f014 	ldr	pc, [r3, #20]
  425d3c:	e8bd80d0 	pop	{r4, r6, r7, pc}
  425d40:	e5943010 	ldr	r3, [r4, #16]
  425d44:	e3a07020 	mov	r7, #32	; 0x20
  425d48:	e3a06000 	mov	r6, #0	; 0x0
  425d4c:	e593305c 	ldr	r3, [r3, #92]
  425d50:	e1a00003 	mov	r0, r3
  425d54:	e5933000 	ldr	r3, [r3]
  425d58:	e1a0e00f 	mov	lr, pc
  425d5c:	e593f014 	ldr	pc, [r3, #20]
  425d60:	e1c420d8 	ldrd	r2, [r4, #8]
  425d64:	e0031007 	and	r1, r3, r7
  425d68:	e3510000 	cmp	r1, #0	; 0x0
  425d6c:	08bd80d0 	popeq	{r4, r6, r7, pc}
  425d70:	eaffffeb 	b	425d24 <_ZN11CWalkingHud4showEv+0x228>
  425d74:	e5943010 	ldr	r3, [r4, #16]
  425d78:	e5933098 	ldr	r3, [r3, #152]
  425d7c:	e1a00003 	mov	r0, r3
  425d80:	e5933000 	ldr	r3, [r3]
  425d84:	e1a0e00f 	mov	lr, pc
  425d88:	e593f014 	ldr	pc, [r3, #20]
  425d8c:	e1c420d8 	ldrd	r2, [r4, #8]
  425d90:	eaffffda 	b	425d00 <_ZN11CWalkingHud4showEv+0x204>
  425d94:	e5943010 	ldr	r3, [r4, #16]
  425d98:	e59330a8 	ldr	r3, [r3, #168]
  425d9c:	e1a00003 	mov	r0, r3
  425da0:	e5933000 	ldr	r3, [r3]
  425da4:	e1a0e00f 	mov	lr, pc
  425da8:	e593f014 	ldr	pc, [r3, #20]
  425dac:	e1c420d8 	ldrd	r2, [r4, #8]
  425db0:	eaffffce 	b	425cf0 <_ZN11CWalkingHud4showEv+0x1f4>
  425db4:	e5943010 	ldr	r3, [r4, #16]
  425db8:	e59330f4 	ldr	r3, [r3, #244]
  425dbc:	e1a00003 	mov	r0, r3
  425dc0:	e5933000 	ldr	r3, [r3]
  425dc4:	e1a0e00f 	mov	lr, pc
  425dc8:	e593f014 	ldr	pc, [r3, #20]
  425dcc:	e1c420d8 	ldrd	r2, [r4, #8]
  425dd0:	eaffffc2 	b	425ce0 <_ZN11CWalkingHud4showEv+0x1e4>
  425dd4:	e5943010 	ldr	r3, [r4, #16]
  425dd8:	e59330e0 	ldr	r3, [r3, #224]
  425ddc:	e1a00003 	mov	r0, r3
  425de0:	e5933000 	ldr	r3, [r3]
  425de4:	e1a0e00f 	mov	lr, pc
  425de8:	e593f014 	ldr	pc, [r3, #20]
  425dec:	e1c420d8 	ldrd	r2, [r4, #8]
  425df0:	eaffffb4 	b	425cc8 <_ZN11CWalkingHud4showEv+0x1cc>
  425df4:	e5943010 	ldr	r3, [r4, #16]
  425df8:	e59330fc 	ldr	r3, [r3, #252]
  425dfc:	e1a00003 	mov	r0, r3
  425e00:	e5933000 	ldr	r3, [r3]
  425e04:	e1a0e00f 	mov	lr, pc
  425e08:	e593f014 	ldr	pc, [r3, #20]
  425e0c:	e1c420d8 	ldrd	r2, [r4, #8]
  425e10:	eaffffa6 	b	425cb0 <_ZN11CWalkingHud4showEv+0x1b4>
  425e14:	e5943010 	ldr	r3, [r4, #16]
  425e18:	e59330f8 	ldr	r3, [r3, #248]
  425e1c:	e1a00003 	mov	r0, r3
  425e20:	e5933000 	ldr	r3, [r3]
  425e24:	e1a0e00f 	mov	lr, pc
  425e28:	e593f014 	ldr	pc, [r3, #20]
  425e2c:	e1c420d8 	ldrd	r2, [r4, #8]
  425e30:	eaffff98 	b	425c98 <_ZN11CWalkingHud4showEv+0x19c>
  425e34:	e5943010 	ldr	r3, [r4, #16]
  425e38:	e59330f0 	ldr	r3, [r3, #240]
  425e3c:	e1a00003 	mov	r0, r3
  425e40:	e5933000 	ldr	r3, [r3]
  425e44:	e1a0e00f 	mov	lr, pc
  425e48:	e593f014 	ldr	pc, [r3, #20]
  425e4c:	e1c420d8 	ldrd	r2, [r4, #8]
  425e50:	eaffff8a 	b	425c80 <_ZN11CWalkingHud4showEv+0x184>
  425e54:	e5943010 	ldr	r3, [r4, #16]
  425e58:	e59330e4 	ldr	r3, [r3, #228]
  425e5c:	e1a00003 	mov	r0, r3
  425e60:	e5933000 	ldr	r3, [r3]
  425e64:	e1a0e00f 	mov	lr, pc
  425e68:	e593f014 	ldr	pc, [r3, #20]
  425e6c:	e1c420d8 	ldrd	r2, [r4, #8]
  425e70:	eaffff7c 	b	425c68 <_ZN11CWalkingHud4showEv+0x16c>
  425e74:	e5943010 	ldr	r3, [r4, #16]
  425e78:	e59330dc 	ldr	r3, [r3, #220]
  425e7c:	e1a00003 	mov	r0, r3
  425e80:	e5933000 	ldr	r3, [r3]
  425e84:	e1a0e00f 	mov	lr, pc
  425e88:	e593f014 	ldr	pc, [r3, #20]
  425e8c:	e1c420d8 	ldrd	r2, [r4, #8]
  425e90:	eaffff6e 	b	425c50 <_ZN11CWalkingHud4showEv+0x154>
  425e94:	e5943010 	ldr	r3, [r4, #16]
  425e98:	e59330d8 	ldr	r3, [r3, #216]
  425e9c:	e1a00003 	mov	r0, r3
  425ea0:	e5933000 	ldr	r3, [r3]
  425ea4:	e1a0e00f 	mov	lr, pc
  425ea8:	e593f014 	ldr	pc, [r3, #20]
  425eac:	e1c420d8 	ldrd	r2, [r4, #8]
  425eb0:	eaffff62 	b	425c40 <_ZN11CWalkingHud4showEv+0x144>
  425eb4:	e5943010 	ldr	r3, [r4, #16]
  425eb8:	e59330d0 	ldr	r3, [r3, #208]
  425ebc:	e1a00003 	mov	r0, r3
  425ec0:	e5933000 	ldr	r3, [r3]
  425ec4:	e1a0e00f 	mov	lr, pc
  425ec8:	e593f014 	ldr	pc, [r3, #20]
  425ecc:	e1c420d8 	ldrd	r2, [r4, #8]
  425ed0:	eaffff54 	b	425c28 <_ZN11CWalkingHud4showEv+0x12c>
  425ed4:	e5943010 	ldr	r3, [r4, #16]
  425ed8:	e59330d4 	ldr	r3, [r3, #212]
  425edc:	e1a00003 	mov	r0, r3
  425ee0:	e5933000 	ldr	r3, [r3]
  425ee4:	e1a0e00f 	mov	lr, pc
  425ee8:	e593f014 	ldr	pc, [r3, #20]
  425eec:	e1c420d8 	ldrd	r2, [r4, #8]
  425ef0:	eaffff48 	b	425c18 <_ZN11CWalkingHud4showEv+0x11c>
  425ef4:	e5943010 	ldr	r3, [r4, #16]
  425ef8:	e59330cc 	ldr	r3, [r3, #204]
  425efc:	e1a00003 	mov	r0, r3
  425f00:	e5933000 	ldr	r3, [r3]
  425f04:	e1a0e00f 	mov	lr, pc
  425f08:	e593f014 	ldr	pc, [r3, #20]
  425f0c:	e1c420d8 	ldrd	r2, [r4, #8]
  425f10:	eaffff3a 	b	425c00 <_ZN11CWalkingHud4showEv+0x104>
  425f14:	e5943010 	ldr	r3, [r4, #16]
  425f18:	e59330c8 	ldr	r3, [r3, #200]
  425f1c:	e1a00003 	mov	r0, r3
  425f20:	e5933000 	ldr	r3, [r3]
  425f24:	e1a0e00f 	mov	lr, pc
  425f28:	e593f014 	ldr	pc, [r3, #20]
  425f2c:	e1c420d8 	ldrd	r2, [r4, #8]
  425f30:	eaffff2c 	b	425be8 <_ZN11CWalkingHud4showEv+0xec>
  425f34:	e5943010 	ldr	r3, [r4, #16]
  425f38:	e5933064 	ldr	r3, [r3, #100]
  425f3c:	e1a00003 	mov	r0, r3
  425f40:	e5933000 	ldr	r3, [r3]
  425f44:	e1a0e00f 	mov	lr, pc
  425f48:	e593f014 	ldr	pc, [r3, #20]
  425f4c:	e1c420d8 	ldrd	r2, [r4, #8]
  425f50:	eaffff1e 	b	425bd0 <_ZN11CWalkingHud4showEv+0xd4>
  425f54:	e5943010 	ldr	r3, [r4, #16]
  425f58:	e5933060 	ldr	r3, [r3, #96]
  425f5c:	e1a00003 	mov	r0, r3
  425f60:	e5933000 	ldr	r3, [r3]
  425f64:	e1a0e00f 	mov	lr, pc
  425f68:	e593f014 	ldr	pc, [r3, #20]
  425f6c:	e1c420d8 	ldrd	r2, [r4, #8]
  425f70:	eaffff10 	b	425bb8 <_ZN11CWalkingHud4showEv+0xbc>
  425f74:	e5943010 	ldr	r3, [r4, #16]
  425f78:	e593309c 	ldr	r3, [r3, #156]
  425f7c:	e1a00003 	mov	r0, r3
  425f80:	e5933000 	ldr	r3, [r3]
  425f84:	e1a0e00f 	mov	lr, pc
  425f88:	e593f014 	ldr	pc, [r3, #20]
  425f8c:	e1c420d8 	ldrd	r2, [r4, #8]
  425f90:	eaffff02 	b	425ba0 <_ZN11CWalkingHud4showEv+0xa4>
  425f94:	e5943010 	ldr	r3, [r4, #16]
  425f98:	e593308c 	ldr	r3, [r3, #140]
  425f9c:	e1a00003 	mov	r0, r3
  425fa0:	e5933000 	ldr	r3, [r3]
  425fa4:	e1a0e00f 	mov	lr, pc
  425fa8:	e593f014 	ldr	pc, [r3, #20]
  425fac:	e1c420d8 	ldrd	r2, [r4, #8]
  425fb0:	eafffef6 	b	425b90 <_ZN11CWalkingHud4showEv+0x94>
  425fb4:	e5943010 	ldr	r3, [r4, #16]
  425fb8:	e5933088 	ldr	r3, [r3, #136]
  425fbc:	e1a00003 	mov	r0, r3
  425fc0:	e5933000 	ldr	r3, [r3]
  425fc4:	e1a0e00f 	mov	lr, pc
  425fc8:	e593f014 	ldr	pc, [r3, #20]
  425fcc:	e1c420d8 	ldrd	r2, [r4, #8]
  425fd0:	eafffeea 	b	425b80 <_ZN11CWalkingHud4showEv+0x84>
  425fd4:	e5943010 	ldr	r3, [r4, #16]
  425fd8:	e5933084 	ldr	r3, [r3, #132]
  425fdc:	e1a00003 	mov	r0, r3
  425fe0:	e5933000 	ldr	r3, [r3]
  425fe4:	e1a0e00f 	mov	lr, pc
  425fe8:	e593f014 	ldr	pc, [r3, #20]
  425fec:	e1c420d8 	ldrd	r2, [r4, #8]
  425ff0:	eafffede 	b	425b70 <_ZN11CWalkingHud4showEv+0x74>
  425ff4:	e5943010 	ldr	r3, [r4, #16]
  425ff8:	e5933058 	ldr	r3, [r3, #88]
  425ffc:	e1a00003 	mov	r0, r3
  426000:	e5933000 	ldr	r3, [r3]
  426004:	e1a0e00f 	mov	lr, pc
  426008:	e593f014 	ldr	pc, [r3, #20]
  42600c:	e1c420d8 	ldrd	r2, [r4, #8]
  426010:	eafffed0 	b	425b58 <_ZN11CWalkingHud4showEv+0x5c>
  426014:	e5943010 	ldr	r3, [r4, #16]
  426018:	e5933038 	ldr	r3, [r3, #56]
  42601c:	e1a00003 	mov	r0, r3
  426020:	e5933000 	ldr	r3, [r3]
  426024:	e1a0e00f 	mov	lr, pc
  426028:	e593f014 	ldr	pc, [r3, #20]
  42602c:	e1c420d8 	ldrd	r2, [r4, #8]
  426030:	eafffec2 	b	425b40 <_ZN11CWalkingHud4showEv+0x44>
