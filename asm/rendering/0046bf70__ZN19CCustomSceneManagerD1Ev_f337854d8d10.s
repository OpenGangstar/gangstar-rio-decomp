/* _ZN19CCustomSceneManagerD1Ev
 * CCustomSceneManager::~CCustomSceneManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25702
 * Address: 0x0046bf70  Size: 0x104
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomSceneManager; source candidate from embedded path
 * Source file candidate: CCustomSceneManager.cpp
 * Section: .text
 * Alias symbol indices: 25702
 * Status: analysis listing
 */

0046bf70 <_ZN19CCustomSceneManagerD1Ev>:
  46bf70:	e92d4070 	push	{r4, r5, r6, lr}
  46bf74:	e59f50e0 	ldr	r5, [pc, #224]	; 46c05c <_ZN19CCustomSceneManagerD1Ev+0xec>
  46bf78:	e59f30e0 	ldr	r3, [pc, #224]	; 46c060 <_ZN19CCustomSceneManagerD1Ev+0xf0>
  46bf7c:	e1a04000 	mov	r4, r0
  46bf80:	e08f5005 	add	r5, pc, r5
  46bf84:	e5906140 	ldr	r6, [r0, #320]
  46bf88:	e7953003 	ldr	r3, [r5, r3]
  46bf8c:	e3560000 	cmp	r6, #0	; 0x0
  46bf90:	e28320bc 	add	r2, r3, #188	; 0xbc
  46bf94:	e5802170 	str	r2, [r0, #368]
  46bf98:	e2832010 	add	r2, r3, #16	; 0x10
  46bf9c:	e283309c 	add	r3, r3, #156	; 0x9c
  46bfa0:	e5802000 	str	r2, [r0]
  46bfa4:	e580316c 	str	r3, [r0, #364]
  46bfa8:	0a00000f 	beq	46bfec <_ZN19CCustomSceneManagerD1Ev+0x7c>
  46bfac:	e5963004 	ldr	r3, [r6, #4]
  46bfb0:	e3530000 	cmp	r3, #0	; 0x0
  46bfb4:	0a00001e 	beq	46c034 <_ZN19CCustomSceneManagerD1Ev+0xc4>
  46bfb8:	e1a00003 	mov	r0, r3
  46bfbc:	e5933000 	ldr	r3, [r3]
  46bfc0:	e1a0e00f 	mov	lr, pc
  46bfc4:	e593f078 	ldr	pc, [r3, #120]
  46bfc8:	e5943140 	ldr	r3, [r4, #320]
  46bfcc:	e3a02000 	mov	r2, #0	; 0x0
  46bfd0:	e5842140 	str	r2, [r4, #320]
  46bfd4:	e1530002 	cmp	r3, r2
  46bfd8:	0a000003 	beq	46bfec <_ZN19CCustomSceneManagerD1Ev+0x7c>
  46bfdc:	e5932000 	ldr	r2, [r3]
  46bfe0:	e5120010 	ldr	r0, [r2, #-16]
  46bfe4:	e0830000 	add	r0, r3, r0
  46bfe8:	ebfc757b 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  46bfec:	e5940144 	ldr	r0, [r4, #324]
  46bff0:	e3500000 	cmp	r0, #0	; 0x0
  46bff4:	0a000000 	beq	46bffc <_ZN19CCustomSceneManagerD1Ev+0x8c>
  46bff8:	ebfc813f 	bl	38c4fc <_Z10GlitchFreePv>
  46bffc:	e5943140 	ldr	r3, [r4, #320]
  46c000:	e3530000 	cmp	r3, #0	; 0x0
  46c004:	0a000003 	beq	46c018 <_ZN19CCustomSceneManagerD1Ev+0xa8>
  46c008:	e5932000 	ldr	r2, [r3]
  46c00c:	e5120010 	ldr	r0, [r2, #-16]
  46c010:	e0830000 	add	r0, r3, r0
  46c014:	ebfc7570 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  46c018:	e59f1044 	ldr	r1, [pc, #68]	; 46c064 <_ZN19CCustomSceneManagerD1Ev+0xf4>
  46c01c:	e1a00004 	mov	r0, r4
  46c020:	e7951001 	ldr	r1, [r5, r1]
  46c024:	e2811004 	add	r1, r1, #4	; 0x4
  46c028:	eb0800c1 	bl	66c334 <_ZN6glitch5scene13CSceneManagerD2Ev>
  46c02c:	e1a00004 	mov	r0, r4
  46c030:	e8bd8070 	pop	{r4, r5, r6, pc}
  46c034:	e59f002c 	ldr	r0, [pc, #44]	; 46c068 <_ZN19CCustomSceneManagerD1Ev+0xf8>
  46c038:	e3a010a6 	mov	r1, #166	; 0xa6
  46c03c:	e59f2028 	ldr	r2, [pc, #40]	; 46c06c <_ZN19CCustomSceneManagerD1Ev+0xfc>
  46c040:	e59f3028 	ldr	r3, [pc, #40]	; 46c070 <_ZN19CCustomSceneManagerD1Ev+0x100>
  46c044:	e08f0000 	add	r0, pc, r0
  46c048:	e08f2002 	add	r2, pc, r2
  46c04c:	e08f3003 	add	r3, pc, r3
  46c050:	ebfc14ca 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46c054:	e5963004 	ldr	r3, [r6, #4]
  46c058:	eaffffd6 	b	46bfb8 <_ZN19CCustomSceneManagerD1Ev+0x48>
  46c05c:	00a19524 	.word	0x00a19524
  46c060:	00003ddc 	.word	0x00003ddc
  46c064:	000036ec 	.word	0x000036ec
  46c068:	008bdd50 	.word	0x008bdd50
  46c06c:	008cd4b8 	.word	0x008cd4b8
  46c070:	008bdd84 	.word	0x008bdd84
