/* _ZN11WaterTweaks6CreateEPN6glitch7IDeviceE
 * WaterTweaks::Create(glitch::IDevice*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28963
 * Address: 0x003a5af0  Size: 0x33c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:WaterTweaks
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28963
 * Status: analysis listing
 */

003a5af0 <_ZN11WaterTweaks6CreateEPN6glitch7IDeviceE>:
  3a5af0:	e59f1298 	ldr	r1, [pc, #664]	; 3a5d90 <_ZN11WaterTweaks6CreateEPN6glitch7IDeviceE+0x2a0>
  3a5af4:	e3a03001 	mov	r3, #1	; 0x1
  3a5af8:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  3a5afc:	e3002672 	movw	r2, #1650	; 0x672
  3a5b00:	e24dd028 	sub	sp, sp, #40	; 0x28
  3a5b04:	e1a06000 	mov	r6, r0
  3a5b08:	e08f1001 	add	r1, pc, r1
  3a5b0c:	e3a00058 	mov	r0, #88	; 0x58
  3a5b10:	ebff99e5 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3a5b14:	e59f4278 	ldr	r4, [pc, #632]	; 3a5d94 <_ZN11WaterTweaks6CreateEPN6glitch7IDeviceE+0x2a4>
  3a5b18:	e28d8014 	add	r8, sp, #20	; 0x14
  3a5b1c:	e28d7004 	add	r7, sp, #4	; 0x4
  3a5b20:	e08f4004 	add	r4, pc, r4
  3a5b24:	e1a05000 	mov	r5, r0
  3a5b28:	eb15a3a1 	bl	90e9b4 <_ZN3glf8debugger9TweakableC2Ev>
  3a5b2c:	e59f3264 	ldr	r3, [pc, #612]	; 3a5d98 <_ZN11WaterTweaks6CreateEPN6glitch7IDeviceE+0x2a8>
  3a5b30:	e1a00005 	mov	r0, r5
  3a5b34:	e59f1260 	ldr	r1, [pc, #608]	; 3a5d9c <_ZN11WaterTweaks6CreateEPN6glitch7IDeviceE+0x2ac>
  3a5b38:	e3a02008 	mov	r2, #8	; 0x8
  3a5b3c:	e5856054 	str	r6, [r5, #84]
  3a5b40:	e285a004 	add	sl, r5, #4	; 0x4
  3a5b44:	e7943003 	ldr	r3, [r4, r3]
  3a5b48:	e08f1001 	add	r1, pc, r1
  3a5b4c:	e59f624c 	ldr	r6, [pc, #588]	; 3a5da0 <_ZN11WaterTweaks6CreateEPN6glitch7IDeviceE+0x2b0>
  3a5b50:	e0833002 	add	r3, r3, r2
  3a5b54:	e4803040 	str	r3, [r0], #64
  3a5b58:	eb23288a 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  3a5b5c:	e59f3240 	ldr	r3, [pc, #576]	; 3a5da4 <_ZN11WaterTweaks6CreateEPN6glitch7IDeviceE+0x2b4>
  3a5b60:	e59f1240 	ldr	r1, [pc, #576]	; 3a5da8 <_ZN11WaterTweaks6CreateEPN6glitch7IDeviceE+0x2b8>
  3a5b64:	e1a00005 	mov	r0, r5
  3a5b68:	e08f6006 	add	r6, pc, r6
  3a5b6c:	e7942003 	ldr	r2, [r4, r3]
  3a5b70:	e08f1001 	add	r1, pc, r1
  3a5b74:	ebff9720 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a5b78:	e59f322c 	ldr	r3, [pc, #556]	; 3a5dac <_ZN11WaterTweaks6CreateEPN6glitch7IDeviceE+0x2bc>
  3a5b7c:	e59f122c 	ldr	r1, [pc, #556]	; 3a5db0 <_ZN11WaterTweaks6CreateEPN6glitch7IDeviceE+0x2c0>
  3a5b80:	e1a00005 	mov	r0, r5
  3a5b84:	e7942003 	ldr	r2, [r4, r3]
  3a5b88:	e08f1001 	add	r1, pc, r1
  3a5b8c:	ebff971a 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a5b90:	e59f321c 	ldr	r3, [pc, #540]	; 3a5db4 <_ZN11WaterTweaks6CreateEPN6glitch7IDeviceE+0x2c4>
  3a5b94:	e59f121c 	ldr	r1, [pc, #540]	; 3a5db8 <_ZN11WaterTweaks6CreateEPN6glitch7IDeviceE+0x2c8>
  3a5b98:	e1a00005 	mov	r0, r5
  3a5b9c:	e7942003 	ldr	r2, [r4, r3]
  3a5ba0:	e08f1001 	add	r1, pc, r1
  3a5ba4:	ebff9714 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a5ba8:	e59f320c 	ldr	r3, [pc, #524]	; 3a5dbc <_ZN11WaterTweaks6CreateEPN6glitch7IDeviceE+0x2cc>
  3a5bac:	e59f120c 	ldr	r1, [pc, #524]	; 3a5dc0 <_ZN11WaterTweaks6CreateEPN6glitch7IDeviceE+0x2d0>
  3a5bb0:	e1a00005 	mov	r0, r5
  3a5bb4:	e7942003 	ldr	r2, [r4, r3]
  3a5bb8:	e08f1001 	add	r1, pc, r1
  3a5bbc:	ebff970e 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a5bc0:	e59f31fc 	ldr	r3, [pc, #508]	; 3a5dc4 <_ZN11WaterTweaks6CreateEPN6glitch7IDeviceE+0x2d4>
  3a5bc4:	e59f11fc 	ldr	r1, [pc, #508]	; 3a5dc8 <_ZN11WaterTweaks6CreateEPN6glitch7IDeviceE+0x2d8>
  3a5bc8:	e1a00005 	mov	r0, r5
  3a5bcc:	e7942003 	ldr	r2, [r4, r3]
  3a5bd0:	e08f1001 	add	r1, pc, r1
  3a5bd4:	ebff9708 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a5bd8:	e59f31ec 	ldr	r3, [pc, #492]	; 3a5dcc <_ZN11WaterTweaks6CreateEPN6glitch7IDeviceE+0x2dc>
  3a5bdc:	e59f11ec 	ldr	r1, [pc, #492]	; 3a5dd0 <_ZN11WaterTweaks6CreateEPN6glitch7IDeviceE+0x2e0>
  3a5be0:	e1a00005 	mov	r0, r5
  3a5be4:	e7942003 	ldr	r2, [r4, r3]
  3a5be8:	e08f1001 	add	r1, pc, r1
  3a5bec:	ebff9702 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a5bf0:	e59f31dc 	ldr	r3, [pc, #476]	; 3a5dd4 <_ZN11WaterTweaks6CreateEPN6glitch7IDeviceE+0x2e4>
  3a5bf4:	e59f11dc 	ldr	r1, [pc, #476]	; 3a5dd8 <_ZN11WaterTweaks6CreateEPN6glitch7IDeviceE+0x2e8>
  3a5bf8:	e1a00005 	mov	r0, r5
  3a5bfc:	e7942003 	ldr	r2, [r4, r3]
  3a5c00:	e08f1001 	add	r1, pc, r1
  3a5c04:	ebff96fc 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a5c08:	e59f31cc 	ldr	r3, [pc, #460]	; 3a5ddc <_ZN11WaterTweaks6CreateEPN6glitch7IDeviceE+0x2ec>
  3a5c0c:	e1a00005 	mov	r0, r5
  3a5c10:	e1a01006 	mov	r1, r6
  3a5c14:	e7949003 	ldr	r9, [r4, r3]
  3a5c18:	ebff9657 	bl	38b57c <_ZN3glf8debugger9Tweakable20RegisterVariableNameEPKc>
  3a5c1c:	e28d2024 	add	r2, sp, #36	; 0x24
  3a5c20:	e1a01006 	mov	r1, r6
  3a5c24:	e1a00008 	mov	r0, r8
  3a5c28:	eb23233b 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  3a5c2c:	e1a01008 	mov	r1, r8
  3a5c30:	e1a0000a 	mov	r0, sl
  3a5c34:	eb013d51 	bl	3f5180 <_ZNSt3mapISsN3glf8debugger9Tweakable7MappingESt4lessISsESaISt4pairIKSsS3_EEEixERS7_>
  3a5c38:	e59f31a0 	ldr	r3, [pc, #416]	; 3a5de0 <_ZN11WaterTweaks6CreateEPN6glitch7IDeviceE+0x2f0>
  3a5c3c:	e3a02006 	mov	r2, #6	; 0x6
  3a5c40:	e98d0204 	stmib	sp, {r2, r9}
  3a5c44:	e2871008 	add	r1, r7, #8	; 0x8
  3a5c48:	e7943003 	ldr	r3, [r4, r3]
  3a5c4c:	e283300c 	add	r3, r3, #12	; 0xc
  3a5c50:	e58d3010 	str	r3, [sp, #16]
  3a5c54:	e58d300c 	str	r3, [sp, #12]
  3a5c58:	e1a06000 	mov	r6, r0
  3a5c5c:	e2800008 	add	r0, r0, #8	; 0x8
  3a5c60:	e5862000 	str	r2, [r6]
  3a5c64:	e59d3008 	ldr	r3, [sp, #8]
  3a5c68:	e5863004 	str	r3, [r6, #4]
  3a5c6c:	eb232682 	bl	c6f67c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37540>
  3a5c70:	e287100c 	add	r1, r7, #12	; 0xc
  3a5c74:	e286000c 	add	r0, r6, #12	; 0xc
  3a5c78:	eb23267f 	bl	c6f67c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37540>
  3a5c7c:	e59d0010 	ldr	r0, [sp, #16]
  3a5c80:	e28d1020 	add	r1, sp, #32	; 0x20
  3a5c84:	e240000c 	sub	r0, r0, #12	; 0xc
  3a5c88:	eb2320ba 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  3a5c8c:	e59d000c 	ldr	r0, [sp, #12]
  3a5c90:	e28d101c 	add	r1, sp, #28	; 0x1c
  3a5c94:	e240000c 	sub	r0, r0, #12	; 0xc
  3a5c98:	eb2320b6 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  3a5c9c:	e59d0014 	ldr	r0, [sp, #20]
  3a5ca0:	e28d1018 	add	r1, sp, #24	; 0x18
  3a5ca4:	e240000c 	sub	r0, r0, #12	; 0xc
  3a5ca8:	eb2320b2 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  3a5cac:	e59f3130 	ldr	r3, [pc, #304]	; 3a5de4 <_ZN11WaterTweaks6CreateEPN6glitch7IDeviceE+0x2f4>
  3a5cb0:	e59f1130 	ldr	r1, [pc, #304]	; 3a5de8 <_ZN11WaterTweaks6CreateEPN6glitch7IDeviceE+0x2f8>
  3a5cb4:	e1a00005 	mov	r0, r5
  3a5cb8:	e7942003 	ldr	r2, [r4, r3]
  3a5cbc:	e08f1001 	add	r1, pc, r1
  3a5cc0:	ebff96cd 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a5cc4:	e59f3120 	ldr	r3, [pc, #288]	; 3a5dec <_ZN11WaterTweaks6CreateEPN6glitch7IDeviceE+0x2fc>
  3a5cc8:	e59f1120 	ldr	r1, [pc, #288]	; 3a5df0 <_ZN11WaterTweaks6CreateEPN6glitch7IDeviceE+0x300>
  3a5ccc:	e1a00005 	mov	r0, r5
  3a5cd0:	e7942003 	ldr	r2, [r4, r3]
  3a5cd4:	e08f1001 	add	r1, pc, r1
  3a5cd8:	ebff96c7 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a5cdc:	e59f3110 	ldr	r3, [pc, #272]	; 3a5df4 <_ZN11WaterTweaks6CreateEPN6glitch7IDeviceE+0x304>
  3a5ce0:	e59f1110 	ldr	r1, [pc, #272]	; 3a5df8 <_ZN11WaterTweaks6CreateEPN6glitch7IDeviceE+0x308>
  3a5ce4:	e1a00005 	mov	r0, r5
  3a5ce8:	e7942003 	ldr	r2, [r4, r3]
  3a5cec:	e08f1001 	add	r1, pc, r1
  3a5cf0:	ebff96c1 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a5cf4:	e59f3100 	ldr	r3, [pc, #256]	; 3a5dfc <_ZN11WaterTweaks6CreateEPN6glitch7IDeviceE+0x30c>
  3a5cf8:	e59f1100 	ldr	r1, [pc, #256]	; 3a5e00 <_ZN11WaterTweaks6CreateEPN6glitch7IDeviceE+0x310>
  3a5cfc:	e1a00005 	mov	r0, r5
  3a5d00:	e7942003 	ldr	r2, [r4, r3]
  3a5d04:	e08f1001 	add	r1, pc, r1
  3a5d08:	ebff96bb 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a5d0c:	e59f30f0 	ldr	r3, [pc, #240]	; 3a5e04 <_ZN11WaterTweaks6CreateEPN6glitch7IDeviceE+0x314>
  3a5d10:	e59f10f0 	ldr	r1, [pc, #240]	; 3a5e08 <_ZN11WaterTweaks6CreateEPN6glitch7IDeviceE+0x318>
  3a5d14:	e1a00005 	mov	r0, r5
  3a5d18:	e7942003 	ldr	r2, [r4, r3]
  3a5d1c:	e08f1001 	add	r1, pc, r1
  3a5d20:	ebff96b5 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a5d24:	e59f30e0 	ldr	r3, [pc, #224]	; 3a5e0c <_ZN11WaterTweaks6CreateEPN6glitch7IDeviceE+0x31c>
  3a5d28:	e59f10e0 	ldr	r1, [pc, #224]	; 3a5e10 <_ZN11WaterTweaks6CreateEPN6glitch7IDeviceE+0x320>
  3a5d2c:	e1a00005 	mov	r0, r5
  3a5d30:	e7942003 	ldr	r2, [r4, r3]
  3a5d34:	e08f1001 	add	r1, pc, r1
  3a5d38:	ebff96af 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a5d3c:	e59f30d0 	ldr	r3, [pc, #208]	; 3a5e14 <_ZN11WaterTweaks6CreateEPN6glitch7IDeviceE+0x324>
  3a5d40:	e59f10d0 	ldr	r1, [pc, #208]	; 3a5e18 <_ZN11WaterTweaks6CreateEPN6glitch7IDeviceE+0x328>
  3a5d44:	e1a00005 	mov	r0, r5
  3a5d48:	e7942003 	ldr	r2, [r4, r3]
  3a5d4c:	e08f1001 	add	r1, pc, r1
  3a5d50:	ebff96a9 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a5d54:	e59f30c0 	ldr	r3, [pc, #192]	; 3a5e1c <_ZN11WaterTweaks6CreateEPN6glitch7IDeviceE+0x32c>
  3a5d58:	e59f10c0 	ldr	r1, [pc, #192]	; 3a5e20 <_ZN11WaterTweaks6CreateEPN6glitch7IDeviceE+0x330>
  3a5d5c:	e1a00005 	mov	r0, r5
  3a5d60:	e7942003 	ldr	r2, [r4, r3]
  3a5d64:	e08f1001 	add	r1, pc, r1
  3a5d68:	ebff96a3 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a5d6c:	e59f30b0 	ldr	r3, [pc, #176]	; 3a5e24 <_ZN11WaterTweaks6CreateEPN6glitch7IDeviceE+0x334>
  3a5d70:	e59f10b0 	ldr	r1, [pc, #176]	; 3a5e28 <_ZN11WaterTweaks6CreateEPN6glitch7IDeviceE+0x338>
  3a5d74:	e1a00005 	mov	r0, r5
  3a5d78:	e7942003 	ldr	r2, [r4, r3]
  3a5d7c:	e08f1001 	add	r1, pc, r1
  3a5d80:	ebff969d 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a5d84:	e1a00005 	mov	r0, r5
  3a5d88:	e28dd028 	add	sp, sp, #40	; 0x28
  3a5d8c:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  3a5d90:	00985548 	.word	0x00985548
  3a5d94:	00adf984 	.word	0x00adf984
  3a5d98:	000044b0 	.word	0x000044b0
  3a5d9c:	00986bec 	.word	0x00986bec
  3a5da0:	00986c64 	.word	0x00986c64
  3a5da4:	00000d90 	.word	0x00000d90
  3a5da8:	00986bd0 	.word	0x00986bd0
  3a5dac:	000034c0 	.word	0x000034c0
  3a5db0:	00986bcc 	.word	0x00986bcc
  3a5db4:	00004614 	.word	0x00004614
  3a5db8:	00986bc8 	.word	0x00986bc8
  3a5dbc:	00001b08 	.word	0x00001b08
  3a5dc0:	00986bc4 	.word	0x00986bc4
  3a5dc4:	00002c84 	.word	0x00002c84
  3a5dc8:	00986bc0 	.word	0x00986bc0
  3a5dcc:	00002e24 	.word	0x00002e24
  3a5dd0:	00986bbc 	.word	0x00986bbc
  3a5dd4:	00003740 	.word	0x00003740
  3a5dd8:	00986bb8 	.word	0x00986bb8
  3a5ddc:	000045b0 	.word	0x000045b0
  3a5de0:	00004b4c 	.word	0x00004b4c
  3a5de4:	000042d0 	.word	0x000042d0
  3a5de8:	00986b24 	.word	0x00986b24
  3a5dec:	000038d0 	.word	0x000038d0
  3a5df0:	00986b20 	.word	0x00986b20
  3a5df4:	00001900 	.word	0x00001900
  3a5df8:	00986b18 	.word	0x00986b18
  3a5dfc:	00004ab0 	.word	0x00004ab0
  3a5e00:	00986b18 	.word	0x00986b18
  3a5e04:	00003bb4 	.word	0x00003bb4
  3a5e08:	00986b1c 	.word	0x00986b1c
  3a5e0c:	00002a24 	.word	0x00002a24
  3a5e10:	00986b20 	.word	0x00986b20
  3a5e14:	00002690 	.word	0x00002690
  3a5e18:	00986b24 	.word	0x00986b24
  3a5e1c:	00003aa8 	.word	0x00003aa8
  3a5e20:	00986b2c 	.word	0x00986b2c
  3a5e24:	000024a4 	.word	0x000024a4
  3a5e28:	00986b34 	.word	0x00986b34
