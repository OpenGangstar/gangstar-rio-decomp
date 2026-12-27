/* _ZN9Character13loadParticlesEv
 * Character::loadParticles()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30679
 * Address: 0x00574a4c  Size: 0x504
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 30679
 * Status: analysis listing
 */

00574a4c <_ZN9Character13loadParticlesEv>:
  574a4c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  574a50:	e59f1490 	ldr	r1, [pc, #1168]	; 574ee8 <_ZN9Character13loadParticlesEv+0x49c>
  574a54:	e24dd014 	sub	sp, sp, #20	; 0x14
  574a58:	e3a02001 	mov	r2, #1	; 0x1
  574a5c:	e28da004 	add	sl, sp, #4	; 0x4
  574a60:	e08f1001 	add	r1, pc, r1
  574a64:	e1a0000a 	mov	r0, sl
  574a68:	e59f447c 	ldr	r4, [pc, #1148]	; 574eec <_ZN9Character13loadParticlesEv+0x4a0>
  574a6c:	ebf8727b 	bl	391460 <_ZN10TimedScopeC1EPKcb>
  574a70:	e59f7478 	ldr	r7, [pc, #1144]	; 574ef0 <_ZN9Character13loadParticlesEv+0x4a4>
  574a74:	ebf9c35b 	bl	3e57e8 <_ZN16SceneNodeManager11getInstanceEv>
  574a78:	e08f4004 	add	r4, pc, r4
  574a7c:	e59f3470 	ldr	r3, [pc, #1136]	; 574ef4 <_ZN9Character13loadParticlesEv+0x4a8>
  574a80:	e7948007 	ldr	r8, [r4, r7]
  574a84:	e7942003 	ldr	r2, [r4, r3]
  574a88:	e59f3468 	ldr	r3, [pc, #1128]	; 574ef8 <_ZN9Character13loadParticlesEv+0x4ac>
  574a8c:	e5989000 	ldr	r9, [r8]
  574a90:	e5922000 	ldr	r2, [r2]
  574a94:	e7943003 	ldr	r3, [r4, r3]
  574a98:	e2199001 	ands	r9, r9, #1	; 0x1
  574a9c:	e5832000 	str	r2, [r3]
  574aa0:	e1a06000 	mov	r6, r0
  574aa4:	0a00007d 	beq	574ca0 <_ZN9Character13loadParticlesEv+0x254>
  574aa8:	e59f544c 	ldr	r5, [pc, #1100]	; 574efc <_ZN9Character13loadParticlesEv+0x4b0>
  574aac:	e7948005 	ldr	r8, [r4, r5]
  574ab0:	e1a00006 	mov	r0, r6
  574ab4:	e59f1444 	ldr	r1, [pc, #1092]	; 574f00 <_ZN9Character13loadParticlesEv+0x4b4>
  574ab8:	e3a02008 	mov	r2, #8	; 0x8
  574abc:	e1a03008 	mov	r3, r8
  574ac0:	e08f1001 	add	r1, pc, r1
  574ac4:	ebf9c43c 	bl	3e5bbc <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  574ac8:	e7949007 	ldr	r9, [r4, r7]
  574acc:	e59f3430 	ldr	r3, [pc, #1072]	; 574f04 <_ZN9Character13loadParticlesEv+0x4b8>
  574ad0:	e599b000 	ldr	fp, [r9]
  574ad4:	e7943003 	ldr	r3, [r4, r3]
  574ad8:	e21bb001 	ands	fp, fp, #1	; 0x1
  574adc:	e5830000 	str	r0, [r3]
  574ae0:	0a0000f0 	beq	574ea8 <_ZN9Character13loadParticlesEv+0x45c>
  574ae4:	e7948005 	ldr	r8, [r4, r5]
  574ae8:	e1a00006 	mov	r0, r6
  574aec:	e59f1414 	ldr	r1, [pc, #1044]	; 574f08 <_ZN9Character13loadParticlesEv+0x4bc>
  574af0:	e3a02008 	mov	r2, #8	; 0x8
  574af4:	e1a03008 	mov	r3, r8
  574af8:	e08f1001 	add	r1, pc, r1
  574afc:	ebf9c42e 	bl	3e5bbc <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  574b00:	e7949007 	ldr	r9, [r4, r7]
  574b04:	e59f3400 	ldr	r3, [pc, #1024]	; 574f0c <_ZN9Character13loadParticlesEv+0x4c0>
  574b08:	e599b000 	ldr	fp, [r9]
  574b0c:	e7943003 	ldr	r3, [r4, r3]
  574b10:	e21bb001 	ands	fp, fp, #1	; 0x1
  574b14:	e5830000 	str	r0, [r3]
  574b18:	0a0000d2 	beq	574e68 <_ZN9Character13loadParticlesEv+0x41c>
  574b1c:	e7948005 	ldr	r8, [r4, r5]
  574b20:	e1a00006 	mov	r0, r6
  574b24:	e59f13e4 	ldr	r1, [pc, #996]	; 574f10 <_ZN9Character13loadParticlesEv+0x4c4>
  574b28:	e3a02008 	mov	r2, #8	; 0x8
  574b2c:	e1a03008 	mov	r3, r8
  574b30:	e08f1001 	add	r1, pc, r1
  574b34:	ebf9c420 	bl	3e5bbc <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  574b38:	e7949007 	ldr	r9, [r4, r7]
  574b3c:	e59f33d0 	ldr	r3, [pc, #976]	; 574f14 <_ZN9Character13loadParticlesEv+0x4c8>
  574b40:	e599b000 	ldr	fp, [r9]
  574b44:	e7943003 	ldr	r3, [r4, r3]
  574b48:	e21bb001 	ands	fp, fp, #1	; 0x1
  574b4c:	e5830000 	str	r0, [r3]
  574b50:	0a0000b4 	beq	574e28 <_ZN9Character13loadParticlesEv+0x3dc>
  574b54:	e7948005 	ldr	r8, [r4, r5]
  574b58:	e1a00006 	mov	r0, r6
  574b5c:	e59f13b4 	ldr	r1, [pc, #948]	; 574f18 <_ZN9Character13loadParticlesEv+0x4cc>
  574b60:	e3a02008 	mov	r2, #8	; 0x8
  574b64:	e1a03008 	mov	r3, r8
  574b68:	e08f1001 	add	r1, pc, r1
  574b6c:	ebf9c412 	bl	3e5bbc <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  574b70:	e7949007 	ldr	r9, [r4, r7]
  574b74:	e59f33a0 	ldr	r3, [pc, #928]	; 574f1c <_ZN9Character13loadParticlesEv+0x4d0>
  574b78:	e599b000 	ldr	fp, [r9]
  574b7c:	e7943003 	ldr	r3, [r4, r3]
  574b80:	e21bb001 	ands	fp, fp, #1	; 0x1
  574b84:	e5830000 	str	r0, [r3]
  574b88:	0a000096 	beq	574de8 <_ZN9Character13loadParticlesEv+0x39c>
  574b8c:	e7948005 	ldr	r8, [r4, r5]
  574b90:	e1a00006 	mov	r0, r6
  574b94:	e59f1384 	ldr	r1, [pc, #900]	; 574f20 <_ZN9Character13loadParticlesEv+0x4d4>
  574b98:	e3a02008 	mov	r2, #8	; 0x8
  574b9c:	e1a03008 	mov	r3, r8
  574ba0:	e08f1001 	add	r1, pc, r1
  574ba4:	ebf9c404 	bl	3e5bbc <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  574ba8:	e7949007 	ldr	r9, [r4, r7]
  574bac:	e59f3370 	ldr	r3, [pc, #880]	; 574f24 <_ZN9Character13loadParticlesEv+0x4d8>
  574bb0:	e599b000 	ldr	fp, [r9]
  574bb4:	e7943003 	ldr	r3, [r4, r3]
  574bb8:	e21bb001 	ands	fp, fp, #1	; 0x1
  574bbc:	e5830000 	str	r0, [r3]
  574bc0:	0a000078 	beq	574da8 <_ZN9Character13loadParticlesEv+0x35c>
  574bc4:	e7948005 	ldr	r8, [r4, r5]
  574bc8:	e1a00006 	mov	r0, r6
  574bcc:	e59f1354 	ldr	r1, [pc, #852]	; 574f28 <_ZN9Character13loadParticlesEv+0x4dc>
  574bd0:	e3a02008 	mov	r2, #8	; 0x8
  574bd4:	e1a03008 	mov	r3, r8
  574bd8:	e08f1001 	add	r1, pc, r1
  574bdc:	ebf9c3f6 	bl	3e5bbc <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  574be0:	e7949007 	ldr	r9, [r4, r7]
  574be4:	e59f3340 	ldr	r3, [pc, #832]	; 574f2c <_ZN9Character13loadParticlesEv+0x4e0>
  574be8:	e599b000 	ldr	fp, [r9]
  574bec:	e7943003 	ldr	r3, [r4, r3]
  574bf0:	e21bb001 	ands	fp, fp, #1	; 0x1
  574bf4:	e5830000 	str	r0, [r3]
  574bf8:	0a00005a 	beq	574d68 <_ZN9Character13loadParticlesEv+0x31c>
  574bfc:	e7948005 	ldr	r8, [r4, r5]
  574c00:	e1a00006 	mov	r0, r6
  574c04:	e59f1324 	ldr	r1, [pc, #804]	; 574f30 <_ZN9Character13loadParticlesEv+0x4e4>
  574c08:	e3a02008 	mov	r2, #8	; 0x8
  574c0c:	e1a03008 	mov	r3, r8
  574c10:	e08f1001 	add	r1, pc, r1
  574c14:	ebf9c3e8 	bl	3e5bbc <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  574c18:	e7949007 	ldr	r9, [r4, r7]
  574c1c:	e59f3310 	ldr	r3, [pc, #784]	; 574f34 <_ZN9Character13loadParticlesEv+0x4e8>
  574c20:	e599b000 	ldr	fp, [r9]
  574c24:	e08f3003 	add	r3, pc, r3
  574c28:	e21bb001 	ands	fp, fp, #1	; 0x1
  574c2c:	e5830000 	str	r0, [r3]
  574c30:	0a00003c 	beq	574d28 <_ZN9Character13loadParticlesEv+0x2dc>
  574c34:	e7948005 	ldr	r8, [r4, r5]
  574c38:	e1a00006 	mov	r0, r6
  574c3c:	e59f12f4 	ldr	r1, [pc, #756]	; 574f38 <_ZN9Character13loadParticlesEv+0x4ec>
  574c40:	e3a02008 	mov	r2, #8	; 0x8
  574c44:	e1a03008 	mov	r3, r8
  574c48:	e08f1001 	add	r1, pc, r1
  574c4c:	ebf9c3da 	bl	3e5bbc <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  574c50:	e7947007 	ldr	r7, [r4, r7]
  574c54:	e59f32e0 	ldr	r3, [pc, #736]	; 574f3c <_ZN9Character13loadParticlesEv+0x4f0>
  574c58:	e5979000 	ldr	r9, [r7]
  574c5c:	e08f3003 	add	r3, pc, r3
  574c60:	e2199001 	ands	r9, r9, #1	; 0x1
  574c64:	e5830000 	str	r0, [r3]
  574c68:	0a00001e 	beq	574ce8 <_ZN9Character13loadParticlesEv+0x29c>
  574c6c:	e59f12cc 	ldr	r1, [pc, #716]	; 574f40 <_ZN9Character13loadParticlesEv+0x4f4>
  574c70:	e1a00006 	mov	r0, r6
  574c74:	e7943005 	ldr	r3, [r4, r5]
  574c78:	e3a02008 	mov	r2, #8	; 0x8
  574c7c:	e08f1001 	add	r1, pc, r1
  574c80:	ebf9c3cd 	bl	3e5bbc <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  574c84:	e59f32b8 	ldr	r3, [pc, #696]	; 574f44 <_ZN9Character13loadParticlesEv+0x4f8>
  574c88:	e08f3003 	add	r3, pc, r3
  574c8c:	e5830000 	str	r0, [r3]
  574c90:	e1a0000a 	mov	r0, sl
  574c94:	ebf8720f 	bl	3914d8 <_ZN10TimedScopeD1Ev>
  574c98:	e28dd014 	add	sp, sp, #20	; 0x14
  574c9c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  574ca0:	e1a00008 	mov	r0, r8
  574ca4:	ebf7f083 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  574ca8:	e3500000 	cmp	r0, #0	; 0x0
  574cac:	0affff7d 	beq	574aa8 <_ZN9Character13loadParticlesEv+0x5c>
  574cb0:	e59f5244 	ldr	r5, [pc, #580]	; 574efc <_ZN9Character13loadParticlesEv+0x4b0>
  574cb4:	e1a01009 	mov	r1, r9
  574cb8:	e7949005 	ldr	r9, [r4, r5]
  574cbc:	e1a00009 	mov	r0, r9
  574cc0:	ebfbdecb 	bl	46c7f4 <_ZN13CLightFactoryC1Eb>
  574cc4:	e1a00008 	mov	r0, r8
  574cc8:	ebf7f128 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  574ccc:	e59f3274 	ldr	r3, [pc, #628]	; 574f48 <_ZN9Character13loadParticlesEv+0x4fc>
  574cd0:	e1a00009 	mov	r0, r9
  574cd4:	e7941003 	ldr	r1, [r4, r3]
  574cd8:	e59f326c 	ldr	r3, [pc, #620]	; 574f4c <_ZN9Character13loadParticlesEv+0x500>
  574cdc:	e7942003 	ldr	r2, [r4, r3]
  574ce0:	ebf7ef4e 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  574ce4:	eaffff70 	b	574aac <_ZN9Character13loadParticlesEv+0x60>
  574ce8:	e1a00007 	mov	r0, r7
  574cec:	ebf7f071 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  574cf0:	e3500000 	cmp	r0, #0	; 0x0
  574cf4:	0affffdc 	beq	574c6c <_ZN9Character13loadParticlesEv+0x220>
  574cf8:	e1a01009 	mov	r1, r9
  574cfc:	e1a00008 	mov	r0, r8
  574d00:	ebfbdebb 	bl	46c7f4 <_ZN13CLightFactoryC1Eb>
  574d04:	e1a00007 	mov	r0, r7
  574d08:	ebf7f118 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  574d0c:	e59f3234 	ldr	r3, [pc, #564]	; 574f48 <_ZN9Character13loadParticlesEv+0x4fc>
  574d10:	e1a00008 	mov	r0, r8
  574d14:	e7941003 	ldr	r1, [r4, r3]
  574d18:	e59f322c 	ldr	r3, [pc, #556]	; 574f4c <_ZN9Character13loadParticlesEv+0x500>
  574d1c:	e7942003 	ldr	r2, [r4, r3]
  574d20:	ebf7ef3e 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  574d24:	eaffffd0 	b	574c6c <_ZN9Character13loadParticlesEv+0x220>
  574d28:	e1a00009 	mov	r0, r9
  574d2c:	ebf7f061 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  574d30:	e3500000 	cmp	r0, #0	; 0x0
  574d34:	0affffbe 	beq	574c34 <_ZN9Character13loadParticlesEv+0x1e8>
  574d38:	e1a0100b 	mov	r1, fp
  574d3c:	e1a00008 	mov	r0, r8
  574d40:	ebfbdeab 	bl	46c7f4 <_ZN13CLightFactoryC1Eb>
  574d44:	e1a00009 	mov	r0, r9
  574d48:	ebf7f108 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  574d4c:	e59f31f4 	ldr	r3, [pc, #500]	; 574f48 <_ZN9Character13loadParticlesEv+0x4fc>
  574d50:	e1a00008 	mov	r0, r8
  574d54:	e7941003 	ldr	r1, [r4, r3]
  574d58:	e59f31ec 	ldr	r3, [pc, #492]	; 574f4c <_ZN9Character13loadParticlesEv+0x500>
  574d5c:	e7942003 	ldr	r2, [r4, r3]
  574d60:	ebf7ef2e 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  574d64:	eaffffb2 	b	574c34 <_ZN9Character13loadParticlesEv+0x1e8>
  574d68:	e1a00009 	mov	r0, r9
  574d6c:	ebf7f051 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  574d70:	e3500000 	cmp	r0, #0	; 0x0
  574d74:	0affffa0 	beq	574bfc <_ZN9Character13loadParticlesEv+0x1b0>
  574d78:	e1a0100b 	mov	r1, fp
  574d7c:	e1a00008 	mov	r0, r8
  574d80:	ebfbde9b 	bl	46c7f4 <_ZN13CLightFactoryC1Eb>
  574d84:	e1a00009 	mov	r0, r9
  574d88:	ebf7f0f8 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  574d8c:	e59f31b4 	ldr	r3, [pc, #436]	; 574f48 <_ZN9Character13loadParticlesEv+0x4fc>
  574d90:	e1a00008 	mov	r0, r8
  574d94:	e7941003 	ldr	r1, [r4, r3]
  574d98:	e59f31ac 	ldr	r3, [pc, #428]	; 574f4c <_ZN9Character13loadParticlesEv+0x500>
  574d9c:	e7942003 	ldr	r2, [r4, r3]
  574da0:	ebf7ef1e 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  574da4:	eaffff94 	b	574bfc <_ZN9Character13loadParticlesEv+0x1b0>
  574da8:	e1a00009 	mov	r0, r9
  574dac:	ebf7f041 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  574db0:	e3500000 	cmp	r0, #0	; 0x0
  574db4:	0affff82 	beq	574bc4 <_ZN9Character13loadParticlesEv+0x178>
  574db8:	e1a0100b 	mov	r1, fp
  574dbc:	e1a00008 	mov	r0, r8
  574dc0:	ebfbde8b 	bl	46c7f4 <_ZN13CLightFactoryC1Eb>
  574dc4:	e1a00009 	mov	r0, r9
  574dc8:	ebf7f0e8 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  574dcc:	e59f3174 	ldr	r3, [pc, #372]	; 574f48 <_ZN9Character13loadParticlesEv+0x4fc>
  574dd0:	e1a00008 	mov	r0, r8
  574dd4:	e7941003 	ldr	r1, [r4, r3]
  574dd8:	e59f316c 	ldr	r3, [pc, #364]	; 574f4c <_ZN9Character13loadParticlesEv+0x500>
  574ddc:	e7942003 	ldr	r2, [r4, r3]
  574de0:	ebf7ef0e 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  574de4:	eaffff76 	b	574bc4 <_ZN9Character13loadParticlesEv+0x178>
  574de8:	e1a00009 	mov	r0, r9
  574dec:	ebf7f031 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  574df0:	e3500000 	cmp	r0, #0	; 0x0
  574df4:	0affff64 	beq	574b8c <_ZN9Character13loadParticlesEv+0x140>
  574df8:	e1a0100b 	mov	r1, fp
  574dfc:	e1a00008 	mov	r0, r8
  574e00:	ebfbde7b 	bl	46c7f4 <_ZN13CLightFactoryC1Eb>
  574e04:	e1a00009 	mov	r0, r9
  574e08:	ebf7f0d8 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  574e0c:	e59f3134 	ldr	r3, [pc, #308]	; 574f48 <_ZN9Character13loadParticlesEv+0x4fc>
  574e10:	e1a00008 	mov	r0, r8
  574e14:	e7941003 	ldr	r1, [r4, r3]
  574e18:	e59f312c 	ldr	r3, [pc, #300]	; 574f4c <_ZN9Character13loadParticlesEv+0x500>
  574e1c:	e7942003 	ldr	r2, [r4, r3]
  574e20:	ebf7eefe 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  574e24:	eaffff58 	b	574b8c <_ZN9Character13loadParticlesEv+0x140>
  574e28:	e1a00009 	mov	r0, r9
  574e2c:	ebf7f021 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  574e30:	e3500000 	cmp	r0, #0	; 0x0
  574e34:	0affff46 	beq	574b54 <_ZN9Character13loadParticlesEv+0x108>
  574e38:	e1a0100b 	mov	r1, fp
  574e3c:	e1a00008 	mov	r0, r8
  574e40:	ebfbde6b 	bl	46c7f4 <_ZN13CLightFactoryC1Eb>
  574e44:	e1a00009 	mov	r0, r9
  574e48:	ebf7f0c8 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  574e4c:	e59f30f4 	ldr	r3, [pc, #244]	; 574f48 <_ZN9Character13loadParticlesEv+0x4fc>
  574e50:	e1a00008 	mov	r0, r8
  574e54:	e7941003 	ldr	r1, [r4, r3]
  574e58:	e59f30ec 	ldr	r3, [pc, #236]	; 574f4c <_ZN9Character13loadParticlesEv+0x500>
  574e5c:	e7942003 	ldr	r2, [r4, r3]
  574e60:	ebf7eeee 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  574e64:	eaffff3a 	b	574b54 <_ZN9Character13loadParticlesEv+0x108>
  574e68:	e1a00009 	mov	r0, r9
  574e6c:	ebf7f011 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  574e70:	e3500000 	cmp	r0, #0	; 0x0
  574e74:	0affff28 	beq	574b1c <_ZN9Character13loadParticlesEv+0xd0>
  574e78:	e1a0100b 	mov	r1, fp
  574e7c:	e1a00008 	mov	r0, r8
  574e80:	ebfbde5b 	bl	46c7f4 <_ZN13CLightFactoryC1Eb>
  574e84:	e1a00009 	mov	r0, r9
  574e88:	ebf7f0b8 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  574e8c:	e59f30b4 	ldr	r3, [pc, #180]	; 574f48 <_ZN9Character13loadParticlesEv+0x4fc>
  574e90:	e1a00008 	mov	r0, r8
  574e94:	e7941003 	ldr	r1, [r4, r3]
  574e98:	e59f30ac 	ldr	r3, [pc, #172]	; 574f4c <_ZN9Character13loadParticlesEv+0x500>
  574e9c:	e7942003 	ldr	r2, [r4, r3]
  574ea0:	ebf7eede 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  574ea4:	eaffff1c 	b	574b1c <_ZN9Character13loadParticlesEv+0xd0>
  574ea8:	e1a00009 	mov	r0, r9
  574eac:	ebf7f001 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  574eb0:	e3500000 	cmp	r0, #0	; 0x0
  574eb4:	0affff0a 	beq	574ae4 <_ZN9Character13loadParticlesEv+0x98>
  574eb8:	e1a0100b 	mov	r1, fp
  574ebc:	e1a00008 	mov	r0, r8
  574ec0:	ebfbde4b 	bl	46c7f4 <_ZN13CLightFactoryC1Eb>
  574ec4:	e1a00009 	mov	r0, r9
  574ec8:	ebf7f0a8 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  574ecc:	e59f3074 	ldr	r3, [pc, #116]	; 574f48 <_ZN9Character13loadParticlesEv+0x4fc>
  574ed0:	e1a00008 	mov	r0, r8
  574ed4:	e7941003 	ldr	r1, [r4, r3]
  574ed8:	e59f306c 	ldr	r3, [pc, #108]	; 574f4c <_ZN9Character13loadParticlesEv+0x500>
  574edc:	e7942003 	ldr	r2, [r4, r3]
  574ee0:	ebf7eece 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  574ee4:	eafffefe 	b	574ae4 <_ZN9Character13loadParticlesEv+0x98>
  574ee8:	007d9cac 	.word	0x007d9cac
  574eec:	00910a2c 	.word	0x00910a2c
  574ef0:	00000f54 	.word	0x00000f54
  574ef4:	0000066c 	.word	0x0000066c
  574ef8:	00001f64 	.word	0x00001f64
  574efc:	00004470 	.word	0x00004470
  574f00:	007d9c5c 	.word	0x007d9c5c
  574f04:	000037bc 	.word	0x000037bc
  574f08:	007d9c38 	.word	0x007d9c38
  574f0c:	000010a8 	.word	0x000010a8
  574f10:	007d9c14 	.word	0x007d9c14
  574f14:	00003b0c 	.word	0x00003b0c
  574f18:	007d9bf0 	.word	0x007d9bf0
  574f1c:	000044e8 	.word	0x000044e8
  574f20:	007d9bcc 	.word	0x007d9bcc
  574f24:	000026b4 	.word	0x000026b4
  574f28:	007d9bb0 	.word	0x007d9bb0
  574f2c:	00003b74 	.word	0x00003b74
  574f30:	007d9b90 	.word	0x007d9b90
  574f34:	00917938 	.word	0x00917938
  574f38:	007d9b68 	.word	0x007d9b68
  574f3c:	00917904 	.word	0x00917904
  574f40:	007d9b48 	.word	0x007d9b48
  574f44:	009178dc 	.word	0x009178dc
  574f48:	000045e4 	.word	0x000045e4
  574f4c:	00001838 	.word	0x00001838
