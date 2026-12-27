/* _ZNK18SunOcclusionVolume14GetLinearPointERKN6glitch4core8vector3dIfEEib
 * SunOcclusionVolume::GetLinearPoint(glitch::core::vector3d<float> const&, int, bool) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24854
 * Address: 0x00513854  Size: 0x318
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:SunOcclusionVolume; source candidate from embedded path
 * Source file candidate: SunOcclusionVolume.cpp
 * Section: .text
 * Alias symbol indices: 24854
 * Status: analysis listing
 */

00513854 <_ZNK18SunOcclusionVolume14GetLinearPointERKN6glitch4core8vector3dIfEEib>:
  513854:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  513858:	ed2d8b08 	vstmdb	sp!, {d8-d11}
  51385c:	edd07a07 	flds	s15, [r0, #28]
  513860:	eef57a40 	fcmpzs	s15
  513864:	e24dd00c 	sub	sp, sp, #12	; 0xc
  513868:	e1a04000 	mov	r4, r0
  51386c:	e1a05002 	mov	r5, r2
  513870:	eef1fa10 	fmstat
  513874:	0a0000b3 	beq	513b48 <_ZNK18SunOcclusionVolume14GetLinearPointERKN6glitch4core8vector3dIfEEib+0x2f4>
  513878:	eef76a00 	fconsts	s13, #112
  51387c:	edd13a00 	flds	s7, [r1]
  513880:	edd05a01 	flds	s11, [r0, #4]
  513884:	ed914a01 	flds	s8, [r1, #4]
  513888:	edd04a02 	flds	s9, [r0, #8]
  51388c:	ed915a02 	flds	s10, [r1, #8]
  513890:	ed906a03 	flds	s12, [r0, #12]
  513894:	ed9f7ab2 	flds	s14, [pc, #712]
  513898:	e5903020 	ldr	r3, [r0, #32]
  51389c:	eec66aa7 	fdivs	s13, s13, s15
  5138a0:	ee735ae5 	fsubs	s11, s7, s11
  5138a4:	ee747a64 	fsubs	s15, s8, s9
  5138a8:	ee356a46 	fsubs	s12, s10, s12
  5138ac:	ee25aaa6 	fmuls	s20, s11, s13
  5138b0:	ee677aa6 	fmuls	s15, s15, s13
  5138b4:	ee268a26 	fmuls	s16, s12, s13
  5138b8:	ee063a10 	fmsr	s12, r3
  5138bc:	eeb4aa47 	fcmps	s20, s14
  5138c0:	eef1fa10 	fmstat
  5138c4:	eef47a47 	fcmps	s15, s14
  5138c8:	eef86ac6 	fsitos	s13, s12
  5138cc:	4eb0aa47 	fcpysmi	s20, s14
  5138d0:	eef1fa10 	fmstat
  5138d4:	eeb48a47 	fcmps	s16, s14
  5138d8:	4ef07a47 	fcpysmi	s15, s14
  5138dc:	eef1fa10 	fmstat
  5138e0:	eef46aca 	fcmpes	s13, s20
  5138e4:	4eb08a47 	fcpysmi	s16, s14
  5138e8:	eef1fa10 	fmstat
  5138ec:	92433001 	subls	r3, r3, #1	; 0x1
  5138f0:	9e0a3a10 	fmsrls	s20, r3
  5138f4:	e5903024 	ldr	r3, [r0, #36]
  5138f8:	ee063a90 	fmsr	s13, r3
  5138fc:	eeb87ae6 	fsitos	s14, s13
  513900:	eeb47ae7 	fcmpes	s14, s15
  513904:	9eb8aaca 	fsitosls	s20, s20
  513908:	eef1fa10 	fmstat
  51390c:	92433001 	subls	r3, r3, #1	; 0x1
  513910:	9e073a90 	fmsrls	s15, r3
  513914:	e5903028 	ldr	r3, [r0, #40]
  513918:	ee063a10 	fmsr	s12, r3
  51391c:	eeb87ac6 	fsitos	s14, s12
  513920:	9ef87ae7 	fsitosls	s15, s15
  513924:	eeb47ac8 	fcmpes	s14, s16
  513928:	eefd6aca 	ftosizs	s13, s20
  51392c:	eef1fa10 	fmstat
  513930:	92433001 	subls	r3, r3, #1	; 0x1
  513934:	9e083a10 	fmsrls	s16, r3
  513938:	e59f3228 	ldr	r3, [pc, #552]	; 513b68 <_ZNK18SunOcclusionVolume14GetLinearPointERKN6glitch4core8vector3dIfEEib+0x314>
  51393c:	e79f3003 	ldr	r3, [pc, r3]
  513940:	e5d33000 	ldrb	r3, [r3]
  513944:	9eb88ac8 	fsitosls	s16, s16
  513948:	ee168a90 	fmrs	r8, s13
  51394c:	e3530000 	cmp	r3, #0	; 0x0
  513950:	eebd7ae7 	ftosizs	s14, s15
  513954:	ee17aa10 	fmrs	sl, s14
  513958:	eeb87ae6 	fsitos	s14, s13
  51395c:	ee06aa10 	fmsr	s12, sl
  513960:	eefd6ac8 	ftosizs	s13, s16
  513964:	eef88ac6 	fsitos	s17, s12
  513968:	ee166a90 	fmrs	r6, s13
  51396c:	ee3aaa47 	fsubs	s20, s20, s14
  513970:	ee778ae8 	fsubs	s17, s15, s17
  513974:	1a00004f 	bne	513ab8 <_ZNK18SunOcclusionVolume14GetLinearPointERKN6glitch4core8vector3dIfEEib+0x264>
  513978:	eef87ae6 	fsitos	s15, s13
  51397c:	e1a01008 	mov	r1, r8
  513980:	e1a0200a 	mov	r2, sl
  513984:	e1a03006 	mov	r3, r6
  513988:	e58d5000 	str	r5, [sp]
  51398c:	e286b001 	add	fp, r6, #1	; 0x1
  513990:	e2889001 	add	r9, r8, #1	; 0x1
  513994:	e28a7001 	add	r7, sl, #1	; 0x1
  513998:	ee388a67 	fsubs	s16, s16, s15
  51399c:	eb000072 	bl	513b6c <_ZNK18SunOcclusionVolume8GetPointEiiii>
  5139a0:	e1a01008 	mov	r1, r8
  5139a4:	e1a0200a 	mov	r2, sl
  5139a8:	e1a0300b 	mov	r3, fp
  5139ac:	e58d5000 	str	r5, [sp]
  5139b0:	ee090a10 	fmsr	s18, r0
  5139b4:	e1a00004 	mov	r0, r4
  5139b8:	eb00006b 	bl	513b6c <_ZNK18SunOcclusionVolume8GetPointEiiii>
  5139bc:	e1a01009 	mov	r1, r9
  5139c0:	e1a0200a 	mov	r2, sl
  5139c4:	e1a03006 	mov	r3, r6
  5139c8:	e58d5000 	str	r5, [sp]
  5139cc:	ee070a10 	fmsr	s14, r0
  5139d0:	e1a00004 	mov	r0, r4
  5139d4:	ee37ba49 	fsubs	s22, s14, s18
  5139d8:	eb000063 	bl	513b6c <_ZNK18SunOcclusionVolume8GetPointEiiii>
  5139dc:	e1a01009 	mov	r1, r9
  5139e0:	e1a0200a 	mov	r2, sl
  5139e4:	e1a0300b 	mov	r3, fp
  5139e8:	e58d5000 	str	r5, [sp]
  5139ec:	ee089a0b 	fmacs	s18, s16, s22
  5139f0:	eeb0ba49 	fcpys	s22, s18
  5139f4:	ee090a10 	fmsr	s18, r0
  5139f8:	e1a00004 	mov	r0, r4
  5139fc:	eb00005a 	bl	513b6c <_ZNK18SunOcclusionVolume8GetPointEiiii>
  513a00:	e1a01008 	mov	r1, r8
  513a04:	e1a02007 	mov	r2, r7
  513a08:	e1a03006 	mov	r3, r6
  513a0c:	e58d5000 	str	r5, [sp]
  513a10:	ee070a90 	fmsr	s15, r0
  513a14:	e1a00004 	mov	r0, r4
  513a18:	ee77aac9 	fsubs	s21, s15, s18
  513a1c:	eb000052 	bl	513b6c <_ZNK18SunOcclusionVolume8GetPointEiiii>
  513a20:	e1a01008 	mov	r1, r8
  513a24:	e1a02007 	mov	r2, r7
  513a28:	e1a0300b 	mov	r3, fp
  513a2c:	e58d5000 	str	r5, [sp]
  513a30:	ee089a2a 	fmacs	s18, s16, s21
  513a34:	eef0aa49 	fcpys	s21, s18
  513a38:	ee090a10 	fmsr	s18, r0
  513a3c:	e1a00004 	mov	r0, r4
  513a40:	eb000049 	bl	513b6c <_ZNK18SunOcclusionVolume8GetPointEiiii>
  513a44:	e1a03006 	mov	r3, r6
  513a48:	e1a01009 	mov	r1, r9
  513a4c:	e1a02007 	mov	r2, r7
  513a50:	e58d5000 	str	r5, [sp]
  513a54:	ee0b0a90 	fmsr	s23, r0
  513a58:	e1a00004 	mov	r0, r4
  513a5c:	eb000042 	bl	513b6c <_ZNK18SunOcclusionVolume8GetPointEiiii>
  513a60:	e1a01009 	mov	r1, r9
  513a64:	e1a02007 	mov	r2, r7
  513a68:	e1a0300b 	mov	r3, fp
  513a6c:	e58d5000 	str	r5, [sp]
  513a70:	ee7bbac9 	fsubs	s23, s23, s18
  513a74:	ee089a2b 	fmacs	s18, s16, s23
  513a78:	ee090a90 	fmsr	s19, r0
  513a7c:	e1a00004 	mov	r0, r4
  513a80:	eb000039 	bl	513b6c <_ZNK18SunOcclusionVolume8GetPointEiiii>
  513a84:	ee399a4b 	fsubs	s18, s18, s22
  513a88:	ee08ba89 	fmacs	s22, s17, s18
  513a8c:	ee060a10 	fmsr	s12, r0
  513a90:	ee767a69 	fsubs	s15, s12, s19
  513a94:	ee489a27 	fmacs	s19, s16, s15
  513a98:	ee799aea 	fsubs	s19, s19, s21
  513a9c:	ee48aaa9 	fmacs	s21, s17, s19
  513aa0:	ee7aaacb 	fsubs	s21, s21, s22
  513aa4:	ee0aba2a 	fmacs	s22, s20, s21
  513aa8:	ee1b0a10 	fmrs	r0, s22
  513aac:	e28dd00c 	add	sp, sp, #12	; 0xc
  513ab0:	ecbd8b08 	vldmia	sp!, {d8-d11}
  513ab4:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  513ab8:	ee163a90 	fmrs	r3, s13
  513abc:	e1a01008 	mov	r1, r8
  513ac0:	e1a0200a 	mov	r2, sl
  513ac4:	e58d5000 	str	r5, [sp]
  513ac8:	eb000027 	bl	513b6c <_ZNK18SunOcclusionVolume8GetPointEiiii>
  513acc:	e28a7001 	add	r7, sl, #1	; 0x1
  513ad0:	e1a01008 	mov	r1, r8
  513ad4:	e1a02007 	mov	r2, r7
  513ad8:	e1a03006 	mov	r3, r6
  513adc:	e58d5000 	str	r5, [sp]
  513ae0:	e2888001 	add	r8, r8, #1	; 0x1
  513ae4:	ee0b0a10 	fmsr	s22, r0
  513ae8:	e1a00004 	mov	r0, r4
  513aec:	eb00001e 	bl	513b6c <_ZNK18SunOcclusionVolume8GetPointEiiii>
  513af0:	e1a0200a 	mov	r2, sl
  513af4:	e1a01008 	mov	r1, r8
  513af8:	e1a03006 	mov	r3, r6
  513afc:	e58d5000 	str	r5, [sp]
  513b00:	ee070a10 	fmsr	s14, r0
  513b04:	ee777a4b 	fsubs	s15, s14, s22
  513b08:	e1a00004 	mov	r0, r4
  513b0c:	ee08baa7 	fmacs	s22, s17, s15
  513b10:	eb000015 	bl	513b6c <_ZNK18SunOcclusionVolume8GetPointEiiii>
  513b14:	e1a01008 	mov	r1, r8
  513b18:	e1a02007 	mov	r2, r7
  513b1c:	e1a03006 	mov	r3, r6
  513b20:	e58d5000 	str	r5, [sp]
  513b24:	ee080a10 	fmsr	s16, r0
  513b28:	e1a00004 	mov	r0, r4
  513b2c:	eb00000e 	bl	513b6c <_ZNK18SunOcclusionVolume8GetPointEiiii>
  513b30:	ee060a10 	fmsr	s12, r0
  513b34:	ee767a48 	fsubs	s15, s12, s16
  513b38:	ee088aa7 	fmacs	s16, s17, s15
  513b3c:	ee388a4b 	fsubs	s16, s16, s22
  513b40:	ee0aba08 	fmacs	s22, s20, s16
  513b44:	eaffffd7 	b	513aa8 <_ZNK18SunOcclusionVolume14GetLinearPointERKN6glitch4core8vector3dIfEEib+0x254>
  513b48:	e3a01000 	mov	r1, #0	; 0x0
  513b4c:	e58d2000 	str	r2, [sp]
  513b50:	e1a03001 	mov	r3, r1
  513b54:	e1a02001 	mov	r2, r1
  513b58:	eb000003 	bl	513b6c <_ZNK18SunOcclusionVolume8GetPointEiiii>
  513b5c:	ee0b0a10 	fmsr	s22, r0
  513b60:	eaffffd0 	b	513aa8 <_ZNK18SunOcclusionVolume14GetLinearPointERKN6glitch4core8vector3dIfEEib+0x254>
  513b64:	00000000 	.word	0x00000000
  513b68:	0097415c 	.word	0x0097415c
