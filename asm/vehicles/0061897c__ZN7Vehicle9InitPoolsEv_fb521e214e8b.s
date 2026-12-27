/* _ZN7Vehicle9InitPoolsEv
 * Vehicle::InitPools()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11945
 * Address: 0x0061897c  Size: 0x3cc
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 11945
 * Status: analysis listing
 */

0061897c <_ZN7Vehicle9InitPoolsEv>:
  61897c:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  618980:	ebf73398 	bl	3e57e8 <_ZN16SceneNodeManager11getInstanceEv>
  618984:	e59f433c 	ldr	r4, [pc, #828]	; 618cc8 <_ZN7Vehicle9InitPoolsEv+0x34c>
  618988:	e59f233c 	ldr	r2, [pc, #828]	; 618ccc <_ZN7Vehicle9InitPoolsEv+0x350>
  61898c:	e3a03000 	mov	r3, #0	; 0x0
  618990:	e08f4004 	add	r4, pc, r4
  618994:	e59f1334 	ldr	r1, [pc, #820]	; 618cd0 <_ZN7Vehicle9InitPoolsEv+0x354>
  618998:	e59fa334 	ldr	sl, [pc, #820]	; 618cd4 <_ZN7Vehicle9InitPoolsEv+0x358>
  61899c:	e7942002 	ldr	r2, [r4, r2]
  6189a0:	e7948001 	ldr	r8, [r4, r1]
  6189a4:	e5922000 	ldr	r2, [r2]
  6189a8:	e5981000 	ldr	r1, [r8]
  6189ac:	e5926098 	ldr	r6, [r2, #152]
  6189b0:	e2866002 	add	r6, r6, #2	; 0x2
  6189b4:	e1a07086 	lsl	r7, r6, #1
  6189b8:	e1a02007 	mov	r2, r7
  6189bc:	e1a05000 	mov	r5, r0
  6189c0:	ebf7347d 	bl	3e5bbc <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  6189c4:	e5981010 	ldr	r1, [r8, #16]
  6189c8:	e1a02007 	mov	r2, r7
  6189cc:	e3a03000 	mov	r3, #0	; 0x0
  6189d0:	e1a00005 	mov	r0, r5
  6189d4:	ebf73478 	bl	3e5bbc <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  6189d8:	e5981020 	ldr	r1, [r8, #32]
  6189dc:	e1a02007 	mov	r2, r7
  6189e0:	e3a03000 	mov	r3, #0	; 0x0
  6189e4:	e1a00005 	mov	r0, r5
  6189e8:	ebf73473 	bl	3e5bbc <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  6189ec:	e59f12e4 	ldr	r1, [pc, #740]	; 618cd8 <_ZN7Vehicle9InitPoolsEv+0x35c>
  6189f0:	e1a02006 	mov	r2, r6
  6189f4:	e3a03000 	mov	r3, #0	; 0x0
  6189f8:	e08f1001 	add	r1, pc, r1
  6189fc:	e1a00005 	mov	r0, r5
  618a00:	ebf7346d 	bl	3e5bbc <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  618a04:	e59f12d0 	ldr	r1, [pc, #720]	; 618cdc <_ZN7Vehicle9InitPoolsEv+0x360>
  618a08:	e1a02006 	mov	r2, r6
  618a0c:	e3a03000 	mov	r3, #0	; 0x0
  618a10:	e794c001 	ldr	ip, [r4, r1]
  618a14:	e59f12c4 	ldr	r1, [pc, #708]	; 618ce0 <_ZN7Vehicle9InitPoolsEv+0x364>
  618a18:	e08f1001 	add	r1, pc, r1
  618a1c:	e58c0000 	str	r0, [ip]
  618a20:	e1a00005 	mov	r0, r5
  618a24:	ebf73464 	bl	3e5bbc <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  618a28:	e59f12b4 	ldr	r1, [pc, #692]	; 618ce4 <_ZN7Vehicle9InitPoolsEv+0x368>
  618a2c:	e3a02004 	mov	r2, #4	; 0x4
  618a30:	e3a03000 	mov	r3, #0	; 0x0
  618a34:	e794c001 	ldr	ip, [r4, r1]
  618a38:	e59f12a8 	ldr	r1, [pc, #680]	; 618ce8 <_ZN7Vehicle9InitPoolsEv+0x36c>
  618a3c:	e08f1001 	add	r1, pc, r1
  618a40:	e58c0000 	str	r0, [ip]
  618a44:	e1a00005 	mov	r0, r5
  618a48:	ebf7345b 	bl	3e5bbc <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  618a4c:	e59f1298 	ldr	r1, [pc, #664]	; 618cec <_ZN7Vehicle9InitPoolsEv+0x370>
  618a50:	e1a02106 	lsl	r2, r6, #2
  618a54:	e3a03000 	mov	r3, #0	; 0x0
  618a58:	e794c001 	ldr	ip, [r4, r1]
  618a5c:	e59f128c 	ldr	r1, [pc, #652]	; 618cf0 <_ZN7Vehicle9InitPoolsEv+0x374>
  618a60:	e08f1001 	add	r1, pc, r1
  618a64:	e58c0000 	str	r0, [ip]
  618a68:	e1a00005 	mov	r0, r5
  618a6c:	ebf73452 	bl	3e5bbc <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  618a70:	e59f127c 	ldr	r1, [pc, #636]	; 618cf4 <_ZN7Vehicle9InitPoolsEv+0x378>
  618a74:	e3a02002 	mov	r2, #2	; 0x2
  618a78:	e3a03000 	mov	r3, #0	; 0x0
  618a7c:	e794c001 	ldr	ip, [r4, r1]
  618a80:	e59f1270 	ldr	r1, [pc, #624]	; 618cf8 <_ZN7Vehicle9InitPoolsEv+0x37c>
  618a84:	e08f1001 	add	r1, pc, r1
  618a88:	e58c0000 	str	r0, [ip]
  618a8c:	e1a00005 	mov	r0, r5
  618a90:	ebf73449 	bl	3e5bbc <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  618a94:	e59f1260 	ldr	r1, [pc, #608]	; 618cfc <_ZN7Vehicle9InitPoolsEv+0x380>
  618a98:	e3a02002 	mov	r2, #2	; 0x2
  618a9c:	e3a03000 	mov	r3, #0	; 0x0
  618aa0:	e794c001 	ldr	ip, [r4, r1]
  618aa4:	e59f1254 	ldr	r1, [pc, #596]	; 618d00 <_ZN7Vehicle9InitPoolsEv+0x384>
  618aa8:	e08f1001 	add	r1, pc, r1
  618aac:	e58c0000 	str	r0, [ip]
  618ab0:	e1a00005 	mov	r0, r5
  618ab4:	ebf73440 	bl	3e5bbc <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  618ab8:	e59f1244 	ldr	r1, [pc, #580]	; 618d04 <_ZN7Vehicle9InitPoolsEv+0x388>
  618abc:	e3a02002 	mov	r2, #2	; 0x2
  618ac0:	e3a03000 	mov	r3, #0	; 0x0
  618ac4:	e794c001 	ldr	ip, [r4, r1]
  618ac8:	e59f1238 	ldr	r1, [pc, #568]	; 618d08 <_ZN7Vehicle9InitPoolsEv+0x38c>
  618acc:	e08f1001 	add	r1, pc, r1
  618ad0:	e58c0000 	str	r0, [ip]
  618ad4:	e1a00005 	mov	r0, r5
  618ad8:	ebf73437 	bl	3e5bbc <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  618adc:	e59f1228 	ldr	r1, [pc, #552]	; 618d0c <_ZN7Vehicle9InitPoolsEv+0x390>
  618ae0:	e3a02004 	mov	r2, #4	; 0x4
  618ae4:	e3a03000 	mov	r3, #0	; 0x0
  618ae8:	e794c001 	ldr	ip, [r4, r1]
  618aec:	e59f121c 	ldr	r1, [pc, #540]	; 618d10 <_ZN7Vehicle9InitPoolsEv+0x394>
  618af0:	e08f1001 	add	r1, pc, r1
  618af4:	e58c0000 	str	r0, [ip]
  618af8:	e1a00005 	mov	r0, r5
  618afc:	ebf7342e 	bl	3e5bbc <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  618b00:	e59f120c 	ldr	r1, [pc, #524]	; 618d14 <_ZN7Vehicle9InitPoolsEv+0x398>
  618b04:	e3a02006 	mov	r2, #6	; 0x6
  618b08:	e3a03000 	mov	r3, #0	; 0x0
  618b0c:	e794c001 	ldr	ip, [r4, r1]
  618b10:	e59f1200 	ldr	r1, [pc, #512]	; 618d18 <_ZN7Vehicle9InitPoolsEv+0x39c>
  618b14:	e08f1001 	add	r1, pc, r1
  618b18:	e58c0000 	str	r0, [ip]
  618b1c:	e1a00005 	mov	r0, r5
  618b20:	ebf73425 	bl	3e5bbc <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  618b24:	e59f11f0 	ldr	r1, [pc, #496]	; 618d1c <_ZN7Vehicle9InitPoolsEv+0x3a0>
  618b28:	e3a02006 	mov	r2, #6	; 0x6
  618b2c:	e3a03000 	mov	r3, #0	; 0x0
  618b30:	e08f1001 	add	r1, pc, r1
  618b34:	e1a00005 	mov	r0, r5
  618b38:	ebf7341f 	bl	3e5bbc <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  618b3c:	e59f11dc 	ldr	r1, [pc, #476]	; 618d20 <_ZN7Vehicle9InitPoolsEv+0x3a4>
  618b40:	e1a00005 	mov	r0, r5
  618b44:	e3a02006 	mov	r2, #6	; 0x6
  618b48:	e08f1001 	add	r1, pc, r1
  618b4c:	e3a03000 	mov	r3, #0	; 0x0
  618b50:	ebf73419 	bl	3e5bbc <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  618b54:	e794700a 	ldr	r7, [r4, sl]
  618b58:	e5978000 	ldr	r8, [r7]
  618b5c:	e2188001 	ands	r8, r8, #1	; 0x1
  618b60:	0a000026 	beq	618c00 <_ZN7Vehicle9InitPoolsEv+0x284>
  618b64:	e59f61b8 	ldr	r6, [pc, #440]	; 618d24 <_ZN7Vehicle9InitPoolsEv+0x3a8>
  618b68:	e7947006 	ldr	r7, [r4, r6]
  618b6c:	e1a00005 	mov	r0, r5
  618b70:	e59f11b0 	ldr	r1, [pc, #432]	; 618d28 <_ZN7Vehicle9InitPoolsEv+0x3ac>
  618b74:	e3a02008 	mov	r2, #8	; 0x8
  618b78:	e1a03007 	mov	r3, r7
  618b7c:	e08f1001 	add	r1, pc, r1
  618b80:	ebf7340d 	bl	3e5bbc <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  618b84:	e794800a 	ldr	r8, [r4, sl]
  618b88:	e59f319c 	ldr	r3, [pc, #412]	; 618d2c <_ZN7Vehicle9InitPoolsEv+0x3b0>
  618b8c:	e5989000 	ldr	r9, [r8]
  618b90:	e7943003 	ldr	r3, [r4, r3]
  618b94:	e2199001 	ands	r9, r9, #1	; 0x1
  618b98:	e5830000 	str	r0, [r3]
  618b9c:	0a000039 	beq	618c88 <_ZN7Vehicle9InitPoolsEv+0x30c>
  618ba0:	e7947006 	ldr	r7, [r4, r6]
  618ba4:	e1a00005 	mov	r0, r5
  618ba8:	e59f1180 	ldr	r1, [pc, #384]	; 618d30 <_ZN7Vehicle9InitPoolsEv+0x3b4>
  618bac:	e3a02008 	mov	r2, #8	; 0x8
  618bb0:	e1a03007 	mov	r3, r7
  618bb4:	e08f1001 	add	r1, pc, r1
  618bb8:	ebf733ff 	bl	3e5bbc <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  618bbc:	e794800a 	ldr	r8, [r4, sl]
  618bc0:	e59f316c 	ldr	r3, [pc, #364]	; 618d34 <_ZN7Vehicle9InitPoolsEv+0x3b8>
  618bc4:	e598a000 	ldr	sl, [r8]
  618bc8:	e7943003 	ldr	r3, [r4, r3]
  618bcc:	e21aa001 	ands	sl, sl, #1	; 0x1
  618bd0:	e5830000 	str	r0, [r3]
  618bd4:	0a00001b 	beq	618c48 <_ZN7Vehicle9InitPoolsEv+0x2cc>
  618bd8:	e59f1158 	ldr	r1, [pc, #344]	; 618d38 <_ZN7Vehicle9InitPoolsEv+0x3bc>
  618bdc:	e1a00005 	mov	r0, r5
  618be0:	e7943006 	ldr	r3, [r4, r6]
  618be4:	e3a02008 	mov	r2, #8	; 0x8
  618be8:	e08f1001 	add	r1, pc, r1
  618bec:	ebf733f2 	bl	3e5bbc <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  618bf0:	e59f3144 	ldr	r3, [pc, #324]	; 618d3c <_ZN7Vehicle9InitPoolsEv+0x3c0>
  618bf4:	e7943003 	ldr	r3, [r4, r3]
  618bf8:	e5830000 	str	r0, [r3]
  618bfc:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  618c00:	e1a00007 	mov	r0, r7
  618c04:	ebf560ab 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  618c08:	e3500000 	cmp	r0, #0	; 0x0
  618c0c:	0affffd4 	beq	618b64 <_ZN7Vehicle9InitPoolsEv+0x1e8>
  618c10:	e59f610c 	ldr	r6, [pc, #268]	; 618d24 <_ZN7Vehicle9InitPoolsEv+0x3a8>
  618c14:	e1a01008 	mov	r1, r8
  618c18:	e7948006 	ldr	r8, [r4, r6]
  618c1c:	e1a00008 	mov	r0, r8
  618c20:	ebf94ef3 	bl	46c7f4 <_ZN13CLightFactoryC1Eb>
  618c24:	e1a00007 	mov	r0, r7
  618c28:	ebf56150 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  618c2c:	e59f310c 	ldr	r3, [pc, #268]	; 618d40 <_ZN7Vehicle9InitPoolsEv+0x3c4>
  618c30:	e1a00008 	mov	r0, r8
  618c34:	e7941003 	ldr	r1, [r4, r3]
  618c38:	e59f3104 	ldr	r3, [pc, #260]	; 618d44 <_ZN7Vehicle9InitPoolsEv+0x3c8>
  618c3c:	e7942003 	ldr	r2, [r4, r3]
  618c40:	ebf55f76 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  618c44:	eaffffc7 	b	618b68 <_ZN7Vehicle9InitPoolsEv+0x1ec>
  618c48:	e1a00008 	mov	r0, r8
  618c4c:	ebf56099 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  618c50:	e3500000 	cmp	r0, #0	; 0x0
  618c54:	0affffdf 	beq	618bd8 <_ZN7Vehicle9InitPoolsEv+0x25c>
  618c58:	e1a0100a 	mov	r1, sl
  618c5c:	e1a00007 	mov	r0, r7
  618c60:	ebf94ee3 	bl	46c7f4 <_ZN13CLightFactoryC1Eb>
  618c64:	e1a00008 	mov	r0, r8
  618c68:	ebf56140 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  618c6c:	e59f30cc 	ldr	r3, [pc, #204]	; 618d40 <_ZN7Vehicle9InitPoolsEv+0x3c4>
  618c70:	e1a00007 	mov	r0, r7
  618c74:	e7941003 	ldr	r1, [r4, r3]
  618c78:	e59f30c4 	ldr	r3, [pc, #196]	; 618d44 <_ZN7Vehicle9InitPoolsEv+0x3c8>
  618c7c:	e7942003 	ldr	r2, [r4, r3]
  618c80:	ebf55f66 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  618c84:	eaffffd3 	b	618bd8 <_ZN7Vehicle9InitPoolsEv+0x25c>
  618c88:	e1a00008 	mov	r0, r8
  618c8c:	ebf56089 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  618c90:	e3500000 	cmp	r0, #0	; 0x0
  618c94:	0affffc1 	beq	618ba0 <_ZN7Vehicle9InitPoolsEv+0x224>
  618c98:	e1a01009 	mov	r1, r9
  618c9c:	e1a00007 	mov	r0, r7
  618ca0:	ebf94ed3 	bl	46c7f4 <_ZN13CLightFactoryC1Eb>
  618ca4:	e1a00008 	mov	r0, r8
  618ca8:	ebf56130 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  618cac:	e59f308c 	ldr	r3, [pc, #140]	; 618d40 <_ZN7Vehicle9InitPoolsEv+0x3c4>
  618cb0:	e1a00007 	mov	r0, r7
  618cb4:	e7941003 	ldr	r1, [r4, r3]
  618cb8:	e59f3084 	ldr	r3, [pc, #132]	; 618d44 <_ZN7Vehicle9InitPoolsEv+0x3c8>
  618cbc:	e7942003 	ldr	r2, [r4, r3]
  618cc0:	ebf55f56 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  618cc4:	eaffffb5 	b	618ba0 <_ZN7Vehicle9InitPoolsEv+0x224>
  618cc8:	0086cb14 	.word	0x0086cb14
  618ccc:	000019f8 	.word	0x000019f8
  618cd0:	00001ee4 	.word	0x00001ee4
  618cd4:	00000f54 	.word	0x00000f54
  618cd8:	0073c774 	.word	0x0073c774
  618cdc:	000027e0 	.word	0x000027e0
  618ce0:	0073c768 	.word	0x0073c768
  618ce4:	0000066c 	.word	0x0000066c
  618ce8:	0072ad48 	.word	0x0072ad48
  618cec:	0000135c 	.word	0x0000135c
  618cf0:	0072ae30 	.word	0x0072ae30
  618cf4:	00002fcc 	.word	0x00002fcc
  618cf8:	0073c710 	.word	0x0073c710
  618cfc:	00002a3c 	.word	0x00002a3c
  618d00:	0073c704 	.word	0x0073c704
  618d04:	000012f0 	.word	0x000012f0
  618d08:	0073c6f8 	.word	0x0073c6f8
  618d0c:	000013a8 	.word	0x000013a8
  618d10:	0073c6ec 	.word	0x0073c6ec
  618d14:	00002298 	.word	0x00002298
  618d18:	0072ad60 	.word	0x0072ad60
  618d1c:	0072ad24 	.word	0x0072ad24
  618d20:	0072ac54 	.word	0x0072ac54
  618d24:	00004470 	.word	0x00004470
  618d28:	0073c678 	.word	0x0073c678
  618d2c:	000039cc 	.word	0x000039cc
  618d30:	0073c654 	.word	0x0073c654
  618d34:	00003098 	.word	0x00003098
  618d38:	0073c630 	.word	0x0073c630
  618d3c:	000048fc 	.word	0x000048fc
  618d40:	000045e4 	.word	0x000045e4
  618d44:	00001838 	.word	0x00001838
