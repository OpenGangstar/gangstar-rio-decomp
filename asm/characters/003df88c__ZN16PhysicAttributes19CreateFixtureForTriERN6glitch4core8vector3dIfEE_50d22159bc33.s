/* _ZN16PhysicAttributes19CreateFixtureForTriERN6glitch4core8vector3dIfEES4_S4_S4_
 * PhysicAttributes::CreateFixtureForTri(glitch::core::vector3d<float>&, glitch::core::vector3d<float>&, glitch::core::vector3d<float>&, glitch::core::vector3d<float>&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32754
 * Address: 0x003df88c  Size: 0x238
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes; source candidate from embedded path
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Alias symbol indices: 32754
 * Status: analysis listing
 */

003df88c <_ZN16PhysicAttributes19CreateFixtureForTriERN6glitch4core8vector3dIfEES4_S4_S4_>:
  3df88c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3df890:	ed2d8b06 	vstmdb	sp!, {d8-d10}
  3df894:	eddf8a81 	flds	s17, [pc, #516]
  3df898:	edd07a01 	flds	s15, [r0, #4]
  3df89c:	edd06a00 	flds	s13, [r0]
  3df8a0:	ee876aa8 	fdivs	s12, s15, s17
  3df8a4:	ed927a02 	flds	s14, [r2, #8]
  3df8a8:	ed939a02 	flds	s18, [r3, #8]
  3df8ac:	edd07a02 	flds	s15, [r0, #8]
  3df8b0:	edd19a02 	flds	s19, [r1, #8]
  3df8b4:	e1a07001 	mov	r7, r1
  3df8b8:	e59f11f0 	ldr	r1, [pc, #496]	; 3dfab0 <_ZN16PhysicAttributes19CreateFixtureForTriERN6glitch4core8vector3dIfEES4_S4_S4_+0x224>
  3df8bc:	e24ddf41 	sub	sp, sp, #260	; 0x104
  3df8c0:	e3a05001 	mov	r5, #1	; 0x1
  3df8c4:	e1a06000 	mov	r6, r0
  3df8c8:	e1a0a002 	mov	sl, r2
  3df8cc:	e1a09003 	mov	r9, r3
  3df8d0:	e30124cd 	movw	r2, #5325	; 0x14cd
  3df8d4:	e1a03005 	mov	r3, r5
  3df8d8:	e08f1001 	add	r1, pc, r1
  3df8dc:	e3a00014 	mov	r0, #20	; 0x14
  3df8e0:	ed9f8a6f 	flds	s16, [pc, #444]
  3df8e4:	e3a04000 	mov	r4, #0	; 0x0
  3df8e8:	e5cd50a8 	strb	r5, [sp, #168]
  3df8ec:	e5cd50a9 	strb	r5, [sp, #169]
  3df8f0:	ed8d8a24 	fsts	s16, [sp, #144]
  3df8f4:	e5cd50ac 	strb	r5, [sp, #172]
  3df8f8:	ed8d8a25 	fsts	s16, [sp, #148]
  3df8fc:	e58d40b0 	str	r4, [sp, #176]
  3df900:	ed8d8a26 	fsts	s16, [sp, #152]
  3df904:	ed8d8a27 	fsts	s16, [sp, #156]
  3df908:	ed8d8a28 	fsts	s16, [sp, #160]
  3df90c:	ed8d8a29 	fsts	s16, [sp, #164]
  3df910:	e5cd40aa 	strb	r4, [sp, #170]
  3df914:	e5cd40ab 	strb	r4, [sp, #171]
  3df918:	ed8d8a2e 	fsts	s16, [sp, #184]
  3df91c:	e58d4084 	str	r4, [sp, #132]
  3df920:	ed8d8a2f 	fsts	s16, [sp, #188]
  3df924:	e59f8188 	ldr	r8, [pc, #392]	; 3dfab4 <_ZN16PhysicAttributes19CreateFixtureForTriERN6glitch4core8vector3dIfEES4_S4_S4_+0x228>
  3df928:	e28db00c 	add	fp, sp, #12	; 0xc
  3df92c:	e08f8008 	add	r8, pc, r8
  3df930:	eec66aa8 	fdivs	s13, s13, s17
  3df934:	ed8d6a23 	fsts	s12, [sp, #140]
  3df938:	eeb7aa00 	fconsts	s20, #112
  3df93c:	edcd6a22 	fsts	s13, [sp, #136]
  3df940:	eeb49ac7 	fcmpes	s18, s14
  3df944:	ed8daa2d 	fsts	s20, [sp, #180]
  3df948:	eef1fa10 	fmstat
  3df94c:	eef47ae9 	fcmpes	s15, s19
  3df950:	5eb09a47 	fcpyspl	s18, s14
  3df954:	eef1fa10 	fmstat
  3df958:	5ef09a67 	fcpyspl	s19, s15
  3df95c:	ebfeb252 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3df960:	e59f2150 	ldr	r2, [pc, #336]	; 3dfab8 <_ZN16PhysicAttributes19CreateFixtureForTriERN6glitch4core8vector3dIfEES4_S4_S4_+0x22c>
  3df964:	e28d1084 	add	r1, sp, #132	; 0x84
  3df968:	e7982002 	ldr	r2, [r8, r2]
  3df96c:	e1a03000 	mov	r3, r0
  3df970:	ed809a01 	fsts	s18, [r0, #4]
  3df974:	e5804000 	str	r4, [r0]
  3df978:	edc09a02 	fsts	s19, [r0, #8]
  3df97c:	e580400c 	str	r4, [r0, #12]
  3df980:	e5804010 	str	r4, [r0, #16]
  3df984:	e5920000 	ldr	r0, [r2]
  3df988:	e58d30b0 	str	r3, [sp, #176]
  3df98c:	eb1630da 	bl	96bcfc <_ZN7b2World10CreateBodyEPK9b2BodyDef>
  3df990:	e59fe124 	ldr	lr, [pc, #292]	; 3dfabc <_ZN16PhysicAttributes19CreateFixtureForTriERN6glitch4core8vector3dIfEES4_S4_S4_+0x230>
  3df994:	e28d10f0 	add	r1, sp, #240	; 0xf0
  3df998:	e59fc120 	ldr	ip, [pc, #288]	; 3dfac0 <_ZN16PhysicAttributes19CreateFixtureForTriERN6glitch4core8vector3dIfEES4_S4_S4_+0x234>
  3df99c:	e3a02002 	mov	r2, #2	; 0x2
  3df9a0:	e28d30e0 	add	r3, sp, #224	; 0xe0
  3df9a4:	ed9f4a3f 	flds	s8, [pc, #252]
  3df9a8:	e798e00e 	ldr	lr, [r8, lr]
  3df9ac:	e798c00c 	ldr	ip, [r8, ip]
  3df9b0:	e28ee008 	add	lr, lr, #8	; 0x8
  3df9b4:	e28cc008 	add	ip, ip, #8	; 0x8
  3df9b8:	e58d0004 	str	r0, [sp, #4]
  3df9bc:	edd67a00 	flds	s15, [r6]
  3df9c0:	edd74a01 	flds	s9, [r7, #4]
  3df9c4:	ed975a00 	flds	s10, [r7]
  3df9c8:	edd65a01 	flds	s11, [r6, #4]
  3df9cc:	ee355a67 	fsubs	s10, s10, s15
  3df9d0:	ed966a02 	flds	s12, [r6, #8]
  3df9d4:	edd76a02 	flds	s13, [r7, #8]
  3df9d8:	ed9a7a02 	flds	s14, [sl, #8]
  3df9dc:	edd97a02 	flds	s15, [r9, #8]
  3df9e0:	e1a0000b 	mov	r0, fp
  3df9e4:	ed8d4a33 	fsts	s8, [sp, #204]
  3df9e8:	e58de0c0 	str	lr, [sp, #192]
  3df9ec:	e3e06000 	mvn	r6, #0	; 0x0
  3df9f0:	e58dc00c 	str	ip, [sp, #12]
  3df9f4:	ed8d8a34 	fsts	s16, [sp, #208]
  3df9f8:	e1cd6dbc 	strh	r6, [sp, #220]
  3df9fc:	ed8d8a35 	fsts	s16, [sp, #212]
  3dfa00:	e58d40c4 	str	r4, [sp, #196]
  3dfa04:	ed8d8a06 	fsts	s16, [sp, #24]
  3dfa08:	e5cd40d8 	strb	r4, [sp, #216]
  3dfa0c:	ed8d8a07 	fsts	s16, [sp, #28]
  3dfa10:	e58d40c8 	str	r4, [sp, #200]
  3dfa14:	ed8d8a3c 	fsts	s16, [sp, #240]
  3dfa18:	ee745ae5 	fsubs	s11, s9, s11
  3dfa1c:	e1cd5dba 	strh	r5, [sp, #218]
  3dfa20:	eddf4a21 	flds	s9, [pc, #132]
  3dfa24:	e1cd4dbe 	strh	r4, [sp, #222]
  3dfa28:	edcd4a05 	fsts	s9, [sp, #20]
  3dfa2c:	e58d5010 	str	r5, [sp, #16]
  3dfa30:	e58d4080 	str	r4, [sp, #128]
  3dfa34:	ed8d8a3d 	fsts	s16, [sp, #244]
  3dfa38:	eec77aa8 	fdivs	s15, s15, s17
  3dfa3c:	ee855a28 	fdivs	s10, s10, s17
  3dfa40:	eec55aa8 	fdivs	s11, s11, s17
  3dfa44:	ed8d5a3e 	fsts	s10, [sp, #248]
  3dfa48:	ee866a28 	fdivs	s12, s12, s17
  3dfa4c:	edcd5a3f 	fsts	s11, [sp, #252]
  3dfa50:	eec66aa8 	fdivs	s13, s13, s17
  3dfa54:	ed8d6a38 	fsts	s12, [sp, #224]
  3dfa58:	ee877a28 	fdivs	s14, s14, s17
  3dfa5c:	edcd6a39 	fsts	s13, [sp, #228]
  3dfa60:	ed8d7a3a 	fsts	s14, [sp, #232]
  3dfa64:	edcd7a3b 	fsts	s15, [sp, #236]
  3dfa68:	eb16225c 	bl	9683e0 <_ZN14b2PolygonShape3SetEPK6b2Vec2iPKf>
  3dfa6c:	e59d0004 	ldr	r0, [sp, #4]
  3dfa70:	e28d10c0 	add	r1, sp, #192	; 0xc0
  3dfa74:	ed8daa35 	fsts	s20, [sp, #212]
  3dfa78:	e1cd6dbc 	strh	r6, [sp, #220]
  3dfa7c:	ed8d8a34 	fsts	s16, [sp, #208]
  3dfa80:	e1cd5dba 	strh	r5, [sp, #218]
  3dfa84:	e1cd4dbe 	strh	r4, [sp, #222]
  3dfa88:	e58db0c4 	str	fp, [sp, #196]
  3dfa8c:	eb162794 	bl	9698e4 <_ZN6b2Body13CreateFixtureEPK12b2FixtureDef>
  3dfa90:	e59d0004 	ldr	r0, [sp, #4]
  3dfa94:	e28ddf41 	add	sp, sp, #260	; 0x104
  3dfa98:	ecbd8b06 	vldmia	sp!, {d8-d10}
  3dfa9c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3dfaa0:	42c80000 	.word	0x42c80000
  3dfaa4:	00000000 	.word	0x00000000
  3dfaa8:	3e4ccccd 	.word	0x3e4ccccd
  3dfaac:	3c23d70a 	.word	0x3c23d70a
  3dfab0:	0094e248 	.word	0x0094e248
  3dfab4:	00aa5b78 	.word	0x00aa5b78
  3dfab8:	0000192c 	.word	0x0000192c
  3dfabc:	000026a0 	.word	0x000026a0
  3dfac0:	00001828 	.word	0x00001828
