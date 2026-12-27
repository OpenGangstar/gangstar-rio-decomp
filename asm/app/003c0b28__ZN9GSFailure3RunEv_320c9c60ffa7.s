/* _ZN9GSFailure3RunEv
 * GSFailure::Run()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6030
 * Address: 0x003c0b28  Size: 0x428
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSFailure
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6030
 * Status: analysis listing
 */

003c0b28 <_ZN9GSFailure3RunEv>:
  3c0b28:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3c0b2c:	eb05029c 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  3c0b30:	e59f43dc 	ldr	r4, [pc, #988]	; 3c0f14 <_ZN9GSFailure3RunEv+0x3ec>
  3c0b34:	ebff27ef 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3c0b38:	eb018f0c 	bl	424770 <_ZN11CHudManager14activateScreenEv>
  3c0b3c:	e08f4004 	add	r4, pc, r4
  3c0b40:	ebff407a 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3c0b44:	eb060766 	bl	5428e4 <_ZN12SoundManager11endCutsceneEv>
  3c0b48:	eb0280d3 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  3c0b4c:	e5903004 	ldr	r3, [r0, #4]
  3c0b50:	e5d33040 	ldrb	r3, [r3, #64]
  3c0b54:	e3530000 	cmp	r3, #0	; 0x0
  3c0b58:	0a000060 	beq	3c0ce0 <_ZN9GSFailure3RunEv+0x1b8>
  3c0b5c:	e59f53b4 	ldr	r5, [pc, #948]	; 3c0f18 <_ZN9GSFailure3RunEv+0x3f0>
  3c0b60:	e7943005 	ldr	r3, [r4, r5]
  3c0b64:	e5933000 	ldr	r3, [r3]
  3c0b68:	e1a00003 	mov	r0, r3
  3c0b6c:	e5933000 	ldr	r3, [r3]
  3c0b70:	e1a0e00f 	mov	lr, pc
  3c0b74:	e593f098 	ldr	pc, [r3, #152]
  3c0b78:	e3500000 	cmp	r0, #0	; 0x0
  3c0b7c:	1a000086 	bne	3c0d9c <_ZN9GSFailure3RunEv+0x274>
  3c0b80:	e7946005 	ldr	r6, [r4, r5]
  3c0b84:	e5963000 	ldr	r3, [r6]
  3c0b88:	e5d328fa 	ldrb	r2, [r3, #2298]
  3c0b8c:	e3520000 	cmp	r2, #0	; 0x0
  3c0b90:	0a000026 	beq	3c0c30 <_ZN9GSFailure3RunEv+0x108>
  3c0b94:	e5d32af0 	ldrb	r2, [r3, #2800]
  3c0b98:	e3520000 	cmp	r2, #0	; 0x0
  3c0b9c:	0a000023 	beq	3c0c30 <_ZN9GSFailure3RunEv+0x108>
  3c0ba0:	ebff27d4 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3c0ba4:	eb018ef5 	bl	424780 <_ZN11CHudManager16deactivateScreenEv>
  3c0ba8:	e59f336c 	ldr	r3, [pc, #876]	; 3c0f1c <_ZN9GSFailure3RunEv+0x3f4>
  3c0bac:	e7940003 	ldr	r0, [r4, r3]
  3c0bb0:	eb027e0c 	bl	4603e8 <_ZN18AchievementManager15recordNbArrestsEv>
  3c0bb4:	eb0280b8 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  3c0bb8:	e5903004 	ldr	r3, [r0, #4]
  3c0bbc:	e5d33040 	ldrb	r3, [r3, #64]
  3c0bc0:	e3530000 	cmp	r3, #0	; 0x0
  3c0bc4:	18bd81f0 	popne	{r4, r5, r6, r7, r8, pc}
  3c0bc8:	ebff4095 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  3c0bcc:	e5961000 	ldr	r1, [r6]
  3c0bd0:	eb022da9 	bl	44c27c <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostEP6Player>
  3c0bd4:	e1a07000 	mov	r7, r0
  3c0bd8:	eb0280af 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  3c0bdc:	eb0283a3 	bl	461a70 <_ZNK12StoryManager11isInMissionEv>
  3c0be0:	e3500000 	cmp	r0, #0	; 0x0
  3c0be4:	0a0000bc 	beq	3c0edc <_ZN9GSFailure3RunEv+0x3b4>
  3c0be8:	e7945005 	ldr	r5, [r4, r5]
  3c0bec:	e3a01000 	mov	r1, #0	; 0x0
  3c0bf0:	e5953000 	ldr	r3, [r5]
  3c0bf4:	e1a00003 	mov	r0, r3
  3c0bf8:	e5933000 	ldr	r3, [r3]
  3c0bfc:	e1a0e00f 	mov	lr, pc
  3c0c00:	e593f204 	ldr	pc, [r3, #516]
  3c0c04:	e59f1314 	ldr	r1, [pc, #788]	; 3c0f20 <_ZN9GSFailure3RunEv+0x3f8>
  3c0c08:	e5952000 	ldr	r2, [r5]
  3c0c0c:	e3a03000 	mov	r3, #0	; 0x0
  3c0c10:	e7940001 	ldr	r0, [r4, r1]
  3c0c14:	e59f1308 	ldr	r1, [pc, #776]	; 3c0f24 <_ZN9GSFailure3RunEv+0x3fc>
  3c0c18:	e5c03000 	strb	r3, [r0]
  3c0c1c:	e7941001 	ldr	r1, [r4, r1]
  3c0c20:	e5813000 	str	r3, [r1]
  3c0c24:	e3a03001 	mov	r3, #1	; 0x1
  3c0c28:	e5c23af2 	strb	r3, [r2, #2802]
  3c0c2c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3c0c30:	e5d33af2 	ldrb	r3, [r3, #2802]
  3c0c34:	e3530000 	cmp	r3, #0	; 0x0
  3c0c38:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  3c0c3c:	ebff3ff7 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3c0c40:	e7946005 	ldr	r6, [r4, r5]
  3c0c44:	e3a030c1 	mov	r3, #193	; 0xc1
  3c0c48:	e3a01000 	mov	r1, #0	; 0x0
  3c0c4c:	e5962000 	ldr	r2, [r6]
  3c0c50:	e5922c14 	ldr	r2, [r2, #3092]
  3c0c54:	eb0658cd 	bl	556f90 <_ZN13ScriptManager20freezeRunningScriptsEPK6ScriptN6Player8eContextEi>
  3c0c58:	e3001183 	movw	r1, #387	; 0x183
  3c0c5c:	e3a02000 	mov	r2, #0	; 0x0
  3c0c60:	e5960000 	ldr	r0, [r6]
  3c0c64:	eb03cf4d 	bl	4b49a0 <_ZN6Player7RespawnEib>
  3c0c68:	eb02808b 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  3c0c6c:	eb02837f 	bl	461a70 <_ZNK12StoryManager11isInMissionEv>
  3c0c70:	e2507000 	subs	r7, r0, #0	; 0x0
  3c0c74:	0a000076 	beq	3c0e54 <_ZN9GSFailure3RunEv+0x32c>
  3c0c78:	ebff4069 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  3c0c7c:	e5961000 	ldr	r1, [r6]
  3c0c80:	eb022d7d 	bl	44c27c <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostEP6Player>
  3c0c84:	e2507000 	subs	r7, r0, #0	; 0x0
  3c0c88:	da000086 	ble	3c0ea8 <_ZN9GSFailure3RunEv+0x380>
  3c0c8c:	e5960000 	ldr	r0, [r6]
  3c0c90:	eb03d1a7 	bl	4b5334 <_ZN6Player7getCashEv>
  3c0c94:	e59f328c 	ldr	r3, [pc, #652]	; 3c0f28 <_ZN9GSFailure3RunEv+0x400>
  3c0c98:	e7943003 	ldr	r3, [r4, r3]
  3c0c9c:	e5933000 	ldr	r3, [r3]
  3c0ca0:	e0877003 	add	r7, r7, r3
  3c0ca4:	e1500007 	cmp	r0, r7
  3c0ca8:	ba00007e 	blt	3c0ea8 <_ZN9GSFailure3RunEv+0x380>
  3c0cac:	e59f3278 	ldr	r3, [pc, #632]	; 3c0f2c <_ZN9GSFailure3RunEv+0x404>
  3c0cb0:	e3a01000 	mov	r1, #0	; 0x0
  3c0cb4:	e5962000 	ldr	r2, [r6]
  3c0cb8:	e7943003 	ldr	r3, [r4, r3]
  3c0cbc:	e5c21af2 	strb	r1, [r2, #2802]
  3c0cc0:	e3a02001 	mov	r2, #1	; 0x1
  3c0cc4:	e5c32000 	strb	r2, [r3]
  3c0cc8:	eb028073 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  3c0ccc:	e59f325c 	ldr	r3, [pc, #604]	; 3c0f30 <_ZN9GSFailure3RunEv+0x408>
  3c0cd0:	e3a02064 	mov	r2, #100	; 0x64
  3c0cd4:	e7943003 	ldr	r3, [r4, r3]
  3c0cd8:	e5832000 	str	r2, [r3]
  3c0cdc:	ea000066 	b	3c0e7c <_ZN9GSFailure3RunEv+0x354>
  3c0ce0:	e59f324c 	ldr	r3, [pc, #588]	; 3c0f34 <_ZN9GSFailure3RunEv+0x40c>
  3c0ce4:	e7947003 	ldr	r7, [r4, r3]
  3c0ce8:	e5d76000 	ldrb	r6, [r7]
  3c0cec:	e3560000 	cmp	r6, #0	; 0x0
  3c0cf0:	0a00003d 	beq	3c0dec <_ZN9GSFailure3RunEv+0x2c4>
  3c0cf4:	e59f521c 	ldr	r5, [pc, #540]	; 3c0f18 <_ZN9GSFailure3RunEv+0x3f0>
  3c0cf8:	e59f3238 	ldr	r3, [pc, #568]	; 3c0f38 <_ZN9GSFailure3RunEv+0x410>
  3c0cfc:	e7946003 	ldr	r6, [r4, r3]
  3c0d00:	e5d67000 	ldrb	r7, [r6]
  3c0d04:	e3570000 	cmp	r7, #0	; 0x0
  3c0d08:	1a000012 	bne	3c0d58 <_ZN9GSFailure3RunEv+0x230>
  3c0d0c:	e7943005 	ldr	r3, [r4, r5]
  3c0d10:	e5933000 	ldr	r3, [r3]
  3c0d14:	e5d328fa 	ldrb	r2, [r3, #2298]
  3c0d18:	e3520000 	cmp	r2, #0	; 0x0
  3c0d1c:	0a00000d 	beq	3c0d58 <_ZN9GSFailure3RunEv+0x230>
  3c0d20:	e5d33af0 	ldrb	r3, [r3, #2800]
  3c0d24:	e3530000 	cmp	r3, #0	; 0x0
  3c0d28:	0a00000a 	beq	3c0d58 <_ZN9GSFailure3RunEv+0x230>
  3c0d2c:	ebff3fbb 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3c0d30:	e59f1204 	ldr	r1, [pc, #516]	; 3c0f3c <_ZN9GSFailure3RunEv+0x414>
  3c0d34:	e1a02007 	mov	r2, r7
  3c0d38:	e08f1001 	add	r1, pc, r1
  3c0d3c:	eb06567c 	bl	556734 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE>
  3c0d40:	e3a01002 	mov	r1, #2	; 0x2
  3c0d44:	e3e02000 	mvn	r2, #0	; 0x0
  3c0d48:	eb0309e8 	bl	4834f0 <_ZN6Script8setStateENS_6eStateEN6Player8eContextE>
  3c0d4c:	e3a03001 	mov	r3, #1	; 0x1
  3c0d50:	e5c63000 	strb	r3, [r6]
  3c0d54:	eaffff81 	b	3c0b60 <_ZN9GSFailure3RunEv+0x38>
  3c0d58:	e59f31e0 	ldr	r3, [pc, #480]	; 3c0f40 <_ZN9GSFailure3RunEv+0x418>
  3c0d5c:	e7947003 	ldr	r7, [r4, r3]
  3c0d60:	e5d76000 	ldrb	r6, [r7]
  3c0d64:	e3560000 	cmp	r6, #0	; 0x0
  3c0d68:	1affff7c 	bne	3c0b60 <_ZN9GSFailure3RunEv+0x38>
  3c0d6c:	ebff3fab 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3c0d70:	e7942005 	ldr	r2, [r4, r5]
  3c0d74:	e1a01006 	mov	r1, r6
  3c0d78:	e3a030c1 	mov	r3, #193	; 0xc1
  3c0d7c:	e5922000 	ldr	r2, [r2]
  3c0d80:	e5922c14 	ldr	r2, [r2, #3092]
  3c0d84:	eb065881 	bl	556f90 <_ZN13ScriptManager20freezeRunningScriptsEPK6ScriptN6Player8eContextEi>
  3c0d88:	ebff3fa4 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3c0d8c:	e59f11b0 	ldr	r1, [pc, #432]	; 3c0f44 <_ZN9GSFailure3RunEv+0x41c>
  3c0d90:	e1a02006 	mov	r2, r6
  3c0d94:	e08f1001 	add	r1, pc, r1
  3c0d98:	ea000026 	b	3c0e38 <_ZN9GSFailure3RunEv+0x310>
  3c0d9c:	eb02803e 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  3c0da0:	e5903004 	ldr	r3, [r0, #4]
  3c0da4:	e5d33040 	ldrb	r3, [r3, #64]
  3c0da8:	e3530000 	cmp	r3, #0	; 0x0
  3c0dac:	059f3194 	ldreq	r3, [pc, #404]	; 3c0f48 <_ZN9GSFailure3RunEv+0x420>
  3c0db0:	03a02e7d 	moveq	r2, #2000	; 0x7d0
  3c0db4:	07943003 	ldreq	r3, [r4, r3]
  3c0db8:	05832000 	streq	r2, [r3]
  3c0dbc:	ebff274d 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3c0dc0:	e7942005 	ldr	r2, [r4, r5]
  3c0dc4:	e5923000 	ldr	r3, [r2]
  3c0dc8:	e59010c8 	ldr	r1, [r0, #200]
  3c0dcc:	e3510000 	cmp	r1, #0	; 0x0
  3c0dd0:	15813084 	strne	r3, [r1, #132]
  3c0dd4:	e3a01f61 	mov	r1, #388	; 0x184
  3c0dd8:	15923000 	ldrne	r3, [r2]
  3c0ddc:	e3a02000 	mov	r2, #0	; 0x0
  3c0de0:	e1a00003 	mov	r0, r3
  3c0de4:	eb03ceed 	bl	4b49a0 <_ZN6Player7RespawnEib>
  3c0de8:	eaffff64 	b	3c0b80 <_ZN9GSFailure3RunEv+0x58>
  3c0dec:	e59f5124 	ldr	r5, [pc, #292]	; 3c0f18 <_ZN9GSFailure3RunEv+0x3f0>
  3c0df0:	e7948005 	ldr	r8, [r4, r5]
  3c0df4:	e5983000 	ldr	r3, [r8]
  3c0df8:	e1a00003 	mov	r0, r3
  3c0dfc:	e5933000 	ldr	r3, [r3]
  3c0e00:	e1a0e00f 	mov	lr, pc
  3c0e04:	e593f098 	ldr	pc, [r3, #152]
  3c0e08:	e3500000 	cmp	r0, #0	; 0x0
  3c0e0c:	0affffb9 	beq	3c0cf8 <_ZN9GSFailure3RunEv+0x1d0>
  3c0e10:	ebff3f82 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3c0e14:	e5982000 	ldr	r2, [r8]
  3c0e18:	e1a01006 	mov	r1, r6
  3c0e1c:	e3a030c1 	mov	r3, #193	; 0xc1
  3c0e20:	e5922c14 	ldr	r2, [r2, #3092]
  3c0e24:	eb065859 	bl	556f90 <_ZN13ScriptManager20freezeRunningScriptsEPK6ScriptN6Player8eContextEi>
  3c0e28:	ebff3f7c 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3c0e2c:	e59f1118 	ldr	r1, [pc, #280]	; 3c0f4c <_ZN9GSFailure3RunEv+0x424>
  3c0e30:	e1a02006 	mov	r2, r6
  3c0e34:	e08f1001 	add	r1, pc, r1
  3c0e38:	eb06563d 	bl	556734 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE>
  3c0e3c:	e3a01002 	mov	r1, #2	; 0x2
  3c0e40:	e3e02000 	mvn	r2, #0	; 0x0
  3c0e44:	eb0309a9 	bl	4834f0 <_ZN6Script8setStateENS_6eStateEN6Player8eContextE>
  3c0e48:	e3a03001 	mov	r3, #1	; 0x1
  3c0e4c:	e5c73000 	strb	r3, [r7]
  3c0e50:	eaffff42 	b	3c0b60 <_ZN9GSFailure3RunEv+0x38>
  3c0e54:	ebff3ff2 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  3c0e58:	e5963000 	ldr	r3, [r6]
  3c0e5c:	e3a02001 	mov	r2, #1	; 0x1
  3c0e60:	e5931700 	ldr	r1, [r3, #1792]
  3c0e64:	eb022881 	bl	44b070 <_ZN13WeaponManager24lockWeaponInCarryingListER11WeaponInfosb>
  3c0e68:	e5960000 	ldr	r0, [r6]
  3c0e6c:	e1a01007 	mov	r1, r7
  3c0e70:	eb03d194 	bl	4b54c8 <_ZN6Player8setArmorEi>
  3c0e74:	e5963000 	ldr	r3, [r6]
  3c0e78:	e583760c 	str	r7, [r3, #1548]
  3c0e7c:	ebff271d 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3c0e80:	e7943005 	ldr	r3, [r4, r5]
  3c0e84:	e5933000 	ldr	r3, [r3]
  3c0e88:	e59020c8 	ldr	r2, [r0, #200]
  3c0e8c:	e3520000 	cmp	r2, #0	; 0x0
  3c0e90:	15823084 	strne	r3, [r2, #132]
  3c0e94:	e3a02000 	mov	r2, #0	; 0x0
  3c0e98:	e59f3080 	ldr	r3, [pc, #128]	; 3c0f20 <_ZN9GSFailure3RunEv+0x3f8>
  3c0e9c:	e7943003 	ldr	r3, [r4, r3]
  3c0ea0:	e5c32000 	strb	r2, [r3]
  3c0ea4:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3c0ea8:	ebff3fdd 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  3c0eac:	e7946005 	ldr	r6, [r4, r5]
  3c0eb0:	e3a02001 	mov	r2, #1	; 0x1
  3c0eb4:	e5963000 	ldr	r3, [r6]
  3c0eb8:	e5931700 	ldr	r1, [r3, #1792]
  3c0ebc:	eb02286b 	bl	44b070 <_ZN13WeaponManager24lockWeaponInCarryingListER11WeaponInfosb>
  3c0ec0:	e5960000 	ldr	r0, [r6]
  3c0ec4:	e3a01000 	mov	r1, #0	; 0x0
  3c0ec8:	eb03d17e 	bl	4b54c8 <_ZN6Player8setArmorEi>
  3c0ecc:	e5963000 	ldr	r3, [r6]
  3c0ed0:	e3a02000 	mov	r2, #0	; 0x0
  3c0ed4:	e583260c 	str	r2, [r3, #1548]
  3c0ed8:	eaffffe7 	b	3c0e7c <_ZN9GSFailure3RunEv+0x354>
  3c0edc:	e5960000 	ldr	r0, [r6]
  3c0ee0:	eb03d113 	bl	4b5334 <_ZN6Player7getCashEv>
  3c0ee4:	e59f303c 	ldr	r3, [pc, #60]	; 3c0f28 <_ZN9GSFailure3RunEv+0x400>
  3c0ee8:	e7943003 	ldr	r3, [r4, r3]
  3c0eec:	e5933000 	ldr	r3, [r3]
  3c0ef0:	e0877003 	add	r7, r7, r3
  3c0ef4:	e1500007 	cmp	r0, r7
  3c0ef8:	baffff3a 	blt	3c0be8 <_ZN9GSFailure3RunEv+0xc0>
  3c0efc:	eb027fe6 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  3c0f00:	e59f3028 	ldr	r3, [pc, #40]	; 3c0f30 <_ZN9GSFailure3RunEv+0x408>
  3c0f04:	e3a02001 	mov	r2, #1	; 0x1
  3c0f08:	e7943003 	ldr	r3, [r4, r3]
  3c0f0c:	e5832000 	str	r2, [r3]
  3c0f10:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3c0f14:	00ac4968 	.word	0x00ac4968
  3c0f18:	00003748 	.word	0x00003748
  3c0f1c:	00001670 	.word	0x00001670
  3c0f20:	00003194 	.word	0x00003194
  3c0f24:	0000336c 	.word	0x0000336c
  3c0f28:	00004760 	.word	0x00004760
  3c0f2c:	00004190 	.word	0x00004190
  3c0f30:	00002834 	.word	0x00002834
  3c0f34:	000049c0 	.word	0x000049c0
  3c0f38:	00004aa0 	.word	0x00004aa0
  3c0f3c:	0096c8b4 	.word	0x0096c8b4
  3c0f40:	000042a4 	.word	0x000042a4
  3c0f44:	0096c868 	.word	0x0096c868
  3c0f48:	00001d78 	.word	0x00001d78
  3c0f4c:	0096c7a8 	.word	0x0096c7a8
