/* _ZN11CDrivingHud20toggleDrivingButtonsEb
 * CDrivingHud::toggleDrivingButtons(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29196
 * Address: 0x003f2d24  Size: 0x2d8
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CDrivingHud
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29196
 * Status: analysis listing
 */

003f2d24 <_ZN11CDrivingHud20toggleDrivingButtonsEb>:
  3f2d24:	e92d40d0 	push	{r4, r6, r7, lr}
  3f2d28:	e5d03004 	ldrb	r3, [r0, #4]
  3f2d2c:	e1a04000 	mov	r4, r0
  3f2d30:	e3530000 	cmp	r3, #0	; 0x0
  3f2d34:	08bd80d0 	popeq	{r4, r6, r7, pc}
  3f2d38:	e3510000 	cmp	r1, #0	; 0x0
  3f2d3c:	0a000030 	beq	3f2e04 <_ZN11CDrivingHud20toggleDrivingButtonsEb+0xe0>
  3f2d40:	e1c020d8 	ldrd	r2, [r0, #8]
  3f2d44:	e3a06001 	mov	r6, #1	; 0x1
  3f2d48:	e3a07000 	mov	r7, #0	; 0x0
  3f2d4c:	e0020006 	and	r0, r2, r6
  3f2d50:	e0031007 	and	r1, r3, r7
  3f2d54:	e190c001 	orrs	ip, r0, r1
  3f2d58:	1a00009f 	bne	3f2fdc <_ZN11CDrivingHud20toggleDrivingButtonsEb+0x2b8>
  3f2d5c:	e3a06002 	mov	r6, #2	; 0x2
  3f2d60:	e3a07000 	mov	r7, #0	; 0x0
  3f2d64:	e0020006 	and	r0, r2, r6
  3f2d68:	e0031007 	and	r1, r3, r7
  3f2d6c:	e190c001 	orrs	ip, r0, r1
  3f2d70:	1a000091 	bne	3f2fbc <_ZN11CDrivingHud20toggleDrivingButtonsEb+0x298>
  3f2d74:	e3a06004 	mov	r6, #4	; 0x4
  3f2d78:	e3a07000 	mov	r7, #0	; 0x0
  3f2d7c:	e0020006 	and	r0, r2, r6
  3f2d80:	e0031007 	and	r1, r3, r7
  3f2d84:	e190c001 	orrs	ip, r0, r1
  3f2d88:	1a00007d 	bne	3f2f84 <_ZN11CDrivingHud20toggleDrivingButtonsEb+0x260>
  3f2d8c:	e3a06008 	mov	r6, #8	; 0x8
  3f2d90:	e3a07000 	mov	r7, #0	; 0x0
  3f2d94:	e0020006 	and	r0, r2, r6
  3f2d98:	e0031007 	and	r1, r3, r7
  3f2d9c:	e190c001 	orrs	ip, r0, r1
  3f2da0:	1a000069 	bne	3f2f4c <_ZN11CDrivingHud20toggleDrivingButtonsEb+0x228>
  3f2da4:	e3a06701 	mov	r6, #262144	; 0x40000
  3f2da8:	e3a07000 	mov	r7, #0	; 0x0
  3f2dac:	e0020006 	and	r0, r2, r6
  3f2db0:	e0031007 	and	r1, r3, r7
  3f2db4:	e190c001 	orrs	ip, r0, r1
  3f2db8:	1a00005b 	bne	3f2f2c <_ZN11CDrivingHud20toggleDrivingButtonsEb+0x208>
  3f2dbc:	e3a06702 	mov	r6, #524288	; 0x80000
  3f2dc0:	e3a07000 	mov	r7, #0	; 0x0
  3f2dc4:	e0020006 	and	r0, r2, r6
  3f2dc8:	e0031007 	and	r1, r3, r7
  3f2dcc:	e190c001 	orrs	ip, r0, r1
  3f2dd0:	1a000048 	bne	3f2ef8 <_ZN11CDrivingHud20toggleDrivingButtonsEb+0x1d4>
  3f2dd4:	e3a07c02 	mov	r7, #512	; 0x200
  3f2dd8:	e3a06000 	mov	r6, #0	; 0x0
  3f2ddc:	e0031007 	and	r1, r3, r7
  3f2de0:	e3510000 	cmp	r1, #0	; 0x0
  3f2de4:	08bd80d0 	popeq	{r4, r6, r7, pc}
  3f2de8:	e5943010 	ldr	r3, [r4, #16]
  3f2dec:	e5933090 	ldr	r3, [r3, #144]
  3f2df0:	e1a00003 	mov	r0, r3
  3f2df4:	e5933000 	ldr	r3, [r3]
  3f2df8:	e1a0e00f 	mov	lr, pc
  3f2dfc:	e593f014 	ldr	pc, [r3, #20]
  3f2e00:	e8bd80d0 	pop	{r4, r6, r7, pc}
  3f2e04:	e5903010 	ldr	r3, [r0, #16]
  3f2e08:	e5933038 	ldr	r3, [r3, #56]
  3f2e0c:	e1a00003 	mov	r0, r3
  3f2e10:	e5933000 	ldr	r3, [r3]
  3f2e14:	e1a0e00f 	mov	lr, pc
  3f2e18:	e593f010 	ldr	pc, [r3, #16]
  3f2e1c:	e5943010 	ldr	r3, [r4, #16]
  3f2e20:	e593303c 	ldr	r3, [r3, #60]
  3f2e24:	e1a00003 	mov	r0, r3
  3f2e28:	e5933000 	ldr	r3, [r3]
  3f2e2c:	e1a0e00f 	mov	lr, pc
  3f2e30:	e593f010 	ldr	pc, [r3, #16]
  3f2e34:	e5943010 	ldr	r3, [r4, #16]
  3f2e38:	e5933048 	ldr	r3, [r3, #72]
  3f2e3c:	e1a00003 	mov	r0, r3
  3f2e40:	e5933000 	ldr	r3, [r3]
  3f2e44:	e1a0e00f 	mov	lr, pc
  3f2e48:	e593f010 	ldr	pc, [r3, #16]
  3f2e4c:	e5943010 	ldr	r3, [r4, #16]
  3f2e50:	e593304c 	ldr	r3, [r3, #76]
  3f2e54:	e1a00003 	mov	r0, r3
  3f2e58:	e5933000 	ldr	r3, [r3]
  3f2e5c:	e1a0e00f 	mov	lr, pc
  3f2e60:	e593f010 	ldr	pc, [r3, #16]
  3f2e64:	e5943010 	ldr	r3, [r4, #16]
  3f2e68:	e5933050 	ldr	r3, [r3, #80]
  3f2e6c:	e1a00003 	mov	r0, r3
  3f2e70:	e5933000 	ldr	r3, [r3]
  3f2e74:	e1a0e00f 	mov	lr, pc
  3f2e78:	e593f010 	ldr	pc, [r3, #16]
  3f2e7c:	e5943010 	ldr	r3, [r4, #16]
  3f2e80:	e5933054 	ldr	r3, [r3, #84]
  3f2e84:	e1a00003 	mov	r0, r3
  3f2e88:	e5933000 	ldr	r3, [r3]
  3f2e8c:	e1a0e00f 	mov	lr, pc
  3f2e90:	e593f010 	ldr	pc, [r3, #16]
  3f2e94:	e5943010 	ldr	r3, [r4, #16]
  3f2e98:	e5933068 	ldr	r3, [r3, #104]
  3f2e9c:	e1a00003 	mov	r0, r3
  3f2ea0:	e5933000 	ldr	r3, [r3]
  3f2ea4:	e1a0e00f 	mov	lr, pc
  3f2ea8:	e593f010 	ldr	pc, [r3, #16]
  3f2eac:	e5943010 	ldr	r3, [r4, #16]
  3f2eb0:	e5933070 	ldr	r3, [r3, #112]
  3f2eb4:	e1a00003 	mov	r0, r3
  3f2eb8:	e5933000 	ldr	r3, [r3]
  3f2ebc:	e1a0e00f 	mov	lr, pc
  3f2ec0:	e593f010 	ldr	pc, [r3, #16]
  3f2ec4:	e5943010 	ldr	r3, [r4, #16]
  3f2ec8:	e5933090 	ldr	r3, [r3, #144]
  3f2ecc:	e1a00003 	mov	r0, r3
  3f2ed0:	e5933000 	ldr	r3, [r3]
  3f2ed4:	e1a0e00f 	mov	lr, pc
  3f2ed8:	e593f010 	ldr	pc, [r3, #16]
  3f2edc:	e5943010 	ldr	r3, [r4, #16]
  3f2ee0:	e5933094 	ldr	r3, [r3, #148]
  3f2ee4:	e1a00003 	mov	r0, r3
  3f2ee8:	e5933000 	ldr	r3, [r3]
  3f2eec:	e1a0e00f 	mov	lr, pc
  3f2ef0:	e593f010 	ldr	pc, [r3, #16]
  3f2ef4:	e8bd80d0 	pop	{r4, r6, r7, pc}
  3f2ef8:	e5943010 	ldr	r3, [r4, #16]
  3f2efc:	e3a07c02 	mov	r7, #512	; 0x200
  3f2f00:	e3a06000 	mov	r6, #0	; 0x0
  3f2f04:	e5933070 	ldr	r3, [r3, #112]
  3f2f08:	e1a00003 	mov	r0, r3
  3f2f0c:	e5933000 	ldr	r3, [r3]
  3f2f10:	e1a0e00f 	mov	lr, pc
  3f2f14:	e593f014 	ldr	pc, [r3, #20]
  3f2f18:	e1c420d8 	ldrd	r2, [r4, #8]
  3f2f1c:	e0031007 	and	r1, r3, r7
  3f2f20:	e3510000 	cmp	r1, #0	; 0x0
  3f2f24:	08bd80d0 	popeq	{r4, r6, r7, pc}
  3f2f28:	eaffffae 	b	3f2de8 <_ZN11CDrivingHud20toggleDrivingButtonsEb+0xc4>
  3f2f2c:	e5943010 	ldr	r3, [r4, #16]
  3f2f30:	e5933068 	ldr	r3, [r3, #104]
  3f2f34:	e1a00003 	mov	r0, r3
  3f2f38:	e5933000 	ldr	r3, [r3]
  3f2f3c:	e1a0e00f 	mov	lr, pc
  3f2f40:	e593f014 	ldr	pc, [r3, #20]
  3f2f44:	e1c420d8 	ldrd	r2, [r4, #8]
  3f2f48:	eaffff9b 	b	3f2dbc <_ZN11CDrivingHud20toggleDrivingButtonsEb+0x98>
  3f2f4c:	e5943010 	ldr	r3, [r4, #16]
  3f2f50:	e5933050 	ldr	r3, [r3, #80]
  3f2f54:	e1a00003 	mov	r0, r3
  3f2f58:	e5933000 	ldr	r3, [r3]
  3f2f5c:	e1a0e00f 	mov	lr, pc
  3f2f60:	e593f014 	ldr	pc, [r3, #20]
  3f2f64:	e5943010 	ldr	r3, [r4, #16]
  3f2f68:	e5933054 	ldr	r3, [r3, #84]
  3f2f6c:	e1a00003 	mov	r0, r3
  3f2f70:	e5933000 	ldr	r3, [r3]
  3f2f74:	e1a0e00f 	mov	lr, pc
  3f2f78:	e593f014 	ldr	pc, [r3, #20]
  3f2f7c:	e1c420d8 	ldrd	r2, [r4, #8]
  3f2f80:	eaffff87 	b	3f2da4 <_ZN11CDrivingHud20toggleDrivingButtonsEb+0x80>
  3f2f84:	e5943010 	ldr	r3, [r4, #16]
  3f2f88:	e5933048 	ldr	r3, [r3, #72]
  3f2f8c:	e1a00003 	mov	r0, r3
  3f2f90:	e5933000 	ldr	r3, [r3]
  3f2f94:	e1a0e00f 	mov	lr, pc
  3f2f98:	e593f014 	ldr	pc, [r3, #20]
  3f2f9c:	e5943010 	ldr	r3, [r4, #16]
  3f2fa0:	e593304c 	ldr	r3, [r3, #76]
  3f2fa4:	e1a00003 	mov	r0, r3
  3f2fa8:	e5933000 	ldr	r3, [r3]
  3f2fac:	e1a0e00f 	mov	lr, pc
  3f2fb0:	e593f014 	ldr	pc, [r3, #20]
  3f2fb4:	e1c420d8 	ldrd	r2, [r4, #8]
  3f2fb8:	eaffff73 	b	3f2d8c <_ZN11CDrivingHud20toggleDrivingButtonsEb+0x68>
  3f2fbc:	e5943010 	ldr	r3, [r4, #16]
  3f2fc0:	e593303c 	ldr	r3, [r3, #60]
  3f2fc4:	e1a00003 	mov	r0, r3
  3f2fc8:	e5933000 	ldr	r3, [r3]
  3f2fcc:	e1a0e00f 	mov	lr, pc
  3f2fd0:	e593f014 	ldr	pc, [r3, #20]
  3f2fd4:	e1c420d8 	ldrd	r2, [r4, #8]
  3f2fd8:	eaffff65 	b	3f2d74 <_ZN11CDrivingHud20toggleDrivingButtonsEb+0x50>
  3f2fdc:	e5943010 	ldr	r3, [r4, #16]
  3f2fe0:	e5933038 	ldr	r3, [r3, #56]
  3f2fe4:	e1a00003 	mov	r0, r3
  3f2fe8:	e5933000 	ldr	r3, [r3]
  3f2fec:	e1a0e00f 	mov	lr, pc
  3f2ff0:	e593f014 	ldr	pc, [r3, #20]
  3f2ff4:	e1c420d8 	ldrd	r2, [r4, #8]
  3f2ff8:	eaffff57 	b	3f2d5c <_ZN11CDrivingHud20toggleDrivingButtonsEb+0x38>
