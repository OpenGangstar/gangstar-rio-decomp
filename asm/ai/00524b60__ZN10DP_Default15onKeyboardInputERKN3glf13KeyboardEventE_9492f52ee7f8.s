/* _ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE
 * DP_Default::onKeyboardInput(glf::KeyboardEvent const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6055
 * Address: 0x00524b60  Size: 0x1fe0
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:DP_Default
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6055
 * Status: analysis listing
 */

00524b60 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE>:
  524b60:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  524b64:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  524b68:	e59f48e0 	ldr	r4, [pc, #2272]	; 525450 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x8f0>
  524b6c:	e59f68e0 	ldr	r6, [pc, #2272]	; 525454 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x8f4>
  524b70:	e24ddf73 	sub	sp, sp, #460	; 0x1cc
  524b74:	e08f4004 	add	r4, pc, r4
  524b78:	e1a05001 	mov	r5, r1
  524b7c:	eb001294 	bl	5295d4 <_ZN12DebugProfile15onKeyboardInputERKN3glf13KeyboardEventE>
  524b80:	e7943006 	ldr	r3, [r4, r6]
  524b84:	e5937000 	ldr	r7, [r3]
  524b88:	e3570000 	cmp	r7, #0	; 0x0
  524b8c:	0a0000f2 	beq	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524b90:	e59f38c0 	ldr	r3, [pc, #2240]	; 525458 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x8f8>
  524b94:	e7942003 	ldr	r2, [r4, r3]
  524b98:	e5d23000 	ldrb	r3, [r2]
  524b9c:	e3530000 	cmp	r3, #0	; 0x0
  524ba0:	0a00000d 	beq	524bdc <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x7c>
  524ba4:	e59f1914 	ldr	r1, [pc, #2324]	; 5254c0 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x960>
  524ba8:	e3a03000 	mov	r3, #0	; 0x0
  524bac:	e5c23000 	strb	r3, [r2]
  524bb0:	e7948001 	ldr	r8, [r4, r1]
  524bb4:	e59f1908 	ldr	r1, [pc, #2312]	; 5254c4 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x964>
  524bb8:	e5c83000 	strb	r3, [r8]
  524bbc:	e794c001 	ldr	ip, [r4, r1]
  524bc0:	e59f1894 	ldr	r1, [pc, #2196]	; 52545c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x8fc>
  524bc4:	e5cc3000 	strb	r3, [ip]
  524bc8:	e7940001 	ldr	r0, [r4, r1]
  524bcc:	e59f18c8 	ldr	r1, [pc, #2248]	; 52549c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x93c>
  524bd0:	e5c03000 	strb	r3, [r0]
  524bd4:	e7941001 	ldr	r1, [r4, r1]
  524bd8:	e5c13000 	strb	r3, [r1]
  524bdc:	e5953014 	ldr	r3, [r5, #20]
  524be0:	e353005c 	cmp	r3, #92	; 0x5c
  524be4:	908ff103 	addls	pc, pc, r3, lsl #2
  524be8:	ea0000db 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524bec:	ea00025a 	b	52555c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x9fc>
  524bf0:	ea00024e 	b	525530 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x9d0>
  524bf4:	ea0000d8 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524bf8:	ea000240 	b	525500 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x9a0>
  524bfc:	ea000233 	b	5254d0 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x970>
  524c00:	ea0000d5 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524c04:	ea00030b 	b	525838 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0xcd8>
  524c08:	ea0000d3 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524c0c:	ea0000d2 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524c10:	ea0000d1 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524c14:	ea0002fd 	b	525810 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0xcb0>
  524c18:	ea000205 	b	525434 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x8d4>
  524c1c:	ea0001a4 	b	5252b4 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x754>
  524c20:	ea00043a 	b	525d10 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x11b0>
  524c24:	ea0002c9 	b	525750 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0xbf0>
  524c28:	ea0002a2 	b	5256b8 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0xb58>
  524c2c:	ea0000ca 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524c30:	ea000292 	b	525680 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0xb20>
  524c34:	ea0000c8 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524c38:	ea000048 	b	524d60 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x200>
  524c3c:	ea0000c6 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524c40:	ea000444 	b	525d58 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x11f8>
  524c44:	ea00013a 	b	525134 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x5d4>
  524c48:	ea000409 	b	525c74 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1114>
  524c4c:	ea0003fb 	b	525c40 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x10e0>
  524c50:	ea000413 	b	525ca4 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1144>
  524c54:	ea0002e7 	b	5257f8 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0xc98>
  524c58:	ea0000bf 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524c5c:	ea0000be 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524c60:	ea0000bd 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524c64:	ea00018c 	b	52529c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x73c>
  524c68:	ea000185 	b	525284 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x724>
  524c6c:	ea000163 	b	525200 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x6a0>
  524c70:	ea000137 	b	525154 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x5f4>
  524c74:	ea0000b8 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524c78:	ea0000b7 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524c7c:	ea0003b5 	b	525b58 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0xff8>
  524c80:	ea000338 	b	525968 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0xe08>
  524c84:	ea000378 	b	525a6c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0xf0c>
  524c88:	ea000241 	b	525594 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0xa34>
  524c8c:	ea0000b2 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524c90:	ea0000b1 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524c94:	ea0000b0 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524c98:	ea0000af 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524c9c:	ea0000ae 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524ca0:	ea0000ad 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524ca4:	ea0000ac 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524ca8:	ea0000ab 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524cac:	ea0000aa 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524cb0:	ea0000a9 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524cb4:	ea0000a8 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524cb8:	ea0000a7 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524cbc:	ea0000a6 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524cc0:	ea0002f5 	b	52589c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0xd3c>
  524cc4:	ea0000a4 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524cc8:	ea0000a3 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524ccc:	ea0002e4 	b	525864 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0xd04>
  524cd0:	ea0000a1 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524cd4:	ea0000a0 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524cd8:	ea00009f 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524cdc:	ea00009e 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524ce0:	ea00009d 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524ce4:	ea00009c 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524ce8:	ea00009b 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524cec:	ea00009a 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524cf0:	ea000099 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524cf4:	ea0002ff 	b	5258f8 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0xd98>
  524cf8:	ea0000f1 	b	5250c4 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x564>
  524cfc:	ea0000db 	b	525070 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x510>
  524d00:	ea0000c5 	b	52501c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x4bc>
  524d04:	ea000094 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524d08:	ea000093 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524d0c:	ea000092 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524d10:	ea000268 	b	5256b8 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0xb58>
  524d14:	ea000090 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524d18:	ea00008f 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524d1c:	ea00008e 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524d20:	ea00008d 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524d24:	ea00008c 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524d28:	ea00008b 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524d2c:	ea00008a 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524d30:	ea000089 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524d34:	ea000088 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524d38:	ea000087 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524d3c:	ea000086 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524d40:	ea000085 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524d44:	ea000087 	b	524f68 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x408>
  524d48:	ea000083 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524d4c:	ea000082 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524d50:	ea000081 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524d54:	ea000080 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524d58:	ea00007f 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524d5c:	ea0003e2 	b	525cec <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x118c>
  524d60:	e59f06f8 	ldr	r0, [pc, #1784]	; 525460 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x900>
  524d64:	e08f0000 	add	r0, pc, r0
  524d68:	eb0f8066 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  524d6c:	e7943006 	ldr	r3, [r4, r6]
  524d70:	e5934000 	ldr	r4, [r3]
  524d74:	e3540000 	cmp	r4, #0	; 0x0
  524d78:	0a000077 	beq	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524d7c:	e28d0e1b 	add	r0, sp, #432	; 0x1b0
  524d80:	e1a01004 	mov	r1, r4
  524d84:	e5943000 	ldr	r3, [r4]
  524d88:	e1a0e00f 	mov	lr, pc
  524d8c:	e593f06c 	ldr	pc, [r3, #108]
  524d90:	e28d0f69 	add	r0, sp, #420	; 0x1a4
  524d94:	e1a01004 	mov	r1, r4
  524d98:	e5943000 	ldr	r3, [r4]
  524d9c:	ed9d8a6c 	flds	s16, [sp, #432]
  524da0:	e1a0e00f 	mov	lr, pc
  524da4:	e593f06c 	ldr	pc, [r3, #108]
  524da8:	eeb78ac8 	fcvtds	d8, s16
  524dac:	e28d0f66 	add	r0, sp, #408	; 0x198
  524db0:	e1a01004 	mov	r1, r4
  524db4:	e5943000 	ldr	r3, [r4]
  524db8:	ed9d9a6a 	flds	s18, [sp, #424]
  524dbc:	e1a0e00f 	mov	lr, pc
  524dc0:	e593f06c 	ldr	pc, [r3, #108]
  524dc4:	ed9d7a68 	flds	s14, [sp, #416]
  524dc8:	e59f0694 	ldr	r0, [pc, #1684]	; 525464 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x904>
  524dcc:	e08f0000 	add	r0, pc, r0
  524dd0:	eeb77ac7 	fcvtds	d7, s14
  524dd4:	ec532b18 	vmov	r2, r3, d8
  524dd8:	eeb79ac9 	fcvtds	d9, s18
  524ddc:	ed8d7b02 	vstr	d7, [sp, #8]
  524de0:	ed8d9b00 	vstr	d9, [sp]
  524de4:	eb0f8047 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  524de8:	e5943770 	ldr	r3, [r4, #1904]
  524dec:	e3530000 	cmp	r3, #0	; 0x0
  524df0:	0a000059 	beq	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524df4:	e593409c 	ldr	r4, [r3, #156]
  524df8:	e3540000 	cmp	r4, #0	; 0x0
  524dfc:	0a000056 	beq	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524e00:	e5942000 	ldr	r2, [r4]
  524e04:	e1a00004 	mov	r0, r4
  524e08:	e5935030 	ldr	r5, [r3, #48]
  524e0c:	e1a0e00f 	mov	lr, pc
  524e10:	e592f068 	ldr	pc, [r2, #104]
  524e14:	e1a01005 	mov	r1, r5
  524e18:	e1a02000 	mov	r2, r0
  524e1c:	e59f0644 	ldr	r0, [pc, #1604]	; 525468 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x908>
  524e20:	e08f0000 	add	r0, pc, r0
  524e24:	eb0f8037 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  524e28:	e5943000 	ldr	r3, [r4]
  524e2c:	e28d0f71 	add	r0, sp, #452	; 0x1c4
  524e30:	e1a01004 	mov	r1, r4
  524e34:	e1a0e00f 	mov	lr, pc
  524e38:	e593f0f8 	ldr	pc, [r3, #248]
  524e3c:	e59d31c4 	ldr	r3, [sp, #452]
  524e40:	e3530000 	cmp	r3, #0	; 0x0
  524e44:	0a0006d6 	beq	5269a4 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1e44>
  524e48:	e1a00003 	mov	r0, r3
  524e4c:	e5933000 	ldr	r3, [r3]
  524e50:	e1a0e00f 	mov	lr, pc
  524e54:	e593f010 	ldr	pc, [r3, #16]
  524e58:	e1a01000 	mov	r1, r0
  524e5c:	e59f0608 	ldr	r0, [pc, #1544]	; 52546c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x90c>
  524e60:	e08f0000 	add	r0, pc, r0
  524e64:	eb0f8027 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  524e68:	e59d01c4 	ldr	r0, [sp, #452]
  524e6c:	e3500000 	cmp	r0, #0	; 0x0
  524e70:	0a000000 	beq	524e78 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x318>
  524e74:	ebf991d8 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  524e78:	e5943000 	ldr	r3, [r4]
  524e7c:	e1a01004 	mov	r1, r4
  524e80:	e28d0d07 	add	r0, sp, #448	; 0x1c0
  524e84:	e1a0e00f 	mov	lr, pc
  524e88:	e593f0f8 	ldr	pc, [r3, #248]
  524e8c:	e59d31c0 	ldr	r3, [sp, #448]
  524e90:	e3530000 	cmp	r3, #0	; 0x0
  524e94:	0a0006af 	beq	526958 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1df8>
  524e98:	e1a01003 	mov	r1, r3
  524e9c:	e28d0f6f 	add	r0, sp, #444	; 0x1bc
  524ea0:	e5933000 	ldr	r3, [r3]
  524ea4:	e3a02000 	mov	r2, #0	; 0x0
  524ea8:	e1a0e00f 	mov	lr, pc
  524eac:	e593f014 	ldr	pc, [r3, #20]
  524eb0:	e59d41bc 	ldr	r4, [sp, #444]
  524eb4:	e3540000 	cmp	r4, #0	; 0x0
  524eb8:	0a000006 	beq	524ed8 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x378>
  524ebc:	e2840004 	add	r0, r4, #4	; 0x4
  524ec0:	e3a01001 	mov	r1, #1	; 0x1
  524ec4:	ebf9875d 	bl	386c40 <__aeabi_uwrite8+0x610>
  524ec8:	e59d01bc 	ldr	r0, [sp, #444]
  524ecc:	e3500000 	cmp	r0, #0	; 0x0
  524ed0:	0a000000 	beq	524ed8 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x378>
  524ed4:	ebf991c0 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  524ed8:	e59d01c0 	ldr	r0, [sp, #448]
  524edc:	e3500000 	cmp	r0, #0	; 0x0
  524ee0:	0a000000 	beq	524ee8 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x388>
  524ee4:	ebf991bc 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  524ee8:	e3540000 	cmp	r4, #0	; 0x0
  524eec:	0a0006a3 	beq	526980 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1e20>
  524ef0:	e5945008 	ldr	r5, [r4, #8]
  524ef4:	e5946014 	ldr	r6, [r4, #20]
  524ef8:	e3550000 	cmp	r5, #0	; 0x0
  524efc:	0a0005aa 	beq	5265ac <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1a4c>
  524f00:	e1a00005 	mov	r0, r5
  524f04:	e3a01001 	mov	r1, #1	; 0x1
  524f08:	ebf9874c 	bl	386c40 <__aeabi_uwrite8+0x610>
  524f0c:	e1a00005 	mov	r0, r5
  524f10:	e3a01001 	mov	r1, #1	; 0x1
  524f14:	e5957008 	ldr	r7, [r5, #8]
  524f18:	ebf98756 	bl	386c78 <__aeabi_uwrite8+0x648>
  524f1c:	e3500000 	cmp	r0, #0	; 0x0
  524f20:	0a00061c 	beq	526798 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1c38>
  524f24:	e1d432b2 	ldrh	r3, [r4, #34]
  524f28:	e3530006 	cmp	r3, #6	; 0x6
  524f2c:	0a00052a 	beq	5263dc <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x187c>
  524f30:	e59f0538 	ldr	r0, [pc, #1336]	; 525470 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x910>
  524f34:	e08f0000 	add	r0, pc, r0
  524f38:	eb0f7ff2 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  524f3c:	e3a03000 	mov	r3, #0	; 0x0
  524f40:	e59f052c 	ldr	r0, [pc, #1324]	; 525474 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x914>
  524f44:	e1a01007 	mov	r1, r7
  524f48:	e1a02006 	mov	r2, r6
  524f4c:	e08f0000 	add	r0, pc, r0
  524f50:	eb0f7fec 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  524f54:	e1a00004 	mov	r0, r4
  524f58:	ebf9919f 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  524f5c:	e28ddf73 	add	sp, sp, #460	; 0x1cc
  524f60:	ecbd8b04 	vldmia	sp!, {d8-d9}
  524f64:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  524f68:	e1d530b0 	ldrh	r3, [r5]
  524f6c:	e35300cd 	cmp	r3, #205	; 0xcd
  524f70:	1afffff9 	bne	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524f74:	ebfa5190 	bl	3b95bc <_ZN9GS3DStuff8isInGameEv>
  524f78:	e3500000 	cmp	r0, #0	; 0x0
  524f7c:	0afffff6 	beq	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524f80:	e59f3534 	ldr	r3, [pc, #1332]	; 5254bc <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x95c>
  524f84:	e7943003 	ldr	r3, [r4, r3]
  524f88:	e5d33000 	ldrb	r3, [r3]
  524f8c:	e3530000 	cmp	r3, #0	; 0x0
  524f90:	1afffff1 	bne	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524f94:	e7943006 	ldr	r3, [r4, r6]
  524f98:	e5933000 	ldr	r3, [r3]
  524f9c:	e5932884 	ldr	r2, [r3, #2180]
  524fa0:	e3520000 	cmp	r2, #0	; 0x0
  524fa4:	0a000007 	beq	524fc8 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x468>
  524fa8:	e30028b8 	movw	r2, #2232	; 0x8b8
  524fac:	e3a08c01 	mov	r8, #256	; 0x100
  524fb0:	e3a09000 	mov	r9, #0	; 0x0
  524fb4:	e183a0d2 	ldrd	sl, [r3, r2]
  524fb8:	e00a0008 	and	r0, sl, r8
  524fbc:	e00b1009 	and	r1, fp, r9
  524fc0:	e3500c01 	cmp	r0, #256	; 0x100
  524fc4:	0a000632 	beq	526894 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1d34>
  524fc8:	e1a00003 	mov	r0, r3
  524fcc:	e5933000 	ldr	r3, [r3]
  524fd0:	e1a0e00f 	mov	lr, pc
  524fd4:	e593f184 	ldr	pc, [r3, #388]
  524fd8:	e3500000 	cmp	r0, #0	; 0x0
  524fdc:	1affffde 	bne	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  524fe0:	e7945006 	ldr	r5, [r4, r6]
  524fe4:	e5953000 	ldr	r3, [r5]
  524fe8:	e1a00003 	mov	r0, r3
  524fec:	e5933000 	ldr	r3, [r3]
  524ff0:	e1a0e00f 	mov	lr, pc
  524ff4:	e593f210 	ldr	pc, [r3, #528]
  524ff8:	e3500000 	cmp	r0, #0	; 0x0
  524ffc:	0a000627 	beq	5268a0 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1d40>
  525000:	e7943006 	ldr	r3, [r4, r6]
  525004:	e5933000 	ldr	r3, [r3]
  525008:	e1a00003 	mov	r0, r3
  52500c:	e5933000 	ldr	r3, [r3]
  525010:	e1a0e00f 	mov	lr, pc
  525014:	e593f20c 	ldr	pc, [r3, #524]
  525018:	eaffffcf 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  52501c:	e1a00007 	mov	r0, r7
  525020:	e5973000 	ldr	r3, [r7]
  525024:	e1a0e00f 	mov	lr, pc
  525028:	e593f184 	ldr	pc, [r3, #388]
  52502c:	e3500000 	cmp	r0, #0	; 0x0
  525030:	0a000383 	beq	525e44 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x12e4>
  525034:	eef17a08 	fconsts	s15, #24
  525038:	e59f3474 	ldr	r3, [pc, #1140]	; 5254b4 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x954>
  52503c:	e7944003 	ldr	r4, [r4, r3]
  525040:	edc47a00 	fsts	s15, [r4]
  525044:	ebff7156 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  525048:	e5941000 	ldr	r1, [r4]
  52504c:	e3a02000 	mov	r2, #0	; 0x0
  525050:	ebff73b8 	bl	501f38 <_ZN13CameraManager4zoomEff>
  525054:	edd47a00 	flds	s15, [r4]
  525058:	eeb76ae7 	fcvtds	d6, s15
  52505c:	e59f0414 	ldr	r0, [pc, #1044]	; 525478 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x918>
  525060:	e08f0000 	add	r0, pc, r0
  525064:	ec532b16 	vmov	r2, r3, d6
  525068:	eb0f7fa6 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  52506c:	eaffffba 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  525070:	e1a00007 	mov	r0, r7
  525074:	e5973000 	ldr	r3, [r7]
  525078:	e1a0e00f 	mov	lr, pc
  52507c:	e593f184 	ldr	pc, [r3, #388]
  525080:	e3500000 	cmp	r0, #0	; 0x0
  525084:	0a00033c 	beq	525d7c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x121c>
  525088:	e59f3424 	ldr	r3, [pc, #1060]	; 5254b4 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x954>
  52508c:	eddf7aee 	flds	s15, [pc, #952]
  525090:	e7944003 	ldr	r4, [r4, r3]
  525094:	edc47a00 	fsts	s15, [r4]
  525098:	ebff7141 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  52509c:	e3a02000 	mov	r2, #0	; 0x0
  5250a0:	e5941000 	ldr	r1, [r4]
  5250a4:	ebff73a3 	bl	501f38 <_ZN13CameraManager4zoomEff>
  5250a8:	edd47a00 	flds	s15, [r4]
  5250ac:	eeb76ae7 	fcvtds	d6, s15
  5250b0:	e59f03c4 	ldr	r0, [pc, #964]	; 52547c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x91c>
  5250b4:	e08f0000 	add	r0, pc, r0
  5250b8:	ec532b16 	vmov	r2, r3, d6
  5250bc:	eb0f7f91 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5250c0:	eaffffa5 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  5250c4:	e1a00007 	mov	r0, r7
  5250c8:	e5973000 	ldr	r3, [r7]
  5250cc:	e1a0e00f 	mov	lr, pc
  5250d0:	e593f184 	ldr	pc, [r3, #388]
  5250d4:	e3500000 	cmp	r0, #0	; 0x0
  5250d8:	0a0003e0 	beq	526060 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1500>
  5250dc:	eef77a00 	fconsts	s15, #112
  5250e0:	e59f53cc 	ldr	r5, [pc, #972]	; 5254b4 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x954>
  5250e4:	ed9f7ad8 	flds	s14, [pc, #864]
  5250e8:	e7943005 	ldr	r3, [r4, r5]
  5250ec:	edd36a00 	flds	s13, [r3]
  5250f0:	ee767aa7 	fadds	s15, s13, s15
  5250f4:	eef47ac7 	fcmpes	s15, s14
  5250f8:	edc37a00 	fsts	s15, [r3]
  5250fc:	eef1fa10 	fmstat
  525100:	cd837a00 	fstsgt	s14, [r3]
  525104:	ebff7126 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  525108:	e7944005 	ldr	r4, [r4, r5]
  52510c:	e3a02000 	mov	r2, #0	; 0x0
  525110:	e5941000 	ldr	r1, [r4]
  525114:	ebff7387 	bl	501f38 <_ZN13CameraManager4zoomEff>
  525118:	edd47a00 	flds	s15, [r4]
  52511c:	eeb76ae7 	fcvtds	d6, s15
  525120:	e59f0358 	ldr	r0, [pc, #856]	; 525480 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x920>
  525124:	e08f0000 	add	r0, pc, r0
  525128:	ec532b16 	vmov	r2, r3, d6
  52512c:	eb0f7f75 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  525130:	eaffff89 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  525134:	e1d530b0 	ldrh	r3, [r5]
  525138:	e35300cd 	cmp	r3, #205	; 0xcd
  52513c:	1affff86 	bne	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  525140:	e1a00007 	mov	r0, r7
  525144:	e3011388 	movw	r1, #5000	; 0x1388
  525148:	e3002bb8 	movw	r2, #3000	; 0xbb8
  52514c:	ebfe3fcd 	bl	4b5088 <_ZN6Player7addCashEii>
  525150:	eaffff81 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  525154:	e1a00007 	mov	r0, r7
  525158:	e5973000 	ldr	r3, [r7]
  52515c:	e1a0e00f 	mov	lr, pc
  525160:	e593f184 	ldr	pc, [r3, #388]
  525164:	e3500000 	cmp	r0, #0	; 0x0
  525168:	1a000360 	bne	525ef0 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1390>
  52516c:	e1d530b0 	ldrh	r3, [r5]
  525170:	e35300cc 	cmp	r3, #204	; 0xcc
  525174:	0a00046b 	beq	526328 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x17c8>
  525178:	e35300cd 	cmp	r3, #205	; 0xcd
  52517c:	0a0004aa 	beq	52642c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x18cc>
  525180:	e7947006 	ldr	r7, [r4, r6]
  525184:	e5970000 	ldr	r0, [r7]
  525188:	eb01518f 	bl	5797cc <_ZNK9Character9canAttackEv>
  52518c:	e3500000 	cmp	r0, #0	; 0x0
  525190:	1a0003dc 	bne	526108 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x15a8>
  525194:	e1d530b0 	ldrh	r3, [r5]
  525198:	e35300cd 	cmp	r3, #205	; 0xcd
  52519c:	1affff6e 	bne	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  5251a0:	e59f32dc 	ldr	r3, [pc, #732]	; 525484 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x924>
  5251a4:	e7943003 	ldr	r3, [r4, r3]
  5251a8:	e5d33000 	ldrb	r3, [r3]
  5251ac:	e3530000 	cmp	r3, #0	; 0x0
  5251b0:	1affff69 	bne	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  5251b4:	e59f32cc 	ldr	r3, [pc, #716]	; 525488 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x928>
  5251b8:	e7943003 	ldr	r3, [r4, r3]
  5251bc:	e5d33000 	ldrb	r3, [r3]
  5251c0:	e3530000 	cmp	r3, #0	; 0x0
  5251c4:	1affff64 	bne	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  5251c8:	ebfa50fb 	bl	3b95bc <_ZN9GS3DStuff8isInGameEv>
  5251cc:	e3500000 	cmp	r0, #0	; 0x0
  5251d0:	0affff61 	beq	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  5251d4:	e59f32e0 	ldr	r3, [pc, #736]	; 5254bc <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x95c>
  5251d8:	e7943003 	ldr	r3, [r4, r3]
  5251dc:	e5d33000 	ldrb	r3, [r3]
  5251e0:	e3530000 	cmp	r3, #0	; 0x0
  5251e4:	1affff5c 	bne	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  5251e8:	e7943006 	ldr	r3, [r4, r6]
  5251ec:	e3a01001 	mov	r1, #1	; 0x1
  5251f0:	e1a02001 	mov	r2, r1
  5251f4:	e5930000 	ldr	r0, [r3]
  5251f8:	ebfe3c92 	bl	4b4448 <_ZN6Player12switchWeaponEib>
  5251fc:	eaffff56 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  525200:	e1d530b0 	ldrh	r3, [r5]
  525204:	e35300cc 	cmp	r3, #204	; 0xcc
  525208:	0a00035c 	beq	525f80 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1420>
  52520c:	e35300cd 	cmp	r3, #205	; 0xcd
  525210:	1affff51 	bne	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  525214:	e5d7377e 	ldrb	r3, [r7, #1918]
  525218:	e3530000 	cmp	r3, #0	; 0x0
  52521c:	1a000562 	bne	5267ac <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1c4c>
  525220:	e5973884 	ldr	r3, [r7, #2180]
  525224:	e3530000 	cmp	r3, #0	; 0x0
  525228:	0a000007 	beq	52524c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x6ec>
  52522c:	e30038b8 	movw	r3, #2232	; 0x8b8
  525230:	e3a00c01 	mov	r0, #256	; 0x100
  525234:	e3a01000 	mov	r1, #0	; 0x0
  525238:	e18780d3 	ldrd	r8, [r7, r3]
  52523c:	e0082000 	and	r2, r8, r0
  525240:	e0093001 	and	r3, r9, r1
  525244:	e3520c01 	cmp	r2, #256	; 0x100
  525248:	0a00058e 	beq	526888 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1d28>
  52524c:	e1a00007 	mov	r0, r7
  525250:	eb016c08 	bl	580278 <_ZN9Character13stopSprintingEv>
  525254:	e1d530b0 	ldrh	r3, [r5]
  525258:	e35300cc 	cmp	r3, #204	; 0xcc
  52525c:	1a000457 	bne	5263c0 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1860>
  525260:	e59f3220 	ldr	r3, [pc, #544]	; 525488 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x928>
  525264:	e7943003 	ldr	r3, [r4, r3]
  525268:	e5d33000 	ldrb	r3, [r3]
  52526c:	e3530000 	cmp	r3, #0	; 0x0
  525270:	059f3214 	ldreq	r3, [pc, #532]	; 52548c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x92c>
  525274:	03a02001 	moveq	r2, #1	; 0x1
  525278:	07943003 	ldreq	r3, [r4, r3]
  52527c:	05c32000 	strbeq	r2, [r3]
  525280:	eaffff35 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  525284:	e1d530b0 	ldrh	r3, [r5]
  525288:	e35300cd 	cmp	r3, #205	; 0xcd
  52528c:	1affff32 	bne	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  525290:	e1a00007 	mov	r0, r7
  525294:	eb0140b4 	bl	57556c <_ZN9Character20triggerHandParticlesEv>
  525298:	eaffff2f 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  52529c:	e1d530b0 	ldrh	r3, [r5]
  5252a0:	e35300cd 	cmp	r3, #205	; 0xcd
  5252a4:	1affff2c 	bne	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  5252a8:	e3a00036 	mov	r0, #54	; 0x36
  5252ac:	ebfe6d94 	bl	4c0904 <_ZN10SpawnPoint5spawnEi>
  5252b0:	eaffff29 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  5252b4:	e1a00007 	mov	r0, r7
  5252b8:	e5973000 	ldr	r3, [r7]
  5252bc:	e1a0e00f 	mov	lr, pc
  5252c0:	e593f184 	ldr	pc, [r3, #388]
  5252c4:	e3500000 	cmp	r0, #0	; 0x0
  5252c8:	1a00031e 	bne	525f48 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x13e8>
  5252cc:	e1d530b0 	ldrh	r3, [r5]
  5252d0:	e35300cc 	cmp	r3, #204	; 0xcc
  5252d4:	0a000405 	beq	5262f0 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1790>
  5252d8:	e35300cd 	cmp	r3, #205	; 0xcd
  5252dc:	0a00044e 	beq	52641c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x18bc>
  5252e0:	e7947006 	ldr	r7, [r4, r6]
  5252e4:	e5970000 	ldr	r0, [r7]
  5252e8:	eb015137 	bl	5797cc <_ZNK9Character9canAttackEv>
  5252ec:	e3500000 	cmp	r0, #0	; 0x0
  5252f0:	1a0003c1 	bne	5261fc <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x169c>
  5252f4:	e1d530b0 	ldrh	r3, [r5]
  5252f8:	e35300cd 	cmp	r3, #205	; 0xcd
  5252fc:	0a000417 	beq	526360 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1800>
  525300:	e7947006 	ldr	r7, [r4, r6]
  525304:	e5973000 	ldr	r3, [r7]
  525308:	e1a00003 	mov	r0, r3
  52530c:	e5933000 	ldr	r3, [r3]
  525310:	e1a0e00f 	mov	lr, pc
  525314:	e593f140 	ldr	pc, [r3, #320]
  525318:	e3500000 	cmp	r0, #0	; 0x0
  52531c:	0affff0e 	beq	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  525320:	e5976000 	ldr	r6, [r7]
  525324:	e1a00006 	mov	r0, r6
  525328:	ebfe4029 	bl	4b53d4 <_ZN6Player6decodeEv>
  52532c:	e5963b3c 	ldr	r3, [r6, #2876]
  525330:	e3530000 	cmp	r3, #0	; 0x0
  525334:	daffff08 	ble	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  525338:	e5973000 	ldr	r3, [r7]
  52533c:	e1a00003 	mov	r0, r3
  525340:	e5933000 	ldr	r3, [r3]
  525344:	e1a0e00f 	mov	lr, pc
  525348:	e593f140 	ldr	pc, [r3, #320]
  52534c:	e5903518 	ldr	r3, [r0, #1304]
  525350:	e3130010 	tst	r3, #16	; 0x10
  525354:	0affff00 	beq	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  525358:	e59f612c 	ldr	r6, [pc, #300]	; 52548c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x92c>
  52535c:	e7943006 	ldr	r3, [r4, r6]
  525360:	e5d33000 	ldrb	r3, [r3]
  525364:	e3530000 	cmp	r3, #0	; 0x0
  525368:	0afffefb 	beq	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  52536c:	e5973000 	ldr	r3, [r7]
  525370:	e1a00003 	mov	r0, r3
  525374:	e5933000 	ldr	r3, [r3]
  525378:	e1a0e00f 	mov	lr, pc
  52537c:	e593f140 	ldr	pc, [r3, #320]
  525380:	e59f3108 	ldr	r3, [pc, #264]	; 525490 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x930>
  525384:	e7948003 	ldr	r8, [r4, r3]
  525388:	e5983010 	ldr	r3, [r8, #16]
  52538c:	e5902050 	ldr	r2, [r0, #80]
  525390:	e1a01302 	lsl	r1, r2, #6
  525394:	e0412182 	sub	r2, r1, r2, lsl #3
  525398:	e0833002 	add	r3, r3, r2
  52539c:	e5933010 	ldr	r3, [r3, #16]
  5253a0:	e3530004 	cmp	r3, #4	; 0x4
  5253a4:	1a000424 	bne	52643c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x18dc>
  5253a8:	e59f90f4 	ldr	r9, [pc, #244]	; 5254a4 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x944>
  5253ac:	ebf9adbe 	bl	390aac <_ZN12EventManager11getInstanceEv>
  5253b0:	e28d1090 	add	r1, sp, #144	; 0x90
  5253b4:	e3a07000 	mov	r7, #0	; 0x0
  5253b8:	e3a0b00d 	mov	fp, #13	; 0xd
  5253bc:	e3a0a017 	mov	sl, #23	; 0x17
  5253c0:	e7949009 	ldr	r9, [r4, r9]
  5253c4:	e3e08000 	mvn	r8, #0	; 0x0
  5253c8:	e58d7098 	str	r7, [sp, #152]
  5253cc:	e2899008 	add	r9, r9, #8	; 0x8
  5253d0:	e58db094 	str	fp, [sp, #148]
  5253d4:	e58da09c 	str	sl, [sp, #156]
  5253d8:	e58d9090 	str	r9, [sp, #144]
  5253dc:	e58d80a0 	str	r8, [sp, #160]
  5253e0:	e58d70a4 	str	r7, [sp, #164]
  5253e4:	eb028eb3 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  5253e8:	e59f30b8 	ldr	r3, [pc, #184]	; 5254a8 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x948>
  5253ec:	e7943003 	ldr	r3, [r4, r3]
  5253f0:	e2833008 	add	r3, r3, #8	; 0x8
  5253f4:	e58d3090 	str	r3, [sp, #144]
  5253f8:	ebf9adab 	bl	390aac <_ZN12EventManager11getInstanceEv>
  5253fc:	e28d1078 	add	r1, sp, #120	; 0x78
  525400:	e3a03002 	mov	r3, #2	; 0x2
  525404:	e58db07c 	str	fp, [sp, #124]
  525408:	e58d3080 	str	r3, [sp, #128]
  52540c:	e58d9078 	str	r9, [sp, #120]
  525410:	e58da084 	str	sl, [sp, #132]
  525414:	e58d8088 	str	r8, [sp, #136]
  525418:	e58d708c 	str	r7, [sp, #140]
  52541c:	eb028ea5 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  525420:	e1d530b0 	ldrh	r3, [r5]
  525424:	e35300cd 	cmp	r3, #205	; 0xcd
  525428:	07943006 	ldreq	r3, [r4, r6]
  52542c:	05c37000 	strbeq	r7, [r3]
  525430:	eafffec9 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  525434:	e1d530b0 	ldrh	r3, [r5]
  525438:	e35300cd 	cmp	r3, #205	; 0xcd
  52543c:	1afffec6 	bne	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  525440:	e1a00007 	mov	r0, r7
  525444:	eb013fe7 	bl	5753e8 <_ZN9Character22triggerShieldParticlesEv>
  525448:	eafffec3 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  52544c:	42480000 	.word	0x42480000
  525450:	00960930 	.word	0x00960930
  525454:	00003748 	.word	0x00003748
  525458:	00003f04 	.word	0x00003f04
  52545c:	00002f84 	.word	0x00002f84
  525460:	00820d4c 	.word	0x00820d4c
  525464:	00820cf4 	.word	0x00820cf4
  525468:	00820cc4 	.word	0x00820cc4
  52546c:	00820cac 	.word	0x00820cac
  525470:	00809034 	.word	0x00809034
  525474:	00820bf0 	.word	0x00820bf0
  525478:	00820a08 	.word	0x00820a08
  52547c:	008209b4 	.word	0x008209b4
  525480:	00820944 	.word	0x00820944
  525484:	00002400 	.word	0x00002400
  525488:	000009a4 	.word	0x000009a4
  52548c:	00002164 	.word	0x00002164
  525490:	00003600 	.word	0x00003600
  525494:	00b0a9d0 	.word	0x00b0a9d0
  525498:	00002bb4 	.word	0x00002bb4
  52549c:	00002b84 	.word	0x00002b84
  5254a0:	0082040c 	.word	0x0082040c
  5254a4:	00001fc8 	.word	0x00001fc8
  5254a8:	00000b74 	.word	0x00000b74
  5254ac:	00820204 	.word	0x00820204
  5254b0:	00820208 	.word	0x00820208
  5254b4:	000008dc 	.word	0x000008dc
  5254b8:	00820110 	.word	0x00820110
  5254bc:	00003ec8 	.word	0x00003ec8
  5254c0:	00003d84 	.word	0x00003d84
  5254c4:	00001234 	.word	0x00001234
  5254c8:	423995c6 	.word	0x423995c6
  5254cc:	3fb2b8c2 	.word	0x3fb2b8c2
  5254d0:	e1d530b0 	ldrh	r3, [r5]
  5254d4:	e35300cd 	cmp	r3, #205	; 0xcd
  5254d8:	1afffe9f 	bne	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  5254dc:	ebff7030 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  5254e0:	e794c006 	ldr	ip, [r4, r6]
  5254e4:	e3a02000 	mov	r2, #0	; 0x0
  5254e8:	e3a03000 	mov	r3, #0	; 0x0
  5254ec:	e1a01002 	mov	r1, r2
  5254f0:	e58d2000 	str	r2, [sp]
  5254f4:	e59c2000 	ldr	r2, [ip]
  5254f8:	ebff7370 	bl	5022c0 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  5254fc:	eafffe96 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  525500:	e1d530b0 	ldrh	r3, [r5]
  525504:	e35300cd 	cmp	r3, #205	; 0xcd
  525508:	1afffe93 	bne	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  52550c:	ebff7024 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  525510:	e7942006 	ldr	r2, [r4, r6]
  525514:	e3a0c000 	mov	ip, #0	; 0x0
  525518:	e3a01005 	mov	r1, #5	; 0x5
  52551c:	e58dc000 	str	ip, [sp]
  525520:	e3a03000 	mov	r3, #0	; 0x0
  525524:	e5922000 	ldr	r2, [r2]
  525528:	ebff7364 	bl	5022c0 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  52552c:	eafffe8a 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  525530:	e1d530b0 	ldrh	r3, [r5]
  525534:	e35300cd 	cmp	r3, #205	; 0xcd
  525538:	1afffe87 	bne	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  52553c:	e5973000 	ldr	r3, [r7]
  525540:	e1a00007 	mov	r0, r7
  525544:	e1a0e00f 	mov	lr, pc
  525548:	e593f090 	ldr	pc, [r3, #144]
  52554c:	e1a01000 	mov	r1, r0
  525550:	e1a00007 	mov	r0, r7
  525554:	eb01baa3 	bl	593fe8 <_ZN9Character9setHealthEi>
  525558:	eafffe7f 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  52555c:	e1d530b0 	ldrh	r3, [r5]
  525560:	e35300cd 	cmp	r3, #205	; 0xcd
  525564:	1afffe7c 	bne	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  525568:	ebf99562 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  52556c:	ebfbf634 	bl	422e44 <_ZNK11CHudManager9isVisibleEv>
  525570:	e3500000 	cmp	r0, #0	; 0x0
  525574:	0a0003c0 	beq	52647c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x191c>
  525578:	e51f30ec 	ldr	r3, [pc, #-236]	; 525494 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x934>
  52557c:	e3a02001 	mov	r2, #1	; 0x1
  525580:	e08f3003 	add	r3, pc, r3
  525584:	e5c32000 	strb	r2, [r3]
  525588:	ebf9955a 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  52558c:	ebfbf611 	bl	422dd8 <_ZN11CHudManager4hideEv>
  525590:	eafffe71 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  525594:	e1a00007 	mov	r0, r7
  525598:	e5973000 	ldr	r3, [r7]
  52559c:	e1a0e00f 	mov	lr, pc
  5255a0:	e593f184 	ldr	pc, [r3, #388]
  5255a4:	e3500000 	cmp	r0, #0	; 0x0
  5255a8:	1a000236 	bne	525e88 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1328>
  5255ac:	ebff6ffc 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  5255b0:	e3a01005 	mov	r1, #5	; 0x5
  5255b4:	ebff72fd 	bl	5021b0 <_ZNK13CameraManager14isActiveCameraEi>
  5255b8:	e3500000 	cmp	r0, #0	; 0x0
  5255bc:	1a00029a 	bne	52602c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x14cc>
  5255c0:	e7947006 	ldr	r7, [r4, r6]
  5255c4:	e5973000 	ldr	r3, [r7]
  5255c8:	e1a00003 	mov	r0, r3
  5255cc:	e5933000 	ldr	r3, [r3]
  5255d0:	e1a0e00f 	mov	lr, pc
  5255d4:	e593f140 	ldr	pc, [r3, #320]
  5255d8:	e3500000 	cmp	r0, #0	; 0x0
  5255dc:	1afffe5e 	bne	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  5255e0:	ebff6fef 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  5255e4:	e5d03035 	ldrb	r3, [r0, #53]
  5255e8:	e3530000 	cmp	r3, #0	; 0x0
  5255ec:	1afffe5a 	bne	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  5255f0:	e1d520b0 	ldrh	r2, [r5]
  5255f4:	e35200cd 	cmp	r2, #205	; 0xcd
  5255f8:	0a00044c 	beq	526730 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1bd0>
  5255fc:	e51f3144 	ldr	r3, [pc, #-324]	; 5254c0 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x960>
  525600:	e7943003 	ldr	r3, [r4, r3]
  525604:	e5d33000 	ldrb	r3, [r3]
  525608:	e3530000 	cmp	r3, #0	; 0x0
  52560c:	13065a3a 	movwne	r5, #27194	; 0x6a3a
  525610:	134c522e 	movtne	r5, #49710	; 0xc22e
  525614:	1a000007 	bne	525638 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0xad8>
  525618:	e51f315c 	ldr	r3, [pc, #-348]	; 5254c4 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x964>
  52561c:	ed5f7a57 	flds	s15, [pc, #-348]
  525620:	ed1f7a57 	flds	s14, [pc, #-348]
  525624:	e7943003 	ldr	r3, [r4, r3]
  525628:	e5d33000 	ldrb	r3, [r3]
  52562c:	e3530000 	cmp	r3, #0	; 0x0
  525630:	1e175a90 	fmrsne	r5, s15
  525634:	0e175a10 	fmrseq	r5, s14
  525638:	ebf9952e 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  52563c:	e3a01000 	mov	r1, #0	; 0x0
  525640:	ebfbf542 	bl	422b50 <_ZN11CHudManager12blink_XPERIAEi>
  525644:	e7943006 	ldr	r3, [r4, r6]
  525648:	e51f21b8 	ldr	r2, [pc, #-440]	; 525498 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x938>
  52564c:	e1a01005 	mov	r1, r5
  525650:	e5933000 	ldr	r3, [r3]
  525654:	e7942002 	ldr	r2, [r4, r2]
  525658:	e1a00003 	mov	r0, r3
  52565c:	e5933000 	ldr	r3, [r3]
  525660:	e5922000 	ldr	r2, [r2]
  525664:	e1a0e00f 	mov	lr, pc
  525668:	e593f18c 	ldr	pc, [r3, #396]
  52566c:	e51f31d8 	ldr	r3, [pc, #-472]	; 52549c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x93c>
  525670:	e3a02001 	mov	r2, #1	; 0x1
  525674:	e7943003 	ldr	r3, [r4, r3]
  525678:	e5c32000 	strb	r2, [r3]
  52567c:	eafffe36 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  525680:	e1d530b0 	ldrh	r3, [r5]
  525684:	e35300cd 	cmp	r3, #205	; 0xcd
  525688:	1afffe33 	bne	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  52568c:	ebf9ad63 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  525690:	e51f11f8 	ldr	r1, [pc, #-504]	; 5254a0 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x940>
  525694:	e3a02000 	mov	r2, #0	; 0x0
  525698:	e08f1001 	add	r1, pc, r1
  52569c:	eb00c424 	bl	556734 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE>
  5256a0:	e1a04000 	mov	r4, r0
  5256a4:	ebfd77f8 	bl	48368c <_ZN6Script3runEv>
  5256a8:	e1a00004 	mov	r0, r4
  5256ac:	e3a01000 	mov	r1, #0	; 0x0
  5256b0:	ebfd76df 	bl	483234 <_ZN6Script6updateEi>
  5256b4:	eafffe28 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  5256b8:	ebf9950e 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  5256bc:	ebfbf59f 	bl	422d40 <_ZN11CHudManager19AttackButtonVisibleEv>
  5256c0:	e3500000 	cmp	r0, #0	; 0x0
  5256c4:	0afffe24 	beq	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  5256c8:	e7946006 	ldr	r6, [r4, r6]
  5256cc:	e5963000 	ldr	r3, [r6]
  5256d0:	e1a00003 	mov	r0, r3
  5256d4:	e5933000 	ldr	r3, [r3]
  5256d8:	e1a0e00f 	mov	lr, pc
  5256dc:	e593f164 	ldr	pc, [r3, #356]
  5256e0:	ebfc91fe 	bl	449ee0 <_ZNK6Weapon7isMeleeEv>
  5256e4:	e3500000 	cmp	r0, #0	; 0x0
  5256e8:	01d530b0 	ldrheq	r3, [r5]
  5256ec:	0a000002 	beq	5256fc <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0xb9c>
  5256f0:	e1d530b0 	ldrh	r3, [r5]
  5256f4:	e35300cd 	cmp	r3, #205	; 0xcd
  5256f8:	0a00043d 	beq	5267f4 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1c94>
  5256fc:	e35300cc 	cmp	r3, #204	; 0xcc
  525700:	0a000450 	beq	526848 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1ce8>
  525704:	e35300cd 	cmp	r3, #205	; 0xcd
  525708:	1afffe13 	bne	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  52570c:	ebf9ace6 	bl	390aac <_ZN12EventManager11getInstanceEv>
  525710:	e51f3274 	ldr	r3, [pc, #-628]	; 5254a4 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x944>
  525714:	e28d1018 	add	r1, sp, #24	; 0x18
  525718:	e3a02000 	mov	r2, #0	; 0x0
  52571c:	e3a0c00d 	mov	ip, #13	; 0xd
  525720:	e58d202c 	str	r2, [sp, #44]
  525724:	e7943003 	ldr	r3, [r4, r3]
  525728:	e58dc01c 	str	ip, [sp, #28]
  52572c:	e3a0c002 	mov	ip, #2	; 0x2
  525730:	e2833008 	add	r3, r3, #8	; 0x8
  525734:	e58dc020 	str	ip, [sp, #32]
  525738:	e58d3018 	str	r3, [sp, #24]
  52573c:	e3e0c000 	mvn	ip, #0	; 0x0
  525740:	e58d2024 	str	r2, [sp, #36]
  525744:	e58dc028 	str	ip, [sp, #40]
  525748:	eb028dda 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  52574c:	eafffe02 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  525750:	e1d530b0 	ldrh	r3, [r5]
  525754:	e35300cd 	cmp	r3, #205	; 0xcd
  525758:	1afffdff 	bne	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  52575c:	ebf994e5 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  525760:	ebfbf3e7 	bl	422704 <_ZNK11CHudManager10isNearShopEv>
  525764:	e3500000 	cmp	r0, #0	; 0x0
  525768:	0a000349 	beq	526494 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1934>
  52576c:	e51f82d0 	ldr	r8, [pc, #-720]	; 5254a4 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x944>
  525770:	ebf9accd 	bl	390aac <_ZN12EventManager11getInstanceEv>
  525774:	e28d1d06 	add	r1, sp, #384	; 0x180
  525778:	e3a06000 	mov	r6, #0	; 0x0
  52577c:	e3a05004 	mov	r5, #4	; 0x4
  525780:	e3a0a00d 	mov	sl, #13	; 0xd
  525784:	e7948008 	ldr	r8, [r4, r8]
  525788:	e3e07000 	mvn	r7, #0	; 0x0
  52578c:	e58d6188 	str	r6, [sp, #392]
  525790:	e2888008 	add	r8, r8, #8	; 0x8
  525794:	e58d518c 	str	r5, [sp, #396]
  525798:	e58da184 	str	sl, [sp, #388]
  52579c:	e58d8180 	str	r8, [sp, #384]
  5257a0:	e58d7190 	str	r7, [sp, #400]
  5257a4:	e58d6194 	str	r6, [sp, #404]
  5257a8:	eb028dc2 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  5257ac:	e51f330c 	ldr	r3, [pc, #-780]	; 5254a8 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x948>
  5257b0:	e7943003 	ldr	r3, [r4, r3]
  5257b4:	e2834008 	add	r4, r3, #8	; 0x8
  5257b8:	e58d4180 	str	r4, [sp, #384]
  5257bc:	ebf9acba 	bl	390aac <_ZN12EventManager11getInstanceEv>
  5257c0:	e28d1f5a 	add	r1, sp, #360	; 0x168
  5257c4:	e3a03002 	mov	r3, #2	; 0x2
  5257c8:	e58da16c 	str	sl, [sp, #364]
  5257cc:	e58d3170 	str	r3, [sp, #368]
  5257d0:	e58d8168 	str	r8, [sp, #360]
  5257d4:	e58d7178 	str	r7, [sp, #376]
  5257d8:	e58d617c 	str	r6, [sp, #380]
  5257dc:	e58d5174 	str	r5, [sp, #372]
  5257e0:	eb028db4 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  5257e4:	e58d4168 	str	r4, [sp, #360]
  5257e8:	ebf994c2 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  5257ec:	e1a01005 	mov	r1, r5
  5257f0:	ebfbf4d6 	bl	422b50 <_ZN11CHudManager12blink_XPERIAEi>
  5257f4:	eafffdd8 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  5257f8:	e1d530b0 	ldrh	r3, [r5]
  5257fc:	e35300cd 	cmp	r3, #205	; 0xcd
  525800:	05973908 	ldreq	r3, [r7, #2312]
  525804:	02833f7d 	addeq	r3, r3, #500	; 0x1f4
  525808:	05873908 	streq	r3, [r7, #2312]
  52580c:	eafffdd2 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  525810:	e1d530b0 	ldrh	r3, [r5]
  525814:	e35300cc 	cmp	r3, #204	; 0xcc
  525818:	0a000347 	beq	52653c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x19dc>
  52581c:	e35300cd 	cmp	r3, #205	; 0xcd
  525820:	1afffdcd 	bne	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  525824:	ebf994b3 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  525828:	e3a02000 	mov	r2, #0	; 0x0
  52582c:	e59030bc 	ldr	r3, [r0, #188]
  525830:	e5c3206a 	strb	r2, [r3, #106]
  525834:	eafffdc8 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  525838:	e1d530b0 	ldrh	r3, [r5]
  52583c:	e35300cd 	cmp	r3, #205	; 0xcd
  525840:	1afffdc5 	bne	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  525844:	e1a00007 	mov	r0, r7
  525848:	eb01569b 	bl	57b2bc <_ZNK9Character16isLockedToTargetEv>
  52584c:	e3500000 	cmp	r0, #0	; 0x0
  525850:	1afffdc1 	bne	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  525854:	e7943006 	ldr	r3, [r4, r6]
  525858:	e5930000 	ldr	r0, [r3]
  52585c:	eb016ac4 	bl	580374 <_ZN9Character14startSprintingEv>
  525860:	eafffdbd 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  525864:	e1d530b0 	ldrh	r3, [r5]
  525868:	e35300cd 	cmp	r3, #205	; 0xcd
  52586c:	1afffdba 	bne	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  525870:	e5d736cc 	ldrb	r3, [r7, #1740]
  525874:	e2233001 	eor	r3, r3, #1	; 0x1
  525878:	e5c736cc 	strb	r3, [r7, #1740]
  52587c:	e3530000 	cmp	r3, #0	; 0x0
  525880:	1a0002e2 	bne	526410 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x18b0>
  525884:	e51f13e0 	ldr	r1, [pc, #-992]	; 5254ac <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x94c>
  525888:	e08f1001 	add	r1, pc, r1
  52588c:	e51f03e4 	ldr	r0, [pc, #-996]	; 5254b0 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x950>
  525890:	e08f0000 	add	r0, pc, r0
  525894:	eb0f7d9b 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  525898:	eafffdaf 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  52589c:	e1a00007 	mov	r0, r7
  5258a0:	e5973000 	ldr	r3, [r7]
  5258a4:	e1a0e00f 	mov	lr, pc
  5258a8:	e593f184 	ldr	pc, [r3, #388]
  5258ac:	e3500000 	cmp	r0, #0	; 0x0
  5258b0:	1afffda9 	bne	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  5258b4:	e1d530b0 	ldrh	r3, [r5]
  5258b8:	e35300cd 	cmp	r3, #205	; 0xcd
  5258bc:	1afffda6 	bne	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  5258c0:	ebfa4f3d 	bl	3b95bc <_ZN9GS3DStuff8isInGameEv>
  5258c4:	e3500000 	cmp	r0, #0	; 0x0
  5258c8:	0afffda3 	beq	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  5258cc:	e51f3418 	ldr	r3, [pc, #-1048]	; 5254bc <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x95c>
  5258d0:	e7943003 	ldr	r3, [r4, r3]
  5258d4:	e5d33000 	ldrb	r3, [r3]
  5258d8:	e3530000 	cmp	r3, #0	; 0x0
  5258dc:	1afffd9e 	bne	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  5258e0:	e7943006 	ldr	r3, [r4, r6]
  5258e4:	e3a01001 	mov	r1, #1	; 0x1
  5258e8:	e1a02001 	mov	r2, r1
  5258ec:	e5930000 	ldr	r0, [r3]
  5258f0:	ebfe3ad4 	bl	4b4448 <_ZN6Player12switchWeaponEib>
  5258f4:	eafffd98 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  5258f8:	e1a00007 	mov	r0, r7
  5258fc:	e5973000 	ldr	r3, [r7]
  525900:	e1a0e00f 	mov	lr, pc
  525904:	e593f184 	ldr	pc, [r3, #388]
  525908:	e3500000 	cmp	r0, #0	; 0x0
  52590c:	0a0001e8 	beq	5260b4 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1554>
  525910:	eef77a00 	fconsts	s15, #112
  525914:	e51f5468 	ldr	r5, [pc, #-1128]	; 5254b4 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x954>
  525918:	e7943005 	ldr	r3, [r4, r5]
  52591c:	ed937a00 	flds	s14, [r3]
  525920:	ee777a67 	fsubs	s15, s14, s15
  525924:	eeb17a08 	fconsts	s14, #24
  525928:	edc37a00 	fsts	s15, [r3]
  52592c:	eef47ac7 	fcmpes	s15, s14
  525930:	eef1fa10 	fmstat
  525934:	4d837a00 	fstsmi	s14, [r3]
  525938:	ebff6f19 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  52593c:	e7944005 	ldr	r4, [r4, r5]
  525940:	e3a02000 	mov	r2, #0	; 0x0
  525944:	e5941000 	ldr	r1, [r4]
  525948:	ebff717a 	bl	501f38 <_ZN13CameraManager4zoomEff>
  52594c:	edd47a00 	flds	s15, [r4]
  525950:	eeb76ae7 	fcvtds	d6, s15
  525954:	e51f04a4 	ldr	r0, [pc, #-1188]	; 5254b8 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x958>
  525958:	e08f0000 	add	r0, pc, r0
  52595c:	ec532b16 	vmov	r2, r3, d6
  525960:	eb0f7d68 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  525964:	eafffd7c 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  525968:	ebfa4f13 	bl	3b95bc <_ZN9GS3DStuff8isInGameEv>
  52596c:	e3500000 	cmp	r0, #0	; 0x0
  525970:	0afffd79 	beq	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  525974:	e51f34c0 	ldr	r3, [pc, #-1216]	; 5254bc <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x95c>
  525978:	e7943003 	ldr	r3, [r4, r3]
  52597c:	e5d33000 	ldrb	r3, [r3]
  525980:	e3530000 	cmp	r3, #0	; 0x0
  525984:	1afffd74 	bne	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  525988:	e7947006 	ldr	r7, [r4, r6]
  52598c:	e5973000 	ldr	r3, [r7]
  525990:	e1a00003 	mov	r0, r3
  525994:	e5933000 	ldr	r3, [r3]
  525998:	e1a0e00f 	mov	lr, pc
  52599c:	e593f184 	ldr	pc, [r3, #388]
  5259a0:	e3500000 	cmp	r0, #0	; 0x0
  5259a4:	1a000294 	bne	5263fc <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x189c>
  5259a8:	ebff6efd 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  5259ac:	e3a01005 	mov	r1, #5	; 0x5
  5259b0:	ebff71fe 	bl	5021b0 <_ZNK13CameraManager14isActiveCameraEi>
  5259b4:	e3500000 	cmp	r0, #0	; 0x0
  5259b8:	1a0002ef 	bne	52657c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1a1c>
  5259bc:	e5973000 	ldr	r3, [r7]
  5259c0:	e1a00003 	mov	r0, r3
  5259c4:	e5933000 	ldr	r3, [r3]
  5259c8:	e1a0e00f 	mov	lr, pc
  5259cc:	e593f140 	ldr	pc, [r3, #320]
  5259d0:	e3500000 	cmp	r0, #0	; 0x0
  5259d4:	1afffd60 	bne	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  5259d8:	ebff6ef1 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  5259dc:	e5d03035 	ldrb	r3, [r0, #53]
  5259e0:	e3530000 	cmp	r3, #0	; 0x0
  5259e4:	1afffd5c 	bne	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  5259e8:	e1d520b0 	ldrh	r2, [r5]
  5259ec:	e35200cd 	cmp	r2, #205	; 0xcd
  5259f0:	0a0003bd 	beq	5268ec <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1d8c>
  5259f4:	e51f353c 	ldr	r3, [pc, #-1340]	; 5254c0 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x960>
  5259f8:	e7943003 	ldr	r3, [r4, r3]
  5259fc:	e5d33000 	ldrb	r3, [r3]
  525a00:	e3530000 	cmp	r3, #0	; 0x0
  525a04:	1a0003b6 	bne	5268e4 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1d84>
  525a08:	e51f354c 	ldr	r3, [pc, #-1356]	; 5254c4 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x964>
  525a0c:	eddf7aeb 	flds	s15, [pc, #940]
  525a10:	ed9f8aeb 	flds	s16, [pc, #940]
  525a14:	e7943003 	ldr	r3, [r4, r3]
  525a18:	e5d33000 	ldrb	r3, [r3]
  525a1c:	e3530000 	cmp	r3, #0	; 0x0
  525a20:	1eb08a67 	fcpysne	s16, s15
  525a24:	ebf99433 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  525a28:	e3a01000 	mov	r1, #0	; 0x0
  525a2c:	ebfbf447 	bl	422b50 <_ZN11CHudManager12blink_XPERIAEi>
  525a30:	e7943006 	ldr	r3, [r4, r6]
  525a34:	e59f239c 	ldr	r2, [pc, #924]	; 525dd8 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1278>
  525a38:	ee181a10 	fmrs	r1, s16
  525a3c:	e5933000 	ldr	r3, [r3]
  525a40:	e7942002 	ldr	r2, [r4, r2]
  525a44:	e1a00003 	mov	r0, r3
  525a48:	e5933000 	ldr	r3, [r3]
  525a4c:	e5922000 	ldr	r2, [r2]
  525a50:	e1a0e00f 	mov	lr, pc
  525a54:	e593f18c 	ldr	pc, [r3, #396]
  525a58:	e59f33d0 	ldr	r3, [pc, #976]	; 525e30 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x12d0>
  525a5c:	e3a02001 	mov	r2, #1	; 0x1
  525a60:	e7943003 	ldr	r3, [r4, r3]
  525a64:	e5c32000 	strb	r2, [r3]
  525a68:	eafffd3b 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  525a6c:	e1a00007 	mov	r0, r7
  525a70:	e5973000 	ldr	r3, [r7]
  525a74:	e1a0e00f 	mov	lr, pc
  525a78:	e593f184 	ldr	pc, [r3, #388]
  525a7c:	e3500000 	cmp	r0, #0	; 0x0
  525a80:	1a000105 	bne	525e9c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x133c>
  525a84:	ebff6ec6 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  525a88:	e3a01005 	mov	r1, #5	; 0x5
  525a8c:	ebff71c7 	bl	5021b0 <_ZNK13CameraManager14isActiveCameraEi>
  525a90:	e3500000 	cmp	r0, #0	; 0x0
  525a94:	1a000157 	bne	525ff8 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1498>
  525a98:	e7947006 	ldr	r7, [r4, r6]
  525a9c:	e5973000 	ldr	r3, [r7]
  525aa0:	e1a00003 	mov	r0, r3
  525aa4:	e5933000 	ldr	r3, [r3]
  525aa8:	e1a0e00f 	mov	lr, pc
  525aac:	e593f140 	ldr	pc, [r3, #320]
  525ab0:	e3500000 	cmp	r0, #0	; 0x0
  525ab4:	1afffd28 	bne	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  525ab8:	ebff6eb9 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  525abc:	e5d03035 	ldrb	r3, [r0, #53]
  525ac0:	e3530000 	cmp	r3, #0	; 0x0
  525ac4:	1afffd24 	bne	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  525ac8:	e1d520b0 	ldrh	r2, [r5]
  525acc:	e35200cd 	cmp	r2, #205	; 0xcd
  525ad0:	0a0002fc 	beq	5266c8 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1b68>
  525ad4:	e59f3354 	ldr	r3, [pc, #852]	; 525e30 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x12d0>
  525ad8:	e7943003 	ldr	r3, [r4, r3]
  525adc:	e5d33000 	ldrb	r3, [r3]
  525ae0:	e3530000 	cmp	r3, #0	; 0x0
  525ae4:	130950fe 	movwne	r5, #37118	; 0x90fe
  525ae8:	13445240 	movtne	r5, #16960	; 0x4240
  525aec:	1a000007 	bne	525b10 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0xfb0>
  525af0:	e59f3330 	ldr	r3, [pc, #816]	; 525e28 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x12c8>
  525af4:	eddf7ab3 	flds	s15, [pc, #716]
  525af8:	ed9f7ab3 	flds	s14, [pc, #716]
  525afc:	e7943003 	ldr	r3, [r4, r3]
  525b00:	e5d33000 	ldrb	r3, [r3]
  525b04:	e3530000 	cmp	r3, #0	; 0x0
  525b08:	1e175a90 	fmrsne	r5, s15
  525b0c:	0e175a10 	fmrseq	r5, s14
  525b10:	ebf993f8 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  525b14:	e3a01000 	mov	r1, #0	; 0x0
  525b18:	ebfbf40c 	bl	422b50 <_ZN11CHudManager12blink_XPERIAEi>
  525b1c:	e7943006 	ldr	r3, [r4, r6]
  525b20:	e59f22b0 	ldr	r2, [pc, #688]	; 525dd8 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1278>
  525b24:	e1a01005 	mov	r1, r5
  525b28:	e5933000 	ldr	r3, [r3]
  525b2c:	e7942002 	ldr	r2, [r4, r2]
  525b30:	e1a00003 	mov	r0, r3
  525b34:	e5933000 	ldr	r3, [r3]
  525b38:	e5922000 	ldr	r2, [r2]
  525b3c:	e1a0e00f 	mov	lr, pc
  525b40:	e593f18c 	ldr	pc, [r3, #396]
  525b44:	e59f32e0 	ldr	r3, [pc, #736]	; 525e2c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x12cc>
  525b48:	e3a02001 	mov	r2, #1	; 0x1
  525b4c:	e7943003 	ldr	r3, [r4, r3]
  525b50:	e5c32000 	strb	r2, [r3]
  525b54:	eafffd00 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  525b58:	e1a00007 	mov	r0, r7
  525b5c:	e5973000 	ldr	r3, [r7]
  525b60:	e1a0e00f 	mov	lr, pc
  525b64:	e593f184 	ldr	pc, [r3, #388]
  525b68:	e3500000 	cmp	r0, #0	; 0x0
  525b6c:	1a0000cf 	bne	525eb0 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1350>
  525b70:	ebff6e8b 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  525b74:	e3a01005 	mov	r1, #5	; 0x5
  525b78:	ebff718c 	bl	5021b0 <_ZNK13CameraManager14isActiveCameraEi>
  525b7c:	e3500000 	cmp	r0, #0	; 0x0
  525b80:	1a00010f 	bne	525fc4 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1464>
  525b84:	e7947006 	ldr	r7, [r4, r6]
  525b88:	e5973000 	ldr	r3, [r7]
  525b8c:	e1a00003 	mov	r0, r3
  525b90:	e5933000 	ldr	r3, [r3]
  525b94:	e1a0e00f 	mov	lr, pc
  525b98:	e593f140 	ldr	pc, [r3, #320]
  525b9c:	e3500000 	cmp	r0, #0	; 0x0
  525ba0:	1afffced 	bne	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  525ba4:	ebff6e7e 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  525ba8:	e5d03035 	ldrb	r3, [r0, #53]
  525bac:	e3530000 	cmp	r3, #0	; 0x0
  525bb0:	1afffce9 	bne	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  525bb4:	e1d520b0 	ldrh	r2, [r5]
  525bb8:	e35200cd 	cmp	r2, #205	; 0xcd
  525bbc:	0a0002a7 	beq	526660 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1b00>
  525bc0:	e59f3268 	ldr	r3, [pc, #616]	; 525e30 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x12d0>
  525bc4:	e7943003 	ldr	r3, [r4, r3]
  525bc8:	e5d33000 	ldrb	r3, [r3]
  525bcc:	e3530000 	cmp	r3, #0	; 0x0
  525bd0:	13001000 	movwne	r1, #0	; 0x0
  525bd4:	134c1234 	movtne	r1, #49716	; 0xc234
  525bd8:	1a000007 	bne	525bfc <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x109c>
  525bdc:	e59f3244 	ldr	r3, [pc, #580]	; 525e28 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x12c8>
  525be0:	eddf7a7a 	flds	s15, [pc, #488]
  525be4:	ed9f7a7a 	flds	s14, [pc, #488]
  525be8:	e7943003 	ldr	r3, [r4, r3]
  525bec:	e5d33000 	ldrb	r3, [r3]
  525bf0:	e3530000 	cmp	r3, #0	; 0x0
  525bf4:	1e171a90 	fmrsne	r1, s15
  525bf8:	0e171a10 	fmrseq	r1, s14
  525bfc:	e7943006 	ldr	r3, [r4, r6]
  525c00:	e59f21d0 	ldr	r2, [pc, #464]	; 525dd8 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1278>
  525c04:	e5933000 	ldr	r3, [r3]
  525c08:	e7942002 	ldr	r2, [r4, r2]
  525c0c:	e1a00003 	mov	r0, r3
  525c10:	e5933000 	ldr	r3, [r3]
  525c14:	e5922000 	ldr	r2, [r2]
  525c18:	e1a0e00f 	mov	lr, pc
  525c1c:	e593f18c 	ldr	pc, [r3, #396]
  525c20:	ebf993b4 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  525c24:	e3a01000 	mov	r1, #0	; 0x0
  525c28:	ebfbf3c8 	bl	422b50 <_ZN11CHudManager12blink_XPERIAEi>
  525c2c:	e59f31f0 	ldr	r3, [pc, #496]	; 525e24 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x12c4>
  525c30:	e3a02001 	mov	r2, #1	; 0x1
  525c34:	e7943003 	ldr	r3, [r4, r3]
  525c38:	e5c32000 	strb	r2, [r3]
  525c3c:	eafffcc6 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  525c40:	e1d530b0 	ldrh	r3, [r5]
  525c44:	e35300cd 	cmp	r3, #205	; 0xcd
  525c48:	1afffcc3 	bne	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  525c4c:	ebff6e54 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  525c50:	ebff7098 	bl	501eb8 <_ZNK13CameraManager9getTargetEv>
  525c54:	e7944006 	ldr	r4, [r4, r6]
  525c58:	e5943000 	ldr	r3, [r4]
  525c5c:	e1500003 	cmp	r0, r3
  525c60:	0a000276 	beq	526640 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1ae0>
  525c64:	ebff6e4e 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  525c68:	e5941000 	ldr	r1, [r4]
  525c6c:	ebff708d 	bl	501ea8 <_ZN13CameraManager9setTargetEP11LevelObject>
  525c70:	eafffcb9 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  525c74:	e1d530b0 	ldrh	r3, [r5]
  525c78:	e35300cd 	cmp	r3, #205	; 0xcd
  525c7c:	1afffcb6 	bne	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  525c80:	ebf9ab61 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  525c84:	e3e0c000 	mvn	ip, #0	; 0x0
  525c88:	e1a0300c 	mov	r3, ip
  525c8c:	e3a0100c 	mov	r1, #12	; 0xc
  525c90:	e3a02001 	mov	r2, #1	; 0x1
  525c94:	e5900004 	ldr	r0, [r0, #4]
  525c98:	e58dc000 	str	ip, [sp]
  525c9c:	eb0260cc 	bl	5bdfd4 <_ZN16InGameTextLayout19setUnlockedItemInfoEibii>
  525ca0:	eafffcad 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  525ca4:	e1d530b0 	ldrh	r3, [r5]
  525ca8:	e35300cd 	cmp	r3, #205	; 0xcd
  525cac:	1afffcaa 	bne	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  525cb0:	e59f3124 	ldr	r3, [pc, #292]	; 525ddc <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x127c>
  525cb4:	e3075af4 	movw	r5, #31476	; 0x7af4
  525cb8:	e3405001 	movt	r5, #1	; 0x1
  525cbc:	e7947003 	ldr	r7, [r4, r3]
  525cc0:	e5973000 	ldr	r3, [r7]
  525cc4:	e7930005 	ldr	r0, [r3, r5]
  525cc8:	ebfc62b2 	bl	43e798 <_ZNK15CControlManager9getTargetEv>
  525ccc:	e7943006 	ldr	r3, [r4, r6]
  525cd0:	e5931000 	ldr	r1, [r3]
  525cd4:	e1500001 	cmp	r0, r1
  525cd8:	0a00023c 	beq	5265d0 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1a70>
  525cdc:	e5973000 	ldr	r3, [r7]
  525ce0:	e7930005 	ldr	r0, [r3, r5]
  525ce4:	ebfc62a2 	bl	43e774 <_ZN15CControlManager9setTargetEP11LevelObject>
  525ce8:	eafffc9b 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  525cec:	e1d530b0 	ldrh	r3, [r5]
  525cf0:	e35300cd 	cmp	r3, #205	; 0xcd
  525cf4:	1afffc98 	bne	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  525cf8:	e7943006 	ldr	r3, [r4, r6]
  525cfc:	e3a02001 	mov	r2, #1	; 0x1
  525d00:	e5c72b70 	strb	r2, [r7, #2928]
  525d04:	e5930000 	ldr	r0, [r3]
  525d08:	eb014ed1 	bl	579854 <_ZN9Character9useWeaponEv>
  525d0c:	eafffc92 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  525d10:	e30038b8 	movw	r3, #2232	; 0x8b8
  525d14:	e3a06c01 	mov	r6, #256	; 0x100
  525d18:	e18320d7 	ldrd	r2, [r3, r7]
  525d1c:	e3a07000 	mov	r7, #0	; 0x0
  525d20:	e0020006 	and	r0, r2, r6
  525d24:	e0031007 	and	r1, r3, r7
  525d28:	e3500c01 	cmp	r0, #256	; 0x100
  525d2c:	0a000064 	beq	525ec4 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1364>
  525d30:	e1d530b0 	ldrh	r3, [r5]
  525d34:	e35300cc 	cmp	r3, #204	; 0xcc
  525d38:	0a0002b0 	beq	526800 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1ca0>
  525d3c:	e35300cd 	cmp	r3, #205	; 0xcd
  525d40:	1afffc85 	bne	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  525d44:	ebf9936b 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  525d48:	e3a02000 	mov	r2, #0	; 0x0
  525d4c:	e59030bc 	ldr	r3, [r0, #188]
  525d50:	e5c3206a 	strb	r2, [r3, #106]
  525d54:	eafffc80 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  525d58:	e1d530b0 	ldrh	r3, [r5]
  525d5c:	e35300cd 	cmp	r3, #205	; 0xcd
  525d60:	1afffc7d 	bne	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  525d64:	ebf9ac2e 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  525d68:	e7943006 	ldr	r3, [r4, r6]
  525d6c:	e5933000 	ldr	r3, [r3]
  525d70:	e5931700 	ldr	r1, [r3, #1792]
  525d74:	ebfc94a8 	bl	44b01c <_ZN13WeaponManager14toggleFullListER11WeaponInfos>
  525d78:	eafffc77 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  525d7c:	eef77a00 	fconsts	s15, #112
  525d80:	e7943006 	ldr	r3, [r4, r6]
  525d84:	e59f0054 	ldr	r0, [pc, #84]	; 525de0 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1280>
  525d88:	e5932000 	ldr	r2, [r3]
  525d8c:	e08f0000 	add	r0, pc, r0
  525d90:	ee171a90 	fmrs	r1, s15
  525d94:	e5821524 	str	r1, [r2, #1316]
  525d98:	e5933000 	ldr	r3, [r3]
  525d9c:	e2832e52 	add	r2, r3, #1312	; 0x520
  525da0:	e2822004 	add	r2, r2, #4	; 0x4
  525da4:	edd27a00 	flds	s15, [r2]
  525da8:	eeb76ae7 	fcvtds	d6, s15
  525dac:	e593152c 	ldr	r1, [r3, #1324]
  525db0:	e58d1000 	str	r1, [sp]
  525db4:	ec532b16 	vmov	r2, r3, d6
  525db8:	eb0f7c52 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  525dbc:	eafffc66 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  525dc0:	c23995c6 	.word	0xc23995c6
  525dc4:	bfb2b8c2 	.word	0xbfb2b8c2
  525dc8:	c2276f02 	.word	0xc2276f02
  525dcc:	40490fdb 	.word	0x40490fdb
  525dd0:	42340000 	.word	0x42340000
  525dd4:	00000000 	.word	0x00000000
  525dd8:	00002bb4 	.word	0x00002bb4
  525ddc:	000047e0 	.word	0x000047e0
  525de0:	0081fce8 	.word	0x0081fce8
  525de4:	0081fc20 	.word	0x0081fc20
  525de8:	0081fa04 	.word	0x0081fa04
  525dec:	0081f9b0 	.word	0x0081f9b0
  525df0:	00002570 	.word	0x00002570
  525df4:	00002400 	.word	0x00002400
  525df8:	00003ec8 	.word	0x00003ec8
  525dfc:	00002164 	.word	0x00002164
  525e00:	0081f740 	.word	0x0081f740
  525e04:	00844034 	.word	0x00844034
  525e08:	000009a4 	.word	0x000009a4
  525e0c:	00002ca8 	.word	0x00002ca8
  525e10:	00b09ad0 	.word	0x00b09ad0
  525e14:	00000b74 	.word	0x00000b74
  525e18:	008037d8 	.word	0x008037d8
  525e1c:	00820fdc 	.word	0x00820fdc
  525e20:	0080380c 	.word	0x0080380c
  525e24:	00003d84 	.word	0x00003d84
  525e28:	00002b84 	.word	0x00002b84
  525e2c:	00001234 	.word	0x00001234
  525e30:	00002f84 	.word	0x00002f84
  525e34:	000043f4 	.word	0x000043f4
  525e38:	00001fc8 	.word	0x00001fc8
  525e3c:	42480000 	.word	0x42480000
  525e40:	3c23d70a 	.word	0x3c23d70a
  525e44:	eef27a0e 	fconsts	s15, #46
  525e48:	e7943006 	ldr	r3, [r4, r6]
  525e4c:	e51f0070 	ldr	r0, [pc, #-112]	; 525de4 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1284>
  525e50:	e5932000 	ldr	r2, [r3]
  525e54:	e08f0000 	add	r0, pc, r0
  525e58:	ee171a90 	fmrs	r1, s15
  525e5c:	e5821524 	str	r1, [r2, #1316]
  525e60:	e5933000 	ldr	r3, [r3]
  525e64:	e2832e52 	add	r2, r3, #1312	; 0x520
  525e68:	e2822004 	add	r2, r2, #4	; 0x4
  525e6c:	edd27a00 	flds	s15, [r2]
  525e70:	eeb76ae7 	fcvtds	d6, s15
  525e74:	e593152c 	ldr	r1, [r3, #1324]
  525e78:	e58d1000 	str	r1, [sp]
  525e7c:	ec532b16 	vmov	r2, r3, d6
  525e80:	eb0f7c20 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  525e84:	eafffc34 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  525e88:	ebff6dc5 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  525e8c:	eef17a04 	fconsts	s15, #20
  525e90:	e5903020 	ldr	r3, [r0, #32]
  525e94:	edc37a19 	fsts	s15, [r3, #100]
  525e98:	eafffc2f 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  525e9c:	ebff6dc0 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  525ea0:	eef87a08 	fconsts	s15, #136
  525ea4:	e5903020 	ldr	r3, [r0, #32]
  525ea8:	edc37a1a 	fsts	s15, [r3, #104]
  525eac:	eafffc2a 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  525eb0:	ebff6dbb 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  525eb4:	eef07a08 	fconsts	s15, #8
  525eb8:	e5903020 	ldr	r3, [r0, #32]
  525ebc:	edc37a1a 	fsts	s15, [r3, #104]
  525ec0:	eafffc25 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  525ec4:	e3510000 	cmp	r1, #0	; 0x0
  525ec8:	1affff98 	bne	525d30 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x11d0>
  525ecc:	e3a06502 	mov	r6, #8388608	; 0x800000
  525ed0:	e3a07000 	mov	r7, #0	; 0x0
  525ed4:	e0020006 	and	r0, r2, r6
  525ed8:	e0031007 	and	r1, r3, r7
  525edc:	e3500502 	cmp	r0, #8388608	; 0x800000
  525ee0:	1affff92 	bne	525d30 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x11d0>
  525ee4:	e3510000 	cmp	r1, #0	; 0x0
  525ee8:	1affff90 	bne	525d30 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x11d0>
  525eec:	eafffc1a 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  525ef0:	ebff6dab 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  525ef4:	eeb78a00 	fconsts	s16, #112
  525ef8:	ebff7002 	bl	501f08 <_ZNK13CameraManager6getFOVEv>
  525efc:	ed5f7a32 	flds	s15, [pc, #-200]
  525f00:	ee060a90 	fmsr	s13, r0
  525f04:	ee368a88 	fadds	s16, s13, s16
  525f08:	eeb48a67 	fcmps	s16, s15
  525f0c:	eef1fa10 	fmstat
  525f10:	ceb08a67 	fcpysgt	s16, s15
  525f14:	ebff6da2 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  525f18:	e3a02000 	mov	r2, #0	; 0x0
  525f1c:	ee181a10 	fmrs	r1, s16
  525f20:	ebff7004 	bl	501f38 <_ZN13CameraManager4zoomEff>
  525f24:	ebff6d9e 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  525f28:	e3a01001 	mov	r1, #1	; 0x1
  525f2c:	e3a02000 	mov	r2, #0	; 0x0
  525f30:	e590301c 	ldr	r3, [r0, #28]
  525f34:	e1a00003 	mov	r0, r3
  525f38:	e5933000 	ldr	r3, [r3]
  525f3c:	e1a0e00f 	mov	lr, pc
  525f40:	e593f028 	ldr	pc, [r3, #40]
  525f44:	eafffc04 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  525f48:	ebff6d95 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  525f4c:	eeb78a00 	fconsts	s16, #112
  525f50:	ebff6fec 	bl	501f08 <_ZNK13CameraManager6getFOVEv>
  525f54:	eef17a08 	fconsts	s15, #24
  525f58:	ee070a10 	fmsr	s14, r0
  525f5c:	ee378a48 	fsubs	s16, s14, s16
  525f60:	eeb48a67 	fcmps	s16, s15
  525f64:	eef1fa10 	fmstat
  525f68:	4eb08a67 	fcpysmi	s16, s15
  525f6c:	ebff6d8c 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  525f70:	e3a02000 	mov	r2, #0	; 0x0
  525f74:	ee181a10 	fmrs	r1, s16
  525f78:	ebff6fee 	bl	501f38 <_ZN13CameraManager4zoomEff>
  525f7c:	eafffbf6 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  525f80:	e5d7377e 	ldrb	r3, [r7, #1918]
  525f84:	e3530000 	cmp	r3, #0	; 0x0
  525f88:	1a00019b 	bne	5265fc <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1a9c>
  525f8c:	e5973884 	ldr	r3, [r7, #2180]
  525f90:	e3530000 	cmp	r3, #0	; 0x0
  525f94:	0a000007 	beq	525fb8 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1458>
  525f98:	e30038b8 	movw	r3, #2232	; 0x8b8
  525f9c:	e3a00c01 	mov	r0, #256	; 0x100
  525fa0:	e3a01000 	mov	r1, #0	; 0x0
  525fa4:	e18780d3 	ldrd	r8, [r7, r3]
  525fa8:	e0082000 	and	r2, r8, r0
  525fac:	e0093001 	and	r3, r9, r1
  525fb0:	e3520c01 	cmp	r2, #256	; 0x100
  525fb4:	0a000220 	beq	52683c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1cdc>
  525fb8:	e1a00007 	mov	r0, r7
  525fbc:	eb0168ec 	bl	580374 <_ZN9Character14startSprintingEv>
  525fc0:	eafffca3 	b	525254 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x6f4>
  525fc4:	ebff6d76 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  525fc8:	ebff70b5 	bl	5022a4 <_ZN13CameraManager14getDebugCameraEv>
  525fcc:	eef27a04 	fconsts	s15, #36
  525fd0:	e7943006 	ldr	r3, [r4, r6]
  525fd4:	e5933000 	ldr	r3, [r3]
  525fd8:	e2833e52 	add	r3, r3, #1312	; 0x520
  525fdc:	e2833008 	add	r3, r3, #8	; 0x8
  525fe0:	ed937a00 	flds	s14, [r3]
  525fe4:	ee677a27 	fmuls	s15, s14, s15
  525fe8:	eefd7ae7 	ftosizs	s15, s15
  525fec:	ee171a90 	fmrs	r1, s15
  525ff0:	ebff7bda 	bl	504f60 <_ZN11DebugCamera4moveEi>
  525ff4:	eafffbd8 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  525ff8:	ebff6d69 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  525ffc:	ebff70a8 	bl	5022a4 <_ZN13CameraManager14getDebugCameraEv>
  526000:	eefa7a04 	fconsts	s15, #164
  526004:	e7943006 	ldr	r3, [r4, r6]
  526008:	e5933000 	ldr	r3, [r3]
  52600c:	e2833e52 	add	r3, r3, #1312	; 0x520
  526010:	e2833008 	add	r3, r3, #8	; 0x8
  526014:	ed937a00 	flds	s14, [r3]
  526018:	ee677a27 	fmuls	s15, s14, s15
  52601c:	eefd7ae7 	ftosizs	s15, s15
  526020:	ee171a90 	fmrs	r1, s15
  526024:	ebff7bcd 	bl	504f60 <_ZN11DebugCamera4moveEi>
  526028:	eafffbcb 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  52602c:	ebff6d5c 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  526030:	ebff709b 	bl	5022a4 <_ZN13CameraManager14getDebugCameraEv>
  526034:	eefa7a04 	fconsts	s15, #164
  526038:	e7943006 	ldr	r3, [r4, r6]
  52603c:	e5933000 	ldr	r3, [r3]
  526040:	e2833e52 	add	r3, r3, #1312	; 0x520
  526044:	e2833008 	add	r3, r3, #8	; 0x8
  526048:	ed937a00 	flds	s14, [r3]
  52604c:	ee677a27 	fmuls	s15, s14, s15
  526050:	eefd7ae7 	ftosizs	s15, s15
  526054:	ee171a90 	fmrs	r1, s15
  526058:	ebff7bc2 	bl	504f68 <_ZN11DebugCamera6strafeEi>
  52605c:	eafffbbe 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  526060:	e7943006 	ldr	r3, [r4, r6]
  526064:	ed5f7a8b 	flds	s15, [pc, #-556]
  526068:	e51f0288 	ldr	r0, [pc, #-648]	; 525de8 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1288>
  52606c:	e5932000 	ldr	r2, [r3]
  526070:	e08f0000 	add	r0, pc, r0
  526074:	e2821e52 	add	r1, r2, #1312	; 0x520
  526078:	e2811004 	add	r1, r1, #4	; 0x4
  52607c:	ed917a00 	flds	s14, [r1]
  526080:	ee777a67 	fsubs	s15, s14, s15
  526084:	ee171a90 	fmrs	r1, s15
  526088:	e5821524 	str	r1, [r2, #1316]
  52608c:	e5933000 	ldr	r3, [r3]
  526090:	e2832e52 	add	r2, r3, #1312	; 0x520
  526094:	e2822004 	add	r2, r2, #4	; 0x4
  526098:	edd27a00 	flds	s15, [r2]
  52609c:	eeb76ae7 	fcvtds	d6, s15
  5260a0:	e593152c 	ldr	r1, [r3, #1324]
  5260a4:	e58d1000 	str	r1, [sp]
  5260a8:	ec532b16 	vmov	r2, r3, d6
  5260ac:	eb0f7b95 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5260b0:	eafffba9 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  5260b4:	e7943006 	ldr	r3, [r4, r6]
  5260b8:	ed5f7aa0 	flds	s15, [pc, #-640]
  5260bc:	e51f02d8 	ldr	r0, [pc, #-728]	; 525dec <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x128c>
  5260c0:	e5932000 	ldr	r2, [r3]
  5260c4:	e08f0000 	add	r0, pc, r0
  5260c8:	e2821e52 	add	r1, r2, #1312	; 0x520
  5260cc:	e2811004 	add	r1, r1, #4	; 0x4
  5260d0:	ed917a00 	flds	s14, [r1]
  5260d4:	ee777a27 	fadds	s15, s14, s15
  5260d8:	ee171a90 	fmrs	r1, s15
  5260dc:	e5821524 	str	r1, [r2, #1316]
  5260e0:	e5933000 	ldr	r3, [r3]
  5260e4:	e2832e52 	add	r2, r3, #1312	; 0x520
  5260e8:	e2822004 	add	r2, r2, #4	; 0x4
  5260ec:	edd27a00 	flds	s15, [r2]
  5260f0:	eeb76ae7 	fcvtds	d6, s15
  5260f4:	e593152c 	ldr	r1, [r3, #1324]
  5260f8:	e58d1000 	str	r1, [sp]
  5260fc:	ec532b16 	vmov	r2, r3, d6
  526100:	eb0f7b80 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  526104:	eafffb94 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  526108:	ebf9ab45 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  52610c:	e5971000 	ldr	r1, [r7]
  526110:	ebfc9d83 	bl	44d724 <_ZN13WeaponManager10hasGrenadeEP9Character>
  526114:	e3500000 	cmp	r0, #0	; 0x0
  526118:	0afffc1d 	beq	525194 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x634>
  52611c:	e5970000 	ldr	r0, [r7]
  526120:	e5903884 	ldr	r3, [r0, #2180]
  526124:	e3530000 	cmp	r3, #0	; 0x0
  526128:	0a000007 	beq	52614c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x15ec>
  52612c:	e30038b8 	movw	r3, #2232	; 0x8b8
  526130:	e3a08c01 	mov	r8, #256	; 0x100
  526134:	e3a09000 	mov	r9, #0	; 0x0
  526138:	e180a0d3 	ldrd	sl, [r0, r3]
  52613c:	e00a2008 	and	r2, sl, r8
  526140:	e00b3009 	and	r3, fp, r9
  526144:	e3520c01 	cmp	r2, #256	; 0x100
  526148:	0a0001d9 	beq	5268b4 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1d54>
  52614c:	e51f334c 	ldr	r3, [pc, #-844]	; 525e08 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x12a8>
  526150:	e7947003 	ldr	r7, [r4, r3]
  526154:	e5d73000 	ldrb	r3, [r7]
  526158:	e3530000 	cmp	r3, #0	; 0x0
  52615c:	0afffc0c 	beq	525194 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x634>
  526160:	e1d530b0 	ldrh	r3, [r5]
  526164:	e35300cc 	cmp	r3, #204	; 0xcc
  526168:	0a000217 	beq	5269cc <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1e6c>
  52616c:	e35300cd 	cmp	r3, #205	; 0xcd
  526170:	1afffb79 	bne	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  526174:	ebf9aa4c 	bl	390aac <_ZN12EventManager11getInstanceEv>
  526178:	e51f3348 	ldr	r3, [pc, #-840]	; 525e38 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x12d8>
  52617c:	e28d10f0 	add	r1, sp, #240	; 0xf0
  526180:	e3a0200d 	mov	r2, #13	; 0xd
  526184:	e58d20f4 	str	r2, [sp, #244]
  526188:	e3a02002 	mov	r2, #2	; 0x2
  52618c:	e7943003 	ldr	r3, [r4, r3]
  526190:	e3a08000 	mov	r8, #0	; 0x0
  526194:	e58d20f8 	str	r2, [sp, #248]
  526198:	e2822014 	add	r2, r2, #20	; 0x14
  52619c:	e2833008 	add	r3, r3, #8	; 0x8
  5261a0:	e58d20fc 	str	r2, [sp, #252]
  5261a4:	e58d30f0 	str	r3, [sp, #240]
  5261a8:	e3e03000 	mvn	r3, #0	; 0x0
  5261ac:	e58d8104 	str	r8, [sp, #260]
  5261b0:	e58d3100 	str	r3, [sp, #256]
  5261b4:	eb028b3f 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  5261b8:	e51f23b4 	ldr	r2, [pc, #-948]	; 525e0c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x12ac>
  5261bc:	e51f33b0 	ldr	r3, [pc, #-944]	; 525e14 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x12b4>
  5261c0:	e5c78000 	strb	r8, [r7]
  5261c4:	e7940002 	ldr	r0, [r4, r2]
  5261c8:	e51f23dc 	ldr	r2, [pc, #-988]	; 525df4 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1294>
  5261cc:	e7943003 	ldr	r3, [r4, r3]
  5261d0:	e5c08000 	strb	r8, [r0]
  5261d4:	e3a00001 	mov	r0, #1	; 0x1
  5261d8:	e7941002 	ldr	r1, [r4, r2]
  5261dc:	e2833008 	add	r3, r3, #8	; 0x8
  5261e0:	e51f23f8 	ldr	r2, [pc, #-1016]	; 525df0 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1290>
  5261e4:	e58d30f0 	str	r3, [sp, #240]
  5261e8:	e5c10000 	strb	r0, [r1]
  5261ec:	e3a01003 	mov	r1, #3	; 0x3
  5261f0:	e7942002 	ldr	r2, [r4, r2]
  5261f4:	e5821000 	str	r1, [r2]
  5261f8:	eafffbe5 	b	525194 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x634>
  5261fc:	ebf9ab08 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  526200:	e5971000 	ldr	r1, [r7]
  526204:	ebfc9d46 	bl	44d724 <_ZN13WeaponManager10hasGrenadeEP9Character>
  526208:	e3500000 	cmp	r0, #0	; 0x0
  52620c:	0afffc38 	beq	5252f4 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x794>
  526210:	e5970000 	ldr	r0, [r7]
  526214:	e5903884 	ldr	r3, [r0, #2180]
  526218:	e3530000 	cmp	r3, #0	; 0x0
  52621c:	0a000007 	beq	526240 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x16e0>
  526220:	e30038b8 	movw	r3, #2232	; 0x8b8
  526224:	e3a08c01 	mov	r8, #256	; 0x100
  526228:	e3a09000 	mov	r9, #0	; 0x0
  52622c:	e180a0d3 	ldrd	sl, [r0, r3]
  526230:	e00a2008 	and	r2, sl, r8
  526234:	e00b3009 	and	r3, fp, r9
  526238:	e3520c01 	cmp	r2, #256	; 0x100
  52623c:	0a0001a2 	beq	5268cc <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1d6c>
  526240:	e51f343c 	ldr	r3, [pc, #-1084]	; 525e0c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x12ac>
  526244:	e7947003 	ldr	r7, [r4, r3]
  526248:	e5d73000 	ldrb	r3, [r7]
  52624c:	e3530000 	cmp	r3, #0	; 0x0
  526250:	0afffc27 	beq	5252f4 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x794>
  526254:	e1d530b0 	ldrh	r3, [r5]
  526258:	e35300cc 	cmp	r3, #204	; 0xcc
  52625c:	0a0001fc 	beq	526a54 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1ef4>
  526260:	e35300cd 	cmp	r3, #205	; 0xcd
  526264:	1afffc25 	bne	525300 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x7a0>
  526268:	ebf9aa0f 	bl	390aac <_ZN12EventManager11getInstanceEv>
  52626c:	e51f343c 	ldr	r3, [pc, #-1084]	; 525e38 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x12d8>
  526270:	e28d10a8 	add	r1, sp, #168	; 0xa8
  526274:	e3a0200d 	mov	r2, #13	; 0xd
  526278:	e58d20ac 	str	r2, [sp, #172]
  52627c:	e3a02002 	mov	r2, #2	; 0x2
  526280:	e7943003 	ldr	r3, [r4, r3]
  526284:	e3a08000 	mov	r8, #0	; 0x0
  526288:	e58d20b0 	str	r2, [sp, #176]
  52628c:	e2822014 	add	r2, r2, #20	; 0x14
  526290:	e2833008 	add	r3, r3, #8	; 0x8
  526294:	e58d20b4 	str	r2, [sp, #180]
  526298:	e58d30a8 	str	r3, [sp, #168]
  52629c:	e3e03000 	mvn	r3, #0	; 0x0
  5262a0:	e58d80bc 	str	r8, [sp, #188]
  5262a4:	e58d30b8 	str	r3, [sp, #184]
  5262a8:	eb028b02 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  5262ac:	e51f24ac 	ldr	r2, [pc, #-1196]	; 525e08 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x12a8>
  5262b0:	e51f34a4 	ldr	r3, [pc, #-1188]	; 525e14 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x12b4>
  5262b4:	e5c78000 	strb	r8, [r7]
  5262b8:	e7940002 	ldr	r0, [r4, r2]
  5262bc:	e51f24d0 	ldr	r2, [pc, #-1232]	; 525df4 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1294>
  5262c0:	e7943003 	ldr	r3, [r4, r3]
  5262c4:	e5c08000 	strb	r8, [r0]
  5262c8:	e3a00001 	mov	r0, #1	; 0x1
  5262cc:	e7941002 	ldr	r1, [r4, r2]
  5262d0:	e2833008 	add	r3, r3, #8	; 0x8
  5262d4:	e51f24ec 	ldr	r2, [pc, #-1260]	; 525df0 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1290>
  5262d8:	e58d30a8 	str	r3, [sp, #168]
  5262dc:	e5c10000 	strb	r0, [r1]
  5262e0:	e3a01003 	mov	r1, #3	; 0x3
  5262e4:	e7942002 	ldr	r2, [r4, r2]
  5262e8:	e5821000 	str	r1, [r2]
  5262ec:	eafffc00 	b	5252f4 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x794>
  5262f0:	e51f3508 	ldr	r3, [pc, #-1288]	; 525df0 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1290>
  5262f4:	e3a00001 	mov	r0, #1	; 0x1
  5262f8:	e7942003 	ldr	r2, [r4, r3]
  5262fc:	e51f34fc 	ldr	r3, [pc, #-1276]	; 525e08 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x12a8>
  526300:	e7941003 	ldr	r1, [r4, r3]
  526304:	e5923000 	ldr	r3, [r2]
  526308:	e2433001 	sub	r3, r3, #1	; 0x1
  52630c:	e5c10000 	strb	r0, [r1]
  526310:	e3530000 	cmp	r3, #0	; 0x0
  526314:	e5823000 	str	r3, [r2]
  526318:	051f252c 	ldreq	r2, [pc, #-1324]	; 525df4 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1294>
  52631c:	07942002 	ldreq	r2, [r4, r2]
  526320:	05c23000 	strbeq	r3, [r2]
  526324:	eafffbed 	b	5252e0 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x780>
  526328:	e51f3540 	ldr	r3, [pc, #-1344]	; 525df0 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1290>
  52632c:	e3a00001 	mov	r0, #1	; 0x1
  526330:	e7942003 	ldr	r2, [r4, r3]
  526334:	e51f3530 	ldr	r3, [pc, #-1328]	; 525e0c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x12ac>
  526338:	e7941003 	ldr	r1, [r4, r3]
  52633c:	e5923000 	ldr	r3, [r2]
  526340:	e2433001 	sub	r3, r3, #1	; 0x1
  526344:	e5c10000 	strb	r0, [r1]
  526348:	e3530000 	cmp	r3, #0	; 0x0
  52634c:	e5823000 	str	r3, [r2]
  526350:	051f2564 	ldreq	r2, [pc, #-1380]	; 525df4 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1294>
  526354:	07942002 	ldreq	r2, [r4, r2]
  526358:	05c23000 	strbeq	r3, [r2]
  52635c:	eafffb87 	b	525180 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x620>
  526360:	e51f3574 	ldr	r3, [pc, #-1396]	; 525df4 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1294>
  526364:	e7943003 	ldr	r3, [r4, r3]
  526368:	e5d33000 	ldrb	r3, [r3]
  52636c:	e3530000 	cmp	r3, #0	; 0x0
  526370:	1afffbe2 	bne	525300 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x7a0>
  526374:	e51f3570 	ldr	r3, [pc, #-1392]	; 525e0c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x12ac>
  526378:	e7943003 	ldr	r3, [r4, r3]
  52637c:	e5d33000 	ldrb	r3, [r3]
  526380:	e3530000 	cmp	r3, #0	; 0x0
  526384:	1afffbdd 	bne	525300 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x7a0>
  526388:	ebfa4c8b 	bl	3b95bc <_ZN9GS3DStuff8isInGameEv>
  52638c:	e3500000 	cmp	r0, #0	; 0x0
  526390:	0afffbda 	beq	525300 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x7a0>
  526394:	e51f35a4 	ldr	r3, [pc, #-1444]	; 525df8 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1298>
  526398:	e7943003 	ldr	r3, [r4, r3]
  52639c:	e5d33000 	ldrb	r3, [r3]
  5263a0:	e3530000 	cmp	r3, #0	; 0x0
  5263a4:	1afffbd5 	bne	525300 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x7a0>
  5263a8:	e7943006 	ldr	r3, [r4, r6]
  5263ac:	e3e01000 	mvn	r1, #0	; 0x0
  5263b0:	e3a02001 	mov	r2, #1	; 0x1
  5263b4:	e5930000 	ldr	r0, [r3]
  5263b8:	ebfe3822 	bl	4b4448 <_ZN6Player12switchWeaponEib>
  5263bc:	eafffbcf 	b	525300 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x7a0>
  5263c0:	e35300cd 	cmp	r3, #205	; 0xcd
  5263c4:	1afffae4 	bne	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  5263c8:	e51f35d4 	ldr	r3, [pc, #-1492]	; 525dfc <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x129c>
  5263cc:	e3a02000 	mov	r2, #0	; 0x0
  5263d0:	e7943003 	ldr	r3, [r4, r3]
  5263d4:	e5c32000 	strb	r2, [r3]
  5263d8:	eafffadf 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  5263dc:	e51f05e4 	ldr	r0, [pc, #-1508]	; 525e00 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x12a0>
  5263e0:	e08f0000 	add	r0, pc, r0
  5263e4:	eb0f7ac7 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5263e8:	e3053556 	movw	r3, #21846	; 0x5556
  5263ec:	e3453555 	movt	r3, #21845	; 0x5555
  5263f0:	e0c31693 	smull	r1, r3, r3, r6
  5263f4:	e0433fc6 	sub	r3, r3, r6, asr #31
  5263f8:	eafffad0 	b	524f40 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3e0>
  5263fc:	ebff6c68 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  526400:	eef97a04 	fconsts	s15, #148
  526404:	e5903020 	ldr	r3, [r0, #32]
  526408:	edc37a19 	fsts	s15, [r3, #100]
  52640c:	eafffad2 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  526410:	e51f1614 	ldr	r1, [pc, #-1556]	; 525e04 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x12a4>
  526414:	e08f1001 	add	r1, pc, r1
  526418:	eafffd1b 	b	52588c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0xd2c>
  52641c:	e51f361c 	ldr	r3, [pc, #-1564]	; 525e08 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x12a8>
  526420:	e7943003 	ldr	r3, [r4, r3]
  526424:	e5c30000 	strb	r0, [r3]
  526428:	eafffbac 	b	5252e0 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x780>
  52642c:	e51f3628 	ldr	r3, [pc, #-1576]	; 525e0c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x12ac>
  526430:	e7943003 	ldr	r3, [r4, r3]
  526434:	e5c30000 	strb	r0, [r3]
  526438:	eafffb50 	b	525180 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x620>
  52643c:	e5973000 	ldr	r3, [r7]
  526440:	e1a00003 	mov	r0, r3
  526444:	e5933000 	ldr	r3, [r3]
  526448:	e1a0e00f 	mov	lr, pc
  52644c:	e593f140 	ldr	pc, [r3, #320]
  526450:	e5983010 	ldr	r3, [r8, #16]
  526454:	e5902050 	ldr	r2, [r0, #80]
  526458:	e1a01302 	lsl	r1, r2, #6
  52645c:	e0411182 	sub	r1, r1, r2, lsl #3
  526460:	e0833001 	add	r3, r3, r1
  526464:	e5933010 	ldr	r3, [r3, #16]
  526468:	e3530005 	cmp	r3, #5	; 0x5
  52646c:	0afffbcd 	beq	5253a8 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x848>
  526470:	e3520005 	cmp	r2, #5	; 0x5
  526474:	1afffab8 	bne	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  526478:	eafffbca 	b	5253a8 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x848>
  52647c:	e51f3674 	ldr	r3, [pc, #-1652]	; 525e10 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x12b0>
  526480:	e08f3003 	add	r3, pc, r3
  526484:	e5c30000 	strb	r0, [r3]
  526488:	ebf9919a 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  52648c:	ebfbf14c 	bl	4229c4 <_ZN11CHudManager4showEv>
  526490:	eafffab1 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  526494:	ebf99197 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  526498:	ebfbf209 	bl	422cc4 <_ZN11CHudManager18EnterVehileVisibleEv>
  52649c:	e3500000 	cmp	r0, #0	; 0x0
  5264a0:	0afffaad 	beq	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  5264a4:	ebf99193 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  5264a8:	ebfbf00b 	bl	4224dc <_ZNK11CHudManager9isNearCarEv>
  5264ac:	e3500000 	cmp	r0, #0	; 0x0
  5264b0:	0a000189 	beq	526adc <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1f7c>
  5264b4:	e51f8684 	ldr	r8, [pc, #-1668]	; 525e38 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x12d8>
  5264b8:	ebf9a97b 	bl	390aac <_ZN12EventManager11getInstanceEv>
  5264bc:	e28d1e15 	add	r1, sp, #336	; 0x150
  5264c0:	e3a06000 	mov	r6, #0	; 0x0
  5264c4:	e3a05002 	mov	r5, #2	; 0x2
  5264c8:	e3a0a00d 	mov	sl, #13	; 0xd
  5264cc:	e7948008 	ldr	r8, [r4, r8]
  5264d0:	e3e07000 	mvn	r7, #0	; 0x0
  5264d4:	e58d6158 	str	r6, [sp, #344]
  5264d8:	e2888008 	add	r8, r8, #8	; 0x8
  5264dc:	e58d515c 	str	r5, [sp, #348]
  5264e0:	e58da154 	str	sl, [sp, #340]
  5264e4:	e58d8150 	str	r8, [sp, #336]
  5264e8:	e58d7160 	str	r7, [sp, #352]
  5264ec:	e58d6164 	str	r6, [sp, #356]
  5264f0:	eb028a70 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  5264f4:	e51f36e8 	ldr	r3, [pc, #-1768]	; 525e14 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x12b4>
  5264f8:	e7943003 	ldr	r3, [r4, r3]
  5264fc:	e2834008 	add	r4, r3, #8	; 0x8
  526500:	e58d4150 	str	r4, [sp, #336]
  526504:	ebf9a968 	bl	390aac <_ZN12EventManager11getInstanceEv>
  526508:	e28d1f4e 	add	r1, sp, #312	; 0x138
  52650c:	e58da13c 	str	sl, [sp, #316]
  526510:	e58d8138 	str	r8, [sp, #312]
  526514:	e58d5144 	str	r5, [sp, #324]
  526518:	e58d7148 	str	r7, [sp, #328]
  52651c:	e58d614c 	str	r6, [sp, #332]
  526520:	e58d5140 	str	r5, [sp, #320]
  526524:	eb028a63 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  526528:	e58d4138 	str	r4, [sp, #312]
  52652c:	ebf99171 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  526530:	e3a01004 	mov	r1, #4	; 0x4
  526534:	ebfbf185 	bl	422b50 <_ZN11CHudManager12blink_XPERIAEi>
  526538:	eafffa87 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  52653c:	ebf9916d 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  526540:	e3a02001 	mov	r2, #1	; 0x1
  526544:	e59030bc 	ldr	r3, [r0, #188]
  526548:	e5c3206a 	strb	r2, [r3, #106]
  52654c:	ebff6c14 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  526550:	e51f3724 	ldr	r3, [pc, #-1828]	; 525e34 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x12d4>
  526554:	e3a02000 	mov	r2, #0	; 0x0
  526558:	e7943003 	ldr	r3, [r4, r3]
  52655c:	e5931000 	ldr	r1, [r3]
  526560:	e2611000 	rsb	r1, r1, #0	; 0x0
  526564:	e590301c 	ldr	r3, [r0, #28]
  526568:	e1a00003 	mov	r0, r3
  52656c:	e5933000 	ldr	r3, [r3]
  526570:	e1a0e00f 	mov	lr, pc
  526574:	e593f028 	ldr	pc, [r3, #40]
  526578:	eafffa77 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  52657c:	ebff6c08 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  526580:	ebff6f47 	bl	5022a4 <_ZN13CameraManager14getDebugCameraEv>
  526584:	eef27a04 	fconsts	s15, #36
  526588:	e5973000 	ldr	r3, [r7]
  52658c:	e2833e52 	add	r3, r3, #1312	; 0x520
  526590:	e2833008 	add	r3, r3, #8	; 0x8
  526594:	ed937a00 	flds	s14, [r3]
  526598:	ee677a27 	fmuls	s15, s14, s15
  52659c:	eefd7ae7 	ftosizs	s15, s15
  5265a0:	ee171a90 	fmrs	r1, s15
  5265a4:	ebff7a6f 	bl	504f68 <_ZN11DebugCamera6strafeEi>
  5265a8:	eafffa6b 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  5265ac:	e51f079c 	ldr	r0, [pc, #-1948]	; 525e18 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x12b8>
  5265b0:	e3a010a6 	mov	r1, #166	; 0xa6
  5265b4:	e51f27a0 	ldr	r2, [pc, #-1952]	; 525e1c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x12bc>
  5265b8:	e51f37a0 	ldr	r3, [pc, #-1952]	; 525e20 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x12c0>
  5265bc:	e08f0000 	add	r0, pc, r0
  5265c0:	e08f2002 	add	r2, pc, r2
  5265c4:	e08f3003 	add	r3, pc, r3
  5265c8:	ebf92b6c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5265cc:	eafffa4e 	b	524f0c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3ac>
  5265d0:	e5901960 	ldr	r1, [r0, #2400]
  5265d4:	e3510000 	cmp	r1, #0	; 0x0
  5265d8:	0afffa5f 	beq	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  5265dc:	e591304c 	ldr	r3, [r1, #76]
  5265e0:	e5933010 	ldr	r3, [r3, #16]
  5265e4:	e353000a 	cmp	r3, #10	; 0xa
  5265e8:	1afffa5b 	bne	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  5265ec:	e5973000 	ldr	r3, [r7]
  5265f0:	e7930005 	ldr	r0, [r3, r5]
  5265f4:	ebfc605e 	bl	43e774 <_ZN15CControlManager9setTargetEP11LevelObject>
  5265f8:	eafffa57 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  5265fc:	ebf9a92a 	bl	390aac <_ZN12EventManager11getInstanceEv>
  526600:	e51f37d0 	ldr	r3, [pc, #-2000]	; 525e38 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x12d8>
  526604:	e28d1060 	add	r1, sp, #96	; 0x60
  526608:	e3a02000 	mov	r2, #0	; 0x0
  52660c:	e3a0c00d 	mov	ip, #13	; 0xd
  526610:	e58d2074 	str	r2, [sp, #116]
  526614:	e7943003 	ldr	r3, [r4, r3]
  526618:	e58dc064 	str	ip, [sp, #100]
  52661c:	e3a0c015 	mov	ip, #21	; 0x15
  526620:	e2833008 	add	r3, r3, #8	; 0x8
  526624:	e58dc06c 	str	ip, [sp, #108]
  526628:	e58d3060 	str	r3, [sp, #96]
  52662c:	e3e0c000 	mvn	ip, #0	; 0x0
  526630:	e58d2068 	str	r2, [sp, #104]
  526634:	e58dc070 	str	ip, [sp, #112]
  526638:	eb028a1e 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  52663c:	eafffb04 	b	525254 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x6f4>
  526640:	e5903960 	ldr	r3, [r0, #2400]
  526644:	e3530000 	cmp	r3, #0	; 0x0
  526648:	0afffa43 	beq	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  52664c:	ebff6bd4 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  526650:	e5943000 	ldr	r3, [r4]
  526654:	e5931960 	ldr	r1, [r3, #2400]
  526658:	ebff6e12 	bl	501ea8 <_ZN13CameraManager9setTargetEP11LevelObject>
  52665c:	eafffa3e 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  526660:	e51f283c 	ldr	r2, [pc, #-2108]	; 525e2c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x12cc>
  526664:	e51f1848 	ldr	r1, [pc, #-2120]	; 525e24 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x12c4>
  526668:	e7942002 	ldr	r2, [r4, r2]
  52666c:	e7941001 	ldr	r1, [r4, r1]
  526670:	e5d22000 	ldrb	r2, [r2]
  526674:	e5c13000 	strb	r3, [r1]
  526678:	e3520000 	cmp	r2, #0	; 0x0
  52667c:	1afffa36 	bne	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  526680:	e51f3858 	ldr	r3, [pc, #-2136]	; 525e30 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x12d0>
  526684:	e7943003 	ldr	r3, [r4, r3]
  526688:	e5d33000 	ldrb	r3, [r3]
  52668c:	e3530000 	cmp	r3, #0	; 0x0
  526690:	1afffa31 	bne	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  526694:	e51f3874 	ldr	r3, [pc, #-2164]	; 525e28 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x12c8>
  526698:	e7943003 	ldr	r3, [r4, r3]
  52669c:	e5d33000 	ldrb	r3, [r3]
  5266a0:	e3530000 	cmp	r3, #0	; 0x0
  5266a4:	1afffa2c 	bne	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  5266a8:	e5973000 	ldr	r3, [r7]
  5266ac:	e3a01000 	mov	r1, #0	; 0x0
  5266b0:	e1a02001 	mov	r2, r1
  5266b4:	e1a00003 	mov	r0, r3
  5266b8:	e5933000 	ldr	r3, [r3]
  5266bc:	e1a0e00f 	mov	lr, pc
  5266c0:	e593f18c 	ldr	pc, [r3, #396]
  5266c4:	eafffa24 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  5266c8:	e51f28ac 	ldr	r2, [pc, #-2220]	; 525e24 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x12c4>
  5266cc:	e51f18a8 	ldr	r1, [pc, #-2216]	; 525e2c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x12cc>
  5266d0:	e7942002 	ldr	r2, [r4, r2]
  5266d4:	e7941001 	ldr	r1, [r4, r1]
  5266d8:	e5d22000 	ldrb	r2, [r2]
  5266dc:	e5c13000 	strb	r3, [r1]
  5266e0:	e3520000 	cmp	r2, #0	; 0x0
  5266e4:	1afffa1c 	bne	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  5266e8:	e51f38c0 	ldr	r3, [pc, #-2240]	; 525e30 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x12d0>
  5266ec:	e7943003 	ldr	r3, [r4, r3]
  5266f0:	e5d33000 	ldrb	r3, [r3]
  5266f4:	e3530000 	cmp	r3, #0	; 0x0
  5266f8:	1afffa17 	bne	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  5266fc:	e51f38dc 	ldr	r3, [pc, #-2268]	; 525e28 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x12c8>
  526700:	e7943003 	ldr	r3, [r4, r3]
  526704:	e5d33000 	ldrb	r3, [r3]
  526708:	e3530000 	cmp	r3, #0	; 0x0
  52670c:	1afffa12 	bne	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  526710:	e5973000 	ldr	r3, [r7]
  526714:	e3a01000 	mov	r1, #0	; 0x0
  526718:	e1a02001 	mov	r2, r1
  52671c:	e1a00003 	mov	r0, r3
  526720:	e5933000 	ldr	r3, [r3]
  526724:	e1a0e00f 	mov	lr, pc
  526728:	e593f18c 	ldr	pc, [r3, #396]
  52672c:	eafffa0a 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  526730:	e51f2914 	ldr	r2, [pc, #-2324]	; 525e24 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x12c4>
  526734:	e51f1914 	ldr	r1, [pc, #-2324]	; 525e28 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x12c8>
  526738:	e7942002 	ldr	r2, [r4, r2]
  52673c:	e7941001 	ldr	r1, [r4, r1]
  526740:	e5d22000 	ldrb	r2, [r2]
  526744:	e5c13000 	strb	r3, [r1]
  526748:	e3520000 	cmp	r2, #0	; 0x0
  52674c:	1afffa02 	bne	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  526750:	e51f392c 	ldr	r3, [pc, #-2348]	; 525e2c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x12cc>
  526754:	e7943003 	ldr	r3, [r4, r3]
  526758:	e5d33000 	ldrb	r3, [r3]
  52675c:	e3530000 	cmp	r3, #0	; 0x0
  526760:	1afff9fd 	bne	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  526764:	e51f393c 	ldr	r3, [pc, #-2364]	; 525e30 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x12d0>
  526768:	e7943003 	ldr	r3, [r4, r3]
  52676c:	e5d33000 	ldrb	r3, [r3]
  526770:	e3530000 	cmp	r3, #0	; 0x0
  526774:	1afff9f8 	bne	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  526778:	e5973000 	ldr	r3, [r7]
  52677c:	e3a01000 	mov	r1, #0	; 0x0
  526780:	e1a02001 	mov	r2, r1
  526784:	e1a00003 	mov	r0, r3
  526788:	e5933000 	ldr	r3, [r3]
  52678c:	e1a0e00f 	mov	lr, pc
  526790:	e593f18c 	ldr	pc, [r3, #396]
  526794:	eafff9f0 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  526798:	e1a00005 	mov	r0, r5
  52679c:	eb08621d 	bl	73f018 <_ZN6glitch5video14CVertexStreamsD1Ev>
  5267a0:	e1a00005 	mov	r0, r5
  5267a4:	ebf997ae 	bl	38c664 <_ZdlPv>
  5267a8:	eafff9dd 	b	524f24 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3c4>
  5267ac:	ebf9a8be 	bl	390aac <_ZN12EventManager11getInstanceEv>
  5267b0:	e51f3980 	ldr	r3, [pc, #-2432]	; 525e38 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x12d8>
  5267b4:	e28d1048 	add	r1, sp, #72	; 0x48
  5267b8:	e3a0200d 	mov	r2, #13	; 0xd
  5267bc:	e58d204c 	str	r2, [sp, #76]
  5267c0:	e3a02002 	mov	r2, #2	; 0x2
  5267c4:	e7943003 	ldr	r3, [r4, r3]
  5267c8:	e58d2050 	str	r2, [sp, #80]
  5267cc:	e3a02015 	mov	r2, #21	; 0x15
  5267d0:	e2833008 	add	r3, r3, #8	; 0x8
  5267d4:	e58d2054 	str	r2, [sp, #84]
  5267d8:	e58d3048 	str	r3, [sp, #72]
  5267dc:	e3e02000 	mvn	r2, #0	; 0x0
  5267e0:	e3a03000 	mov	r3, #0	; 0x0
  5267e4:	e58d2058 	str	r2, [sp, #88]
  5267e8:	e58d305c 	str	r3, [sp, #92]
  5267ec:	eb0289b1 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  5267f0:	eafffa97 	b	525254 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x6f4>
  5267f4:	e5960000 	ldr	r0, [r6]
  5267f8:	eb015ce5 	bl	57db94 <_ZN9Character11meleeAttackEv>
  5267fc:	eafff9d6 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  526800:	ebf990bc 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  526804:	e3a02001 	mov	r2, #1	; 0x1
  526808:	e59030bc 	ldr	r3, [r0, #188]
  52680c:	e5c3206a 	strb	r2, [r3, #106]
  526810:	ebff6b63 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  526814:	e51f39e8 	ldr	r3, [pc, #-2536]	; 525e34 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x12d4>
  526818:	e3a02000 	mov	r2, #0	; 0x0
  52681c:	e7943003 	ldr	r3, [r4, r3]
  526820:	e5931000 	ldr	r1, [r3]
  526824:	e590301c 	ldr	r3, [r0, #28]
  526828:	e1a00003 	mov	r0, r3
  52682c:	e5933000 	ldr	r3, [r3]
  526830:	e1a0e00f 	mov	lr, pc
  526834:	e593f028 	ldr	pc, [r3, #40]
  526838:	eafff9c7 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  52683c:	e3530000 	cmp	r3, #0	; 0x0
  526840:	1afffddc 	bne	525fb8 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1458>
  526844:	eafffa85 	b	525260 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x700>
  526848:	ebf9a897 	bl	390aac <_ZN12EventManager11getInstanceEv>
  52684c:	e51f2a1c 	ldr	r2, [pc, #-2588]	; 525e38 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x12d8>
  526850:	e28d1030 	add	r1, sp, #48	; 0x30
  526854:	e3a03000 	mov	r3, #0	; 0x0
  526858:	e3a0c00d 	mov	ip, #13	; 0xd
  52685c:	e58d3044 	str	r3, [sp, #68]
  526860:	e7942002 	ldr	r2, [r4, r2]
  526864:	e58dc034 	str	ip, [sp, #52]
  526868:	e3e0c000 	mvn	ip, #0	; 0x0
  52686c:	e2822008 	add	r2, r2, #8	; 0x8
  526870:	e58dc040 	str	ip, [sp, #64]
  526874:	e58d2030 	str	r2, [sp, #48]
  526878:	e58d3038 	str	r3, [sp, #56]
  52687c:	e58d303c 	str	r3, [sp, #60]
  526880:	eb02898c 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  526884:	eafff9b4 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  526888:	e3530000 	cmp	r3, #0	; 0x0
  52688c:	1afffa6e 	bne	52524c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x6ec>
  526890:	eafffecc 	b	5263c8 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1868>
  526894:	e3510000 	cmp	r1, #0	; 0x0
  526898:	1afff9ca 	bne	524fc8 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x468>
  52689c:	eafff9ae 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  5268a0:	e5953000 	ldr	r3, [r5]
  5268a4:	e5d33554 	ldrb	r3, [r3, #1364]
  5268a8:	e3530000 	cmp	r3, #0	; 0x0
  5268ac:	0afff9aa 	beq	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  5268b0:	eafff9d2 	b	525000 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x4a0>
  5268b4:	e3530000 	cmp	r3, #0	; 0x0
  5268b8:	1afffe23 	bne	52614c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x15ec>
  5268bc:	eb01ae82 	bl	5922cc <_ZNK9Character10isInTurretEv>
  5268c0:	e3500000 	cmp	r0, #0	; 0x0
  5268c4:	0afffa32 	beq	525194 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x634>
  5268c8:	eafffe1f 	b	52614c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x15ec>
  5268cc:	e3530000 	cmp	r3, #0	; 0x0
  5268d0:	1afffe5a 	bne	526240 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x16e0>
  5268d4:	eb01ae7c 	bl	5922cc <_ZNK9Character10isInTurretEv>
  5268d8:	e3500000 	cmp	r0, #0	; 0x0
  5268dc:	0afffa84 	beq	5252f4 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x794>
  5268e0:	eafffe56 	b	526240 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x16e0>
  5268e4:	ed9f8a85 	flds	s16, [pc, #532]
  5268e8:	eafffc4d 	b	525a24 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0xec4>
  5268ec:	e59f2210 	ldr	r2, [pc, #528]	; 526b04 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1fa4>
  5268f0:	e59f1210 	ldr	r1, [pc, #528]	; 526b08 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1fa8>
  5268f4:	e7942002 	ldr	r2, [r4, r2]
  5268f8:	e7941001 	ldr	r1, [r4, r1]
  5268fc:	e5d22000 	ldrb	r2, [r2]
  526900:	e5c13000 	strb	r3, [r1]
  526904:	e3520000 	cmp	r2, #0	; 0x0
  526908:	1afff993 	bne	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  52690c:	e59f31f8 	ldr	r3, [pc, #504]	; 526b0c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1fac>
  526910:	e7943003 	ldr	r3, [r4, r3]
  526914:	e5d33000 	ldrb	r3, [r3]
  526918:	e3530000 	cmp	r3, #0	; 0x0
  52691c:	1afff98e 	bne	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  526920:	e59f31e8 	ldr	r3, [pc, #488]	; 526b10 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1fb0>
  526924:	e7943003 	ldr	r3, [r4, r3]
  526928:	e5d33000 	ldrb	r3, [r3]
  52692c:	e3530000 	cmp	r3, #0	; 0x0
  526930:	1afff989 	bne	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  526934:	e7943006 	ldr	r3, [r4, r6]
  526938:	e3a01000 	mov	r1, #0	; 0x0
  52693c:	e1a02001 	mov	r2, r1
  526940:	e5933000 	ldr	r3, [r3]
  526944:	e1a00003 	mov	r0, r3
  526948:	e5933000 	ldr	r3, [r3]
  52694c:	e1a0e00f 	mov	lr, pc
  526950:	e593f18c 	ldr	pc, [r3, #396]
  526954:	eafff980 	b	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  526958:	e59f01b4 	ldr	r0, [pc, #436]	; 526b14 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1fb4>
  52695c:	e3a010a6 	mov	r1, #166	; 0xa6
  526960:	e59f21b0 	ldr	r2, [pc, #432]	; 526b18 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1fb8>
  526964:	e59f31b0 	ldr	r3, [pc, #432]	; 526b1c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1fbc>
  526968:	e08f0000 	add	r0, pc, r0
  52696c:	e08f2002 	add	r2, pc, r2
  526970:	e08f3003 	add	r3, pc, r3
  526974:	ebf92a81 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  526978:	e59d31c0 	ldr	r3, [sp, #448]
  52697c:	eafff945 	b	524e98 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x338>
  526980:	e59f0198 	ldr	r0, [pc, #408]	; 526b20 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1fc0>
  526984:	e3a010a6 	mov	r1, #166	; 0xa6
  526988:	e59f2194 	ldr	r2, [pc, #404]	; 526b24 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1fc4>
  52698c:	e59f3194 	ldr	r3, [pc, #404]	; 526b28 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1fc8>
  526990:	e08f0000 	add	r0, pc, r0
  526994:	e08f2002 	add	r2, pc, r2
  526998:	e08f3003 	add	r3, pc, r3
  52699c:	ebf92a77 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5269a0:	eafff952 	b	524ef0 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x390>
  5269a4:	e59f0180 	ldr	r0, [pc, #384]	; 526b2c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1fcc>
  5269a8:	e3a010a6 	mov	r1, #166	; 0xa6
  5269ac:	e59f217c 	ldr	r2, [pc, #380]	; 526b30 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1fd0>
  5269b0:	e59f317c 	ldr	r3, [pc, #380]	; 526b34 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1fd4>
  5269b4:	e08f0000 	add	r0, pc, r0
  5269b8:	e08f2002 	add	r2, pc, r2
  5269bc:	e08f3003 	add	r3, pc, r3
  5269c0:	ebf92a6e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5269c4:	e59d31c4 	ldr	r3, [sp, #452]
  5269c8:	eafff91e 	b	524e48 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x2e8>
  5269cc:	e59f9164 	ldr	r9, [pc, #356]	; 526b38 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1fd8>
  5269d0:	ebf9a835 	bl	390aac <_ZN12EventManager11getInstanceEv>
  5269d4:	e28d1e12 	add	r1, sp, #288	; 0x120
  5269d8:	e3a07000 	mov	r7, #0	; 0x0
  5269dc:	e3a0b00d 	mov	fp, #13	; 0xd
  5269e0:	e3a0a016 	mov	sl, #22	; 0x16
  5269e4:	e7949009 	ldr	r9, [r4, r9]
  5269e8:	e3e08000 	mvn	r8, #0	; 0x0
  5269ec:	e58d7128 	str	r7, [sp, #296]
  5269f0:	e2899008 	add	r9, r9, #8	; 0x8
  5269f4:	e58db124 	str	fp, [sp, #292]
  5269f8:	e58da12c 	str	sl, [sp, #300]
  5269fc:	e58d9120 	str	r9, [sp, #288]
  526a00:	e58d8130 	str	r8, [sp, #304]
  526a04:	e58d7134 	str	r7, [sp, #308]
  526a08:	eb02892a 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  526a0c:	e59f3128 	ldr	r3, [pc, #296]	; 526b3c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1fdc>
  526a10:	e7943003 	ldr	r3, [r4, r3]
  526a14:	e2833008 	add	r3, r3, #8	; 0x8
  526a18:	e58d3120 	str	r3, [sp, #288]
  526a1c:	e58d3014 	str	r3, [sp, #20]
  526a20:	ebf9a821 	bl	390aac <_ZN12EventManager11getInstanceEv>
  526a24:	e28d1f42 	add	r1, sp, #264	; 0x108
  526a28:	e3a02001 	mov	r2, #1	; 0x1
  526a2c:	e58db10c 	str	fp, [sp, #268]
  526a30:	e58d9108 	str	r9, [sp, #264]
  526a34:	e58d2110 	str	r2, [sp, #272]
  526a38:	e58da114 	str	sl, [sp, #276]
  526a3c:	e58d8118 	str	r8, [sp, #280]
  526a40:	e58d711c 	str	r7, [sp, #284]
  526a44:	eb02891b 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  526a48:	e59d3014 	ldr	r3, [sp, #20]
  526a4c:	e58d3108 	str	r3, [sp, #264]
  526a50:	eafff9cf 	b	525194 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x634>
  526a54:	e59f90dc 	ldr	r9, [pc, #220]	; 526b38 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1fd8>
  526a58:	ebf9a813 	bl	390aac <_ZN12EventManager11getInstanceEv>
  526a5c:	e28d10d8 	add	r1, sp, #216	; 0xd8
  526a60:	e3a07000 	mov	r7, #0	; 0x0
  526a64:	e3a0b00d 	mov	fp, #13	; 0xd
  526a68:	e3a0a016 	mov	sl, #22	; 0x16
  526a6c:	e7949009 	ldr	r9, [r4, r9]
  526a70:	e3e08000 	mvn	r8, #0	; 0x0
  526a74:	e58d70e0 	str	r7, [sp, #224]
  526a78:	e2899008 	add	r9, r9, #8	; 0x8
  526a7c:	e58db0dc 	str	fp, [sp, #220]
  526a80:	e58da0e4 	str	sl, [sp, #228]
  526a84:	e58d90d8 	str	r9, [sp, #216]
  526a88:	e58d80e8 	str	r8, [sp, #232]
  526a8c:	e58d70ec 	str	r7, [sp, #236]
  526a90:	eb028908 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  526a94:	e59f30a0 	ldr	r3, [pc, #160]	; 526b3c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1fdc>
  526a98:	e7943003 	ldr	r3, [r4, r3]
  526a9c:	e2833008 	add	r3, r3, #8	; 0x8
  526aa0:	e58d30d8 	str	r3, [sp, #216]
  526aa4:	e58d3014 	str	r3, [sp, #20]
  526aa8:	ebf9a7ff 	bl	390aac <_ZN12EventManager11getInstanceEv>
  526aac:	e28d10c0 	add	r1, sp, #192	; 0xc0
  526ab0:	e3a02001 	mov	r2, #1	; 0x1
  526ab4:	e58db0c4 	str	fp, [sp, #196]
  526ab8:	e58d90c0 	str	r9, [sp, #192]
  526abc:	e58d20c8 	str	r2, [sp, #200]
  526ac0:	e58da0cc 	str	sl, [sp, #204]
  526ac4:	e58d80d0 	str	r8, [sp, #208]
  526ac8:	e58d70d4 	str	r7, [sp, #212]
  526acc:	eb0288f9 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  526ad0:	e59d3014 	ldr	r3, [sp, #20]
  526ad4:	e58d30c0 	str	r3, [sp, #192]
  526ad8:	eafffa05 	b	5252f4 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x794>
  526adc:	ebf99005 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  526ae0:	ebfbf5db 	bl	424254 <_ZNK11CHudManager12isInDriveHudEv>
  526ae4:	e3500000 	cmp	r0, #0	; 0x0
  526ae8:	1afffe71 	bne	5264b4 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1954>
  526aec:	ebf99001 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  526af0:	ebfbf5dd 	bl	42426c <_ZNK11CHudManager10isInFlyHudEv>
  526af4:	e3500000 	cmp	r0, #0	; 0x0
  526af8:	0afff917 	beq	524f5c <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x3fc>
  526afc:	eafffe6c 	b	5264b4 <_ZN10DP_Default15onKeyboardInputERKN3glf13KeyboardEventE+0x1954>
  526b00:	422e6a3a 	.word	0x422e6a3a
  526b04:	00003d84 	.word	0x00003d84
  526b08:	00002f84 	.word	0x00002f84
  526b0c:	00001234 	.word	0x00001234
  526b10:	00002b84 	.word	0x00002b84
  526b14:	0080342c 	.word	0x0080342c
  526b18:	00820be0 	.word	0x00820be0
  526b1c:	00803460 	.word	0x00803460
  526b20:	00803404 	.word	0x00803404
  526b24:	00820c68 	.word	0x00820c68
  526b28:	00803438 	.word	0x00803438
  526b2c:	008033e0 	.word	0x008033e0
  526b30:	00820b94 	.word	0x00820b94
  526b34:	00803414 	.word	0x00803414
  526b38:	00001fc8 	.word	0x00001fc8
  526b3c:	00000b74 	.word	0x00000b74
