/* _ZN19CCustomSceneManagerD2Ev
 * CCustomSceneManager::~CCustomSceneManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18543
 * Address: 0x0046be80  Size: 0xf0
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomSceneManager; source candidate from embedded path
 * Source file candidate: CCustomSceneManager.cpp
 * Section: .text
 * Alias symbol indices: 18543
 * Status: analysis listing
 */

0046be80 <_ZN19CCustomSceneManagerD2Ev>:
  46be80:	e92d4070 	push	{r4, r5, r6, lr}
  46be84:	e5913000 	ldr	r3, [r1]
  46be88:	e1a05001 	mov	r5, r1
  46be8c:	e1a04000 	mov	r4, r0
  46be90:	e5803000 	str	r3, [r0]
  46be94:	e513300c 	ldr	r3, [r3, #-12]
  46be98:	e5912010 	ldr	r2, [r1, #16]
  46be9c:	e7802003 	str	r2, [r0, r3]
  46bea0:	e5903000 	ldr	r3, [r0]
  46bea4:	e5912014 	ldr	r2, [r1, #20]
  46bea8:	e5133010 	ldr	r3, [r3, #-16]
  46beac:	e7802003 	str	r2, [r0, r3]
  46beb0:	e5906140 	ldr	r6, [r0, #320]
  46beb4:	e3560000 	cmp	r6, #0	; 0x0
  46beb8:	0a00000f 	beq	46befc <_ZN19CCustomSceneManagerD2Ev+0x7c>
  46bebc:	e5963004 	ldr	r3, [r6, #4]
  46bec0:	e3530000 	cmp	r3, #0	; 0x0
  46bec4:	0a00001c 	beq	46bf3c <_ZN19CCustomSceneManagerD2Ev+0xbc>
  46bec8:	e1a00003 	mov	r0, r3
  46becc:	e5933000 	ldr	r3, [r3]
  46bed0:	e1a0e00f 	mov	lr, pc
  46bed4:	e593f078 	ldr	pc, [r3, #120]
  46bed8:	e5943140 	ldr	r3, [r4, #320]
  46bedc:	e3a02000 	mov	r2, #0	; 0x0
  46bee0:	e5842140 	str	r2, [r4, #320]
  46bee4:	e1530002 	cmp	r3, r2
  46bee8:	0a000003 	beq	46befc <_ZN19CCustomSceneManagerD2Ev+0x7c>
  46beec:	e5932000 	ldr	r2, [r3]
  46bef0:	e5120010 	ldr	r0, [r2, #-16]
  46bef4:	e0830000 	add	r0, r3, r0
  46bef8:	ebfc75b7 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  46befc:	e5940144 	ldr	r0, [r4, #324]
  46bf00:	e3500000 	cmp	r0, #0	; 0x0
  46bf04:	0a000000 	beq	46bf0c <_ZN19CCustomSceneManagerD2Ev+0x8c>
  46bf08:	ebfc817b 	bl	38c4fc <_Z10GlitchFreePv>
  46bf0c:	e5943140 	ldr	r3, [r4, #320]
  46bf10:	e3530000 	cmp	r3, #0	; 0x0
  46bf14:	0a000003 	beq	46bf28 <_ZN19CCustomSceneManagerD2Ev+0xa8>
  46bf18:	e5932000 	ldr	r2, [r3]
  46bf1c:	e5120010 	ldr	r0, [r2, #-16]
  46bf20:	e0830000 	add	r0, r3, r0
  46bf24:	ebfc75ac 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  46bf28:	e2851004 	add	r1, r5, #4	; 0x4
  46bf2c:	e1a00004 	mov	r0, r4
  46bf30:	eb0800ff 	bl	66c334 <_ZN6glitch5scene13CSceneManagerD2Ev>
  46bf34:	e1a00004 	mov	r0, r4
  46bf38:	e8bd8070 	pop	{r4, r5, r6, pc}
  46bf3c:	e59f0020 	ldr	r0, [pc, #32]	; 46bf64 <_ZN19CCustomSceneManagerD2Ev+0xe4>
  46bf40:	e3a010a6 	mov	r1, #166	; 0xa6
  46bf44:	e59f201c 	ldr	r2, [pc, #28]	; 46bf68 <_ZN19CCustomSceneManagerD2Ev+0xe8>
  46bf48:	e59f301c 	ldr	r3, [pc, #28]	; 46bf6c <_ZN19CCustomSceneManagerD2Ev+0xec>
  46bf4c:	e08f0000 	add	r0, pc, r0
  46bf50:	e08f2002 	add	r2, pc, r2
  46bf54:	e08f3003 	add	r3, pc, r3
  46bf58:	ebfc1508 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46bf5c:	e5963004 	ldr	r3, [r6, #4]
  46bf60:	eaffffd8 	b	46bec8 <_ZN19CCustomSceneManagerD2Ev+0x48>
  46bf64:	008bde48 	.word	0x008bde48
  46bf68:	008cd5b0 	.word	0x008cd5b0
  46bf6c:	008bde7c 	.word	0x008bde7c
