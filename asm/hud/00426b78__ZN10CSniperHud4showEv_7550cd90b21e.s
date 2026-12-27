/* _ZN10CSniperHud4showEv
 * CSniperHud::show()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14209
 * Address: 0x00426b78  Size: 0x364
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CSniperHud
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14209
 * Status: analysis listing
 */

00426b78 <_ZN10CSniperHud4showEv>:
  426b78:	e92d40d0 	push	{r4, r6, r7, lr}
  426b7c:	e1c020d8 	ldrd	r2, [r0, #8]
  426b80:	e3a06001 	mov	r6, #1	; 0x1
  426b84:	e3a07000 	mov	r7, #0	; 0x0
  426b88:	e3a01001 	mov	r1, #1	; 0x1
  426b8c:	e1a04000 	mov	r4, r0
  426b90:	e5c01004 	strb	r1, [r0, #4]
  426b94:	e0020006 	and	r0, r2, r6
  426b98:	e0031007 	and	r1, r3, r7
  426b9c:	e190c001 	orrs	ip, r0, r1
  426ba0:	1a0000c5 	bne	426ebc <_ZN10CSniperHud4showEv+0x344>
  426ba4:	e3a06020 	mov	r6, #32	; 0x20
  426ba8:	e3a07000 	mov	r7, #0	; 0x0
  426bac:	e0020006 	and	r0, r2, r6
  426bb0:	e0031007 	and	r1, r3, r7
  426bb4:	e190c001 	orrs	ip, r0, r1
  426bb8:	1a0000b7 	bne	426e9c <_ZN10CSniperHud4showEv+0x324>
  426bbc:	e3a06301 	mov	r6, #67108864	; 0x4000000
  426bc0:	e3a07000 	mov	r7, #0	; 0x0
  426bc4:	e0020006 	and	r0, r2, r6
  426bc8:	e0031007 	and	r1, r3, r7
  426bcc:	e190c001 	orrs	ip, r0, r1
  426bd0:	1a0000a9 	bne	426e7c <_ZN10CSniperHud4showEv+0x304>
  426bd4:	e3a06040 	mov	r6, #64	; 0x40
  426bd8:	e3a07000 	mov	r7, #0	; 0x0
  426bdc:	e0020006 	and	r0, r2, r6
  426be0:	e0031007 	and	r1, r3, r7
  426be4:	e190c001 	orrs	ip, r0, r1
  426be8:	1a00009b 	bne	426e5c <_ZN10CSniperHud4showEv+0x2e4>
  426bec:	e3a06080 	mov	r6, #128	; 0x80
  426bf0:	e3a07000 	mov	r7, #0	; 0x0
  426bf4:	e0020006 	and	r0, r2, r6
  426bf8:	e0031007 	and	r1, r3, r7
  426bfc:	e190c001 	orrs	ip, r0, r1
  426c00:	1a00008d 	bne	426e3c <_ZN10CSniperHud4showEv+0x2c4>
  426c04:	e3a06b01 	mov	r6, #1024	; 0x400
  426c08:	e3a07000 	mov	r7, #0	; 0x0
  426c0c:	e0020006 	and	r0, r2, r6
  426c10:	e0031007 	and	r1, r3, r7
  426c14:	e190c001 	orrs	ip, r0, r1
  426c18:	1a00007f 	bne	426e1c <_ZN10CSniperHud4showEv+0x2a4>
  426c1c:	e3a06202 	mov	r6, #536870912	; 0x20000000
  426c20:	e3a07000 	mov	r7, #0	; 0x0
  426c24:	e0020006 	and	r0, r2, r6
  426c28:	e0031007 	and	r1, r3, r7
  426c2c:	e190c001 	orrs	ip, r0, r1
  426c30:	1a000071 	bne	426dfc <_ZN10CSniperHud4showEv+0x284>
  426c34:	e3a06302 	mov	r6, #134217728	; 0x8000000
  426c38:	e3a07000 	mov	r7, #0	; 0x0
  426c3c:	e0020006 	and	r0, r2, r6
  426c40:	e0031007 	and	r1, r3, r7
  426c44:	e190c001 	orrs	ip, r0, r1
  426c48:	1a000063 	bne	426ddc <_ZN10CSniperHud4showEv+0x264>
  426c4c:	e3a06a02 	mov	r6, #8192	; 0x2000
  426c50:	e3a07000 	mov	r7, #0	; 0x0
  426c54:	e0020006 	and	r0, r2, r6
  426c58:	e0031007 	and	r1, r3, r7
  426c5c:	e190c001 	orrs	ip, r0, r1
  426c60:	1a000055 	bne	426dbc <_ZN10CSniperHud4showEv+0x244>
  426c64:	e3a06a01 	mov	r6, #4096	; 0x1000
  426c68:	e3a07000 	mov	r7, #0	; 0x0
  426c6c:	e0020006 	and	r0, r2, r6
  426c70:	e0031007 	and	r1, r3, r7
  426c74:	e190c001 	orrs	ip, r0, r1
  426c78:	1a000047 	bne	426d9c <_ZN10CSniperHud4showEv+0x224>
  426c7c:	e3a06c01 	mov	r6, #256	; 0x100
  426c80:	e3a07000 	mov	r7, #0	; 0x0
  426c84:	e0020006 	and	r0, r2, r6
  426c88:	e0031007 	and	r1, r3, r7
  426c8c:	e190c001 	orrs	ip, r0, r1
  426c90:	1a000039 	bne	426d7c <_ZN10CSniperHud4showEv+0x204>
  426c94:	e3a06402 	mov	r6, #33554432	; 0x2000000
  426c98:	e3a07000 	mov	r7, #0	; 0x0
  426c9c:	e0020006 	and	r0, r2, r6
  426ca0:	e0031007 	and	r1, r3, r7
  426ca4:	e190c001 	orrs	ip, r0, r1
  426ca8:	1a00002b 	bne	426d5c <_ZN10CSniperHud4showEv+0x1e4>
  426cac:	e3a06201 	mov	r6, #268435456	; 0x10000000
  426cb0:	e3a07000 	mov	r7, #0	; 0x0
  426cb4:	e0020006 	and	r0, r2, r6
  426cb8:	e0031007 	and	r1, r3, r7
  426cbc:	e190c001 	orrs	ip, r0, r1
  426cc0:	1a00001d 	bne	426d3c <_ZN10CSniperHud4showEv+0x1c4>
  426cc4:	e3a07001 	mov	r7, #1	; 0x1
  426cc8:	e0031007 	and	r1, r3, r7
  426ccc:	e3510000 	cmp	r1, #0	; 0x0
  426cd0:	1a00000b 	bne	426d04 <_ZN10CSniperHud4showEv+0x18c>
  426cd4:	e3a06101 	mov	r6, #1073741824	; 0x40000000
  426cd8:	e3a07000 	mov	r7, #0	; 0x0
  426cdc:	e0020006 	and	r0, r2, r6
  426ce0:	e0031007 	and	r1, r3, r7
  426ce4:	e1903001 	orrs	r3, r0, r1
  426ce8:	08bd80d0 	popeq	{r4, r6, r7, pc}
  426cec:	ebfda746 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  426cf0:	e5942014 	ldr	r2, [r4, #20]
  426cf4:	e3a01001 	mov	r1, #1	; 0x1
  426cf8:	e5900004 	ldr	r0, [r0, #4]
  426cfc:	e8bd40d0 	pop	{r4, r6, r7, lr}
  426d00:	ea065ded 	b	5be4bc <_ZN16InGameTextLayout10showSniperEbi>
  426d04:	e5943010 	ldr	r3, [r4, #16]
  426d08:	e3a06101 	mov	r6, #1073741824	; 0x40000000
  426d0c:	e3a07000 	mov	r7, #0	; 0x0
  426d10:	e59330a8 	ldr	r3, [r3, #168]
  426d14:	e1a00003 	mov	r0, r3
  426d18:	e5933000 	ldr	r3, [r3]
  426d1c:	e1a0e00f 	mov	lr, pc
  426d20:	e593f014 	ldr	pc, [r3, #20]
  426d24:	e1c420d8 	ldrd	r2, [r4, #8]
  426d28:	e0020006 	and	r0, r2, r6
  426d2c:	e0031007 	and	r1, r3, r7
  426d30:	e1903001 	orrs	r3, r0, r1
  426d34:	08bd80d0 	popeq	{r4, r6, r7, pc}
  426d38:	eaffffeb 	b	426cec <_ZN10CSniperHud4showEv+0x174>
  426d3c:	e5943010 	ldr	r3, [r4, #16]
  426d40:	e59330f4 	ldr	r3, [r3, #244]
  426d44:	e1a00003 	mov	r0, r3
  426d48:	e5933000 	ldr	r3, [r3]
  426d4c:	e1a0e00f 	mov	lr, pc
  426d50:	e593f014 	ldr	pc, [r3, #20]
  426d54:	e1c420d8 	ldrd	r2, [r4, #8]
  426d58:	eaffffd9 	b	426cc4 <_ZN10CSniperHud4showEv+0x14c>
  426d5c:	e5943010 	ldr	r3, [r4, #16]
  426d60:	e59330e0 	ldr	r3, [r3, #224]
  426d64:	e1a00003 	mov	r0, r3
  426d68:	e5933000 	ldr	r3, [r3]
  426d6c:	e1a0e00f 	mov	lr, pc
  426d70:	e593f014 	ldr	pc, [r3, #20]
  426d74:	e1c420d8 	ldrd	r2, [r4, #8]
  426d78:	eaffffcb 	b	426cac <_ZN10CSniperHud4showEv+0x134>
  426d7c:	e5943010 	ldr	r3, [r4, #16]
  426d80:	e59330f8 	ldr	r3, [r3, #248]
  426d84:	e1a00003 	mov	r0, r3
  426d88:	e5933000 	ldr	r3, [r3]
  426d8c:	e1a0e00f 	mov	lr, pc
  426d90:	e593f014 	ldr	pc, [r3, #20]
  426d94:	e1c420d8 	ldrd	r2, [r4, #8]
  426d98:	eaffffbd 	b	426c94 <_ZN10CSniperHud4showEv+0x11c>
  426d9c:	e5943010 	ldr	r3, [r4, #16]
  426da0:	e59330f0 	ldr	r3, [r3, #240]
  426da4:	e1a00003 	mov	r0, r3
  426da8:	e5933000 	ldr	r3, [r3]
  426dac:	e1a0e00f 	mov	lr, pc
  426db0:	e593f014 	ldr	pc, [r3, #20]
  426db4:	e1c420d8 	ldrd	r2, [r4, #8]
  426db8:	eaffffaf 	b	426c7c <_ZN10CSniperHud4showEv+0x104>
  426dbc:	e5943010 	ldr	r3, [r4, #16]
  426dc0:	e59330e4 	ldr	r3, [r3, #228]
  426dc4:	e1a00003 	mov	r0, r3
  426dc8:	e5933000 	ldr	r3, [r3]
  426dcc:	e1a0e00f 	mov	lr, pc
  426dd0:	e593f014 	ldr	pc, [r3, #20]
  426dd4:	e1c420d8 	ldrd	r2, [r4, #8]
  426dd8:	eaffffa1 	b	426c64 <_ZN10CSniperHud4showEv+0xec>
  426ddc:	e5943010 	ldr	r3, [r4, #16]
  426de0:	e59330d8 	ldr	r3, [r3, #216]
  426de4:	e1a00003 	mov	r0, r3
  426de8:	e5933000 	ldr	r3, [r3]
  426dec:	e1a0e00f 	mov	lr, pc
  426df0:	e593f014 	ldr	pc, [r3, #20]
  426df4:	e1c420d8 	ldrd	r2, [r4, #8]
  426df8:	eaffff93 	b	426c4c <_ZN10CSniperHud4showEv+0xd4>
  426dfc:	e5943010 	ldr	r3, [r4, #16]
  426e00:	e59330d4 	ldr	r3, [r3, #212]
  426e04:	e1a00003 	mov	r0, r3
  426e08:	e5933000 	ldr	r3, [r3]
  426e0c:	e1a0e00f 	mov	lr, pc
  426e10:	e593f014 	ldr	pc, [r3, #20]
  426e14:	e1c420d8 	ldrd	r2, [r4, #8]
  426e18:	eaffff85 	b	426c34 <_ZN10CSniperHud4showEv+0xbc>
  426e1c:	e5943010 	ldr	r3, [r4, #16]
  426e20:	e59330cc 	ldr	r3, [r3, #204]
  426e24:	e1a00003 	mov	r0, r3
  426e28:	e5933000 	ldr	r3, [r3]
  426e2c:	e1a0e00f 	mov	lr, pc
  426e30:	e593f014 	ldr	pc, [r3, #20]
  426e34:	e1c420d8 	ldrd	r2, [r4, #8]
  426e38:	eaffff77 	b	426c1c <_ZN10CSniperHud4showEv+0xa4>
  426e3c:	e5943010 	ldr	r3, [r4, #16]
  426e40:	e59330c8 	ldr	r3, [r3, #200]
  426e44:	e1a00003 	mov	r0, r3
  426e48:	e5933000 	ldr	r3, [r3]
  426e4c:	e1a0e00f 	mov	lr, pc
  426e50:	e593f014 	ldr	pc, [r3, #20]
  426e54:	e1c420d8 	ldrd	r2, [r4, #8]
  426e58:	eaffff69 	b	426c04 <_ZN10CSniperHud4showEv+0x8c>
  426e5c:	e5943010 	ldr	r3, [r4, #16]
  426e60:	e5933064 	ldr	r3, [r3, #100]
  426e64:	e1a00003 	mov	r0, r3
  426e68:	e5933000 	ldr	r3, [r3]
  426e6c:	e1a0e00f 	mov	lr, pc
  426e70:	e593f014 	ldr	pc, [r3, #20]
  426e74:	e1c420d8 	ldrd	r2, [r4, #8]
  426e78:	eaffff5b 	b	426bec <_ZN10CSniperHud4showEv+0x74>
  426e7c:	e5943010 	ldr	r3, [r4, #16]
  426e80:	e5933060 	ldr	r3, [r3, #96]
  426e84:	e1a00003 	mov	r0, r3
  426e88:	e5933000 	ldr	r3, [r3]
  426e8c:	e1a0e00f 	mov	lr, pc
  426e90:	e593f014 	ldr	pc, [r3, #20]
  426e94:	e1c420d8 	ldrd	r2, [r4, #8]
  426e98:	eaffff4d 	b	426bd4 <_ZN10CSniperHud4showEv+0x5c>
  426e9c:	e5943010 	ldr	r3, [r4, #16]
  426ea0:	e5933058 	ldr	r3, [r3, #88]
  426ea4:	e1a00003 	mov	r0, r3
  426ea8:	e5933000 	ldr	r3, [r3]
  426eac:	e1a0e00f 	mov	lr, pc
  426eb0:	e593f014 	ldr	pc, [r3, #20]
  426eb4:	e1c420d8 	ldrd	r2, [r4, #8]
  426eb8:	eaffff3f 	b	426bbc <_ZN10CSniperHud4showEv+0x44>
  426ebc:	e5943010 	ldr	r3, [r4, #16]
  426ec0:	e5933038 	ldr	r3, [r3, #56]
  426ec4:	e1a00003 	mov	r0, r3
  426ec8:	e5933000 	ldr	r3, [r3]
  426ecc:	e1a0e00f 	mov	lr, pc
  426ed0:	e593f014 	ldr	pc, [r3, #20]
  426ed4:	e1c420d8 	ldrd	r2, [r4, #8]
  426ed8:	eaffff31 	b	426ba4 <_ZN10CSniperHud4showEv+0x2c>
