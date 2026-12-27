/* _ZN7MiniMap22registerForMapTrackingEN6glitch4core8vector3dIfEEib
 * MiniMap::registerForMapTracking(glitch::core::vector3d<float>, int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34868
 * Address: 0x00434c74  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:MiniMap; source candidate from embedded path
 * Source file candidate: MiniMap.cpp
 * Section: .text
 * Alias symbol indices: 34868
 * Status: analysis listing
 */

00434c74 <_ZN7MiniMap22registerForMapTrackingEN6glitch4core8vector3dIfEEib>:
  434c74:	e3720001 	cmn	r2, #1	; 0x1
  434c78:	e1a0c001 	mov	ip, r1
  434c7c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  434c80:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  434c84:	e1a04002 	mov	r4, r2
  434c88:	e1a05000 	mov	r5, r0
  434c8c:	e1a06003 	mov	r6, r3
  434c90:	0a00001f 	beq	434d14 <_ZN7MiniMap22registerForMapTrackingEN6glitch4core8vector3dIfEEib+0xa0>
  434c94:	e59f1080 	ldr	r1, [pc, #128]	; 434d1c <_ZN7MiniMap22registerForMapTrackingEN6glitch4core8vector3dIfEEib+0xa8>
  434c98:	e3a020c4 	mov	r2, #196	; 0xc4
  434c9c:	e3a03001 	mov	r3, #1	; 0x1
  434ca0:	e3a0002c 	mov	r0, #44	; 0x2c
  434ca4:	e08f1001 	add	r1, pc, r1
  434ca8:	ed9c9a02 	flds	s18, [ip, #8]
  434cac:	ed9c8a00 	flds	s16, [ip]
  434cb0:	eddc8a01 	flds	s17, [ip, #4]
  434cb4:	ebfd5d7c 	bl	38c2ac <_Z11CustomAllocjPKcii>
  434cb8:	e1a07000 	mov	r7, r0
  434cbc:	eb06c985 	bl	5e72d8 <_ZN10AnimObjectC1Ev>
  434cc0:	e595302c 	ldr	r3, [r5, #44]
  434cc4:	e1a01004 	mov	r1, r4
  434cc8:	e1a00007 	mov	r0, r7
  434ccc:	e285507c 	add	r5, r5, #124	; 0x7c
  434cd0:	e5873028 	str	r3, [r7, #40]
  434cd4:	eb06c9c2 	bl	5e73e4 <_ZN10AnimObject7SetAnimEi>
  434cd8:	e3a00020 	mov	r0, #32	; 0x20
  434cdc:	ebfd5da1 	bl	38c368 <_Z11CustomAllocj>
  434ce0:	e3700008 	cmn	r0, #8	; 0x8
  434ce4:	0a000006 	beq	434d04 <_ZN7MiniMap22registerForMapTrackingEN6glitch4core8vector3dIfEEib+0x90>
  434ce8:	e3a03000 	mov	r3, #0	; 0x0
  434cec:	ed808a02 	fsts	s16, [r0, #8]
  434cf0:	edc08a03 	fsts	s17, [r0, #12]
  434cf4:	ed809a04 	fsts	s18, [r0, #16]
  434cf8:	e5807018 	str	r7, [r0, #24]
  434cfc:	e5c0601c 	strb	r6, [r0, #28]
  434d00:	e5803014 	str	r3, [r0, #20]
  434d04:	e1a01005 	mov	r1, r5
  434d08:	ecbd8b04 	vldmia	sp!, {d8-d9}
  434d0c:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  434d10:	ea2019c2 	b	c3b420 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32e4>
  434d14:	ecbd8b04 	vldmia	sp!, {d8-d9}
  434d18:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  434d1c:	009019b4 	.word	0x009019b4
