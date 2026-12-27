/* _ZN21CStreamTextureManager6UpdateEv
 * CStreamTextureManager::Update()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28867
 * Address: 0x00479dbc  Size: 0x488
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTextureManager; source candidate from embedded path
 * Source file candidate: CStreamTextureManager.cpp
 * Section: .text
 * Alias symbol indices: 28867
 * Status: analysis listing
 */

00479dbc <_ZN21CStreamTextureManager6UpdateEv>:
  479dbc:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  479dc0:	e1a06000 	mov	r6, r0
  479dc4:	e59f0470 	ldr	r0, [pc, #1136]	; 47a23c <_ZN21CStreamTextureManager6UpdateEv+0x480>
  479dc8:	e24dd024 	sub	sp, sp, #36	; 0x24
  479dcc:	e286100c 	add	r1, r6, #12	; 0xc
  479dd0:	e1a04006 	mov	r4, r6
  479dd4:	e58d1014 	str	r1, [sp, #20]
  479dd8:	e58d000c 	str	r0, [sp, #12]
  479ddc:	e1a00001 	mov	r0, r1
  479de0:	e59d200c 	ldr	r2, [sp, #12]
  479de4:	e08f2002 	add	r2, pc, r2
  479de8:	e58d200c 	str	r2, [sp, #12]
  479dec:	eb120514 	bl	8fb244 <_ZN3glf5Mutex4LockEv>
  479df0:	ebffeb36 	bl	474ad0 <_Z30updateWaitingToBeBoundTexturesv>
  479df4:	e5b4303c 	ldr	r3, [r4, #60]!
  479df8:	e1530004 	cmp	r3, r4
  479dfc:	03a07000 	moveq	r7, #0	; 0x0
  479e00:	0a000006 	beq	479e20 <_ZN21CStreamTextureManager6UpdateEv+0x64>
  479e04:	e5935008 	ldr	r5, [r3, #8]
  479e08:	e5952084 	ldr	r2, [r5, #132]
  479e0c:	e3720001 	cmn	r2, #1	; 0x1
  479e10:	0a0000f0 	beq	47a1d8 <_ZN21CStreamTextureManager6UpdateEv+0x41c>
  479e14:	e3520001 	cmp	r2, #1	; 0x1
  479e18:	0a0000d5 	beq	47a174 <_ZN21CStreamTextureManager6UpdateEv+0x3b8>
  479e1c:	e3a07001 	mov	r7, #1	; 0x1
  479e20:	e1a05006 	mov	r5, r6
  479e24:	e5b5304c 	ldr	r3, [r5, #76]!
  479e28:	e1530005 	cmp	r3, r5
  479e2c:	0a00000a 	beq	479e5c <_ZN21CStreamTextureManager6UpdateEv+0xa0>
  479e30:	e5938008 	ldr	r8, [r3, #8]
  479e34:	e5d62001 	ldrb	r2, [r6, #1]
  479e38:	e5d83094 	ldrb	r3, [r8, #148]
  479e3c:	e1520003 	cmp	r2, r3
  479e40:	0a000002 	beq	479e50 <_ZN21CStreamTextureManager6UpdateEv+0x94>
  479e44:	e5981084 	ldr	r1, [r8, #132]
  479e48:	e3510001 	cmp	r1, #1	; 0x1
  479e4c:	0a0000f1 	beq	47a218 <_ZN21CStreamTextureManager6UpdateEv+0x45c>
  479e50:	e5d83095 	ldrb	r3, [r8, #149]
  479e54:	e3530000 	cmp	r3, #0	; 0x0
  479e58:	0a0000bc 	beq	47a150 <_ZN21CStreamTextureManager6UpdateEv+0x394>
  479e5c:	e1a08006 	mov	r8, r6
  479e60:	e5c67000 	strb	r7, [r6]
  479e64:	e5b83084 	ldr	r3, [r8, #132]!
  479e68:	e1530008 	cmp	r3, r8
  479e6c:	0a000014 	beq	479ec4 <_ZN21CStreamTextureManager6UpdateEv+0x108>
  479e70:	e59f73c8 	ldr	r7, [pc, #968]	; 47a240 <_ZN21CStreamTextureManager6UpdateEv+0x484>
  479e74:	e59d100c 	ldr	r1, [sp, #12]
  479e78:	e5930008 	ldr	r0, [r3, #8]
  479e7c:	e7912007 	ldr	r2, [r1, r7]
  479e80:	e5d22000 	ldrb	r2, [r2]
  479e84:	e3520000 	cmp	r2, #0	; 0x0
  479e88:	0a000002 	beq	479e98 <_ZN21CStreamTextureManager6UpdateEv+0xdc>
  479e8c:	e5933000 	ldr	r3, [r3]
  479e90:	e1580003 	cmp	r8, r3
  479e94:	1afffffc 	bne	479e8c <_ZN21CStreamTextureManager6UpdateEv+0xd0>
  479e98:	ebfff6bb 	bl	47798c <_ZN14CStreamTexture6updateEv>
  479e9c:	e596a084 	ldr	sl, [r6, #132]
  479ea0:	e1a0000a 	mov	r0, sl
  479ea4:	eb1f0563 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  479ea8:	e1a0000a 	mov	r0, sl
  479eac:	ebfc49ec 	bl	38c664 <_ZdlPv>
  479eb0:	e59d200c 	ldr	r2, [sp, #12]
  479eb4:	e7923007 	ldr	r3, [r2, r7]
  479eb8:	e5d33000 	ldrb	r3, [r3]
  479ebc:	e3530000 	cmp	r3, #0	; 0x0
  479ec0:	1a00009b 	bne	47a134 <_ZN21CStreamTextureManager6UpdateEv+0x378>
  479ec4:	e1a0b006 	mov	fp, r6
  479ec8:	e5bb3044 	ldr	r3, [fp, #68]!
  479ecc:	e153000b 	cmp	r3, fp
  479ed0:	0a00008c 	beq	47a108 <_ZN21CStreamTextureManager6UpdateEv+0x34c>
  479ed4:	e59f2364 	ldr	r2, [pc, #868]	; 47a240 <_ZN21CStreamTextureManager6UpdateEv+0x484>
  479ed8:	e28d001c 	add	r0, sp, #28	; 0x1c
  479edc:	e58d6008 	str	r6, [sp, #8]
  479ee0:	e1a06003 	mov	r6, r3
  479ee4:	e58d0004 	str	r0, [sp, #4]
  479ee8:	e58d2010 	str	r2, [sp, #16]
  479eec:	e15b0006 	cmp	fp, r6
  479ef0:	0a000084 	beq	47a108 <_ZN21CStreamTextureManager6UpdateEv+0x34c>
  479ef4:	e596a008 	ldr	sl, [r6, #8]
  479ef8:	e3a03000 	mov	r3, #0	; 0x0
  479efc:	e58d301c 	str	r3, [sp, #28]
  479f00:	e59a2084 	ldr	r2, [sl, #132]
  479f04:	e1520003 	cmp	r2, r3
  479f08:	0a00007b 	beq	47a0fc <_ZN21CStreamTextureManager6UpdateEv+0x340>
  479f0c:	e3520002 	cmp	r2, #2	; 0x2
  479f10:	0a000079 	beq	47a0fc <_ZN21CStreamTextureManager6UpdateEv+0x340>
  479f14:	e59d100c 	ldr	r1, [sp, #12]
  479f18:	e59d0010 	ldr	r0, [sp, #16]
  479f1c:	e7913000 	ldr	r3, [r1, r0]
  479f20:	e5d33000 	ldrb	r3, [r3]
  479f24:	e3530000 	cmp	r3, #0	; 0x0
  479f28:	0a000006 	beq	479f48 <_ZN21CStreamTextureManager6UpdateEv+0x18c>
  479f2c:	e59d0008 	ldr	r0, [sp, #8]
  479f30:	e5903044 	ldr	r3, [r0, #68]
  479f34:	e15b0003 	cmp	fp, r3
  479f38:	0a000002 	beq	479f48 <_ZN21CStreamTextureManager6UpdateEv+0x18c>
  479f3c:	e5933000 	ldr	r3, [r3]
  479f40:	e15b0003 	cmp	fp, r3
  479f44:	1afffffc 	bne	479f3c <_ZN21CStreamTextureManager6UpdateEv+0x180>
  479f48:	e3720001 	cmn	r2, #1	; 0x1
  479f4c:	0a000004 	beq	479f64 <_ZN21CStreamTextureManager6UpdateEv+0x1a8>
  479f50:	e1a0000a 	mov	r0, sl
  479f54:	ebfff68c 	bl	47798c <_ZN14CStreamTexture6updateEv>
  479f58:	e3500000 	cmp	r0, #0	; 0x0
  479f5c:	059da01c 	ldreq	sl, [sp, #28]
  479f60:	0a000000 	beq	479f68 <_ZN21CStreamTextureManager6UpdateEv+0x1ac>
  479f64:	e58da01c 	str	sl, [sp, #28]
  479f68:	e35a0000 	cmp	sl, #0	; 0x0
  479f6c:	e5966000 	ldr	r6, [r6]
  479f70:	0affffdd 	beq	479eec <_ZN21CStreamTextureManager6UpdateEv+0x130>
  479f74:	e59d1008 	ldr	r1, [sp, #8]
  479f78:	e591703c 	ldr	r7, [r1, #60]
  479f7c:	e1540007 	cmp	r4, r7
  479f80:	0a00001d 	beq	479ffc <_ZN21CStreamTextureManager6UpdateEv+0x240>
  479f84:	e5973008 	ldr	r3, [r7, #8]
  479f88:	e1a09004 	mov	r9, r4
  479f8c:	e5978000 	ldr	r8, [r7]
  479f90:	e15a0003 	cmp	sl, r3
  479f94:	0a000009 	beq	479fc0 <_ZN21CStreamTextureManager6UpdateEv+0x204>
  479f98:	e1a07009 	mov	r7, r9
  479f9c:	e1540008 	cmp	r4, r8
  479fa0:	e1a09007 	mov	r9, r7
  479fa4:	0a00000e 	beq	479fe4 <_ZN21CStreamTextureManager6UpdateEv+0x228>
  479fa8:	e1a07008 	mov	r7, r8
  479fac:	e59da01c 	ldr	sl, [sp, #28]
  479fb0:	e5973008 	ldr	r3, [r7, #8]
  479fb4:	e5978000 	ldr	r8, [r7]
  479fb8:	e15a0003 	cmp	sl, r3
  479fbc:	1afffff5 	bne	479f98 <_ZN21CStreamTextureManager6UpdateEv+0x1dc>
  479fc0:	e59d2004 	ldr	r2, [sp, #4]
  479fc4:	e2873008 	add	r3, r7, #8	; 0x8
  479fc8:	e1a00007 	mov	r0, r7
  479fcc:	e1520003 	cmp	r2, r3
  479fd0:	0afffff1 	beq	479f9c <_ZN21CStreamTextureManager6UpdateEv+0x1e0>
  479fd4:	eb1f0517 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  479fd8:	e1a00007 	mov	r0, r7
  479fdc:	ebfc49a0 	bl	38c664 <_ZdlPv>
  479fe0:	eaffffec 	b	479f98 <_ZN21CStreamTextureManager6UpdateEv+0x1dc>
  479fe4:	e1570004 	cmp	r7, r4
  479fe8:	0a000003 	beq	479ffc <_ZN21CStreamTextureManager6UpdateEv+0x240>
  479fec:	e1a00007 	mov	r0, r7
  479ff0:	eb1f0510 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  479ff4:	e1a00007 	mov	r0, r7
  479ff8:	ebfc4999 	bl	38c664 <_ZdlPv>
  479ffc:	e59d3008 	ldr	r3, [sp, #8]
  47a000:	e593704c 	ldr	r7, [r3, #76]
  47a004:	e1550007 	cmp	r5, r7
  47a008:	0a00001e 	beq	47a088 <_ZN21CStreamTextureManager6UpdateEv+0x2cc>
  47a00c:	e5972008 	ldr	r2, [r7, #8]
  47a010:	e1a0a005 	mov	sl, r5
  47a014:	e59d301c 	ldr	r3, [sp, #28]
  47a018:	e5978000 	ldr	r8, [r7]
  47a01c:	e1520003 	cmp	r2, r3
  47a020:	0a000009 	beq	47a04c <_ZN21CStreamTextureManager6UpdateEv+0x290>
  47a024:	e1a0700a 	mov	r7, sl
  47a028:	e1550008 	cmp	r5, r8
  47a02c:	e1a0a007 	mov	sl, r7
  47a030:	0a00000e 	beq	47a070 <_ZN21CStreamTextureManager6UpdateEv+0x2b4>
  47a034:	e1a07008 	mov	r7, r8
  47a038:	e59d301c 	ldr	r3, [sp, #28]
  47a03c:	e5972008 	ldr	r2, [r7, #8]
  47a040:	e5978000 	ldr	r8, [r7]
  47a044:	e1520003 	cmp	r2, r3
  47a048:	1afffff5 	bne	47a024 <_ZN21CStreamTextureManager6UpdateEv+0x268>
  47a04c:	e59d1004 	ldr	r1, [sp, #4]
  47a050:	e2873008 	add	r3, r7, #8	; 0x8
  47a054:	e1a00007 	mov	r0, r7
  47a058:	e1510003 	cmp	r1, r3
  47a05c:	0afffff1 	beq	47a028 <_ZN21CStreamTextureManager6UpdateEv+0x26c>
  47a060:	eb1f04f4 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  47a064:	e1a00007 	mov	r0, r7
  47a068:	ebfc497d 	bl	38c664 <_ZdlPv>
  47a06c:	eaffffec 	b	47a024 <_ZN21CStreamTextureManager6UpdateEv+0x268>
  47a070:	e1570005 	cmp	r7, r5
  47a074:	0a000003 	beq	47a088 <_ZN21CStreamTextureManager6UpdateEv+0x2cc>
  47a078:	e1a00007 	mov	r0, r7
  47a07c:	eb1f04ed 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  47a080:	e1a00007 	mov	r0, r7
  47a084:	ebfc4976 	bl	38c664 <_ZdlPv>
  47a088:	e59d2008 	ldr	r2, [sp, #8]
  47a08c:	e5927044 	ldr	r7, [r2, #68]
  47a090:	e15b0007 	cmp	fp, r7
  47a094:	0affff94 	beq	479eec <_ZN21CStreamTextureManager6UpdateEv+0x130>
  47a098:	e5972008 	ldr	r2, [r7, #8]
  47a09c:	e1a0a00b 	mov	sl, fp
  47a0a0:	e59d301c 	ldr	r3, [sp, #28]
  47a0a4:	e5978000 	ldr	r8, [r7]
  47a0a8:	e1520003 	cmp	r2, r3
  47a0ac:	0a000009 	beq	47a0d8 <_ZN21CStreamTextureManager6UpdateEv+0x31c>
  47a0b0:	e1a0700a 	mov	r7, sl
  47a0b4:	e15b0008 	cmp	fp, r8
  47a0b8:	e1a0a007 	mov	sl, r7
  47a0bc:	0a000015 	beq	47a118 <_ZN21CStreamTextureManager6UpdateEv+0x35c>
  47a0c0:	e1a07008 	mov	r7, r8
  47a0c4:	e59d301c 	ldr	r3, [sp, #28]
  47a0c8:	e5972008 	ldr	r2, [r7, #8]
  47a0cc:	e5978000 	ldr	r8, [r7]
  47a0d0:	e1520003 	cmp	r2, r3
  47a0d4:	1afffff5 	bne	47a0b0 <_ZN21CStreamTextureManager6UpdateEv+0x2f4>
  47a0d8:	e59d1004 	ldr	r1, [sp, #4]
  47a0dc:	e2873008 	add	r3, r7, #8	; 0x8
  47a0e0:	e1a00007 	mov	r0, r7
  47a0e4:	e1510003 	cmp	r1, r3
  47a0e8:	0afffff1 	beq	47a0b4 <_ZN21CStreamTextureManager6UpdateEv+0x2f8>
  47a0ec:	eb1f04d1 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  47a0f0:	e1a00007 	mov	r0, r7
  47a0f4:	ebfc495a 	bl	38c664 <_ZdlPv>
  47a0f8:	eaffffec 	b	47a0b0 <_ZN21CStreamTextureManager6UpdateEv+0x2f4>
  47a0fc:	e5966000 	ldr	r6, [r6]
  47a100:	e15b0006 	cmp	fp, r6
  47a104:	1affff7a 	bne	479ef4 <_ZN21CStreamTextureManager6UpdateEv+0x138>
  47a108:	e59d0014 	ldr	r0, [sp, #20]
  47a10c:	eb120454 	bl	8fb264 <_ZN3glf5Mutex6UnlockEv>
  47a110:	e28dd024 	add	sp, sp, #36	; 0x24
  47a114:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  47a118:	e157000b 	cmp	r7, fp
  47a11c:	0affff72 	beq	479eec <_ZN21CStreamTextureManager6UpdateEv+0x130>
  47a120:	e1a00007 	mov	r0, r7
  47a124:	eb1f04c3 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  47a128:	e1a00007 	mov	r0, r7
  47a12c:	ebfc494c 	bl	38c664 <_ZdlPv>
  47a130:	eaffff6d 	b	479eec <_ZN21CStreamTextureManager6UpdateEv+0x130>
  47a134:	e5963084 	ldr	r3, [r6, #132]
  47a138:	e1580003 	cmp	r8, r3
  47a13c:	0affff60 	beq	479ec4 <_ZN21CStreamTextureManager6UpdateEv+0x108>
  47a140:	e5933000 	ldr	r3, [r3]
  47a144:	e1580003 	cmp	r8, r3
  47a148:	1afffffc 	bne	47a140 <_ZN21CStreamTextureManager6UpdateEv+0x384>
  47a14c:	eaffff5c 	b	479ec4 <_ZN21CStreamTextureManager6UpdateEv+0x108>
  47a150:	e5983084 	ldr	r3, [r8, #132]
  47a154:	e3530001 	cmp	r3, #1	; 0x1
  47a158:	1affff3f 	bne	479e5c <_ZN21CStreamTextureManager6UpdateEv+0xa0>
  47a15c:	e1a00006 	mov	r0, r6
  47a160:	eb00021e 	bl	47a9e0 <_ZN21CStreamTextureManager29RemoveHighResTexturesToReloadEv>
  47a164:	e1a00006 	mov	r0, r6
  47a168:	e1a01008 	mov	r1, r8
  47a16c:	eb000228 	bl	47aa14 <_ZN21CStreamTextureManager18AddUpdatedTexturesER14CStreamTexture>
  47a170:	eaffff39 	b	479e5c <_ZN21CStreamTextureManager6UpdateEv+0xa0>
  47a174:	e59f20c4 	ldr	r2, [pc, #196]	; 47a240 <_ZN21CStreamTextureManager6UpdateEv+0x484>
  47a178:	e59d100c 	ldr	r1, [sp, #12]
  47a17c:	e7912002 	ldr	r2, [r1, r2]
  47a180:	e5d22000 	ldrb	r2, [r2]
  47a184:	e3520000 	cmp	r2, #0	; 0x0
  47a188:	0a000002 	beq	47a198 <_ZN21CStreamTextureManager6UpdateEv+0x3dc>
  47a18c:	e5933000 	ldr	r3, [r3]
  47a190:	e1540003 	cmp	r4, r3
  47a194:	1afffffc 	bne	47a18c <_ZN21CStreamTextureManager6UpdateEv+0x3d0>
  47a198:	e1a00006 	mov	r0, r6
  47a19c:	eb0001f5 	bl	47a978 <_ZN21CStreamTextureManager27RemoveHighResTexturesToLoadEv>
  47a1a0:	e5d530cc 	ldrb	r3, [r5, #204]
  47a1a4:	e3530000 	cmp	r3, #0	; 0x0
  47a1a8:	0a00001e 	beq	47a228 <_ZN21CStreamTextureManager6UpdateEv+0x46c>
  47a1ac:	e5d62001 	ldrb	r2, [r6, #1]
  47a1b0:	e5d53094 	ldrb	r3, [r5, #148]
  47a1b4:	e1520003 	cmp	r2, r3
  47a1b8:	0a00001a 	beq	47a228 <_ZN21CStreamTextureManager6UpdateEv+0x46c>
  47a1bc:	e1a00005 	mov	r0, r5
  47a1c0:	e3a07001 	mov	r7, #1	; 0x1
  47a1c4:	ebfff9a2 	bl	478854 <_ZN14CStreamTexture17cleanAlphaTextureEv>
  47a1c8:	e1a00006 	mov	r0, r6
  47a1cc:	e1a01005 	mov	r1, r5
  47a1d0:	eb000192 	bl	47a820 <_ZN21CStreamTextureManager26AddHighResTexturesToReloadER14CStreamTexture>
  47a1d4:	eaffff11 	b	479e20 <_ZN21CStreamTextureManager6UpdateEv+0x64>
  47a1d8:	e1a00005 	mov	r0, r5
  47a1dc:	e3a01000 	mov	r1, #0	; 0x0
  47a1e0:	ebfff3d5 	bl	47713c <_ZN14CStreamTexture18loadHighResMipmapsEb>
  47a1e4:	e59f3054 	ldr	r3, [pc, #84]	; 47a240 <_ZN21CStreamTextureManager6UpdateEv+0x484>
  47a1e8:	e59d000c 	ldr	r0, [sp, #12]
  47a1ec:	e7903003 	ldr	r3, [r0, r3]
  47a1f0:	e5d33000 	ldrb	r3, [r3]
  47a1f4:	e3530000 	cmp	r3, #0	; 0x0
  47a1f8:	0affff07 	beq	479e1c <_ZN21CStreamTextureManager6UpdateEv+0x60>
  47a1fc:	e596303c 	ldr	r3, [r6, #60]
  47a200:	e1540003 	cmp	r4, r3
  47a204:	0affff04 	beq	479e1c <_ZN21CStreamTextureManager6UpdateEv+0x60>
  47a208:	e5933000 	ldr	r3, [r3]
  47a20c:	e1540003 	cmp	r4, r3
  47a210:	1afffffc 	bne	47a208 <_ZN21CStreamTextureManager6UpdateEv+0x44c>
  47a214:	eaffff00 	b	479e1c <_ZN21CStreamTextureManager6UpdateEv+0x60>
  47a218:	e5c81095 	strb	r1, [r8, #149]
  47a21c:	e1a00008 	mov	r0, r8
  47a220:	ebfff3c5 	bl	47713c <_ZN14CStreamTexture18loadHighResMipmapsEb>
  47a224:	eaffff0c 	b	479e5c <_ZN21CStreamTextureManager6UpdateEv+0xa0>
  47a228:	e1a01005 	mov	r1, r5
  47a22c:	e1a00006 	mov	r0, r6
  47a230:	eb0001f7 	bl	47aa14 <_ZN21CStreamTextureManager18AddUpdatedTexturesER14CStreamTexture>
  47a234:	e3a07001 	mov	r7, #1	; 0x1
  47a238:	eafffef8 	b	479e20 <_ZN21CStreamTextureManager6UpdateEv+0x64>
  47a23c:	00a0b6c0 	.word	0x00a0b6c0
  47a240:	00003cc4 	.word	0x00003cc4
