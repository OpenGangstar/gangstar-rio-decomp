/* _ZN13ContactFilter13ShouldCollideEP9b2FixtureS1_
 * ContactFilter::ShouldCollide(b2Fixture*, b2Fixture*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24508
 * Address: 0x003d4bf0  Size: 0x224
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:ContactFilter
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24508
 * Status: analysis listing
 */

003d4bf0 <_ZN13ContactFilter13ShouldCollideEP9b2FixtureS1_>:
  3d4bf0:	e92d4ff8 	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3d4bf4:	e1d133b4 	ldrh	r3, [r1, #52]
  3d4bf8:	e3530000 	cmp	r3, #0	; 0x0
  3d4bfc:	1a000005 	bne	3d4c18 <_ZN13ContactFilter13ShouldCollideEP9b2FixtureS1_+0x28>
  3d4c00:	e1d103f8 	ldrsh	r0, [r1, #56]
  3d4c04:	e3500000 	cmp	r0, #0	; 0x0
  3d4c08:	1a000002 	bne	3d4c18 <_ZN13ContactFilter13ShouldCollideEP9b2FixtureS1_+0x28>
  3d4c0c:	e1d103b6 	ldrh	r0, [r1, #54]
  3d4c10:	e3500000 	cmp	r0, #0	; 0x0
  3d4c14:	0a00004f 	beq	3d4d58 <_ZN13ContactFilter13ShouldCollideEP9b2FixtureS1_+0x168>
  3d4c18:	e1d203b4 	ldrh	r0, [r2, #52]
  3d4c1c:	e3500000 	cmp	r0, #0	; 0x0
  3d4c20:	1a000005 	bne	3d4c3c <_ZN13ContactFilter13ShouldCollideEP9b2FixtureS1_+0x4c>
  3d4c24:	e1d2c3f8 	ldrsh	ip, [r2, #56]
  3d4c28:	e35c0000 	cmp	ip, #0	; 0x0
  3d4c2c:	1a000002 	bne	3d4c3c <_ZN13ContactFilter13ShouldCollideEP9b2FixtureS1_+0x4c>
  3d4c30:	e1d2c3b6 	ldrh	ip, [r2, #54]
  3d4c34:	e35c0000 	cmp	ip, #0	; 0x0
  3d4c38:	0a000046 	beq	3d4d58 <_ZN13ContactFilter13ShouldCollideEP9b2FixtureS1_+0x168>
  3d4c3c:	e3530000 	cmp	r3, #0	; 0x0
  3d4c40:	1a000046 	bne	3d4d60 <_ZN13ContactFilter13ShouldCollideEP9b2FixtureS1_+0x170>
  3d4c44:	e1d143f8 	ldrsh	r4, [r1, #56]
  3d4c48:	e1d2c3f8 	ldrsh	ip, [r2, #56]
  3d4c4c:	e154000c 	cmp	r4, ip
  3d4c50:	0a000005 	beq	3d4c6c <_ZN13ContactFilter13ShouldCollideEP9b2FixtureS1_+0x7c>
  3d4c54:	e1d1c3b6 	ldrh	ip, [r1, #54]
  3d4c58:	e110000c 	tst	r0, ip
  3d4c5c:	0a00003d 	beq	3d4d58 <_ZN13ContactFilter13ShouldCollideEP9b2FixtureS1_+0x168>
  3d4c60:	e1d203b6 	ldrh	r0, [r2, #54]
  3d4c64:	e1130000 	tst	r3, r0
  3d4c68:	0a00003a 	beq	3d4d58 <_ZN13ContactFilter13ShouldCollideEP9b2FixtureS1_+0x168>
  3d4c6c:	e5913020 	ldr	r3, [r1, #32]
  3d4c70:	e59350a4 	ldr	r5, [r3, #164]
  3d4c74:	e3550000 	cmp	r5, #0	; 0x0
  3d4c78:	0a00004c 	beq	3d4db0 <_ZN13ContactFilter13ShouldCollideEP9b2FixtureS1_+0x1c0>
  3d4c7c:	e5923020 	ldr	r3, [r2, #32]
  3d4c80:	e59340a4 	ldr	r4, [r3, #164]
  3d4c84:	e3540000 	cmp	r4, #0	; 0x0
  3d4c88:	0a000048 	beq	3d4db0 <_ZN13ContactFilter13ShouldCollideEP9b2FixtureS1_+0x1c0>
  3d4c8c:	e5957000 	ldr	r7, [r5]
  3d4c90:	e3570000 	cmp	r7, #0	; 0x0
  3d4c94:	0a00002a 	beq	3d4d44 <_ZN13ContactFilter13ShouldCollideEP9b2FixtureS1_+0x154>
  3d4c98:	e5943000 	ldr	r3, [r4]
  3d4c9c:	e3530000 	cmp	r3, #0	; 0x0
  3d4ca0:	0a000027 	beq	3d4d44 <_ZN13ContactFilter13ShouldCollideEP9b2FixtureS1_+0x154>
  3d4ca4:	e597204c 	ldr	r2, [r7, #76]
  3d4ca8:	e3a08002 	mov	r8, #2	; 0x2
  3d4cac:	e3a09000 	mov	r9, #0	; 0x0
  3d4cb0:	e1c2a1d8 	ldrd	sl, [r2, #24]
  3d4cb4:	e00b1009 	and	r1, fp, r9
  3d4cb8:	e00a0008 	and	r0, sl, r8
  3d4cbc:	e190c001 	orrs	ip, r0, r1
  3d4cc0:	0593104c 	ldreq	r1, [r3, #76]
  3d4cc4:	0a00002c 	beq	3d4d7c <_ZN13ContactFilter13ShouldCollideEP9b2FixtureS1_+0x18c>
  3d4cc8:	e593104c 	ldr	r1, [r3, #76]
  3d4ccc:	e5d10020 	ldrb	r0, [r1, #32]
  3d4cd0:	e3500000 	cmp	r0, #0	; 0x0
  3d4cd4:	11a06003 	movne	r6, r3
  3d4cd8:	0a000027 	beq	3d4d7c <_ZN13ContactFilter13ShouldCollideEP9b2FixtureS1_+0x18c>
  3d4cdc:	e5973000 	ldr	r3, [r7]
  3d4ce0:	e1a00007 	mov	r0, r7
  3d4ce4:	e1a0e00f 	mov	lr, pc
  3d4ce8:	e593f140 	ldr	pc, [r3, #320]
  3d4cec:	e1560000 	cmp	r6, r0
  3d4cf0:	0a00003c 	beq	3d4de8 <_ZN13ContactFilter13ShouldCollideEP9b2FixtureS1_+0x1f8>
  3d4cf4:	e596309c 	ldr	r3, [r6, #156]
  3d4cf8:	e3530000 	cmp	r3, #0	; 0x0
  3d4cfc:	0a000006 	beq	3d4d1c <_ZN13ContactFilter13ShouldCollideEP9b2FixtureS1_+0x12c>
  3d4d00:	e59637d0 	ldr	r3, [r6, #2000]
  3d4d04:	e3530000 	cmp	r3, #0	; 0x0
  3d4d08:	da00000f 	ble	3d4d4c <_ZN13ContactFilter13ShouldCollideEP9b2FixtureS1_+0x15c>
  3d4d0c:	e59637dc 	ldr	r3, [r6, #2012]
  3d4d10:	e5933000 	ldr	r3, [r3]
  3d4d14:	e3530000 	cmp	r3, #0	; 0x0
  3d4d18:	0a00000b 	beq	3d4d4c <_ZN13ContactFilter13ShouldCollideEP9b2FixtureS1_+0x15c>
  3d4d1c:	e5957000 	ldr	r7, [r5]
  3d4d20:	e5943000 	ldr	r3, [r4]
  3d4d24:	e597204c 	ldr	r2, [r7, #76]
  3d4d28:	e5922010 	ldr	r2, [r2, #16]
  3d4d2c:	e3520014 	cmp	r2, #20	; 0x14
  3d4d30:	0a000020 	beq	3d4db8 <_ZN13ContactFilter13ShouldCollideEP9b2FixtureS1_+0x1c8>
  3d4d34:	e593204c 	ldr	r2, [r3, #76]
  3d4d38:	e5922010 	ldr	r2, [r2, #16]
  3d4d3c:	e3520014 	cmp	r2, #20	; 0x14
  3d4d40:	0a000022 	beq	3d4dd0 <_ZN13ContactFilter13ShouldCollideEP9b2FixtureS1_+0x1e0>
  3d4d44:	e3a00001 	mov	r0, #1	; 0x1
  3d4d48:	e8bd8ff8 	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3d4d4c:	e5d73aaf 	ldrb	r3, [r7, #2735]
  3d4d50:	e3530000 	cmp	r3, #0	; 0x0
  3d4d54:	0afffff0 	beq	3d4d1c <_ZN13ContactFilter13ShouldCollideEP9b2FixtureS1_+0x12c>
  3d4d58:	e3a00000 	mov	r0, #0	; 0x0
  3d4d5c:	e8bd8ff8 	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3d4d60:	e3500000 	cmp	r0, #0	; 0x0
  3d4d64:	1affffba 	bne	3d4c54 <_ZN13ContactFilter13ShouldCollideEP9b2FixtureS1_+0x64>
  3d4d68:	e1d143f8 	ldrsh	r4, [r1, #56]
  3d4d6c:	e1d2c3f8 	ldrsh	ip, [r2, #56]
  3d4d70:	e154000c 	cmp	r4, ip
  3d4d74:	1affffb6 	bne	3d4c54 <_ZN13ContactFilter13ShouldCollideEP9b2FixtureS1_+0x64>
  3d4d78:	eaffffbb 	b	3d4c6c <_ZN13ContactFilter13ShouldCollideEP9b2FixtureS1_+0x7c>
  3d4d7c:	e1c1a1d8 	ldrd	sl, [r1, #24]
  3d4d80:	e3a08002 	mov	r8, #2	; 0x2
  3d4d84:	e3a09000 	mov	r9, #0	; 0x0
  3d4d88:	e00a0008 	and	r0, sl, r8
  3d4d8c:	e00b1009 	and	r1, fp, r9
  3d4d90:	e190c001 	orrs	ip, r0, r1
  3d4d94:	0affffe3 	beq	3d4d28 <_ZN13ContactFilter13ShouldCollideEP9b2FixtureS1_+0x138>
  3d4d98:	e5d21020 	ldrb	r1, [r2, #32]
  3d4d9c:	e3510000 	cmp	r1, #0	; 0x0
  3d4da0:	0affffe0 	beq	3d4d28 <_ZN13ContactFilter13ShouldCollideEP9b2FixtureS1_+0x138>
  3d4da4:	e1a06007 	mov	r6, r7
  3d4da8:	e1a07003 	mov	r7, r3
  3d4dac:	eaffffca 	b	3d4cdc <_ZN13ContactFilter13ShouldCollideEP9b2FixtureS1_+0xec>
  3d4db0:	e3a00001 	mov	r0, #1	; 0x1
  3d4db4:	e8bd8ff8 	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3d4db8:	e5972074 	ldr	r2, [r7, #116]
  3d4dbc:	e3520000 	cmp	r2, #0	; 0x0
  3d4dc0:	0affffdb 	beq	3d4d34 <_ZN13ContactFilter13ShouldCollideEP9b2FixtureS1_+0x144>
  3d4dc4:	e1520003 	cmp	r2, r3
  3d4dc8:	1affffd9 	bne	3d4d34 <_ZN13ContactFilter13ShouldCollideEP9b2FixtureS1_+0x144>
  3d4dcc:	eaffffe1 	b	3d4d58 <_ZN13ContactFilter13ShouldCollideEP9b2FixtureS1_+0x168>
  3d4dd0:	e5930074 	ldr	r0, [r3, #116]
  3d4dd4:	e3500000 	cmp	r0, #0	; 0x0
  3d4dd8:	0affffd9 	beq	3d4d44 <_ZN13ContactFilter13ShouldCollideEP9b2FixtureS1_+0x154>
  3d4ddc:	e0500007 	subs	r0, r0, r7
  3d4de0:	13a00001 	movne	r0, #1	; 0x1
  3d4de4:	e8bd8ff8 	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3d4de8:	e30038b8 	movw	r3, #2232	; 0x8b8
  3d4dec:	e3a00000 	mov	r0, #0	; 0x0
  3d4df0:	e3a01002 	mov	r1, #2	; 0x2
  3d4df4:	e18780d3 	ldrd	r8, [r7, r3]
  3d4df8:	e0082000 	and	r2, r8, r0
  3d4dfc:	e0093001 	and	r3, r9, r1
  3d4e00:	e3520000 	cmp	r2, #0	; 0x0
  3d4e04:	1affffba 	bne	3d4cf4 <_ZN13ContactFilter13ShouldCollideEP9b2FixtureS1_+0x104>
  3d4e08:	e3530002 	cmp	r3, #2	; 0x2
  3d4e0c:	1affffb8 	bne	3d4cf4 <_ZN13ContactFilter13ShouldCollideEP9b2FixtureS1_+0x104>
  3d4e10:	eaffffd0 	b	3d4d58 <_ZN13ContactFilter13ShouldCollideEP9b2FixtureS1_+0x168>
