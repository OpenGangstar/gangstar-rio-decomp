/* _ZN11CHudManager4loadEv
 * CHudManager::load()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22361
 * Address: 0x004209e4  Size: 0xf94
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 22361
 * Status: analysis listing
 */

004209e4 <_ZN11CHudManager4loadEv>:
  4209e4:	e59f1f1c 	ldr	r1, [pc, #3868]	; 421908 <_ZN11CHudManager4loadEv+0xf24>
  4209e8:	e3a03001 	mov	r3, #1	; 0x1
  4209ec:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4209f0:	e3a02f42 	mov	r2, #264	; 0x108
  4209f4:	e24dd0e4 	sub	sp, sp, #228	; 0xe4
  4209f8:	e1a04000 	mov	r4, r0
  4209fc:	e08f1001 	add	r1, pc, r1
  420a00:	e3a00038 	mov	r0, #56	; 0x38
  420a04:	ebfdae28 	bl	38c2ac <_Z11CustomAllocjPKcii>
  420a08:	e59f1efc 	ldr	r1, [pc, #3836]	; 42190c <_ZN11CHudManager4loadEv+0xf28>
  420a0c:	e59faefc 	ldr	sl, [pc, #3836]	; 421910 <_ZN11CHudManager4loadEv+0xf2c>
  420a10:	e08f1001 	add	r1, pc, r1
  420a14:	e08fa00a 	add	sl, pc, sl
  420a18:	e1a05000 	mov	r5, r0
  420a1c:	eb0725a4 	bl	5ea0b4 <_ZN7ASpriteC1EPKc>
  420a20:	e3a01000 	mov	r1, #0	; 0x0
  420a24:	e1a00005 	mov	r0, r5
  420a28:	e1a02001 	mov	r2, r1
  420a2c:	e5845034 	str	r5, [r4, #52]
  420a30:	eb072bd7 	bl	5eb994 <_ZN7ASprite9MakeImageEij>
  420a34:	e5943034 	ldr	r3, [r4, #52]
  420a38:	e3a02000 	mov	r2, #0	; 0x0
  420a3c:	e5c32025 	strb	r2, [r3, #37]
  420a40:	e5943034 	ldr	r3, [r4, #52]
  420a44:	e5930010 	ldr	r0, [r3, #16]
  420a48:	e1500002 	cmp	r0, r2
  420a4c:	e58d00dc 	str	r0, [sp, #220]
  420a50:	0a000002 	beq	420a60 <_ZN11CHudManager4loadEv+0x7c>
  420a54:	e2800004 	add	r0, r0, #4	; 0x4
  420a58:	e3a01001 	mov	r1, #1	; 0x1
  420a5c:	ebfd9877 	bl	386c40 <__aeabi_uwrite8+0x610>
  420a60:	e28d00dc 	add	r0, sp, #220	; 0xdc
  420a64:	eb071b1e 	bl	5e76e4 <_ZN7ASprite14CreateRendererEN5boost13intrusive_ptrIN6glitch5video8ITextureEEE>
  420a68:	e59d50dc 	ldr	r5, [sp, #220]
  420a6c:	e3550000 	cmp	r5, #0	; 0x0
  420a70:	0a000008 	beq	420a98 <_ZN11CHudManager4loadEv+0xb4>
  420a74:	e2850004 	add	r0, r5, #4	; 0x4
  420a78:	e3a01001 	mov	r1, #1	; 0x1
  420a7c:	ebfd987d 	bl	386c78 <__aeabi_uwrite8+0x648>
  420a80:	e3500000 	cmp	r0, #0	; 0x0
  420a84:	1a0003ad 	bne	421940 <_ZN11CHudManager4loadEv+0xf5c>
  420a88:	e1a00005 	mov	r0, r5
  420a8c:	e5953000 	ldr	r3, [r5]
  420a90:	e1a0e00f 	mov	lr, pc
  420a94:	e593f004 	ldr	pc, [r3, #4]
  420a98:	e59f7e74 	ldr	r7, [pc, #3700]	; 421914 <_ZN11CHudManager4loadEv+0xf30>
  420a9c:	e3a03001 	mov	r3, #1	; 0x1
  420aa0:	e300210e 	movw	r2, #270	; 0x10e
  420aa4:	e3a0009c 	mov	r0, #156	; 0x9c
  420aa8:	e08f7007 	add	r7, pc, r7
  420aac:	e1a05003 	mov	r5, r3
  420ab0:	e1a01007 	mov	r1, r7
  420ab4:	e3a06000 	mov	r6, #0	; 0x0
  420ab8:	ebfdadfb 	bl	38c2ac <_Z11CustomAllocjPKcii>
  420abc:	e5941034 	ldr	r1, [r4, #52]
  420ac0:	e1a02006 	mov	r2, r6
  420ac4:	e1a03005 	mov	r3, r5
  420ac8:	e1a08000 	mov	r8, r0
  420acc:	eb001a80 	bl	4274d4 <_ZN11AnalogStickC1EP7ASpriteii>
  420ad0:	e1a03005 	mov	r3, r5
  420ad4:	e1a01007 	mov	r1, r7
  420ad8:	e5848038 	str	r8, [r4, #56]
  420adc:	e300210f 	movw	r2, #271	; 0x10f
  420ae0:	e3a00084 	mov	r0, #132	; 0x84
  420ae4:	ebfdadf0 	bl	38c2ac <_Z11CustomAllocjPKcii>
  420ae8:	e5941034 	ldr	r1, [r4, #52]
  420aec:	e3a0207c 	mov	r2, #124	; 0x7c
  420af0:	e1a08000 	mov	r8, r0
  420af4:	eb0072e7 	bl	43d698 <_ZN5WheelC1EP7ASpritei>
  420af8:	e1a01007 	mov	r1, r7
  420afc:	e584803c 	str	r8, [r4, #60]
  420b00:	e3002112 	movw	r2, #274	; 0x112
  420b04:	e1a03005 	mov	r3, r5
  420b08:	e3a0007c 	mov	r0, #124	; 0x7c
  420b0c:	ebfdade6 	bl	38c2ac <_Z11CustomAllocjPKcii>
  420b10:	e5941034 	ldr	r1, [r4, #52]
  420b14:	e3a02072 	mov	r2, #114	; 0x72
  420b18:	e3a03002 	mov	r3, #2	; 0x2
  420b1c:	e88d0060 	stm	sp, {r5, r6}
  420b20:	e58d6008 	str	r6, [sp, #8]
  420b24:	e1a08000 	mov	r8, r0
  420b28:	eb006d93 	bl	43c17c <_ZN13VirtualButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEbPFvPvEPFvPKvE>
  420b2c:	e1a01007 	mov	r1, r7
  420b30:	e5848040 	str	r8, [r4, #64]
  420b34:	e3002113 	movw	r2, #275	; 0x113
  420b38:	e1a03005 	mov	r3, r5
  420b3c:	e3a0007c 	mov	r0, #124	; 0x7c
  420b40:	ebfdadd9 	bl	38c2ac <_Z11CustomAllocjPKcii>
  420b44:	e5941034 	ldr	r1, [r4, #52]
  420b48:	e3a02071 	mov	r2, #113	; 0x71
  420b4c:	e1a03006 	mov	r3, r6
  420b50:	e88d0060 	stm	sp, {r5, r6}
  420b54:	e58d6008 	str	r6, [sp, #8]
  420b58:	e1a08000 	mov	r8, r0
  420b5c:	eb006d86 	bl	43c17c <_ZN13VirtualButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEbPFvPvEPFvPKvE>
  420b60:	e1a01007 	mov	r1, r7
  420b64:	e5848044 	str	r8, [r4, #68]
  420b68:	e3a02f45 	mov	r2, #276	; 0x114
  420b6c:	e1a03005 	mov	r3, r5
  420b70:	e3a0007c 	mov	r0, #124	; 0x7c
  420b74:	e2848c01 	add	r8, r4, #256	; 0x100
  420b78:	ebfdadcb 	bl	38c2ac <_Z11CustomAllocjPKcii>
  420b7c:	e5941034 	ldr	r1, [r4, #52]
  420b80:	e3a02073 	mov	r2, #115	; 0x73
  420b84:	e3a03005 	mov	r3, #5	; 0x5
  420b88:	e88d0060 	stm	sp, {r5, r6}
  420b8c:	e58d6008 	str	r6, [sp, #8]
  420b90:	e1a09000 	mov	r9, r0
  420b94:	eb006d78 	bl	43c17c <_ZN13VirtualButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEbPFvPvEPFvPKvE>
  420b98:	e1a01007 	mov	r1, r7
  420b9c:	e5849048 	str	r9, [r4, #72]
  420ba0:	e3002115 	movw	r2, #277	; 0x115
  420ba4:	e1a03005 	mov	r3, r5
  420ba8:	e3a0007c 	mov	r0, #124	; 0x7c
  420bac:	ebfdadbe 	bl	38c2ac <_Z11CustomAllocjPKcii>
  420bb0:	e5941034 	ldr	r1, [r4, #52]
  420bb4:	e3a02074 	mov	r2, #116	; 0x74
  420bb8:	e3a03006 	mov	r3, #6	; 0x6
  420bbc:	e88d0060 	stm	sp, {r5, r6}
  420bc0:	e58d6008 	str	r6, [sp, #8]
  420bc4:	e1a09000 	mov	r9, r0
  420bc8:	eb006d6b 	bl	43c17c <_ZN13VirtualButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEbPFvPvEPFvPKvE>
  420bcc:	e1a01007 	mov	r1, r7
  420bd0:	e584904c 	str	r9, [r4, #76]
  420bd4:	e3002116 	movw	r2, #278	; 0x116
  420bd8:	e1a03005 	mov	r3, r5
  420bdc:	e3a0007c 	mov	r0, #124	; 0x7c
  420be0:	ebfdadb1 	bl	38c2ac <_Z11CustomAllocjPKcii>
  420be4:	e5941034 	ldr	r1, [r4, #52]
  420be8:	e3a020b0 	mov	r2, #176	; 0xb0
  420bec:	e3a03005 	mov	r3, #5	; 0x5
  420bf0:	e88d0060 	stm	sp, {r5, r6}
  420bf4:	e58d6008 	str	r6, [sp, #8]
  420bf8:	e1a09000 	mov	r9, r0
  420bfc:	eb006d5e 	bl	43c17c <_ZN13VirtualButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEbPFvPvEPFvPKvE>
  420c00:	e1a01007 	mov	r1, r7
  420c04:	e5849050 	str	r9, [r4, #80]
  420c08:	e3002117 	movw	r2, #279	; 0x117
  420c0c:	e1a03005 	mov	r3, r5
  420c10:	e3a0007c 	mov	r0, #124	; 0x7c
  420c14:	ebfdada4 	bl	38c2ac <_Z11CustomAllocjPKcii>
  420c18:	e5941034 	ldr	r1, [r4, #52]
  420c1c:	e3a020b1 	mov	r2, #177	; 0xb1
  420c20:	e3a03006 	mov	r3, #6	; 0x6
  420c24:	e88d0060 	stm	sp, {r5, r6}
  420c28:	e58d6008 	str	r6, [sp, #8]
  420c2c:	e1a09000 	mov	r9, r0
  420c30:	eb006d51 	bl	43c17c <_ZN13VirtualButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEbPFvPvEPFvPKvE>
  420c34:	e1a01007 	mov	r1, r7
  420c38:	e5849054 	str	r9, [r4, #84]
  420c3c:	e3002119 	movw	r2, #281	; 0x119
  420c40:	e1a03005 	mov	r3, r5
  420c44:	e3a00098 	mov	r0, #152	; 0x98
  420c48:	ebfdad97 	bl	38c2ac <_Z11CustomAllocjPKcii>
  420c4c:	e5941034 	ldr	r1, [r4, #52]
  420c50:	e3a0206d 	mov	r2, #109	; 0x6d
  420c54:	e3a0306e 	mov	r3, #110	; 0x6e
  420c58:	e58d5000 	str	r5, [sp]
  420c5c:	e1a09000 	mov	r9, r0
  420c60:	eb00639c 	bl	439ad8 <_ZN12SlideControlC1EP7ASpriteiiNS_16SlideControlModeE>
  420c64:	e1a01007 	mov	r1, r7
  420c68:	e5849068 	str	r9, [r4, #104]
  420c6c:	e300211a 	movw	r2, #282	; 0x11a
  420c70:	e1a03005 	mov	r3, r5
  420c74:	e3a00098 	mov	r0, #152	; 0x98
  420c78:	ebfdad8b 	bl	38c2ac <_Z11CustomAllocjPKcii>
  420c7c:	e5941034 	ldr	r1, [r4, #52]
  420c80:	e3a020d1 	mov	r2, #209	; 0xd1
  420c84:	e3a030d2 	mov	r3, #210	; 0xd2
  420c88:	e58d5000 	str	r5, [sp]
  420c8c:	e1a09000 	mov	r9, r0
  420c90:	eb006390 	bl	439ad8 <_ZN12SlideControlC1EP7ASpriteiiNS_16SlideControlModeE>
  420c94:	e1a01007 	mov	r1, r7
  420c98:	e584906c 	str	r9, [r4, #108]
  420c9c:	e300211b 	movw	r2, #283	; 0x11b
  420ca0:	e1a03005 	mov	r3, r5
  420ca4:	e3a00098 	mov	r0, #152	; 0x98
  420ca8:	ebfdad7f 	bl	38c2ac <_Z11CustomAllocjPKcii>
  420cac:	e5941034 	ldr	r1, [r4, #52]
  420cb0:	e3a0206f 	mov	r2, #111	; 0x6f
  420cb4:	e3a03070 	mov	r3, #112	; 0x70
  420cb8:	e58d6000 	str	r6, [sp]
  420cbc:	e1a09000 	mov	r9, r0
  420cc0:	eb006384 	bl	439ad8 <_ZN12SlideControlC1EP7ASpriteiiNS_16SlideControlModeE>
  420cc4:	e1a01007 	mov	r1, r7
  420cc8:	e5849070 	str	r9, [r4, #112]
  420ccc:	e300211d 	movw	r2, #285	; 0x11d
  420cd0:	e1a03005 	mov	r3, r5
  420cd4:	e3a0007c 	mov	r0, #124	; 0x7c
  420cd8:	ebfdad73 	bl	38c2ac <_Z11CustomAllocjPKcii>
  420cdc:	e5941034 	ldr	r1, [r4, #52]
  420ce0:	e3a0206b 	mov	r2, #107	; 0x6b
  420ce4:	e3a03002 	mov	r3, #2	; 0x2
  420ce8:	e88d0060 	stm	sp, {r5, r6}
  420cec:	e58d6008 	str	r6, [sp, #8]
  420cf0:	e1a09000 	mov	r9, r0
  420cf4:	eb006d20 	bl	43c17c <_ZN13VirtualButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEbPFvPvEPFvPKvE>
  420cf8:	e1a01007 	mov	r1, r7
  420cfc:	e5849074 	str	r9, [r4, #116]
  420d00:	e300211e 	movw	r2, #286	; 0x11e
  420d04:	e1a03005 	mov	r3, r5
  420d08:	e3a0007c 	mov	r0, #124	; 0x7c
  420d0c:	ebfdad66 	bl	38c2ac <_Z11CustomAllocjPKcii>
  420d10:	e5941034 	ldr	r1, [r4, #52]
  420d14:	e3a0206c 	mov	r2, #108	; 0x6c
  420d18:	e1a03006 	mov	r3, r6
  420d1c:	e88d0060 	stm	sp, {r5, r6}
  420d20:	e58d6008 	str	r6, [sp, #8]
  420d24:	e1a09000 	mov	r9, r0
  420d28:	eb006d13 	bl	43c17c <_ZN13VirtualButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEbPFvPvEPFvPKvE>
  420d2c:	e1a01007 	mov	r1, r7
  420d30:	e5849078 	str	r9, [r4, #120]
  420d34:	e300211f 	movw	r2, #287	; 0x11f
  420d38:	e1a03005 	mov	r3, r5
  420d3c:	e3a0007c 	mov	r0, #124	; 0x7c
  420d40:	ebfdad59 	bl	38c2ac <_Z11CustomAllocjPKcii>
  420d44:	e5941034 	ldr	r1, [r4, #52]
  420d48:	e3a020af 	mov	r2, #175	; 0xaf
  420d4c:	e3a03002 	mov	r3, #2	; 0x2
  420d50:	e88d0060 	stm	sp, {r5, r6}
  420d54:	e58d6008 	str	r6, [sp, #8]
  420d58:	e1a09000 	mov	r9, r0
  420d5c:	eb006d06 	bl	43c17c <_ZN13VirtualButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEbPFvPvEPFvPKvE>
  420d60:	e1a01007 	mov	r1, r7
  420d64:	e584907c 	str	r9, [r4, #124]
  420d68:	e3a02e12 	mov	r2, #288	; 0x120
  420d6c:	e1a03005 	mov	r3, r5
  420d70:	e3a0007c 	mov	r0, #124	; 0x7c
  420d74:	ebfdad4c 	bl	38c2ac <_Z11CustomAllocjPKcii>
  420d78:	e5941034 	ldr	r1, [r4, #52]
  420d7c:	e3a020ae 	mov	r2, #174	; 0xae
  420d80:	e1a03006 	mov	r3, r6
  420d84:	e88d0060 	stm	sp, {r5, r6}
  420d88:	e58d6008 	str	r6, [sp, #8]
  420d8c:	e1a09000 	mov	r9, r0
  420d90:	eb006cf9 	bl	43c17c <_ZN13VirtualButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEbPFvPvEPFvPKvE>
  420d94:	e1a01007 	mov	r1, r7
  420d98:	e5849080 	str	r9, [r4, #128]
  420d9c:	e3002121 	movw	r2, #289	; 0x121
  420da0:	e1a03005 	mov	r3, r5
  420da4:	e3a0007c 	mov	r0, #124	; 0x7c
  420da8:	ebfdad3f 	bl	38c2ac <_Z11CustomAllocjPKcii>
  420dac:	e5941034 	ldr	r1, [r4, #52]
  420db0:	e3a020c8 	mov	r2, #200	; 0xc8
  420db4:	e3a0301a 	mov	r3, #26	; 0x1a
  420db8:	e88d0060 	stm	sp, {r5, r6}
  420dbc:	e58d6008 	str	r6, [sp, #8]
  420dc0:	e1a09000 	mov	r9, r0
  420dc4:	eb006cec 	bl	43c17c <_ZN13VirtualButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEbPFvPvEPFvPKvE>
  420dc8:	e1a01007 	mov	r1, r7
  420dcc:	e58490a0 	str	r9, [r4, #160]
  420dd0:	e3002123 	movw	r2, #291	; 0x123
  420dd4:	e1a03005 	mov	r3, r5
  420dd8:	e3a0007c 	mov	r0, #124	; 0x7c
  420ddc:	ebfdad32 	bl	38c2ac <_Z11CustomAllocjPKcii>
  420de0:	e5941034 	ldr	r1, [r4, #52]
  420de4:	e3a020b3 	mov	r2, #179	; 0xb3
  420de8:	e3a03014 	mov	r3, #20	; 0x14
  420dec:	e88d0060 	stm	sp, {r5, r6}
  420df0:	e58d6008 	str	r6, [sp, #8]
  420df4:	e1a09000 	mov	r9, r0
  420df8:	eb006cdf 	bl	43c17c <_ZN13VirtualButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEbPFvPvEPFvPKvE>
  420dfc:	e1a01007 	mov	r1, r7
  420e00:	e5849084 	str	r9, [r4, #132]
  420e04:	e3a02f49 	mov	r2, #292	; 0x124
  420e08:	e1a03005 	mov	r3, r5
  420e0c:	e3a0007c 	mov	r0, #124	; 0x7c
  420e10:	ebfdad25 	bl	38c2ac <_Z11CustomAllocjPKcii>
  420e14:	e5941034 	ldr	r1, [r4, #52]
  420e18:	e3a02003 	mov	r2, #3	; 0x3
  420e1c:	e3a03019 	mov	r3, #25	; 0x19
  420e20:	e88d0060 	stm	sp, {r5, r6}
  420e24:	e58d6008 	str	r6, [sp, #8]
  420e28:	e1a09000 	mov	r9, r0
  420e2c:	eb006cd2 	bl	43c17c <_ZN13VirtualButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEbPFvPvEPFvPKvE>
  420e30:	e1a01007 	mov	r1, r7
  420e34:	e5849098 	str	r9, [r4, #152]
  420e38:	e3002125 	movw	r2, #293	; 0x125
  420e3c:	e1a03005 	mov	r3, r5
  420e40:	e3a0009c 	mov	r0, #156	; 0x9c
  420e44:	ebfdad18 	bl	38c2ac <_Z11CustomAllocjPKcii>
  420e48:	e5941034 	ldr	r1, [r4, #52]
  420e4c:	e3a020c4 	mov	r2, #196	; 0xc4
  420e50:	e3a030c5 	mov	r3, #197	; 0xc5
  420e54:	e3a0c0c6 	mov	ip, #198	; 0xc6
  420e58:	e58d5008 	str	r5, [sp, #8]
  420e5c:	e58dc000 	str	ip, [sp]
  420e60:	e3a0c01a 	mov	ip, #26	; 0x1a
  420e64:	e58dc004 	str	ip, [sp, #4]
  420e68:	e1a09000 	mov	r9, r0
  420e6c:	eb0068c7 	bl	43b190 <_ZN12SprintButtonC1EP7ASpriteiiiN9EvVButton10ButtonType4TypeEb>
  420e70:	e1a01007 	mov	r1, r7
  420e74:	e584909c 	str	r9, [r4, #156]
  420e78:	e3a02f4a 	mov	r2, #296	; 0x128
  420e7c:	e1a03005 	mov	r3, r5
  420e80:	e3a0007c 	mov	r0, #124	; 0x7c
  420e84:	ebfdad08 	bl	38c2ac <_Z11CustomAllocjPKcii>
  420e88:	e5941034 	ldr	r1, [r4, #52]
  420e8c:	e3a020c7 	mov	r2, #199	; 0xc7
  420e90:	e3a03015 	mov	r3, #21	; 0x15
  420e94:	e88d0060 	stm	sp, {r5, r6}
  420e98:	e58d6008 	str	r6, [sp, #8]
  420e9c:	e1a09000 	mov	r9, r0
  420ea0:	eb006cb5 	bl	43c17c <_ZN13VirtualButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEbPFvPvEPFvPKvE>
  420ea4:	e1a01007 	mov	r1, r7
  420ea8:	e5849088 	str	r9, [r4, #136]
  420eac:	e300212a 	movw	r2, #298	; 0x12a
  420eb0:	e1a03005 	mov	r3, r5
  420eb4:	e3a0007c 	mov	r0, #124	; 0x7c
  420eb8:	ebfdacfb 	bl	38c2ac <_Z11CustomAllocjPKcii>
  420ebc:	e59f1a54 	ldr	r1, [pc, #2644]	; 421918 <_ZN11CHudManager4loadEv+0xf34>
  420ec0:	e594b034 	ldr	fp, [r4, #52]
  420ec4:	e3a020d3 	mov	r2, #211	; 0xd3
  420ec8:	e3a03016 	mov	r3, #22	; 0x16
  420ecc:	e58d5000 	str	r5, [sp]
  420ed0:	e79ac001 	ldr	ip, [sl, r1]
  420ed4:	e59f1a40 	ldr	r1, [pc, #2624]	; 42191c <_ZN11CHudManager4loadEv+0xf38>
  420ed8:	e58dc004 	str	ip, [sp, #4]
  420edc:	e79ae001 	ldr	lr, [sl, r1]
  420ee0:	e1a0100b 	mov	r1, fp
  420ee4:	e58de008 	str	lr, [sp, #8]
  420ee8:	e1a09000 	mov	r9, r0
  420eec:	eb006ca2 	bl	43c17c <_ZN13VirtualButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEbPFvPvEPFvPKvE>
  420ef0:	e1a01007 	mov	r1, r7
  420ef4:	e584908c 	str	r9, [r4, #140]
  420ef8:	e3a02f4b 	mov	r2, #300	; 0x12c
  420efc:	e1a03005 	mov	r3, r5
  420f00:	e3a0007c 	mov	r0, #124	; 0x7c
  420f04:	ebfdace8 	bl	38c2ac <_Z11CustomAllocjPKcii>
  420f08:	e59f1a10 	ldr	r1, [pc, #2576]	; 421920 <_ZN11CHudManager4loadEv+0xf3c>
  420f0c:	e594b034 	ldr	fp, [r4, #52]
  420f10:	e3a020db 	mov	r2, #219	; 0xdb
  420f14:	e3a03017 	mov	r3, #23	; 0x17
  420f18:	e58d5000 	str	r5, [sp]
  420f1c:	e79ac001 	ldr	ip, [sl, r1]
  420f20:	e59f19fc 	ldr	r1, [pc, #2556]	; 421924 <_ZN11CHudManager4loadEv+0xf40>
  420f24:	e58dc004 	str	ip, [sp, #4]
  420f28:	e79ae001 	ldr	lr, [sl, r1]
  420f2c:	e1a0100b 	mov	r1, fp
  420f30:	e58de008 	str	lr, [sp, #8]
  420f34:	e1a09000 	mov	r9, r0
  420f38:	eb006c8f 	bl	43c17c <_ZN13VirtualButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEbPFvPvEPFvPKvE>
  420f3c:	e1a01007 	mov	r1, r7
  420f40:	e5849090 	str	r9, [r4, #144]
  420f44:	e300212e 	movw	r2, #302	; 0x12e
  420f48:	e1a03005 	mov	r3, r5
  420f4c:	e3a0007c 	mov	r0, #124	; 0x7c
  420f50:	ebfdacd5 	bl	38c2ac <_Z11CustomAllocjPKcii>
  420f54:	e59f19cc 	ldr	r1, [pc, #2508]	; 421928 <_ZN11CHudManager4loadEv+0xf44>
  420f58:	e594b034 	ldr	fp, [r4, #52]
  420f5c:	e3a020dc 	mov	r2, #220	; 0xdc
  420f60:	e3a03018 	mov	r3, #24	; 0x18
  420f64:	e58d5000 	str	r5, [sp]
  420f68:	e79ae001 	ldr	lr, [sl, r1]
  420f6c:	e59f19b8 	ldr	r1, [pc, #2488]	; 42192c <_ZN11CHudManager4loadEv+0xf48>
  420f70:	e58de004 	str	lr, [sp, #4]
  420f74:	e79ac001 	ldr	ip, [sl, r1]
  420f78:	e1a0100b 	mov	r1, fp
  420f7c:	e58dc008 	str	ip, [sp, #8]
  420f80:	e1a09000 	mov	r9, r0
  420f84:	eb006c7c 	bl	43c17c <_ZN13VirtualButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEbPFvPvEPFvPKvE>
  420f88:	e1a01007 	mov	r1, r7
  420f8c:	e3a02e13 	mov	r2, #304	; 0x130
  420f90:	e1a03005 	mov	r3, r5
  420f94:	e5849094 	str	r9, [r4, #148]
  420f98:	e3a0007c 	mov	r0, #124	; 0x7c
  420f9c:	ebfdacc2 	bl	38c2ac <_Z11CustomAllocjPKcii>
  420fa0:	e5941034 	ldr	r1, [r4, #52]
  420fa4:	e3a02078 	mov	r2, #120	; 0x78
  420fa8:	e3a03004 	mov	r3, #4	; 0x4
  420fac:	e88d0060 	stm	sp, {r5, r6}
  420fb0:	e58d6008 	str	r6, [sp, #8]
  420fb4:	e1a0a000 	mov	sl, r0
  420fb8:	eb006c6f 	bl	43c17c <_ZN13VirtualButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEbPFvPvEPFvPKvE>
  420fbc:	e1a01007 	mov	r1, r7
  420fc0:	e584a060 	str	sl, [r4, #96]
  420fc4:	e3002132 	movw	r2, #306	; 0x132
  420fc8:	e1a03005 	mov	r3, r5
  420fcc:	e3a0007c 	mov	r0, #124	; 0x7c
  420fd0:	ebfdacb5 	bl	38c2ac <_Z11CustomAllocjPKcii>
  420fd4:	e3a02002 	mov	r2, #2	; 0x2
  420fd8:	e5941034 	ldr	r1, [r4, #52]
  420fdc:	e1a03002 	mov	r3, r2
  420fe0:	e88d0060 	stm	sp, {r5, r6}
  420fe4:	e58d6008 	str	r6, [sp, #8]
  420fe8:	e1a0a000 	mov	sl, r0
  420fec:	eb006c62 	bl	43c17c <_ZN13VirtualButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEbPFvPvEPFvPKvE>
  420ff0:	e1a01007 	mov	r1, r7
  420ff4:	e584a058 	str	sl, [r4, #88]
  420ff8:	e3002133 	movw	r2, #307	; 0x133
  420ffc:	e1a03005 	mov	r3, r5
  421000:	e3a0007c 	mov	r0, #124	; 0x7c
  421004:	ebfdaca8 	bl	38c2ac <_Z11CustomAllocjPKcii>
  421008:	e5941034 	ldr	r1, [r4, #52]
  42100c:	e3a02078 	mov	r2, #120	; 0x78
  421010:	e3a03003 	mov	r3, #3	; 0x3
  421014:	e88d0060 	stm	sp, {r5, r6}
  421018:	e58d6008 	str	r6, [sp, #8]
  42101c:	e1a0a000 	mov	sl, r0
  421020:	eb006c55 	bl	43c17c <_ZN13VirtualButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEbPFvPvEPFvPKvE>
  421024:	e1a01007 	mov	r1, r7
  421028:	e584a05c 	str	sl, [r4, #92]
  42102c:	e3a02f4d 	mov	r2, #308	; 0x134
  421030:	e1a03005 	mov	r3, r5
  421034:	e3a0007c 	mov	r0, #124	; 0x7c
  421038:	ebfdac9b 	bl	38c2ac <_Z11CustomAllocjPKcii>
  42103c:	e5941034 	ldr	r1, [r4, #52]
  421040:	e3a02004 	mov	r2, #4	; 0x4
  421044:	e1a03006 	mov	r3, r6
  421048:	e88d0060 	stm	sp, {r5, r6}
  42104c:	e58d6008 	str	r6, [sp, #8]
  421050:	e1a0a000 	mov	sl, r0
  421054:	eb006c48 	bl	43c17c <_ZN13VirtualButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEbPFvPvEPFvPKvE>
  421058:	e1a01007 	mov	r1, r7
  42105c:	e584a064 	str	sl, [r4, #100]
  421060:	e3002135 	movw	r2, #309	; 0x135
  421064:	e1a03005 	mov	r3, r5
  421068:	e3a0007c 	mov	r0, #124	; 0x7c
  42106c:	ebfdac8e 	bl	38c2ac <_Z11CustomAllocjPKcii>
  421070:	e5941034 	ldr	r1, [r4, #52]
  421074:	e3a02078 	mov	r2, #120	; 0x78
  421078:	e3a0301c 	mov	r3, #28	; 0x1c
  42107c:	e88d0060 	stm	sp, {r5, r6}
  421080:	e58d6008 	str	r6, [sp, #8]
  421084:	e1a0a000 	mov	sl, r0
  421088:	eb006c3b 	bl	43c17c <_ZN13VirtualButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEbPFvPvEPFvPKvE>
  42108c:	e1a01007 	mov	r1, r7
  421090:	e584a0c0 	str	sl, [r4, #192]
  421094:	e3002139 	movw	r2, #313	; 0x139
  421098:	e1a03005 	mov	r3, r5
  42109c:	e3a00080 	mov	r0, #128	; 0x80
  4210a0:	ebfdac81 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4210a4:	e5941034 	ldr	r1, [r4, #52]
  4210a8:	e3a0201c 	mov	r2, #28	; 0x1c
  4210ac:	e3a03013 	mov	r3, #19	; 0x13
  4210b0:	e58d6000 	str	r6, [sp]
  4210b4:	e1a0a000 	mov	sl, r0
  4210b8:	eb001b85 	bl	427ed4 <_ZN14AnimatedButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEb>
  4210bc:	e1a01007 	mov	r1, r7
  4210c0:	e584a0c4 	str	sl, [r4, #196]
  4210c4:	e300213b 	movw	r2, #315	; 0x13b
  4210c8:	e1a03005 	mov	r3, r5
  4210cc:	e3a000d0 	mov	r0, #208	; 0xd0
  4210d0:	ebfdac75 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4210d4:	e5941034 	ldr	r1, [r4, #52]
  4210d8:	e3a020e6 	mov	r2, #230	; 0xe6
  4210dc:	e3a030e7 	mov	r3, #231	; 0xe7
  4210e0:	e3a0c0e9 	mov	ip, #233	; 0xe9
  4210e4:	e58dc000 	str	ip, [sp]
  4210e8:	e3a0c0e8 	mov	ip, #232	; 0xe8
  4210ec:	e58dc004 	str	ip, [sp, #4]
  4210f0:	e1a0a000 	mov	sl, r0
  4210f4:	eb001810 	bl	42713c <_ZN13AbsorbtionBarC1EP7ASpriteiiii>
  4210f8:	e1a01007 	mov	r1, r7
  4210fc:	e584a0d0 	str	sl, [r4, #208]
  421100:	e3a02d05 	mov	r2, #320	; 0x140
  421104:	e1a03005 	mov	r3, r5
  421108:	e3a000b8 	mov	r0, #184	; 0xb8
  42110c:	ebfdac66 	bl	38c2ac <_Z11CustomAllocjPKcii>
  421110:	e5941034 	ldr	r1, [r4, #52]
  421114:	e3a02008 	mov	r2, #8	; 0x8
  421118:	e3a03009 	mov	r3, #9	; 0x9
  42111c:	e3a0c00a 	mov	ip, #10	; 0xa
  421120:	e58dc000 	str	ip, [sp]
  421124:	e3a0c028 	mov	ip, #40	; 0x28
  421128:	e58dc004 	str	ip, [sp, #4]
  42112c:	e1a0a000 	mov	sl, r0
  421130:	eb004d3d 	bl	43462c <_ZN7MiniMapC1EP7ASpriteiiii>
  421134:	e1a01007 	mov	r1, r7
  421138:	e584a0c8 	str	sl, [r4, #200]
  42113c:	e3002145 	movw	r2, #325	; 0x145
  421140:	e1a03005 	mov	r3, r5
  421144:	e3a000d0 	mov	r0, #208	; 0xd0
  421148:	ebfdac57 	bl	38c2ac <_Z11CustomAllocjPKcii>
  42114c:	e5941034 	ldr	r1, [r4, #52]
  421150:	e3a02029 	mov	r2, #41	; 0x29
  421154:	e3a0302b 	mov	r3, #43	; 0x2b
  421158:	e3a0c02c 	mov	ip, #44	; 0x2c
  42115c:	e58dc000 	str	ip, [sp]
  421160:	e3a0c02a 	mov	ip, #42	; 0x2a
  421164:	e58dc004 	str	ip, [sp, #4]
  421168:	e1a0a000 	mov	sl, r0
  42116c:	eb004250 	bl	431ab4 <_ZN9HealthBarC1EP7ASpriteiiii>
  421170:	e1a01007 	mov	r1, r7
  421174:	e584a0cc 	str	sl, [r4, #204]
  421178:	e300214a 	movw	r2, #330	; 0x14a
  42117c:	e1a03005 	mov	r3, r5
  421180:	e3a000d0 	mov	r0, #208	; 0xd0
  421184:	ebfdac48 	bl	38c2ac <_Z11CustomAllocjPKcii>
  421188:	e5941034 	ldr	r1, [r4, #52]
  42118c:	e3a0202d 	mov	r2, #45	; 0x2d
  421190:	e3a0302e 	mov	r3, #46	; 0x2e
  421194:	e3a0c030 	mov	ip, #48	; 0x30
  421198:	e58dc000 	str	ip, [sp]
  42119c:	e3a0c02f 	mov	ip, #47	; 0x2f
  4211a0:	e58dc004 	str	ip, [sp, #4]
  4211a4:	e1a0a000 	mov	sl, r0
  4211a8:	eb001bdc 	bl	428120 <_ZN8ArmorBarC1EP7ASpriteiiii>
  4211ac:	e1a01007 	mov	r1, r7
  4211b0:	e584a0d4 	str	sl, [r4, #212]
  4211b4:	e300214f 	movw	r2, #335	; 0x14f
  4211b8:	e1a03005 	mov	r3, r5
  4211bc:	e3a000d0 	mov	r0, #208	; 0xd0
  4211c0:	ebfdac39 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4211c4:	e5941034 	ldr	r1, [r4, #52]
  4211c8:	e3a02079 	mov	r2, #121	; 0x79
  4211cc:	e3a0307a 	mov	r3, #122	; 0x7a
  4211d0:	e3a0c07b 	mov	ip, #123	; 0x7b
  4211d4:	e58dc000 	str	ip, [sp]
  4211d8:	e1a0a000 	mov	sl, r0
  4211dc:	eb001d15 	bl	428638 <_ZN6CarBarC1EP7ASpriteiii>
  4211e0:	e1a01007 	mov	r1, r7
  4211e4:	e584a0d8 	str	sl, [r4, #216]
  4211e8:	e3002153 	movw	r2, #339	; 0x153
  4211ec:	e1a03005 	mov	r3, r5
  4211f0:	e3a000d0 	mov	r0, #208	; 0xd0
  4211f4:	ebfdac2c 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4211f8:	e5941034 	ldr	r1, [r4, #52]
  4211fc:	e3a020c2 	mov	r2, #194	; 0xc2
  421200:	e3a030c3 	mov	r3, #195	; 0xc3
  421204:	e3e0c000 	mvn	ip, #0	; 0x0
  421208:	e58dc000 	str	ip, [sp]
  42120c:	e1a0a000 	mov	sl, r0
  421210:	eb006a96 	bl	43bc70 <_ZN8ThrowBarC1EP7ASpriteiii>
  421214:	e1a01007 	mov	r1, r7
  421218:	e584a0dc 	str	sl, [r4, #220]
  42121c:	e3a02f56 	mov	r2, #344	; 0x158
  421220:	e1a03005 	mov	r3, r5
  421224:	e3a000d8 	mov	r0, #216	; 0xd8
  421228:	ebfdac1f 	bl	38c2ac <_Z11CustomAllocjPKcii>
  42122c:	e5941034 	ldr	r1, [r4, #52]
  421230:	e3a0209b 	mov	r2, #155	; 0x9b
  421234:	e3a0309c 	mov	r3, #156	; 0x9c
  421238:	e3a0c09e 	mov	ip, #158	; 0x9e
  42123c:	e58dc000 	str	ip, [sp]
  421240:	e3a0c076 	mov	ip, #118	; 0x76
  421244:	e58dc004 	str	ip, [sp, #4]
  421248:	e3a0c0b2 	mov	ip, #178	; 0xb2
  42124c:	e58dc008 	str	ip, [sp, #8]
  421250:	e1a0a000 	mov	sl, r0
  421254:	eb0068c1 	bl	43b560 <_ZN8SpyGaugeC1EP7ASpriteiiiii>
  421258:	e1a01007 	mov	r1, r7
  42125c:	e584a0e0 	str	sl, [r4, #224]
  421260:	e300215e 	movw	r2, #350	; 0x15e
  421264:	e1a03005 	mov	r3, r5
  421268:	e3a000a4 	mov	r0, #164	; 0xa4
  42126c:	ebfdac0e 	bl	38c2ac <_Z11CustomAllocjPKcii>
  421270:	e5941034 	ldr	r1, [r4, #52]
  421274:	e3a020ce 	mov	r2, #206	; 0xce
  421278:	e3013388 	movw	r3, #5000	; 0x1388
  42127c:	e3a0cf7d 	mov	ip, #500	; 0x1f4
  421280:	e58d6004 	str	r6, [sp, #4]
  421284:	e58dc000 	str	ip, [sp]
  421288:	e1a0a000 	mov	sl, r0
  42128c:	eb001dde 	bl	428a0c <_ZN4CashC1EP7ASpriteiiii>
  421290:	e1a01007 	mov	r1, r7
  421294:	e584a0e4 	str	sl, [r4, #228]
  421298:	e3002161 	movw	r2, #353	; 0x161
  42129c:	e1a03005 	mov	r3, r5
  4212a0:	e3a0007c 	mov	r0, #124	; 0x7c
  4212a4:	ebfdac00 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4212a8:	e5941034 	ldr	r1, [r4, #52]
  4212ac:	e3a020ce 	mov	r2, #206	; 0xce
  4212b0:	e3a0301d 	mov	r3, #29	; 0x1d
  4212b4:	e88d0060 	stm	sp, {r5, r6}
  4212b8:	e58d6008 	str	r6, [sp, #8]
  4212bc:	e1a0a000 	mov	sl, r0
  4212c0:	eb006bad 	bl	43c17c <_ZN13VirtualButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEbPFvPvEPFvPKvE>
  4212c4:	e584a0ec 	str	sl, [r4, #236]
  4212c8:	e1a0000a 	mov	r0, sl
  4212cc:	e59a3000 	ldr	r3, [sl]
  4212d0:	e1a0e00f 	mov	lr, pc
  4212d4:	e593f014 	ldr	pc, [r3, #20]
  4212d8:	e1a01007 	mov	r1, r7
  4212dc:	e3a02f59 	mov	r2, #356	; 0x164
  4212e0:	e1a03005 	mov	r3, r5
  4212e4:	e3a000a4 	mov	r0, #164	; 0xa4
  4212e8:	ebfdabef 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4212ec:	e5941034 	ldr	r1, [r4, #52]
  4212f0:	e3a020cd 	mov	r2, #205	; 0xcd
  4212f4:	e3003bb8 	movw	r3, #3000	; 0xbb8
  4212f8:	e3a0cf7d 	mov	ip, #500	; 0x1f4
  4212fc:	e58d6004 	str	r6, [sp, #4]
  421300:	e58dc000 	str	ip, [sp]
  421304:	e1a0a000 	mov	sl, r0
  421308:	eb001dbf 	bl	428a0c <_ZN4CashC1EP7ASpriteiiii>
  42130c:	e1a0000a 	mov	r0, sl
  421310:	e584a0e8 	str	sl, [r4, #232]
  421314:	e1a01005 	mov	r1, r5
  421318:	eb00465b 	bl	432c8c <_ZN10HudElement4lockEb>
  42131c:	e1a01007 	mov	r1, r7
  421320:	e3a02f5a 	mov	r2, #360	; 0x168
  421324:	e1a03005 	mov	r3, r5
  421328:	e3a00078 	mov	r0, #120	; 0x78
  42132c:	ebfdabde 	bl	38c2ac <_Z11CustomAllocjPKcii>
  421330:	e5941034 	ldr	r1, [r4, #52]
  421334:	e3a02031 	mov	r2, #49	; 0x31
  421338:	e3a03032 	mov	r3, #50	; 0x32
  42133c:	e1a0a000 	mov	sl, r0
  421340:	eb006ce9 	bl	43c6ec <_ZN11WantedMeterC1EP7ASpriteii>
  421344:	e584a0f0 	str	sl, [r4, #240]
  421348:	e1a03005 	mov	r3, r5
  42134c:	e1a01007 	mov	r1, r7
  421350:	e3002172 	movw	r2, #370	; 0x172
  421354:	e3a00e13 	mov	r0, #304	; 0x130
  421358:	e3a0c0a0 	mov	ip, #160	; 0xa0
  42135c:	e58dc014 	str	ip, [sp, #20]
  421360:	e3a0c09f 	mov	ip, #159	; 0x9f
  421364:	e58dc010 	str	ip, [sp, #16]
  421368:	e3a0c0a1 	mov	ip, #161	; 0xa1
  42136c:	e58dc018 	str	ip, [sp, #24]
  421370:	e3a0c0a2 	mov	ip, #162	; 0xa2
  421374:	e58dc01c 	str	ip, [sp, #28]
  421378:	e3a0c0a3 	mov	ip, #163	; 0xa3
  42137c:	e58dc024 	str	ip, [sp, #36]
  421380:	e3a0c0a4 	mov	ip, #164	; 0xa4
  421384:	e58dc020 	str	ip, [sp, #32]
  421388:	e3a0c0a5 	mov	ip, #165	; 0xa5
  42138c:	e58dc028 	str	ip, [sp, #40]
  421390:	ebfdabc5 	bl	38c2ac <_Z11CustomAllocjPKcii>
  421394:	e5941034 	ldr	r1, [r4, #52]
  421398:	e28d2010 	add	r2, sp, #16	; 0x10
  42139c:	e1a0a000 	mov	sl, r0
  4213a0:	eb005610 	bl	436be8 <_ZN5RadioC1EP7ASpritePKi>
  4213a4:	e1a01007 	mov	r1, r7
  4213a8:	e584a0a4 	str	sl, [r4, #164]
  4213ac:	e3a02f5d 	mov	r2, #372	; 0x174
  4213b0:	e1a03005 	mov	r3, r5
  4213b4:	e3a000d0 	mov	r0, #208	; 0xd0
  4213b8:	ebfdabbb 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4213bc:	e5941034 	ldr	r1, [r4, #52]
  4213c0:	e3a02005 	mov	r2, #5	; 0x5
  4213c4:	e3a030cf 	mov	r3, #207	; 0xcf
  4213c8:	e3a0c006 	mov	ip, #6	; 0x6
  4213cc:	e58dc000 	str	ip, [sp]
  4213d0:	e1a0a000 	mov	sl, r0
  4213d4:	eb006df3 	bl	43cba8 <_ZN14WeaponSelectorC1EP7ASpriteiii>
  4213d8:	e1a01007 	mov	r1, r7
  4213dc:	e584a0f8 	str	sl, [r4, #248]
  4213e0:	e3002175 	movw	r2, #373	; 0x175
  4213e4:	e1a03005 	mov	r3, r5
  4213e8:	e3a000c8 	mov	r0, #200	; 0xc8
  4213ec:	ebfdabae 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4213f0:	e5941034 	ldr	r1, [r4, #52]
  4213f4:	e3a020de 	mov	r2, #222	; 0xde
  4213f8:	e3a030e1 	mov	r3, #225	; 0xe1
  4213fc:	e3a0c0df 	mov	ip, #223	; 0xdf
  421400:	e58dc000 	str	ip, [sp]
  421404:	e1a0a000 	mov	sl, r0
  421408:	eb0020d4 	bl	429760 <_ZN18ConsumableSelectorC1EP7ASpriteiii>
  42140c:	e1a03005 	mov	r3, r5
  421410:	e1a01007 	mov	r1, r7
  421414:	e584a0fc 	str	sl, [r4, #252]
  421418:	e3002177 	movw	r2, #375	; 0x177
  42141c:	e3a00088 	mov	r0, #136	; 0x88
  421420:	ebfdaba1 	bl	38c2ac <_Z11CustomAllocjPKcii>
  421424:	e5941034 	ldr	r1, [r4, #52]
  421428:	e3a020c9 	mov	r2, #201	; 0xc9
  42142c:	e1a0a000 	mov	sl, r0
  421430:	eb00428a 	bl	431e60 <_ZN10HitWarningC1EP7ASpritei>
  421434:	e1a01007 	mov	r1, r7
  421438:	e584a0f4 	str	sl, [r4, #244]
  42143c:	e3002179 	movw	r2, #377	; 0x179
  421440:	e1a03005 	mov	r3, r5
  421444:	e3a00068 	mov	r0, #104	; 0x68
  421448:	ebfdab97 	bl	38c2ac <_Z11CustomAllocjPKcii>
  42144c:	e5941034 	ldr	r1, [r4, #52]
  421450:	e3a02097 	mov	r2, #151	; 0x97
  421454:	e1a03006 	mov	r3, r6
  421458:	e1a0a000 	mov	sl, r0
  42145c:	eb0043ae 	bl	43231c <_ZN10HudElementC1EP7ASpriteib>
  421460:	e1a01007 	mov	r1, r7
  421464:	e584a0ac 	str	sl, [r4, #172]
  421468:	e300217a 	movw	r2, #378	; 0x17a
  42146c:	e1a03005 	mov	r3, r5
  421470:	e3a0007c 	mov	r0, #124	; 0x7c
  421474:	ebfdab8c 	bl	38c2ac <_Z11CustomAllocjPKcii>
  421478:	e5941034 	ldr	r1, [r4, #52]
  42147c:	e3a0209a 	mov	r2, #154	; 0x9a
  421480:	e3a03012 	mov	r3, #18	; 0x12
  421484:	e88d0060 	stm	sp, {r5, r6}
  421488:	e58d6008 	str	r6, [sp, #8]
  42148c:	e1a0a000 	mov	sl, r0
  421490:	eb006b39 	bl	43c17c <_ZN13VirtualButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEbPFvPvEPFvPKvE>
  421494:	e1a01007 	mov	r1, r7
  421498:	e584a0b4 	str	sl, [r4, #180]
  42149c:	e300217b 	movw	r2, #379	; 0x17b
  4214a0:	e1a03005 	mov	r3, r5
  4214a4:	e3a0007c 	mov	r0, #124	; 0x7c
  4214a8:	ebfdab7f 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4214ac:	e5941034 	ldr	r1, [r4, #52]
  4214b0:	e3a02099 	mov	r2, #153	; 0x99
  4214b4:	e1a03006 	mov	r3, r6
  4214b8:	e88d0060 	stm	sp, {r5, r6}
  4214bc:	e58d6008 	str	r6, [sp, #8]
  4214c0:	e1a0a000 	mov	sl, r0
  4214c4:	eb006b2c 	bl	43c17c <_ZN13VirtualButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEbPFvPvEPFvPKvE>
  4214c8:	e1a03005 	mov	r3, r5
  4214cc:	e1a01007 	mov	r1, r7
  4214d0:	e584a0b8 	str	sl, [r4, #184]
  4214d4:	e3a02f5f 	mov	r2, #380	; 0x17c
  4214d8:	e3a00070 	mov	r0, #112	; 0x70
  4214dc:	ebfdab72 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4214e0:	e5941034 	ldr	r1, [r4, #52]
  4214e4:	e3a02098 	mov	r2, #152	; 0x98
  4214e8:	e1a0a000 	mov	sl, r0
  4214ec:	eb001bc5 	bl	428408 <_ZN10BackgroundC1EP7ASpritei>
  4214f0:	e3a01000 	mov	r1, #0	; 0x0
  4214f4:	e3003000 	movw	r3, #0	; 0x0
  4214f8:	e59400ac 	ldr	r0, [r4, #172]
  4214fc:	e1a02001 	mov	r2, r1
  421500:	e584a0b0 	str	sl, [r4, #176]
  421504:	e34434a0 	movt	r3, #17568	; 0x44a0
  421508:	eddf7afd 	flds	s15, [pc, #1012]
  42150c:	edcd7a00 	fsts	s15, [sp]
  421510:	eb0043db 	bl	432484 <_ZN10HudElement13SetElemRegionEffff>
  421514:	e1a01007 	mov	r1, r7
  421518:	e3002185 	movw	r2, #389	; 0x185
  42151c:	e1a03005 	mov	r3, r5
  421520:	e3a00080 	mov	r0, #128	; 0x80
  421524:	ebfdab60 	bl	38c2ac <_Z11CustomAllocjPKcii>
  421528:	e5941034 	ldr	r1, [r4, #52]
  42152c:	e3a0202e 	mov	r2, #46	; 0x2e
  421530:	e3a0301b 	mov	r3, #27	; 0x1b
  421534:	e58d6000 	str	r6, [sp]
  421538:	e1a0a000 	mov	sl, r0
  42153c:	eb001a64 	bl	427ed4 <_ZN14AnimatedButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEb>
  421540:	e1a01007 	mov	r1, r7
  421544:	e3002187 	movw	r2, #391	; 0x187
  421548:	e1a03005 	mov	r3, r5
  42154c:	e584a0a8 	str	sl, [r4, #168]
  421550:	e3a000a0 	mov	r0, #160	; 0xa0
  421554:	ebfdab54 	bl	38c2ac <_Z11CustomAllocjPKcii>
  421558:	e1a07000 	mov	r7, r0
  42155c:	eb0058fe 	bl	43795c <_ZN9HudScreenC1Ev>
  421560:	e59430c4 	ldr	r3, [r4, #196]
  421564:	e3a02002 	mov	r2, #2	; 0x2
  421568:	e58470bc 	str	r7, [r4, #188]
  42156c:	e28d10e0 	add	r1, sp, #224	; 0xe0
  421570:	e1a00008 	mov	r0, r8
  421574:	e5836008 	str	r6, [r3, #8]
  421578:	e59430c8 	ldr	r3, [r4, #200]
  42157c:	e5832008 	str	r2, [r3, #8]
  421580:	e59430f0 	ldr	r3, [r4, #240]
  421584:	e5835008 	str	r5, [r3, #8]
  421588:	e59430e4 	ldr	r3, [r4, #228]
  42158c:	e5835008 	str	r5, [r3, #8]
  421590:	e59430e8 	ldr	r3, [r4, #232]
  421594:	e5835008 	str	r5, [r3, #8]
  421598:	e59430ac 	ldr	r3, [r4, #172]
  42159c:	e5835008 	str	r5, [r3, #8]
  4215a0:	e59430c8 	ldr	r3, [r4, #200]
  4215a4:	e5213008 	str	r3, [r1, #-8]!
  4215a8:	eb00c4b3 	bl	45287c <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE9push_backERKS1_>
  4215ac:	e1a00008 	mov	r0, r8
  4215b0:	e28410ac 	add	r1, r4, #172	; 0xac
  4215b4:	eb00c4b0 	bl	45287c <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE9push_backERKS1_>
  4215b8:	e59430b0 	ldr	r3, [r4, #176]
  4215bc:	e28d10e0 	add	r1, sp, #224	; 0xe0
  4215c0:	e1a00008 	mov	r0, r8
  4215c4:	e521300c 	str	r3, [r1, #-12]!
  4215c8:	eb00c4ab 	bl	45287c <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE9push_backERKS1_>
  4215cc:	e5943038 	ldr	r3, [r4, #56]
  4215d0:	e28d10e0 	add	r1, sp, #224	; 0xe0
  4215d4:	e1a00008 	mov	r0, r8
  4215d8:	e5213010 	str	r3, [r1, #-16]!
  4215dc:	eb00c4a6 	bl	45287c <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE9push_backERKS1_>
  4215e0:	e594303c 	ldr	r3, [r4, #60]
  4215e4:	e28d10e0 	add	r1, sp, #224	; 0xe0
  4215e8:	e1a00008 	mov	r0, r8
  4215ec:	e5213014 	str	r3, [r1, #-20]!
  4215f0:	eb00c4a1 	bl	45287c <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE9push_backERKS1_>
  4215f4:	e5943040 	ldr	r3, [r4, #64]
  4215f8:	e28d10e0 	add	r1, sp, #224	; 0xe0
  4215fc:	e1a00008 	mov	r0, r8
  421600:	e5213018 	str	r3, [r1, #-24]!
  421604:	eb00c49c 	bl	45287c <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE9push_backERKS1_>
  421608:	e5943044 	ldr	r3, [r4, #68]
  42160c:	e28d10e0 	add	r1, sp, #224	; 0xe0
  421610:	e1a00008 	mov	r0, r8
  421614:	e521301c 	str	r3, [r1, #-28]!
  421618:	eb00c497 	bl	45287c <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE9push_backERKS1_>
  42161c:	e5943048 	ldr	r3, [r4, #72]
  421620:	e28d10e0 	add	r1, sp, #224	; 0xe0
  421624:	e1a00008 	mov	r0, r8
  421628:	e5213020 	str	r3, [r1, #-32]!
  42162c:	eb00c492 	bl	45287c <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE9push_backERKS1_>
  421630:	e594304c 	ldr	r3, [r4, #76]
  421634:	e28d10e0 	add	r1, sp, #224	; 0xe0
  421638:	e1a00008 	mov	r0, r8
  42163c:	e5213024 	str	r3, [r1, #-36]!
  421640:	eb00c48d 	bl	45287c <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE9push_backERKS1_>
  421644:	e5943050 	ldr	r3, [r4, #80]
  421648:	e28d10e0 	add	r1, sp, #224	; 0xe0
  42164c:	e1a00008 	mov	r0, r8
  421650:	e5213028 	str	r3, [r1, #-40]!
  421654:	eb00c488 	bl	45287c <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE9push_backERKS1_>
  421658:	e5943054 	ldr	r3, [r4, #84]
  42165c:	e28d10e0 	add	r1, sp, #224	; 0xe0
  421660:	e1a00008 	mov	r0, r8
  421664:	e521302c 	str	r3, [r1, #-44]!
  421668:	eb00c483 	bl	45287c <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE9push_backERKS1_>
  42166c:	e5943068 	ldr	r3, [r4, #104]
  421670:	e28d10e0 	add	r1, sp, #224	; 0xe0
  421674:	e1a00008 	mov	r0, r8
  421678:	e5213030 	str	r3, [r1, #-48]!
  42167c:	eb00c47e 	bl	45287c <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE9push_backERKS1_>
  421680:	e594306c 	ldr	r3, [r4, #108]
  421684:	e28d10e0 	add	r1, sp, #224	; 0xe0
  421688:	e1a00008 	mov	r0, r8
  42168c:	e5213034 	str	r3, [r1, #-52]!
  421690:	eb00c479 	bl	45287c <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE9push_backERKS1_>
  421694:	e5943070 	ldr	r3, [r4, #112]
  421698:	e28d10e0 	add	r1, sp, #224	; 0xe0
  42169c:	e1a00008 	mov	r0, r8
  4216a0:	e5213038 	str	r3, [r1, #-56]!
  4216a4:	eb00c474 	bl	45287c <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE9push_backERKS1_>
  4216a8:	e5943074 	ldr	r3, [r4, #116]
  4216ac:	e28d10e0 	add	r1, sp, #224	; 0xe0
  4216b0:	e1a00008 	mov	r0, r8
  4216b4:	e521303c 	str	r3, [r1, #-60]!
  4216b8:	eb00c46f 	bl	45287c <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE9push_backERKS1_>
  4216bc:	e5943078 	ldr	r3, [r4, #120]
  4216c0:	e28d10e0 	add	r1, sp, #224	; 0xe0
  4216c4:	e1a00008 	mov	r0, r8
  4216c8:	e5213040 	str	r3, [r1, #-64]!
  4216cc:	eb00c46a 	bl	45287c <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE9push_backERKS1_>
  4216d0:	e594307c 	ldr	r3, [r4, #124]
  4216d4:	e28d10e0 	add	r1, sp, #224	; 0xe0
  4216d8:	e1a00008 	mov	r0, r8
  4216dc:	e5213044 	str	r3, [r1, #-68]!
  4216e0:	eb00c465 	bl	45287c <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE9push_backERKS1_>
  4216e4:	e5943080 	ldr	r3, [r4, #128]
  4216e8:	e28d10e0 	add	r1, sp, #224	; 0xe0
  4216ec:	e1a00008 	mov	r0, r8
  4216f0:	e5213048 	str	r3, [r1, #-72]!
  4216f4:	eb00c460 	bl	45287c <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE9push_backERKS1_>
  4216f8:	e5943084 	ldr	r3, [r4, #132]
  4216fc:	e28d10e0 	add	r1, sp, #224	; 0xe0
  421700:	e1a00008 	mov	r0, r8
  421704:	e521304c 	str	r3, [r1, #-76]!
  421708:	eb00c45b 	bl	45287c <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE9push_backERKS1_>
  42170c:	e5943088 	ldr	r3, [r4, #136]
  421710:	e28d10e0 	add	r1, sp, #224	; 0xe0
  421714:	e1a00008 	mov	r0, r8
  421718:	e5213050 	str	r3, [r1, #-80]!
  42171c:	eb00c456 	bl	45287c <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE9push_backERKS1_>
  421720:	e594308c 	ldr	r3, [r4, #140]
  421724:	e28d10e0 	add	r1, sp, #224	; 0xe0
  421728:	e1a00008 	mov	r0, r8
  42172c:	e5213054 	str	r3, [r1, #-84]!
  421730:	eb00c451 	bl	45287c <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE9push_backERKS1_>
  421734:	e5943090 	ldr	r3, [r4, #144]
  421738:	e28d10e0 	add	r1, sp, #224	; 0xe0
  42173c:	e1a00008 	mov	r0, r8
  421740:	e5213058 	str	r3, [r1, #-88]!
  421744:	eb00c44c 	bl	45287c <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE9push_backERKS1_>
  421748:	e5943094 	ldr	r3, [r4, #148]
  42174c:	e28d10e0 	add	r1, sp, #224	; 0xe0
  421750:	e1a00008 	mov	r0, r8
  421754:	e521305c 	str	r3, [r1, #-92]!
  421758:	eb00c447 	bl	45287c <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE9push_backERKS1_>
  42175c:	e5943098 	ldr	r3, [r4, #152]
  421760:	e28d10e0 	add	r1, sp, #224	; 0xe0
  421764:	e1a00008 	mov	r0, r8
  421768:	e5213060 	str	r3, [r1, #-96]!
  42176c:	eb00c442 	bl	45287c <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE9push_backERKS1_>
  421770:	e594309c 	ldr	r3, [r4, #156]
  421774:	e28d10e0 	add	r1, sp, #224	; 0xe0
  421778:	e1a00008 	mov	r0, r8
  42177c:	e5213064 	str	r3, [r1, #-100]!
  421780:	eb00c43d 	bl	45287c <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE9push_backERKS1_>
  421784:	e59430a0 	ldr	r3, [r4, #160]
  421788:	e28d10e0 	add	r1, sp, #224	; 0xe0
  42178c:	e1a00008 	mov	r0, r8
  421790:	e5213068 	str	r3, [r1, #-104]!
  421794:	eb00c438 	bl	45287c <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE9push_backERKS1_>
  421798:	e5943058 	ldr	r3, [r4, #88]
  42179c:	e28d10e0 	add	r1, sp, #224	; 0xe0
  4217a0:	e1a00008 	mov	r0, r8
  4217a4:	e521306c 	str	r3, [r1, #-108]!
  4217a8:	eb00c433 	bl	45287c <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE9push_backERKS1_>
  4217ac:	e5943060 	ldr	r3, [r4, #96]
  4217b0:	e28d10e0 	add	r1, sp, #224	; 0xe0
  4217b4:	e1a00008 	mov	r0, r8
  4217b8:	e5213070 	str	r3, [r1, #-112]!
  4217bc:	eb00c42e 	bl	45287c <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE9push_backERKS1_>
  4217c0:	e594305c 	ldr	r3, [r4, #92]
  4217c4:	e28d10e0 	add	r1, sp, #224	; 0xe0
  4217c8:	e1a00008 	mov	r0, r8
  4217cc:	e5213074 	str	r3, [r1, #-116]!
  4217d0:	eb00c429 	bl	45287c <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE9push_backERKS1_>
  4217d4:	e5943064 	ldr	r3, [r4, #100]
  4217d8:	e28d10e0 	add	r1, sp, #224	; 0xe0
  4217dc:	e1a00008 	mov	r0, r8
  4217e0:	e5213078 	str	r3, [r1, #-120]!
  4217e4:	eb00c424 	bl	45287c <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE9push_backERKS1_>
  4217e8:	e59430f8 	ldr	r3, [r4, #248]
  4217ec:	e28d10e0 	add	r1, sp, #224	; 0xe0
  4217f0:	e1a00008 	mov	r0, r8
  4217f4:	e521307c 	str	r3, [r1, #-124]!
  4217f8:	eb00c41f 	bl	45287c <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE9push_backERKS1_>
  4217fc:	e59430fc 	ldr	r3, [r4, #252]
  421800:	e28d10e0 	add	r1, sp, #224	; 0xe0
  421804:	e1a00008 	mov	r0, r8
  421808:	e5213080 	str	r3, [r1, #-128]!
  42180c:	eb00c41a 	bl	45287c <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE9push_backERKS1_>
  421810:	e59430a4 	ldr	r3, [r4, #164]
  421814:	e28d10e0 	add	r1, sp, #224	; 0xe0
  421818:	e1a00008 	mov	r0, r8
  42181c:	e5213084 	str	r3, [r1, #-132]!
  421820:	eb00c415 	bl	45287c <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE9push_backERKS1_>
  421824:	e59430b4 	ldr	r3, [r4, #180]
  421828:	e28d10e0 	add	r1, sp, #224	; 0xe0
  42182c:	e1a00008 	mov	r0, r8
  421830:	e5213088 	str	r3, [r1, #-136]!
  421834:	eb00c410 	bl	45287c <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE9push_backERKS1_>
  421838:	e59430b8 	ldr	r3, [r4, #184]
  42183c:	e28d10e0 	add	r1, sp, #224	; 0xe0
  421840:	e1a00008 	mov	r0, r8
  421844:	e521308c 	str	r3, [r1, #-140]!
  421848:	eb00c40b 	bl	45287c <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE9push_backERKS1_>
  42184c:	e59430c4 	ldr	r3, [r4, #196]
  421850:	e28d10e0 	add	r1, sp, #224	; 0xe0
  421854:	e1a00008 	mov	r0, r8
  421858:	e5213090 	str	r3, [r1, #-144]!
  42185c:	eb00c406 	bl	45287c <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE9push_backERKS1_>
  421860:	e59430a8 	ldr	r3, [r4, #168]
  421864:	e28d10e0 	add	r1, sp, #224	; 0xe0
  421868:	e1a00008 	mov	r0, r8
  42186c:	e5213094 	str	r3, [r1, #-148]!
  421870:	eb00c401 	bl	45287c <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE9push_backERKS1_>
  421874:	e59430e8 	ldr	r3, [r4, #232]
  421878:	e28d10e0 	add	r1, sp, #224	; 0xe0
  42187c:	e1a00008 	mov	r0, r8
  421880:	e5213098 	str	r3, [r1, #-152]!
  421884:	eb00c3fc 	bl	45287c <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE9push_backERKS1_>
  421888:	e59430c0 	ldr	r3, [r4, #192]
  42188c:	e28d10e0 	add	r1, sp, #224	; 0xe0
  421890:	e1a00008 	mov	r0, r8
  421894:	e521309c 	str	r3, [r1, #-156]!
  421898:	eb00c3f7 	bl	45287c <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE9push_backERKS1_>
  42189c:	e59430cc 	ldr	r3, [r4, #204]
  4218a0:	e28d10e0 	add	r1, sp, #224	; 0xe0
  4218a4:	e1a00008 	mov	r0, r8
  4218a8:	e52130a0 	str	r3, [r1, #-160]!
  4218ac:	eb00c3f2 	bl	45287c <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE9push_backERKS1_>
  4218b0:	e59430d4 	ldr	r3, [r4, #212]
  4218b4:	e28d10e0 	add	r1, sp, #224	; 0xe0
  4218b8:	e1a00008 	mov	r0, r8
  4218bc:	e52130a4 	str	r3, [r1, #-164]!
  4218c0:	eb00c3ed 	bl	45287c <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE9push_backERKS1_>
  4218c4:	e59430d8 	ldr	r3, [r4, #216]
  4218c8:	e28d10e0 	add	r1, sp, #224	; 0xe0
  4218cc:	e1a00008 	mov	r0, r8
  4218d0:	e52130a8 	str	r3, [r1, #-168]!
  4218d4:	eb00c3e8 	bl	45287c <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE9push_backERKS1_>
  4218d8:	e59430d0 	ldr	r3, [r4, #208]
  4218dc:	e28d10e0 	add	r1, sp, #224	; 0xe0
  4218e0:	e1a00008 	mov	r0, r8
  4218e4:	e52130ac 	str	r3, [r1, #-172]!
  4218e8:	eb00c3e3 	bl	45287c <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE9push_backERKS1_>
  4218ec:	e59430ec 	ldr	r3, [r4, #236]
  4218f0:	e28d10e0 	add	r1, sp, #224	; 0xe0
  4218f4:	e1a00008 	mov	r0, r8
  4218f8:	e52130b0 	str	r3, [r1, #-176]!
  4218fc:	eb00c3de 	bl	45287c <_ZNSt6vectorIP10HudElement13GameAllocatorIS1_EE9push_backERKS1_>
  421900:	ea00000a 	b	421930 <_ZN11CHudManager4loadEv+0xf4c>
  421904:	44340000 	.word	0x44340000
  421908:	00915b14 	.word	0x00915b14
  42190c:	00915b4c 	.word	0x00915b4c
  421910:	00a64a90 	.word	0x00a64a90
  421914:	00915a68 	.word	0x00915a68
  421918:	000007b8 	.word	0x000007b8
  42191c:	000029c4 	.word	0x000029c4
  421920:	00001918 	.word	0x00001918
  421924:	00004268 	.word	0x00004268
  421928:	00001bb4 	.word	0x00001bb4
  42192c:	00001ed0 	.word	0x00001ed0
  421930:	e5943008 	ldr	r3, [r4, #8]
  421934:	e5843004 	str	r3, [r4, #4]
  421938:	e28dd0e4 	add	sp, sp, #228	; 0xe4
  42193c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  421940:	e5951004 	ldr	r1, [r5, #4]
  421944:	e3510001 	cmp	r1, #1	; 0x1
  421948:	1afffc52 	bne	420a98 <_ZN11CHudManager4loadEv+0xb4>
  42194c:	e5950050 	ldr	r0, [r5, #80]
  421950:	e3500000 	cmp	r0, #0	; 0x0
  421954:	e58d002c 	str	r0, [sp, #44]
  421958:	0a000001 	beq	421964 <_ZN11CHudManager4loadEv+0xf80>
  42195c:	e2800004 	add	r0, r0, #4	; 0x4
  421960:	ebfd94b6 	bl	386c40 <__aeabi_uwrite8+0x610>
  421964:	e1a00005 	mov	r0, r5
  421968:	eb0cf7f4 	bl	75f940 <_ZNK6glitch5video8ITexture24removeFromTextureManagerEv>
  42196c:	e28d002c 	add	r0, sp, #44	; 0x2c
  421970:	ebff4c0d 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  421974:	eafffc47 	b	420a98 <_ZN11CHudManager4loadEv+0xb4>
