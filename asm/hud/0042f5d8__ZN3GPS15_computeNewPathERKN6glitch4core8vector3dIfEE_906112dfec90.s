/* _ZN3GPS15_computeNewPathERKN6glitch4core8vector3dIfEE
 * GPS::_computeNewPath(glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3982
 * Address: 0x0042f5d8  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:GPS; source candidate from embedded path
 * Source file candidate: GPS.cpp
 * Section: .text
 * Alias symbol indices: 3982
 * Status: analysis listing
 */

0042f5d8 <_ZN3GPS15_computeNewPathERKN6glitch4core8vector3dIfEE>:
  42f5d8:	e92d4070 	push	{r4, r5, r6, lr}
  42f5dc:	e280504c 	add	r5, r0, #76	; 0x4c
  42f5e0:	e1a04000 	mov	r4, r0
  42f5e4:	e24dd008 	sub	sp, sp, #8	; 0x8
  42f5e8:	e3a03000 	mov	r3, #0	; 0x0
  42f5ec:	e1a06001 	mov	r6, r1
  42f5f0:	e1a02005 	mov	r2, r5
  42f5f4:	ebfff19b 	bl	42bc68 <_ZN3GPS13_retrievePathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EEb>
  42f5f8:	e1a00004 	mov	r0, r4
  42f5fc:	e1a01006 	mov	r1, r6
  42f600:	e1a02005 	mov	r2, r5
  42f604:	ebfff2b8 	bl	42c0ec <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE>
  42f608:	e1a00004 	mov	r0, r4
  42f60c:	e2842058 	add	r2, r4, #88	; 0x58
  42f610:	e2843064 	add	r3, r4, #100	; 0x64
  42f614:	e1a01005 	mov	r1, r5
  42f618:	e2844070 	add	r4, r4, #112	; 0x70
  42f61c:	e58d4000 	str	r4, [sp]
  42f620:	ebfff636 	bl	42cf00 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE>
  42f624:	e28dd008 	add	sp, sp, #8	; 0x8
  42f628:	e8bd8070 	pop	{r4, r5, r6, pc}
