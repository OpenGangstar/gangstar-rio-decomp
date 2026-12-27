/* _ZN11CHudManager4freeEv
 * CHudManager::free()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2410
 * Address: 0x00421978  Size: 0x81c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 2410
 * Status: analysis listing
 */

00421978 <_ZN11CHudManager4freeEv>:
  421978:	e92d4070 	push	{r4, r5, r6, lr}
  42197c:	e1a04000 	mov	r4, r0
  421980:	eb000584 	bl	422f98 <_ZN11CHudManager23unregDrawableComponentsEv>
  421984:	e1a00004 	mov	r0, r4
  421988:	eb000614 	bl	4231e0 <_ZN11CHudManager24unregUpdatableComponentsEv>
  42198c:	e5943084 	ldr	r3, [r4, #132]
  421990:	e3530000 	cmp	r3, #0	; 0x0
  421994:	0a000003 	beq	4219a8 <_ZN11CHudManager4freeEv+0x30>
  421998:	e1a00003 	mov	r0, r3
  42199c:	e5933000 	ldr	r3, [r3]
  4219a0:	e1a0e00f 	mov	lr, pc
  4219a4:	e593f004 	ldr	pc, [r3, #4]
  4219a8:	e5943088 	ldr	r3, [r4, #136]
  4219ac:	e3a02000 	mov	r2, #0	; 0x0
  4219b0:	e5842084 	str	r2, [r4, #132]
  4219b4:	e1530002 	cmp	r3, r2
  4219b8:	0a000003 	beq	4219cc <_ZN11CHudManager4freeEv+0x54>
  4219bc:	e1a00003 	mov	r0, r3
  4219c0:	e5933000 	ldr	r3, [r3]
  4219c4:	e1a0e00f 	mov	lr, pc
  4219c8:	e593f004 	ldr	pc, [r3, #4]
  4219cc:	e594308c 	ldr	r3, [r4, #140]
  4219d0:	e3a02000 	mov	r2, #0	; 0x0
  4219d4:	e5842088 	str	r2, [r4, #136]
  4219d8:	e1530002 	cmp	r3, r2
  4219dc:	0a000003 	beq	4219f0 <_ZN11CHudManager4freeEv+0x78>
  4219e0:	e1a00003 	mov	r0, r3
  4219e4:	e5933000 	ldr	r3, [r3]
  4219e8:	e1a0e00f 	mov	lr, pc
  4219ec:	e593f004 	ldr	pc, [r3, #4]
  4219f0:	e5943090 	ldr	r3, [r4, #144]
  4219f4:	e3a02000 	mov	r2, #0	; 0x0
  4219f8:	e584208c 	str	r2, [r4, #140]
  4219fc:	e1530002 	cmp	r3, r2
  421a00:	0a000003 	beq	421a14 <_ZN11CHudManager4freeEv+0x9c>
  421a04:	e1a00003 	mov	r0, r3
  421a08:	e5933000 	ldr	r3, [r3]
  421a0c:	e1a0e00f 	mov	lr, pc
  421a10:	e593f004 	ldr	pc, [r3, #4]
  421a14:	e5943094 	ldr	r3, [r4, #148]
  421a18:	e3a02000 	mov	r2, #0	; 0x0
  421a1c:	e5842090 	str	r2, [r4, #144]
  421a20:	e1530002 	cmp	r3, r2
  421a24:	0a000003 	beq	421a38 <_ZN11CHudManager4freeEv+0xc0>
  421a28:	e1a00003 	mov	r0, r3
  421a2c:	e5933000 	ldr	r3, [r3]
  421a30:	e1a0e00f 	mov	lr, pc
  421a34:	e593f004 	ldr	pc, [r3, #4]
  421a38:	e5943098 	ldr	r3, [r4, #152]
  421a3c:	e3a02000 	mov	r2, #0	; 0x0
  421a40:	e5842094 	str	r2, [r4, #148]
  421a44:	e1530002 	cmp	r3, r2
  421a48:	0a000003 	beq	421a5c <_ZN11CHudManager4freeEv+0xe4>
  421a4c:	e1a00003 	mov	r0, r3
  421a50:	e5933000 	ldr	r3, [r3]
  421a54:	e1a0e00f 	mov	lr, pc
  421a58:	e593f004 	ldr	pc, [r3, #4]
  421a5c:	e594309c 	ldr	r3, [r4, #156]
  421a60:	e3a02000 	mov	r2, #0	; 0x0
  421a64:	e5842098 	str	r2, [r4, #152]
  421a68:	e1530002 	cmp	r3, r2
  421a6c:	0a000003 	beq	421a80 <_ZN11CHudManager4freeEv+0x108>
  421a70:	e1a00003 	mov	r0, r3
  421a74:	e5933000 	ldr	r3, [r3]
  421a78:	e1a0e00f 	mov	lr, pc
  421a7c:	e593f004 	ldr	pc, [r3, #4]
  421a80:	e59430a0 	ldr	r3, [r4, #160]
  421a84:	e3a02000 	mov	r2, #0	; 0x0
  421a88:	e584209c 	str	r2, [r4, #156]
  421a8c:	e1530002 	cmp	r3, r2
  421a90:	0a000003 	beq	421aa4 <_ZN11CHudManager4freeEv+0x12c>
  421a94:	e1a00003 	mov	r0, r3
  421a98:	e5933000 	ldr	r3, [r3]
  421a9c:	e1a0e00f 	mov	lr, pc
  421aa0:	e593f004 	ldr	pc, [r3, #4]
  421aa4:	e59430bc 	ldr	r3, [r4, #188]
  421aa8:	e3a02000 	mov	r2, #0	; 0x0
  421aac:	e58420a0 	str	r2, [r4, #160]
  421ab0:	e1530002 	cmp	r3, r2
  421ab4:	0a000003 	beq	421ac8 <_ZN11CHudManager4freeEv+0x150>
  421ab8:	e1a00003 	mov	r0, r3
  421abc:	e5933000 	ldr	r3, [r3]
  421ac0:	e1a0e00f 	mov	lr, pc
  421ac4:	e593f004 	ldr	pc, [r3, #4]
  421ac8:	e5943034 	ldr	r3, [r4, #52]
  421acc:	e3a02000 	mov	r2, #0	; 0x0
  421ad0:	e58420bc 	str	r2, [r4, #188]
  421ad4:	e1530002 	cmp	r3, r2
  421ad8:	0a000003 	beq	421aec <_ZN11CHudManager4freeEv+0x174>
  421adc:	e1a00003 	mov	r0, r3
  421ae0:	e5933000 	ldr	r3, [r3]
  421ae4:	e1a0e00f 	mov	lr, pc
  421ae8:	e593f004 	ldr	pc, [r3, #4]
  421aec:	e5943038 	ldr	r3, [r4, #56]
  421af0:	e3a02000 	mov	r2, #0	; 0x0
  421af4:	e5842034 	str	r2, [r4, #52]
  421af8:	e1530002 	cmp	r3, r2
  421afc:	0a000003 	beq	421b10 <_ZN11CHudManager4freeEv+0x198>
  421b00:	e1a00003 	mov	r0, r3
  421b04:	e5933000 	ldr	r3, [r3]
  421b08:	e1a0e00f 	mov	lr, pc
  421b0c:	e593f004 	ldr	pc, [r3, #4]
  421b10:	e594303c 	ldr	r3, [r4, #60]
  421b14:	e3a02000 	mov	r2, #0	; 0x0
  421b18:	e5842038 	str	r2, [r4, #56]
  421b1c:	e1530002 	cmp	r3, r2
  421b20:	0a000003 	beq	421b34 <_ZN11CHudManager4freeEv+0x1bc>
  421b24:	e1a00003 	mov	r0, r3
  421b28:	e5933000 	ldr	r3, [r3]
  421b2c:	e1a0e00f 	mov	lr, pc
  421b30:	e593f004 	ldr	pc, [r3, #4]
  421b34:	e5943068 	ldr	r3, [r4, #104]
  421b38:	e3a02000 	mov	r2, #0	; 0x0
  421b3c:	e584203c 	str	r2, [r4, #60]
  421b40:	e1530002 	cmp	r3, r2
  421b44:	0a000003 	beq	421b58 <_ZN11CHudManager4freeEv+0x1e0>
  421b48:	e1a00003 	mov	r0, r3
  421b4c:	e5933000 	ldr	r3, [r3]
  421b50:	e1a0e00f 	mov	lr, pc
  421b54:	e593f004 	ldr	pc, [r3, #4]
  421b58:	e594306c 	ldr	r3, [r4, #108]
  421b5c:	e3a02000 	mov	r2, #0	; 0x0
  421b60:	e5842068 	str	r2, [r4, #104]
  421b64:	e1530002 	cmp	r3, r2
  421b68:	0a000003 	beq	421b7c <_ZN11CHudManager4freeEv+0x204>
  421b6c:	e1a00003 	mov	r0, r3
  421b70:	e5933000 	ldr	r3, [r3]
  421b74:	e1a0e00f 	mov	lr, pc
  421b78:	e593f004 	ldr	pc, [r3, #4]
  421b7c:	e5943070 	ldr	r3, [r4, #112]
  421b80:	e3a02000 	mov	r2, #0	; 0x0
  421b84:	e584206c 	str	r2, [r4, #108]
  421b88:	e1530002 	cmp	r3, r2
  421b8c:	0a000003 	beq	421ba0 <_ZN11CHudManager4freeEv+0x228>
  421b90:	e1a00003 	mov	r0, r3
  421b94:	e5933000 	ldr	r3, [r3]
  421b98:	e1a0e00f 	mov	lr, pc
  421b9c:	e593f004 	ldr	pc, [r3, #4]
  421ba0:	e5943074 	ldr	r3, [r4, #116]
  421ba4:	e3a02000 	mov	r2, #0	; 0x0
  421ba8:	e5842070 	str	r2, [r4, #112]
  421bac:	e1530002 	cmp	r3, r2
  421bb0:	0a000003 	beq	421bc4 <_ZN11CHudManager4freeEv+0x24c>
  421bb4:	e1a00003 	mov	r0, r3
  421bb8:	e5933000 	ldr	r3, [r3]
  421bbc:	e1a0e00f 	mov	lr, pc
  421bc0:	e593f004 	ldr	pc, [r3, #4]
  421bc4:	e5943078 	ldr	r3, [r4, #120]
  421bc8:	e3a02000 	mov	r2, #0	; 0x0
  421bcc:	e5842074 	str	r2, [r4, #116]
  421bd0:	e1530002 	cmp	r3, r2
  421bd4:	0a000003 	beq	421be8 <_ZN11CHudManager4freeEv+0x270>
  421bd8:	e1a00003 	mov	r0, r3
  421bdc:	e5933000 	ldr	r3, [r3]
  421be0:	e1a0e00f 	mov	lr, pc
  421be4:	e593f004 	ldr	pc, [r3, #4]
  421be8:	e594307c 	ldr	r3, [r4, #124]
  421bec:	e3a02000 	mov	r2, #0	; 0x0
  421bf0:	e5842078 	str	r2, [r4, #120]
  421bf4:	e1530002 	cmp	r3, r2
  421bf8:	0a000003 	beq	421c0c <_ZN11CHudManager4freeEv+0x294>
  421bfc:	e1a00003 	mov	r0, r3
  421c00:	e5933000 	ldr	r3, [r3]
  421c04:	e1a0e00f 	mov	lr, pc
  421c08:	e593f004 	ldr	pc, [r3, #4]
  421c0c:	e5943080 	ldr	r3, [r4, #128]
  421c10:	e3a02000 	mov	r2, #0	; 0x0
  421c14:	e584207c 	str	r2, [r4, #124]
  421c18:	e1530002 	cmp	r3, r2
  421c1c:	0a000003 	beq	421c30 <_ZN11CHudManager4freeEv+0x2b8>
  421c20:	e1a00003 	mov	r0, r3
  421c24:	e5933000 	ldr	r3, [r3]
  421c28:	e1a0e00f 	mov	lr, pc
  421c2c:	e593f004 	ldr	pc, [r3, #4]
  421c30:	e5943058 	ldr	r3, [r4, #88]
  421c34:	e3a02000 	mov	r2, #0	; 0x0
  421c38:	e5842080 	str	r2, [r4, #128]
  421c3c:	e1530002 	cmp	r3, r2
  421c40:	0a000003 	beq	421c54 <_ZN11CHudManager4freeEv+0x2dc>
  421c44:	e1a00003 	mov	r0, r3
  421c48:	e5933000 	ldr	r3, [r3]
  421c4c:	e1a0e00f 	mov	lr, pc
  421c50:	e593f004 	ldr	pc, [r3, #4]
  421c54:	e5943060 	ldr	r3, [r4, #96]
  421c58:	e3a02000 	mov	r2, #0	; 0x0
  421c5c:	e5842058 	str	r2, [r4, #88]
  421c60:	e1530002 	cmp	r3, r2
  421c64:	0a000003 	beq	421c78 <_ZN11CHudManager4freeEv+0x300>
  421c68:	e1a00003 	mov	r0, r3
  421c6c:	e5933000 	ldr	r3, [r3]
  421c70:	e1a0e00f 	mov	lr, pc
  421c74:	e593f004 	ldr	pc, [r3, #4]
  421c78:	e594305c 	ldr	r3, [r4, #92]
  421c7c:	e3a02000 	mov	r2, #0	; 0x0
  421c80:	e5842060 	str	r2, [r4, #96]
  421c84:	e1530002 	cmp	r3, r2
  421c88:	0a000003 	beq	421c9c <_ZN11CHudManager4freeEv+0x324>
  421c8c:	e1a00003 	mov	r0, r3
  421c90:	e5933000 	ldr	r3, [r3]
  421c94:	e1a0e00f 	mov	lr, pc
  421c98:	e593f004 	ldr	pc, [r3, #4]
  421c9c:	e59430c0 	ldr	r3, [r4, #192]
  421ca0:	e3a02000 	mov	r2, #0	; 0x0
  421ca4:	e584205c 	str	r2, [r4, #92]
  421ca8:	e1530002 	cmp	r3, r2
  421cac:	0a000003 	beq	421cc0 <_ZN11CHudManager4freeEv+0x348>
  421cb0:	e1a00003 	mov	r0, r3
  421cb4:	e5933000 	ldr	r3, [r3]
  421cb8:	e1a0e00f 	mov	lr, pc
  421cbc:	e593f004 	ldr	pc, [r3, #4]
  421cc0:	e5943064 	ldr	r3, [r4, #100]
  421cc4:	e3a02000 	mov	r2, #0	; 0x0
  421cc8:	e58420c0 	str	r2, [r4, #192]
  421ccc:	e1530002 	cmp	r3, r2
  421cd0:	0a000003 	beq	421ce4 <_ZN11CHudManager4freeEv+0x36c>
  421cd4:	e1a00003 	mov	r0, r3
  421cd8:	e5933000 	ldr	r3, [r3]
  421cdc:	e1a0e00f 	mov	lr, pc
  421ce0:	e593f004 	ldr	pc, [r3, #4]
  421ce4:	e59430c8 	ldr	r3, [r4, #200]
  421ce8:	e3a02000 	mov	r2, #0	; 0x0
  421cec:	e5842064 	str	r2, [r4, #100]
  421cf0:	e1530002 	cmp	r3, r2
  421cf4:	0a000003 	beq	421d08 <_ZN11CHudManager4freeEv+0x390>
  421cf8:	e1a00003 	mov	r0, r3
  421cfc:	e5933000 	ldr	r3, [r3]
  421d00:	e1a0e00f 	mov	lr, pc
  421d04:	e593f004 	ldr	pc, [r3, #4]
  421d08:	e59430cc 	ldr	r3, [r4, #204]
  421d0c:	e3a02000 	mov	r2, #0	; 0x0
  421d10:	e58420c8 	str	r2, [r4, #200]
  421d14:	e1530002 	cmp	r3, r2
  421d18:	0a000003 	beq	421d2c <_ZN11CHudManager4freeEv+0x3b4>
  421d1c:	e1a00003 	mov	r0, r3
  421d20:	e5933000 	ldr	r3, [r3]
  421d24:	e1a0e00f 	mov	lr, pc
  421d28:	e593f004 	ldr	pc, [r3, #4]
  421d2c:	e59430d4 	ldr	r3, [r4, #212]
  421d30:	e3a02000 	mov	r2, #0	; 0x0
  421d34:	e58420cc 	str	r2, [r4, #204]
  421d38:	e1530002 	cmp	r3, r2
  421d3c:	0a000003 	beq	421d50 <_ZN11CHudManager4freeEv+0x3d8>
  421d40:	e1a00003 	mov	r0, r3
  421d44:	e5933000 	ldr	r3, [r3]
  421d48:	e1a0e00f 	mov	lr, pc
  421d4c:	e593f004 	ldr	pc, [r3, #4]
  421d50:	e59430d0 	ldr	r3, [r4, #208]
  421d54:	e3a02000 	mov	r2, #0	; 0x0
  421d58:	e58420d4 	str	r2, [r4, #212]
  421d5c:	e1530002 	cmp	r3, r2
  421d60:	0a000003 	beq	421d74 <_ZN11CHudManager4freeEv+0x3fc>
  421d64:	e1a00003 	mov	r0, r3
  421d68:	e5933000 	ldr	r3, [r3]
  421d6c:	e1a0e00f 	mov	lr, pc
  421d70:	e593f004 	ldr	pc, [r3, #4]
  421d74:	e59430d8 	ldr	r3, [r4, #216]
  421d78:	e3a02000 	mov	r2, #0	; 0x0
  421d7c:	e58420d0 	str	r2, [r4, #208]
  421d80:	e1530002 	cmp	r3, r2
  421d84:	0a000003 	beq	421d98 <_ZN11CHudManager4freeEv+0x420>
  421d88:	e1a00003 	mov	r0, r3
  421d8c:	e5933000 	ldr	r3, [r3]
  421d90:	e1a0e00f 	mov	lr, pc
  421d94:	e593f004 	ldr	pc, [r3, #4]
  421d98:	e59430dc 	ldr	r3, [r4, #220]
  421d9c:	e3a02000 	mov	r2, #0	; 0x0
  421da0:	e58420d8 	str	r2, [r4, #216]
  421da4:	e1530002 	cmp	r3, r2
  421da8:	0a000003 	beq	421dbc <_ZN11CHudManager4freeEv+0x444>
  421dac:	e1a00003 	mov	r0, r3
  421db0:	e5933000 	ldr	r3, [r3]
  421db4:	e1a0e00f 	mov	lr, pc
  421db8:	e593f004 	ldr	pc, [r3, #4]
  421dbc:	e59430e0 	ldr	r3, [r4, #224]
  421dc0:	e3a02000 	mov	r2, #0	; 0x0
  421dc4:	e58420dc 	str	r2, [r4, #220]
  421dc8:	e1530002 	cmp	r3, r2
  421dcc:	0a000003 	beq	421de0 <_ZN11CHudManager4freeEv+0x468>
  421dd0:	e1a00003 	mov	r0, r3
  421dd4:	e5933000 	ldr	r3, [r3]
  421dd8:	e1a0e00f 	mov	lr, pc
  421ddc:	e593f004 	ldr	pc, [r3, #4]
  421de0:	e59430e4 	ldr	r3, [r4, #228]
  421de4:	e3a02000 	mov	r2, #0	; 0x0
  421de8:	e58420e0 	str	r2, [r4, #224]
  421dec:	e1530002 	cmp	r3, r2
  421df0:	0a000003 	beq	421e04 <_ZN11CHudManager4freeEv+0x48c>
  421df4:	e1a00003 	mov	r0, r3
  421df8:	e5933000 	ldr	r3, [r3]
  421dfc:	e1a0e00f 	mov	lr, pc
  421e00:	e593f004 	ldr	pc, [r3, #4]
  421e04:	e59430e8 	ldr	r3, [r4, #232]
  421e08:	e3a02000 	mov	r2, #0	; 0x0
  421e0c:	e58420e4 	str	r2, [r4, #228]
  421e10:	e1530002 	cmp	r3, r2
  421e14:	0a000003 	beq	421e28 <_ZN11CHudManager4freeEv+0x4b0>
  421e18:	e1a00003 	mov	r0, r3
  421e1c:	e5933000 	ldr	r3, [r3]
  421e20:	e1a0e00f 	mov	lr, pc
  421e24:	e593f004 	ldr	pc, [r3, #4]
  421e28:	e59430ec 	ldr	r3, [r4, #236]
  421e2c:	e3a02000 	mov	r2, #0	; 0x0
  421e30:	e58420e8 	str	r2, [r4, #232]
  421e34:	e1530002 	cmp	r3, r2
  421e38:	0a000003 	beq	421e4c <_ZN11CHudManager4freeEv+0x4d4>
  421e3c:	e1a00003 	mov	r0, r3
  421e40:	e5933000 	ldr	r3, [r3]
  421e44:	e1a0e00f 	mov	lr, pc
  421e48:	e593f004 	ldr	pc, [r3, #4]
  421e4c:	e59430f8 	ldr	r3, [r4, #248]
  421e50:	e3a02000 	mov	r2, #0	; 0x0
  421e54:	e58420ec 	str	r2, [r4, #236]
  421e58:	e1530002 	cmp	r3, r2
  421e5c:	0a000003 	beq	421e70 <_ZN11CHudManager4freeEv+0x4f8>
  421e60:	e1a00003 	mov	r0, r3
  421e64:	e5933000 	ldr	r3, [r3]
  421e68:	e1a0e00f 	mov	lr, pc
  421e6c:	e593f004 	ldr	pc, [r3, #4]
  421e70:	e59430fc 	ldr	r3, [r4, #252]
  421e74:	e3a02000 	mov	r2, #0	; 0x0
  421e78:	e58420f8 	str	r2, [r4, #248]
  421e7c:	e1530002 	cmp	r3, r2
  421e80:	0a000003 	beq	421e94 <_ZN11CHudManager4freeEv+0x51c>
  421e84:	e1a00003 	mov	r0, r3
  421e88:	e5933000 	ldr	r3, [r3]
  421e8c:	e1a0e00f 	mov	lr, pc
  421e90:	e593f004 	ldr	pc, [r3, #4]
  421e94:	e59430ac 	ldr	r3, [r4, #172]
  421e98:	e3a02000 	mov	r2, #0	; 0x0
  421e9c:	e58420fc 	str	r2, [r4, #252]
  421ea0:	e1530002 	cmp	r3, r2
  421ea4:	0a000003 	beq	421eb8 <_ZN11CHudManager4freeEv+0x540>
  421ea8:	e1a00003 	mov	r0, r3
  421eac:	e5933000 	ldr	r3, [r3]
  421eb0:	e1a0e00f 	mov	lr, pc
  421eb4:	e593f004 	ldr	pc, [r3, #4]
  421eb8:	e59430b0 	ldr	r3, [r4, #176]
  421ebc:	e3a02000 	mov	r2, #0	; 0x0
  421ec0:	e58420ac 	str	r2, [r4, #172]
  421ec4:	e1530002 	cmp	r3, r2
  421ec8:	0a000003 	beq	421edc <_ZN11CHudManager4freeEv+0x564>
  421ecc:	e1a00003 	mov	r0, r3
  421ed0:	e5933000 	ldr	r3, [r3]
  421ed4:	e1a0e00f 	mov	lr, pc
  421ed8:	e593f004 	ldr	pc, [r3, #4]
  421edc:	e59430b4 	ldr	r3, [r4, #180]
  421ee0:	e3a02000 	mov	r2, #0	; 0x0
  421ee4:	e58420b0 	str	r2, [r4, #176]
  421ee8:	e1530002 	cmp	r3, r2
  421eec:	0a000003 	beq	421f00 <_ZN11CHudManager4freeEv+0x588>
  421ef0:	e1a00003 	mov	r0, r3
  421ef4:	e5933000 	ldr	r3, [r3]
  421ef8:	e1a0e00f 	mov	lr, pc
  421efc:	e593f004 	ldr	pc, [r3, #4]
  421f00:	e59430b8 	ldr	r3, [r4, #184]
  421f04:	e3a02000 	mov	r2, #0	; 0x0
  421f08:	e58420b4 	str	r2, [r4, #180]
  421f0c:	e1530002 	cmp	r3, r2
  421f10:	0a000003 	beq	421f24 <_ZN11CHudManager4freeEv+0x5ac>
  421f14:	e1a00003 	mov	r0, r3
  421f18:	e5933000 	ldr	r3, [r3]
  421f1c:	e1a0e00f 	mov	lr, pc
  421f20:	e593f004 	ldr	pc, [r3, #4]
  421f24:	e59430a8 	ldr	r3, [r4, #168]
  421f28:	e3a02000 	mov	r2, #0	; 0x0
  421f2c:	e58420b8 	str	r2, [r4, #184]
  421f30:	e1530002 	cmp	r3, r2
  421f34:	0a000003 	beq	421f48 <_ZN11CHudManager4freeEv+0x5d0>
  421f38:	e1a00003 	mov	r0, r3
  421f3c:	e5933000 	ldr	r3, [r3]
  421f40:	e1a0e00f 	mov	lr, pc
  421f44:	e593f004 	ldr	pc, [r3, #4]
  421f48:	e594500c 	ldr	r5, [r4, #12]
  421f4c:	e3a03000 	mov	r3, #0	; 0x0
  421f50:	e58430a8 	str	r3, [r4, #168]
  421f54:	e1550003 	cmp	r5, r3
  421f58:	0a000003 	beq	421f6c <_ZN11CHudManager4freeEv+0x5f4>
  421f5c:	e1a00005 	mov	r0, r5
  421f60:	ebff3fa3 	bl	3f1df4 <_ZN11CDrivingHudD1Ev>
  421f64:	e1a00005 	mov	r0, r5
  421f68:	ebfda9bd 	bl	38c664 <_ZdlPv>
  421f6c:	e5945010 	ldr	r5, [r4, #16]
  421f70:	e3a03000 	mov	r3, #0	; 0x0
  421f74:	e584300c 	str	r3, [r4, #12]
  421f78:	e1550003 	cmp	r5, r3
  421f7c:	0a000003 	beq	421f90 <_ZN11CHudManager4freeEv+0x618>
  421f80:	e1a00005 	mov	r0, r5
  421f84:	ebff4443 	bl	3f3098 <_ZN10CFlyingHudD1Ev>
  421f88:	e1a00005 	mov	r0, r5
  421f8c:	ebfda9b4 	bl	38c664 <_ZdlPv>
  421f90:	e5945008 	ldr	r5, [r4, #8]
  421f94:	e3a03000 	mov	r3, #0	; 0x0
  421f98:	e5843010 	str	r3, [r4, #16]
  421f9c:	e1550003 	cmp	r5, r3
  421fa0:	0a000003 	beq	421fb4 <_ZN11CHudManager4freeEv+0x63c>
  421fa4:	e1a00005 	mov	r0, r5
  421fa8:	eb000ed2 	bl	425af8 <_ZN11CWalkingHudD1Ev>
  421fac:	e1a00005 	mov	r0, r5
  421fb0:	ebfda9ab 	bl	38c664 <_ZdlPv>
  421fb4:	e5945014 	ldr	r5, [r4, #20]
  421fb8:	e3a03000 	mov	r3, #0	; 0x0
  421fbc:	e5843008 	str	r3, [r4, #8]
  421fc0:	e1550003 	cmp	r5, r3
  421fc4:	0a000003 	beq	421fd8 <_ZN11CHudManager4freeEv+0x660>
  421fc8:	e1a00005 	mov	r0, r5
  421fcc:	eb0012e8 	bl	426b74 <_ZN10CSniperHudD1Ev>
  421fd0:	e1a00005 	mov	r0, r5
  421fd4:	ebfda9a2 	bl	38c664 <_ZdlPv>
  421fd8:	e5945018 	ldr	r5, [r4, #24]
  421fdc:	e3a03000 	mov	r3, #0	; 0x0
  421fe0:	e5843014 	str	r3, [r4, #20]
  421fe4:	e1550003 	cmp	r5, r3
  421fe8:	0a000003 	beq	421ffc <_ZN11CHudManager4freeEv+0x684>
  421fec:	e1a00005 	mov	r0, r5
  421ff0:	ebff3de6 	bl	3f1790 <_ZN10CCameraHudD1Ev>
  421ff4:	e1a00005 	mov	r0, r5
  421ff8:	ebfda999 	bl	38c664 <_ZdlPv>
  421ffc:	e594501c 	ldr	r5, [r4, #28]
  422000:	e3a03000 	mov	r3, #0	; 0x0
  422004:	e5843018 	str	r3, [r4, #24]
  422008:	e1550003 	cmp	r5, r3
  42200c:	0a000003 	beq	422020 <_ZN11CHudManager4freeEv+0x6a8>
  422010:	e1a00005 	mov	r0, r5
  422014:	eb000cef 	bl	4253d8 <_ZN14CJetpackingHudD1Ev>
  422018:	e1a00005 	mov	r0, r5
  42201c:	ebfda990 	bl	38c664 <_ZdlPv>
  422020:	e59430f0 	ldr	r3, [r4, #240]
  422024:	e3a02000 	mov	r2, #0	; 0x0
  422028:	e584201c 	str	r2, [r4, #28]
  42202c:	e1530002 	cmp	r3, r2
  422030:	0a000003 	beq	422044 <_ZN11CHudManager4freeEv+0x6cc>
  422034:	e1a00003 	mov	r0, r3
  422038:	e5933000 	ldr	r3, [r3]
  42203c:	e1a0e00f 	mov	lr, pc
  422040:	e593f004 	ldr	pc, [r3, #4]
  422044:	e59430f4 	ldr	r3, [r4, #244]
  422048:	e3a02000 	mov	r2, #0	; 0x0
  42204c:	e58420f0 	str	r2, [r4, #240]
  422050:	e1530002 	cmp	r3, r2
  422054:	0a000003 	beq	422068 <_ZN11CHudManager4freeEv+0x6f0>
  422058:	e1a00003 	mov	r0, r3
  42205c:	e5933000 	ldr	r3, [r3]
  422060:	e1a0e00f 	mov	lr, pc
  422064:	e593f004 	ldr	pc, [r3, #4]
  422068:	e5943040 	ldr	r3, [r4, #64]
  42206c:	e3a02000 	mov	r2, #0	; 0x0
  422070:	e58420f4 	str	r2, [r4, #244]
  422074:	e1530002 	cmp	r3, r2
  422078:	0a000003 	beq	42208c <_ZN11CHudManager4freeEv+0x714>
  42207c:	e1a00003 	mov	r0, r3
  422080:	e5933000 	ldr	r3, [r3]
  422084:	e1a0e00f 	mov	lr, pc
  422088:	e593f004 	ldr	pc, [r3, #4]
  42208c:	e5943044 	ldr	r3, [r4, #68]
  422090:	e3a02000 	mov	r2, #0	; 0x0
  422094:	e5842040 	str	r2, [r4, #64]
  422098:	e1530002 	cmp	r3, r2
  42209c:	0a000003 	beq	4220b0 <_ZN11CHudManager4freeEv+0x738>
  4220a0:	e1a00003 	mov	r0, r3
  4220a4:	e5933000 	ldr	r3, [r3]
  4220a8:	e1a0e00f 	mov	lr, pc
  4220ac:	e593f004 	ldr	pc, [r3, #4]
  4220b0:	e5943048 	ldr	r3, [r4, #72]
  4220b4:	e3a02000 	mov	r2, #0	; 0x0
  4220b8:	e5842044 	str	r2, [r4, #68]
  4220bc:	e1530002 	cmp	r3, r2
  4220c0:	0a000003 	beq	4220d4 <_ZN11CHudManager4freeEv+0x75c>
  4220c4:	e1a00003 	mov	r0, r3
  4220c8:	e5933000 	ldr	r3, [r3]
  4220cc:	e1a0e00f 	mov	lr, pc
  4220d0:	e593f004 	ldr	pc, [r3, #4]
  4220d4:	e594304c 	ldr	r3, [r4, #76]
  4220d8:	e3a02000 	mov	r2, #0	; 0x0
  4220dc:	e5842048 	str	r2, [r4, #72]
  4220e0:	e1530002 	cmp	r3, r2
  4220e4:	0a000003 	beq	4220f8 <_ZN11CHudManager4freeEv+0x780>
  4220e8:	e1a00003 	mov	r0, r3
  4220ec:	e5933000 	ldr	r3, [r3]
  4220f0:	e1a0e00f 	mov	lr, pc
  4220f4:	e593f004 	ldr	pc, [r3, #4]
  4220f8:	e5943050 	ldr	r3, [r4, #80]
  4220fc:	e3a02000 	mov	r2, #0	; 0x0
  422100:	e584204c 	str	r2, [r4, #76]
  422104:	e1530002 	cmp	r3, r2
  422108:	0a000003 	beq	42211c <_ZN11CHudManager4freeEv+0x7a4>
  42210c:	e1a00003 	mov	r0, r3
  422110:	e5933000 	ldr	r3, [r3]
  422114:	e1a0e00f 	mov	lr, pc
  422118:	e593f004 	ldr	pc, [r3, #4]
  42211c:	e5943054 	ldr	r3, [r4, #84]
  422120:	e3a02000 	mov	r2, #0	; 0x0
  422124:	e5842050 	str	r2, [r4, #80]
  422128:	e1530002 	cmp	r3, r2
  42212c:	0a000003 	beq	422140 <_ZN11CHudManager4freeEv+0x7c8>
  422130:	e1a00003 	mov	r0, r3
  422134:	e5933000 	ldr	r3, [r3]
  422138:	e1a0e00f 	mov	lr, pc
  42213c:	e593f004 	ldr	pc, [r3, #4]
  422140:	e59430a4 	ldr	r3, [r4, #164]
  422144:	e3a02000 	mov	r2, #0	; 0x0
  422148:	e5842054 	str	r2, [r4, #84]
  42214c:	e1530002 	cmp	r3, r2
  422150:	0a000003 	beq	422164 <_ZN11CHudManager4freeEv+0x7ec>
  422154:	e1a00003 	mov	r0, r3
  422158:	e5933000 	ldr	r3, [r3]
  42215c:	e1a0e00f 	mov	lr, pc
  422160:	e593f004 	ldr	pc, [r3, #4]
  422164:	e59430c4 	ldr	r3, [r4, #196]
  422168:	e3a02000 	mov	r2, #0	; 0x0
  42216c:	e58420a4 	str	r2, [r4, #164]
  422170:	e1530002 	cmp	r3, r2
  422174:	0a000003 	beq	422188 <_ZN11CHudManager4freeEv+0x810>
  422178:	e1a00003 	mov	r0, r3
  42217c:	e5933000 	ldr	r3, [r3]
  422180:	e1a0e00f 	mov	lr, pc
  422184:	e593f004 	ldr	pc, [r3, #4]
  422188:	e3a03000 	mov	r3, #0	; 0x0
  42218c:	e58430c4 	str	r3, [r4, #196]
  422190:	e8bd8070 	pop	{r4, r5, r6, pc}
