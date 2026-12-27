/* _ZN14InGameAppStore15InitializeStoreEv
 * InGameAppStore::InitializeStore()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19925
 * Address: 0x00545c50  Size: 0x244
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameAppStore
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19925
 * Status: analysis listing
 */

00545c50 <_ZN14InGameAppStore15InitializeStoreEv>:
  545c50:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  545c54:	e59f4218 	ldr	r4, [pc, #536]	; 545e74 <_ZN14InGameAppStore15InitializeStoreEv+0x224>
  545c58:	e59f7218 	ldr	r7, [pc, #536]	; 545e78 <_ZN14InGameAppStore15InitializeStoreEv+0x228>
  545c5c:	e24dd0c8 	sub	sp, sp, #200	; 0xc8
  545c60:	e08f4004 	add	r4, pc, r4
  545c64:	e590200c 	ldr	r2, [r0, #12]
  545c68:	e1a06000 	mov	r6, r0
  545c6c:	e7943007 	ldr	r3, [r4, r7]
  545c70:	e3720003 	cmn	r2, #3	; 0x3
  545c74:	e5933000 	ldr	r3, [r3]
  545c78:	e58d30c4 	str	r3, [sp, #196]
  545c7c:	0a000074 	beq	545e54 <_ZN14InGameAppStore15InitializeStoreEv+0x204>
  545c80:	eb146cb4 	bl	a60f58 <_ZN3iap10InAppStore16GetStoreInstanceEv>
  545c84:	e59f11f0 	ldr	r1, [pc, #496]	; 545e7c <_ZN14InGameAppStore15InitializeStoreEv+0x22c>
  545c88:	e3a02001 	mov	r2, #1	; 0x1
  545c8c:	e3a0c030 	mov	ip, #48	; 0x30
  545c90:	e28d5008 	add	r5, sp, #8	; 0x8
  545c94:	e58dc004 	str	ip, [sp, #4]
  545c98:	e1a03002 	mov	r3, r2
  545c9c:	e08f1001 	add	r1, pc, r1
  545ca0:	e3a08005 	mov	r8, #5	; 0x5
  545ca4:	e58d8000 	str	r8, [sp]
  545ca8:	e5860010 	str	r0, [r6, #16]
  545cac:	e28d00a4 	add	r0, sp, #164	; 0xa4
  545cb0:	ebf8ad55 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  545cb4:	e3a01000 	mov	r1, #0	; 0x0
  545cb8:	e3a02001 	mov	r2, #1	; 0x1
  545cbc:	e1a00005 	mov	r0, r5
  545cc0:	eb146c51 	bl	a60e0c <_ZN3iap10InAppStore16CreationSettingsC1Ebb>
  545cc4:	e59f11b4 	ldr	r1, [pc, #436]	; 545e80 <_ZN14InGameAppStore15InitializeStoreEv+0x230>
  545cc8:	e3a02004 	mov	r2, #4	; 0x4
  545ccc:	e285000c 	add	r0, r5, #12	; 0xc
  545cd0:	e08f1001 	add	r1, pc, r1
  545cd4:	eb1ca82b 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  545cd8:	e59f11a4 	ldr	r1, [pc, #420]	; 545e84 <_ZN14InGameAppStore15InitializeStoreEv+0x234>
  545cdc:	e1a02008 	mov	r2, r8
  545ce0:	e2850010 	add	r0, r5, #16	; 0x10
  545ce4:	e08f1001 	add	r1, pc, r1
  545ce8:	eb1ca826 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  545cec:	e59f1194 	ldr	r1, [pc, #404]	; 545e88 <_ZN14InGameAppStore15InitializeStoreEv+0x238>
  545cf0:	e3a02023 	mov	r2, #35	; 0x23
  545cf4:	e1a00005 	mov	r0, r5
  545cf8:	e08f1001 	add	r1, pc, r1
  545cfc:	e3a03001 	mov	r3, #1	; 0x1
  545d00:	e5cd3050 	strb	r3, [sp, #80]
  545d04:	eb1ca81f 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  545d08:	e59f117c 	ldr	r1, [pc, #380]	; 545e8c <_ZN14InGameAppStore15InitializeStoreEv+0x23c>
  545d0c:	e3a02004 	mov	r2, #4	; 0x4
  545d10:	e0850002 	add	r0, r5, r2
  545d14:	e08f1001 	add	r1, pc, r1
  545d18:	eb1ca81a 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  545d1c:	e59f116c 	ldr	r1, [pc, #364]	; 545e90 <_ZN14InGameAppStore15InitializeStoreEv+0x240>
  545d20:	e3a02007 	mov	r2, #7	; 0x7
  545d24:	e285004c 	add	r0, r5, #76	; 0x4c
  545d28:	e08f1001 	add	r1, pc, r1
  545d2c:	eb1ca815 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  545d30:	e1a01005 	mov	r1, r5
  545d34:	e5960010 	ldr	r0, [r6, #16]
  545d38:	eb146e8b 	bl	a6176c <_ZN3iap10InAppStore10InitializeERKNS0_16CreationSettingsE>
  545d3c:	e59d005c 	ldr	r0, [sp, #92]
  545d40:	e3a03000 	mov	r3, #0	; 0x0
  545d44:	e28d10a0 	add	r1, sp, #160	; 0xa0
  545d48:	e586300c 	str	r3, [r6, #12]
  545d4c:	e240000c 	sub	r0, r0, #12	; 0xc
  545d50:	eb1ca088 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  545d54:	e59d0058 	ldr	r0, [sp, #88]
  545d58:	e28d109c 	add	r1, sp, #156	; 0x9c
  545d5c:	e240000c 	sub	r0, r0, #12	; 0xc
  545d60:	eb1ca084 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  545d64:	e59d0054 	ldr	r0, [sp, #84]
  545d68:	e28d1098 	add	r1, sp, #152	; 0x98
  545d6c:	e240000c 	sub	r0, r0, #12	; 0xc
  545d70:	eb1ca080 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  545d74:	e59d004c 	ldr	r0, [sp, #76]
  545d78:	e28d1094 	add	r1, sp, #148	; 0x94
  545d7c:	e240000c 	sub	r0, r0, #12	; 0xc
  545d80:	eb1ca07c 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  545d84:	e59d0048 	ldr	r0, [sp, #72]
  545d88:	e28d1090 	add	r1, sp, #144	; 0x90
  545d8c:	e240000c 	sub	r0, r0, #12	; 0xc
  545d90:	eb1ca078 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  545d94:	e59d003c 	ldr	r0, [sp, #60]
  545d98:	e28d108c 	add	r1, sp, #140	; 0x8c
  545d9c:	e240000c 	sub	r0, r0, #12	; 0xc
  545da0:	eb1ca074 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  545da4:	e59d0038 	ldr	r0, [sp, #56]
  545da8:	e28d1088 	add	r1, sp, #136	; 0x88
  545dac:	e240000c 	sub	r0, r0, #12	; 0xc
  545db0:	eb1ca070 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  545db4:	e59d0034 	ldr	r0, [sp, #52]
  545db8:	e28d1084 	add	r1, sp, #132	; 0x84
  545dbc:	e240000c 	sub	r0, r0, #12	; 0xc
  545dc0:	eb1ca06c 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  545dc4:	e59d0030 	ldr	r0, [sp, #48]
  545dc8:	e28d1080 	add	r1, sp, #128	; 0x80
  545dcc:	e240000c 	sub	r0, r0, #12	; 0xc
  545dd0:	eb1ca068 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  545dd4:	e59d0024 	ldr	r0, [sp, #36]
  545dd8:	e28d107c 	add	r1, sp, #124	; 0x7c
  545ddc:	e240000c 	sub	r0, r0, #12	; 0xc
  545de0:	eb1ca064 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  545de4:	e59d0020 	ldr	r0, [sp, #32]
  545de8:	e28d1078 	add	r1, sp, #120	; 0x78
  545dec:	e240000c 	sub	r0, r0, #12	; 0xc
  545df0:	eb1ca060 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  545df4:	e59d001c 	ldr	r0, [sp, #28]
  545df8:	e28d1074 	add	r1, sp, #116	; 0x74
  545dfc:	e240000c 	sub	r0, r0, #12	; 0xc
  545e00:	eb1ca05c 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  545e04:	e59d0018 	ldr	r0, [sp, #24]
  545e08:	e28d1070 	add	r1, sp, #112	; 0x70
  545e0c:	e240000c 	sub	r0, r0, #12	; 0xc
  545e10:	eb1ca058 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  545e14:	e59d0014 	ldr	r0, [sp, #20]
  545e18:	e28d106c 	add	r1, sp, #108	; 0x6c
  545e1c:	e240000c 	sub	r0, r0, #12	; 0xc
  545e20:	eb1ca054 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  545e24:	e59d0010 	ldr	r0, [sp, #16]
  545e28:	e28d1068 	add	r1, sp, #104	; 0x68
  545e2c:	e240000c 	sub	r0, r0, #12	; 0xc
  545e30:	eb1ca050 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  545e34:	e59d000c 	ldr	r0, [sp, #12]
  545e38:	e28d1064 	add	r1, sp, #100	; 0x64
  545e3c:	e240000c 	sub	r0, r0, #12	; 0xc
  545e40:	eb1ca04c 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  545e44:	e59d0008 	ldr	r0, [sp, #8]
  545e48:	e28d1060 	add	r1, sp, #96	; 0x60
  545e4c:	e240000c 	sub	r0, r0, #12	; 0xc
  545e50:	eb1ca048 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  545e54:	e7943007 	ldr	r3, [r4, r7]
  545e58:	e59d20c4 	ldr	r2, [sp, #196]
  545e5c:	e5933000 	ldr	r3, [r3]
  545e60:	e1520003 	cmp	r2, r3
  545e64:	1a000001 	bne	545e70 <_ZN14InGameAppStore15InitializeStoreEv+0x220>
  545e68:	e28dd0c8 	add	sp, sp, #200	; 0xc8
  545e6c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  545e70:	ebf8aaed 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  545e74:	0093f844 	.word	0x0093f844
  545e78:	00004038 	.word	0x00004038
  545e7c:	007f1b3c 	.word	0x007f1b3c
  545e80:	00800e08 	.word	0x00800e08
  545e84:	00800dfc 	.word	0x00800dfc
  545e88:	0074a548 	.word	0x0074a548
  545e8c:	0074a684 	.word	0x0074a684
  545e90:	00800dc0 	.word	0x00800dc0
