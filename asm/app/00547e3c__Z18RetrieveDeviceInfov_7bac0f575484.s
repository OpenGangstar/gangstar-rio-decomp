/* _Z18RetrieveDeviceInfov
 * RetrieveDeviceInfo()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29232
 * Address: 0x00547e3c  Size: 0x140
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:RetrieveDeviceInfo
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29232
 * Status: analysis listing
 */

00547e3c <_Z18RetrieveDeviceInfov>:
  547e3c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  547e40:	e59f5124 	ldr	r5, [pc, #292]	; 547f6c <_Z18RetrieveDeviceInfov+0x130>
  547e44:	e59f3124 	ldr	r3, [pc, #292]	; 547f70 <_Z18RetrieveDeviceInfov+0x134>
  547e48:	e24dd020 	sub	sp, sp, #32	; 0x20
  547e4c:	e08f5005 	add	r5, pc, r5
  547e50:	e1a04000 	mov	r4, r0
  547e54:	e28d800c 	add	r8, sp, #12	; 0xc
  547e58:	e28d7004 	add	r7, sp, #4	; 0x4
  547e5c:	e7953003 	ldr	r3, [r5, r3]
  547e60:	e59f610c 	ldr	r6, [pc, #268]	; 547f74 <_Z18RetrieveDeviceInfov+0x138>
  547e64:	e283300c 	add	r3, r3, #12	; 0xc
  547e68:	e5803010 	str	r3, [r0, #16]
  547e6c:	e5803000 	str	r3, [r0]
  547e70:	e08f6006 	add	r6, pc, r6
  547e74:	e5803004 	str	r3, [r0, #4]
  547e78:	e5803008 	str	r3, [r0, #8]
  547e7c:	e580300c 	str	r3, [r0, #12]
  547e80:	ebfffc3d 	bl	546f7c <_Z21AndroidGetDeviceModelv>
  547e84:	e28d201c 	add	r2, sp, #28	; 0x1c
  547e88:	e1a01000 	mov	r1, r0
  547e8c:	e1a00008 	mov	r0, r8
  547e90:	eb1c9aa1 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  547e94:	e28d0008 	add	r0, sp, #8	; 0x8
  547e98:	ebfff8be 	bl	546198 <_Z21GetPreferredLanguagesv>
  547e9c:	ebfffc67 	bl	547040 <_Z18AndroidGetDeviceFWv>
  547ea0:	e28d2018 	add	r2, sp, #24	; 0x18
  547ea4:	e1a01000 	mov	r1, r0
  547ea8:	e1a00007 	mov	r0, r7
  547eac:	eb1c9a9a 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  547eb0:	e1a01008 	mov	r1, r8
  547eb4:	e1a00004 	mov	r0, r4
  547eb8:	eb1c9def 	bl	c6f67c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37540>
  547ebc:	e1a01006 	mov	r1, r6
  547ec0:	e3a02000 	mov	r2, #0	; 0x0
  547ec4:	e2840004 	add	r0, r4, #4	; 0x4
  547ec8:	eb1c9fae 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  547ecc:	e1a01006 	mov	r1, r6
  547ed0:	e3a02000 	mov	r2, #0	; 0x0
  547ed4:	e2840008 	add	r0, r4, #8	; 0x8
  547ed8:	eb1c9faa 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  547edc:	e59d6008 	ldr	r6, [sp, #8]
  547ee0:	e1a00006 	mov	r0, r6
  547ee4:	ebf8a19e 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  547ee8:	e1a01006 	mov	r1, r6
  547eec:	e1a02000 	mov	r2, r0
  547ef0:	e284000c 	add	r0, r4, #12	; 0xc
  547ef4:	eb1c9fa3 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  547ef8:	e1a01007 	mov	r1, r7
  547efc:	e2840010 	add	r0, r4, #16	; 0x10
  547f00:	eb1c9ddd 	bl	c6f67c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37540>
  547f04:	e59d0004 	ldr	r0, [sp, #4]
  547f08:	e28d1014 	add	r1, sp, #20	; 0x14
  547f0c:	e240000c 	sub	r0, r0, #12	; 0xc
  547f10:	eb1c9818 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  547f14:	e59f305c 	ldr	r3, [pc, #92]	; 547f78 <_Z18RetrieveDeviceInfov+0x13c>
  547f18:	e7953003 	ldr	r3, [r5, r3]
  547f1c:	e59d5008 	ldr	r5, [sp, #8]
  547f20:	e245500c 	sub	r5, r5, #12	; 0xc
  547f24:	e1550003 	cmp	r5, r3
  547f28:	1a000006 	bne	547f48 <_Z18RetrieveDeviceInfov+0x10c>
  547f2c:	e59d000c 	ldr	r0, [sp, #12]
  547f30:	e28d1010 	add	r1, sp, #16	; 0x10
  547f34:	e240000c 	sub	r0, r0, #12	; 0xc
  547f38:	eb1c980e 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  547f3c:	e1a00004 	mov	r0, r4
  547f40:	e28dd020 	add	sp, sp, #32	; 0x20
  547f44:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  547f48:	e2850008 	add	r0, r5, #8	; 0x8
  547f4c:	e3e01000 	mvn	r1, #0	; 0x0
  547f50:	eb1cefe2 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  547f54:	e3500000 	cmp	r0, #0	; 0x0
  547f58:	cafffff3 	bgt	547f2c <_Z18RetrieveDeviceInfov+0xf0>
  547f5c:	e1a00005 	mov	r0, r5
  547f60:	e3a01000 	mov	r1, #0	; 0x0
  547f64:	ebf91105 	bl	38c380 <_Z10CustomFreePvi>
  547f68:	eaffffef 	b	547f2c <_Z18RetrieveDeviceInfov+0xf0>
  547f6c:	0093d658 	.word	0x0093d658
  547f70:	00004b4c 	.word	0x00004b4c
  547f74:	0082c674 	.word	0x0082c674
  547f78:	000041b8 	.word	0x000041b8
