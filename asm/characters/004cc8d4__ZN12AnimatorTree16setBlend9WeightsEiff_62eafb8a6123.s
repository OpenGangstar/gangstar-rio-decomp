/* _ZN12AnimatorTree16setBlend9WeightsEiff
 * AnimatorTree::setBlend9Weights(int, float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28827
 * Address: 0x004cc8d4  Size: 0x2dc
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTree; source candidate from embedded path
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Alias symbol indices: 28827
 * Status: analysis listing
 */

004cc8d4 <_ZN12AnimatorTree16setBlend9WeightsEiff>:
  4cc8d4:	e92d4070 	push	{r4, r5, r6, lr}
  4cc8d8:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  4cc8dc:	eeff9a00 	fconsts	s19, #240
  4cc8e0:	ee082a90 	fmsr	s17, r2
  4cc8e4:	ee083a10 	fmsr	s16, r3
  4cc8e8:	e1a04000 	mov	r4, r0
  4cc8ec:	e2415001 	sub	r5, r1, #1	; 0x1
  4cc8f0:	e2816007 	add	r6, r1, #7	; 0x7
  4cc8f4:	eeb79a00 	fconsts	s18, #112
  4cc8f8:	eef58ac0 	fcmpezs	s17
  4cc8fc:	eef1fa10 	fmstat
  4cc900:	eeb58ac0 	fcmpezs	s16
  4cc904:	5eb07a49 	fcpyspl	s14, s18
  4cc908:	4eb07a69 	fcpysmi	s14, s19
  4cc90c:	eef1fa10 	fmstat
  4cc910:	5ef07a49 	fcpyspl	s15, s18
  4cc914:	4ef07a69 	fcpysmi	s15, s19
  4cc918:	ee677aa8 	fmuls	s15, s15, s17
  4cc91c:	eef58ac0 	fcmpezs	s17
  4cc920:	ee577a08 	fmscs	s15, s14, s16
  4cc924:	eef1fa10 	fmstat
  4cc928:	ba00003b 	blt	4cca1c <_ZN12AnimatorTree16setBlend9WeightsEiff+0x148>
  4cc92c:	eeb58ac0 	fcmpezs	s16
  4cc930:	e2812004 	add	r2, r1, #4	; 0x4
  4cc934:	eef1fa10 	fmstat
  4cc938:	ba00005b 	blt	4ccaac <_ZN12AnimatorTree16setBlend9WeightsEiff+0x1d8>
  4cc93c:	eef57ac0 	fcmpezs	s15
  4cc940:	e2815006 	add	r5, r1, #6	; 0x6
  4cc944:	eef1fa10 	fmstat
  4cc948:	aa000065 	bge	4ccae4 <_ZN12AnimatorTree16setBlend9WeightsEiff+0x210>
  4cc94c:	e3a01002 	mov	r1, #2	; 0x2
  4cc950:	eef09a49 	fcpys	s19, s18
  4cc954:	ebfff9ce 	bl	4cb094 <_ZN12AnimatorTree15setAnimatorClipEii>
  4cc958:	e1a00004 	mov	r0, r4
  4cc95c:	e1a02005 	mov	r2, r5
  4cc960:	e3a01003 	mov	r1, #3	; 0x3
  4cc964:	ebfff9ca 	bl	4cb094 <_ZN12AnimatorTree15setAnimatorClipEii>
  4cc968:	ed9f6a8e 	flds	s12, [pc, #568]
  4cc96c:	eef07a49 	fcpys	s15, s18
  4cc970:	eeb07a67 	fcpys	s14, s15
  4cc974:	ee676a08 	fmuls	s13, s14, s16
  4cc978:	e1a00004 	mov	r0, r4
  4cc97c:	e3a01001 	mov	r1, #1	; 0x1
  4cc980:	e3a02000 	mov	r2, #0	; 0x0
  4cc984:	ee297a08 	fmuls	s14, s18, s16
  4cc988:	ee486a86 	fmacs	s13, s17, s12
  4cc98c:	ee197aa8 	fmscs	s14, s19, s17
  4cc990:	ee869aa7 	fdivs	s18, s13, s15
  4cc994:	ee878a27 	fdivs	s16, s14, s15
  4cc998:	eef78a00 	fconsts	s17, #112
  4cc99c:	ee389a09 	fadds	s18, s16, s18
  4cc9a0:	eef07ac9 	fabss	s15, s18
  4cc9a4:	ee389ac9 	fsubs	s18, s17, s18
  4cc9a8:	ee173a90 	fmrs	r3, s15
  4cc9ac:	ebfffa11 	bl	4cb1f8 <_ZN12AnimatorTree16setBlenderWeightEiif>
  4cc9b0:	e3a01001 	mov	r1, #1	; 0x1
  4cc9b4:	e1a00004 	mov	r0, r4
  4cc9b8:	e1a02001 	mov	r2, r1
  4cc9bc:	eeb09ac9 	fabss	s18, s18
  4cc9c0:	ee193a10 	fmrs	r3, s18
  4cc9c4:	ebfffa0b 	bl	4cb1f8 <_ZN12AnimatorTree16setBlenderWeightEiif>
  4cc9c8:	eeb48ae8 	fcmpes	s16, s17
  4cc9cc:	eef1fa10 	fmstat
  4cc9d0:	ca000003 	bgt	4cc9e4 <_ZN12AnimatorTree16setBlend9WeightsEiff+0x110>
  4cc9d4:	eeb58ac0 	fcmpezs	s16
  4cc9d8:	eddf8a73 	flds	s17, [pc, #460]
  4cc9dc:	eef1fa10 	fmstat
  4cc9e0:	5ef08a48 	fcpyspl	s17, s16
  4cc9e4:	e1a00004 	mov	r0, r4
  4cc9e8:	ee183a90 	fmrs	r3, s17
  4cc9ec:	e3a01002 	mov	r1, #2	; 0x2
  4cc9f0:	e3a02000 	mov	r2, #0	; 0x0
  4cc9f4:	ebfff9ff 	bl	4cb1f8 <_ZN12AnimatorTree16setBlenderWeightEiif>
  4cc9f8:	eef77a00 	fconsts	s15, #112
  4cc9fc:	e1a00004 	mov	r0, r4
  4cca00:	e3a01002 	mov	r1, #2	; 0x2
  4cca04:	e3a02001 	mov	r2, #1	; 0x1
  4cca08:	ee777ae8 	fsubs	s15, s15, s17
  4cca0c:	ee173a90 	fmrs	r3, s15
  4cca10:	ecbd8b04 	vldmia	sp!, {d8-d9}
  4cca14:	e8bd4070 	pop	{r4, r5, r6, lr}
  4cca18:	eafff9f6 	b	4cb1f8 <_ZN12AnimatorTree16setBlenderWeightEiif>
  4cca1c:	eeb58ac0 	fcmpezs	s16
  4cca20:	e2812001 	add	r2, r1, #1	; 0x1
  4cca24:	eef1fa10 	fmstat
  4cca28:	ba00000f 	blt	4cca6c <_ZN12AnimatorTree16setBlend9WeightsEiff+0x198>
  4cca2c:	eef57ac0 	fcmpezs	s15
  4cca30:	e2815003 	add	r5, r1, #3	; 0x3
  4cca34:	eef1fa10 	fmstat
  4cca38:	ba000042 	blt	4ccb48 <_ZN12AnimatorTree16setBlend9WeightsEiff+0x274>
  4cca3c:	e3a01002 	mov	r1, #2	; 0x2
  4cca40:	ebfff993 	bl	4cb094 <_ZN12AnimatorTree15setAnimatorClipEii>
  4cca44:	e1a00004 	mov	r0, r4
  4cca48:	e1a02005 	mov	r2, r5
  4cca4c:	e3a01003 	mov	r1, #3	; 0x3
  4cca50:	ebfff98f 	bl	4cb094 <_ZN12AnimatorTree15setAnimatorClipEii>
  4cca54:	eef07a69 	fcpys	s15, s19
  4cca58:	ed9f6a52 	flds	s12, [pc, #328]
  4cca5c:	eef09a49 	fcpys	s19, s18
  4cca60:	eeb07a67 	fcpys	s14, s15
  4cca64:	eeb09a67 	fcpys	s18, s15
  4cca68:	eaffffc1 	b	4cc974 <_ZN12AnimatorTree16setBlend9WeightsEiff+0xa0>
  4cca6c:	eef57ac0 	fcmpezs	s15
  4cca70:	e2816002 	add	r6, r1, #2	; 0x2
  4cca74:	eef1fa10 	fmstat
  4cca78:	ba00003f 	blt	4ccb7c <_ZN12AnimatorTree16setBlend9WeightsEiff+0x2a8>
  4cca7c:	e1a02006 	mov	r2, r6
  4cca80:	e3a01002 	mov	r1, #2	; 0x2
  4cca84:	ebfff982 	bl	4cb094 <_ZN12AnimatorTree15setAnimatorClipEii>
  4cca88:	e1a00004 	mov	r0, r4
  4cca8c:	e1a02005 	mov	r2, r5
  4cca90:	e3a01003 	mov	r1, #3	; 0x3
  4cca94:	ebfff97e 	bl	4cb094 <_ZN12AnimatorTree15setAnimatorClipEii>
  4cca98:	eeb06a49 	fcpys	s12, s18
  4cca9c:	eef07a49 	fcpys	s15, s18
  4ccaa0:	ed9f9a41 	flds	s18, [pc, #260]
  4ccaa4:	eeb07a69 	fcpys	s14, s19
  4ccaa8:	eaffffb1 	b	4cc974 <_ZN12AnimatorTree16setBlend9WeightsEiff+0xa0>
  4ccaac:	eef57ac0 	fcmpezs	s15
  4ccab0:	e2816005 	add	r6, r1, #5	; 0x5
  4ccab4:	eef1fa10 	fmstat
  4ccab8:	ba000016 	blt	4ccb18 <_ZN12AnimatorTree16setBlend9WeightsEiff+0x244>
  4ccabc:	e3a01002 	mov	r1, #2	; 0x2
  4ccac0:	ebfff973 	bl	4cb094 <_ZN12AnimatorTree15setAnimatorClipEii>
  4ccac4:	e1a00004 	mov	r0, r4
  4ccac8:	e1a02006 	mov	r2, r6
  4ccacc:	e3a01003 	mov	r1, #3	; 0x3
  4ccad0:	ebfff96f 	bl	4cb094 <_ZN12AnimatorTree15setAnimatorClipEii>
  4ccad4:	eef07a69 	fcpys	s15, s19
  4ccad8:	ed9f6a32 	flds	s12, [pc, #200]
  4ccadc:	eeb07a49 	fcpys	s14, s18
  4ccae0:	eaffffa3 	b	4cc974 <_ZN12AnimatorTree16setBlend9WeightsEiff+0xa0>
  4ccae4:	e1a02005 	mov	r2, r5
  4ccae8:	e3a01002 	mov	r1, #2	; 0x2
  4ccaec:	ebfff968 	bl	4cb094 <_ZN12AnimatorTree15setAnimatorClipEii>
  4ccaf0:	e1a00004 	mov	r0, r4
  4ccaf4:	e1a02006 	mov	r2, r6
  4ccaf8:	e3a01003 	mov	r1, #3	; 0x3
  4ccafc:	ebfff964 	bl	4cb094 <_ZN12AnimatorTree15setAnimatorClipEii>
  4ccb00:	eef07a49 	fcpys	s15, s18
  4ccb04:	eeb06a69 	fcpys	s12, s19
  4ccb08:	eeb07a67 	fcpys	s14, s15
  4ccb0c:	eef09a49 	fcpys	s19, s18
  4ccb10:	ed9f9a25 	flds	s18, [pc, #148]
  4ccb14:	eaffff96 	b	4cc974 <_ZN12AnimatorTree16setBlend9WeightsEiff+0xa0>
  4ccb18:	e1a02006 	mov	r2, r6
  4ccb1c:	e3a01002 	mov	r1, #2	; 0x2
  4ccb20:	ebfff95b 	bl	4cb094 <_ZN12AnimatorTree15setAnimatorClipEii>
  4ccb24:	e1a00004 	mov	r0, r4
  4ccb28:	e1a02005 	mov	r2, r5
  4ccb2c:	e3a01003 	mov	r1, #3	; 0x3
  4ccb30:	ebfff957 	bl	4cb094 <_ZN12AnimatorTree15setAnimatorClipEii>
  4ccb34:	eeb06a49 	fcpys	s12, s18
  4ccb38:	ed9f9a1b 	flds	s18, [pc, #108]
  4ccb3c:	eef07a69 	fcpys	s15, s19
  4ccb40:	eeb07a46 	fcpys	s14, s12
  4ccb44:	eaffff8a 	b	4cc974 <_ZN12AnimatorTree16setBlend9WeightsEiff+0xa0>
  4ccb48:	e1a02005 	mov	r2, r5
  4ccb4c:	e3a01002 	mov	r1, #2	; 0x2
  4ccb50:	ebfff94f 	bl	4cb094 <_ZN12AnimatorTree15setAnimatorClipEii>
  4ccb54:	e1a00004 	mov	r0, r4
  4ccb58:	e1a02006 	mov	r2, r6
  4ccb5c:	e3a01003 	mov	r1, #3	; 0x3
  4ccb60:	ebfff94b 	bl	4cb094 <_ZN12AnimatorTree15setAnimatorClipEii>
  4ccb64:	eeb06a69 	fcpys	s12, s19
  4ccb68:	eef09a49 	fcpys	s19, s18
  4ccb6c:	ed9f9a0e 	flds	s18, [pc, #56]
  4ccb70:	eef07a46 	fcpys	s15, s12
  4ccb74:	eeb07a46 	fcpys	s14, s12
  4ccb78:	eaffff7d 	b	4cc974 <_ZN12AnimatorTree16setBlend9WeightsEiff+0xa0>
  4ccb7c:	e3a01002 	mov	r1, #2	; 0x2
  4ccb80:	ebfff943 	bl	4cb094 <_ZN12AnimatorTree15setAnimatorClipEii>
  4ccb84:	e1a00004 	mov	r0, r4
  4ccb88:	e1a02006 	mov	r2, r6
  4ccb8c:	e3a01003 	mov	r1, #3	; 0x3
  4ccb90:	ebfff93f 	bl	4cb094 <_ZN12AnimatorTree15setAnimatorClipEii>
  4ccb94:	eef07a49 	fcpys	s15, s18
  4ccb98:	ed9f6a02 	flds	s12, [pc, #8]
  4ccb9c:	eeb09a69 	fcpys	s18, s19
  4ccba0:	eeb07a69 	fcpys	s14, s19
  4ccba4:	eaffff72 	b	4cc974 <_ZN12AnimatorTree16setBlend9WeightsEiff+0xa0>
  4ccba8:	80000000 	.word	0x80000000
  4ccbac:	00000000 	.word	0x00000000
