/* _ZN12CharacterTabC2EP9CharacterPKcS3_
 * CharacterTab::CharacterTab(Character*, char const*, char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1023
 * Address: 0x005847b8  Size: 0x4758
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterTab
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1023
 * Status: analysis listing
 */

005847b8 <_ZN12CharacterTabC2EP9CharacterPKcS3_>:
  5847b8:	e59fc4fc 	ldr	ip, [pc, #1276]	; 584cbc <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x504>
  5847bc:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5847c0:	ed2d8b02 	vstmdb	sp!, {d8}
  5847c4:	e59fe4f4 	ldr	lr, [pc, #1268]	; 584cc0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x508>
  5847c8:	e24ddf71 	sub	sp, sp, #452	; 0x1c4
  5847cc:	e1a06003 	mov	r6, r3
  5847d0:	e59f34ec 	ldr	r3, [pc, #1260]	; 584cc4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x50c>
  5847d4:	e1a08002 	mov	r8, r2
  5847d8:	e58dc03c 	str	ip, [sp, #60]
  5847dc:	e307cabc 	movw	ip, #31420	; 0x7abc
  5847e0:	e58de054 	str	lr, [sp, #84]
  5847e4:	e340c001 	movt	ip, #1	; 0x1
  5847e8:	e59de03c 	ldr	lr, [sp, #60]
  5847ec:	e1a05000 	mov	r5, r0
  5847f0:	e58d1040 	str	r1, [sp, #64]
  5847f4:	e59d1054 	ldr	r1, [sp, #84]
  5847f8:	e08fe00e 	add	lr, pc, lr
  5847fc:	e58de03c 	str	lr, [sp, #60]
  584800:	e79e3003 	ldr	r3, [lr, r3]
  584804:	e79e2001 	ldr	r2, [lr, r1]
  584808:	e5933000 	ldr	r3, [r3]
  58480c:	e5922000 	ldr	r2, [r2]
  584810:	e58d21bc 	str	r2, [sp, #444]
  584814:	e793400c 	ldr	r4, [r3, ip]
  584818:	eb0e2865 	bl	90e9b4 <_ZN3glf8debugger9TweakableC2Ev>
  58481c:	e59d0040 	ldr	r0, [sp, #64]
  584820:	e3a03000 	mov	r3, #0	; 0x0
  584824:	e59f149c 	ldr	r1, [pc, #1180]	; 584cc8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x510>
  584828:	e5854054 	str	r4, [r5, #84]
  58482c:	e59dc03c 	ldr	ip, [sp, #60]
  584830:	e59f2494 	ldr	r2, [pc, #1172]	; 584ccc <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x514>
  584834:	e5853060 	str	r3, [r5, #96]
  584838:	e79c1001 	ldr	r1, [ip, r1]
  58483c:	e79c2002 	ldr	r2, [ip, r2]
  584840:	e2811008 	add	r1, r1, #8	; 0x8
  584844:	e5853058 	str	r3, [r5, #88]
  584848:	e282200c 	add	r2, r2, #12	; 0xc
  58484c:	e5851000 	str	r1, [r5]
  584850:	e58521dc 	str	r2, [r5, #476]
  584854:	e585305c 	str	r3, [r5, #92]
  584858:	e59de040 	ldr	lr, [sp, #64]
  58485c:	e58521d8 	str	r2, [r5, #472]
  584860:	e585e064 	str	lr, [r5, #100]
  584864:	ebff9926 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  584868:	e3500000 	cmp	r0, #0	; 0x0
  58486c:	0a000f36 	beq	58854c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3d94>
  584870:	e59f1458 	ldr	r1, [pc, #1112]	; 584cd0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x518>
  584874:	e28d4f5b 	add	r4, sp, #364	; 0x16c
  584878:	e1a02008 	mov	r2, r8
  58487c:	e1a03006 	mov	r3, r6
  584880:	e08f1001 	add	r1, pc, r1
  584884:	e1a00004 	mov	r0, r4
  584888:	ebf7b25f 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  58488c:	e1a01004 	mov	r1, r4
  584890:	e2850040 	add	r0, r5, #64	; 0x40
  584894:	eb1bad76 	bl	c6fe74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37d38>
  584898:	e2857e11 	add	r7, r5, #272	; 0x110
  58489c:	e2852068 	add	r2, r5, #104	; 0x68
  5848a0:	e3a03000 	mov	r3, #0	; 0x0
  5848a4:	e4823004 	str	r3, [r2], #4
  5848a8:	e1520007 	cmp	r2, r7
  5848ac:	1afffffc 	bne	5848a4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0xec>
  5848b0:	eef77a00 	fconsts	s15, #112
  5848b4:	e2851f76 	add	r1, r5, #472	; 0x1d8
  5848b8:	e58d102c 	str	r1, [sp, #44]
  5848bc:	ed9f7afd 	flds	s14, [pc, #1012]
  5848c0:	e59f140c 	ldr	r1, [pc, #1036]	; 584cd4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x51c>
  5848c4:	ed857a4a 	fsts	s14, [r5, #296]
  5848c8:	ed857a48 	fsts	s14, [r5, #288]
  5848cc:	ed857a49 	fsts	s14, [r5, #292]
  5848d0:	e58531b4 	str	r3, [r5, #436]
  5848d4:	e3a02002 	mov	r2, #2	; 0x2
  5848d8:	e5c53110 	strb	r3, [r5, #272]
  5848dc:	e08f1001 	add	r1, pc, r1
  5848e0:	e5c53111 	strb	r3, [r5, #273]
  5848e4:	e5c53112 	strb	r3, [r5, #274]
  5848e8:	e585316c 	str	r3, [r5, #364]
  5848ec:	e5853170 	str	r3, [r5, #368]
  5848f0:	edc57a47 	fsts	s15, [r5, #284]
  5848f4:	edc57a51 	fsts	s15, [r5, #324]
  5848f8:	edc57a4f 	fsts	s15, [r5, #316]
  5848fc:	e5853180 	str	r3, [r5, #384]
  584900:	e5853188 	str	r3, [r5, #392]
  584904:	e5853190 	str	r3, [r5, #400]
  584908:	e5853194 	str	r3, [r5, #404]
  58490c:	e5852168 	str	r2, [r5, #360]
  584910:	e3a0207d 	mov	r2, #125	; 0x7d
  584914:	e58521cc 	str	r2, [r5, #460]
  584918:	e3a02064 	mov	r2, #100	; 0x64
  58491c:	e5852184 	str	r2, [r5, #388]
  584920:	e3a02001 	mov	r2, #1	; 0x1
  584924:	e585218c 	str	r2, [r5, #396]
  584928:	e59d002c 	ldr	r0, [sp, #44]
  58492c:	e5853198 	str	r3, [r5, #408]
  584930:	e585319c 	str	r3, [r5, #412]
  584934:	e58531a0 	str	r3, [r5, #416]
  584938:	e58531a4 	str	r3, [r5, #420]
  58493c:	e58531a8 	str	r3, [r5, #424]
  584940:	e58531ac 	str	r3, [r5, #428]
  584944:	e58531b0 	str	r3, [r5, #432]
  584948:	e58531b8 	str	r3, [r5, #440]
  58494c:	eb1bad48 	bl	c6fe74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37d38>
  584950:	e59f1380 	ldr	r1, [pc, #896]	; 584cd8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x520>
  584954:	e1a00005 	mov	r0, r5
  584958:	e59f437c 	ldr	r4, [pc, #892]	; 584cdc <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x524>
  58495c:	e08f1001 	add	r1, pc, r1
  584960:	e59f8378 	ldr	r8, [pc, #888]	; 584ce0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x528>
  584964:	ebff6e26 	bl	560204 <_ZN3glf8debugger9Tweakable9PushGroupEPKc>
  584968:	e59f1374 	ldr	r1, [pc, #884]	; 584ce4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x52c>
  58496c:	e59f6374 	ldr	r6, [pc, #884]	; 584ce8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x530>
  584970:	e08f4004 	add	r4, pc, r4
  584974:	e08f1001 	add	r1, pc, r1
  584978:	e1a00005 	mov	r0, r5
  58497c:	e59d202c 	ldr	r2, [sp, #44]
  584980:	e08f8008 	add	r8, pc, r8
  584984:	ebf81bcf 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  584988:	e08f6006 	add	r6, pc, r6
  58498c:	e1a01004 	mov	r1, r4
  584990:	e1a00005 	mov	r0, r5
  584994:	e2852f61 	add	r2, r5, #388	; 0x184
  584998:	ebff6dca 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  58499c:	e1a01004 	mov	r1, r4
  5849a0:	e1a00005 	mov	r0, r5
  5849a4:	e1a02008 	mov	r2, r8
  5849a8:	e1a03006 	mov	r3, r6
  5849ac:	ebf81c5e 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  5849b0:	e5950064 	ldr	r0, [r5, #100]
  5849b4:	ebff98d2 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  5849b8:	e3500000 	cmp	r0, #0	; 0x0
  5849bc:	028d4f6b 	addeq	r4, sp, #428	; 0x1ac
  5849c0:	1a000f0d 	bne	5885fc <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3e44>
  5849c4:	e59f8320 	ldr	r8, [pc, #800]	; 584cec <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x534>
  5849c8:	e1a00005 	mov	r0, r5
  5849cc:	e59d3040 	ldr	r3, [sp, #64]
  5849d0:	e2852f4f 	add	r2, r5, #316	; 0x13c
  5849d4:	e08f8008 	add	r8, pc, r8
  5849d8:	e59f6310 	ldr	r6, [pc, #784]	; 584cf0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x538>
  5849dc:	e1a01008 	mov	r1, r8
  5849e0:	e2833e73 	add	r3, r3, #1840	; 0x730
  5849e4:	e58d3028 	str	r3, [sp, #40]
  5849e8:	ebf81b83 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  5849ec:	e59f2300 	ldr	r2, [pc, #768]	; 584cf4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x53c>
  5849f0:	e1a01008 	mov	r1, r8
  5849f4:	e59f32fc 	ldr	r3, [pc, #764]	; 584cf8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x540>
  5849f8:	e1a00005 	mov	r0, r5
  5849fc:	e59dc040 	ldr	ip, [sp, #64]
  584a00:	e08f2002 	add	r2, pc, r2
  584a04:	e08f3003 	add	r3, pc, r3
  584a08:	e08f6006 	add	r6, pc, r6
  584a0c:	e28ccd1d 	add	ip, ip, #1856	; 0x740
  584a10:	e58dc038 	str	ip, [sp, #56]
  584a14:	ebf81c44 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  584a18:	e59f12dc 	ldr	r1, [pc, #732]	; 584cfc <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x544>
  584a1c:	e1a00005 	mov	r0, r5
  584a20:	e08f1001 	add	r1, pc, r1
  584a24:	ebff6df6 	bl	560204 <_ZN3glf8debugger9Tweakable9PushGroupEPKc>
  584a28:	e1a02005 	mov	r2, r5
  584a2c:	eddf7aa1 	flds	s15, [pc, #644]
  584a30:	e1a00005 	mov	r0, r5
  584a34:	ee17ea90 	fmrs	lr, s15
  584a38:	e1a01006 	mov	r1, r6
  584a3c:	e5a2e148 	str	lr, [r2, #328]!
  584a40:	ebf81b6d 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  584a44:	e59f22b4 	ldr	r2, [pc, #692]	; 584d00 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x548>
  584a48:	e59f32b4 	ldr	r3, [pc, #692]	; 584d04 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x54c>
  584a4c:	e1a01006 	mov	r1, r6
  584a50:	e08f2002 	add	r2, pc, r2
  584a54:	e1a00005 	mov	r0, r5
  584a58:	e08f3003 	add	r3, pc, r3
  584a5c:	ebf81c32 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  584a60:	e59f12a0 	ldr	r1, [pc, #672]	; 584d08 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x550>
  584a64:	e1a00005 	mov	r0, r5
  584a68:	e59d202c 	ldr	r2, [sp, #44]
  584a6c:	e08f1001 	add	r1, pc, r1
  584a70:	ebf81b94 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  584a74:	e595303c 	ldr	r3, [r5, #60]
  584a78:	e59d1040 	ldr	r1, [sp, #64]
  584a7c:	e1a00005 	mov	r0, r5
  584a80:	e593301c 	ldr	r3, [r3, #28]
  584a84:	e2812e9b 	add	r2, r1, #2480	; 0x9b0
  584a88:	e59f127c 	ldr	r1, [pc, #636]	; 584d0c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x554>
  584a8c:	e2822001 	add	r2, r2, #1	; 0x1
  584a90:	e08f1001 	add	r1, pc, r1
  584a94:	e585303c 	str	r3, [r5, #60]
  584a98:	ebf81bbd 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  584a9c:	e59d3040 	ldr	r3, [sp, #64]
  584aa0:	e59f1268 	ldr	r1, [pc, #616]	; 584d10 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x558>
  584aa4:	e1a00005 	mov	r0, r5
  584aa8:	e2832e6b 	add	r2, r3, #1712	; 0x6b0
  584aac:	e08f1001 	add	r1, pc, r1
  584ab0:	ebf81bb7 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  584ab4:	e59f1258 	ldr	r1, [pc, #600]	; 584d14 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x55c>
  584ab8:	e1a00005 	mov	r0, r5
  584abc:	e59d2028 	ldr	r2, [sp, #40]
  584ac0:	e08f1001 	add	r1, pc, r1
  584ac4:	ebf81bb2 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  584ac8:	e59dc028 	ldr	ip, [sp, #40]
  584acc:	e59f1244 	ldr	r1, [pc, #580]	; 584d18 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x560>
  584ad0:	e1a00005 	mov	r0, r5
  584ad4:	e28c2007 	add	r2, ip, #7	; 0x7
  584ad8:	e08f1001 	add	r1, pc, r1
  584adc:	ebf81bac 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  584ae0:	e59de028 	ldr	lr, [sp, #40]
  584ae4:	e59f1230 	ldr	r1, [pc, #560]	; 584d1c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x564>
  584ae8:	e1a00005 	mov	r0, r5
  584aec:	e28e2001 	add	r2, lr, #1	; 0x1
  584af0:	e08f1001 	add	r1, pc, r1
  584af4:	ebf81ba6 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  584af8:	e59dc03c 	ldr	ip, [sp, #60]
  584afc:	e59f321c 	ldr	r3, [pc, #540]	; 584d20 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x568>
  584b00:	e1a00005 	mov	r0, r5
  584b04:	e59f1218 	ldr	r1, [pc, #536]	; 584d24 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x56c>
  584b08:	e79c2003 	ldr	r2, [ip, r3]
  584b0c:	e08f1001 	add	r1, pc, r1
  584b10:	ebf81b9f 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  584b14:	e59de038 	ldr	lr, [sp, #56]
  584b18:	e59f1208 	ldr	r1, [pc, #520]	; 584d28 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x570>
  584b1c:	e1a00005 	mov	r0, r5
  584b20:	e28e2002 	add	r2, lr, #2	; 0x2
  584b24:	e08f1001 	add	r1, pc, r1
  584b28:	ebf81b99 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  584b2c:	e59d1028 	ldr	r1, [sp, #40]
  584b30:	e1a00005 	mov	r0, r5
  584b34:	e2812008 	add	r2, r1, #8	; 0x8
  584b38:	e59f11ec 	ldr	r1, [pc, #492]	; 584d2c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x574>
  584b3c:	e08f1001 	add	r1, pc, r1
  584b40:	ebf81b93 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  584b44:	e59d3028 	ldr	r3, [sp, #40]
  584b48:	e59f11e0 	ldr	r1, [pc, #480]	; 584d30 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x578>
  584b4c:	e1a00005 	mov	r0, r5
  584b50:	e2832009 	add	r2, r3, #9	; 0x9
  584b54:	e08f1001 	add	r1, pc, r1
  584b58:	ebf81b8d 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  584b5c:	e59f11d0 	ldr	r1, [pc, #464]	; 584d34 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x57c>
  584b60:	e1a00005 	mov	r0, r5
  584b64:	e59d2038 	ldr	r2, [sp, #56]
  584b68:	e08f1001 	add	r1, pc, r1
  584b6c:	ebf81b88 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  584b70:	e5950064 	ldr	r0, [r5, #100]
  584b74:	ebff9862 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  584b78:	e3500000 	cmp	r0, #0	; 0x0
  584b7c:	0a000e62 	beq	58850c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3d54>
  584b80:	e59f31b0 	ldr	r3, [pc, #432]	; 584d38 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x580>
  584b84:	e1a00005 	mov	r0, r5
  584b88:	e59dc03c 	ldr	ip, [sp, #60]
  584b8c:	e59f11a8 	ldr	r1, [pc, #424]	; 584d3c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x584>
  584b90:	e79c2003 	ldr	r2, [ip, r3]
  584b94:	e08f1001 	add	r1, pc, r1
  584b98:	ebf81b7d 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  584b9c:	e59f119c 	ldr	r1, [pc, #412]	; 584d40 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x588>
  584ba0:	e1a00005 	mov	r0, r5
  584ba4:	e59d202c 	ldr	r2, [sp, #44]
  584ba8:	e08f1001 	add	r1, pc, r1
  584bac:	ebf81b45 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  584bb0:	e5950064 	ldr	r0, [r5, #100]
  584bb4:	ebff9852 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  584bb8:	e3500000 	cmp	r0, #0	; 0x0
  584bbc:	0a000f05 	beq	5887d8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x4020>
  584bc0:	e5953064 	ldr	r3, [r5, #100]
  584bc4:	e1a02005 	mov	r2, r5
  584bc8:	e59f1174 	ldr	r1, [pc, #372]	; 584d44 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x58c>
  584bcc:	e1a00005 	mov	r0, r5
  584bd0:	e5933008 	ldr	r3, [r3, #8]
  584bd4:	e08f1001 	add	r1, pc, r1
  584bd8:	e7e033d3 	ubfx	r3, r3, #7, #1
  584bdc:	e5e23118 	strb	r3, [r2, #280]!
  584be0:	ebf81b6b 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  584be4:	e5950064 	ldr	r0, [r5, #100]
  584be8:	ebff9845 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  584bec:	e3500000 	cmp	r0, #0	; 0x0
  584bf0:	0a000e3b 	beq	5884e4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3d2c>
  584bf4:	e59f114c 	ldr	r1, [pc, #332]	; 584d48 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x590>
  584bf8:	e1a00005 	mov	r0, r5
  584bfc:	e59d202c 	ldr	r2, [sp, #44]
  584c00:	e08f1001 	add	r1, pc, r1
  584c04:	ebf81b2f 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  584c08:	e595303c 	ldr	r3, [r5, #60]
  584c0c:	e1a00005 	mov	r0, r5
  584c10:	e59f1134 	ldr	r1, [pc, #308]	; 584d4c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x594>
  584c14:	e593301c 	ldr	r3, [r3, #28]
  584c18:	e08f1001 	add	r1, pc, r1
  584c1c:	e585303c 	str	r3, [r5, #60]
  584c20:	ebff6d77 	bl	560204 <_ZN3glf8debugger9Tweakable9PushGroupEPKc>
  584c24:	e5950064 	ldr	r0, [r5, #100]
  584c28:	ebff9835 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  584c2c:	e3500000 	cmp	r0, #0	; 0x0
  584c30:	028de05c 	addeq	lr, sp, #92	; 0x5c
  584c34:	058de01c 	streq	lr, [sp, #28]
  584c38:	1a000e99 	bne	5886a4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3eec>
  584c3c:	e59f110c 	ldr	r1, [pc, #268]	; 584d50 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x598>
  584c40:	e1a00005 	mov	r0, r5
  584c44:	e2853f45 	add	r3, r5, #276	; 0x114
  584c48:	e58d3044 	str	r3, [sp, #68]
  584c4c:	e08f1001 	add	r1, pc, r1
  584c50:	e59f60fc 	ldr	r6, [pc, #252]	; 584d54 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x59c>
  584c54:	ebff6d6a 	bl	560204 <_ZN3glf8debugger9Tweakable9PushGroupEPKc>
  584c58:	e59f10f8 	ldr	r1, [pc, #248]	; 584d58 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x5a0>
  584c5c:	e1a00005 	mov	r0, r5
  584c60:	e59d202c 	ldr	r2, [sp, #44]
  584c64:	e08f1001 	add	r1, pc, r1
  584c68:	e08f6006 	add	r6, pc, r6
  584c6c:	ebf81b15 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  584c70:	e59f10e4 	ldr	r1, [pc, #228]	; 584d5c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x5a4>
  584c74:	e1a00005 	mov	r0, r5
  584c78:	e59d202c 	ldr	r2, [sp, #44]
  584c7c:	e08f1001 	add	r1, pc, r1
  584c80:	e59f80d8 	ldr	r8, [pc, #216]	; 584d60 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x5a8>
  584c84:	ebf81b0f 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  584c88:	e59f10d4 	ldr	r1, [pc, #212]	; 584d64 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x5ac>
  584c8c:	e1a00005 	mov	r0, r5
  584c90:	e59d202c 	ldr	r2, [sp, #44]
  584c94:	e08f1001 	add	r1, pc, r1
  584c98:	e08f8008 	add	r8, pc, r8
  584c9c:	ebf81b09 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  584ca0:	e59f10c0 	ldr	r1, [pc, #192]	; 584d68 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x5b0>
  584ca4:	e1a00005 	mov	r0, r5
  584ca8:	e59d202c 	ldr	r2, [sp, #44]
  584cac:	e08f1001 	add	r1, pc, r1
  584cb0:	ebf81b04 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  584cb4:	ea00009e 	b	584f34 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x77c>
  584cb8:	00000000 	.word	0x00000000
  584cbc:	00900cac 	.word	0x00900cac
  584cc0:	00004038 	.word	0x00004038
  584cc4:	000047e0 	.word	0x000047e0
  584cc8:	00002538 	.word	0x00002538
  584ccc:	00004b4c 	.word	0x00004b4c
  584cd0:	007ca0a0 	.word	0x007ca0a0
  584cd4:	007a9f5c 	.word	0x007a9f5c
  584cd8:	007a76f4 	.word	0x007a76f4
  584cdc:	007c9fbc 	.word	0x007c9fbc
  584ce0:	007c9fbc 	.word	0x007c9fbc
  584ce4:	007a7d00 	.word	0x007a7d00
  584ce8:	007efb5c 	.word	0x007efb5c
  584cec:	007c9fa8 	.word	0x007c9fa8
  584cf0:	007c9f94 	.word	0x007c9f94
  584cf4:	007c9f8c 	.word	0x007c9f8c
  584cf8:	007efae0 	.word	0x007efae0
  584cfc:	007c9f74 	.word	0x007c9f74
  584d00:	007c9f58 	.word	0x007c9f58
  584d04:	007c9f58 	.word	0x007c9f58
  584d08:	007c9f6c 	.word	0x007c9f6c
  584d0c:	007c9f50 	.word	0x007c9f50
  584d10:	007c9f44 	.word	0x007c9f44
  584d14:	007d0430 	.word	0x007d0430
  584d18:	007c9f28 	.word	0x007c9f28
  584d1c:	007c9f1c 	.word	0x007c9f1c
  584d20:	00004540 	.word	0x00004540
  584d24:	007c9f10 	.word	0x007c9f10
  584d28:	007c9f0c 	.word	0x007c9f0c
  584d2c:	007c9f00 	.word	0x007c9f00
  584d30:	007c9ef4 	.word	0x007c9ef4
  584d34:	007c9ef0 	.word	0x007c9ef0
  584d38:	000016ac 	.word	0x000016ac
  584d3c:	007c9ed8 	.word	0x007c9ed8
  584d40:	007c9f18 	.word	0x007c9f18
  584d44:	007a6bc0 	.word	0x007a6bc0
  584d48:	007c9ee4 	.word	0x007c9ee4
  584d4c:	007a7ae8 	.word	0x007a7ae8
  584d50:	007c9ec4 	.word	0x007c9ec4
  584d54:	007ca080 	.word	0x007ca080
  584d58:	007c9eb4 	.word	0x007c9eb4
  584d5c:	007c9eb0 	.word	0x007c9eb0
  584d60:	007ef84c 	.word	0x007ef84c
  584d64:	007c9eb0 	.word	0x007c9eb0
  584d68:	007c9eac 	.word	0x007c9eac
  584d6c:	007c9c30 	.word	0x007c9c30
  584d70:	007c9c38 	.word	0x007c9c38
  584d74:	007c9c44 	.word	0x007c9c44
  584d78:	007c9c44 	.word	0x007c9c44
  584d7c:	0081b5dc 	.word	0x0081b5dc
  584d80:	0082d5b0 	.word	0x0082d5b0
  584d84:	007a6954 	.word	0x007a6954
  584d88:	007c9c00 	.word	0x007c9c00
  584d8c:	007c9bfc 	.word	0x007c9bfc
  584d90:	007c9bf8 	.word	0x007c9bf8
  584d94:	007c9bec 	.word	0x007c9bec
  584d98:	007c9be8 	.word	0x007c9be8
  584d9c:	007c9be8 	.word	0x007c9be8
  584da0:	007c9be8 	.word	0x007c9be8
  584da4:	007c9bdc 	.word	0x007c9bdc
  584da8:	007c9bd4 	.word	0x007c9bd4
  584dac:	007c9bcc 	.word	0x007c9bcc
  584db0:	007c9bd8 	.word	0x007c9bd8
  584db4:	007c9bdc 	.word	0x007c9bdc
  584db8:	007c9bd8 	.word	0x007c9bd8
  584dbc:	007c9bd0 	.word	0x007c9bd0
  584dc0:	007c9bc4 	.word	0x007c9bc4
  584dc4:	00000b28 	.word	0x00000b28
  584dc8:	007c9bb0 	.word	0x007c9bb0
  584dcc:	007c9b8c 	.word	0x007c9b8c
  584dd0:	00003748 	.word	0x00003748
  584dd4:	00802e58 	.word	0x00802e58
  584dd8:	007c9bec 	.word	0x007c9bec
  584ddc:	007c9be0 	.word	0x007c9be0
  584de0:	007c9bd4 	.word	0x007c9bd4
  584de4:	007c9bc4 	.word	0x007c9bc4
  584de8:	007c9ba8 	.word	0x007c9ba8
  584dec:	007c9b8c 	.word	0x007c9b8c
  584df0:	007c9b74 	.word	0x007c9b74
  584df4:	007ef264 	.word	0x007ef264
  584df8:	007c9b4c 	.word	0x007c9b4c
  584dfc:	007c96b0 	.word	0x007c96b0
  584e00:	007c9b54 	.word	0x007c9b54
  584e04:	007c9b70 	.word	0x007c9b70
  584e08:	007c9b64 	.word	0x007c9b64
  584e0c:	007c9b6c 	.word	0x007c9b6c
  584e10:	007ef1c0 	.word	0x007ef1c0
  584e14:	007c9b50 	.word	0x007c9b50
  584e18:	000020f0 	.word	0x000020f0
  584e1c:	007c9b38 	.word	0x007c9b38
  584e20:	007c9b1c 	.word	0x007c9b1c
  584e24:	007c9af4 	.word	0x007c9af4
  584e28:	00001e00 	.word	0x00001e00
  584e2c:	00001838 	.word	0x00001838
  584e30:	00003600 	.word	0x00003600
  584e34:	007c9abc 	.word	0x007c9abc
  584e38:	007c994c 	.word	0x007c994c
  584e3c:	000021d8 	.word	0x000021d8
  584e40:	00822570 	.word	0x00822570
  584e44:	007cc458 	.word	0x007cc458
  584e48:	007c97cc 	.word	0x007c97cc
  584e4c:	007eef04 	.word	0x007eef04
  584e50:	007c98c4 	.word	0x007c98c4
  584e54:	007c98c0 	.word	0x007c98c0
  584e58:	007eee80 	.word	0x007eee80
  584e5c:	007c98ac 	.word	0x007c98ac
  584e60:	007c98b0 	.word	0x007c98b0
  584e64:	007c9898 	.word	0x007c9898
  584e68:	007c0760 	.word	0x007c0760
  584e6c:	007c98a8 	.word	0x007c98a8
  584e70:	007c98a8 	.word	0x007c98a8
  584e74:	007c988c 	.word	0x007c988c
  584e78:	007c9840 	.word	0x007c9840
  584e7c:	007c984c 	.word	0x007c984c
  584e80:	007c9828 	.word	0x007c9828
  584e84:	007c9748 	.word	0x007c9748
  584e88:	007c9844 	.word	0x007c9844
  584e8c:	007c982c 	.word	0x007c982c
  584e90:	007c97ac 	.word	0x007c97ac
  584e94:	007c97cc 	.word	0x007c97cc
  584e98:	007c9824 	.word	0x007c9824
  584e9c:	007ce4a4 	.word	0x007ce4a4
  584ea0:	007c976c 	.word	0x007c976c
  584ea4:	007c9754 	.word	0x007c9754
  584ea8:	007c951c 	.word	0x007c951c
  584eac:	007c96bc 	.word	0x007c96bc
  584eb0:	007ce314 	.word	0x007ce314
  584eb4:	007c9698 	.word	0x007c9698
  584eb8:	007c9688 	.word	0x007c9688
  584ebc:	007c9678 	.word	0x007c9678
  584ec0:	007c9664 	.word	0x007c9664
  584ec4:	007c9650 	.word	0x007c9650
  584ec8:	007c9648 	.word	0x007c9648
  584ecc:	007c9680 	.word	0x007c9680
  584ed0:	007c9640 	.word	0x007c9640
  584ed4:	007c9634 	.word	0x007c9634
  584ed8:	007eea5c 	.word	0x007eea5c
  584edc:	007ca170 	.word	0x007ca170
  584ee0:	007c9620 	.word	0x007c9620
  584ee4:	007c9668 	.word	0x007c9668
  584ee8:	007c960c 	.word	0x007c960c
  584eec:	007cbab4 	.word	0x007cbab4
  584ef0:	007ce280 	.word	0x007ce280
  584ef4:	007c95d8 	.word	0x007c95d8
  584ef8:	007c95d4 	.word	0x007c95d4
  584efc:	007c95cc 	.word	0x007c95cc
  584f00:	007a5608 	.word	0x007a5608
  584f04:	007c95d0 	.word	0x007c95d0
  584f08:	007c95f0 	.word	0x007c95f0
  584f0c:	007c95f4 	.word	0x007c95f4
  584f10:	007c7d7c 	.word	0x007c7d7c
  584f14:	00002454 	.word	0x00002454
  584f18:	00821e2c 	.word	0x00821e2c
  584f1c:	00821e1c 	.word	0x00821e1c
  584f20:	00821e10 	.word	0x00821e10
  584f24:	00821e04 	.word	0x00821e04
  584f28:	007c9ddc 	.word	0x007c9ddc
  584f2c:	007c7a04 	.word	0x007c7a04
  584f30:	007ee5cc 	.word	0x007ee5cc
  584f34:	e51f11d0 	ldr	r1, [pc, #-464]	; 584d6c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x5b4>
  584f38:	e1a00005 	mov	r0, r5
  584f3c:	e59d202c 	ldr	r2, [sp, #44]
  584f40:	e08f1001 	add	r1, pc, r1
  584f44:	ebf81a5f 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  584f48:	e51f11e0 	ldr	r1, [pc, #-480]	; 584d70 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x5b8>
  584f4c:	e1a00005 	mov	r0, r5
  584f50:	e59d202c 	ldr	r2, [sp, #44]
  584f54:	e08f1001 	add	r1, pc, r1
  584f58:	ebf81a5a 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  584f5c:	e51f11f0 	ldr	r1, [pc, #-496]	; 584d74 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x5bc>
  584f60:	e1a00005 	mov	r0, r5
  584f64:	e59d202c 	ldr	r2, [sp, #44]
  584f68:	e08f1001 	add	r1, pc, r1
  584f6c:	ebf81a55 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  584f70:	e51f1200 	ldr	r1, [pc, #-512]	; 584d78 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x5c0>
  584f74:	e1a00005 	mov	r0, r5
  584f78:	e59d202c 	ldr	r2, [sp, #44]
  584f7c:	e08f1001 	add	r1, pc, r1
  584f80:	ebf81a50 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  584f84:	e595303c 	ldr	r3, [r5, #60]
  584f88:	e51f1214 	ldr	r1, [pc, #-532]	; 584d7c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x5c4>
  584f8c:	e1a00005 	mov	r0, r5
  584f90:	e2852e12 	add	r2, r5, #288	; 0x120
  584f94:	e593301c 	ldr	r3, [r3, #28]
  584f98:	e08f1001 	add	r1, pc, r1
  584f9c:	e585303c 	str	r3, [r5, #60]
  584fa0:	ebf81a15 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  584fa4:	e51f122c 	ldr	r1, [pc, #-556]	; 584d80 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x5c8>
  584fa8:	e1a00005 	mov	r0, r5
  584fac:	e2852f49 	add	r2, r5, #292	; 0x124
  584fb0:	e08f1001 	add	r1, pc, r1
  584fb4:	ebf81a10 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  584fb8:	e51f123c 	ldr	r1, [pc, #-572]	; 584d84 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x5cc>
  584fbc:	e1a00005 	mov	r0, r5
  584fc0:	e2852f4a 	add	r2, r5, #296	; 0x128
  584fc4:	e08f1001 	add	r1, pc, r1
  584fc8:	ebf81a0b 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  584fcc:	e51f124c 	ldr	r1, [pc, #-588]	; 584d88 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x5d0>
  584fd0:	e1a00005 	mov	r0, r5
  584fd4:	e59d202c 	ldr	r2, [sp, #44]
  584fd8:	e08f1001 	add	r1, pc, r1
  584fdc:	ebf81a39 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  584fe0:	e51f125c 	ldr	r1, [pc, #-604]	; 584d8c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x5d4>
  584fe4:	e1a00005 	mov	r0, r5
  584fe8:	e59d202c 	ldr	r2, [sp, #44]
  584fec:	e08f1001 	add	r1, pc, r1
  584ff0:	ebf81a34 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  584ff4:	e51f126c 	ldr	r1, [pc, #-620]	; 584d90 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x5d8>
  584ff8:	e1a00005 	mov	r0, r5
  584ffc:	e2852f77 	add	r2, r5, #476	; 0x1dc
  585000:	e08f1001 	add	r1, pc, r1
  585004:	ebf81a2f 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  585008:	e51f127c 	ldr	r1, [pc, #-636]	; 584d94 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x5dc>
  58500c:	e1a00005 	mov	r0, r5
  585010:	e59d202c 	ldr	r2, [sp, #44]
  585014:	e08f1001 	add	r1, pc, r1
  585018:	ebf81a2a 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  58501c:	e51f128c 	ldr	r1, [pc, #-652]	; 584d98 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x5e0>
  585020:	e1a00005 	mov	r0, r5
  585024:	e59d202c 	ldr	r2, [sp, #44]
  585028:	e08f1001 	add	r1, pc, r1
  58502c:	ebf81a25 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  585030:	e51f129c 	ldr	r1, [pc, #-668]	; 584d9c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x5e4>
  585034:	e1a00005 	mov	r0, r5
  585038:	e59d202c 	ldr	r2, [sp, #44]
  58503c:	e08f1001 	add	r1, pc, r1
  585040:	ebf81a20 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  585044:	e51f12ac 	ldr	r1, [pc, #-684]	; 584da0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x5e8>
  585048:	e1a00005 	mov	r0, r5
  58504c:	e59d202c 	ldr	r2, [sp, #44]
  585050:	e08f1001 	add	r1, pc, r1
  585054:	ebf81a1b 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  585058:	e51f12bc 	ldr	r1, [pc, #-700]	; 584da4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x5ec>
  58505c:	e1a00005 	mov	r0, r5
  585060:	e59d202c 	ldr	r2, [sp, #44]
  585064:	e08f1001 	add	r1, pc, r1
  585068:	ebf81a16 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  58506c:	e51f12cc 	ldr	r1, [pc, #-716]	; 584da8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x5f0>
  585070:	e1a00005 	mov	r0, r5
  585074:	e59d202c 	ldr	r2, [sp, #44]
  585078:	e08f1001 	add	r1, pc, r1
  58507c:	ebf81a11 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  585080:	e51f12dc 	ldr	r1, [pc, #-732]	; 584dac <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x5f4>
  585084:	e1a00005 	mov	r0, r5
  585088:	e59d202c 	ldr	r2, [sp, #44]
  58508c:	e08f1001 	add	r1, pc, r1
  585090:	ebf81a0c 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  585094:	e51f12ec 	ldr	r1, [pc, #-748]	; 584db0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x5f8>
  585098:	e1a00005 	mov	r0, r5
  58509c:	e59d202c 	ldr	r2, [sp, #44]
  5850a0:	e08f1001 	add	r1, pc, r1
  5850a4:	ebf81a07 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  5850a8:	e59dc044 	ldr	ip, [sp, #68]
  5850ac:	e51f1300 	ldr	r1, [pc, #-768]	; 584db4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x5fc>
  5850b0:	e1a00005 	mov	r0, r5
  5850b4:	e28c2002 	add	r2, ip, #2	; 0x2
  5850b8:	e08f1001 	add	r1, pc, r1
  5850bc:	ebf81a34 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  5850c0:	e5952064 	ldr	r2, [r5, #100]
  5850c4:	e51f1314 	ldr	r1, [pc, #-788]	; 584db8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x600>
  5850c8:	e1a00005 	mov	r0, r5
  5850cc:	e2822d1d 	add	r2, r2, #1856	; 0x740
  5850d0:	e08f1001 	add	r1, pc, r1
  5850d4:	e2822001 	add	r2, r2, #1	; 0x1
  5850d8:	ebf81a2d 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  5850dc:	e5952064 	ldr	r2, [r5, #100]
  5850e0:	e51f132c 	ldr	r1, [pc, #-812]	; 584dbc <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x604>
  5850e4:	e1a00005 	mov	r0, r5
  5850e8:	e2822e6d 	add	r2, r2, #1744	; 0x6d0
  5850ec:	e08f1001 	add	r1, pc, r1
  5850f0:	e282200f 	add	r2, r2, #15	; 0xf
  5850f4:	ebf81a26 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  5850f8:	e51f1340 	ldr	r1, [pc, #-832]	; 584dc0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x608>
  5850fc:	e1a00005 	mov	r0, r5
  585100:	e59d202c 	ldr	r2, [sp, #44]
  585104:	e08f1001 	add	r1, pc, r1
  585108:	ebf819ee 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  58510c:	e59de03c 	ldr	lr, [sp, #60]
  585110:	e51f3354 	ldr	r3, [pc, #-852]	; 584dc4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x60c>
  585114:	e1a00005 	mov	r0, r5
  585118:	e51f1358 	ldr	r1, [pc, #-856]	; 584dc8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x610>
  58511c:	e79e2003 	ldr	r2, [lr, r3]
  585120:	e08f1001 	add	r1, pc, r1
  585124:	ebf81a1a 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  585128:	e5953064 	ldr	r3, [r5, #100]
  58512c:	e1a00003 	mov	r0, r3
  585130:	e5933000 	ldr	r3, [r3]
  585134:	e1a0e00f 	mov	lr, pc
  585138:	e593f08c 	ldr	pc, [r3, #140]
  58513c:	e1a02005 	mov	r2, r5
  585140:	e1a01006 	mov	r1, r6
  585144:	edd07a22 	flds	s15, [r0, #136]
  585148:	e1a00005 	mov	r0, r5
  58514c:	ee173a90 	fmrs	r3, s15
  585150:	e5a23140 	str	r3, [r2, #320]!
  585154:	ebf819a8 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  585158:	e51f2394 	ldr	r2, [pc, #-916]	; 584dcc <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x614>
  58515c:	e1a01006 	mov	r1, r6
  585160:	e1a00005 	mov	r0, r5
  585164:	e08f2002 	add	r2, pc, r2
  585168:	e1a03008 	mov	r3, r8
  58516c:	ebf81a6e 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  585170:	e5950064 	ldr	r0, [r5, #100]
  585174:	ebff96e2 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  585178:	e3500000 	cmp	r0, #0	; 0x0
  58517c:	1a000dfb 	bne	588970 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x41b8>
  585180:	e51fc3b8 	ldr	ip, [pc, #-952]	; 584dd0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x618>
  585184:	e58dc048 	str	ip, [sp, #72]
  585188:	e51f13bc 	ldr	r1, [pc, #-956]	; 584dd4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x61c>
  58518c:	e1a00005 	mov	r0, r5
  585190:	e08f1001 	add	r1, pc, r1
  585194:	ebff6c1a 	bl	560204 <_ZN3glf8debugger9Tweakable9PushGroupEPKc>
  585198:	e51f13c8 	ldr	r1, [pc, #-968]	; 584dd8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x620>
  58519c:	e1a00005 	mov	r0, r5
  5851a0:	e59d202c 	ldr	r2, [sp, #44]
  5851a4:	e08f1001 	add	r1, pc, r1
  5851a8:	ebf819c6 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  5851ac:	e51f13d8 	ldr	r1, [pc, #-984]	; 584ddc <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x624>
  5851b0:	e1a00005 	mov	r0, r5
  5851b4:	e59d202c 	ldr	r2, [sp, #44]
  5851b8:	e08f1001 	add	r1, pc, r1
  5851bc:	ebf819c1 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  5851c0:	e51f13e8 	ldr	r1, [pc, #-1000]	; 584de0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x628>
  5851c4:	e59d202c 	ldr	r2, [sp, #44]
  5851c8:	e1a00005 	mov	r0, r5
  5851cc:	e08f1001 	add	r1, pc, r1
  5851d0:	ebf819bc 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  5851d4:	e595303c 	ldr	r3, [r5, #60]
  5851d8:	e51f13fc 	ldr	r1, [pc, #-1020]	; 584de4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x62c>
  5851dc:	e1a00005 	mov	r0, r5
  5851e0:	e593301c 	ldr	r3, [r3, #28]
  5851e4:	e08f1001 	add	r1, pc, r1
  5851e8:	e585303c 	str	r3, [r5, #60]
  5851ec:	e593301c 	ldr	r3, [r3, #28]
  5851f0:	e585303c 	str	r3, [r5, #60]
  5851f4:	ebff6c02 	bl	560204 <_ZN3glf8debugger9Tweakable9PushGroupEPKc>
  5851f8:	e59de028 	ldr	lr, [sp, #40]
  5851fc:	e51f141c 	ldr	r1, [pc, #-1052]	; 584de8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x630>
  585200:	e1a00005 	mov	r0, r5
  585204:	e28e200a 	add	r2, lr, #10	; 0xa
  585208:	e08f1001 	add	r1, pc, r1
  58520c:	ebf819e0 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  585210:	e5950064 	ldr	r0, [r5, #100]
  585214:	ebff96ba 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  585218:	e3500000 	cmp	r0, #0	; 0x0
  58521c:	0a000dcc 	beq	588954 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x419c>
  585220:	e5953064 	ldr	r3, [r5, #100]
  585224:	e5933700 	ldr	r3, [r3, #1792]
  585228:	e3530000 	cmp	r3, #0	; 0x0
  58522c:	0a000004 	beq	585244 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0xa8c>
  585230:	ebf82efb 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  585234:	e5953064 	ldr	r3, [r5, #100]
  585238:	e5931700 	ldr	r1, [r3, #1792]
  58523c:	ebfb195e 	bl	44b7bc <_ZNK13WeaponManager16areAmmoUnlimitedER11WeaponInfos>
  585240:	e5c50117 	strb	r0, [r5, #279]
  585244:	e59d3044 	ldr	r3, [sp, #68]
  585248:	e1a00005 	mov	r0, r5
  58524c:	e51f6468 	ldr	r6, [pc, #-1128]	; 584dec <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x634>
  585250:	e51f1468 	ldr	r1, [pc, #-1128]	; 584df0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x638>
  585254:	e2832003 	add	r2, r3, #3	; 0x3
  585258:	e08f6006 	add	r6, pc, r6
  58525c:	e51f8470 	ldr	r8, [pc, #-1136]	; 584df4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x63c>
  585260:	e08f1001 	add	r1, pc, r1
  585264:	e51fa474 	ldr	sl, [pc, #-1140]	; 584df8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x640>
  585268:	ebf819c9 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58526c:	e1a01006 	mov	r1, r6
  585270:	e1a00005 	mov	r0, r5
  585274:	e2852f63 	add	r2, r5, #396	; 0x18c
  585278:	ebff6b92 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  58527c:	e51f2488 	ldr	r2, [pc, #-1160]	; 584dfc <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x644>
  585280:	e08f8008 	add	r8, pc, r8
  585284:	e1a01006 	mov	r1, r6
  585288:	e1a03008 	mov	r3, r8
  58528c:	e08f2002 	add	r2, pc, r2
  585290:	e1a00005 	mov	r0, r5
  585294:	e51f649c 	ldr	r6, [pc, #-1180]	; 584e00 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x648>
  585298:	ebf81a23 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  58529c:	e5952064 	ldr	r2, [r5, #100]
  5852a0:	e08f6006 	add	r6, pc, r6
  5852a4:	e1a00005 	mov	r0, r5
  5852a8:	e2822ea2 	add	r2, r2, #2592	; 0xa20
  5852ac:	e1a01006 	mov	r1, r6
  5852b0:	e2822008 	add	r2, r2, #8	; 0x8
  5852b4:	e08fa00a 	add	sl, pc, sl
  5852b8:	ebf8194f 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  5852bc:	e1a01006 	mov	r1, r6
  5852c0:	e1a00005 	mov	r0, r5
  5852c4:	e1a0200a 	mov	r2, sl
  5852c8:	e1a03008 	mov	r3, r8
  5852cc:	ebf81a16 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  5852d0:	e5950064 	ldr	r0, [r5, #100]
  5852d4:	ebff968a 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  5852d8:	e3500000 	cmp	r0, #0	; 0x0
  5852dc:	0a000d82 	beq	5888ec <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x4134>
  5852e0:	e5950064 	ldr	r0, [r5, #100]
  5852e4:	ebff9686 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  5852e8:	e3500000 	cmp	r0, #0	; 0x0
  5852ec:	1a000d55 	bne	588848 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x4090>
  5852f0:	e51f14f4 	ldr	r1, [pc, #-1268]	; 584e04 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x64c>
  5852f4:	e1a00005 	mov	r0, r5
  5852f8:	e51f94f8 	ldr	r9, [pc, #-1272]	; 584e08 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x650>
  5852fc:	e3a06000 	mov	r6, #0	; 0x0
  585300:	e08f1001 	add	r1, pc, r1
  585304:	e51f8500 	ldr	r8, [pc, #-1280]	; 584e0c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x654>
  585308:	ebff6bbd 	bl	560204 <_ZN3glf8debugger9Tweakable9PushGroupEPKc>
  58530c:	e59d1028 	ldr	r1, [sp, #40]
  585310:	e1a00005 	mov	r0, r5
  585314:	e51fa50c 	ldr	sl, [pc, #-1292]	; 584e10 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x658>
  585318:	e281200b 	add	r2, r1, #11	; 0xb
  58531c:	e51f1510 	ldr	r1, [pc, #-1296]	; 584e14 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x65c>
  585320:	e08f9009 	add	r9, pc, r9
  585324:	e08fa00a 	add	sl, pc, sl
  585328:	e08f1001 	add	r1, pc, r1
  58532c:	e08f8008 	add	r8, pc, r8
  585330:	ebf81997 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  585334:	e5952064 	ldr	r2, [r5, #100]
  585338:	e1a01009 	mov	r1, r9
  58533c:	e1a00005 	mov	r0, r5
  585340:	e2822ea1 	add	r2, r2, #2576	; 0xa10
  585344:	e51fb534 	ldr	fp, [pc, #-1332]	; 584e18 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x660>
  585348:	ebff6b5e 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  58534c:	e1a01009 	mov	r1, r9
  585350:	e1a0300a 	mov	r3, sl
  585354:	e1a00005 	mov	r0, r5
  585358:	e1a02008 	mov	r2, r8
  58535c:	e51f9548 	ldr	r9, [pc, #-1352]	; 584e1c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x664>
  585360:	ebf819f1 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  585364:	e5952064 	ldr	r2, [r5, #100]
  585368:	e51f3550 	ldr	r3, [pc, #-1360]	; 584e20 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x668>
  58536c:	e08f9009 	add	r9, pc, r9
  585370:	e2822ea1 	add	r2, r2, #2576	; 0xa10
  585374:	e1a01009 	mov	r1, r9
  585378:	e1a00005 	mov	r0, r5
  58537c:	e2822004 	add	r2, r2, #4	; 0x4
  585380:	e58d3014 	str	r3, [sp, #20]
  585384:	ebff6b4f 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  585388:	e59dc014 	ldr	ip, [sp, #20]
  58538c:	e1a0300a 	mov	r3, sl
  585390:	e1a01009 	mov	r1, r9
  585394:	e1a00005 	mov	r0, r5
  585398:	e1a02008 	mov	r2, r8
  58539c:	e08fc00c 	add	ip, pc, ip
  5853a0:	e58dc014 	str	ip, [sp, #20]
  5853a4:	ebf819e0 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  5853a8:	e5952064 	ldr	r2, [r5, #100]
  5853ac:	e1a00005 	mov	r0, r5
  5853b0:	e59d1014 	ldr	r1, [sp, #20]
  5853b4:	e2822ea1 	add	r2, r2, #2576	; 0xa10
  5853b8:	e51f959c 	ldr	r9, [pc, #-1436]	; 584e24 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x66c>
  5853bc:	e2822008 	add	r2, r2, #8	; 0x8
  5853c0:	ebff6b40 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  5853c4:	e1a0300a 	mov	r3, sl
  5853c8:	e1a00005 	mov	r0, r5
  5853cc:	e59d1014 	ldr	r1, [sp, #20]
  5853d0:	e1a02008 	mov	r2, r8
  5853d4:	e08f9009 	add	r9, pc, r9
  5853d8:	ebf819d3 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  5853dc:	e5952064 	ldr	r2, [r5, #100]
  5853e0:	e51fe5c0 	ldr	lr, [pc, #-1472]	; 584e28 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x670>
  5853e4:	e1a01009 	mov	r1, r9
  5853e8:	e51f35c4 	ldr	r3, [pc, #-1476]	; 584e2c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x674>
  5853ec:	e2822ea1 	add	r2, r2, #2576	; 0xa10
  5853f0:	e1a00005 	mov	r0, r5
  5853f4:	e282200c 	add	r2, r2, #12	; 0xc
  5853f8:	e58de030 	str	lr, [sp, #48]
  5853fc:	e58d3034 	str	r3, [sp, #52]
  585400:	ebff6b30 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  585404:	e51fc5dc 	ldr	ip, [pc, #-1500]	; 584e30 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x678>
  585408:	e1a01009 	mov	r1, r9
  58540c:	e1a02008 	mov	r2, r8
  585410:	e1a0300a 	mov	r3, sl
  585414:	e1a00005 	mov	r0, r5
  585418:	e58dc020 	str	ip, [sp, #32]
  58541c:	ebf819c2 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  585420:	e595303c 	ldr	r3, [r5, #60]
  585424:	e1a00005 	mov	r0, r5
  585428:	e59de01c 	ldr	lr, [sp, #28]
  58542c:	e51f1600 	ldr	r1, [pc, #-1536]	; 584e34 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x67c>
  585430:	e28ee008 	add	lr, lr, #8	; 0x8
  585434:	e58de014 	str	lr, [sp, #20]
  585438:	e593301c 	ldr	r3, [r3, #28]
  58543c:	e08f1001 	add	r1, pc, r1
  585440:	e585303c 	str	r3, [r5, #60]
  585444:	ebff6b6e 	bl	560204 <_ZN3glf8debugger9Tweakable9PushGroupEPKc>
  585448:	e1a02005 	mov	r2, r5
  58544c:	e51f161c 	ldr	r1, [pc, #-1564]	; 584e38 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x680>
  585450:	e3e03000 	mvn	r3, #0	; 0x0
  585454:	e1a00005 	mov	r0, r5
  585458:	e5a23180 	str	r3, [r2, #384]!
  58545c:	e08f1001 	add	r1, pc, r1
  585460:	ebff6b18 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  585464:	e59d001c 	ldr	r0, [sp, #28]
  585468:	eb004ed4 	bl	598fc0 <_ZSt22__uninitialized_move_aIPN12CharacterTab10ModuleInfoES2_13GameAllocatorIS1_EET0_T_S6_S5_RT1_+0xd4c>
  58546c:	e51f3638 	ldr	r3, [pc, #-1592]	; 584e3c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x684>
  585470:	e59d103c 	ldr	r1, [sp, #60]
  585474:	e58d4050 	str	r4, [sp, #80]
  585478:	e58d704c 	str	r7, [sp, #76]
  58547c:	e1a04001 	mov	r4, r1
  585480:	e791a003 	ldr	sl, [r1, r3]
  585484:	e51f364c 	ldr	r3, [pc, #-1612]	; 584e40 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x688>
  585488:	e59d9048 	ldr	r9, [sp, #72]
  58548c:	e08f3003 	add	r3, pc, r3
  585490:	e58d3018 	str	r3, [sp, #24]
  585494:	e51f3658 	ldr	r3, [pc, #-1624]	; 584e44 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x68c>
  585498:	e08f3003 	add	r3, pc, r3
  58549c:	e58d3024 	str	r3, [sp, #36]
  5854a0:	ea000028 	b	585548 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0xd90>
  5854a4:	e7943009 	ldr	r3, [r4, r9]
  5854a8:	e1a01006 	mov	r1, r6
  5854ac:	e794000b 	ldr	r0, [r4, fp]
  5854b0:	e5933000 	ldr	r3, [r3]
  5854b4:	e5932700 	ldr	r2, [r3, #1792]
  5854b8:	ebfb1aea 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  5854bc:	e2508000 	subs	r8, r0, #0	; 0x0
  5854c0:	0a00001d 	beq	58553c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0xd84>
  5854c4:	ebfb1214 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  5854c8:	e1a01000 	mov	r1, r0
  5854cc:	e59d0014 	ldr	r0, [sp, #20]
  5854d0:	eb1b8183 	bl	c65ae4 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2d9a8>
  5854d4:	e59d1018 	ldr	r1, [sp, #24]
  5854d8:	e3a02001 	mov	r2, #1	; 0x1
  5854dc:	e1a07000 	mov	r7, r0
  5854e0:	eb1b843c 	bl	c665d8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e49c>
  5854e4:	e59dc020 	ldr	ip, [sp, #32]
  5854e8:	e5983050 	ldr	r3, [r8, #80]
  5854ec:	e794200c 	ldr	r2, [r4, ip]
  5854f0:	e1a01303 	lsl	r1, r3, #6
  5854f4:	e5922010 	ldr	r2, [r2, #16]
  5854f8:	e0413183 	sub	r3, r1, r3, lsl #3
  5854fc:	e7928003 	ldr	r8, [r2, r3]
  585500:	e3580000 	cmp	r8, #0	; 0x0
  585504:	0a000022 	beq	585594 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0xddc>
  585508:	e1a00008 	mov	r0, r8
  58550c:	ebf7ac14 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  585510:	e1a01008 	mov	r1, r8
  585514:	e1a02000 	mov	r2, r0
  585518:	e1a00007 	mov	r0, r7
  58551c:	eb1b842d 	bl	c665d8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e49c>
  585520:	e1a00007 	mov	r0, r7
  585524:	e59d1024 	ldr	r1, [sp, #36]
  585528:	e3a02001 	mov	r2, #1	; 0x1
  58552c:	eb1b8429 	bl	c665d8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e49c>
  585530:	e5953180 	ldr	r3, [r5, #384]
  585534:	e3730001 	cmn	r3, #1	; 0x1
  585538:	05856180 	streq	r6, [r5, #384]
  58553c:	e2866001 	add	r6, r6, #1	; 0x1
  585540:	e356002c 	cmp	r6, #44	; 0x2c
  585544:	0a00001a 	beq	5855b4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0xdfc>
  585548:	e59a3000 	ldr	r3, [sl]
  58554c:	e3130001 	tst	r3, #1	; 0x1
  585550:	1affffd3 	bne	5854a4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0xcec>
  585554:	e1a0000a 	mov	r0, sl
  585558:	ebf7ae56 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  58555c:	e3500000 	cmp	r0, #0	; 0x0
  585560:	0affffcf 	beq	5854a4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0xcec>
  585564:	e794700b 	ldr	r7, [r4, fp]
  585568:	e1a00007 	mov	r0, r7
  58556c:	ebfb16a4 	bl	44b004 <_ZN13WeaponManagerC1Ev>
  585570:	e1a0000a 	mov	r0, sl
  585574:	ebf7aefd 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  585578:	e59d2030 	ldr	r2, [sp, #48]
  58557c:	e59d3034 	ldr	r3, [sp, #52]
  585580:	e1a00007 	mov	r0, r7
  585584:	e7941002 	ldr	r1, [r4, r2]
  585588:	e7942003 	ldr	r2, [r4, r3]
  58558c:	ebf7ad23 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  585590:	eaffffc3 	b	5854a4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0xcec>
  585594:	e5973000 	ldr	r3, [r7]
  585598:	e513300c 	ldr	r3, [r3, #-12]
  58559c:	e0873003 	add	r3, r7, r3
  5855a0:	e1a00003 	mov	r0, r3
  5855a4:	e5931014 	ldr	r1, [r3, #20]
  5855a8:	e3811001 	orr	r1, r1, #1	; 0x1
  5855ac:	eb1b0c78 	bl	c48794 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x10658>
  5855b0:	eaffffda 	b	585520 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0xd68>
  5855b4:	e59de01c 	ldr	lr, [sp, #28]
  5855b8:	e28d0f49 	add	r0, sp, #292	; 0x124
  5855bc:	e59d704c 	ldr	r7, [sp, #76]
  5855c0:	e28e100c 	add	r1, lr, #12	; 0xc
  5855c4:	e59d4050 	ldr	r4, [sp, #80]
  5855c8:	eb1b96d2 	bl	c6b118 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fdc>
  5855cc:	e51f178c 	ldr	r1, [pc, #-1932]	; 584e48 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x690>
  5855d0:	e51f378c 	ldr	r3, [pc, #-1932]	; 584e4c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x694>
  5855d4:	e1a00005 	mov	r0, r5
  5855d8:	e59d2124 	ldr	r2, [sp, #292]
  5855dc:	e08f1001 	add	r1, pc, r1
  5855e0:	e08f3003 	add	r3, pc, r3
  5855e4:	ebf81950 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  5855e8:	e59d0124 	ldr	r0, [sp, #292]
  5855ec:	e28d1f4e 	add	r1, sp, #312	; 0x138
  5855f0:	e240000c 	sub	r0, r0, #12	; 0xc
  5855f4:	eb1ba25f 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  5855f8:	e5950064 	ldr	r0, [r5, #100]
  5855fc:	ebff95c0 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  585600:	e3500000 	cmp	r0, #0	; 0x0
  585604:	1a000c89 	bne	588830 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x4078>
  585608:	e5950064 	ldr	r0, [r5, #100]
  58560c:	ebff95bc 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  585610:	e3500000 	cmp	r0, #0	; 0x0
  585614:	0a000ba3 	beq	5884a8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3cf0>
  585618:	e51f17d0 	ldr	r1, [pc, #-2000]	; 584e50 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x698>
  58561c:	e1a00005 	mov	r0, r5
  585620:	e59d202c 	ldr	r2, [sp, #44]
  585624:	e08f1001 	add	r1, pc, r1
  585628:	ebf818a6 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  58562c:	e5950064 	ldr	r0, [r5, #100]
  585630:	ebff95b3 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  585634:	e3500000 	cmp	r0, #0	; 0x0
  585638:	1a000ba3 	bne	5884cc <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3d14>
  58563c:	e51f87f0 	ldr	r8, [pc, #-2032]	; 584e54 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x69c>
  585640:	e1a02005 	mov	r2, r5
  585644:	e1a00005 	mov	r0, r5
  585648:	e3a01000 	mov	r1, #0	; 0x0
  58564c:	e08f8008 	add	r8, pc, r8
  585650:	e5a211d4 	str	r1, [r2, #468]!
  585654:	e51f6804 	ldr	r6, [pc, #-2052]	; 584e58 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x6a0>
  585658:	e1a01008 	mov	r1, r8
  58565c:	ebff6a99 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  585660:	e51f280c 	ldr	r2, [pc, #-2060]	; 584e5c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x6a4>
  585664:	e08f6006 	add	r6, pc, r6
  585668:	e1a01008 	mov	r1, r8
  58566c:	e08f2002 	add	r2, pc, r2
  585670:	e1a03006 	mov	r3, r6
  585674:	e1a00005 	mov	r0, r5
  585678:	e51fa820 	ldr	sl, [pc, #-2080]	; 584e60 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x6a8>
  58567c:	ebf8192a 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  585680:	e59d001c 	ldr	r0, [sp, #28]
  585684:	eb1b9075 	bl	c69860 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31724>
  585688:	e595303c 	ldr	r3, [r5, #60]
  58568c:	e51f2830 	ldr	r2, [pc, #-2096]	; 584e64 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x6ac>
  585690:	e1a00005 	mov	r0, r5
  585694:	e51f1834 	ldr	r1, [pc, #-2100]	; 584e68 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x6b0>
  585698:	e08fa00a 	add	sl, pc, sl
  58569c:	e593301c 	ldr	r3, [r3, #28]
  5856a0:	e08f1001 	add	r1, pc, r1
  5856a4:	e51f8840 	ldr	r8, [pc, #-2112]	; 584e6c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x6b4>
  5856a8:	e51f9840 	ldr	r9, [pc, #-2112]	; 584e70 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x6b8>
  5856ac:	e585303c 	str	r3, [r5, #60]
  5856b0:	e08f8008 	add	r8, pc, r8
  5856b4:	e593301c 	ldr	r3, [r3, #28]
  5856b8:	e08f9009 	add	r9, pc, r9
  5856bc:	e58d2014 	str	r2, [sp, #20]
  5856c0:	e51fb854 	ldr	fp, [pc, #-2132]	; 584e74 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x6bc>
  5856c4:	e585303c 	str	r3, [r5, #60]
  5856c8:	ebff6acd 	bl	560204 <_ZN3glf8debugger9Tweakable9PushGroupEPKc>
  5856cc:	e59d3028 	ldr	r3, [sp, #40]
  5856d0:	e51f1860 	ldr	r1, [pc, #-2144]	; 584e78 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x6c0>
  5856d4:	e1a00005 	mov	r0, r5
  5856d8:	e59dc014 	ldr	ip, [sp, #20]
  5856dc:	e2832004 	add	r2, r3, #4	; 0x4
  5856e0:	e08f1001 	add	r1, pc, r1
  5856e4:	e08fb00b 	add	fp, pc, fp
  5856e8:	e08fc00c 	add	ip, pc, ip
  5856ec:	e58dc014 	str	ip, [sp, #20]
  5856f0:	ebf818a7 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  5856f4:	e59de028 	ldr	lr, [sp, #40]
  5856f8:	e51f3884 	ldr	r3, [pc, #-2180]	; 584e7c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x6c4>
  5856fc:	e1a00005 	mov	r0, r5
  585700:	e51f1888 	ldr	r1, [pc, #-2184]	; 584e80 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x6c8>
  585704:	e28e2006 	add	r2, lr, #6	; 0x6
  585708:	e08f1001 	add	r1, pc, r1
  58570c:	e58d3018 	str	r3, [sp, #24]
  585710:	ebf8189f 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  585714:	e59dc038 	ldr	ip, [sp, #56]
  585718:	e1a0100a 	mov	r1, sl
  58571c:	e1a00005 	mov	r0, r5
  585720:	e28c2004 	add	r2, ip, #4	; 0x4
  585724:	ebf81834 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  585728:	e1a0100a 	mov	r1, sl
  58572c:	e1a02008 	mov	r2, r8
  585730:	e1a03006 	mov	r3, r6
  585734:	e1a00005 	mov	r0, r5
  585738:	e51fa8bc 	ldr	sl, [pc, #-2236]	; 584e84 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x6cc>
  58573c:	ebf818fa 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  585740:	e59de038 	ldr	lr, [sp, #56]
  585744:	e1a01009 	mov	r1, r9
  585748:	e1a00005 	mov	r0, r5
  58574c:	e28e2008 	add	r2, lr, #8	; 0x8
  585750:	e08fa00a 	add	sl, pc, sl
  585754:	ebf81828 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  585758:	e59dc018 	ldr	ip, [sp, #24]
  58575c:	e1a01009 	mov	r1, r9
  585760:	e1a02008 	mov	r2, r8
  585764:	e1a03006 	mov	r3, r6
  585768:	e1a00005 	mov	r0, r5
  58576c:	e08fc00c 	add	ip, pc, ip
  585770:	e58dc018 	str	ip, [sp, #24]
  585774:	ebf818ec 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  585778:	e59de038 	ldr	lr, [sp, #56]
  58577c:	e1a0100b 	mov	r1, fp
  585780:	e1a00005 	mov	r0, r5
  585784:	e28e200c 	add	r2, lr, #12	; 0xc
  585788:	e51f9908 	ldr	r9, [pc, #-2312]	; 584e88 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x6d0>
  58578c:	ebf8181a 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  585790:	e1a0100b 	mov	r1, fp
  585794:	e1a02008 	mov	r2, r8
  585798:	e1a00005 	mov	r0, r5
  58579c:	e1a03006 	mov	r3, r6
  5857a0:	e08f9009 	add	r9, pc, r9
  5857a4:	ebf818e0 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  5857a8:	e59d3040 	ldr	r3, [sp, #64]
  5857ac:	e1a00005 	mov	r0, r5
  5857b0:	e59d1014 	ldr	r1, [sp, #20]
  5857b4:	e2832e75 	add	r2, r3, #1872	; 0x750
  5857b8:	e51fb934 	ldr	fp, [pc, #-2356]	; 584e8c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x6d4>
  5857bc:	ebf8180e 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  5857c0:	e1a02008 	mov	r2, r8
  5857c4:	e1a03006 	mov	r3, r6
  5857c8:	e1a00005 	mov	r0, r5
  5857cc:	e59d1014 	ldr	r1, [sp, #20]
  5857d0:	e08fb00b 	add	fp, pc, fp
  5857d4:	ebf818d4 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  5857d8:	e51f1950 	ldr	r1, [pc, #-2384]	; 584e90 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x6d8>
  5857dc:	e59d202c 	ldr	r2, [sp, #44]
  5857e0:	e1a00005 	mov	r0, r5
  5857e4:	e08f1001 	add	r1, pc, r1
  5857e8:	e51f895c 	ldr	r8, [pc, #-2396]	; 584e94 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x6dc>
  5857ec:	ebf81835 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  5857f0:	e595303c 	ldr	r3, [r5, #60]
  5857f4:	e51fc964 	ldr	ip, [pc, #-2404]	; 584e98 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x6e0>
  5857f8:	e1a00005 	mov	r0, r5
  5857fc:	e51f1968 	ldr	r1, [pc, #-2408]	; 584e9c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x6e4>
  585800:	e08f8008 	add	r8, pc, r8
  585804:	e593301c 	ldr	r3, [r3, #28]
  585808:	e08f1001 	add	r1, pc, r1
  58580c:	e58dc014 	str	ip, [sp, #20]
  585810:	e585303c 	str	r3, [r5, #60]
  585814:	ebff6a7a 	bl	560204 <_ZN3glf8debugger9Tweakable9PushGroupEPKc>
  585818:	e5952064 	ldr	r2, [r5, #100]
  58581c:	e51f1984 	ldr	r1, [pc, #-2436]	; 584ea0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x6e8>
  585820:	e1a00005 	mov	r0, r5
  585824:	e59de014 	ldr	lr, [sp, #20]
  585828:	e2822e73 	add	r2, r2, #1840	; 0x730
  58582c:	e08f1001 	add	r1, pc, r1
  585830:	e282200f 	add	r2, r2, #15	; 0xf
  585834:	e08fe00e 	add	lr, pc, lr
  585838:	e58de014 	str	lr, [sp, #20]
  58583c:	ebf81854 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  585840:	e5952064 	ldr	r2, [r5, #100]
  585844:	e51f19a8 	ldr	r1, [pc, #-2472]	; 584ea4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x6ec>
  585848:	e1a00005 	mov	r0, r5
  58584c:	e2822d25 	add	r2, r2, #2368	; 0x940
  585850:	e08f1001 	add	r1, pc, r1
  585854:	e2822008 	add	r2, r2, #8	; 0x8
  585858:	ebf8184d 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58585c:	e5953064 	ldr	r3, [r5, #100]
  585860:	e1a02005 	mov	r2, r5
  585864:	e59d1018 	ldr	r1, [sp, #24]
  585868:	e2833e93 	add	r3, r3, #2352	; 0x930
  58586c:	e1a00005 	mov	r0, r5
  585870:	e2833004 	add	r3, r3, #4	; 0x4
  585874:	edd37a00 	flds	s15, [r3]
  585878:	ee173a90 	fmrs	r3, s15
  58587c:	e5a2312c 	str	r3, [r2, #300]!
  585880:	ebf817dd 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  585884:	e59d1018 	ldr	r1, [sp, #24]
  585888:	e1a00005 	mov	r0, r5
  58588c:	e1a0200a 	mov	r2, sl
  585890:	e1a03006 	mov	r3, r6
  585894:	ebf818a4 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  585898:	e5953064 	ldr	r3, [r5, #100]
  58589c:	e1a02005 	mov	r2, r5
  5858a0:	e1a00005 	mov	r0, r5
  5858a4:	e2833e93 	add	r3, r3, #2352	; 0x930
  5858a8:	e1a01008 	mov	r1, r8
  5858ac:	e2833008 	add	r3, r3, #8	; 0x8
  5858b0:	edd37a00 	flds	s15, [r3]
  5858b4:	ee17ca90 	fmrs	ip, s15
  5858b8:	e5a2c134 	str	ip, [r2, #308]!
  5858bc:	ebf817ce 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  5858c0:	e1a00005 	mov	r0, r5
  5858c4:	e1a01008 	mov	r1, r8
  5858c8:	e1a0200a 	mov	r2, sl
  5858cc:	e1a03006 	mov	r3, r6
  5858d0:	ebf81895 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  5858d4:	e5953064 	ldr	r3, [r5, #100]
  5858d8:	e1a02005 	mov	r2, r5
  5858dc:	e1a00005 	mov	r0, r5
  5858e0:	e2833e93 	add	r3, r3, #2352	; 0x930
  5858e4:	e1a01009 	mov	r1, r9
  5858e8:	e283300c 	add	r3, r3, #12	; 0xc
  5858ec:	edd37a00 	flds	s15, [r3]
  5858f0:	ee17ea90 	fmrs	lr, s15
  5858f4:	e5a2e130 	str	lr, [r2, #304]!
  5858f8:	ebf817bf 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  5858fc:	e1a00005 	mov	r0, r5
  585900:	e1a01009 	mov	r1, r9
  585904:	e1a0200a 	mov	r2, sl
  585908:	e1a03006 	mov	r3, r6
  58590c:	ebf81886 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  585910:	e5953064 	ldr	r3, [r5, #100]
  585914:	e1a02005 	mov	r2, r5
  585918:	e1a00005 	mov	r0, r5
  58591c:	e1a0100b 	mov	r1, fp
  585920:	e2833d25 	add	r3, r3, #2368	; 0x940
  585924:	edd37a00 	flds	s15, [r3]
  585928:	ee173a90 	fmrs	r3, s15
  58592c:	e5a23138 	str	r3, [r2, #312]!
  585930:	ebf817b1 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  585934:	e51f2a94 	ldr	r2, [pc, #-2708]	; 584ea8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x6f0>
  585938:	e1a03006 	mov	r3, r6
  58593c:	e1a0100b 	mov	r1, fp
  585940:	e08f2002 	add	r2, pc, r2
  585944:	e1a00005 	mov	r0, r5
  585948:	ebf81877 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  58594c:	e51f1aa8 	ldr	r1, [pc, #-2728]	; 584eac <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x6f4>
  585950:	e59d202c 	ldr	r2, [sp, #44]
  585954:	e1a00005 	mov	r0, r5
  585958:	e08f1001 	add	r1, pc, r1
  58595c:	ebf817d9 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  585960:	e595303c 	ldr	r3, [r5, #60]
  585964:	e51f1abc 	ldr	r1, [pc, #-2748]	; 584eb0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x6f8>
  585968:	e1a00005 	mov	r0, r5
  58596c:	e593301c 	ldr	r3, [r3, #28]
  585970:	e08f1001 	add	r1, pc, r1
  585974:	e585303c 	str	r3, [r5, #60]
  585978:	ebff6a21 	bl	560204 <_ZN3glf8debugger9Tweakable9PushGroupEPKc>
  58597c:	e5952064 	ldr	r2, [r5, #100]
  585980:	e51f1ad4 	ldr	r1, [pc, #-2772]	; 584eb4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x6fc>
  585984:	e1a00005 	mov	r0, r5
  585988:	e2822e73 	add	r2, r2, #1840	; 0x730
  58598c:	e08f1001 	add	r1, pc, r1
  585990:	e282200d 	add	r2, r2, #13	; 0xd
  585994:	ebf817fe 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  585998:	e51f1ae8 	ldr	r1, [pc, #-2792]	; 584eb8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x700>
  58599c:	e3a0c000 	mov	ip, #0	; 0x0
  5859a0:	e2872003 	add	r2, r7, #3	; 0x3
  5859a4:	e5c5c113 	strb	ip, [r5, #275]
  5859a8:	e08f1001 	add	r1, pc, r1
  5859ac:	e1a00005 	mov	r0, r5
  5859b0:	ebf817f7 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  5859b4:	e51f1b00 	ldr	r1, [pc, #-2816]	; 584ebc <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x704>
  5859b8:	e3a0e000 	mov	lr, #0	; 0x0
  5859bc:	e5c5e114 	strb	lr, [r5, #276]
  5859c0:	e1a00005 	mov	r0, r5
  5859c4:	e08f1001 	add	r1, pc, r1
  5859c8:	e59d2044 	ldr	r2, [sp, #68]
  5859cc:	ebf817f0 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  5859d0:	e59d1044 	ldr	r1, [sp, #68]
  5859d4:	e3a03000 	mov	r3, #0	; 0x0
  5859d8:	e1a00005 	mov	r0, r5
  5859dc:	e2812001 	add	r2, r1, #1	; 0x1
  5859e0:	e51f1b28 	ldr	r1, [pc, #-2856]	; 584ec0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x708>
  5859e4:	e5c53115 	strb	r3, [r5, #277]
  5859e8:	e08f1001 	add	r1, pc, r1
  5859ec:	ebf817e8 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  5859f0:	e1a02005 	mov	r2, r5
  5859f4:	e3a0c000 	mov	ip, #0	; 0x0
  5859f8:	e59d1014 	ldr	r1, [sp, #20]
  5859fc:	e1a00005 	mov	r0, r5
  585a00:	e5a2c1d0 	str	ip, [r2, #464]!
  585a04:	ebff69af 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  585a08:	e51f3b4c 	ldr	r3, [pc, #-2892]	; 584ec4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x70c>
  585a0c:	e59d1014 	ldr	r1, [sp, #20]
  585a10:	e1a0200a 	mov	r2, sl
  585a14:	e08f3003 	add	r3, pc, r3
  585a18:	e1a00005 	mov	r0, r5
  585a1c:	ebf81842 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  585a20:	e5950064 	ldr	r0, [r5, #100]
  585a24:	ebff94b6 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  585a28:	e3500000 	cmp	r0, #0	; 0x0
  585a2c:	1a000b74 	bne	588804 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x404c>
  585a30:	e51f1b70 	ldr	r1, [pc, #-2928]	; 584ec8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x710>
  585a34:	e1a00005 	mov	r0, r5
  585a38:	e59d202c 	ldr	r2, [sp, #44]
  585a3c:	e3a06001 	mov	r6, #1	; 0x1
  585a40:	e08f1001 	add	r1, pc, r1
  585a44:	e51f7b80 	ldr	r7, [pc, #-2944]	; 584ecc <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x714>
  585a48:	ebf8179e 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  585a4c:	e51f1b84 	ldr	r1, [pc, #-2948]	; 584ed0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x718>
  585a50:	e1a00005 	mov	r0, r5
  585a54:	e59d202c 	ldr	r2, [sp, #44]
  585a58:	e08f1001 	add	r1, pc, r1
  585a5c:	e08f7007 	add	r7, pc, r7
  585a60:	ebf81798 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  585a64:	e51f1b98 	ldr	r1, [pc, #-2968]	; 584ed4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x71c>
  585a68:	e59d202c 	ldr	r2, [sp, #44]
  585a6c:	e1a00005 	mov	r0, r5
  585a70:	e08f1001 	add	r1, pc, r1
  585a74:	e51faba4 	ldr	sl, [pc, #-2980]	; 584ed8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x720>
  585a78:	ebf81792 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  585a7c:	e51feba8 	ldr	lr, [pc, #-2984]	; 584edc <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x724>
  585a80:	e51f1ba8 	ldr	r1, [pc, #-2984]	; 584ee0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x728>
  585a84:	e1a00005 	mov	r0, r5
  585a88:	e08fa00a 	add	sl, pc, sl
  585a8c:	e51f8bb0 	ldr	r8, [pc, #-2992]	; 584ee4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x72c>
  585a90:	e08f1001 	add	r1, pc, r1
  585a94:	e58de014 	str	lr, [sp, #20]
  585a98:	ebff69d9 	bl	560204 <_ZN3glf8debugger9Tweakable9PushGroupEPKc>
  585a9c:	e5952064 	ldr	r2, [r5, #100]
  585aa0:	e51f1bc0 	ldr	r1, [pc, #-3008]	; 584ee8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x730>
  585aa4:	e1a00005 	mov	r0, r5
  585aa8:	e2822e73 	add	r2, r2, #1840	; 0x730
  585aac:	e08f8008 	add	r8, pc, r8
  585ab0:	e282200e 	add	r2, r2, #14	; 0xe
  585ab4:	e08f1001 	add	r1, pc, r1
  585ab8:	ebf817b5 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  585abc:	e595303c 	ldr	r3, [r5, #60]
  585ac0:	e51f1bdc 	ldr	r1, [pc, #-3036]	; 584eec <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x734>
  585ac4:	e1a00005 	mov	r0, r5
  585ac8:	e58d1020 	str	r1, [sp, #32]
  585acc:	e593301c 	ldr	r3, [r3, #28]
  585ad0:	e51f1be8 	ldr	r1, [pc, #-3048]	; 584ef0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x738>
  585ad4:	e585303c 	str	r3, [r5, #60]
  585ad8:	e08f1001 	add	r1, pc, r1
  585adc:	e593301c 	ldr	r3, [r3, #28]
  585ae0:	e585303c 	str	r3, [r5, #60]
  585ae4:	ebff69c6 	bl	560204 <_ZN3glf8debugger9Tweakable9PushGroupEPKc>
  585ae8:	e51f1bfc 	ldr	r1, [pc, #-3068]	; 584ef4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x73c>
  585aec:	e1a00005 	mov	r0, r5
  585af0:	e59d202c 	ldr	r2, [sp, #44]
  585af4:	e08f1001 	add	r1, pc, r1
  585af8:	ebf81772 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  585afc:	e1a00005 	mov	r0, r5
  585b00:	e1a01007 	mov	r1, r7
  585b04:	e2852f51 	add	r2, r5, #324	; 0x144
  585b08:	ebf8173b 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  585b0c:	e51f2c1c 	ldr	r2, [pc, #-3100]	; 584ef8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x740>
  585b10:	e1a0300a 	mov	r3, sl
  585b14:	e1a01007 	mov	r1, r7
  585b18:	e08f2002 	add	r2, pc, r2
  585b1c:	e1a00005 	mov	r0, r5
  585b20:	ebf81801 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  585b24:	e51f1c30 	ldr	r1, [pc, #-3120]	; 584efc <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x744>
  585b28:	e1a00005 	mov	r0, r5
  585b2c:	e59d202c 	ldr	r2, [sp, #44]
  585b30:	e08f1001 	add	r1, pc, r1
  585b34:	ebf81763 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  585b38:	e1a00005 	mov	r0, r5
  585b3c:	e1a01008 	mov	r1, r8
  585b40:	e2852f73 	add	r2, r5, #460	; 0x1cc
  585b44:	ebff695f 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  585b48:	e51f2c50 	ldr	r2, [pc, #-3152]	; 584f00 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x748>
  585b4c:	e51f3c50 	ldr	r3, [pc, #-3152]	; 584f04 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x74c>
  585b50:	e1a01008 	mov	r1, r8
  585b54:	e08f2002 	add	r2, pc, r2
  585b58:	e1a00005 	mov	r0, r5
  585b5c:	e08f3003 	add	r3, pc, r3
  585b60:	ebf817f1 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  585b64:	e51f1c64 	ldr	r1, [pc, #-3172]	; 584f08 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x750>
  585b68:	e1a00005 	mov	r0, r5
  585b6c:	e59d202c 	ldr	r2, [sp, #44]
  585b70:	e08f1001 	add	r1, pc, r1
  585b74:	ebf81753 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  585b78:	e5952064 	ldr	r2, [r5, #100]
  585b7c:	e51f1c78 	ldr	r1, [pc, #-3192]	; 584f0c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x754>
  585b80:	e1a00005 	mov	r0, r5
  585b84:	e282206c 	add	r2, r2, #108	; 0x6c
  585b88:	e08f1001 	add	r1, pc, r1
  585b8c:	ebf81780 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  585b90:	e51f1c88 	ldr	r1, [pc, #-3208]	; 584f10 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x758>
  585b94:	e2852f5b 	add	r2, r5, #364	; 0x16c
  585b98:	e1a00005 	mov	r0, r5
  585b9c:	e08f1001 	add	r1, pc, r1
  585ba0:	ebff6948 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  585ba4:	e28d2f5a 	add	r2, sp, #360	; 0x168
  585ba8:	e59d001c 	ldr	r0, [sp, #28]
  585bac:	e1a0100a 	mov	r1, sl
  585bb0:	ebf9bd24 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  585bb4:	e59d203c 	ldr	r2, [sp, #60]
  585bb8:	e51f3cac 	ldr	r3, [pc, #-3244]	; 584f14 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x75c>
  585bbc:	e58d5034 	str	r5, [sp, #52]
  585bc0:	e7923003 	ldr	r3, [r2, r3]
  585bc4:	e58d3044 	str	r3, [sp, #68]
  585bc8:	e51f3cb8 	ldr	r3, [pc, #-3256]	; 584f18 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x760>
  585bcc:	e59d2044 	ldr	r2, [sp, #68]
  585bd0:	e08f3003 	add	r3, pc, r3
  585bd4:	e58d3018 	str	r3, [sp, #24]
  585bd8:	e51f3cc4 	ldr	r3, [pc, #-3268]	; 584f1c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x764>
  585bdc:	e1a0b002 	mov	fp, r2
  585be0:	e08f3003 	add	r3, pc, r3
  585be4:	e58d3024 	str	r3, [sp, #36]
  585be8:	e51f3cd0 	ldr	r3, [pc, #-3280]	; 584f20 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x768>
  585bec:	e08f3003 	add	r3, pc, r3
  585bf0:	e58d3030 	str	r3, [sp, #48]
  585bf4:	e51f3cd8 	ldr	r3, [pc, #-3288]	; 584f24 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x76c>
  585bf8:	e08f3003 	add	r3, pc, r3
  585bfc:	e58d3028 	str	r3, [sp, #40]
  585c00:	e59d3014 	ldr	r3, [sp, #20]
  585c04:	e1a02006 	mov	r2, r6
  585c08:	e1a00004 	mov	r0, r4
  585c0c:	e08f1003 	add	r1, pc, r3
  585c10:	ebf7ad7d 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  585c14:	e1a00004 	mov	r0, r4
  585c18:	ebf7aa51 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  585c1c:	e2507000 	subs	r7, r0, #0	; 0x0
  585c20:	0a000027 	beq	585cc4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x150c>
  585c24:	e59d305c 	ldr	r3, [sp, #92]
  585c28:	e30f0ffc 	movw	r0, #65532	; 0xfffc
  585c2c:	e3430fff 	movt	r0, #16383	; 0x3fff
  585c30:	e243100c 	sub	r1, r3, #12	; 0xc
  585c34:	e513200c 	ldr	r2, [r3, #-12]
  585c38:	e0620000 	rsb	r0, r2, r0
  585c3c:	e1500007 	cmp	r0, r7
  585c40:	3a000c28 	bcc	588ce8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x4530>
  585c44:	e5910004 	ldr	r0, [r1, #4]
  585c48:	e0875002 	add	r5, r7, r2
  585c4c:	e1550000 	cmp	r5, r0
  585c50:	8a000003 	bhi	585c64 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x14ac>
  585c54:	e5911008 	ldr	r1, [r1, #8]
  585c58:	e3510000 	cmp	r1, #0	; 0x0
  585c5c:	d1a01004 	movle	r1, r4
  585c60:	da00000b 	ble	585c94 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x14dc>
  585c64:	e1530004 	cmp	r3, r4
  585c68:	8a000803 	bhi	587c7c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x34c4>
  585c6c:	e0832002 	add	r2, r3, r2
  585c70:	e1540002 	cmp	r4, r2
  585c74:	8a000800 	bhi	587c7c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x34c4>
  585c78:	e1a01005 	mov	r1, r5
  585c7c:	e59d001c 	ldr	r0, [sp, #28]
  585c80:	e0638004 	rsb	r8, r3, r4
  585c84:	ebfa28fb 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  585c88:	e59d305c 	ldr	r3, [sp, #92]
  585c8c:	e0831008 	add	r1, r3, r8
  585c90:	e513200c 	ldr	r2, [r3, #-12]
  585c94:	e3570001 	cmp	r7, #1	; 0x1
  585c98:	e0830002 	add	r0, r3, r2
  585c9c:	0a0007a4 	beq	587b34 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x337c>
  585ca0:	e1a02007 	mov	r2, r7
  585ca4:	ebf7acc2 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  585ca8:	e59d205c 	ldr	r2, [sp, #92]
  585cac:	e3a03000 	mov	r3, #0	; 0x0
  585cb0:	e242100c 	sub	r1, r2, #12	; 0xc
  585cb4:	e0810005 	add	r0, r1, r5
  585cb8:	e5813008 	str	r3, [r1, #8]
  585cbc:	e502500c 	str	r5, [r2, #-12]
  585cc0:	e5c0300c 	strb	r3, [r0, #12]
  585cc4:	e59d505c 	ldr	r5, [sp, #92]
  585cc8:	e245800c 	sub	r8, r5, #12	; 0xc
  585ccc:	e515000c 	ldr	r0, [r5, #-12]
  585cd0:	e3700113 	cmn	r0, #-1073741820	; 0xc0000004
  585cd4:	0a000c00 	beq	588cdc <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x4524>
  585cd8:	e5981004 	ldr	r1, [r8, #4]
  585cdc:	e2807001 	add	r7, r0, #1	; 0x1
  585ce0:	e1570001 	cmp	r7, r1
  585ce4:	8a000003 	bhi	585cf8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x1540>
  585ce8:	e5983008 	ldr	r3, [r8, #8]
  585cec:	e3530000 	cmp	r3, #0	; 0x0
  585cf0:	d59d3028 	ldrle	r3, [sp, #40]
  585cf4:	da00000d 	ble	585d30 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x1578>
  585cf8:	e59dc018 	ldr	ip, [sp, #24]
  585cfc:	e155000c 	cmp	r5, ip
  585d00:	8a0007a9 	bhi	587bac <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x33f4>
  585d04:	e0853000 	add	r3, r5, r0
  585d08:	e153000c 	cmp	r3, ip
  585d0c:	3a0007a6 	bcc	587bac <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x33f4>
  585d10:	e59d001c 	ldr	r0, [sp, #28]
  585d14:	e1a01007 	mov	r1, r7
  585d18:	ebfa28d6 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  585d1c:	e59dc018 	ldr	ip, [sp, #24]
  585d20:	e065300c 	rsb	r3, r5, ip
  585d24:	e59d505c 	ldr	r5, [sp, #92]
  585d28:	e0853003 	add	r3, r5, r3
  585d2c:	e515000c 	ldr	r0, [r5, #-12]
  585d30:	e5d32000 	ldrb	r2, [r3]
  585d34:	e3a03000 	mov	r3, #0	; 0x0
  585d38:	e7c52000 	strb	r2, [r5, r0]
  585d3c:	e59d205c 	ldr	r2, [sp, #92]
  585d40:	e242100c 	sub	r1, r2, #12	; 0xc
  585d44:	e0810007 	add	r0, r1, r7
  585d48:	e5813008 	str	r3, [r1, #8]
  585d4c:	e502700c 	str	r7, [r2, #-12]
  585d50:	e5c0300c 	strb	r3, [r0, #12]
  585d54:	e5bba004 	ldr	sl, [fp, #4]!
  585d58:	e1a0000a 	mov	r0, sl
  585d5c:	ebf7aa00 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  585d60:	e2507000 	subs	r7, r0, #0	; 0x0
  585d64:	0a000027 	beq	585e08 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x1650>
  585d68:	e59d505c 	ldr	r5, [sp, #92]
  585d6c:	e30f3ffc 	movw	r3, #65532	; 0xfffc
  585d70:	e3433fff 	movt	r3, #16383	; 0x3fff
  585d74:	e245900c 	sub	r9, r5, #12	; 0xc
  585d78:	e515200c 	ldr	r2, [r5, #-12]
  585d7c:	e0623003 	rsb	r3, r2, r3
  585d80:	e1530007 	cmp	r3, r7
  585d84:	3a000c0d 	bcc	588dc0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x4608>
  585d88:	e5991004 	ldr	r1, [r9, #4]
  585d8c:	e0878002 	add	r8, r7, r2
  585d90:	e1580001 	cmp	r8, r1
  585d94:	8a000002 	bhi	585da4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x15ec>
  585d98:	e5993008 	ldr	r3, [r9, #8]
  585d9c:	e3530000 	cmp	r3, #0	; 0x0
  585da0:	da00000b 	ble	585dd4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x161c>
  585da4:	e15a0005 	cmp	sl, r5
  585da8:	3a000799 	bcc	587c14 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x345c>
  585dac:	e0853002 	add	r3, r5, r2
  585db0:	e15a0003 	cmp	sl, r3
  585db4:	8a000796 	bhi	587c14 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x345c>
  585db8:	e59d001c 	ldr	r0, [sp, #28]
  585dbc:	e1a01008 	mov	r1, r8
  585dc0:	e065a00a 	rsb	sl, r5, sl
  585dc4:	ebfa28ab 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  585dc8:	e59d505c 	ldr	r5, [sp, #92]
  585dcc:	e085a00a 	add	sl, r5, sl
  585dd0:	e515200c 	ldr	r2, [r5, #-12]
  585dd4:	e3570001 	cmp	r7, #1	; 0x1
  585dd8:	e0850002 	add	r0, r5, r2
  585ddc:	0a000757 	beq	587b40 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3388>
  585de0:	e1a0100a 	mov	r1, sl
  585de4:	e1a02007 	mov	r2, r7
  585de8:	ebf7ac71 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  585dec:	e59d205c 	ldr	r2, [sp, #92]
  585df0:	e3a03000 	mov	r3, #0	; 0x0
  585df4:	e242100c 	sub	r1, r2, #12	; 0xc
  585df8:	e0810008 	add	r0, r1, r8
  585dfc:	e5813008 	str	r3, [r1, #8]
  585e00:	e502800c 	str	r8, [r2, #-12]
  585e04:	e5c0300c 	strb	r3, [r0, #12]
  585e08:	e59d505c 	ldr	r5, [sp, #92]
  585e0c:	e245800c 	sub	r8, r5, #12	; 0xc
  585e10:	e515000c 	ldr	r0, [r5, #-12]
  585e14:	e3700113 	cmn	r0, #-1073741820	; 0xc0000004
  585e18:	0a000be5 	beq	588db4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x45fc>
  585e1c:	e5981004 	ldr	r1, [r8, #4]
  585e20:	e2807001 	add	r7, r0, #1	; 0x1
  585e24:	e1570001 	cmp	r7, r1
  585e28:	8a000002 	bhi	585e38 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x1680>
  585e2c:	e5983008 	ldr	r3, [r8, #8]
  585e30:	e3530000 	cmp	r3, #0	; 0x0
  585e34:	da00086f 	ble	587ff8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3840>
  585e38:	e59de020 	ldr	lr, [sp, #32]
  585e3c:	e08f900e 	add	r9, pc, lr
  585e40:	e1550009 	cmp	r5, r9
  585e44:	8a000793 	bhi	587c98 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x34e0>
  585e48:	e0853000 	add	r3, r5, r0
  585e4c:	e1530009 	cmp	r3, r9
  585e50:	3a000790 	bcc	587c98 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x34e0>
  585e54:	e1570001 	cmp	r7, r1
  585e58:	e0659009 	rsb	r9, r5, r9
  585e5c:	0a00087b 	beq	588050 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3898>
  585e60:	e28d3f4d 	add	r3, sp, #308	; 0x134
  585e64:	e1570000 	cmp	r7, r0
  585e68:	21a00007 	movcs	r0, r7
  585e6c:	e1a02003 	mov	r2, r3
  585e70:	e58d300c 	str	r3, [sp, #12]
  585e74:	ebfa27fc 	bl	40fe6c <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep9_S_createEjjRKS2_>
  585e78:	e5982000 	ldr	r2, [r8]
  585e7c:	e59d300c 	ldr	r3, [sp, #12]
  585e80:	e3520000 	cmp	r2, #0	; 0x0
  585e84:	e1a0a000 	mov	sl, r0
  585e88:	0280500c 	addeq	r5, r0, #12	; 0xc
  585e8c:	1a0008a3 	bne	588120 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3968>
  585e90:	e58a2000 	str	r2, [sl]
  585e94:	e3a00000 	mov	r0, #0	; 0x0
  585e98:	e58a0008 	str	r0, [sl, #8]
  585e9c:	e1a01003 	mov	r1, r3
  585ea0:	e7c50002 	strb	r0, [r5, r2]
  585ea4:	e59d005c 	ldr	r0, [sp, #92]
  585ea8:	e240000c 	sub	r0, r0, #12	; 0xc
  585eac:	ebf9fc6b 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  585eb0:	e58d505c 	str	r5, [sp, #92]
  585eb4:	e515300c 	ldr	r3, [r5, #-12]
  585eb8:	e0853003 	add	r3, r5, r3
  585ebc:	e0855009 	add	r5, r5, r9
  585ec0:	e5d51000 	ldrb	r1, [r5]
  585ec4:	e2866001 	add	r6, r6, #1	; 0x1
  585ec8:	e35600eb 	cmp	r6, #235	; 0xeb
  585ecc:	e3a02000 	mov	r2, #0	; 0x0
  585ed0:	e5c31000 	strb	r1, [r3]
  585ed4:	e59d305c 	ldr	r3, [sp, #92]
  585ed8:	e243100c 	sub	r1, r3, #12	; 0xc
  585edc:	e0810007 	add	r0, r1, r7
  585ee0:	e5812008 	str	r2, [r1, #8]
  585ee4:	e503700c 	str	r7, [r3, #-12]
  585ee8:	e5c0200c 	strb	r2, [r0, #12]
  585eec:	1affff43 	bne	585c00 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x1448>
  585ef0:	e59d1044 	ldr	r1, [sp, #68]
  585ef4:	e3a09001 	mov	r9, #1	; 0x1
  585ef8:	e59d5034 	ldr	r5, [sp, #52]
  585efc:	e51fcfdc 	ldr	ip, [pc, #-4060]	; 584f28 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x770>
  585f00:	e58d1014 	str	r1, [sp, #20]
  585f04:	e1a00005 	mov	r0, r5
  585f08:	e51f1fe4 	ldr	r1, [pc, #-4068]	; 584f2c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x774>
  585f0c:	e51f3fe4 	ldr	r3, [pc, #-4068]	; 584f30 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x778>
  585f10:	e59d205c 	ldr	r2, [sp, #92]
  585f14:	e08f1001 	add	r1, pc, r1
  585f18:	e08f3003 	add	r3, pc, r3
  585f1c:	e58dc018 	str	ip, [sp, #24]
  585f20:	ebf81701 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  585f24:	e59feff4 	ldr	lr, [pc, #4084]	; 586f20 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2768>
  585f28:	e59d005c 	ldr	r0, [sp, #92]
  585f2c:	e28d1f55 	add	r1, sp, #340	; 0x154
  585f30:	e240000c 	sub	r0, r0, #12	; 0xc
  585f34:	e58de024 	str	lr, [sp, #36]
  585f38:	ebf9fc48 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  585f3c:	e59f1fe0 	ldr	r1, [pc, #4064]	; 586f24 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x276c>
  585f40:	e1a00005 	mov	r0, r5
  585f44:	e2852e17 	add	r2, r5, #368	; 0x170
  585f48:	e08f1001 	add	r1, pc, r1
  585f4c:	ebff685d 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  585f50:	e59f1fd0 	ldr	r1, [pc, #4048]	; 586f28 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2770>
  585f54:	e59d001c 	ldr	r0, [sp, #28]
  585f58:	e28d2f59 	add	r2, sp, #356	; 0x164
  585f5c:	e08f1001 	add	r1, pc, r1
  585f60:	ebf9bc38 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  585f64:	e59f3fc0 	ldr	r3, [pc, #4032]	; 586f2c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2774>
  585f68:	e58d5048 	str	r5, [sp, #72]
  585f6c:	e08f3003 	add	r3, pc, r3
  585f70:	e58d3020 	str	r3, [sp, #32]
  585f74:	e59f3fb4 	ldr	r3, [pc, #4020]	; 586f30 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2778>
  585f78:	e08f3003 	add	r3, pc, r3
  585f7c:	e58d3030 	str	r3, [sp, #48]
  585f80:	e59f3fac 	ldr	r3, [pc, #4012]	; 586f34 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x277c>
  585f84:	e08f3003 	add	r3, pc, r3
  585f88:	e58d3038 	str	r3, [sp, #56]
  585f8c:	e59f3fa4 	ldr	r3, [pc, #4004]	; 586f38 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2780>
  585f90:	e08f3003 	add	r3, pc, r3
  585f94:	e58d3034 	str	r3, [sp, #52]
  585f98:	e59d2018 	ldr	r2, [sp, #24]
  585f9c:	e1a00004 	mov	r0, r4
  585fa0:	e08f1002 	add	r1, pc, r2
  585fa4:	e1a02009 	mov	r2, r9
  585fa8:	ebf7ac97 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  585fac:	e1a00004 	mov	r0, r4
  585fb0:	ebf7a96b 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  585fb4:	e2505000 	subs	r5, r0, #0	; 0x0
  585fb8:	0a00003c 	beq	5860b0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x18f8>
  585fbc:	e59d605c 	ldr	r6, [sp, #92]
  585fc0:	e30f2ffc 	movw	r2, #65532	; 0xfffc
  585fc4:	e3432fff 	movt	r2, #16383	; 0x3fff
  585fc8:	e246800c 	sub	r8, r6, #12	; 0xc
  585fcc:	e516300c 	ldr	r3, [r6, #-12]
  585fd0:	e0632002 	rsb	r2, r3, r2
  585fd4:	e1520005 	cmp	r2, r5
  585fd8:	3a000b72 	bcc	588da8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x45f0>
  585fdc:	e5981004 	ldr	r1, [r8, #4]
  585fe0:	e0857003 	add	r7, r5, r3
  585fe4:	e1570001 	cmp	r7, r1
  585fe8:	8a000004 	bhi	586000 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x1848>
  585fec:	e5982008 	ldr	r2, [r8, #8]
  585ff0:	e3520000 	cmp	r2, #0	; 0x0
  585ff4:	d0860003 	addle	r0, r6, r3
  585ff8:	d1a01004 	movle	r1, r4
  585ffc:	da000020 	ble	586084 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x18cc>
  586000:	e1560004 	cmp	r6, r4
  586004:	8a00072c 	bhi	587cbc <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3504>
  586008:	e0860003 	add	r0, r6, r3
  58600c:	e1500004 	cmp	r0, r4
  586010:	3a000729 	bcc	587cbc <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3504>
  586014:	e1570001 	cmp	r7, r1
  586018:	e066e004 	rsb	lr, r6, r4
  58601c:	e58de028 	str	lr, [sp, #40]
  586020:	0a000817 	beq	588084 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x38cc>
  586024:	e28dbf4d 	add	fp, sp, #308	; 0x134
  586028:	e1570003 	cmp	r7, r3
  58602c:	21a00007 	movcs	r0, r7
  586030:	31a00003 	movcc	r0, r3
  586034:	e1a0200b 	mov	r2, fp
  586038:	ebfa278b 	bl	40fe6c <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep9_S_createEjjRKS2_>
  58603c:	e5982000 	ldr	r2, [r8]
  586040:	e3520000 	cmp	r2, #0	; 0x0
  586044:	e1a0a000 	mov	sl, r0
  586048:	0280600c 	addeq	r6, r0, #12	; 0xc
  58604c:	1a000852 	bne	58819c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x39e4>
  586050:	e58a2000 	str	r2, [sl]
  586054:	e3a03000 	mov	r3, #0	; 0x0
  586058:	e58a3008 	str	r3, [sl, #8]
  58605c:	e1a0100b 	mov	r1, fp
  586060:	e7c63002 	strb	r3, [r6, r2]
  586064:	e59d005c 	ldr	r0, [sp, #92]
  586068:	e240000c 	sub	r0, r0, #12	; 0xc
  58606c:	ebf9fbfb 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  586070:	e58d605c 	str	r6, [sp, #92]
  586074:	e516000c 	ldr	r0, [r6, #-12]
  586078:	e0860000 	add	r0, r6, r0
  58607c:	e59d3028 	ldr	r3, [sp, #40]
  586080:	e0861003 	add	r1, r6, r3
  586084:	e3550001 	cmp	r5, #1	; 0x1
  586088:	0a0006af 	beq	587b4c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3394>
  58608c:	e1a02005 	mov	r2, r5
  586090:	ebf7abc7 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  586094:	e59d205c 	ldr	r2, [sp, #92]
  586098:	e3a03000 	mov	r3, #0	; 0x0
  58609c:	e242100c 	sub	r1, r2, #12	; 0xc
  5860a0:	e0810007 	add	r0, r1, r7
  5860a4:	e5813008 	str	r3, [r1, #8]
  5860a8:	e502700c 	str	r7, [r2, #-12]
  5860ac:	e5c0300c 	strb	r3, [r0, #12]
  5860b0:	e59d505c 	ldr	r5, [sp, #92]
  5860b4:	e245700c 	sub	r7, r5, #12	; 0xc
  5860b8:	e515000c 	ldr	r0, [r5, #-12]
  5860bc:	e3700113 	cmn	r0, #-1073741820	; 0xc0000004
  5860c0:	0a000b35 	beq	588d9c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x45e4>
  5860c4:	e5971004 	ldr	r1, [r7, #4]
  5860c8:	e2806001 	add	r6, r0, #1	; 0x1
  5860cc:	e1560001 	cmp	r6, r1
  5860d0:	8a000003 	bhi	5860e4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x192c>
  5860d4:	e5973008 	ldr	r3, [r7, #8]
  5860d8:	e3530000 	cmp	r3, #0	; 0x0
  5860dc:	d59d3034 	ldrle	r3, [sp, #52]
  5860e0:	da00000d 	ble	58611c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x1964>
  5860e4:	e59dc020 	ldr	ip, [sp, #32]
  5860e8:	e155000c 	cmp	r5, ip
  5860ec:	8a0006fa 	bhi	587cdc <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3524>
  5860f0:	e0853000 	add	r3, r5, r0
  5860f4:	e153000c 	cmp	r3, ip
  5860f8:	3a0006f7 	bcc	587cdc <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3524>
  5860fc:	e59d001c 	ldr	r0, [sp, #28]
  586100:	e1a01006 	mov	r1, r6
  586104:	ebfa27db 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  586108:	e59d1020 	ldr	r1, [sp, #32]
  58610c:	e0653001 	rsb	r3, r5, r1
  586110:	e59d505c 	ldr	r5, [sp, #92]
  586114:	e0853003 	add	r3, r5, r3
  586118:	e515000c 	ldr	r0, [r5, #-12]
  58611c:	e5d32000 	ldrb	r2, [r3]
  586120:	e3a03000 	mov	r3, #0	; 0x0
  586124:	e7c52000 	strb	r2, [r5, r0]
  586128:	e59d205c 	ldr	r2, [sp, #92]
  58612c:	e242100c 	sub	r1, r2, #12	; 0xc
  586130:	e0810006 	add	r0, r1, r6
  586134:	e5813008 	str	r3, [r1, #8]
  586138:	e502600c 	str	r6, [r2, #-12]
  58613c:	e5c0300c 	strb	r3, [r0, #12]
  586140:	e59de014 	ldr	lr, [sp, #20]
  586144:	e5be8004 	ldr	r8, [lr, #4]!
  586148:	e1a00008 	mov	r0, r8
  58614c:	e58de014 	str	lr, [sp, #20]
  586150:	ebf7a903 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  586154:	e2506000 	subs	r6, r0, #0	; 0x0
  586158:	0a000027 	beq	5861fc <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x1a44>
  58615c:	e59d505c 	ldr	r5, [sp, #92]
  586160:	e30f2ffc 	movw	r2, #65532	; 0xfffc
  586164:	e3432fff 	movt	r2, #16383	; 0x3fff
  586168:	e245a00c 	sub	sl, r5, #12	; 0xc
  58616c:	e515300c 	ldr	r3, [r5, #-12]
  586170:	e0632002 	rsb	r2, r3, r2
  586174:	e1520006 	cmp	r2, r6
  586178:	3a000b04 	bcc	588d90 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x45d8>
  58617c:	e59a1004 	ldr	r1, [sl, #4]
  586180:	e0867003 	add	r7, r6, r3
  586184:	e1570001 	cmp	r7, r1
  586188:	8a000002 	bhi	586198 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x19e0>
  58618c:	e59a2008 	ldr	r2, [sl, #8]
  586190:	e3520000 	cmp	r2, #0	; 0x0
  586194:	da00000b 	ble	5861c8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x1a10>
  586198:	e1580005 	cmp	r8, r5
  58619c:	3a0006e6 	bcc	587d3c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3584>
  5861a0:	e0852003 	add	r2, r5, r3
  5861a4:	e1580002 	cmp	r8, r2
  5861a8:	8a0006e3 	bhi	587d3c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3584>
  5861ac:	e59d001c 	ldr	r0, [sp, #28]
  5861b0:	e1a01007 	mov	r1, r7
  5861b4:	e0658008 	rsb	r8, r5, r8
  5861b8:	ebfa27ae 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  5861bc:	e59d505c 	ldr	r5, [sp, #92]
  5861c0:	e0858008 	add	r8, r5, r8
  5861c4:	e515300c 	ldr	r3, [r5, #-12]
  5861c8:	e3560001 	cmp	r6, #1	; 0x1
  5861cc:	e0850003 	add	r0, r5, r3
  5861d0:	0a000660 	beq	587b58 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x33a0>
  5861d4:	e1a01008 	mov	r1, r8
  5861d8:	e1a02006 	mov	r2, r6
  5861dc:	ebf7ab74 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  5861e0:	e59d205c 	ldr	r2, [sp, #92]
  5861e4:	e3a03000 	mov	r3, #0	; 0x0
  5861e8:	e242100c 	sub	r1, r2, #12	; 0xc
  5861ec:	e0810007 	add	r0, r1, r7
  5861f0:	e5813008 	str	r3, [r1, #8]
  5861f4:	e502700c 	str	r7, [r2, #-12]
  5861f8:	e5c0300c 	strb	r3, [r0, #12]
  5861fc:	e59d505c 	ldr	r5, [sp, #92]
  586200:	e245700c 	sub	r7, r5, #12	; 0xc
  586204:	e515000c 	ldr	r0, [r5, #-12]
  586208:	e3700113 	cmn	r0, #-1073741820	; 0xc0000004
  58620c:	0a000adc 	beq	588d84 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x45cc>
  586210:	e5971004 	ldr	r1, [r7, #4]
  586214:	e2806001 	add	r6, r0, #1	; 0x1
  586218:	e1560001 	cmp	r6, r1
  58621c:	8a000002 	bhi	58622c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x1a74>
  586220:	e5973008 	ldr	r3, [r7, #8]
  586224:	e3530000 	cmp	r3, #0	; 0x0
  586228:	da000776 	ble	588008 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3850>
  58622c:	e59d2024 	ldr	r2, [sp, #36]
  586230:	e08fa002 	add	sl, pc, r2
  586234:	e155000a 	cmp	r5, sl
  586238:	8a0006d7 	bhi	587d9c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x35e4>
  58623c:	e0853000 	add	r3, r5, r0
  586240:	e153000a 	cmp	r3, sl
  586244:	3a0006d4 	bcc	587d9c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x35e4>
  586248:	e1560001 	cmp	r6, r1
  58624c:	e065a00a 	rsb	sl, r5, sl
  586250:	0a00078f 	beq	588094 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x38dc>
  586254:	e28dbf4d 	add	fp, sp, #308	; 0x134
  586258:	e1560000 	cmp	r6, r0
  58625c:	21a00006 	movcs	r0, r6
  586260:	e1a0200b 	mov	r2, fp
  586264:	ebfa2700 	bl	40fe6c <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep9_S_createEjjRKS2_>
  586268:	e5972000 	ldr	r2, [r7]
  58626c:	e3520000 	cmp	r2, #0	; 0x0
  586270:	e1a08000 	mov	r8, r0
  586274:	0280500c 	addeq	r5, r0, #12	; 0xc
  586278:	1a0007cf 	bne	5881bc <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3a04>
  58627c:	e3a03000 	mov	r3, #0	; 0x0
  586280:	e5882000 	str	r2, [r8]
  586284:	e5883008 	str	r3, [r8, #8]
  586288:	e1a0100b 	mov	r1, fp
  58628c:	e7c53002 	strb	r3, [r5, r2]
  586290:	e59d005c 	ldr	r0, [sp, #92]
  586294:	e240000c 	sub	r0, r0, #12	; 0xc
  586298:	ebf9fb70 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  58629c:	e58d505c 	str	r5, [sp, #92]
  5862a0:	e515300c 	ldr	r3, [r5, #-12]
  5862a4:	e0853003 	add	r3, r5, r3
  5862a8:	e085500a 	add	r5, r5, sl
  5862ac:	e5d51000 	ldrb	r1, [r5]
  5862b0:	e2899001 	add	r9, r9, #1	; 0x1
  5862b4:	e35900eb 	cmp	r9, #235	; 0xeb
  5862b8:	e3a02000 	mov	r2, #0	; 0x0
  5862bc:	e5c31000 	strb	r1, [r3]
  5862c0:	e59d305c 	ldr	r3, [sp, #92]
  5862c4:	e243100c 	sub	r1, r3, #12	; 0xc
  5862c8:	e0810006 	add	r0, r1, r6
  5862cc:	e5812008 	str	r2, [r1, #8]
  5862d0:	e503600c 	str	r6, [r3, #-12]
  5862d4:	e5c0200c 	strb	r2, [r0, #12]
  5862d8:	1affff2e 	bne	585f98 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x17e0>
  5862dc:	e59d3044 	ldr	r3, [sp, #68]
  5862e0:	e3a06001 	mov	r6, #1	; 0x1
  5862e4:	e59f7c50 	ldr	r7, [pc, #3152]	; 586f3c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2784>
  5862e8:	e59d5048 	ldr	r5, [sp, #72]
  5862ec:	e59f1c4c 	ldr	r1, [pc, #3148]	; 586f40 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2788>
  5862f0:	e08f7007 	add	r7, pc, r7
  5862f4:	e59d205c 	ldr	r2, [sp, #92]
  5862f8:	e1a00005 	mov	r0, r5
  5862fc:	e58d3014 	str	r3, [sp, #20]
  586300:	e08f1001 	add	r1, pc, r1
  586304:	e1a03007 	mov	r3, r7
  586308:	ebf81607 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  58630c:	e59fcc30 	ldr	ip, [pc, #3120]	; 586f44 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x278c>
  586310:	e59fec30 	ldr	lr, [pc, #3120]	; 586f48 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2790>
  586314:	e28d1e15 	add	r1, sp, #336	; 0x150
  586318:	e59d005c 	ldr	r0, [sp, #92]
  58631c:	e58dc018 	str	ip, [sp, #24]
  586320:	e240000c 	sub	r0, r0, #12	; 0xc
  586324:	e58de024 	str	lr, [sp, #36]
  586328:	ebf9fb4c 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  58632c:	e59f1c18 	ldr	r1, [pc, #3096]	; 586f4c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2794>
  586330:	e1a00005 	mov	r0, r5
  586334:	e08f1001 	add	r1, pc, r1
  586338:	ebff67b1 	bl	560204 <_ZN3glf8debugger9Tweakable9PushGroupEPKc>
  58633c:	e1a02005 	mov	r2, r5
  586340:	e59f1c08 	ldr	r1, [pc, #3080]	; 586f50 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2798>
  586344:	e3e03000 	mvn	r3, #0	; 0x0
  586348:	e1a00005 	mov	r0, r5
  58634c:	e5a23174 	str	r3, [r2, #372]!
  586350:	e08f1001 	add	r1, pc, r1
  586354:	ebff675b 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  586358:	e59d001c 	ldr	r0, [sp, #28]
  58635c:	e1a01007 	mov	r1, r7
  586360:	e28d2e16 	add	r2, sp, #352	; 0x160
  586364:	ebf9bb37 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  586368:	e59f3be4 	ldr	r3, [pc, #3044]	; 586f54 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x279c>
  58636c:	e08f3003 	add	r3, pc, r3
  586370:	e58d3020 	str	r3, [sp, #32]
  586374:	e59f3bdc 	ldr	r3, [pc, #3036]	; 586f58 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x27a0>
  586378:	e08f3003 	add	r3, pc, r3
  58637c:	e58d3030 	str	r3, [sp, #48]
  586380:	e59f3bd4 	ldr	r3, [pc, #3028]	; 586f5c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x27a4>
  586384:	e08f3003 	add	r3, pc, r3
  586388:	e58d3038 	str	r3, [sp, #56]
  58638c:	e59f3bcc 	ldr	r3, [pc, #3020]	; 586f60 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x27a8>
  586390:	e08f3003 	add	r3, pc, r3
  586394:	e58d3034 	str	r3, [sp, #52]
  586398:	e5953174 	ldr	r3, [r5, #372]
  58639c:	e1a00004 	mov	r0, r4
  5863a0:	e3730001 	cmn	r3, #1	; 0x1
  5863a4:	05856174 	streq	r6, [r5, #372]
  5863a8:	e59d2018 	ldr	r2, [sp, #24]
  5863ac:	e08f1002 	add	r1, pc, r2
  5863b0:	e1a02006 	mov	r2, r6
  5863b4:	ebf7ab94 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  5863b8:	e1a00004 	mov	r0, r4
  5863bc:	ebf7a868 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  5863c0:	e2508000 	subs	r8, r0, #0	; 0x0
  5863c4:	0a000027 	beq	586468 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x1cb0>
  5863c8:	e59d305c 	ldr	r3, [sp, #92]
  5863cc:	e30f0ffc 	movw	r0, #65532	; 0xfffc
  5863d0:	e3430fff 	movt	r0, #16383	; 0x3fff
  5863d4:	e243100c 	sub	r1, r3, #12	; 0xc
  5863d8:	e513200c 	ldr	r2, [r3, #-12]
  5863dc:	e0620000 	rsb	r0, r2, r0
  5863e0:	e1500008 	cmp	r0, r8
  5863e4:	3a000a63 	bcc	588d78 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x45c0>
  5863e8:	e5910004 	ldr	r0, [r1, #4]
  5863ec:	e0887002 	add	r7, r8, r2
  5863f0:	e1570000 	cmp	r7, r0
  5863f4:	8a000003 	bhi	586408 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x1c50>
  5863f8:	e5911008 	ldr	r1, [r1, #8]
  5863fc:	e3510000 	cmp	r1, #0	; 0x0
  586400:	d1a01004 	movle	r1, r4
  586404:	da00000b 	ble	586438 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x1c80>
  586408:	e1530004 	cmp	r3, r4
  58640c:	8a000684 	bhi	587e24 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x366c>
  586410:	e0832002 	add	r2, r3, r2
  586414:	e1540002 	cmp	r4, r2
  586418:	8a000681 	bhi	587e24 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x366c>
  58641c:	e1a01007 	mov	r1, r7
  586420:	e59d001c 	ldr	r0, [sp, #28]
  586424:	e063a004 	rsb	sl, r3, r4
  586428:	ebfa2712 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  58642c:	e59d305c 	ldr	r3, [sp, #92]
  586430:	e083100a 	add	r1, r3, sl
  586434:	e513200c 	ldr	r2, [r3, #-12]
  586438:	e3580001 	cmp	r8, #1	; 0x1
  58643c:	e0830002 	add	r0, r3, r2
  586440:	0a0005c7 	beq	587b64 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x33ac>
  586444:	e1a02008 	mov	r2, r8
  586448:	ebf7aad9 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  58644c:	e59d205c 	ldr	r2, [sp, #92]
  586450:	e3a03000 	mov	r3, #0	; 0x0
  586454:	e242100c 	sub	r1, r2, #12	; 0xc
  586458:	e0810007 	add	r0, r1, r7
  58645c:	e5813008 	str	r3, [r1, #8]
  586460:	e502700c 	str	r7, [r2, #-12]
  586464:	e5c0300c 	strb	r3, [r0, #12]
  586468:	e59d705c 	ldr	r7, [sp, #92]
  58646c:	e247a00c 	sub	sl, r7, #12	; 0xc
  586470:	e517000c 	ldr	r0, [r7, #-12]
  586474:	e3700113 	cmn	r0, #-1073741820	; 0xc0000004
  586478:	0a000a3b 	beq	588d6c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x45b4>
  58647c:	e59a1004 	ldr	r1, [sl, #4]
  586480:	e2808001 	add	r8, r0, #1	; 0x1
  586484:	e1580001 	cmp	r8, r1
  586488:	8a000003 	bhi	58649c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x1ce4>
  58648c:	e59a3008 	ldr	r3, [sl, #8]
  586490:	e3530000 	cmp	r3, #0	; 0x0
  586494:	d59d3034 	ldrle	r3, [sp, #52]
  586498:	da00000e 	ble	5864d8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x1d20>
  58649c:	e59d3020 	ldr	r3, [sp, #32]
  5864a0:	e1570003 	cmp	r7, r3
  5864a4:	8a000665 	bhi	587e40 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3688>
  5864a8:	e1a0c003 	mov	ip, r3
  5864ac:	e0873000 	add	r3, r7, r0
  5864b0:	e153000c 	cmp	r3, ip
  5864b4:	3a000661 	bcc	587e40 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3688>
  5864b8:	e59d001c 	ldr	r0, [sp, #28]
  5864bc:	e1a01008 	mov	r1, r8
  5864c0:	ebfa26ec 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  5864c4:	e59d2020 	ldr	r2, [sp, #32]
  5864c8:	e0673002 	rsb	r3, r7, r2
  5864cc:	e59d705c 	ldr	r7, [sp, #92]
  5864d0:	e0873003 	add	r3, r7, r3
  5864d4:	e517000c 	ldr	r0, [r7, #-12]
  5864d8:	e5d32000 	ldrb	r2, [r3]
  5864dc:	e3a03000 	mov	r3, #0	; 0x0
  5864e0:	e7c72000 	strb	r2, [r7, r0]
  5864e4:	e59d205c 	ldr	r2, [sp, #92]
  5864e8:	e242100c 	sub	r1, r2, #12	; 0xc
  5864ec:	e0810008 	add	r0, r1, r8
  5864f0:	e5813008 	str	r3, [r1, #8]
  5864f4:	e502800c 	str	r8, [r2, #-12]
  5864f8:	e5c0300c 	strb	r3, [r0, #12]
  5864fc:	e59de014 	ldr	lr, [sp, #20]
  586500:	e5beb004 	ldr	fp, [lr, #4]!
  586504:	e1a0000b 	mov	r0, fp
  586508:	e58de014 	str	lr, [sp, #20]
  58650c:	ebf7a814 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  586510:	e2508000 	subs	r8, r0, #0	; 0x0
  586514:	0a00003c 	beq	58660c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x1e54>
  586518:	e59d705c 	ldr	r7, [sp, #92]
  58651c:	e30f2ffc 	movw	r2, #65532	; 0xfffc
  586520:	e3432fff 	movt	r2, #16383	; 0x3fff
  586524:	e247900c 	sub	r9, r7, #12	; 0xc
  586528:	e517300c 	ldr	r3, [r7, #-12]
  58652c:	e0632002 	rsb	r2, r3, r2
  586530:	e1520008 	cmp	r2, r8
  586534:	3a000a09 	bcc	588d60 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x45a8>
  586538:	e5991004 	ldr	r1, [r9, #4]
  58653c:	e088a003 	add	sl, r8, r3
  586540:	e15a0001 	cmp	sl, r1
  586544:	8a000003 	bhi	586558 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x1da0>
  586548:	e5992008 	ldr	r2, [r9, #8]
  58654c:	e3520000 	cmp	r2, #0	; 0x0
  586550:	d0870003 	addle	r0, r7, r3
  586554:	da000020 	ble	5865dc <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x1e24>
  586558:	e15b0007 	cmp	fp, r7
  58655c:	3a00064f 	bcc	587ea0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x36e8>
  586560:	e0870003 	add	r0, r7, r3
  586564:	e15b0000 	cmp	fp, r0
  586568:	8a00064c 	bhi	587ea0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x36e8>
  58656c:	e15a0001 	cmp	sl, r1
  586570:	e067b00b 	rsb	fp, r7, fp
  586574:	e58db028 	str	fp, [sp, #40]
  586578:	0a0006f2 	beq	588148 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3990>
  58657c:	e28dbf4d 	add	fp, sp, #308	; 0x134
  586580:	e15a0003 	cmp	sl, r3
  586584:	21a0000a 	movcs	r0, sl
  586588:	31a00003 	movcc	r0, r3
  58658c:	e1a0200b 	mov	r2, fp
  586590:	ebfa2635 	bl	40fe6c <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep9_S_createEjjRKS2_>
  586594:	e5992000 	ldr	r2, [r9]
  586598:	e3520000 	cmp	r2, #0	; 0x0
  58659c:	e1a03000 	mov	r3, r0
  5865a0:	0280700c 	addeq	r7, r0, #12	; 0xc
  5865a4:	1a00071e 	bne	588224 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3a6c>
  5865a8:	e5832000 	str	r2, [r3]
  5865ac:	e3a00000 	mov	r0, #0	; 0x0
  5865b0:	e5830008 	str	r0, [r3, #8]
  5865b4:	e1a0100b 	mov	r1, fp
  5865b8:	e7c70002 	strb	r0, [r7, r2]
  5865bc:	e59d005c 	ldr	r0, [sp, #92]
  5865c0:	e240000c 	sub	r0, r0, #12	; 0xc
  5865c4:	ebf9faa5 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5865c8:	e58d705c 	str	r7, [sp, #92]
  5865cc:	e517000c 	ldr	r0, [r7, #-12]
  5865d0:	e0870000 	add	r0, r7, r0
  5865d4:	e59d1028 	ldr	r1, [sp, #40]
  5865d8:	e087b001 	add	fp, r7, r1
  5865dc:	e3580001 	cmp	r8, #1	; 0x1
  5865e0:	0a000562 	beq	587b70 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x33b8>
  5865e4:	e1a0100b 	mov	r1, fp
  5865e8:	e1a02008 	mov	r2, r8
  5865ec:	ebf7aa70 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  5865f0:	e59d205c 	ldr	r2, [sp, #92]
  5865f4:	e3a03000 	mov	r3, #0	; 0x0
  5865f8:	e242100c 	sub	r1, r2, #12	; 0xc
  5865fc:	e081000a 	add	r0, r1, sl
  586600:	e5813008 	str	r3, [r1, #8]
  586604:	e502a00c 	str	sl, [r2, #-12]
  586608:	e5c0300c 	strb	r3, [r0, #12]
  58660c:	e59d705c 	ldr	r7, [sp, #92]
  586610:	e247a00c 	sub	sl, r7, #12	; 0xc
  586614:	e517000c 	ldr	r0, [r7, #-12]
  586618:	e3700113 	cmn	r0, #-1073741820	; 0xc0000004
  58661c:	0a0009cc 	beq	588d54 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x459c>
  586620:	e59a1004 	ldr	r1, [sl, #4]
  586624:	e2808001 	add	r8, r0, #1	; 0x1
  586628:	e1580001 	cmp	r8, r1
  58662c:	8a000002 	bhi	58663c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x1e84>
  586630:	e59a3008 	ldr	r3, [sl, #8]
  586634:	e3530000 	cmp	r3, #0	; 0x0
  586638:	da000676 	ble	588018 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3860>
  58663c:	e59d3024 	ldr	r3, [sp, #36]
  586640:	e08f2003 	add	r2, pc, r3
  586644:	e1570002 	cmp	r7, r2
  586648:	8a00061b 	bhi	587ebc <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3704>
  58664c:	e0873000 	add	r3, r7, r0
  586650:	e1530002 	cmp	r3, r2
  586654:	3a000618 	bcc	587ebc <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3704>
  586658:	e1580001 	cmp	r8, r1
  58665c:	e0672002 	rsb	r2, r7, r2
  586660:	e58d2028 	str	r2, [sp, #40]
  586664:	0a0006c0 	beq	58816c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x39b4>
  586668:	e28dbf4d 	add	fp, sp, #308	; 0x134
  58666c:	e1580000 	cmp	r8, r0
  586670:	21a00008 	movcs	r0, r8
  586674:	e1a0200b 	mov	r2, fp
  586678:	ebfa25fb 	bl	40fe6c <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep9_S_createEjjRKS2_>
  58667c:	e59a2000 	ldr	r2, [sl]
  586680:	e3520000 	cmp	r2, #0	; 0x0
  586684:	e1a09000 	mov	r9, r0
  586688:	0280700c 	addeq	r7, r0, #12	; 0xc
  58668c:	1a0006ee 	bne	58824c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3a94>
  586690:	e3a03000 	mov	r3, #0	; 0x0
  586694:	e5892000 	str	r2, [r9]
  586698:	e5893008 	str	r3, [r9, #8]
  58669c:	e1a0100b 	mov	r1, fp
  5866a0:	e7c73002 	strb	r3, [r7, r2]
  5866a4:	e59d005c 	ldr	r0, [sp, #92]
  5866a8:	e240000c 	sub	r0, r0, #12	; 0xc
  5866ac:	ebf9fa6b 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5866b0:	e58d705c 	str	r7, [sp, #92]
  5866b4:	e517300c 	ldr	r3, [r7, #-12]
  5866b8:	e0873003 	add	r3, r7, r3
  5866bc:	e59dc028 	ldr	ip, [sp, #40]
  5866c0:	e087700c 	add	r7, r7, ip
  5866c4:	e5d71000 	ldrb	r1, [r7]
  5866c8:	e2866001 	add	r6, r6, #1	; 0x1
  5866cc:	e35600eb 	cmp	r6, #235	; 0xeb
  5866d0:	e3a02000 	mov	r2, #0	; 0x0
  5866d4:	e5c31000 	strb	r1, [r3]
  5866d8:	e59d305c 	ldr	r3, [sp, #92]
  5866dc:	e243100c 	sub	r1, r3, #12	; 0xc
  5866e0:	e0810008 	add	r0, r1, r8
  5866e4:	e5812008 	str	r2, [r1, #8]
  5866e8:	e503800c 	str	r8, [r3, #-12]
  5866ec:	e5c0200c 	strb	r2, [r0, #12]
  5866f0:	1affff28 	bne	586398 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x1be0>
  5866f4:	e59f7868 	ldr	r7, [pc, #2152]	; 586f64 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x27ac>
  5866f8:	e1a00005 	mov	r0, r5
  5866fc:	e59de044 	ldr	lr, [sp, #68]
  586700:	e3a06001 	mov	r6, #1	; 0x1
  586704:	e59f185c 	ldr	r1, [pc, #2140]	; 586f68 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x27b0>
  586708:	e08f7007 	add	r7, pc, r7
  58670c:	e59d205c 	ldr	r2, [sp, #92]
  586710:	e1a03007 	mov	r3, r7
  586714:	e08f1001 	add	r1, pc, r1
  586718:	e58de014 	str	lr, [sp, #20]
  58671c:	ebf81502 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  586720:	e59f3844 	ldr	r3, [pc, #2116]	; 586f6c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x27b4>
  586724:	e59f2844 	ldr	r2, [pc, #2116]	; 586f70 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x27b8>
  586728:	e28d1f53 	add	r1, sp, #332	; 0x14c
  58672c:	e59d005c 	ldr	r0, [sp, #92]
  586730:	e58d3034 	str	r3, [sp, #52]
  586734:	e240000c 	sub	r0, r0, #12	; 0xc
  586738:	e58d2018 	str	r2, [sp, #24]
  58673c:	ebf9fa47 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  586740:	e59f182c 	ldr	r1, [pc, #2092]	; 586f74 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x27bc>
  586744:	e1a00005 	mov	r0, r5
  586748:	e59d202c 	ldr	r2, [sp, #44]
  58674c:	e08f1001 	add	r1, pc, r1
  586750:	ebf8145c 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  586754:	e59f181c 	ldr	r1, [pc, #2076]	; 586f78 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x27c0>
  586758:	e1a00005 	mov	r0, r5
  58675c:	e59d202c 	ldr	r2, [sp, #44]
  586760:	e08f1001 	add	r1, pc, r1
  586764:	ebf81457 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  586768:	e59f180c 	ldr	r1, [pc, #2060]	; 586f7c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x27c4>
  58676c:	e59d202c 	ldr	r2, [sp, #44]
  586770:	e1a00005 	mov	r0, r5
  586774:	e08f1001 	add	r1, pc, r1
  586778:	ebf81452 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  58677c:	e595303c 	ldr	r3, [r5, #60]
  586780:	e59f17f8 	ldr	r1, [pc, #2040]	; 586f80 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x27c8>
  586784:	e1a00005 	mov	r0, r5
  586788:	e593301c 	ldr	r3, [r3, #28]
  58678c:	e08f1001 	add	r1, pc, r1
  586790:	e585303c 	str	r3, [r5, #60]
  586794:	ebff669a 	bl	560204 <_ZN3glf8debugger9Tweakable9PushGroupEPKc>
  586798:	e1a02005 	mov	r2, r5
  58679c:	e59f17e0 	ldr	r1, [pc, #2016]	; 586f84 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x27cc>
  5867a0:	e3e03000 	mvn	r3, #0	; 0x0
  5867a4:	e1a00005 	mov	r0, r5
  5867a8:	e5a23178 	str	r3, [r2, #376]!
  5867ac:	e08f1001 	add	r1, pc, r1
  5867b0:	ebff6644 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  5867b4:	e59d001c 	ldr	r0, [sp, #28]
  5867b8:	e1a01007 	mov	r1, r7
  5867bc:	e28d2f57 	add	r2, sp, #348	; 0x15c
  5867c0:	ebf9ba20 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5867c4:	e59f37bc 	ldr	r3, [pc, #1980]	; 586f88 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x27d0>
  5867c8:	e08f3003 	add	r3, pc, r3
  5867cc:	e58d3020 	str	r3, [sp, #32]
  5867d0:	e59f37b4 	ldr	r3, [pc, #1972]	; 586f8c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x27d4>
  5867d4:	e08f3003 	add	r3, pc, r3
  5867d8:	e58d3030 	str	r3, [sp, #48]
  5867dc:	e59f37ac 	ldr	r3, [pc, #1964]	; 586f90 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x27d8>
  5867e0:	e08f3003 	add	r3, pc, r3
  5867e4:	e58d3038 	str	r3, [sp, #56]
  5867e8:	e59f37a4 	ldr	r3, [pc, #1956]	; 586f94 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x27dc>
  5867ec:	e08f3003 	add	r3, pc, r3
  5867f0:	e58d3024 	str	r3, [sp, #36]
  5867f4:	e5953178 	ldr	r3, [r5, #376]
  5867f8:	e1a02006 	mov	r2, r6
  5867fc:	e1a00004 	mov	r0, r4
  586800:	e3730001 	cmn	r3, #1	; 0x1
  586804:	05856178 	streq	r6, [r5, #376]
  586808:	e59dc018 	ldr	ip, [sp, #24]
  58680c:	e08f100c 	add	r1, pc, ip
  586810:	ebf7aa7d 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  586814:	e1a00004 	mov	r0, r4
  586818:	ebf7a751 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  58681c:	e2508000 	subs	r8, r0, #0	; 0x0
  586820:	0a000027 	beq	5868c4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x210c>
  586824:	e59d305c 	ldr	r3, [sp, #92]
  586828:	e30f0ffc 	movw	r0, #65532	; 0xfffc
  58682c:	e3430fff 	movt	r0, #16383	; 0x3fff
  586830:	e243100c 	sub	r1, r3, #12	; 0xc
  586834:	e513200c 	ldr	r2, [r3, #-12]
  586838:	e0620000 	rsb	r0, r2, r0
  58683c:	e1500008 	cmp	r0, r8
  586840:	3a000940 	bcc	588d48 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x4590>
  586844:	e5910004 	ldr	r0, [r1, #4]
  586848:	e0887002 	add	r7, r8, r2
  58684c:	e1570000 	cmp	r7, r0
  586850:	8a000003 	bhi	586864 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x20ac>
  586854:	e5911008 	ldr	r1, [r1, #8]
  586858:	e3510000 	cmp	r1, #0	; 0x0
  58685c:	d1a01004 	movle	r1, r4
  586860:	da00000b 	ble	586894 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x20dc>
  586864:	e1530004 	cmp	r3, r4
  586868:	8a00059c 	bhi	587ee0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3728>
  58686c:	e0832002 	add	r2, r3, r2
  586870:	e1540002 	cmp	r4, r2
  586874:	8a000599 	bhi	587ee0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3728>
  586878:	e1a01007 	mov	r1, r7
  58687c:	e59d001c 	ldr	r0, [sp, #28]
  586880:	e063a004 	rsb	sl, r3, r4
  586884:	ebfa25fb 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  586888:	e59d305c 	ldr	r3, [sp, #92]
  58688c:	e083100a 	add	r1, r3, sl
  586890:	e513200c 	ldr	r2, [r3, #-12]
  586894:	e3580001 	cmp	r8, #1	; 0x1
  586898:	e0830002 	add	r0, r3, r2
  58689c:	0a0004b6 	beq	587b7c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x33c4>
  5868a0:	e1a02008 	mov	r2, r8
  5868a4:	ebf7a9c2 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  5868a8:	e59d205c 	ldr	r2, [sp, #92]
  5868ac:	e3a03000 	mov	r3, #0	; 0x0
  5868b0:	e242100c 	sub	r1, r2, #12	; 0xc
  5868b4:	e0810007 	add	r0, r1, r7
  5868b8:	e5813008 	str	r3, [r1, #8]
  5868bc:	e502700c 	str	r7, [r2, #-12]
  5868c0:	e5c0300c 	strb	r3, [r0, #12]
  5868c4:	e59d705c 	ldr	r7, [sp, #92]
  5868c8:	e247a00c 	sub	sl, r7, #12	; 0xc
  5868cc:	e517000c 	ldr	r0, [r7, #-12]
  5868d0:	e3700113 	cmn	r0, #-1073741820	; 0xc0000004
  5868d4:	0a000918 	beq	588d3c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x4584>
  5868d8:	e59a1004 	ldr	r1, [sl, #4]
  5868dc:	e2808001 	add	r8, r0, #1	; 0x1
  5868e0:	e1580001 	cmp	r8, r1
  5868e4:	8a000002 	bhi	5868f4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x213c>
  5868e8:	e59a3008 	ldr	r3, [sl, #8]
  5868ec:	e3530000 	cmp	r3, #0	; 0x0
  5868f0:	da0005cc 	ble	588028 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3870>
  5868f4:	e59de020 	ldr	lr, [sp, #32]
  5868f8:	e157000e 	cmp	r7, lr
  5868fc:	8a00057e 	bhi	587efc <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3744>
  586900:	e0873000 	add	r3, r7, r0
  586904:	e153000e 	cmp	r3, lr
  586908:	3a00057b 	bcc	587efc <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3744>
  58690c:	e59dc020 	ldr	ip, [sp, #32]
  586910:	e1580001 	cmp	r8, r1
  586914:	e067c00c 	rsb	ip, r7, ip
  586918:	e58dc028 	str	ip, [sp, #40]
  58691c:	0a000638 	beq	588204 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3a4c>
  586920:	e28dbf4d 	add	fp, sp, #308	; 0x134
  586924:	e1580000 	cmp	r8, r0
  586928:	21a00008 	movcs	r0, r8
  58692c:	e1a0200b 	mov	r2, fp
  586930:	ebfa254d 	bl	40fe6c <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep9_S_createEjjRKS2_>
  586934:	e59a2000 	ldr	r2, [sl]
  586938:	e3520000 	cmp	r2, #0	; 0x0
  58693c:	e1a09000 	mov	r9, r0
  586940:	0280700c 	addeq	r7, r0, #12	; 0xc
  586944:	1a00066b 	bne	5882f8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3b40>
  586948:	e3a03000 	mov	r3, #0	; 0x0
  58694c:	e5892000 	str	r2, [r9]
  586950:	e5893008 	str	r3, [r9, #8]
  586954:	e1a0100b 	mov	r1, fp
  586958:	e7c73002 	strb	r3, [r7, r2]
  58695c:	e59d005c 	ldr	r0, [sp, #92]
  586960:	e240000c 	sub	r0, r0, #12	; 0xc
  586964:	ebf9f9bd 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  586968:	e58d705c 	str	r7, [sp, #92]
  58696c:	e517300c 	ldr	r3, [r7, #-12]
  586970:	e0873003 	add	r3, r7, r3
  586974:	e59d1028 	ldr	r1, [sp, #40]
  586978:	e0877001 	add	r7, r7, r1
  58697c:	e5d71000 	ldrb	r1, [r7]
  586980:	e3a02000 	mov	r2, #0	; 0x0
  586984:	e5c31000 	strb	r1, [r3]
  586988:	e59d305c 	ldr	r3, [sp, #92]
  58698c:	e243100c 	sub	r1, r3, #12	; 0xc
  586990:	e0810008 	add	r0, r1, r8
  586994:	e5812008 	str	r2, [r1, #8]
  586998:	e503800c 	str	r8, [r3, #-12]
  58699c:	e5c0200c 	strb	r2, [r0, #12]
  5869a0:	e59d2014 	ldr	r2, [sp, #20]
  5869a4:	e5b2b004 	ldr	fp, [r2, #4]!
  5869a8:	e1a0000b 	mov	r0, fp
  5869ac:	e58d2014 	str	r2, [sp, #20]
  5869b0:	ebf7a6eb 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  5869b4:	e2508000 	subs	r8, r0, #0	; 0x0
  5869b8:	0a00003c 	beq	586ab0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x22f8>
  5869bc:	e59d705c 	ldr	r7, [sp, #92]
  5869c0:	e30f2ffc 	movw	r2, #65532	; 0xfffc
  5869c4:	e3432fff 	movt	r2, #16383	; 0x3fff
  5869c8:	e247900c 	sub	r9, r7, #12	; 0xc
  5869cc:	e517300c 	ldr	r3, [r7, #-12]
  5869d0:	e0632002 	rsb	r2, r3, r2
  5869d4:	e1520008 	cmp	r2, r8
  5869d8:	3a0008d4 	bcc	588d30 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x4578>
  5869dc:	e5991004 	ldr	r1, [r9, #4]
  5869e0:	e088a003 	add	sl, r8, r3
  5869e4:	e15a0001 	cmp	sl, r1
  5869e8:	8a000003 	bhi	5869fc <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2244>
  5869ec:	e5992008 	ldr	r2, [r9, #8]
  5869f0:	e3520000 	cmp	r2, #0	; 0x0
  5869f4:	d0870003 	addle	r0, r7, r3
  5869f8:	da000020 	ble	586a80 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x22c8>
  5869fc:	e15b0007 	cmp	fp, r7
  586a00:	3a00054d 	bcc	587f3c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3784>
  586a04:	e0870003 	add	r0, r7, r3
  586a08:	e15b0000 	cmp	fp, r0
  586a0c:	8a00054a 	bhi	587f3c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3784>
  586a10:	e15a0001 	cmp	sl, r1
  586a14:	e067b00b 	rsb	fp, r7, fp
  586a18:	e58db028 	str	fp, [sp, #40]
  586a1c:	0a0005fc 	beq	588214 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3a5c>
  586a20:	e28dbf4d 	add	fp, sp, #308	; 0x134
  586a24:	e15a0003 	cmp	sl, r3
  586a28:	21a0000a 	movcs	r0, sl
  586a2c:	31a00003 	movcc	r0, r3
  586a30:	e1a0200b 	mov	r2, fp
  586a34:	ebfa250c 	bl	40fe6c <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep9_S_createEjjRKS2_>
  586a38:	e5992000 	ldr	r2, [r9]
  586a3c:	e3520000 	cmp	r2, #0	; 0x0
  586a40:	e1a03000 	mov	r3, r0
  586a44:	0280700c 	addeq	r7, r0, #12	; 0xc
  586a48:	1a000620 	bne	5882d0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3b18>
  586a4c:	e5832000 	str	r2, [r3]
  586a50:	e3a00000 	mov	r0, #0	; 0x0
  586a54:	e5830008 	str	r0, [r3, #8]
  586a58:	e1a0100b 	mov	r1, fp
  586a5c:	e7c70002 	strb	r0, [r7, r2]
  586a60:	e59d005c 	ldr	r0, [sp, #92]
  586a64:	e240000c 	sub	r0, r0, #12	; 0xc
  586a68:	ebf9f97c 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  586a6c:	e58d705c 	str	r7, [sp, #92]
  586a70:	e517000c 	ldr	r0, [r7, #-12]
  586a74:	e0870000 	add	r0, r7, r0
  586a78:	e59d3028 	ldr	r3, [sp, #40]
  586a7c:	e087b003 	add	fp, r7, r3
  586a80:	e3580001 	cmp	r8, #1	; 0x1
  586a84:	0a00043f 	beq	587b88 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x33d0>
  586a88:	e1a0100b 	mov	r1, fp
  586a8c:	e1a02008 	mov	r2, r8
  586a90:	ebf7a947 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  586a94:	e59d205c 	ldr	r2, [sp, #92]
  586a98:	e3a03000 	mov	r3, #0	; 0x0
  586a9c:	e242100c 	sub	r1, r2, #12	; 0xc
  586aa0:	e081000a 	add	r0, r1, sl
  586aa4:	e5813008 	str	r3, [r1, #8]
  586aa8:	e502a00c 	str	sl, [r2, #-12]
  586aac:	e5c0300c 	strb	r3, [r0, #12]
  586ab0:	e59d305c 	ldr	r3, [sp, #92]
  586ab4:	e243100c 	sub	r1, r3, #12	; 0xc
  586ab8:	e513200c 	ldr	r2, [r3, #-12]
  586abc:	e3720113 	cmn	r2, #-1073741820	; 0xc0000004
  586ac0:	0a000897 	beq	588d24 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x456c>
  586ac4:	e5910004 	ldr	r0, [r1, #4]
  586ac8:	e2827001 	add	r7, r2, #1	; 0x1
  586acc:	e1570000 	cmp	r7, r0
  586ad0:	8a000002 	bhi	586ae0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2328>
  586ad4:	e5911008 	ldr	r1, [r1, #8]
  586ad8:	e3510000 	cmp	r1, #0	; 0x0
  586adc:	da000554 	ble	588034 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x387c>
  586ae0:	e59dc024 	ldr	ip, [sp, #36]
  586ae4:	e153000c 	cmp	r3, ip
  586ae8:	8a00050b 	bhi	587f1c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3764>
  586aec:	e0832002 	add	r2, r3, r2
  586af0:	e152000c 	cmp	r2, ip
  586af4:	3a000508 	bcc	587f1c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3764>
  586af8:	e59de024 	ldr	lr, [sp, #36]
  586afc:	e1a01007 	mov	r1, r7
  586b00:	e59d001c 	ldr	r0, [sp, #28]
  586b04:	e063800e 	rsb	r8, r3, lr
  586b08:	ebfa255a 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  586b0c:	e59d305c 	ldr	r3, [sp, #92]
  586b10:	e0838008 	add	r8, r3, r8
  586b14:	e513200c 	ldr	r2, [r3, #-12]
  586b18:	e5d80000 	ldrb	r0, [r8]
  586b1c:	e2866001 	add	r6, r6, #1	; 0x1
  586b20:	e35600eb 	cmp	r6, #235	; 0xeb
  586b24:	e3a01000 	mov	r1, #0	; 0x0
  586b28:	e7c30002 	strb	r0, [r3, r2]
  586b2c:	e59d305c 	ldr	r3, [sp, #92]
  586b30:	e243200c 	sub	r2, r3, #12	; 0xc
  586b34:	e0820007 	add	r0, r2, r7
  586b38:	e5821008 	str	r1, [r2, #8]
  586b3c:	e503700c 	str	r7, [r3, #-12]
  586b40:	e5c0100c 	strb	r1, [r0, #12]
  586b44:	1affff2a 	bne	5867f4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x203c>
  586b48:	e59f6448 	ldr	r6, [pc, #1096]	; 586f98 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x27e0>
  586b4c:	e1a00005 	mov	r0, r5
  586b50:	e59f1444 	ldr	r1, [pc, #1092]	; 586f9c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x27e4>
  586b54:	e3e07000 	mvn	r7, #0	; 0x0
  586b58:	e08f6006 	add	r6, pc, r6
  586b5c:	e59d205c 	ldr	r2, [sp, #92]
  586b60:	e08f1001 	add	r1, pc, r1
  586b64:	e1a03006 	mov	r3, r6
  586b68:	ebf813ef 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  586b6c:	e59f342c 	ldr	r3, [pc, #1068]	; 586fa0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x27e8>
  586b70:	e59f242c 	ldr	r2, [pc, #1068]	; 586fa4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x27ec>
  586b74:	e28d1f52 	add	r1, sp, #328	; 0x148
  586b78:	e59d005c 	ldr	r0, [sp, #92]
  586b7c:	e3a09001 	mov	r9, #1	; 0x1
  586b80:	e58d3020 	str	r3, [sp, #32]
  586b84:	e240000c 	sub	r0, r0, #12	; 0xc
  586b88:	e58d2014 	str	r2, [sp, #20]
  586b8c:	ebf9f933 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  586b90:	e1a02005 	mov	r2, r5
  586b94:	e59f140c 	ldr	r1, [pc, #1036]	; 586fa8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x27f0>
  586b98:	e1a00005 	mov	r0, r5
  586b9c:	e5a2717c 	str	r7, [r2, #380]!
  586ba0:	e08f1001 	add	r1, pc, r1
  586ba4:	ebff6547 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  586ba8:	e1a01006 	mov	r1, r6
  586bac:	e28d2f56 	add	r2, sp, #344	; 0x158
  586bb0:	e59d001c 	ldr	r0, [sp, #28]
  586bb4:	ebf9b923 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  586bb8:	e59f13ec 	ldr	r1, [pc, #1004]	; 586fac <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x27f4>
  586bbc:	e1a02007 	mov	r2, r7
  586bc0:	e1a00004 	mov	r0, r4
  586bc4:	e08f1001 	add	r1, pc, r1
  586bc8:	ebf7a98f 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  586bcc:	e1a01004 	mov	r1, r4
  586bd0:	e59d001c 	ldr	r0, [sp, #28]
  586bd4:	eb003c9c 	bl	595e4c <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEpLEPKc>
  586bd8:	e59f13d0 	ldr	r1, [pc, #976]	; 586fb0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x27f8>
  586bdc:	e59d001c 	ldr	r0, [sp, #28]
  586be0:	e08f1001 	add	r1, pc, r1
  586be4:	eb003c98 	bl	595e4c <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEpLEPKc>
  586be8:	e59f13c4 	ldr	r1, [pc, #964]	; 586fb4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x27fc>
  586bec:	e59d001c 	ldr	r0, [sp, #28]
  586bf0:	e08f1001 	add	r1, pc, r1
  586bf4:	eb003c94 	bl	595e4c <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEpLEPKc>
  586bf8:	e59f13b8 	ldr	r1, [pc, #952]	; 586fb8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2800>
  586bfc:	e59d001c 	ldr	r0, [sp, #28]
  586c00:	e08f1001 	add	r1, pc, r1
  586c04:	eb003c90 	bl	595e4c <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEpLEPKc>
  586c08:	e59f33ac 	ldr	r3, [pc, #940]	; 586fbc <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2804>
  586c0c:	e59db044 	ldr	fp, [sp, #68]
  586c10:	e08f3003 	add	r3, pc, r3
  586c14:	e58d3018 	str	r3, [sp, #24]
  586c18:	e59f33a0 	ldr	r3, [pc, #928]	; 586fc0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2808>
  586c1c:	e58d5038 	str	r5, [sp, #56]
  586c20:	e08f3003 	add	r3, pc, r3
  586c24:	e58d3028 	str	r3, [sp, #40]
  586c28:	e59f3394 	ldr	r3, [pc, #916]	; 586fc4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x280c>
  586c2c:	e08f3003 	add	r3, pc, r3
  586c30:	e58d3034 	str	r3, [sp, #52]
  586c34:	e59f338c 	ldr	r3, [pc, #908]	; 586fc8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2810>
  586c38:	e08f3003 	add	r3, pc, r3
  586c3c:	e58d3030 	str	r3, [sp, #48]
  586c40:	e59dc014 	ldr	ip, [sp, #20]
  586c44:	e1a02009 	mov	r2, r9
  586c48:	e1a00004 	mov	r0, r4
  586c4c:	e08f100c 	add	r1, pc, ip
  586c50:	ebf7a96d 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  586c54:	e1a00004 	mov	r0, r4
  586c58:	ebf7a641 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  586c5c:	e2506000 	subs	r6, r0, #0	; 0x0
  586c60:	0a000026 	beq	586d00 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2548>
  586c64:	e59d505c 	ldr	r5, [sp, #92]
  586c68:	e30f2ffc 	movw	r2, #65532	; 0xfffc
  586c6c:	e3432fff 	movt	r2, #16383	; 0x3fff
  586c70:	e245800c 	sub	r8, r5, #12	; 0xc
  586c74:	e515300c 	ldr	r3, [r5, #-12]
  586c78:	e0632002 	rsb	r2, r3, r2
  586c7c:	e1520006 	cmp	r2, r6
  586c80:	3a000824 	bcc	588d18 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x4560>
  586c84:	e5981004 	ldr	r1, [r8, #4]
  586c88:	e0867003 	add	r7, r6, r3
  586c8c:	e1570001 	cmp	r7, r1
  586c90:	8a000002 	bhi	586ca0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x24e8>
  586c94:	e5982008 	ldr	r2, [r8, #8]
  586c98:	e3520000 	cmp	r2, #0	; 0x0
  586c9c:	da00045e 	ble	587e1c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3664>
  586ca0:	e1550004 	cmp	r5, r4
  586ca4:	8a000445 	bhi	587dc0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3608>
  586ca8:	e0852003 	add	r2, r5, r3
  586cac:	e1540002 	cmp	r4, r2
  586cb0:	8a000442 	bhi	587dc0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3608>
  586cb4:	e1a01007 	mov	r1, r7
  586cb8:	e59d001c 	ldr	r0, [sp, #28]
  586cbc:	ebfa24ed 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  586cc0:	e0651004 	rsb	r1, r5, r4
  586cc4:	e59d505c 	ldr	r5, [sp, #92]
  586cc8:	e0851001 	add	r1, r5, r1
  586ccc:	e515300c 	ldr	r3, [r5, #-12]
  586cd0:	e3560001 	cmp	r6, #1	; 0x1
  586cd4:	e0850003 	add	r0, r5, r3
  586cd8:	0a0003ad 	beq	587b94 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x33dc>
  586cdc:	e1a02006 	mov	r2, r6
  586ce0:	ebf7a8b3 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  586ce4:	e59d205c 	ldr	r2, [sp, #92]
  586ce8:	e3a03000 	mov	r3, #0	; 0x0
  586cec:	e242100c 	sub	r1, r2, #12	; 0xc
  586cf0:	e0810007 	add	r0, r1, r7
  586cf4:	e5813008 	str	r3, [r1, #8]
  586cf8:	e502700c 	str	r7, [r2, #-12]
  586cfc:	e5c0300c 	strb	r3, [r0, #12]
  586d00:	e59d505c 	ldr	r5, [sp, #92]
  586d04:	e245700c 	sub	r7, r5, #12	; 0xc
  586d08:	e515000c 	ldr	r0, [r5, #-12]
  586d0c:	e3700113 	cmn	r0, #-1073741820	; 0xc0000004
  586d10:	0a0007fa 	beq	588d00 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x4548>
  586d14:	e5971004 	ldr	r1, [r7, #4]
  586d18:	e2806001 	add	r6, r0, #1	; 0x1
  586d1c:	e1560001 	cmp	r6, r1
  586d20:	8a000003 	bhi	586d34 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x257c>
  586d24:	e5973008 	ldr	r3, [r7, #8]
  586d28:	e3530000 	cmp	r3, #0	; 0x0
  586d2c:	d59d3030 	ldrle	r3, [sp, #48]
  586d30:	da00000d 	ble	586d6c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x25b4>
  586d34:	e59de018 	ldr	lr, [sp, #24]
  586d38:	e155000e 	cmp	r5, lr
  586d3c:	8a000485 	bhi	587f58 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x37a0>
  586d40:	e0853000 	add	r3, r5, r0
  586d44:	e153000e 	cmp	r3, lr
  586d48:	3a000482 	bcc	587f58 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x37a0>
  586d4c:	e59d001c 	ldr	r0, [sp, #28]
  586d50:	e1a01006 	mov	r1, r6
  586d54:	ebfa24c7 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  586d58:	e59d1018 	ldr	r1, [sp, #24]
  586d5c:	e0653001 	rsb	r3, r5, r1
  586d60:	e59d505c 	ldr	r5, [sp, #92]
  586d64:	e0853003 	add	r3, r5, r3
  586d68:	e515000c 	ldr	r0, [r5, #-12]
  586d6c:	e5d32000 	ldrb	r2, [r3]
  586d70:	e3a03000 	mov	r3, #0	; 0x0
  586d74:	e7c52000 	strb	r2, [r5, r0]
  586d78:	e59d205c 	ldr	r2, [sp, #92]
  586d7c:	e242100c 	sub	r1, r2, #12	; 0xc
  586d80:	e0810006 	add	r0, r1, r6
  586d84:	e5813008 	str	r3, [r1, #8]
  586d88:	e502600c 	str	r6, [r2, #-12]
  586d8c:	e5c0300c 	strb	r3, [r0, #12]
  586d90:	e5bba004 	ldr	sl, [fp, #4]!
  586d94:	e1a0000a 	mov	r0, sl
  586d98:	ebf7a5f1 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  586d9c:	e2506000 	subs	r6, r0, #0	; 0x0
  586da0:	0a00003c 	beq	586e98 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x26e0>
  586da4:	e59d505c 	ldr	r5, [sp, #92]
  586da8:	e30f2ffc 	movw	r2, #65532	; 0xfffc
  586dac:	e3432fff 	movt	r2, #16383	; 0x3fff
  586db0:	e245800c 	sub	r8, r5, #12	; 0xc
  586db4:	e515300c 	ldr	r3, [r5, #-12]
  586db8:	e0632002 	rsb	r2, r3, r2
  586dbc:	e1520006 	cmp	r2, r6
  586dc0:	3a0007cb 	bcc	588cf4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x453c>
  586dc4:	e5981004 	ldr	r1, [r8, #4]
  586dc8:	e0867003 	add	r7, r6, r3
  586dcc:	e1570001 	cmp	r7, r1
  586dd0:	8a000003 	bhi	586de4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x262c>
  586dd4:	e5982008 	ldr	r2, [r8, #8]
  586dd8:	e3520000 	cmp	r2, #0	; 0x0
  586ddc:	d0850003 	addle	r0, r5, r3
  586de0:	da000020 	ble	586e68 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x26b0>
  586de4:	e15a0005 	cmp	sl, r5
  586de8:	3a000472 	bcc	587fb8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3800>
  586dec:	e0850003 	add	r0, r5, r3
  586df0:	e15a0000 	cmp	sl, r0
  586df4:	8a00046f 	bhi	587fb8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3800>
  586df8:	e1570001 	cmp	r7, r1
  586dfc:	e065a00a 	rsb	sl, r5, sl
  586e00:	e58da024 	str	sl, [sp, #36]
  586e04:	0a000520 	beq	58828c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3ad4>
  586e08:	e28daf4d 	add	sl, sp, #308	; 0x134
  586e0c:	e1570003 	cmp	r7, r3
  586e10:	21a00007 	movcs	r0, r7
  586e14:	31a00003 	movcc	r0, r3
  586e18:	e1a0200a 	mov	r2, sl
  586e1c:	ebfa2412 	bl	40fe6c <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep9_S_createEjjRKS2_>
  586e20:	e5982000 	ldr	r2, [r8]
  586e24:	e3520000 	cmp	r2, #0	; 0x0
  586e28:	e1a03000 	mov	r3, r0
  586e2c:	0280500c 	addeq	r5, r0, #12	; 0xc
  586e30:	1a000552 	bne	588380 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3bc8>
  586e34:	e5832000 	str	r2, [r3]
  586e38:	e3a00000 	mov	r0, #0	; 0x0
  586e3c:	e5830008 	str	r0, [r3, #8]
  586e40:	e1a0100a 	mov	r1, sl
  586e44:	e7c50002 	strb	r0, [r5, r2]
  586e48:	e59d005c 	ldr	r0, [sp, #92]
  586e4c:	e240000c 	sub	r0, r0, #12	; 0xc
  586e50:	ebf9f882 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  586e54:	e58d505c 	str	r5, [sp, #92]
  586e58:	e515000c 	ldr	r0, [r5, #-12]
  586e5c:	e0850000 	add	r0, r5, r0
  586e60:	e59d1024 	ldr	r1, [sp, #36]
  586e64:	e085a001 	add	sl, r5, r1
  586e68:	e3560001 	cmp	r6, #1	; 0x1
  586e6c:	0a00034b 	beq	587ba0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x33e8>
  586e70:	e1a0100a 	mov	r1, sl
  586e74:	e1a02006 	mov	r2, r6
  586e78:	ebf7a84d 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  586e7c:	e59d205c 	ldr	r2, [sp, #92]
  586e80:	e3a03000 	mov	r3, #0	; 0x0
  586e84:	e242100c 	sub	r1, r2, #12	; 0xc
  586e88:	e0810007 	add	r0, r1, r7
  586e8c:	e5813008 	str	r3, [r1, #8]
  586e90:	e502700c 	str	r7, [r2, #-12]
  586e94:	e5c0300c 	strb	r3, [r0, #12]
  586e98:	e59d505c 	ldr	r5, [sp, #92]
  586e9c:	e245600c 	sub	r6, r5, #12	; 0xc
  586ea0:	e515000c 	ldr	r0, [r5, #-12]
  586ea4:	e3700113 	cmn	r0, #-1073741820	; 0xc0000004
  586ea8:	0a000797 	beq	588d0c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x4554>
  586eac:	e5961004 	ldr	r1, [r6, #4]
  586eb0:	e2807001 	add	r7, r0, #1	; 0x1
  586eb4:	e1570001 	cmp	r7, r1
  586eb8:	8a000002 	bhi	586ec8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2710>
  586ebc:	e5963008 	ldr	r3, [r6, #8]
  586ec0:	e3530000 	cmp	r3, #0	; 0x0
  586ec4:	da00045d 	ble	588040 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3888>
  586ec8:	e59d3020 	ldr	r3, [sp, #32]
  586ecc:	e08f2003 	add	r2, pc, r3
  586ed0:	e1550002 	cmp	r5, r2
  586ed4:	8a00043e 	bhi	587fd4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x381c>
  586ed8:	e0853000 	add	r3, r5, r0
  586edc:	e1530002 	cmp	r3, r2
  586ee0:	3a00043b 	bcc	587fd4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x381c>
  586ee4:	e1570001 	cmp	r7, r1
  586ee8:	e0652002 	rsb	r2, r5, r2
  586eec:	e58d2024 	str	r2, [sp, #36]
  586ef0:	0a0004f2 	beq	5882c0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3b08>
  586ef4:	e28daf4d 	add	sl, sp, #308	; 0x134
  586ef8:	e1570000 	cmp	r7, r0
  586efc:	21a00007 	movcs	r0, r7
  586f00:	e1a0200a 	mov	r2, sl
  586f04:	ebfa23d8 	bl	40fe6c <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep9_S_createEjjRKS2_>
  586f08:	e5962000 	ldr	r2, [r6]
  586f0c:	e3520000 	cmp	r2, #0	; 0x0
  586f10:	e1a08000 	mov	r8, r0
  586f14:	0280500c 	addeq	r5, r0, #12	; 0xc
  586f18:	1a000510 	bne	588360 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3ba8>
  586f1c:	ea000083 	b	587130 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2978>
  586f20:	007cb6c0 	.word	0x007cb6c0
  586f24:	007c924c 	.word	0x007c924c
  586f28:	007c9244 	.word	0x007c9244
  586f2c:	00821a90 	.word	0x00821a90
  586f30:	00821a84 	.word	0x00821a84
  586f34:	00821a78 	.word	0x00821a78
  586f38:	00821a6c 	.word	0x00821a6c
  586f3c:	007ee1f4 	.word	0x007ee1f4
  586f40:	007c8e94 	.word	0x007c8e94
  586f44:	007c99d0 	.word	0x007c99d0
  586f48:	007cb2b0 	.word	0x007cb2b0
  586f4c:	007c8e74 	.word	0x007c8e74
  586f50:	007cda08 	.word	0x007cda08
  586f54:	00821690 	.word	0x00821690
  586f58:	00821684 	.word	0x00821684
  586f5c:	00821678 	.word	0x00821678
  586f60:	0082166c 	.word	0x0082166c
  586f64:	007edddc 	.word	0x007edddc
  586f68:	007cd644 	.word	0x007cd644
  586f6c:	007c99bc 	.word	0x007c99bc
  586f70:	007c9570 	.word	0x007c9570
  586f74:	007c8a68 	.word	0x007c8a68
  586f78:	007c8a64 	.word	0x007c8a64
  586f7c:	007c8a64 	.word	0x007c8a64
  586f80:	007c8a5c 	.word	0x007c8a5c
  586f84:	007c8a44 	.word	0x007c8a44
  586f88:	00821234 	.word	0x00821234
  586f8c:	00821228 	.word	0x00821228
  586f90:	0082121c 	.word	0x0082121c
  586f94:	007cb104 	.word	0x007cb104
  586f98:	007ed98c 	.word	0x007ed98c
  586f9c:	007c8690 	.word	0x007c8690
  586fa0:	007caa24 	.word	0x007caa24
  586fa4:	007c9130 	.word	0x007c9130
  586fa8:	007c865c 	.word	0x007c865c
  586fac:	007c91b8 	.word	0x007c91b8
  586fb0:	00820e1c 	.word	0x00820e1c
  586fb4:	007c8618 	.word	0x007c8618
  586fb8:	007cacf0 	.word	0x007cacf0
  586fbc:	00820dec 	.word	0x00820dec
  586fc0:	00820ddc 	.word	0x00820ddc
  586fc4:	00820dd0 	.word	0x00820dd0
  586fc8:	00820dc4 	.word	0x00820dc4
  586fcc:	007ed340 	.word	0x007ed340
  586fd0:	007c8048 	.word	0x007c8048
  586fd4:	007c803c 	.word	0x007c803c
  586fd8:	007c8034 	.word	0x007c8034
  586fdc:	007c8030 	.word	0x007c8030
  586fe0:	007c801c 	.word	0x007c801c
  586fe4:	007c7fe4 	.word	0x007c7fe4
  586fe8:	007a426c 	.word	0x007a426c
  586fec:	007c7fbc 	.word	0x007c7fbc
  586ff0:	007c7f88 	.word	0x007c7f88
  586ff4:	007cc948 	.word	0x007cc948
  586ff8:	00002d50 	.word	0x00002d50
  586ffc:	00000d30 	.word	0x00000d30
  587000:	000005f8 	.word	0x000005f8
  587004:	00000f28 	.word	0x00000f28
  587008:	007c7e58 	.word	0x007c7e58
  58700c:	007ed0d8 	.word	0x007ed0d8
  587010:	007c7e3c 	.word	0x007c7e3c
  587014:	007c7e48 	.word	0x007c7e48
  587018:	007c7e3c 	.word	0x007c7e3c
  58701c:	007c7e30 	.word	0x007c7e30
  587020:	007c7014 	.word	0x007c7014
  587024:	007c684c 	.word	0x007c684c
  587028:	007c704c 	.word	0x007c704c
  58702c:	007c6c8c 	.word	0x007c6c8c
  587030:	007c7dcc 	.word	0x007c7dcc
  587034:	007c6c60 	.word	0x007c6c60
  587038:	007c7e50 	.word	0x007c7e50
  58703c:	007c6c58 	.word	0x007c6c58
  587040:	007c7e2c 	.word	0x007c7e2c
  587044:	007c6c50 	.word	0x007c6c50
  587048:	007c79f8 	.word	0x007c79f8
  58704c:	007c7d70 	.word	0x007c7d70
  587050:	007c7d68 	.word	0x007c7d68
  587054:	007c7ddc 	.word	0x007c7ddc
  587058:	007c6e9c 	.word	0x007c6e9c
  58705c:	007c7384 	.word	0x007c7384
  587060:	007c6e6c 	.word	0x007c6e6c
  587064:	007c648c 	.word	0x007c648c
  587068:	007c7e50 	.word	0x007c7e50
  58706c:	007c7dac 	.word	0x007c7dac
  587070:	007c6f20 	.word	0x007c6f20
  587074:	007c6d80 	.word	0x007c6d80
  587078:	007c7d5c 	.word	0x007c7d5c
  58707c:	007c6d88 	.word	0x007c6d88
  587080:	007c7c98 	.word	0x007c7c98
  587084:	007c6d34 	.word	0x007c6d34
  587088:	007c7d1c 	.word	0x007c7d1c
  58708c:	007c6d3c 	.word	0x007c6d3c
  587090:	007c6e20 	.word	0x007c6e20
  587094:	007c6d24 	.word	0x007c6d24
  587098:	007c7ce4 	.word	0x007c7ce4
  58709c:	007c68c0 	.word	0x007c68c0
  5870a0:	007c68d0 	.word	0x007c68d0
  5870a4:	007c68f0 	.word	0x007c68f0
  5870a8:	007c7cbc 	.word	0x007c7cbc
  5870ac:	007c6880 	.word	0x007c6880
  5870b0:	007c6898 	.word	0x007c6898
  5870b4:	007c7c98 	.word	0x007c7c98
  5870b8:	007c68ac 	.word	0x007c68ac
  5870bc:	007c68b0 	.word	0x007c68b0
  5870c0:	007c6c94 	.word	0x007c6c94
  5870c4:	007c6ce4 	.word	0x007c6ce4
  5870c8:	007c7c84 	.word	0x007c7c84
  5870cc:	007c6aac 	.word	0x007c6aac
  5870d0:	007c7b08 	.word	0x007c7b08
  5870d4:	007c7b00 	.word	0x007c7b00
  5870d8:	007c7afc 	.word	0x007c7afc
  5870dc:	007c7af4 	.word	0x007c7af4
  5870e0:	007c66a0 	.word	0x007c66a0
  5870e4:	007c64a4 	.word	0x007c64a4
  5870e8:	007c647c 	.word	0x007c647c
  5870ec:	007c69e8 	.word	0x007c69e8
  5870f0:	007c7a68 	.word	0x007c7a68
  5870f4:	007c7a60 	.word	0x007c7a60
  5870f8:	007c73c8 	.word	0x007c73c8
  5870fc:	007c7a5c 	.word	0x007c7a5c
  587100:	007c0518 	.word	0x007c0518
  587104:	007c9780 	.word	0x007c9780
  587108:	007c9c40 	.word	0x007c9c40
  58710c:	00000000 	.word	0x00000000
  587110:	007c9b3c 	.word	0x007c9b3c
  587114:	007c9a1c 	.word	0x007c9a1c
  587118:	007c9904 	.word	0x007c9904
  58711c:	007c98f0 	.word	0x007c98f0
  587120:	007c98e0 	.word	0x007c98e0
  587124:	007c98d0 	.word	0x007c98d0
  587128:	007c98b8 	.word	0x007c98b8
  58712c:	007c98a8 	.word	0x007c98a8
  587130:	e3a03000 	mov	r3, #0	; 0x0
  587134:	e5882000 	str	r2, [r8]
  587138:	e5883008 	str	r3, [r8, #8]
  58713c:	e1a0100a 	mov	r1, sl
  587140:	e7c53002 	strb	r3, [r5, r2]
  587144:	e59d005c 	ldr	r0, [sp, #92]
  587148:	e240000c 	sub	r0, r0, #12	; 0xc
  58714c:	ebf9f7c3 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  587150:	e58d505c 	str	r5, [sp, #92]
  587154:	e515300c 	ldr	r3, [r5, #-12]
  587158:	e0853003 	add	r3, r5, r3
  58715c:	e59dc024 	ldr	ip, [sp, #36]
  587160:	e085500c 	add	r5, r5, ip
  587164:	e5d52000 	ldrb	r2, [r5]
  587168:	e2899001 	add	r9, r9, #1	; 0x1
  58716c:	e35900eb 	cmp	r9, #235	; 0xeb
  587170:	e3a06000 	mov	r6, #0	; 0x0
  587174:	e5c32000 	strb	r2, [r3]
  587178:	e59d305c 	ldr	r3, [sp, #92]
  58717c:	e243200c 	sub	r2, r3, #12	; 0xc
  587180:	e0821007 	add	r1, r2, r7
  587184:	e5826008 	str	r6, [r2, #8]
  587188:	e503700c 	str	r7, [r3, #-12]
  58718c:	e5c1600c 	strb	r6, [r1, #12]
  587190:	1afffeaa 	bne	586c40 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2488>
  587194:	e51f41d0 	ldr	r4, [pc, #-464]	; 586fcc <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2814>
  587198:	ed1f8a25 	flds	s16, [pc, #-148]
  58719c:	e59d5038 	ldr	r5, [sp, #56]
  5871a0:	e51f11d8 	ldr	r1, [pc, #-472]	; 586fd0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2818>
  5871a4:	e08f4004 	add	r4, pc, r4
  5871a8:	e1a03004 	mov	r3, r4
  5871ac:	e59d205c 	ldr	r2, [sp, #92]
  5871b0:	e1a00005 	mov	r0, r5
  5871b4:	e08f1001 	add	r1, pc, r1
  5871b8:	ebf8125b 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  5871bc:	e59d005c 	ldr	r0, [sp, #92]
  5871c0:	e28d1f51 	add	r1, sp, #324	; 0x144
  5871c4:	e51f71f8 	ldr	r7, [pc, #-504]	; 586fd4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x281c>
  5871c8:	e240000c 	sub	r0, r0, #12	; 0xc
  5871cc:	e51fa1fc 	ldr	sl, [pc, #-508]	; 586fd8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2820>
  5871d0:	ebf9f7a2 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5871d4:	e51f1200 	ldr	r1, [pc, #-512]	; 586fdc <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2824>
  5871d8:	e1a00005 	mov	r0, r5
  5871dc:	e59d202c 	ldr	r2, [sp, #44]
  5871e0:	e08f1001 	add	r1, pc, r1
  5871e4:	e08f7007 	add	r7, pc, r7
  5871e8:	ebf811b6 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  5871ec:	e1a02005 	mov	r2, r5
  5871f0:	ee18ea10 	fmrs	lr, s16
  5871f4:	e08fa00a 	add	sl, pc, sl
  5871f8:	e5a2e154 	str	lr, [r2, #340]!
  5871fc:	e1a01007 	mov	r1, r7
  587200:	e1a00005 	mov	r0, r5
  587204:	e51f822c 	ldr	r8, [pc, #-556]	; 586fe0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2828>
  587208:	ebf8117b 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  58720c:	e1a01007 	mov	r1, r7
  587210:	e1a0200a 	mov	r2, sl
  587214:	e1a00005 	mov	r0, r5
  587218:	e1a03004 	mov	r3, r4
  58721c:	e08f8008 	add	r8, pc, r8
  587220:	ebf81241 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  587224:	e1a02005 	mov	r2, r5
  587228:	e1a01008 	mov	r1, r8
  58722c:	ee183a10 	fmrs	r3, s16
  587230:	e1a00005 	mov	r0, r5
  587234:	e5a23158 	str	r3, [r2, #344]!
  587238:	ebf8116f 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  58723c:	e1a01008 	mov	r1, r8
  587240:	e1a0200a 	mov	r2, sl
  587244:	e1a03004 	mov	r3, r4
  587248:	e1a00005 	mov	r0, r5
  58724c:	e51f8270 	ldr	r8, [pc, #-624]	; 586fe4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x282c>
  587250:	ebf81235 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  587254:	e51f7274 	ldr	r7, [pc, #-628]	; 586fe8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2830>
  587258:	e1a02005 	mov	r2, r5
  58725c:	e08f8008 	add	r8, pc, r8
  587260:	ee18ca10 	fmrs	ip, s16
  587264:	e08f7007 	add	r7, pc, r7
  587268:	e5a2c15c 	str	ip, [r2, #348]!
  58726c:	e1a01008 	mov	r1, r8
  587270:	e1a00005 	mov	r0, r5
  587274:	e51fa290 	ldr	sl, [pc, #-656]	; 586fec <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2834>
  587278:	ebf8115f 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  58727c:	e1a01008 	mov	r1, r8
  587280:	e1a03004 	mov	r3, r4
  587284:	e1a00005 	mov	r0, r5
  587288:	e1a02007 	mov	r2, r7
  58728c:	e08fa00a 	add	sl, pc, sl
  587290:	ebf81225 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  587294:	e1a02005 	mov	r2, r5
  587298:	ee18ea10 	fmrs	lr, s16
  58729c:	e1a00005 	mov	r0, r5
  5872a0:	e5a2e160 	str	lr, [r2, #352]!
  5872a4:	e1a0100a 	mov	r1, sl
  5872a8:	ebf81153 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  5872ac:	e51f82c4 	ldr	r8, [pc, #-708]	; 586ff0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2838>
  5872b0:	e1a03004 	mov	r3, r4
  5872b4:	e1a00005 	mov	r0, r5
  5872b8:	e1a0100a 	mov	r1, sl
  5872bc:	e1a02007 	mov	r2, r7
  5872c0:	ebf81219 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  5872c4:	e1a02005 	mov	r2, r5
  5872c8:	e08f8008 	add	r8, pc, r8
  5872cc:	e1a00005 	mov	r0, r5
  5872d0:	ee181a10 	fmrs	r1, s16
  5872d4:	e5a21164 	str	r1, [r2, #356]!
  5872d8:	e1a01008 	mov	r1, r8
  5872dc:	ebf81146 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  5872e0:	e1a02007 	mov	r2, r7
  5872e4:	e1a00005 	mov	r0, r5
  5872e8:	e1a01008 	mov	r1, r8
  5872ec:	e1a03004 	mov	r3, r4
  5872f0:	ebf8120d 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  5872f4:	e595303c 	ldr	r3, [r5, #60]
  5872f8:	e51f130c 	ldr	r1, [pc, #-780]	; 586ff4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x283c>
  5872fc:	e1a00005 	mov	r0, r5
  587300:	e593301c 	ldr	r3, [r3, #28]
  587304:	e08f1001 	add	r1, pc, r1
  587308:	e585303c 	str	r3, [r5, #60]
  58730c:	e593301c 	ldr	r3, [r3, #28]
  587310:	e585303c 	str	r3, [r5, #60]
  587314:	ebff63ba 	bl	560204 <_ZN3glf8debugger9Tweakable9PushGroupEPKc>
  587318:	e5953064 	ldr	r3, [r5, #100]
  58731c:	e1a00003 	mov	r0, r3
  587320:	e5933000 	ldr	r3, [r3]
  587324:	e1a0e00f 	mov	lr, pc
  587328:	e593f17c 	ldr	pc, [r3, #380]
  58732c:	ebfb1cdc 	bl	44e6a4 <_ZNK12AIController11getBehaviorEv>
  587330:	e59d203c 	ldr	r2, [sp, #60]
  587334:	e51f3344 	ldr	r3, [pc, #-836]	; 586ff8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2840>
  587338:	e7923003 	ldr	r3, [r2, r3]
  58733c:	e5933000 	ldr	r3, [r3]
  587340:	e1530000 	cmp	r3, r0
  587344:	05856168 	streq	r6, [r5, #360]
  587348:	0a000028 	beq	5873f0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2c38>
  58734c:	e5953064 	ldr	r3, [r5, #100]
  587350:	e1a00003 	mov	r0, r3
  587354:	e5933000 	ldr	r3, [r3]
  587358:	e1a0e00f 	mov	lr, pc
  58735c:	e593f17c 	ldr	pc, [r3, #380]
  587360:	ebfb1ccf 	bl	44e6a4 <_ZNK12AIController11getBehaviorEv>
  587364:	e59dc03c 	ldr	ip, [sp, #60]
  587368:	e51f3374 	ldr	r3, [pc, #-884]	; 586ffc <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2844>
  58736c:	e79c3003 	ldr	r3, [ip, r3]
  587370:	e5933000 	ldr	r3, [r3]
  587374:	e1530000 	cmp	r3, r0
  587378:	03a03001 	moveq	r3, #1	; 0x1
  58737c:	05853168 	streq	r3, [r5, #360]
  587380:	0a00001a 	beq	5873f0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2c38>
  587384:	e5953064 	ldr	r3, [r5, #100]
  587388:	e1a00003 	mov	r0, r3
  58738c:	e5933000 	ldr	r3, [r3]
  587390:	e1a0e00f 	mov	lr, pc
  587394:	e593f17c 	ldr	pc, [r3, #380]
  587398:	ebfb1cc1 	bl	44e6a4 <_ZNK12AIController11getBehaviorEv>
  58739c:	e59de03c 	ldr	lr, [sp, #60]
  5873a0:	e51f33a8 	ldr	r3, [pc, #-936]	; 587000 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2848>
  5873a4:	e79e3003 	ldr	r3, [lr, r3]
  5873a8:	e5933000 	ldr	r3, [r3]
  5873ac:	e1530000 	cmp	r3, r0
  5873b0:	03a03002 	moveq	r3, #2	; 0x2
  5873b4:	05853168 	streq	r3, [r5, #360]
  5873b8:	0a00000c 	beq	5873f0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2c38>
  5873bc:	e5953064 	ldr	r3, [r5, #100]
  5873c0:	e1a00003 	mov	r0, r3
  5873c4:	e5933000 	ldr	r3, [r3]
  5873c8:	e1a0e00f 	mov	lr, pc
  5873cc:	e593f17c 	ldr	pc, [r3, #380]
  5873d0:	ebfb1cb3 	bl	44e6a4 <_ZNK12AIController11getBehaviorEv>
  5873d4:	e59d103c 	ldr	r1, [sp, #60]
  5873d8:	e51f33dc 	ldr	r3, [pc, #-988]	; 587004 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x284c>
  5873dc:	e7913003 	ldr	r3, [r1, r3]
  5873e0:	e5933000 	ldr	r3, [r3]
  5873e4:	e1530000 	cmp	r3, r0
  5873e8:	03a03003 	moveq	r3, #3	; 0x3
  5873ec:	05853168 	streq	r3, [r5, #360]
  5873f0:	e51f63f0 	ldr	r6, [pc, #-1008]	; 587008 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2850>
  5873f4:	e1a00005 	mov	r0, r5
  5873f8:	e2852f5a 	add	r2, r5, #360	; 0x168
  5873fc:	e51f43f8 	ldr	r4, [pc, #-1016]	; 58700c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2854>
  587400:	e08f6006 	add	r6, pc, r6
  587404:	e285bc01 	add	fp, r5, #256	; 0x100
  587408:	e1a01006 	mov	r1, r6
  58740c:	e08f4004 	add	r4, pc, r4
  587410:	ebff632c 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  587414:	e51f240c 	ldr	r2, [pc, #-1036]	; 587010 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2858>
  587418:	e1a01006 	mov	r1, r6
  58741c:	e1a03004 	mov	r3, r4
  587420:	e08f2002 	add	r2, pc, r2
  587424:	e1a00005 	mov	r0, r5
  587428:	ebf811bf 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  58742c:	e51f1420 	ldr	r1, [pc, #-1056]	; 587014 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x285c>
  587430:	e59d3040 	ldr	r3, [sp, #64]
  587434:	e1a00005 	mov	r0, r5
  587438:	e59d202c 	ldr	r2, [sp, #44]
  58743c:	e08f1001 	add	r1, pc, r1
  587440:	e2836e8f 	add	r6, r3, #2288	; 0x8f0
  587444:	ebf8111f 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  587448:	e5952064 	ldr	r2, [r5, #100]
  58744c:	e1a00005 	mov	r0, r5
  587450:	e51f1440 	ldr	r1, [pc, #-1088]	; 587018 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2860>
  587454:	e59dc040 	ldr	ip, [sp, #64]
  587458:	e2822e75 	add	r2, r2, #1872	; 0x750
  58745c:	e2822004 	add	r2, r2, #4	; 0x4
  587460:	e08f1001 	add	r1, pc, r1
  587464:	e28cce61 	add	ip, ip, #1552	; 0x610
  587468:	e58dc048 	str	ip, [sp, #72]
  58746c:	ebf81148 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  587470:	e51f145c 	ldr	r1, [pc, #-1116]	; 58701c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2864>
  587474:	e59de040 	ldr	lr, [sp, #64]
  587478:	e1a00005 	mov	r0, r5
  58747c:	e59d2040 	ldr	r2, [sp, #64]
  587480:	e08f1001 	add	r1, pc, r1
  587484:	e28eec09 	add	lr, lr, #2304	; 0x900
  587488:	e58de04c 	str	lr, [sp, #76]
  58748c:	e2822e62 	add	r2, r2, #1568	; 0x620
  587490:	e58d2050 	str	r2, [sp, #80]
  587494:	ebff635a 	bl	560204 <_ZN3glf8debugger9Tweakable9PushGroupEPKc>
  587498:	e51f1480 	ldr	r1, [pc, #-1152]	; 587020 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2868>
  58749c:	e28b2001 	add	r2, fp, #1	; 0x1
  5874a0:	e1a00005 	mov	r0, r5
  5874a4:	e08f1001 	add	r1, pc, r1
  5874a8:	e51f848c 	ldr	r8, [pc, #-1164]	; 587024 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x286c>
  5874ac:	ebf81138 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  5874b0:	e51f1490 	ldr	r1, [pc, #-1168]	; 587028 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2870>
  5874b4:	e2852f41 	add	r2, r5, #260	; 0x104
  5874b8:	e1a00005 	mov	r0, r5
  5874bc:	e08f1001 	add	r1, pc, r1
  5874c0:	e2822003 	add	r2, r2, #3	; 0x3
  5874c4:	ebf81132 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  5874c8:	e51f14a4 	ldr	r1, [pc, #-1188]	; 58702c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2874>
  5874cc:	e2862004 	add	r2, r6, #4	; 0x4
  5874d0:	e1a00005 	mov	r0, r5
  5874d4:	e08f1001 	add	r1, pc, r1
  5874d8:	e08f8008 	add	r8, pc, r8
  5874dc:	ebf8112c 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  5874e0:	e51f14b8 	ldr	r1, [pc, #-1208]	; 587030 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2878>
  5874e4:	e59d3040 	ldr	r3, [sp, #64]
  5874e8:	e2862005 	add	r2, r6, #5	; 0x5
  5874ec:	e1a00005 	mov	r0, r5
  5874f0:	e08f1001 	add	r1, pc, r1
  5874f4:	e2833e77 	add	r3, r3, #1904	; 0x770
  5874f8:	e58d3044 	str	r3, [sp, #68]
  5874fc:	ebf81124 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  587500:	e51f14d4 	ldr	r1, [pc, #-1236]	; 587034 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x287c>
  587504:	e2862006 	add	r2, r6, #6	; 0x6
  587508:	e1a00005 	mov	r0, r5
  58750c:	e08f1001 	add	r1, pc, r1
  587510:	e51fa4e0 	ldr	sl, [pc, #-1248]	; 587038 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2880>
  587514:	ebf8111e 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  587518:	e51f14e4 	ldr	r1, [pc, #-1252]	; 58703c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2884>
  58751c:	e2862007 	add	r2, r6, #7	; 0x7
  587520:	e1a00005 	mov	r0, r5
  587524:	e08f1001 	add	r1, pc, r1
  587528:	e08fa00a 	add	sl, pc, sl
  58752c:	ebf81118 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  587530:	e51fc4f8 	ldr	ip, [pc, #-1272]	; 587040 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2888>
  587534:	e51f14f8 	ldr	r1, [pc, #-1272]	; 587044 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x288c>
  587538:	e2862008 	add	r2, r6, #8	; 0x8
  58753c:	e1a00005 	mov	r0, r5
  587540:	e51f7500 	ldr	r7, [pc, #-1280]	; 587048 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2890>
  587544:	e08f1001 	add	r1, pc, r1
  587548:	e58dc014 	str	ip, [sp, #20]
  58754c:	ebf81110 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  587550:	e51f150c 	ldr	r1, [pc, #-1292]	; 58704c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2894>
  587554:	e2862009 	add	r2, r6, #9	; 0x9
  587558:	e1a00005 	mov	r0, r5
  58755c:	e08f1001 	add	r1, pc, r1
  587560:	e08f7007 	add	r7, pc, r7
  587564:	ebf8110a 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  587568:	e51f1520 	ldr	r1, [pc, #-1312]	; 587050 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2898>
  58756c:	e59de014 	ldr	lr, [sp, #20]
  587570:	e286200a 	add	r2, r6, #10	; 0xa
  587574:	e1a00005 	mov	r0, r5
  587578:	e08f1001 	add	r1, pc, r1
  58757c:	e08fe00e 	add	lr, pc, lr
  587580:	e58de014 	str	lr, [sp, #20]
  587584:	ebf81102 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  587588:	e51f353c 	ldr	r3, [pc, #-1340]	; 587054 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x289c>
  58758c:	e51f153c 	ldr	r1, [pc, #-1340]	; 587058 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x28a0>
  587590:	e1a00005 	mov	r0, r5
  587594:	e28520fa 	add	r2, r5, #250	; 0xfa
  587598:	e51f6544 	ldr	r6, [pc, #-1348]	; 58705c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x28a4>
  58759c:	e08f1001 	add	r1, pc, r1
  5875a0:	e58d3018 	str	r3, [sp, #24]
  5875a4:	ebf810fa 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  5875a8:	e51f1550 	ldr	r1, [pc, #-1360]	; 587060 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x28a8>
  5875ac:	e1a00005 	mov	r0, r5
  5875b0:	e28520f9 	add	r2, r5, #249	; 0xf9
  5875b4:	e08f1001 	add	r1, pc, r1
  5875b8:	e08f6006 	add	r6, pc, r6
  5875bc:	ebf810f4 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  5875c0:	e59dc048 	ldr	ip, [sp, #72]
  5875c4:	e51f1568 	ldr	r1, [pc, #-1384]	; 587064 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x28ac>
  5875c8:	e1a00005 	mov	r0, r5
  5875cc:	e59de018 	ldr	lr, [sp, #24]
  5875d0:	e28c200e 	add	r2, ip, #14	; 0xe
  5875d4:	e08f1001 	add	r1, pc, r1
  5875d8:	e51f9578 	ldr	r9, [pc, #-1400]	; 587068 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x28b0>
  5875dc:	e08fe00e 	add	lr, pc, lr
  5875e0:	e58de018 	str	lr, [sp, #24]
  5875e4:	ebf810ea 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  5875e8:	e51f3584 	ldr	r3, [pc, #-1412]	; 58706c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x28b4>
  5875ec:	e51f1584 	ldr	r1, [pc, #-1412]	; 587070 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x28b8>
  5875f0:	e1a00005 	mov	r0, r5
  5875f4:	e2852f42 	add	r2, r5, #264	; 0x108
  5875f8:	e08f9009 	add	r9, pc, r9
  5875fc:	e08f1001 	add	r1, pc, r1
  587600:	e58d3020 	str	r3, [sp, #32]
  587604:	ebf810e2 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  587608:	e51f159c 	ldr	r1, [pc, #-1436]	; 587074 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x28bc>
  58760c:	e59dc020 	ldr	ip, [sp, #32]
  587610:	e1a00005 	mov	r0, r5
  587614:	e28520f2 	add	r2, r5, #242	; 0xf2
  587618:	e08f1001 	add	r1, pc, r1
  58761c:	e08fc00c 	add	ip, pc, ip
  587620:	e58dc020 	str	ip, [sp, #32]
  587624:	ebf810da 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  587628:	e51fe5b8 	ldr	lr, [pc, #-1464]	; 587078 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x28c0>
  58762c:	e51f15b8 	ldr	r1, [pc, #-1464]	; 58707c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x28c4>
  587630:	e1a00005 	mov	r0, r5
  587634:	e28520f4 	add	r2, r5, #244	; 0xf4
  587638:	e08f1001 	add	r1, pc, r1
  58763c:	e58de024 	str	lr, [sp, #36]
  587640:	ebf810d3 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  587644:	e59d1040 	ldr	r1, [sp, #64]
  587648:	e1a00005 	mov	r0, r5
  58764c:	e2812e6a 	add	r2, r1, #1696	; 0x6a0
  587650:	e51f15d8 	ldr	r1, [pc, #-1496]	; 587080 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x28c8>
  587654:	e2822008 	add	r2, r2, #8	; 0x8
  587658:	e08f1001 	add	r1, pc, r1
  58765c:	ebf810cc 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  587660:	e1a00005 	mov	r0, r5
  587664:	ebff632a 	bl	560314 <_ZN3glf8debugger9Tweakable9AddColumnEv>
  587668:	e51f15ec 	ldr	r1, [pc, #-1516]	; 587084 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x28cc>
  58766c:	e59d3024 	ldr	r3, [sp, #36]
  587670:	e1a00005 	mov	r0, r5
  587674:	e28520f3 	add	r2, r5, #243	; 0xf3
  587678:	e08f1001 	add	r1, pc, r1
  58767c:	e08f3003 	add	r3, pc, r3
  587680:	e58d3024 	str	r3, [sp, #36]
  587684:	ebf810c2 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  587688:	e51fc608 	ldr	ip, [pc, #-1544]	; 587088 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x28d0>
  58768c:	e51f1608 	ldr	r1, [pc, #-1544]	; 58708c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x28d4>
  587690:	e1a00005 	mov	r0, r5
  587694:	e28520f5 	add	r2, r5, #245	; 0xf5
  587698:	e08f1001 	add	r1, pc, r1
  58769c:	e58dc028 	str	ip, [sp, #40]
  5876a0:	ebf810bb 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  5876a4:	e51f161c 	ldr	r1, [pc, #-1564]	; 587090 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x28d8>
  5876a8:	e28b2003 	add	r2, fp, #3	; 0x3
  5876ac:	e1a00005 	mov	r0, r5
  5876b0:	e08f1001 	add	r1, pc, r1
  5876b4:	ebf810b6 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  5876b8:	e51f162c 	ldr	r1, [pc, #-1580]	; 587094 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x28dc>
  5876bc:	e59de028 	ldr	lr, [sp, #40]
  5876c0:	e1a00005 	mov	r0, r5
  5876c4:	e28520f6 	add	r2, r5, #246	; 0xf6
  5876c8:	e08f1001 	add	r1, pc, r1
  5876cc:	e08fe00e 	add	lr, pc, lr
  5876d0:	e58de028 	str	lr, [sp, #40]
  5876d4:	ebf810ae 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  5876d8:	e51f3648 	ldr	r3, [pc, #-1608]	; 587098 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x28e0>
  5876dc:	e51f1648 	ldr	r1, [pc, #-1608]	; 58709c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x28e4>
  5876e0:	e1a00005 	mov	r0, r5
  5876e4:	e28520bb 	add	r2, r5, #187	; 0xbb
  5876e8:	e08f1001 	add	r1, pc, r1
  5876ec:	e58d3030 	str	r3, [sp, #48]
  5876f0:	ebf810a7 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  5876f4:	e51f165c 	ldr	r1, [pc, #-1628]	; 5870a0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x28e8>
  5876f8:	e1a00005 	mov	r0, r5
  5876fc:	e28520bd 	add	r2, r5, #189	; 0xbd
  587700:	e08f1001 	add	r1, pc, r1
  587704:	ebf810a2 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  587708:	e51f166c 	ldr	r1, [pc, #-1644]	; 5870a4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x28ec>
  58770c:	e59dc030 	ldr	ip, [sp, #48]
  587710:	e1a00005 	mov	r0, r5
  587714:	e28520bf 	add	r2, r5, #191	; 0xbf
  587718:	e08f1001 	add	r1, pc, r1
  58771c:	e08fc00c 	add	ip, pc, ip
  587720:	e58dc030 	str	ip, [sp, #48]
  587724:	ebf8109a 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  587728:	e51fe688 	ldr	lr, [pc, #-1672]	; 5870a8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x28f0>
  58772c:	e51f1688 	ldr	r1, [pc, #-1672]	; 5870ac <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x28f4>
  587730:	e1a00005 	mov	r0, r5
  587734:	e28520bc 	add	r2, r5, #188	; 0xbc
  587738:	e08f1001 	add	r1, pc, r1
  58773c:	e58de034 	str	lr, [sp, #52]
  587740:	ebf81093 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  587744:	e51f169c 	ldr	r1, [pc, #-1692]	; 5870b0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x28f8>
  587748:	e59d3034 	ldr	r3, [sp, #52]
  58774c:	e1a00005 	mov	r0, r5
  587750:	e28520be 	add	r2, r5, #190	; 0xbe
  587754:	e08f1001 	add	r1, pc, r1
  587758:	e08f3003 	add	r3, pc, r3
  58775c:	e58d3034 	str	r3, [sp, #52]
  587760:	ebf8108b 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  587764:	e51fc6b8 	ldr	ip, [pc, #-1720]	; 5870b4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x28fc>
  587768:	e51f16b8 	ldr	r1, [pc, #-1720]	; 5870b8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2900>
  58776c:	e1a00005 	mov	r0, r5
  587770:	e28520c0 	add	r2, r5, #192	; 0xc0
  587774:	e08f1001 	add	r1, pc, r1
  587778:	e58dc038 	str	ip, [sp, #56]
  58777c:	ebf81084 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  587780:	e51f16cc 	ldr	r1, [pc, #-1740]	; 5870bc <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2904>
  587784:	e59de038 	ldr	lr, [sp, #56]
  587788:	e28520c1 	add	r2, r5, #193	; 0xc1
  58778c:	e08f1001 	add	r1, pc, r1
  587790:	e1a00005 	mov	r0, r5
  587794:	e08fe00e 	add	lr, pc, lr
  587798:	e58de038 	str	lr, [sp, #56]
  58779c:	ebf8107c 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  5877a0:	e1a00005 	mov	r0, r5
  5877a4:	ebff62da 	bl	560314 <_ZN3glf8debugger9Tweakable9AddColumnEv>
  5877a8:	e51f16f0 	ldr	r1, [pc, #-1776]	; 5870c0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2908>
  5877ac:	e1a00005 	mov	r0, r5
  5877b0:	e28520fb 	add	r2, r5, #251	; 0xfb
  5877b4:	e08f1001 	add	r1, pc, r1
  5877b8:	ebf81075 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  5877bc:	e51f1700 	ldr	r1, [pc, #-1792]	; 5870c4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x290c>
  5877c0:	e1a0200b 	mov	r2, fp
  5877c4:	e1a00005 	mov	r0, r5
  5877c8:	e08f1001 	add	r1, pc, r1
  5877cc:	e51fb70c 	ldr	fp, [pc, #-1804]	; 5870c8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2910>
  5877d0:	ebf8106f 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  5877d4:	e51f1710 	ldr	r1, [pc, #-1808]	; 5870cc <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2914>
  5877d8:	e1a00005 	mov	r0, r5
  5877dc:	e28520e0 	add	r2, r5, #224	; 0xe0
  5877e0:	e08f1001 	add	r1, pc, r1
  5877e4:	e08fb00b 	add	fp, pc, fp
  5877e8:	ebf81069 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  5877ec:	e59d104c 	ldr	r1, [sp, #76]
  5877f0:	e1a00005 	mov	r0, r5
  5877f4:	e2812002 	add	r2, r1, #2	; 0x2
  5877f8:	e51f1730 	ldr	r1, [pc, #-1840]	; 5870d0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2918>
  5877fc:	e08f1001 	add	r1, pc, r1
  587800:	ebf81063 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  587804:	e59d3048 	ldr	r3, [sp, #72]
  587808:	e51f173c 	ldr	r1, [pc, #-1852]	; 5870d4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x291c>
  58780c:	e1a00005 	mov	r0, r5
  587810:	e283200c 	add	r2, r3, #12	; 0xc
  587814:	e08f1001 	add	r1, pc, r1
  587818:	ebf8105d 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58781c:	e59dc050 	ldr	ip, [sp, #80]
  587820:	e51f1750 	ldr	r1, [pc, #-1872]	; 5870d8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2920>
  587824:	e1a00005 	mov	r0, r5
  587828:	e28c2001 	add	r2, ip, #1	; 0x1
  58782c:	e08f1001 	add	r1, pc, r1
  587830:	ebf81057 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  587834:	e59de050 	ldr	lr, [sp, #80]
  587838:	e51f1764 	ldr	r1, [pc, #-1892]	; 5870dc <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2924>
  58783c:	e1a00005 	mov	r0, r5
  587840:	e28e2002 	add	r2, lr, #2	; 0x2
  587844:	e08f1001 	add	r1, pc, r1
  587848:	ebf81051 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58784c:	e59d1040 	ldr	r1, [sp, #64]
  587850:	e1a00005 	mov	r0, r5
  587854:	e2812e8e 	add	r2, r1, #2272	; 0x8e0
  587858:	e51f1780 	ldr	r1, [pc, #-1920]	; 5870e0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2928>
  58785c:	e08f1001 	add	r1, pc, r1
  587860:	ebf8104b 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  587864:	e59d3040 	ldr	r3, [sp, #64]
  587868:	e51f178c 	ldr	r1, [pc, #-1932]	; 5870e4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x292c>
  58786c:	e1a00005 	mov	r0, r5
  587870:	e2832e8d 	add	r2, r3, #2256	; 0x8d0
  587874:	e08f1001 	add	r1, pc, r1
  587878:	e282200f 	add	r2, r2, #15	; 0xf
  58787c:	ebf81044 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  587880:	e59dc044 	ldr	ip, [sp, #68]
  587884:	e1a00005 	mov	r0, r5
  587888:	e1a01008 	mov	r1, r8
  58788c:	e28c2005 	add	r2, ip, #5	; 0x5
  587890:	ebf8103f 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  587894:	e59de044 	ldr	lr, [sp, #68]
  587898:	e1a00005 	mov	r0, r5
  58789c:	e1a01008 	mov	r1, r8
  5878a0:	e28e200c 	add	r2, lr, #12	; 0xc
  5878a4:	ebf8103a 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  5878a8:	e59d1044 	ldr	r1, [sp, #68]
  5878ac:	e1a00005 	mov	r0, r5
  5878b0:	e281200d 	add	r2, r1, #13	; 0xd
  5878b4:	e51f17d4 	ldr	r1, [pc, #-2004]	; 5870e8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2930>
  5878b8:	e08f1001 	add	r1, pc, r1
  5878bc:	ebf81034 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  5878c0:	e59d3040 	ldr	r3, [sp, #64]
  5878c4:	e51f17e0 	ldr	r1, [pc, #-2016]	; 5870ec <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2934>
  5878c8:	e1a00005 	mov	r0, r5
  5878cc:	e2832eaf 	add	r2, r3, #2800	; 0xaf0
  5878d0:	e08f1001 	add	r1, pc, r1
  5878d4:	ebf8102e 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  5878d8:	e59dc040 	ldr	ip, [sp, #64]
  5878dc:	e51f17f4 	ldr	r1, [pc, #-2036]	; 5870f0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2938>
  5878e0:	e1a00005 	mov	r0, r5
  5878e4:	e28c2e95 	add	r2, ip, #2384	; 0x950
  5878e8:	e08f1001 	add	r1, pc, r1
  5878ec:	e282200c 	add	r2, r2, #12	; 0xc
  5878f0:	ebf81027 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  5878f4:	e59de04c 	ldr	lr, [sp, #76]
  5878f8:	e51f180c 	ldr	r1, [pc, #-2060]	; 5870f4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x293c>
  5878fc:	e1a00005 	mov	r0, r5
  587900:	e28e2003 	add	r2, lr, #3	; 0x3
  587904:	e08f1001 	add	r1, pc, r1
  587908:	ebf81021 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58790c:	e1a00005 	mov	r0, r5
  587910:	e1a0100a 	mov	r1, sl
  587914:	e2852f47 	add	r2, r5, #284	; 0x11c
  587918:	ebf80fb7 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  58791c:	e51f282c 	ldr	r2, [pc, #-2092]	; 5870f8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2940>
  587920:	e51f382c 	ldr	r3, [pc, #-2092]	; 5870fc <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2944>
  587924:	e1a0100a 	mov	r1, sl
  587928:	e08f2002 	add	r2, pc, r2
  58792c:	e1a00005 	mov	r0, r5
  587930:	e08f3003 	add	r3, pc, r3
  587934:	ebf8107c 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  587938:	e595303c 	ldr	r3, [r5, #60]
  58793c:	e51f1844 	ldr	r1, [pc, #-2116]	; 587100 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2948>
  587940:	e1a00005 	mov	r0, r5
  587944:	e59d202c 	ldr	r2, [sp, #44]
  587948:	e593301c 	ldr	r3, [r3, #28]
  58794c:	e08f1001 	add	r1, pc, r1
  587950:	e585303c 	str	r3, [r5, #60]
  587954:	ebf80fdb 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  587958:	e595303c 	ldr	r3, [r5, #60]
  58795c:	e51f1860 	ldr	r1, [pc, #-2144]	; 587104 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x294c>
  587960:	e1a00005 	mov	r0, r5
  587964:	e593301c 	ldr	r3, [r3, #28]
  587968:	e08f1001 	add	r1, pc, r1
  58796c:	e585303c 	str	r3, [r5, #60]
  587970:	ebff6223 	bl	560204 <_ZN3glf8debugger9Tweakable9PushGroupEPKc>
  587974:	e1a00005 	mov	r0, r5
  587978:	e59d1014 	ldr	r1, [sp, #20]
  58797c:	e2852f65 	add	r2, r5, #404	; 0x194
  587980:	ebff61d0 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  587984:	e1a03004 	mov	r3, r4
  587988:	e59d1014 	ldr	r1, [sp, #20]
  58798c:	e1a00005 	mov	r0, r5
  587990:	e1a02007 	mov	r2, r7
  587994:	ebf81064 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  587998:	e1a00005 	mov	r0, r5
  58799c:	e59d1018 	ldr	r1, [sp, #24]
  5879a0:	e2852f66 	add	r2, r5, #408	; 0x198
  5879a4:	ebff61c7 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  5879a8:	e1a03004 	mov	r3, r4
  5879ac:	e1a00005 	mov	r0, r5
  5879b0:	e59d1018 	ldr	r1, [sp, #24]
  5879b4:	e1a02007 	mov	r2, r7
  5879b8:	ebf8105b 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  5879bc:	e1a00005 	mov	r0, r5
  5879c0:	e59d1020 	ldr	r1, [sp, #32]
  5879c4:	e2852f67 	add	r2, r5, #412	; 0x19c
  5879c8:	ebff61be 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  5879cc:	e1a03004 	mov	r3, r4
  5879d0:	e1a00005 	mov	r0, r5
  5879d4:	e59d1020 	ldr	r1, [sp, #32]
  5879d8:	e1a02007 	mov	r2, r7
  5879dc:	ebf81052 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  5879e0:	e1a00005 	mov	r0, r5
  5879e4:	e59d1024 	ldr	r1, [sp, #36]
  5879e8:	e2852e1a 	add	r2, r5, #416	; 0x1a0
  5879ec:	ebff61b5 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  5879f0:	e1a03004 	mov	r3, r4
  5879f4:	e1a00005 	mov	r0, r5
  5879f8:	e59d1024 	ldr	r1, [sp, #36]
  5879fc:	e1a02007 	mov	r2, r7
  587a00:	ebf81049 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  587a04:	e1a00005 	mov	r0, r5
  587a08:	e59d1028 	ldr	r1, [sp, #40]
  587a0c:	e2852f69 	add	r2, r5, #420	; 0x1a4
  587a10:	ebff61ac 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  587a14:	e1a03004 	mov	r3, r4
  587a18:	e59d1028 	ldr	r1, [sp, #40]
  587a1c:	e1a00005 	mov	r0, r5
  587a20:	e1a02006 	mov	r2, r6
  587a24:	ebf81040 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  587a28:	e1a00005 	mov	r0, r5
  587a2c:	e59d1030 	ldr	r1, [sp, #48]
  587a30:	e2852f6a 	add	r2, r5, #424	; 0x1a8
  587a34:	ebff61a3 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  587a38:	e1a03004 	mov	r3, r4
  587a3c:	e1a00005 	mov	r0, r5
  587a40:	e59d1030 	ldr	r1, [sp, #48]
  587a44:	e1a02006 	mov	r2, r6
  587a48:	ebf81037 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  587a4c:	e1a00005 	mov	r0, r5
  587a50:	e59d1034 	ldr	r1, [sp, #52]
  587a54:	e2852f6b 	add	r2, r5, #428	; 0x1ac
  587a58:	ebff619a 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  587a5c:	e1a03004 	mov	r3, r4
  587a60:	e1a00005 	mov	r0, r5
  587a64:	e59d1034 	ldr	r1, [sp, #52]
  587a68:	e1a02006 	mov	r2, r6
  587a6c:	ebf8102e 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  587a70:	e1a00005 	mov	r0, r5
  587a74:	e59d1038 	ldr	r1, [sp, #56]
  587a78:	e2852e1b 	add	r2, r5, #432	; 0x1b0
  587a7c:	ebff6191 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  587a80:	e1a03004 	mov	r3, r4
  587a84:	e1a00005 	mov	r0, r5
  587a88:	e59d1038 	ldr	r1, [sp, #56]
  587a8c:	e1a02006 	mov	r2, r6
  587a90:	ebf81025 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  587a94:	e1a00005 	mov	r0, r5
  587a98:	e1a01009 	mov	r1, r9
  587a9c:	e2852f6d 	add	r2, r5, #436	; 0x1b4
  587aa0:	ebff6188 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  587aa4:	e1a03004 	mov	r3, r4
  587aa8:	e1a00005 	mov	r0, r5
  587aac:	e1a01009 	mov	r1, r9
  587ab0:	e1a02006 	mov	r2, r6
  587ab4:	ebf8101c 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  587ab8:	e1a00005 	mov	r0, r5
  587abc:	e1a0100b 	mov	r1, fp
  587ac0:	e2852f6e 	add	r2, r5, #440	; 0x1b8
  587ac4:	ebff617f 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  587ac8:	e1a00005 	mov	r0, r5
  587acc:	e1a0100b 	mov	r1, fp
  587ad0:	e1a02006 	mov	r2, r6
  587ad4:	e1a03004 	mov	r3, r4
  587ad8:	ebf81013 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  587adc:	e595303c 	ldr	r3, [r5, #60]
  587ae0:	e5950064 	ldr	r0, [r5, #100]
  587ae4:	e593301c 	ldr	r3, [r3, #28]
  587ae8:	e585303c 	str	r3, [r5, #60]
  587aec:	ebff8c84 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  587af0:	e3500000 	cmp	r0, #0	; 0x0
  587af4:	1a0003f3 	bne	588ac8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x4310>
  587af8:	e5950064 	ldr	r0, [r5, #100]
  587afc:	ebff8c80 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  587b00:	e3500000 	cmp	r0, #0	; 0x0
  587b04:	1a0002a5 	bne	5885a0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3de8>
  587b08:	e59d203c 	ldr	r2, [sp, #60]
  587b0c:	e1a00005 	mov	r0, r5
  587b10:	e59d1054 	ldr	r1, [sp, #84]
  587b14:	e7923001 	ldr	r3, [r2, r1]
  587b18:	e59d21bc 	ldr	r2, [sp, #444]
  587b1c:	e5933000 	ldr	r3, [r3]
  587b20:	e1520003 	cmp	r2, r3
  587b24:	1a0004a8 	bne	588dcc <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x4614>
  587b28:	e28ddf71 	add	sp, sp, #452	; 0x1c4
  587b2c:	ecbd8b02 	vldmia	sp!, {d8}
  587b30:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  587b34:	e5d11000 	ldrb	r1, [r1]
  587b38:	e7c31002 	strb	r1, [r3, r2]
  587b3c:	eafff859 	b	585ca8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x14f0>
  587b40:	e5da3000 	ldrb	r3, [sl]
  587b44:	e7c53002 	strb	r3, [r5, r2]
  587b48:	eafff8a7 	b	585dec <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x1634>
  587b4c:	e5d13000 	ldrb	r3, [r1]
  587b50:	e5c03000 	strb	r3, [r0]
  587b54:	eafff94e 	b	586094 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x18dc>
  587b58:	e5d82000 	ldrb	r2, [r8]
  587b5c:	e7c52003 	strb	r2, [r5, r3]
  587b60:	eafff99e 	b	5861e0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x1a28>
  587b64:	e5d11000 	ldrb	r1, [r1]
  587b68:	e7c31002 	strb	r1, [r3, r2]
  587b6c:	eafffa36 	b	58644c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x1c94>
  587b70:	e5db3000 	ldrb	r3, [fp]
  587b74:	e5c03000 	strb	r3, [r0]
  587b78:	eafffa9c 	b	5865f0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x1e38>
  587b7c:	e5d11000 	ldrb	r1, [r1]
  587b80:	e7c31002 	strb	r1, [r3, r2]
  587b84:	eafffb47 	b	5868a8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x20f0>
  587b88:	e5db3000 	ldrb	r3, [fp]
  587b8c:	e5c03000 	strb	r3, [r0]
  587b90:	eafffbbf 	b	586a94 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x22dc>
  587b94:	e5d12000 	ldrb	r2, [r1]
  587b98:	e7c52003 	strb	r2, [r5, r3]
  587b9c:	eafffc50 	b	586ce4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x252c>
  587ba0:	e5da3000 	ldrb	r3, [sl]
  587ba4:	e5c03000 	strb	r3, [r0]
  587ba8:	eafffcb3 	b	586e7c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x26c4>
  587bac:	e1570001 	cmp	r7, r1
  587bb0:	0a00012a 	beq	588060 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x38a8>
  587bb4:	e28d3f4d 	add	r3, sp, #308	; 0x134
  587bb8:	e1570000 	cmp	r7, r0
  587bbc:	21a00007 	movcs	r0, r7
  587bc0:	e1a02003 	mov	r2, r3
  587bc4:	e58d300c 	str	r3, [sp, #12]
  587bc8:	ebfa20a7 	bl	40fe6c <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep9_S_createEjjRKS2_>
  587bcc:	e5982000 	ldr	r2, [r8]
  587bd0:	e59d300c 	ldr	r3, [sp, #12]
  587bd4:	e3520000 	cmp	r2, #0	; 0x0
  587bd8:	e1a0a000 	mov	sl, r0
  587bdc:	0280500c 	addeq	r5, r0, #12	; 0xc
  587be0:	1a000144 	bne	5880f8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3940>
  587be4:	e58a2000 	str	r2, [sl]
  587be8:	e3a00000 	mov	r0, #0	; 0x0
  587bec:	e58a0008 	str	r0, [sl, #8]
  587bf0:	e1a01003 	mov	r1, r3
  587bf4:	e7c50002 	strb	r0, [r5, r2]
  587bf8:	e59d005c 	ldr	r0, [sp, #92]
  587bfc:	e240000c 	sub	r0, r0, #12	; 0xc
  587c00:	ebf9f516 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  587c04:	e58d505c 	str	r5, [sp, #92]
  587c08:	e59d3024 	ldr	r3, [sp, #36]
  587c0c:	e515000c 	ldr	r0, [r5, #-12]
  587c10:	eafff846 	b	585d30 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x1578>
  587c14:	e1580001 	cmp	r8, r1
  587c18:	0a000115 	beq	588074 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x38bc>
  587c1c:	e28d3f4d 	add	r3, sp, #308	; 0x134
  587c20:	e1580002 	cmp	r8, r2
  587c24:	21a00008 	movcs	r0, r8
  587c28:	31a00002 	movcc	r0, r2
  587c2c:	e1a02003 	mov	r2, r3
  587c30:	e58d300c 	str	r3, [sp, #12]
  587c34:	ebfa208c 	bl	40fe6c <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep9_S_createEjjRKS2_>
  587c38:	e5992000 	ldr	r2, [r9]
  587c3c:	e59d300c 	ldr	r3, [sp, #12]
  587c40:	e3520000 	cmp	r2, #0	; 0x0
  587c44:	e1a0c000 	mov	ip, r0
  587c48:	0280500c 	addeq	r5, r0, #12	; 0xc
  587c4c:	1a00011d 	bne	5880c8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3910>
  587c50:	e58c2000 	str	r2, [ip]
  587c54:	e3a00000 	mov	r0, #0	; 0x0
  587c58:	e58c0008 	str	r0, [ip, #8]
  587c5c:	e1a01003 	mov	r1, r3
  587c60:	e7c50002 	strb	r0, [r5, r2]
  587c64:	e59d005c 	ldr	r0, [sp, #92]
  587c68:	e240000c 	sub	r0, r0, #12	; 0xc
  587c6c:	ebf9f4fb 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  587c70:	e58d505c 	str	r5, [sp, #92]
  587c74:	e515200c 	ldr	r2, [r5, #-12]
  587c78:	eafff855 	b	585dd4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x161c>
  587c7c:	e1a01005 	mov	r1, r5
  587c80:	e59d001c 	ldr	r0, [sp, #28]
  587c84:	ebfa20fb 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  587c88:	e59d305c 	ldr	r3, [sp, #92]
  587c8c:	e1a01004 	mov	r1, r4
  587c90:	e513200c 	ldr	r2, [r3, #-12]
  587c94:	eafff7fe 	b	585c94 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x14dc>
  587c98:	e59d001c 	ldr	r0, [sp, #28]
  587c9c:	e1a01007 	mov	r1, r7
  587ca0:	ebfa20f4 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  587ca4:	e59d305c 	ldr	r3, [sp, #92]
  587ca8:	e51f5ba8 	ldr	r5, [pc, #-2984]	; 587108 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2950>
  587cac:	e513200c 	ldr	r2, [r3, #-12]
  587cb0:	e08f5005 	add	r5, pc, r5
  587cb4:	e0833002 	add	r3, r3, r2
  587cb8:	eafff880 	b	585ec0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x1708>
  587cbc:	e59d001c 	ldr	r0, [sp, #28]
  587cc0:	e1a01007 	mov	r1, r7
  587cc4:	ebfa20eb 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  587cc8:	e59d305c 	ldr	r3, [sp, #92]
  587ccc:	e1a01004 	mov	r1, r4
  587cd0:	e513000c 	ldr	r0, [r3, #-12]
  587cd4:	e0830000 	add	r0, r3, r0
  587cd8:	eafff8e9 	b	586084 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x18cc>
  587cdc:	e1560001 	cmp	r6, r1
  587ce0:	0a0000f3 	beq	5880b4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x38fc>
  587ce4:	e28dbf4d 	add	fp, sp, #308	; 0x134
  587ce8:	e1560000 	cmp	r6, r0
  587cec:	21a00006 	movcs	r0, r6
  587cf0:	e1a0200b 	mov	r2, fp
  587cf4:	ebfa205c 	bl	40fe6c <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep9_S_createEjjRKS2_>
  587cf8:	e5972000 	ldr	r2, [r7]
  587cfc:	e3520000 	cmp	r2, #0	; 0x0
  587d00:	e1a08000 	mov	r8, r0
  587d04:	0280500c 	addeq	r5, r0, #12	; 0xc
  587d08:	1a00011b 	bne	58817c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x39c4>
  587d0c:	e3a03000 	mov	r3, #0	; 0x0
  587d10:	e5882000 	str	r2, [r8]
  587d14:	e5883008 	str	r3, [r8, #8]
  587d18:	e1a0100b 	mov	r1, fp
  587d1c:	e7c53002 	strb	r3, [r5, r2]
  587d20:	e59d005c 	ldr	r0, [sp, #92]
  587d24:	e240000c 	sub	r0, r0, #12	; 0xc
  587d28:	ebf9f4cc 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  587d2c:	e58d505c 	str	r5, [sp, #92]
  587d30:	e59d3030 	ldr	r3, [sp, #48]
  587d34:	e515000c 	ldr	r0, [r5, #-12]
  587d38:	eafff8f7 	b	58611c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x1964>
  587d3c:	e1570001 	cmp	r7, r1
  587d40:	0a0000d7 	beq	5880a4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x38ec>
  587d44:	e28dbf4d 	add	fp, sp, #308	; 0x134
  587d48:	e1570003 	cmp	r7, r3
  587d4c:	21a00007 	movcs	r0, r7
  587d50:	31a00003 	movcc	r0, r3
  587d54:	e1a0200b 	mov	r2, fp
  587d58:	ebfa2043 	bl	40fe6c <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep9_S_createEjjRKS2_>
  587d5c:	e59a2000 	ldr	r2, [sl]
  587d60:	e3520000 	cmp	r2, #0	; 0x0
  587d64:	e1a03000 	mov	r3, r0
  587d68:	0280500c 	addeq	r5, r0, #12	; 0xc
  587d6c:	1a00011a 	bne	5881dc <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3a24>
  587d70:	e5832000 	str	r2, [r3]
  587d74:	e3a00000 	mov	r0, #0	; 0x0
  587d78:	e5830008 	str	r0, [r3, #8]
  587d7c:	e1a0100b 	mov	r1, fp
  587d80:	e7c50002 	strb	r0, [r5, r2]
  587d84:	e59d005c 	ldr	r0, [sp, #92]
  587d88:	e240000c 	sub	r0, r0, #12	; 0xc
  587d8c:	ebf9f4b3 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  587d90:	e58d505c 	str	r5, [sp, #92]
  587d94:	e515300c 	ldr	r3, [r5, #-12]
  587d98:	eafff90a 	b	5861c8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x1a10>
  587d9c:	e59d001c 	ldr	r0, [sp, #28]
  587da0:	e1a01006 	mov	r1, r6
  587da4:	ebfa20b3 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  587da8:	e59d305c 	ldr	r3, [sp, #92]
  587dac:	e51f5ca4 	ldr	r5, [pc, #-3236]	; 587110 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2958>
  587db0:	e513200c 	ldr	r2, [r3, #-12]
  587db4:	e08f5005 	add	r5, pc, r5
  587db8:	e0833002 	add	r3, r3, r2
  587dbc:	eafff93a 	b	5862ac <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x1af4>
  587dc0:	e1570001 	cmp	r7, r1
  587dc4:	0a000134 	beq	58829c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3ae4>
  587dc8:	e28daf4d 	add	sl, sp, #308	; 0x134
  587dcc:	e1570003 	cmp	r7, r3
  587dd0:	21a00007 	movcs	r0, r7
  587dd4:	31a00003 	movcc	r0, r3
  587dd8:	e1a0200a 	mov	r2, sl
  587ddc:	ebfa2022 	bl	40fe6c <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep9_S_createEjjRKS2_>
  587de0:	e5982000 	ldr	r2, [r8]
  587de4:	e3520000 	cmp	r2, #0	; 0x0
  587de8:	e1a03000 	mov	r3, r0
  587dec:	0280500c 	addeq	r5, r0, #12	; 0xc
  587df0:	1a000148 	bne	588318 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3b60>
  587df4:	e5832000 	str	r2, [r3]
  587df8:	e3a00000 	mov	r0, #0	; 0x0
  587dfc:	e5830008 	str	r0, [r3, #8]
  587e00:	e1a0100a 	mov	r1, sl
  587e04:	e7c50002 	strb	r0, [r5, r2]
  587e08:	e59d005c 	ldr	r0, [sp, #92]
  587e0c:	e240000c 	sub	r0, r0, #12	; 0xc
  587e10:	ebf9f492 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  587e14:	e58d505c 	str	r5, [sp, #92]
  587e18:	e515300c 	ldr	r3, [r5, #-12]
  587e1c:	e1a01004 	mov	r1, r4
  587e20:	eafffbaa 	b	586cd0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2518>
  587e24:	e1a01007 	mov	r1, r7
  587e28:	e59d001c 	ldr	r0, [sp, #28]
  587e2c:	ebfa2091 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  587e30:	e59d305c 	ldr	r3, [sp, #92]
  587e34:	e1a01004 	mov	r1, r4
  587e38:	e513200c 	ldr	r2, [r3, #-12]
  587e3c:	eafff97d 	b	586438 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x1c80>
  587e40:	e1580001 	cmp	r8, r1
  587e44:	0a0000c3 	beq	588158 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x39a0>
  587e48:	e28dbf4d 	add	fp, sp, #308	; 0x134
  587e4c:	e1580000 	cmp	r8, r0
  587e50:	21a00008 	movcs	r0, r8
  587e54:	e1a0200b 	mov	r2, fp
  587e58:	ebfa2003 	bl	40fe6c <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep9_S_createEjjRKS2_>
  587e5c:	e59a2000 	ldr	r2, [sl]
  587e60:	e3520000 	cmp	r2, #0	; 0x0
  587e64:	e1a09000 	mov	r9, r0
  587e68:	0280700c 	addeq	r7, r0, #12	; 0xc
  587e6c:	1a0000fe 	bne	58826c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3ab4>
  587e70:	e3a03000 	mov	r3, #0	; 0x0
  587e74:	e5892000 	str	r2, [r9]
  587e78:	e5893008 	str	r3, [r9, #8]
  587e7c:	e1a0100b 	mov	r1, fp
  587e80:	e7c73002 	strb	r3, [r7, r2]
  587e84:	e59d005c 	ldr	r0, [sp, #92]
  587e88:	e240000c 	sub	r0, r0, #12	; 0xc
  587e8c:	ebf9f473 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  587e90:	e58d705c 	str	r7, [sp, #92]
  587e94:	e59d3030 	ldr	r3, [sp, #48]
  587e98:	e517000c 	ldr	r0, [r7, #-12]
  587e9c:	eafff98d 	b	5864d8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x1d20>
  587ea0:	e59d001c 	ldr	r0, [sp, #28]
  587ea4:	e1a0100a 	mov	r1, sl
  587ea8:	ebfa2072 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  587eac:	e59d305c 	ldr	r3, [sp, #92]
  587eb0:	e513000c 	ldr	r0, [r3, #-12]
  587eb4:	e0830000 	add	r0, r3, r0
  587eb8:	eafff9c7 	b	5865dc <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x1e24>
  587ebc:	e59d001c 	ldr	r0, [sp, #28]
  587ec0:	e1a01008 	mov	r1, r8
  587ec4:	ebfa206b 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  587ec8:	e59d305c 	ldr	r3, [sp, #92]
  587ecc:	e51f7dc0 	ldr	r7, [pc, #-3520]	; 587114 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x295c>
  587ed0:	e513200c 	ldr	r2, [r3, #-12]
  587ed4:	e08f7007 	add	r7, pc, r7
  587ed8:	e0833002 	add	r3, r3, r2
  587edc:	eafff9f8 	b	5866c4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x1f0c>
  587ee0:	e1a01007 	mov	r1, r7
  587ee4:	e59d001c 	ldr	r0, [sp, #28]
  587ee8:	ebfa2062 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  587eec:	e59d305c 	ldr	r3, [sp, #92]
  587ef0:	e1a01004 	mov	r1, r4
  587ef4:	e513200c 	ldr	r2, [r3, #-12]
  587ef8:	eafffa65 	b	586894 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x20dc>
  587efc:	e59d001c 	ldr	r0, [sp, #28]
  587f00:	e1a01008 	mov	r1, r8
  587f04:	ebfa205b 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  587f08:	e59d305c 	ldr	r3, [sp, #92]
  587f0c:	e59d7030 	ldr	r7, [sp, #48]
  587f10:	e513200c 	ldr	r2, [r3, #-12]
  587f14:	e0833002 	add	r3, r3, r2
  587f18:	eafffa97 	b	58697c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x21c4>
  587f1c:	e59d001c 	ldr	r0, [sp, #28]
  587f20:	e1a01007 	mov	r1, r7
  587f24:	ebfa2053 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  587f28:	e59d305c 	ldr	r3, [sp, #92]
  587f2c:	e59de034 	ldr	lr, [sp, #52]
  587f30:	e513200c 	ldr	r2, [r3, #-12]
  587f34:	e08f800e 	add	r8, pc, lr
  587f38:	eafffaf6 	b	586b18 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2360>
  587f3c:	e59d001c 	ldr	r0, [sp, #28]
  587f40:	e1a0100a 	mov	r1, sl
  587f44:	ebfa204b 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  587f48:	e59d305c 	ldr	r3, [sp, #92]
  587f4c:	e513000c 	ldr	r0, [r3, #-12]
  587f50:	e0830000 	add	r0, r3, r0
  587f54:	eafffac9 	b	586a80 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x22c8>
  587f58:	e1560001 	cmp	r6, r1
  587f5c:	0a0000d2 	beq	5882ac <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3af4>
  587f60:	e28daf4d 	add	sl, sp, #308	; 0x134
  587f64:	e1560000 	cmp	r6, r0
  587f68:	21a00006 	movcs	r0, r6
  587f6c:	e1a0200a 	mov	r2, sl
  587f70:	ebfa1fbd 	bl	40fe6c <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep9_S_createEjjRKS2_>
  587f74:	e5972000 	ldr	r2, [r7]
  587f78:	e3520000 	cmp	r2, #0	; 0x0
  587f7c:	e1a08000 	mov	r8, r0
  587f80:	0280500c 	addeq	r5, r0, #12	; 0xc
  587f84:	1a0000ed 	bne	588340 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3b88>
  587f88:	e3a03000 	mov	r3, #0	; 0x0
  587f8c:	e5882000 	str	r2, [r8]
  587f90:	e5883008 	str	r3, [r8, #8]
  587f94:	e1a0100a 	mov	r1, sl
  587f98:	e7c53002 	strb	r3, [r5, r2]
  587f9c:	e59d005c 	ldr	r0, [sp, #92]
  587fa0:	e240000c 	sub	r0, r0, #12	; 0xc
  587fa4:	ebf9f42d 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  587fa8:	e58d505c 	str	r5, [sp, #92]
  587fac:	e59d3028 	ldr	r3, [sp, #40]
  587fb0:	e515000c 	ldr	r0, [r5, #-12]
  587fb4:	eafffb6c 	b	586d6c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x25b4>
  587fb8:	e59d001c 	ldr	r0, [sp, #28]
  587fbc:	e1a01007 	mov	r1, r7
  587fc0:	ebfa202c 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  587fc4:	e59d305c 	ldr	r3, [sp, #92]
  587fc8:	e513000c 	ldr	r0, [r3, #-12]
  587fcc:	e0830000 	add	r0, r3, r0
  587fd0:	eafffba4 	b	586e68 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x26b0>
  587fd4:	e59d001c 	ldr	r0, [sp, #28]
  587fd8:	e1a01007 	mov	r1, r7
  587fdc:	ebfa2025 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  587fe0:	e59d305c 	ldr	r3, [sp, #92]
  587fe4:	e51f5ed4 	ldr	r5, [pc, #-3796]	; 587118 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2960>
  587fe8:	e513200c 	ldr	r2, [r3, #-12]
  587fec:	e08f5005 	add	r5, pc, r5
  587ff0:	e0833002 	add	r3, r3, r2
  587ff4:	eafffc5a 	b	587164 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x29ac>
  587ff8:	e0853000 	add	r3, r5, r0
  587ffc:	e51f5ee8 	ldr	r5, [pc, #-3816]	; 58711c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2964>
  588000:	e08f5005 	add	r5, pc, r5
  588004:	eafff7ad 	b	585ec0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x1708>
  588008:	e0853000 	add	r3, r5, r0
  58800c:	e51f5ef4 	ldr	r5, [pc, #-3828]	; 587120 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2968>
  588010:	e08f5005 	add	r5, pc, r5
  588014:	eafff8a4 	b	5862ac <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x1af4>
  588018:	e0873000 	add	r3, r7, r0
  58801c:	e51f7f00 	ldr	r7, [pc, #-3840]	; 587124 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x296c>
  588020:	e08f7007 	add	r7, pc, r7
  588024:	eafff9a6 	b	5866c4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x1f0c>
  588028:	e0873000 	add	r3, r7, r0
  58802c:	e59d7038 	ldr	r7, [sp, #56]
  588030:	eafffa51 	b	58697c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x21c4>
  588034:	e51f8f14 	ldr	r8, [pc, #-3860]	; 587128 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2970>
  588038:	e08f8008 	add	r8, pc, r8
  58803c:	eafffab5 	b	586b18 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2360>
  588040:	e0853000 	add	r3, r5, r0
  588044:	e51f5f20 	ldr	r5, [pc, #-3872]	; 58712c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2974>
  588048:	e08f5005 	add	r5, pc, r5
  58804c:	eafffc44 	b	587164 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x29ac>
  588050:	e5982008 	ldr	r2, [r8, #8]
  588054:	e3520000 	cmp	r2, #0	; 0x0
  588058:	cafff780 	bgt	585e60 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x16a8>
  58805c:	eafff796 	b	585ebc <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x1704>
  588060:	e5983008 	ldr	r3, [r8, #8]
  588064:	e3530000 	cmp	r3, #0	; 0x0
  588068:	d59d3030 	ldrle	r3, [sp, #48]
  58806c:	cafffed0 	bgt	587bb4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x33fc>
  588070:	eafff72e 	b	585d30 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x1578>
  588074:	e5993008 	ldr	r3, [r9, #8]
  588078:	e3530000 	cmp	r3, #0	; 0x0
  58807c:	cafffee6 	bgt	587c1c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3464>
  588080:	eafff753 	b	585dd4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x161c>
  588084:	e5982008 	ldr	r2, [r8, #8]
  588088:	e3520000 	cmp	r2, #0	; 0x0
  58808c:	cafff7e4 	bgt	586024 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x186c>
  588090:	eafff7f9 	b	58607c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x18c4>
  588094:	e5972008 	ldr	r2, [r7, #8]
  588098:	e3520000 	cmp	r2, #0	; 0x0
  58809c:	cafff86c 	bgt	586254 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x1a9c>
  5880a0:	eafff880 	b	5862a8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x1af0>
  5880a4:	e59a2008 	ldr	r2, [sl, #8]
  5880a8:	e3520000 	cmp	r2, #0	; 0x0
  5880ac:	caffff24 	bgt	587d44 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x358c>
  5880b0:	eafff844 	b	5861c8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x1a10>
  5880b4:	e5973008 	ldr	r3, [r7, #8]
  5880b8:	e3530000 	cmp	r3, #0	; 0x0
  5880bc:	d59d3038 	ldrle	r3, [sp, #56]
  5880c0:	caffff07 	bgt	587ce4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x352c>
  5880c4:	eafff814 	b	58611c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x1964>
  5880c8:	e3520001 	cmp	r2, #1	; 0x1
  5880cc:	e280500c 	add	r5, r0, #12	; 0xc
  5880d0:	e289100c 	add	r1, r9, #12	; 0xc
  5880d4:	0a0000b3 	beq	5883a8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3bf0>
  5880d8:	e1a00005 	mov	r0, r5
  5880dc:	e58d300c 	str	r3, [sp, #12]
  5880e0:	e58dc010 	str	ip, [sp, #16]
  5880e4:	ebf7a3b2 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  5880e8:	e5992000 	ldr	r2, [r9]
  5880ec:	e59dc010 	ldr	ip, [sp, #16]
  5880f0:	e59d300c 	ldr	r3, [sp, #12]
  5880f4:	eafffed5 	b	587c50 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3498>
  5880f8:	e3520001 	cmp	r2, #1	; 0x1
  5880fc:	e280500c 	add	r5, r0, #12	; 0xc
  588100:	e288100c 	add	r1, r8, #12	; 0xc
  588104:	0a0000ab 	beq	5883b8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3c00>
  588108:	e1a00005 	mov	r0, r5
  58810c:	e58d300c 	str	r3, [sp, #12]
  588110:	ebf7a3a7 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  588114:	e5982000 	ldr	r2, [r8]
  588118:	e59d300c 	ldr	r3, [sp, #12]
  58811c:	eafffeb0 	b	587be4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x342c>
  588120:	e3520001 	cmp	r2, #1	; 0x1
  588124:	e280500c 	add	r5, r0, #12	; 0xc
  588128:	e288100c 	add	r1, r8, #12	; 0xc
  58812c:	0a0000a5 	beq	5883c8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3c10>
  588130:	e1a00005 	mov	r0, r5
  588134:	e58d300c 	str	r3, [sp, #12]
  588138:	ebf7a39d 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  58813c:	e5982000 	ldr	r2, [r8]
  588140:	e59d300c 	ldr	r3, [sp, #12]
  588144:	eafff751 	b	585e90 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x16d8>
  588148:	e5992008 	ldr	r2, [r9, #8]
  58814c:	e3520000 	cmp	r2, #0	; 0x0
  588150:	cafff909 	bgt	58657c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x1dc4>
  588154:	eafff91e 	b	5865d4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x1e1c>
  588158:	e59a3008 	ldr	r3, [sl, #8]
  58815c:	e3530000 	cmp	r3, #0	; 0x0
  588160:	d59d3038 	ldrle	r3, [sp, #56]
  588164:	caffff37 	bgt	587e48 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3690>
  588168:	eafff8da 	b	5864d8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x1d20>
  58816c:	e59a2008 	ldr	r2, [sl, #8]
  588170:	e3520000 	cmp	r2, #0	; 0x0
  588174:	cafff93b 	bgt	586668 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x1eb0>
  588178:	eafff94f 	b	5866bc <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x1f04>
  58817c:	e3520001 	cmp	r2, #1	; 0x1
  588180:	e280500c 	add	r5, r0, #12	; 0xc
  588184:	e287100c 	add	r1, r7, #12	; 0xc
  588188:	0a00009a 	beq	5883f8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3c40>
  58818c:	e1a00005 	mov	r0, r5
  588190:	ebf7a387 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  588194:	e5972000 	ldr	r2, [r7]
  588198:	eafffedb 	b	587d0c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3554>
  58819c:	e3520001 	cmp	r2, #1	; 0x1
  5881a0:	e280600c 	add	r6, r0, #12	; 0xc
  5881a4:	e288100c 	add	r1, r8, #12	; 0xc
  5881a8:	0a00008a 	beq	5883d8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3c20>
  5881ac:	e1a00006 	mov	r0, r6
  5881b0:	ebf7a37f 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  5881b4:	e5982000 	ldr	r2, [r8]
  5881b8:	eafff7a4 	b	586050 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x1898>
  5881bc:	e3520001 	cmp	r2, #1	; 0x1
  5881c0:	e280500c 	add	r5, r0, #12	; 0xc
  5881c4:	e287100c 	add	r1, r7, #12	; 0xc
  5881c8:	0a000086 	beq	5883e8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3c30>
  5881cc:	e1a00005 	mov	r0, r5
  5881d0:	ebf7a377 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  5881d4:	e5972000 	ldr	r2, [r7]
  5881d8:	eafff827 	b	58627c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x1ac4>
  5881dc:	e3520001 	cmp	r2, #1	; 0x1
  5881e0:	e280500c 	add	r5, r0, #12	; 0xc
  5881e4:	e28a100c 	add	r1, sl, #12	; 0xc
  5881e8:	0a000086 	beq	588408 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3c50>
  5881ec:	e1a00005 	mov	r0, r5
  5881f0:	e58d300c 	str	r3, [sp, #12]
  5881f4:	ebf7a36e 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  5881f8:	e59a2000 	ldr	r2, [sl]
  5881fc:	e59d300c 	ldr	r3, [sp, #12]
  588200:	eafffeda 	b	587d70 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x35b8>
  588204:	e59a2008 	ldr	r2, [sl, #8]
  588208:	e3520000 	cmp	r2, #0	; 0x0
  58820c:	cafff9c3 	bgt	586920 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2168>
  588210:	eafff9d7 	b	586974 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x21bc>
  588214:	e5992008 	ldr	r2, [r9, #8]
  588218:	e3520000 	cmp	r2, #0	; 0x0
  58821c:	cafff9ff 	bgt	586a20 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2268>
  588220:	eafffa14 	b	586a78 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x22c0>
  588224:	e3520001 	cmp	r2, #1	; 0x1
  588228:	e280700c 	add	r7, r0, #12	; 0xc
  58822c:	e289100c 	add	r1, r9, #12	; 0xc
  588230:	0a000080 	beq	588438 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3c80>
  588234:	e1a00007 	mov	r0, r7
  588238:	e58d300c 	str	r3, [sp, #12]
  58823c:	ebf7a35c 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  588240:	e5992000 	ldr	r2, [r9]
  588244:	e59d300c 	ldr	r3, [sp, #12]
  588248:	eafff8d6 	b	5865a8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x1df0>
  58824c:	e3520001 	cmp	r2, #1	; 0x1
  588250:	e280700c 	add	r7, r0, #12	; 0xc
  588254:	e28a100c 	add	r1, sl, #12	; 0xc
  588258:	0a000072 	beq	588428 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3c70>
  58825c:	e1a00007 	mov	r0, r7
  588260:	ebf7a353 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  588264:	e59a2000 	ldr	r2, [sl]
  588268:	eafff908 	b	586690 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x1ed8>
  58826c:	e3520001 	cmp	r2, #1	; 0x1
  588270:	e280700c 	add	r7, r0, #12	; 0xc
  588274:	e28a100c 	add	r1, sl, #12	; 0xc
  588278:	0a000066 	beq	588418 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3c60>
  58827c:	e1a00007 	mov	r0, r7
  588280:	ebf7a34b 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  588284:	e59a2000 	ldr	r2, [sl]
  588288:	eafffef8 	b	587e70 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x36b8>
  58828c:	e5982008 	ldr	r2, [r8, #8]
  588290:	e3520000 	cmp	r2, #0	; 0x0
  588294:	cafffadb 	bgt	586e08 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2650>
  588298:	eafffaf0 	b	586e60 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x26a8>
  58829c:	e5982008 	ldr	r2, [r8, #8]
  5882a0:	e3520000 	cmp	r2, #0	; 0x0
  5882a4:	cafffec7 	bgt	587dc8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3610>
  5882a8:	eafffedb 	b	587e1c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3664>
  5882ac:	e5973008 	ldr	r3, [r7, #8]
  5882b0:	e3530000 	cmp	r3, #0	; 0x0
  5882b4:	d59d3034 	ldrle	r3, [sp, #52]
  5882b8:	caffff28 	bgt	587f60 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x37a8>
  5882bc:	eafffaaa 	b	586d6c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x25b4>
  5882c0:	e5962008 	ldr	r2, [r6, #8]
  5882c4:	e3520000 	cmp	r2, #0	; 0x0
  5882c8:	cafffb09 	bgt	586ef4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x273c>
  5882cc:	eafffba2 	b	58715c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x29a4>
  5882d0:	e3520001 	cmp	r2, #1	; 0x1
  5882d4:	e280700c 	add	r7, r0, #12	; 0xc
  5882d8:	e289100c 	add	r1, r9, #12	; 0xc
  5882dc:	0a000059 	beq	588448 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3c90>
  5882e0:	e1a00007 	mov	r0, r7
  5882e4:	e58d300c 	str	r3, [sp, #12]
  5882e8:	ebf7a331 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  5882ec:	e5992000 	ldr	r2, [r9]
  5882f0:	e59d300c 	ldr	r3, [sp, #12]
  5882f4:	eafff9d4 	b	586a4c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2294>
  5882f8:	e3520001 	cmp	r2, #1	; 0x1
  5882fc:	e280700c 	add	r7, r0, #12	; 0xc
  588300:	e28a100c 	add	r1, sl, #12	; 0xc
  588304:	0a000053 	beq	588458 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3ca0>
  588308:	e1a00007 	mov	r0, r7
  58830c:	ebf7a328 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  588310:	e59a2000 	ldr	r2, [sl]
  588314:	eafff98b 	b	586948 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2190>
  588318:	e3520001 	cmp	r2, #1	; 0x1
  58831c:	e280500c 	add	r5, r0, #12	; 0xc
  588320:	e288100c 	add	r1, r8, #12	; 0xc
  588324:	0a00004f 	beq	588468 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3cb0>
  588328:	e1a00005 	mov	r0, r5
  58832c:	e58d300c 	str	r3, [sp, #12]
  588330:	ebf7a31f 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  588334:	e5982000 	ldr	r2, [r8]
  588338:	e59d300c 	ldr	r3, [sp, #12]
  58833c:	eafffeac 	b	587df4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x363c>
  588340:	e3520001 	cmp	r2, #1	; 0x1
  588344:	e280500c 	add	r5, r0, #12	; 0xc
  588348:	e287100c 	add	r1, r7, #12	; 0xc
  58834c:	0a00004d 	beq	588488 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3cd0>
  588350:	e1a00005 	mov	r0, r5
  588354:	ebf7a316 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  588358:	e5972000 	ldr	r2, [r7]
  58835c:	eaffff09 	b	587f88 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x37d0>
  588360:	e3520001 	cmp	r2, #1	; 0x1
  588364:	e280500c 	add	r5, r0, #12	; 0xc
  588368:	e286100c 	add	r1, r6, #12	; 0xc
  58836c:	0a000049 	beq	588498 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3ce0>
  588370:	e1a00005 	mov	r0, r5
  588374:	ebf7a30e 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  588378:	e5962000 	ldr	r2, [r6]
  58837c:	eafffb6b 	b	587130 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2978>
  588380:	e3520001 	cmp	r2, #1	; 0x1
  588384:	e280500c 	add	r5, r0, #12	; 0xc
  588388:	e288100c 	add	r1, r8, #12	; 0xc
  58838c:	0a000039 	beq	588478 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3cc0>
  588390:	e1a00005 	mov	r0, r5
  588394:	e58d300c 	str	r3, [sp, #12]
  588398:	ebf7a305 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  58839c:	e5982000 	ldr	r2, [r8]
  5883a0:	e59d300c 	ldr	r3, [sp, #12]
  5883a4:	eafffaa2 	b	586e34 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x267c>
  5883a8:	e5d9200c 	ldrb	r2, [r9, #12]
  5883ac:	e5c0200c 	strb	r2, [r0, #12]
  5883b0:	e5992000 	ldr	r2, [r9]
  5883b4:	eafffe25 	b	587c50 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3498>
  5883b8:	e5d8200c 	ldrb	r2, [r8, #12]
  5883bc:	e5c0200c 	strb	r2, [r0, #12]
  5883c0:	e5982000 	ldr	r2, [r8]
  5883c4:	eafffe06 	b	587be4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x342c>
  5883c8:	e5d8200c 	ldrb	r2, [r8, #12]
  5883cc:	e5c0200c 	strb	r2, [r0, #12]
  5883d0:	e5982000 	ldr	r2, [r8]
  5883d4:	eafff6ad 	b	585e90 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x16d8>
  5883d8:	e5d8300c 	ldrb	r3, [r8, #12]
  5883dc:	e5c0300c 	strb	r3, [r0, #12]
  5883e0:	e5982000 	ldr	r2, [r8]
  5883e4:	eafff719 	b	586050 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x1898>
  5883e8:	e5d7300c 	ldrb	r3, [r7, #12]
  5883ec:	e5c0300c 	strb	r3, [r0, #12]
  5883f0:	e5972000 	ldr	r2, [r7]
  5883f4:	eafff7a0 	b	58627c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x1ac4>
  5883f8:	e5d7300c 	ldrb	r3, [r7, #12]
  5883fc:	e5c0300c 	strb	r3, [r0, #12]
  588400:	e5972000 	ldr	r2, [r7]
  588404:	eafffe40 	b	587d0c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3554>
  588408:	e5da200c 	ldrb	r2, [sl, #12]
  58840c:	e5c0200c 	strb	r2, [r0, #12]
  588410:	e59a2000 	ldr	r2, [sl]
  588414:	eafffe55 	b	587d70 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x35b8>
  588418:	e5da300c 	ldrb	r3, [sl, #12]
  58841c:	e5c0300c 	strb	r3, [r0, #12]
  588420:	e59a2000 	ldr	r2, [sl]
  588424:	eafffe91 	b	587e70 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x36b8>
  588428:	e5da300c 	ldrb	r3, [sl, #12]
  58842c:	e5c0300c 	strb	r3, [r0, #12]
  588430:	e59a2000 	ldr	r2, [sl]
  588434:	eafff895 	b	586690 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x1ed8>
  588438:	e5d9200c 	ldrb	r2, [r9, #12]
  58843c:	e5c0200c 	strb	r2, [r0, #12]
  588440:	e5992000 	ldr	r2, [r9]
  588444:	eafff857 	b	5865a8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x1df0>
  588448:	e5d9200c 	ldrb	r2, [r9, #12]
  58844c:	e5c0200c 	strb	r2, [r0, #12]
  588450:	e5992000 	ldr	r2, [r9]
  588454:	eafff97c 	b	586a4c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2294>
  588458:	e5da300c 	ldrb	r3, [sl, #12]
  58845c:	e5c0300c 	strb	r3, [r0, #12]
  588460:	e59a2000 	ldr	r2, [sl]
  588464:	eafff937 	b	586948 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2190>
  588468:	e5d8200c 	ldrb	r2, [r8, #12]
  58846c:	e5c0200c 	strb	r2, [r0, #12]
  588470:	e5982000 	ldr	r2, [r8]
  588474:	eafffe5e 	b	587df4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x363c>
  588478:	e5d8200c 	ldrb	r2, [r8, #12]
  58847c:	e5c0200c 	strb	r2, [r0, #12]
  588480:	e5982000 	ldr	r2, [r8]
  588484:	eafffa6a 	b	586e34 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x267c>
  588488:	e5d7300c 	ldrb	r3, [r7, #12]
  58848c:	e5c0300c 	strb	r3, [r0, #12]
  588490:	e5972000 	ldr	r2, [r7]
  588494:	eafffebb 	b	587f88 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x37d0>
  588498:	e5d6300c 	ldrb	r3, [r6, #12]
  58849c:	e5c0300c 	strb	r3, [r0, #12]
  5884a0:	e5962000 	ldr	r2, [r6]
  5884a4:	eafffb21 	b	587130 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x2978>
  5884a8:	e59f1920 	ldr	r1, [pc, #2336]	; 588dd0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x4618>
  5884ac:	e1a00005 	mov	r0, r5
  5884b0:	e59d202c 	ldr	r2, [sp, #44]
  5884b4:	e08f1001 	add	r1, pc, r1
  5884b8:	ebf80d02 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  5884bc:	e5950064 	ldr	r0, [r5, #100]
  5884c0:	ebff8a0f 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  5884c4:	e3500000 	cmp	r0, #0	; 0x0
  5884c8:	0afff45b 	beq	58563c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0xe84>
  5884cc:	e59f1900 	ldr	r1, [pc, #2304]	; 588dd4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x461c>
  5884d0:	e1a00005 	mov	r0, r5
  5884d4:	e59d202c 	ldr	r2, [sp, #44]
  5884d8:	e08f1001 	add	r1, pc, r1
  5884dc:	ebf80cf9 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  5884e0:	eafff455 	b	58563c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0xe84>
  5884e4:	e5950064 	ldr	r0, [r5, #100]
  5884e8:	ebf90d4b 	bl	3cba1c <_ZNK11LevelObject7isActorEv>
  5884ec:	e3500000 	cmp	r0, #0	; 0x0
  5884f0:	0a000024 	beq	588588 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3dd0>
  5884f4:	e59f18dc 	ldr	r1, [pc, #2268]	; 588dd8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x4620>
  5884f8:	e1a00005 	mov	r0, r5
  5884fc:	e59d202c 	ldr	r2, [sp, #44]
  588500:	e08f1001 	add	r1, pc, r1
  588504:	ebf80cef 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  588508:	eafff1be 	b	584c08 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x450>
  58850c:	e59f18c8 	ldr	r1, [pc, #2248]	; 588ddc <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x4624>
  588510:	e1a00005 	mov	r0, r5
  588514:	e59d202c 	ldr	r2, [sp, #44]
  588518:	e08f1001 	add	r1, pc, r1
  58851c:	ebf80ce9 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  588520:	e59f18b8 	ldr	r1, [pc, #2232]	; 588de0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x4628>
  588524:	e1a00005 	mov	r0, r5
  588528:	e59d202c 	ldr	r2, [sp, #44]
  58852c:	e08f1001 	add	r1, pc, r1
  588530:	ebf80ce4 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  588534:	e59f18a8 	ldr	r1, [pc, #2216]	; 588de4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x462c>
  588538:	e1a00005 	mov	r0, r5
  58853c:	e59d202c 	ldr	r2, [sp, #44]
  588540:	e08f1001 	add	r1, pc, r1
  588544:	ebf80cdf 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  588548:	eafff193 	b	584b9c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3e4>
  58854c:	e28d7f4b 	add	r7, sp, #300	; 0x12c
  588550:	e5951064 	ldr	r1, [r5, #100]
  588554:	e1a00007 	mov	r0, r7
  588558:	e28d4f5b 	add	r4, sp, #364	; 0x16c
  58855c:	ebf915af 	bl	3cdc20 <_ZNK11LevelObject11getIdStringEv>
  588560:	e59f1880 	ldr	r1, [pc, #2176]	; 588de8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x4630>
  588564:	e1a02008 	mov	r2, r8
  588568:	e59d312c 	ldr	r3, [sp, #300]
  58856c:	e1a00004 	mov	r0, r4
  588570:	e08f1001 	add	r1, pc, r1
  588574:	e58d6000 	str	r6, [sp]
  588578:	ebf7a323 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  58857c:	e1a00007 	mov	r0, r7
  588580:	ebfb2881 	bl	45278c <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEED1Ev>
  588584:	eafff0c0 	b	58488c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0xd4>
  588588:	e59f185c 	ldr	r1, [pc, #2140]	; 588dec <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x4634>
  58858c:	e1a00005 	mov	r0, r5
  588590:	e59d202c 	ldr	r2, [sp, #44]
  588594:	e08f1001 	add	r1, pc, r1
  588598:	ebf80cca 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  58859c:	eafff199 	b	584c08 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x450>
  5885a0:	e59f1848 	ldr	r1, [pc, #2120]	; 588df0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x4638>
  5885a4:	e1a00005 	mov	r0, r5
  5885a8:	e59f4844 	ldr	r4, [pc, #2116]	; 588df4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x463c>
  5885ac:	e08f1001 	add	r1, pc, r1
  5885b0:	ebff5f13 	bl	560204 <_ZN3glf8debugger9Tweakable9PushGroupEPKc>
  5885b4:	e59f383c 	ldr	r3, [pc, #2108]	; 588df8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x4640>
  5885b8:	e59de03c 	ldr	lr, [sp, #60]
  5885bc:	e08f4004 	add	r4, pc, r4
  5885c0:	e1a00005 	mov	r0, r5
  5885c4:	e1a01004 	mov	r1, r4
  5885c8:	e79e2003 	ldr	r2, [lr, r3]
  5885cc:	ebf80c8a 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  5885d0:	e59f2824 	ldr	r2, [pc, #2084]	; 588dfc <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x4644>
  5885d4:	e59f3824 	ldr	r3, [pc, #2084]	; 588e00 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x4648>
  5885d8:	e1a01004 	mov	r1, r4
  5885dc:	e08f2002 	add	r2, pc, r2
  5885e0:	e1a00005 	mov	r0, r5
  5885e4:	e08f3003 	add	r3, pc, r3
  5885e8:	ebf80d4f 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  5885ec:	e595303c 	ldr	r3, [r5, #60]
  5885f0:	e593301c 	ldr	r3, [r3, #28]
  5885f4:	e585303c 	str	r3, [r5, #60]
  5885f8:	eafffd42 	b	587b08 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3350>
  5885fc:	e59f4800 	ldr	r4, [pc, #2048]	; 588e04 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x464c>
  588600:	e1a00005 	mov	r0, r5
  588604:	e2852f62 	add	r2, r5, #392	; 0x188
  588608:	e59fa7f8 	ldr	sl, [pc, #2040]	; 588e08 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x4650>
  58860c:	e08f4004 	add	r4, pc, r4
  588610:	e59f97f4 	ldr	r9, [pc, #2036]	; 588e0c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x4654>
  588614:	e1a01004 	mov	r1, r4
  588618:	e08fa00a 	add	sl, pc, sl
  58861c:	ebff5ea9 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  588620:	e1a03006 	mov	r3, r6
  588624:	e1a00005 	mov	r0, r5
  588628:	e1a01004 	mov	r1, r4
  58862c:	e1a02008 	mov	r2, r8
  588630:	e28d4f6b 	add	r4, sp, #428	; 0x1ac
  588634:	ebf80d3c 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  588638:	e5952064 	ldr	r2, [r5, #100]
  58863c:	e1a00005 	mov	r0, r5
  588640:	e1a0100a 	mov	r1, sl
  588644:	e2822c06 	add	r2, r2, #1536	; 0x600
  588648:	e08f9009 	add	r9, pc, r9
  58864c:	e282200c 	add	r2, r2, #12	; 0xc
  588650:	ebff5e9c 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  588654:	e1a03006 	mov	r3, r6
  588658:	e1a00005 	mov	r0, r5
  58865c:	e1a0100a 	mov	r1, sl
  588660:	e1a02008 	mov	r2, r8
  588664:	ebf80d30 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  588668:	e59f17a0 	ldr	r1, [pc, #1952]	; 588e10 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x4658>
  58866c:	e3a02005 	mov	r2, #5	; 0x5
  588670:	e1a00004 	mov	r0, r4
  588674:	e08f1001 	add	r1, pc, r1
  588678:	ebf7a2e3 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  58867c:	e1a00005 	mov	r0, r5
  588680:	e1a01009 	mov	r1, r9
  588684:	e2852e19 	add	r2, r5, #400	; 0x190
  588688:	ebff5e8e 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  58868c:	e1a00005 	mov	r0, r5
  588690:	e1a01009 	mov	r1, r9
  588694:	e1a02004 	mov	r2, r4
  588698:	e1a03006 	mov	r3, r6
  58869c:	ebf80d22 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  5886a0:	eafff0c7 	b	5849c4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x20c>
  5886a4:	e1a02005 	mov	r2, r5
  5886a8:	e59f1764 	ldr	r1, [pc, #1892]	; 588e14 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x465c>
  5886ac:	e1a00005 	mov	r0, r5
  5886b0:	e3e03000 	mvn	r3, #0	; 0x0
  5886b4:	e08f1001 	add	r1, pc, r1
  5886b8:	e5a231c4 	str	r3, [r2, #452]!
  5886bc:	e28d305c 	add	r3, sp, #92	; 0x5c
  5886c0:	e58d301c 	str	r3, [sp, #28]
  5886c4:	ebff5e7f 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  5886c8:	e59d001c 	ldr	r0, [sp, #28]
  5886cc:	eb00423b 	bl	598fc0 <_ZSt22__uninitialized_move_aIPN12CharacterTab10ModuleInfoES2_13GameAllocatorIS1_EET0_T_S6_S5_RT1_+0xd4c>
  5886d0:	e59f6740 	ldr	r6, [pc, #1856]	; 588e18 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x4660>
  5886d4:	e59dc03c 	ldr	ip, [sp, #60]
  5886d8:	e79c3006 	ldr	r3, [ip, r6]
  5886dc:	e893000c 	ldm	r3, {r2, r3}
  5886e0:	e0623003 	rsb	r3, r2, r3
  5886e4:	e1b03123 	lsrs	r3, r3, #2
  5886e8:	0a000023 	beq	58877c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3fc4>
  5886ec:	e59f3728 	ldr	r3, [pc, #1832]	; 588e1c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x4664>
  5886f0:	e3a0a000 	mov	sl, #0	; 0x0
  5886f4:	e59f9724 	ldr	r9, [pc, #1828]	; 588e20 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x4668>
  5886f8:	e1a0800a 	mov	r8, sl
  5886fc:	e59de01c 	ldr	lr, [sp, #28]
  588700:	e08f3003 	add	r3, pc, r3
  588704:	e58d7014 	str	r7, [sp, #20]
  588708:	e08f9009 	add	r9, pc, r9
  58870c:	e58d4018 	str	r4, [sp, #24]
  588710:	e28eb008 	add	fp, lr, #8	; 0x8
  588714:	e1a0400c 	mov	r4, ip
  588718:	e1a07003 	mov	r7, r3
  58871c:	e1a01008 	mov	r1, r8
  588720:	e1a0000b 	mov	r0, fp
  588724:	eb1b74ee 	bl	c65ae4 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2d9a8>
  588728:	e1a01009 	mov	r1, r9
  58872c:	eb1b78cd 	bl	c66a68 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e92c>
  588730:	e7943006 	ldr	r3, [r4, r6]
  588734:	e5933000 	ldr	r3, [r3]
  588738:	e793310a 	ldr	r3, [r3, sl, lsl #2]
  58873c:	e5931030 	ldr	r1, [r3, #48]
  588740:	eb1b78c8 	bl	c66a68 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e92c>
  588744:	e1a01007 	mov	r1, r7
  588748:	eb1b78c6 	bl	c66a68 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e92c>
  58874c:	e59531c4 	ldr	r3, [r5, #452]
  588750:	e3730001 	cmn	r3, #1	; 0x1
  588754:	e7943006 	ldr	r3, [r4, r6]
  588758:	058581c4 	streq	r8, [r5, #452]
  58875c:	e2888001 	add	r8, r8, #1	; 0x1
  588760:	e1a0a008 	mov	sl, r8
  588764:	e893000c 	ldm	r3, {r2, r3}
  588768:	e0623003 	rsb	r3, r2, r3
  58876c:	e1580143 	cmp	r8, r3, asr #2
  588770:	3affffe9 	bcc	58871c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3f64>
  588774:	e59d7014 	ldr	r7, [sp, #20]
  588778:	e59d4018 	ldr	r4, [sp, #24]
  58877c:	e59d201c 	ldr	r2, [sp, #28]
  588780:	e28d0f4a 	add	r0, sp, #296	; 0x128
  588784:	e282100c 	add	r1, r2, #12	; 0xc
  588788:	eb1b8a62 	bl	c6b118 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fdc>
  58878c:	e59f1690 	ldr	r1, [pc, #1680]	; 588e24 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x466c>
  588790:	e59f3690 	ldr	r3, [pc, #1680]	; 588e28 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x4670>
  588794:	e1a00005 	mov	r0, r5
  588798:	e59d2128 	ldr	r2, [sp, #296]
  58879c:	e08f1001 	add	r1, pc, r1
  5887a0:	e08f3003 	add	r3, pc, r3
  5887a4:	ebf80ce0 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  5887a8:	e59d0128 	ldr	r0, [sp, #296]
  5887ac:	e28d1f4f 	add	r1, sp, #316	; 0x13c
  5887b0:	e240000c 	sub	r0, r0, #12	; 0xc
  5887b4:	eb1b95ef 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  5887b8:	e59f166c 	ldr	r1, [pc, #1644]	; 588e2c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x4674>
  5887bc:	e1a00005 	mov	r0, r5
  5887c0:	e59d202c 	ldr	r2, [sp, #44]
  5887c4:	e08f1001 	add	r1, pc, r1
  5887c8:	ebf80c3e 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  5887cc:	e59d001c 	ldr	r0, [sp, #28]
  5887d0:	eb1b8422 	bl	c69860 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31724>
  5887d4:	eafff118 	b	584c3c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x484>
  5887d8:	e59f1650 	ldr	r1, [pc, #1616]	; 588e30 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x4678>
  5887dc:	e1a00005 	mov	r0, r5
  5887e0:	e59d202c 	ldr	r2, [sp, #44]
  5887e4:	e08f1001 	add	r1, pc, r1
  5887e8:	ebf80c36 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  5887ec:	e59f1640 	ldr	r1, [pc, #1600]	; 588e34 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x467c>
  5887f0:	e1a00005 	mov	r0, r5
  5887f4:	e59d202c 	ldr	r2, [sp, #44]
  5887f8:	e08f1001 	add	r1, pc, r1
  5887fc:	ebf80c31 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  588800:	eafff0ee 	b	584bc0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x408>
  588804:	e59f162c 	ldr	r1, [pc, #1580]	; 588e38 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x4680>
  588808:	e1a00005 	mov	r0, r5
  58880c:	e59d202c 	ldr	r2, [sp, #44]
  588810:	e08f1001 	add	r1, pc, r1
  588814:	ebf80c2b 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  588818:	e59f161c 	ldr	r1, [pc, #1564]	; 588e3c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x4684>
  58881c:	e1a00005 	mov	r0, r5
  588820:	e59d202c 	ldr	r2, [sp, #44]
  588824:	e08f1001 	add	r1, pc, r1
  588828:	ebf80c26 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  58882c:	eafff47f 	b	585a30 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x1278>
  588830:	e59f1608 	ldr	r1, [pc, #1544]	; 588e40 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x4688>
  588834:	e1a00005 	mov	r0, r5
  588838:	e59d202c 	ldr	r2, [sp, #44]
  58883c:	e08f1001 	add	r1, pc, r1
  588840:	ebf80c20 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  588844:	eafff36f 	b	585608 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0xe50>
  588848:	e59f15f4 	ldr	r1, [pc, #1524]	; 588e44 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x468c>
  58884c:	e1a00005 	mov	r0, r5
  588850:	e59d202c 	ldr	r2, [sp, #44]
  588854:	e08f1001 	add	r1, pc, r1
  588858:	e59f65e8 	ldr	r6, [pc, #1512]	; 588e48 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x4690>
  58885c:	ebf80c19 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  588860:	e59f15e4 	ldr	r1, [pc, #1508]	; 588e4c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x4694>
  588864:	e1a00005 	mov	r0, r5
  588868:	e59d202c 	ldr	r2, [sp, #44]
  58886c:	e08f1001 	add	r1, pc, r1
  588870:	e59f85d8 	ldr	r8, [pc, #1496]	; 588e50 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x4698>
  588874:	ebf80c13 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  588878:	e59dc03c 	ldr	ip, [sp, #60]
  58887c:	e59f35d0 	ldr	r3, [pc, #1488]	; 588e54 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x469c>
  588880:	e08f6006 	add	r6, pc, r6
  588884:	e59fa5cc 	ldr	sl, [pc, #1484]	; 588e58 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x46a0>
  588888:	e08f8008 	add	r8, pc, r8
  58888c:	e1a00005 	mov	r0, r5
  588890:	e1a01006 	mov	r1, r6
  588894:	e79c2003 	ldr	r2, [ip, r3]
  588898:	e08fa00a 	add	sl, pc, sl
  58889c:	ebff5e09 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  5888a0:	e1a01006 	mov	r1, r6
  5888a4:	e1a00005 	mov	r0, r5
  5888a8:	e1a02008 	mov	r2, r8
  5888ac:	e1a0300a 	mov	r3, sl
  5888b0:	e59f65a4 	ldr	r6, [pc, #1444]	; 588e5c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x46a4>
  5888b4:	ebf80c9c 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  5888b8:	e59f35a0 	ldr	r3, [pc, #1440]	; 588e60 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x46a8>
  5888bc:	e59de03c 	ldr	lr, [sp, #60]
  5888c0:	e08f6006 	add	r6, pc, r6
  5888c4:	e1a00005 	mov	r0, r5
  5888c8:	e1a01006 	mov	r1, r6
  5888cc:	e79e2003 	ldr	r2, [lr, r3]
  5888d0:	ebff5dfc 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  5888d4:	e1a00005 	mov	r0, r5
  5888d8:	e1a01006 	mov	r1, r6
  5888dc:	e1a02008 	mov	r2, r8
  5888e0:	e1a0300a 	mov	r3, sl
  5888e4:	ebf80c90 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  5888e8:	eafff280 	b	5852f0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0xb38>
  5888ec:	e5952064 	ldr	r2, [r5, #100]
  5888f0:	e1a00005 	mov	r0, r5
  5888f4:	e59f6568 	ldr	r6, [pc, #1384]	; 588e64 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x46ac>
  5888f8:	e2822ea3 	add	r2, r2, #2608	; 0xa30
  5888fc:	e59f9564 	ldr	r9, [pc, #1380]	; 588e68 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x46b0>
  588900:	e08f6006 	add	r6, pc, r6
  588904:	e282200c 	add	r2, r2, #12	; 0xc
  588908:	e1a01006 	mov	r1, r6
  58890c:	e08f9009 	add	r9, pc, r9
  588910:	ebf80bb9 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  588914:	e1a03008 	mov	r3, r8
  588918:	e1a00005 	mov	r0, r5
  58891c:	e1a01006 	mov	r1, r6
  588920:	e1a0200a 	mov	r2, sl
  588924:	ebf80c80 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  588928:	e5952064 	ldr	r2, [r5, #100]
  58892c:	e1a00005 	mov	r0, r5
  588930:	e1a01009 	mov	r1, r9
  588934:	e2822d29 	add	r2, r2, #2624	; 0xa40
  588938:	ebf80baf 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  58893c:	e1a00005 	mov	r0, r5
  588940:	e1a01009 	mov	r1, r9
  588944:	e1a0200a 	mov	r2, sl
  588948:	e1a03008 	mov	r3, r8
  58894c:	ebf80c76 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  588950:	eafff262 	b	5852e0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0xb28>
  588954:	e59d1028 	ldr	r1, [sp, #40]
  588958:	e1a00005 	mov	r0, r5
  58895c:	e281200c 	add	r2, r1, #12	; 0xc
  588960:	e59f1504 	ldr	r1, [pc, #1284]	; 588e6c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x46b4>
  588964:	e08f1001 	add	r1, pc, r1
  588968:	ebf80c09 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  58896c:	eafff22b 	b	585220 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0xa68>
  588970:	e59dc03c 	ldr	ip, [sp, #60]
  588974:	e1a00005 	mov	r0, r5
  588978:	e59f34f0 	ldr	r3, [pc, #1264]	; 588e70 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x46b8>
  58897c:	e59fe4f0 	ldr	lr, [pc, #1264]	; 588e74 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x46bc>
  588980:	e59f14f0 	ldr	r1, [pc, #1264]	; 588e78 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x46c0>
  588984:	e79c2003 	ldr	r2, [ip, r3]
  588988:	e08f1001 	add	r1, pc, r1
  58898c:	e58de048 	str	lr, [sp, #72]
  588990:	ebf80bff 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  588994:	e59de03c 	ldr	lr, [sp, #60]
  588998:	e59f34dc 	ldr	r3, [pc, #1244]	; 588e7c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x46c4>
  58899c:	e1a00005 	mov	r0, r5
  5889a0:	e59f14d8 	ldr	r1, [pc, #1240]	; 588e80 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x46c8>
  5889a4:	e59f64d8 	ldr	r6, [pc, #1240]	; 588e84 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x46cc>
  5889a8:	e79e2003 	ldr	r2, [lr, r3]
  5889ac:	e08f1001 	add	r1, pc, r1
  5889b0:	ebf80bf7 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  5889b4:	e59f34cc 	ldr	r3, [pc, #1228]	; 588e88 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x46d0>
  5889b8:	e59d103c 	ldr	r1, [sp, #60]
  5889bc:	e1a00005 	mov	r0, r5
  5889c0:	e08f6006 	add	r6, pc, r6
  5889c4:	e59fa4c0 	ldr	sl, [pc, #1216]	; 588e8c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x46d4>
  5889c8:	e7912003 	ldr	r2, [r1, r3]
  5889cc:	e08fa00a 	add	sl, pc, sl
  5889d0:	e59f14b8 	ldr	r1, [pc, #1208]	; 588e90 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x46d8>
  5889d4:	e08f1001 	add	r1, pc, r1
  5889d8:	ebf80bed 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  5889dc:	ebfb612e 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5889e0:	e59dc03c 	ldr	ip, [sp, #60]
  5889e4:	e59d2048 	ldr	r2, [sp, #72]
  5889e8:	e79c3002 	ldr	r3, [ip, r2]
  5889ec:	e1a09000 	mov	r9, r0
  5889f0:	e5930000 	ldr	r0, [r3]
  5889f4:	ebfcbb34 	bl	4b76cc <_ZN6Player13getReputationEv>
  5889f8:	e1a01000 	mov	r1, r0
  5889fc:	e1a00009 	mov	r0, r9
  588a00:	ebfb6969 	bl	462fac <_ZNK12StoryManager8getLevelEi>
  588a04:	e1a02005 	mov	r2, r5
  588a08:	e1a01006 	mov	r1, r6
  588a0c:	e5a201c0 	str	r0, [r2, #448]!
  588a10:	e1a00005 	mov	r0, r5
  588a14:	ebff5dab 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  588a18:	e59f2474 	ldr	r2, [pc, #1140]	; 588e94 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x46dc>
  588a1c:	e1a03008 	mov	r3, r8
  588a20:	e1a01006 	mov	r1, r6
  588a24:	e08f2002 	add	r2, pc, r2
  588a28:	e1a00005 	mov	r0, r5
  588a2c:	ebf80c3e 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  588a30:	e59f1460 	ldr	r1, [pc, #1120]	; 588e98 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x46e0>
  588a34:	e1a00005 	mov	r0, r5
  588a38:	e59d202c 	ldr	r2, [sp, #44]
  588a3c:	e08f1001 	add	r1, pc, r1
  588a40:	ebf80ba0 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  588a44:	e59f1450 	ldr	r1, [pc, #1104]	; 588e9c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x46e4>
  588a48:	e1a00005 	mov	r0, r5
  588a4c:	e59d202c 	ldr	r2, [sp, #44]
  588a50:	e08f1001 	add	r1, pc, r1
  588a54:	ebf80b9b 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  588a58:	e59f1440 	ldr	r1, [pc, #1088]	; 588ea0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x46e8>
  588a5c:	e59d202c 	ldr	r2, [sp, #44]
  588a60:	e1a00005 	mov	r0, r5
  588a64:	e08f1001 	add	r1, pc, r1
  588a68:	ebf80b96 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  588a6c:	e1a00005 	mov	r0, r5
  588a70:	e1a0100a 	mov	r1, sl
  588a74:	ebff5de2 	bl	560204 <_ZN3glf8debugger9Tweakable9PushGroupEPKc>
  588a78:	e1a02005 	mov	r2, r5
  588a7c:	e3a0300f 	mov	r3, #15	; 0xf
  588a80:	e1a0100a 	mov	r1, sl
  588a84:	e5a231c8 	str	r3, [r2, #456]!
  588a88:	e1a00005 	mov	r0, r5
  588a8c:	ebff5d8d 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  588a90:	e59f140c 	ldr	r1, [pc, #1036]	; 588ea4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x46ec>
  588a94:	e1a00005 	mov	r0, r5
  588a98:	e59d202c 	ldr	r2, [sp, #44]
  588a9c:	e08f1001 	add	r1, pc, r1
  588aa0:	ebf80b88 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  588aa4:	e59f13fc 	ldr	r1, [pc, #1020]	; 588ea8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x46f0>
  588aa8:	e1a00005 	mov	r0, r5
  588aac:	e59d202c 	ldr	r2, [sp, #44]
  588ab0:	e08f1001 	add	r1, pc, r1
  588ab4:	ebf80b83 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  588ab8:	e595303c 	ldr	r3, [r5, #60]
  588abc:	e593301c 	ldr	r3, [r3, #28]
  588ac0:	e585303c 	str	r3, [r5, #60]
  588ac4:	eafff1af 	b	585188 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x9d0>
  588ac8:	e59f13dc 	ldr	r1, [pc, #988]	; 588eac <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x46f4>
  588acc:	e1a00005 	mov	r0, r5
  588ad0:	e28d2e12 	add	r2, sp, #288	; 0x120
  588ad4:	e58d202c 	str	r2, [sp, #44]
  588ad8:	e08f1001 	add	r1, pc, r1
  588adc:	e2857058 	add	r7, r5, #88	; 0x58
  588ae0:	ebff5dc7 	bl	560204 <_ZN3glf8debugger9Tweakable9PushGroupEPKc>
  588ae4:	e5950064 	ldr	r0, [r5, #100]
  588ae8:	ebff6b25 	bl	563784 <_ZN9Character18GetModularSkinMeshEv>
  588aec:	e3a04000 	mov	r4, #0	; 0x0
  588af0:	e59fb3b8 	ldr	fp, [pc, #952]	; 588eb0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x46f8>
  588af4:	e08fb00b 	add	fp, pc, fp
  588af8:	e1a06000 	mov	r6, r0
  588afc:	eb091005 	bl	7ccb18 <_ZNK6glitch7collada28CModularSkinnedMeshSceneNode16getCategoryCountEv>
  588b00:	e59dc03c 	ldr	ip, [sp, #60]
  588b04:	e28d2d07 	add	r2, sp, #448	; 0x1c0
  588b08:	e59f33a4 	ldr	r3, [pc, #932]	; 588eb4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x46fc>
  588b0c:	e79c3003 	ldr	r3, [ip, r3]
  588b10:	e283300c 	add	r3, r3, #12	; 0xc
  588b14:	e52230a8 	str	r3, [r2, #-168]!
  588b18:	e1a01000 	mov	r1, r0
  588b1c:	e1a00007 	mov	r0, r7
  588b20:	eb003507 	bl	595f44 <_ZNSt6vectorIN12CharacterTab10ModuleInfoE13GameAllocatorIS1_EE6resizeEjS1_>
  588b24:	e59d0118 	ldr	r0, [sp, #280]
  588b28:	e28d1d05 	add	r1, sp, #320	; 0x140
  588b2c:	e240000c 	sub	r0, r0, #12	; 0xc
  588b30:	ebf9f14a 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  588b34:	e59f337c 	ldr	r3, [pc, #892]	; 588eb8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x4700>
  588b38:	e1a00006 	mov	r0, r6
  588b3c:	e58d5014 	str	r5, [sp, #20]
  588b40:	e08f9003 	add	r9, pc, r3
  588b44:	e59f3370 	ldr	r3, [pc, #880]	; 588ebc <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x4704>
  588b48:	e08f3003 	add	r3, pc, r3
  588b4c:	e58d3020 	str	r3, [sp, #32]
  588b50:	eb090ff0 	bl	7ccb18 <_ZNK6glitch7collada28CModularSkinnedMeshSceneNode16getCategoryCountEv>
  588b54:	e1540000 	cmp	r4, r0
  588b58:	2a000056 	bcs	588cb8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x4500>
  588b5c:	e1a01004 	mov	r1, r4
  588b60:	e1a00006 	mov	r0, r6
  588b64:	eb090fe1 	bl	7ccaf0 <_ZNK6glitch7collada28CModularSkinnedMeshSceneNode15getCategoryNameEi>
  588b68:	e59de014 	ldr	lr, [sp, #20]
  588b6c:	e59d201c 	ldr	r2, [sp, #28]
  588b70:	e1a08184 	lsl	r8, r4, #3
  588b74:	e3a05000 	mov	r5, #0	; 0x0
  588b78:	e282a008 	add	sl, r2, #8	; 0x8
  588b7c:	e58d0018 	str	r0, [sp, #24]
  588b80:	e59e0058 	ldr	r0, [lr, #88]
  588b84:	e59d1018 	ldr	r1, [sp, #24]
  588b88:	e0800008 	add	r0, r0, r8
  588b8c:	ebf9b539 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  588b90:	e59d3014 	ldr	r3, [sp, #20]
  588b94:	e1a01004 	mov	r1, r4
  588b98:	e1a00006 	mov	r0, r6
  588b9c:	e5937058 	ldr	r7, [r3, #88]
  588ba0:	eb090fd6 	bl	7ccb00 <_ZNK6glitch7collada28CModularSkinnedMeshSceneNode18getCurrentModuleIdEi>
  588ba4:	e59d1018 	ldr	r1, [sp, #24]
  588ba8:	e0877008 	add	r7, r7, r8
  588bac:	e5870004 	str	r0, [r7, #4]
  588bb0:	e59d0014 	ldr	r0, [sp, #20]
  588bb4:	e5903058 	ldr	r3, [r0, #88]
  588bb8:	e0833008 	add	r3, r3, r8
  588bbc:	e2832004 	add	r2, r3, #4	; 0x4
  588bc0:	ebff5d40 	bl	5600c8 <_ZN3glf8debugger9Tweakable16RegisterVariableEPKcRi>
  588bc4:	e59d001c 	ldr	r0, [sp, #28]
  588bc8:	eb0040fc 	bl	598fc0 <_ZSt22__uninitialized_move_aIPN12CharacterTab10ModuleInfoES2_13GameAllocatorIS1_EET0_T_S6_S5_RT1_+0xd4c>
  588bcc:	ea00000a 	b	588bfc <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x4444>
  588bd0:	e1a00007 	mov	r0, r7
  588bd4:	ebf79e62 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  588bd8:	e1a01007 	mov	r1, r7
  588bdc:	e1a02000 	mov	r2, r0
  588be0:	e1a00008 	mov	r0, r8
  588be4:	eb1b767b 	bl	c665d8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e49c>
  588be8:	e3a02001 	mov	r2, #1	; 0x1
  588bec:	e1a00008 	mov	r0, r8
  588bf0:	e1a01009 	mov	r1, r9
  588bf4:	e0855002 	add	r5, r5, r2
  588bf8:	eb1b7676 	bl	c665d8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e49c>
  588bfc:	e1a00006 	mov	r0, r6
  588c00:	e1a01004 	mov	r1, r4
  588c04:	eb090fc5 	bl	7ccb20 <_ZNK6glitch7collada28CModularSkinnedMeshSceneNode22getCategoryModuleCountEi>
  588c08:	e1550000 	cmp	r5, r0
  588c0c:	2a000015 	bcs	588c68 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x44b0>
  588c10:	e1a02005 	mov	r2, r5
  588c14:	e1a01004 	mov	r1, r4
  588c18:	e1a00006 	mov	r0, r6
  588c1c:	eb090fbb 	bl	7ccb10 <_ZNK6glitch7collada28CModularSkinnedMeshSceneNode13getModuleNameEii>
  588c20:	e1a01005 	mov	r1, r5
  588c24:	e1a07000 	mov	r7, r0
  588c28:	e1a0000a 	mov	r0, sl
  588c2c:	eb1b73b9 	bl	c65b18 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2d9dc>
  588c30:	e1a0100b 	mov	r1, fp
  588c34:	e3a02001 	mov	r2, #1	; 0x1
  588c38:	e1a08000 	mov	r8, r0
  588c3c:	eb1b7665 	bl	c665d8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e49c>
  588c40:	e3570000 	cmp	r7, #0	; 0x0
  588c44:	1affffe1 	bne	588bd0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x4418>
  588c48:	e5983000 	ldr	r3, [r8]
  588c4c:	e513300c 	ldr	r3, [r3, #-12]
  588c50:	e0883003 	add	r3, r8, r3
  588c54:	e1a00003 	mov	r0, r3
  588c58:	e5931014 	ldr	r1, [r3, #20]
  588c5c:	e3811001 	orr	r1, r1, #1	; 0x1
  588c60:	eb1afecb 	bl	c48794 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x10658>
  588c64:	eaffffdf 	b	588be8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x4430>
  588c68:	e59dc01c 	ldr	ip, [sp, #28]
  588c6c:	e2844001 	add	r4, r4, #1	; 0x1
  588c70:	e59d002c 	ldr	r0, [sp, #44]
  588c74:	e28c100c 	add	r1, ip, #12	; 0xc
  588c78:	eb1b8926 	bl	c6b118 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fdc>
  588c7c:	e59d2120 	ldr	r2, [sp, #288]
  588c80:	e59d3020 	ldr	r3, [sp, #32]
  588c84:	e59d0014 	ldr	r0, [sp, #20]
  588c88:	e59d1018 	ldr	r1, [sp, #24]
  588c8c:	ebf80ba6 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  588c90:	e59d0120 	ldr	r0, [sp, #288]
  588c94:	e28d1e13 	add	r1, sp, #304	; 0x130
  588c98:	e240000c 	sub	r0, r0, #12	; 0xc
  588c9c:	eb1b94b5 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  588ca0:	e59d001c 	ldr	r0, [sp, #28]
  588ca4:	eb1b82ed 	bl	c69860 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31724>
  588ca8:	e1a00006 	mov	r0, r6
  588cac:	eb090f99 	bl	7ccb18 <_ZNK6glitch7collada28CModularSkinnedMeshSceneNode16getCategoryCountEv>
  588cb0:	e1540000 	cmp	r4, r0
  588cb4:	3affffa8 	bcc	588b5c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x43a4>
  588cb8:	e59d5014 	ldr	r5, [sp, #20]
  588cbc:	e595303c 	ldr	r3, [r5, #60]
  588cc0:	e5950064 	ldr	r0, [r5, #100]
  588cc4:	e593301c 	ldr	r3, [r3, #28]
  588cc8:	e585303c 	str	r3, [r5, #60]
  588ccc:	ebff880c 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  588cd0:	e3500000 	cmp	r0, #0	; 0x0
  588cd4:	0afffb8b 	beq	587b08 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3350>
  588cd8:	eafffe30 	b	5885a0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x3de8>
  588cdc:	e59f01dc 	ldr	r0, [pc, #476]	; 588ec0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x4708>
  588ce0:	e08f0000 	add	r0, pc, r0
  588ce4:	eb1ac211 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  588ce8:	e59f01d4 	ldr	r0, [pc, #468]	; 588ec4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x470c>
  588cec:	e08f0000 	add	r0, pc, r0
  588cf0:	eb1ac20e 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  588cf4:	e59f01cc 	ldr	r0, [pc, #460]	; 588ec8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x4710>
  588cf8:	e08f0000 	add	r0, pc, r0
  588cfc:	eb1ac20b 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  588d00:	e59f01c4 	ldr	r0, [pc, #452]	; 588ecc <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x4714>
  588d04:	e08f0000 	add	r0, pc, r0
  588d08:	eb1ac208 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  588d0c:	e59f01bc 	ldr	r0, [pc, #444]	; 588ed0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x4718>
  588d10:	e08f0000 	add	r0, pc, r0
  588d14:	eb1ac205 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  588d18:	e59f01b4 	ldr	r0, [pc, #436]	; 588ed4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x471c>
  588d1c:	e08f0000 	add	r0, pc, r0
  588d20:	eb1ac202 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  588d24:	e59f01ac 	ldr	r0, [pc, #428]	; 588ed8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x4720>
  588d28:	e08f0000 	add	r0, pc, r0
  588d2c:	eb1ac1ff 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  588d30:	e59f01a4 	ldr	r0, [pc, #420]	; 588edc <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x4724>
  588d34:	e08f0000 	add	r0, pc, r0
  588d38:	eb1ac1fc 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  588d3c:	e59f019c 	ldr	r0, [pc, #412]	; 588ee0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x4728>
  588d40:	e08f0000 	add	r0, pc, r0
  588d44:	eb1ac1f9 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  588d48:	e59f0194 	ldr	r0, [pc, #404]	; 588ee4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x472c>
  588d4c:	e08f0000 	add	r0, pc, r0
  588d50:	eb1ac1f6 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  588d54:	e59f018c 	ldr	r0, [pc, #396]	; 588ee8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x4730>
  588d58:	e08f0000 	add	r0, pc, r0
  588d5c:	eb1ac1f3 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  588d60:	e59f0184 	ldr	r0, [pc, #388]	; 588eec <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x4734>
  588d64:	e08f0000 	add	r0, pc, r0
  588d68:	eb1ac1f0 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  588d6c:	e59f017c 	ldr	r0, [pc, #380]	; 588ef0 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x4738>
  588d70:	e08f0000 	add	r0, pc, r0
  588d74:	eb1ac1ed 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  588d78:	e59f0174 	ldr	r0, [pc, #372]	; 588ef4 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x473c>
  588d7c:	e08f0000 	add	r0, pc, r0
  588d80:	eb1ac1ea 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  588d84:	e59f016c 	ldr	r0, [pc, #364]	; 588ef8 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x4740>
  588d88:	e08f0000 	add	r0, pc, r0
  588d8c:	eb1ac1e7 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  588d90:	e59f0164 	ldr	r0, [pc, #356]	; 588efc <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x4744>
  588d94:	e08f0000 	add	r0, pc, r0
  588d98:	eb1ac1e4 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  588d9c:	e59f015c 	ldr	r0, [pc, #348]	; 588f00 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x4748>
  588da0:	e08f0000 	add	r0, pc, r0
  588da4:	eb1ac1e1 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  588da8:	e59f0154 	ldr	r0, [pc, #340]	; 588f04 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x474c>
  588dac:	e08f0000 	add	r0, pc, r0
  588db0:	eb1ac1de 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  588db4:	e59f014c 	ldr	r0, [pc, #332]	; 588f08 <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x4750>
  588db8:	e08f0000 	add	r0, pc, r0
  588dbc:	eb1ac1db 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  588dc0:	e59f0144 	ldr	r0, [pc, #324]	; 588f0c <_ZN12CharacterTabC2EP9CharacterPKcS3_+0x4754>
  588dc4:	e08f0000 	add	r0, pc, r0
  588dc8:	eb1ac1d8 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  588dcc:	ebf79f16 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  588dd0:	007c6a40 	.word	0x007c6a40
  588dd4:	007c6a28 	.word	0x007c6a28
  588dd8:	007bf85c 	.word	0x007bf85c
  588ddc:	007c656c 	.word	0x007c656c
  588de0:	007c6568 	.word	0x007c6568
  588de4:	007c656c 	.word	0x007c656c
  588de8:	007dbb6c 	.word	0x007dbb6c
  588dec:	007c6558 	.word	0x007c6558
  588df0:	007a48e0 	.word	0x007a48e0
  588df4:	007c6ee0 	.word	0x007c6ee0
  588df8:	00001c8c 	.word	0x00001c8c
  588dfc:	007c6ed0 	.word	0x007c6ed0
  588e00:	007ebf00 	.word	0x007ebf00
  588e04:	007c6338 	.word	0x007c6338
  588e08:	007c633c 	.word	0x007c633c
  588e0c:	007c6324 	.word	0x007c6324
  588e10:	007c62f0 	.word	0x007c62f0
  588e14:	007c6440 	.word	0x007c6440
  588e18:	00003d74 	.word	0x00003d74
  588e1c:	007c91f0 	.word	0x007c91f0
  588e20:	0081f2f4 	.word	0x0081f2f4
  588e24:	007c6358 	.word	0x007c6358
  588e28:	007ebd44 	.word	0x007ebd44
  588e2c:	007c633c 	.word	0x007c633c
  588e30:	007c62ec 	.word	0x007c62ec
  588e34:	007c62e4 	.word	0x007c62e4
  588e38:	007c685c 	.word	0x007c685c
  588e3c:	007c6858 	.word	0x007c6858
  588e40:	007c669c 	.word	0x007c669c
  588e44:	007c65d4 	.word	0x007c65d4
  588e48:	007c65d0 	.word	0x007c65d0
  588e4c:	007c65d0 	.word	0x007c65d0
  588e50:	007c65d4 	.word	0x007c65d4
  588e54:	00004728 	.word	0x00004728
  588e58:	007ebc4c 	.word	0x007ebc4c
  588e5c:	007c65a4 	.word	0x007c65a4
  588e60:	00003a24 	.word	0x00003a24
  588e64:	007c6508 	.word	0x007c6508
  588e68:	007c650c 	.word	0x007c650c
  588e6c:	007c645c 	.word	0x007c645c
  588e70:	00002630 	.word	0x00002630
  588e74:	00003748 	.word	0x00003748
  588e78:	007c6370 	.word	0x007c6370
  588e7c:	0000457c 	.word	0x0000457c
  588e80:	007c6358 	.word	0x007c6358
  588e84:	007c6380 	.word	0x007c6380
  588e88:	000045fc 	.word	0x000045fc
  588e8c:	007c8b18 	.word	0x007c8b18
  588e90:	007c6354 	.word	0x007c6354
  588e94:	007c6328 	.word	0x007c6328
  588e98:	007c6318 	.word	0x007c6318
  588e9c:	007c6310 	.word	0x007c6310
  588ea0:	007c6308 	.word	0x007c6308
  588ea4:	007c62dc 	.word	0x007c62dc
  588ea8:	007c62d4 	.word	0x007c62d4
  588eac:	007c69bc 	.word	0x007c69bc
  588eb0:	0081ef08 	.word	0x0081ef08
  588eb4:	000041b8 	.word	0x000041b8
  588eb8:	007c8db0 	.word	0x007c8db0
  588ebc:	007eb99c 	.word	0x007eb99c
  588ec0:	007a40d0 	.word	0x007a40d0
  588ec4:	007a40c4 	.word	0x007a40c4
  588ec8:	007a40b8 	.word	0x007a40b8
  588ecc:	007a40ac 	.word	0x007a40ac
  588ed0:	007a40a0 	.word	0x007a40a0
  588ed4:	007a4094 	.word	0x007a4094
  588ed8:	007a4088 	.word	0x007a4088
  588edc:	007a407c 	.word	0x007a407c
  588ee0:	007a4070 	.word	0x007a4070
  588ee4:	007a4064 	.word	0x007a4064
  588ee8:	007a4058 	.word	0x007a4058
  588eec:	007a404c 	.word	0x007a404c
  588ef0:	007a4040 	.word	0x007a4040
  588ef4:	007a4034 	.word	0x007a4034
  588ef8:	007a4028 	.word	0x007a4028
  588efc:	007a401c 	.word	0x007a401c
  588f00:	007a4010 	.word	0x007a4010
  588f04:	007a4004 	.word	0x007a4004
  588f08:	007a3ff8 	.word	0x007a3ff8
  588f0c:	007a3fec 	.word	0x007a3fec
