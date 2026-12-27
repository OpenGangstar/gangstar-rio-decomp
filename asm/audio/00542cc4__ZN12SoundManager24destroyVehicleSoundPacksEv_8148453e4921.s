/* _ZN12SoundManager24destroyVehicleSoundPacksEv
 * SoundManager::destroyVehicleSoundPacks()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21196
 * Address: 0x00542cc4  Size: 0x5d8
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 21196
 * Status: analysis listing
 */

00542cc4 <_ZN12SoundManager24destroyVehicleSoundPacksEv>:
  542cc4:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  542cc8:	e59f45b4 	ldr	r4, [pc, #1460]	; 543284 <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x5c0>
  542ccc:	e59f05b4 	ldr	r0, [pc, #1460]	; 543288 <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x5c4>
  542cd0:	e24dd014 	sub	sp, sp, #20	; 0x14
  542cd4:	e08f4004 	add	r4, pc, r4
  542cd8:	e7943000 	ldr	r3, [r4, r0]
  542cdc:	e58d0004 	str	r0, [sp, #4]
  542ce0:	e5930000 	ldr	r0, [r3]
  542ce4:	e3500000 	cmp	r0, #0	; 0x0
  542ce8:	0a0000bb 	beq	542fdc <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x318>
  542cec:	e59f1598 	ldr	r1, [pc, #1432]	; 54328c <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x5c8>
  542cf0:	e7943001 	ldr	r3, [r4, r1]
  542cf4:	e58d100c 	str	r1, [sp, #12]
  542cf8:	e5932000 	ldr	r2, [r3]
  542cfc:	e3520000 	cmp	r2, #0	; 0x0
  542d00:	da0000ad 	ble	542fbc <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x2f8>
  542d04:	e59f3584 	ldr	r3, [pc, #1412]	; 543290 <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x5cc>
  542d08:	e3a0a000 	mov	sl, #0	; 0x0
  542d0c:	e58d3008 	str	r3, [sp, #8]
  542d10:	e790610a 	ldr	r6, [r0, sl, lsl #2]
  542d14:	e3560000 	cmp	r6, #0	; 0x0
  542d18:	0a00009f 	beq	542f9c <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x2d8>
  542d1c:	e596906c 	ldr	r9, [r6, #108]
  542d20:	e596b070 	ldr	fp, [r6, #112]
  542d24:	e159000b 	cmp	r9, fp
  542d28:	0a0000dd 	beq	5430a4 <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x3e0>
  542d2c:	e59d1008 	ldr	r1, [sp, #8]
  542d30:	e1a07009 	mov	r7, r9
  542d34:	e7945001 	ldr	r5, [r4, r1]
  542d38:	e4978004 	ldr	r8, [r7], #4
  542d3c:	e248800c 	sub	r8, r8, #12	; 0xc
  542d40:	e1550008 	cmp	r5, r8
  542d44:	1a0000d9 	bne	5430b0 <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x3ec>
  542d48:	e15b0007 	cmp	fp, r7
  542d4c:	1afffff9 	bne	542d38 <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x74>
  542d50:	e5968038 	ldr	r8, [r6, #56]
  542d54:	e596b03c 	ldr	fp, [r6, #60]
  542d58:	e5961078 	ldr	r1, [r6, #120]
  542d5c:	e5962084 	ldr	r2, [r6, #132]
  542d60:	e158000b 	cmp	r8, fp
  542d64:	e5963090 	ldr	r3, [r6, #144]
  542d68:	e5869070 	str	r9, [r6, #112]
  542d6c:	e586107c 	str	r1, [r6, #124]
  542d70:	e5862088 	str	r2, [r6, #136]
  542d74:	e5863094 	str	r3, [r6, #148]
  542d78:	0a000006 	beq	542d98 <_ZN12SoundManager24destroyVehicleSoundPacksEv+0xd4>
  542d7c:	e1a07008 	mov	r7, r8
  542d80:	e4979004 	ldr	r9, [r7], #4
  542d84:	e249900c 	sub	r9, r9, #12	; 0xc
  542d88:	e1590005 	cmp	r9, r5
  542d8c:	1a0000d9 	bne	5430f8 <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x434>
  542d90:	e15b0007 	cmp	fp, r7
  542d94:	1afffff9 	bne	542d80 <_ZN12SoundManager24destroyVehicleSoundPacksEv+0xbc>
  542d98:	e596b0dc 	ldr	fp, [r6, #220]
  542d9c:	e59690e0 	ldr	r9, [r6, #224]
  542da0:	e5960044 	ldr	r0, [r6, #68]
  542da4:	e5961050 	ldr	r1, [r6, #80]
  542da8:	e15b0009 	cmp	fp, r9
  542dac:	e596205c 	ldr	r2, [r6, #92]
  542db0:	e59630d0 	ldr	r3, [r6, #208]
  542db4:	e586803c 	str	r8, [r6, #60]
  542db8:	e5860048 	str	r0, [r6, #72]
  542dbc:	e5861054 	str	r1, [r6, #84]
  542dc0:	e5862060 	str	r2, [r6, #96]
  542dc4:	e58630d4 	str	r3, [r6, #212]
  542dc8:	0a000006 	beq	542de8 <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x124>
  542dcc:	e1a0700b 	mov	r7, fp
  542dd0:	e4978004 	ldr	r8, [r7], #4
  542dd4:	e248800c 	sub	r8, r8, #12	; 0xc
  542dd8:	e1580005 	cmp	r8, r5
  542ddc:	1a0000bc 	bne	5430d4 <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x410>
  542de0:	e1590007 	cmp	r9, r7
  542de4:	1afffff9 	bne	542dd0 <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x10c>
  542de8:	e5967100 	ldr	r7, [r6, #256]
  542dec:	e586b0e0 	str	fp, [r6, #224]
  542df0:	e247700c 	sub	r7, r7, #12	; 0xc
  542df4:	e1570005 	cmp	r7, r5
  542df8:	1a000106 	bne	543218 <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x554>
  542dfc:	e59670ec 	ldr	r7, [r6, #236]
  542e00:	e247700c 	sub	r7, r7, #12	; 0xc
  542e04:	e1570005 	cmp	r7, r5
  542e08:	1a0000f9 	bne	5431f4 <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x530>
  542e0c:	e59670dc 	ldr	r7, [r6, #220]
  542e10:	e59690e0 	ldr	r9, [r6, #224]
  542e14:	e1570009 	cmp	r7, r9
  542e18:	0a000005 	beq	542e34 <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x170>
  542e1c:	e4978004 	ldr	r8, [r7], #4
  542e20:	e248800c 	sub	r8, r8, #12	; 0xc
  542e24:	e1580005 	cmp	r8, r5
  542e28:	1a0000cd 	bne	543164 <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x4a0>
  542e2c:	e1590007 	cmp	r9, r7
  542e30:	1afffff9 	bne	542e1c <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x158>
  542e34:	e59600dc 	ldr	r0, [r6, #220]
  542e38:	e3500000 	cmp	r0, #0	; 0x0
  542e3c:	0a000001 	beq	542e48 <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x184>
  542e40:	e3a01000 	mov	r1, #0	; 0x0
  542e44:	ebf9254d 	bl	38c380 <_Z10CustomFreePvi>
  542e48:	e59600d0 	ldr	r0, [r6, #208]
  542e4c:	e3500000 	cmp	r0, #0	; 0x0
  542e50:	0a000001 	beq	542e5c <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x198>
  542e54:	e3a01000 	mov	r1, #0	; 0x0
  542e58:	ebf92548 	bl	38c380 <_Z10CustomFreePvi>
  542e5c:	e59670c4 	ldr	r7, [r6, #196]
  542e60:	e247700c 	sub	r7, r7, #12	; 0xc
  542e64:	e1570005 	cmp	r7, r5
  542e68:	1a0000c6 	bne	543188 <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x4c4>
  542e6c:	e59670bc 	ldr	r7, [r6, #188]
  542e70:	e247700c 	sub	r7, r7, #12	; 0xc
  542e74:	e1570005 	cmp	r7, r5
  542e78:	1a0000d4 	bne	5431d0 <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x50c>
  542e7c:	e5960090 	ldr	r0, [r6, #144]
  542e80:	e3500000 	cmp	r0, #0	; 0x0
  542e84:	0a000001 	beq	542e90 <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x1cc>
  542e88:	e3a01000 	mov	r1, #0	; 0x0
  542e8c:	ebf9253b 	bl	38c380 <_Z10CustomFreePvi>
  542e90:	e5960084 	ldr	r0, [r6, #132]
  542e94:	e3500000 	cmp	r0, #0	; 0x0
  542e98:	0a000001 	beq	542ea4 <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x1e0>
  542e9c:	e3a01000 	mov	r1, #0	; 0x0
  542ea0:	ebf92536 	bl	38c380 <_Z10CustomFreePvi>
  542ea4:	e5960078 	ldr	r0, [r6, #120]
  542ea8:	e3500000 	cmp	r0, #0	; 0x0
  542eac:	0a000001 	beq	542eb8 <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x1f4>
  542eb0:	e3a01000 	mov	r1, #0	; 0x0
  542eb4:	ebf92531 	bl	38c380 <_Z10CustomFreePvi>
  542eb8:	e596706c 	ldr	r7, [r6, #108]
  542ebc:	e5969070 	ldr	r9, [r6, #112]
  542ec0:	e1570009 	cmp	r7, r9
  542ec4:	0a000005 	beq	542ee0 <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x21c>
  542ec8:	e4978004 	ldr	r8, [r7], #4
  542ecc:	e248800c 	sub	r8, r8, #12	; 0xc
  542ed0:	e1580005 	cmp	r8, r5
  542ed4:	1a000099 	bne	543140 <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x47c>
  542ed8:	e1590007 	cmp	r9, r7
  542edc:	1afffff9 	bne	542ec8 <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x204>
  542ee0:	e596006c 	ldr	r0, [r6, #108]
  542ee4:	e3500000 	cmp	r0, #0	; 0x0
  542ee8:	0a000001 	beq	542ef4 <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x230>
  542eec:	e3a01000 	mov	r1, #0	; 0x0
  542ef0:	ebf92522 	bl	38c380 <_Z10CustomFreePvi>
  542ef4:	e596005c 	ldr	r0, [r6, #92]
  542ef8:	e3500000 	cmp	r0, #0	; 0x0
  542efc:	0a000001 	beq	542f08 <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x244>
  542f00:	e3a01000 	mov	r1, #0	; 0x0
  542f04:	ebf9251d 	bl	38c380 <_Z10CustomFreePvi>
  542f08:	e5960050 	ldr	r0, [r6, #80]
  542f0c:	e3500000 	cmp	r0, #0	; 0x0
  542f10:	0a000001 	beq	542f1c <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x258>
  542f14:	e3a01000 	mov	r1, #0	; 0x0
  542f18:	ebf92518 	bl	38c380 <_Z10CustomFreePvi>
  542f1c:	e5960044 	ldr	r0, [r6, #68]
  542f20:	e3500000 	cmp	r0, #0	; 0x0
  542f24:	0a000001 	beq	542f30 <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x26c>
  542f28:	e3a01000 	mov	r1, #0	; 0x0
  542f2c:	ebf92513 	bl	38c380 <_Z10CustomFreePvi>
  542f30:	e5967038 	ldr	r7, [r6, #56]
  542f34:	e596903c 	ldr	r9, [r6, #60]
  542f38:	e1570009 	cmp	r7, r9
  542f3c:	0a000005 	beq	542f58 <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x294>
  542f40:	e4978004 	ldr	r8, [r7], #4
  542f44:	e248800c 	sub	r8, r8, #12	; 0xc
  542f48:	e1580005 	cmp	r8, r5
  542f4c:	1a000072 	bne	54311c <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x458>
  542f50:	e1590007 	cmp	r9, r7
  542f54:	1afffff9 	bne	542f40 <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x27c>
  542f58:	e5960038 	ldr	r0, [r6, #56]
  542f5c:	e3500000 	cmp	r0, #0	; 0x0
  542f60:	0a000001 	beq	542f6c <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x2a8>
  542f64:	e3a01000 	mov	r1, #0	; 0x0
  542f68:	ebf92504 	bl	38c380 <_Z10CustomFreePvi>
  542f6c:	e5967004 	ldr	r7, [r6, #4]
  542f70:	e247700c 	sub	r7, r7, #12	; 0xc
  542f74:	e1570005 	cmp	r7, r5
  542f78:	1a00008b 	bne	5431ac <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x4e8>
  542f7c:	e1a00006 	mov	r0, r6
  542f80:	ebf925b7 	bl	38c664 <_ZdlPv>
  542f84:	e59d300c 	ldr	r3, [sp, #12]
  542f88:	e59d0004 	ldr	r0, [sp, #4]
  542f8c:	e7942003 	ldr	r2, [r4, r3]
  542f90:	e7943000 	ldr	r3, [r4, r0]
  542f94:	e5922000 	ldr	r2, [r2]
  542f98:	e5930000 	ldr	r0, [r3]
  542f9c:	e28aa001 	add	sl, sl, #1	; 0x1
  542fa0:	e15a0002 	cmp	sl, r2
  542fa4:	b59d1004 	ldrlt	r1, [sp, #4]
  542fa8:	b7943001 	ldrlt	r3, [r4, r1]
  542fac:	b5930000 	ldrlt	r0, [r3]
  542fb0:	baffff56 	blt	542d10 <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x4c>
  542fb4:	e3500000 	cmp	r0, #0	; 0x0
  542fb8:	0a000000 	beq	542fc0 <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x2fc>
  542fbc:	ebf925aa 	bl	38c66c <_ZdaPv>
  542fc0:	e59d2004 	ldr	r2, [sp, #4]
  542fc4:	e3a03000 	mov	r3, #0	; 0x0
  542fc8:	e59d000c 	ldr	r0, [sp, #12]
  542fcc:	e7941002 	ldr	r1, [r4, r2]
  542fd0:	e7942000 	ldr	r2, [r4, r0]
  542fd4:	e5813000 	str	r3, [r1]
  542fd8:	e5823000 	str	r3, [r2]
  542fdc:	e59fa2b0 	ldr	sl, [pc, #688]	; 543294 <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x5d0>
  542fe0:	e794300a 	ldr	r3, [r4, sl]
  542fe4:	e5937000 	ldr	r7, [r3]
  542fe8:	e3570000 	cmp	r7, #0	; 0x0
  542fec:	0a00002a 	beq	54309c <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x3d8>
  542ff0:	e59f92a0 	ldr	r9, [pc, #672]	; 543298 <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x5d4>
  542ff4:	e7943009 	ldr	r3, [r4, r9]
  542ff8:	e5933000 	ldr	r3, [r3]
  542ffc:	e3530000 	cmp	r3, #0	; 0x0
  543000:	da000020 	ble	543088 <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x3c4>
  543004:	e59f1284 	ldr	r1, [pc, #644]	; 543290 <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x5cc>
  543008:	e3a05000 	mov	r5, #0	; 0x0
  54300c:	e58d1004 	str	r1, [sp, #4]
  543010:	ea000001 	b	54301c <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x358>
  543014:	e794300a 	ldr	r3, [r4, sl]
  543018:	e5937000 	ldr	r7, [r3]
  54301c:	e7976105 	ldr	r6, [r7, r5, lsl #2]
  543020:	e0877105 	add	r7, r7, r5, lsl #2
  543024:	e2855001 	add	r5, r5, #1	; 0x1
  543028:	e3560000 	cmp	r6, #0	; 0x0
  54302c:	0a00000b 	beq	543060 <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x39c>
  543030:	e59d2004 	ldr	r2, [sp, #4]
  543034:	e596b008 	ldr	fp, [r6, #8]
  543038:	e7948002 	ldr	r8, [r4, r2]
  54303c:	e24bb00c 	sub	fp, fp, #12	; 0xc
  543040:	e15b0008 	cmp	fp, r8
  543044:	1a000085 	bne	543260 <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x59c>
  543048:	e596b000 	ldr	fp, [r6]
  54304c:	e24bb00c 	sub	fp, fp, #12	; 0xc
  543050:	e15b0008 	cmp	fp, r8
  543054:	1a000078 	bne	54323c <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x578>
  543058:	e1a00006 	mov	r0, r6
  54305c:	ebf92580 	bl	38c664 <_ZdlPv>
  543060:	e7943009 	ldr	r3, [r4, r9]
  543064:	e3a00000 	mov	r0, #0	; 0x0
  543068:	e5870000 	str	r0, [r7]
  54306c:	e5933000 	ldr	r3, [r3]
  543070:	e1530005 	cmp	r3, r5
  543074:	caffffe6 	bgt	543014 <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x350>
  543078:	e794300a 	ldr	r3, [r4, sl]
  54307c:	e5937000 	ldr	r7, [r3]
  543080:	e3570000 	cmp	r7, #0	; 0x0
  543084:	0a000002 	beq	543094 <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x3d0>
  543088:	e1a00007 	mov	r0, r7
  54308c:	ebf92576 	bl	38c66c <_ZdaPv>
  543090:	e794300a 	ldr	r3, [r4, sl]
  543094:	e3a02000 	mov	r2, #0	; 0x0
  543098:	e5832000 	str	r2, [r3]
  54309c:	e28dd014 	add	sp, sp, #20	; 0x14
  5430a0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5430a4:	e59d0008 	ldr	r0, [sp, #8]
  5430a8:	e7945000 	ldr	r5, [r4, r0]
  5430ac:	eaffff27 	b	542d50 <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x8c>
  5430b0:	e3e01000 	mvn	r1, #0	; 0x0
  5430b4:	e2880008 	add	r0, r8, #8	; 0x8
  5430b8:	eb1d0388 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5430bc:	e3500000 	cmp	r0, #0	; 0x0
  5430c0:	caffff20 	bgt	542d48 <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x84>
  5430c4:	e1a00008 	mov	r0, r8
  5430c8:	e3a01000 	mov	r1, #0	; 0x0
  5430cc:	ebf924ab 	bl	38c380 <_Z10CustomFreePvi>
  5430d0:	eaffff1c 	b	542d48 <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x84>
  5430d4:	e3e01000 	mvn	r1, #0	; 0x0
  5430d8:	e2880008 	add	r0, r8, #8	; 0x8
  5430dc:	eb1d037f 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5430e0:	e3500000 	cmp	r0, #0	; 0x0
  5430e4:	caffff3d 	bgt	542de0 <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x11c>
  5430e8:	e1a00008 	mov	r0, r8
  5430ec:	e3a01000 	mov	r1, #0	; 0x0
  5430f0:	ebf924a2 	bl	38c380 <_Z10CustomFreePvi>
  5430f4:	eaffff39 	b	542de0 <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x11c>
  5430f8:	e3e01000 	mvn	r1, #0	; 0x0
  5430fc:	e2890008 	add	r0, r9, #8	; 0x8
  543100:	eb1d0376 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  543104:	e3500000 	cmp	r0, #0	; 0x0
  543108:	caffff20 	bgt	542d90 <_ZN12SoundManager24destroyVehicleSoundPacksEv+0xcc>
  54310c:	e1a00009 	mov	r0, r9
  543110:	e3a01000 	mov	r1, #0	; 0x0
  543114:	ebf92499 	bl	38c380 <_Z10CustomFreePvi>
  543118:	eaffff1c 	b	542d90 <_ZN12SoundManager24destroyVehicleSoundPacksEv+0xcc>
  54311c:	e3e01000 	mvn	r1, #0	; 0x0
  543120:	e2880008 	add	r0, r8, #8	; 0x8
  543124:	eb1d036d 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  543128:	e3500000 	cmp	r0, #0	; 0x0
  54312c:	caffff87 	bgt	542f50 <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x28c>
  543130:	e1a00008 	mov	r0, r8
  543134:	e3a01000 	mov	r1, #0	; 0x0
  543138:	ebf92490 	bl	38c380 <_Z10CustomFreePvi>
  54313c:	eaffff83 	b	542f50 <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x28c>
  543140:	e3e01000 	mvn	r1, #0	; 0x0
  543144:	e2880008 	add	r0, r8, #8	; 0x8
  543148:	eb1d0364 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  54314c:	e3500000 	cmp	r0, #0	; 0x0
  543150:	caffff60 	bgt	542ed8 <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x214>
  543154:	e1a00008 	mov	r0, r8
  543158:	e3a01000 	mov	r1, #0	; 0x0
  54315c:	ebf92487 	bl	38c380 <_Z10CustomFreePvi>
  543160:	eaffff5c 	b	542ed8 <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x214>
  543164:	e3e01000 	mvn	r1, #0	; 0x0
  543168:	e2880008 	add	r0, r8, #8	; 0x8
  54316c:	eb1d035b 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  543170:	e3500000 	cmp	r0, #0	; 0x0
  543174:	caffff2c 	bgt	542e2c <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x168>
  543178:	e1a00008 	mov	r0, r8
  54317c:	e3a01000 	mov	r1, #0	; 0x0
  543180:	ebf9247e 	bl	38c380 <_Z10CustomFreePvi>
  543184:	eaffff28 	b	542e2c <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x168>
  543188:	e2870008 	add	r0, r7, #8	; 0x8
  54318c:	e3e01000 	mvn	r1, #0	; 0x0
  543190:	eb1d0352 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  543194:	e3500000 	cmp	r0, #0	; 0x0
  543198:	caffff33 	bgt	542e6c <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x1a8>
  54319c:	e1a00007 	mov	r0, r7
  5431a0:	e3a01000 	mov	r1, #0	; 0x0
  5431a4:	ebf92475 	bl	38c380 <_Z10CustomFreePvi>
  5431a8:	eaffff2f 	b	542e6c <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x1a8>
  5431ac:	e2870008 	add	r0, r7, #8	; 0x8
  5431b0:	e3e01000 	mvn	r1, #0	; 0x0
  5431b4:	eb1d0349 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5431b8:	e3500000 	cmp	r0, #0	; 0x0
  5431bc:	caffff6e 	bgt	542f7c <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x2b8>
  5431c0:	e1a00007 	mov	r0, r7
  5431c4:	e3a01000 	mov	r1, #0	; 0x0
  5431c8:	ebf9246c 	bl	38c380 <_Z10CustomFreePvi>
  5431cc:	eaffff6a 	b	542f7c <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x2b8>
  5431d0:	e2870008 	add	r0, r7, #8	; 0x8
  5431d4:	e3e01000 	mvn	r1, #0	; 0x0
  5431d8:	eb1d0340 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5431dc:	e3500000 	cmp	r0, #0	; 0x0
  5431e0:	caffff25 	bgt	542e7c <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x1b8>
  5431e4:	e1a00007 	mov	r0, r7
  5431e8:	e3a01000 	mov	r1, #0	; 0x0
  5431ec:	ebf92463 	bl	38c380 <_Z10CustomFreePvi>
  5431f0:	eaffff21 	b	542e7c <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x1b8>
  5431f4:	e2870008 	add	r0, r7, #8	; 0x8
  5431f8:	e3e01000 	mvn	r1, #0	; 0x0
  5431fc:	eb1d0337 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  543200:	e3500000 	cmp	r0, #0	; 0x0
  543204:	caffff00 	bgt	542e0c <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x148>
  543208:	e1a00007 	mov	r0, r7
  54320c:	e3a01000 	mov	r1, #0	; 0x0
  543210:	ebf9245a 	bl	38c380 <_Z10CustomFreePvi>
  543214:	eafffefc 	b	542e0c <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x148>
  543218:	e2870008 	add	r0, r7, #8	; 0x8
  54321c:	e3e01000 	mvn	r1, #0	; 0x0
  543220:	eb1d032e 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  543224:	e3500000 	cmp	r0, #0	; 0x0
  543228:	cafffef3 	bgt	542dfc <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x138>
  54322c:	e1a00007 	mov	r0, r7
  543230:	e3a01000 	mov	r1, #0	; 0x0
  543234:	ebf92451 	bl	38c380 <_Z10CustomFreePvi>
  543238:	eafffeef 	b	542dfc <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x138>
  54323c:	e3e01000 	mvn	r1, #0	; 0x0
  543240:	e28b0008 	add	r0, fp, #8	; 0x8
  543244:	eb1d0325 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  543248:	e3500000 	cmp	r0, #0	; 0x0
  54324c:	caffff81 	bgt	543058 <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x394>
  543250:	e1a0000b 	mov	r0, fp
  543254:	e3a01000 	mov	r1, #0	; 0x0
  543258:	ebf92448 	bl	38c380 <_Z10CustomFreePvi>
  54325c:	eaffff7d 	b	543058 <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x394>
  543260:	e3e01000 	mvn	r1, #0	; 0x0
  543264:	e28b0008 	add	r0, fp, #8	; 0x8
  543268:	eb1d031c 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  54326c:	e3500000 	cmp	r0, #0	; 0x0
  543270:	caffff74 	bgt	543048 <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x384>
  543274:	e1a0000b 	mov	r0, fp
  543278:	e3a01000 	mov	r1, #0	; 0x0
  54327c:	ebf9243f 	bl	38c380 <_Z10CustomFreePvi>
  543280:	eaffff70 	b	543048 <_ZN12SoundManager24destroyVehicleSoundPacksEv+0x384>
  543284:	009427d0 	.word	0x009427d0
  543288:	0000284c 	.word	0x0000284c
  54328c:	000044ec 	.word	0x000044ec
  543290:	000041b8 	.word	0x000041b8
  543294:	00000ff4 	.word	0x00000ff4
  543298:	0000313c 	.word	0x0000313c
