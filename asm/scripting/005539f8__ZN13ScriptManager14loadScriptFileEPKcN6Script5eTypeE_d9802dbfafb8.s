/* _ZN13ScriptManager14loadScriptFileEPKcN6Script5eTypeE
 * ScriptManager::loadScriptFile(char const*, Script::eType)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5901
 * Address: 0x005539f8  Size: 0x3b0
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 5901
 * Status: analysis listing
 */

005539f8 <_ZN13ScriptManager14loadScriptFileEPKcN6Script5eTypeE>:
  5539f8:	e59f3398 	ldr	r3, [pc, #920]	; 553d98 <_ZN13ScriptManager14loadScriptFileEPKcN6Script5eTypeE+0x3a0>
  5539fc:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  553a00:	e1a07000 	mov	r7, r0
  553a04:	e59f0390 	ldr	r0, [pc, #912]	; 553d9c <_ZN13ScriptManager14loadScriptFileEPKcN6Script5eTypeE+0x3a4>
  553a08:	e24dd044 	sub	sp, sp, #68	; 0x44
  553a0c:	e08f3003 	add	r3, pc, r3
  553a10:	e58d3018 	str	r3, [sp, #24]
  553a14:	e7933000 	ldr	r3, [r3, r0]
  553a18:	e58d0028 	str	r0, [sp, #40]
  553a1c:	e58d2010 	str	r2, [sp, #16]
  553a20:	e5933000 	ldr	r3, [r3]
  553a24:	e1a00003 	mov	r0, r3
  553a28:	e5933000 	ldr	r3, [r3]
  553a2c:	e1a0e00f 	mov	lr, pc
  553a30:	e593f01c 	ldr	pc, [r3, #28]
  553a34:	e2503000 	subs	r3, r0, #0	; 0x0
  553a38:	0a0000cf 	beq	553d7c <_ZN13ScriptManager14loadScriptFileEPKcN6Script5eTypeE+0x384>
  553a3c:	e59d1010 	ldr	r1, [sp, #16]
  553a40:	e3a02004 	mov	r2, #4	; 0x4
  553a44:	e58d303c 	str	r3, [sp, #60]
  553a48:	e2811f46 	add	r1, r1, #280	; 0x118
  553a4c:	e58d1024 	str	r1, [sp, #36]
  553a50:	e593c000 	ldr	ip, [r3]
  553a54:	e3a03000 	mov	r3, #0	; 0x0
  553a58:	e0874101 	add	r4, r7, r1, lsl #2
  553a5c:	e2841004 	add	r1, r4, #4	; 0x4
  553a60:	e1a0e00f 	mov	lr, pc
  553a64:	e59cf014 	ldr	pc, [ip, #20]
  553a68:	e3a03001 	mov	r3, #1	; 0x1
  553a6c:	e3530000 	cmp	r3, #0	; 0x0
  553a70:	e58d3034 	str	r3, [sp, #52]
  553a74:	1a00000f 	bne	553ab8 <_ZN13ScriptManager14loadScriptFileEPKcN6Script5eTypeE+0xc0>
  553a78:	e2843006 	add	r3, r4, #6	; 0x6
  553a7c:	e2844005 	add	r4, r4, #5	; 0x5
  553a80:	e5d31001 	ldrb	r1, [r3, #1]
  553a84:	e1540003 	cmp	r4, r3
  553a88:	e5542001 	ldrb	r2, [r4, #-1]
  553a8c:	e0212002 	eor	r2, r1, r2
  553a90:	e5442001 	strb	r2, [r4, #-1]
  553a94:	e5d31001 	ldrb	r1, [r3, #1]
  553a98:	e0222001 	eor	r2, r2, r1
  553a9c:	e5c32001 	strb	r2, [r3, #1]
  553aa0:	e5541001 	ldrb	r1, [r4, #-1]
  553aa4:	e2433001 	sub	r3, r3, #1	; 0x1
  553aa8:	e0222001 	eor	r2, r2, r1
  553aac:	e5442001 	strb	r2, [r4, #-1]
  553ab0:	e2844001 	add	r4, r4, #1	; 0x1
  553ab4:	3afffff1 	bcc	553a80 <_ZN13ScriptManager14loadScriptFileEPKcN6Script5eTypeE+0x88>
  553ab8:	e59d2024 	ldr	r2, [sp, #36]
  553abc:	e0874102 	add	r4, r7, r2, lsl #2
  553ac0:	e5940004 	ldr	r0, [r4, #4]
  553ac4:	e3500000 	cmp	r0, #0	; 0x0
  553ac8:	da000099 	ble	553d34 <_ZN13ScriptManager14loadScriptFileEPKcN6Script5eTypeE+0x33c>
  553acc:	e59f52cc 	ldr	r5, [pc, #716]	; 553da0 <_ZN13ScriptManager14loadScriptFileEPKcN6Script5eTypeE+0x3a8>
  553ad0:	e30022f7 	movw	r2, #759	; 0x2f7
  553ad4:	e3a03002 	mov	r3, #2	; 0x2
  553ad8:	e1a00100 	lsl	r0, r0, #2
  553adc:	e08f5005 	add	r5, pc, r5
  553ae0:	e1a01005 	mov	r1, r5
  553ae4:	ebf8e1f0 	bl	38c2ac <_Z11CustomAllocjPKcii>
  553ae8:	e59d1010 	ldr	r1, [sp, #16]
  553aec:	e0873101 	add	r3, r7, r1, lsl #2
  553af0:	e3a01000 	mov	r1, #0	; 0x0
  553af4:	e5830458 	str	r0, [r3, #1112]
  553af8:	e5942004 	ldr	r2, [r4, #4]
  553afc:	e1a02102 	lsl	r2, r2, #2
  553b00:	ebf8741a 	bl	370b70 <_ZN3glf11GlobalsBaseD1Ev-0x9d8>
  553b04:	e5943004 	ldr	r3, [r4, #4]
  553b08:	e3530000 	cmp	r3, #0	; 0x0
  553b0c:	da000088 	ble	553d34 <_ZN13ScriptManager14loadScriptFileEPKcN6Script5eTypeE+0x33c>
  553b10:	e59f328c 	ldr	r3, [pc, #652]	; 553da4 <_ZN13ScriptManager14loadScriptFileEPKcN6Script5eTypeE+0x3ac>
  553b14:	e28d8034 	add	r8, sp, #52	; 0x34
  553b18:	e2844004 	add	r4, r4, #4	; 0x4
  553b1c:	e28d2038 	add	r2, sp, #56	; 0x38
  553b20:	e08f3003 	add	r3, pc, r3
  553b24:	e58d501c 	str	r5, [sp, #28]
  553b28:	e58d302c 	str	r3, [sp, #44]
  553b2c:	e3a03000 	mov	r3, #0	; 0x0
  553b30:	e58d4020 	str	r4, [sp, #32]
  553b34:	e58d2014 	str	r2, [sp, #20]
  553b38:	e58d300c 	str	r3, [sp, #12]
  553b3c:	e59dc03c 	ldr	ip, [sp, #60]
  553b40:	e3a03000 	mov	r3, #0	; 0x0
  553b44:	e59d1014 	ldr	r1, [sp, #20]
  553b48:	e3a02004 	mov	r2, #4	; 0x4
  553b4c:	e1a0000c 	mov	r0, ip
  553b50:	e59cc000 	ldr	ip, [ip]
  553b54:	e1a0e00f 	mov	lr, pc
  553b58:	e59cf014 	ldr	pc, [ip, #20]
  553b5c:	e3a03001 	mov	r3, #1	; 0x1
  553b60:	e3530000 	cmp	r3, #0	; 0x0
  553b64:	e58d3034 	str	r3, [sp, #52]
  553b68:	1a000010 	bne	553bb0 <_ZN13ScriptManager14loadScriptFileEPKcN6Script5eTypeE+0x1b8>
  553b6c:	e59d0014 	ldr	r0, [sp, #20]
  553b70:	e2803001 	add	r3, r0, #1	; 0x1
  553b74:	e2802002 	add	r2, r0, #2	; 0x2
  553b78:	e5d20001 	ldrb	r0, [r2, #1]
  553b7c:	e1520003 	cmp	r2, r3
  553b80:	e5531001 	ldrb	r1, [r3, #-1]
  553b84:	e0201001 	eor	r1, r0, r1
  553b88:	e5431001 	strb	r1, [r3, #-1]
  553b8c:	e5d20001 	ldrb	r0, [r2, #1]
  553b90:	e0211000 	eor	r1, r1, r0
  553b94:	e5c21001 	strb	r1, [r2, #1]
  553b98:	e5530001 	ldrb	r0, [r3, #-1]
  553b9c:	e2422001 	sub	r2, r2, #1	; 0x1
  553ba0:	e0211000 	eor	r1, r1, r0
  553ba4:	e5431001 	strb	r1, [r3, #-1]
  553ba8:	e2833001 	add	r3, r3, #1	; 0x1
  553bac:	8afffff1 	bhi	553b78 <_ZN13ScriptManager14loadScriptFileEPKcN6Script5eTypeE+0x180>
  553bb0:	e3a03001 	mov	r3, #1	; 0x1
  553bb4:	e59d101c 	ldr	r1, [sp, #28]
  553bb8:	e3002301 	movw	r2, #769	; 0x301
  553bbc:	e3a0002c 	mov	r0, #44	; 0x2c
  553bc0:	ebf8e1b9 	bl	38c2ac <_Z11CustomAllocjPKcii>
  553bc4:	e59d1038 	ldr	r1, [sp, #56]
  553bc8:	e59d2010 	ldr	r2, [sp, #16]
  553bcc:	e1a06000 	mov	r6, r0
  553bd0:	ebfcbb57 	bl	482934 <_ZN6ScriptC1EiNS_5eTypeE>
  553bd4:	e59d3038 	ldr	r3, [sp, #56]
  553bd8:	e3530000 	cmp	r3, #0	; 0x0
  553bdc:	da000045 	ble	553cf8 <_ZN13ScriptManager14loadScriptFileEPKcN6Script5eTypeE+0x300>
  553be0:	e3a04000 	mov	r4, #0	; 0x0
  553be4:	e3009109 	movw	r9, #265	; 0x109
  553be8:	e3a05001 	mov	r5, #1	; 0x1
  553bec:	e2882002 	add	r2, r8, #2	; 0x2
  553bf0:	e0881005 	add	r1, r8, r5
  553bf4:	e98d0006 	stmib	sp, {r1, r2}
  553bf8:	e59d303c 	ldr	r3, [sp, #60]
  553bfc:	e1a00003 	mov	r0, r3
  553c00:	e5933000 	ldr	r3, [r3]
  553c04:	e1a0e00f 	mov	lr, pc
  553c08:	e593f020 	ldr	pc, [r3, #32]
  553c0c:	e59dc03c 	ldr	ip, [sp, #60]
  553c10:	e3e03000 	mvn	r3, #0	; 0x0
  553c14:	e3a02004 	mov	r2, #4	; 0x4
  553c18:	e58d3034 	str	r3, [sp, #52]
  553c1c:	e3a03000 	mov	r3, #0	; 0x0
  553c20:	e1a0a000 	mov	sl, r0
  553c24:	e1a0b001 	mov	fp, r1
  553c28:	e1a0000c 	mov	r0, ip
  553c2c:	e1a01008 	mov	r1, r8
  553c30:	e59cc000 	ldr	ip, [ip]
  553c34:	e1a0e00f 	mov	lr, pc
  553c38:	e59cf014 	ldr	pc, [ip, #20]
  553c3c:	e3550000 	cmp	r5, #0	; 0x0
  553c40:	e58d5030 	str	r5, [sp, #48]
  553c44:	1a00000f 	bne	553c88 <_ZN13ScriptManager14loadScriptFileEPKcN6Script5eTypeE+0x290>
  553c48:	e59d3004 	ldr	r3, [sp, #4]
  553c4c:	e59d2008 	ldr	r2, [sp, #8]
  553c50:	e5d20001 	ldrb	r0, [r2, #1]
  553c54:	e1520003 	cmp	r2, r3
  553c58:	e5531001 	ldrb	r1, [r3, #-1]
  553c5c:	e0201001 	eor	r1, r0, r1
  553c60:	e5431001 	strb	r1, [r3, #-1]
  553c64:	e5d20001 	ldrb	r0, [r2, #1]
  553c68:	e0211000 	eor	r1, r1, r0
  553c6c:	e5c21001 	strb	r1, [r2, #1]
  553c70:	e5530001 	ldrb	r0, [r3, #-1]
  553c74:	e2422001 	sub	r2, r2, #1	; 0x1
  553c78:	e0211000 	eor	r1, r1, r0
  553c7c:	e5431001 	strb	r1, [r3, #-1]
  553c80:	e2833001 	add	r3, r3, #1	; 0x1
  553c84:	8afffff1 	bhi	553c50 <_ZN13ScriptManager14loadScriptFileEPKcN6Script5eTypeE+0x258>
  553c88:	e59d103c 	ldr	r1, [sp, #60]
  553c8c:	e1a0200a 	mov	r2, sl
  553c90:	e1a0300b 	mov	r3, fp
  553c94:	e1a00001 	mov	r0, r1
  553c98:	e5911000 	ldr	r1, [r1]
  553c9c:	e1a0e00f 	mov	lr, pc
  553ca0:	e591f01c 	ldr	pc, [r1, #28]
  553ca4:	e59d1034 	ldr	r1, [sp, #52]
  553ca8:	e1510009 	cmp	r1, r9
  553cac:	8a000035 	bhi	553d88 <_ZN13ScriptManager14loadScriptFileEPKcN6Script5eTypeE+0x390>
  553cb0:	e281300c 	add	r3, r1, #12	; 0xc
  553cb4:	e7973103 	ldr	r3, [r7, r3, lsl #2]
  553cb8:	e3530000 	cmp	r3, #0	; 0x0
  553cbc:	0a000031 	beq	553d88 <_ZN13ScriptManager14loadScriptFileEPKcN6Script5eTypeE+0x390>
  553cc0:	e1a00006 	mov	r0, r6
  553cc4:	e2844001 	add	r4, r4, #1	; 0x1
  553cc8:	e12fff33 	blx	r3
  553ccc:	e59d103c 	ldr	r1, [sp, #60]
  553cd0:	e5903000 	ldr	r3, [r0]
  553cd4:	e1a0a000 	mov	sl, r0
  553cd8:	e1a0e00f 	mov	lr, pc
  553cdc:	e593f024 	ldr	pc, [r3, #36]
  553ce0:	e1a00006 	mov	r0, r6
  553ce4:	e1a0100a 	mov	r1, sl
  553ce8:	ebfcbc78 	bl	482ed0 <_ZN6Script10addCommandEP14IScriptCommand>
  553cec:	e59d3038 	ldr	r3, [sp, #56]
  553cf0:	e1530004 	cmp	r3, r4
  553cf4:	caffffbf 	bgt	553bf8 <_ZN13ScriptManager14loadScriptFileEPKcN6Script5eTypeE+0x200>
  553cf8:	e3a04001 	mov	r4, #1	; 0x1
  553cfc:	e59d300c 	ldr	r3, [sp, #12]
  553d00:	e1a01006 	mov	r1, r6
  553d04:	e1a00007 	mov	r0, r7
  553d08:	e59d2010 	ldr	r2, [sp, #16]
  553d0c:	e2833001 	add	r3, r3, #1	; 0x1
  553d10:	e58d300c 	str	r3, [sp, #12]
  553d14:	eb000a1c 	bl	55658c <_ZN13ScriptManager9addScriptEP6ScriptNS0_5eTypeE>
  553d18:	e59d0020 	ldr	r0, [sp, #32]
  553d1c:	e59d100c 	ldr	r1, [sp, #12]
  553d20:	e5903000 	ldr	r3, [r0]
  553d24:	e1530001 	cmp	r3, r1
  553d28:	da000001 	ble	553d34 <_ZN13ScriptManager14loadScriptFileEPKcN6Script5eTypeE+0x33c>
  553d2c:	e3540000 	cmp	r4, #0	; 0x0
  553d30:	1affff81 	bne	553b3c <_ZN13ScriptManager14loadScriptFileEPKcN6Script5eTypeE+0x144>
  553d34:	e59d0018 	ldr	r0, [sp, #24]
  553d38:	e28d103c 	add	r1, sp, #60	; 0x3c
  553d3c:	e59d2028 	ldr	r2, [sp, #40]
  553d40:	e7903002 	ldr	r3, [r0, r2]
  553d44:	e5933000 	ldr	r3, [r3]
  553d48:	e1a00003 	mov	r0, r3
  553d4c:	e5933000 	ldr	r3, [r3]
  553d50:	e1a0e00f 	mov	lr, pc
  553d54:	e593f014 	ldr	pc, [r3, #20]
  553d58:	e59d1024 	ldr	r1, [sp, #36]
  553d5c:	e59d0010 	ldr	r0, [sp, #16]
  553d60:	e0872101 	add	r2, r7, r1, lsl #2
  553d64:	e2803f47 	add	r3, r0, #284	; 0x11c
  553d68:	e5922004 	ldr	r2, [r2, #4]
  553d6c:	e7973103 	ldr	r3, [r7, r3, lsl #2]
  553d70:	e1520003 	cmp	r2, r3
  553d74:	13a03000 	movne	r3, #0	; 0x0
  553d78:	03a03001 	moveq	r3, #1	; 0x1
  553d7c:	e1a00003 	mov	r0, r3
  553d80:	e28dd044 	add	sp, sp, #68	; 0x44
  553d84:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  553d88:	e59d002c 	ldr	r0, [sp, #44]
  553d8c:	e3a04000 	mov	r4, #0	; 0x0
  553d90:	eb0ec45c 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  553d94:	eaffffd8 	b	553cfc <_ZN13ScriptManager14loadScriptFileEPKcN6Script5eTypeE+0x304>
  553d98:	00931a98 	.word	0x00931a98
  553d9c:	00000dcc 	.word	0x00000dcc
  553da0:	007f80c0 	.word	0x007f80c0
  553da4:	007f80dc 	.word	0x007f80dc
