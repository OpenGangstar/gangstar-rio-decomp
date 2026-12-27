/* _ZN28AnimatorTreeNodeTrackBlenderI23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS1_ES0_IS2_S1_EED1Ev
 * AnimatorTreeNodeTrackBlender<AnimatorTreeNodeBlender<AnimatorTreeNodeSet, AnimatorTreeNodeSet>, AnimatorTreeNodeBlender<AnimatorTreeNodeBlender<AnimatorTreeNodeSet, AnimatorTreeNodeSet>, AnimatorTreeNodeSet> >::~AnimatorTreeNodeTrackBlender()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16272
 * Address: 0x00516fd0  Size: 0x108
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTreeNodeTrackBlender
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16272
 * Status: analysis listing
 */

00516fd0 <_ZN28AnimatorTreeNodeTrackBlenderI23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS1_ES0_IS2_S1_EED1Ev>:
  516fd0:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  516fd4:	e59f50e0 	ldr	r5, [pc, #224]	; 5170bc <_ZN28AnimatorTreeNodeTrackBlenderI23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS1_ES0_IS2_S1_EED1Ev+0xec>
  516fd8:	e59f10e0 	ldr	r1, [pc, #224]	; 5170c0 <_ZN28AnimatorTreeNodeTrackBlenderI23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS1_ES0_IS2_S1_EED1Ev+0xf0>
  516fdc:	e1a06000 	mov	r6, r0
  516fe0:	e08f5005 	add	r5, pc, r5
  516fe4:	e59f20d8 	ldr	r2, [pc, #216]	; 5170c4 <_ZN28AnimatorTreeNodeTrackBlenderI23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS1_ES0_IS2_S1_EED1Ev+0xf4>
  516fe8:	e59f30d8 	ldr	r3, [pc, #216]	; 5170c8 <_ZN28AnimatorTreeNodeTrackBlenderI23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS1_ES0_IS2_S1_EED1Ev+0xf8>
  516fec:	e1a04000 	mov	r4, r0
  516ff0:	e7951001 	ldr	r1, [r5, r1]
  516ff4:	e7952002 	ldr	r2, [r5, r2]
  516ff8:	e2811008 	add	r1, r1, #8	; 0x8
  516ffc:	e4861020 	str	r1, [r6], #32
  517000:	e5901044 	ldr	r1, [r0, #68]
  517004:	e2822008 	add	r2, r2, #8	; 0x8
  517008:	e7953003 	ldr	r3, [r5, r3]
  51700c:	e3510000 	cmp	r1, #0	; 0x0
  517010:	e5802020 	str	r2, [r0, #32]
  517014:	e2833008 	add	r3, r3, #8	; 0x8
  517018:	e5803040 	str	r3, [r0, #64]
  51701c:	0a000003 	beq	517030 <_ZN28AnimatorTreeNodeTrackBlenderI23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS1_ES0_IS2_S1_EED1Ev+0x60>
  517020:	e5913000 	ldr	r3, [r1]
  517024:	e513000c 	ldr	r0, [r3, #-12]
  517028:	e0810000 	add	r0, r1, r0
  51702c:	ebf9c96a 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  517030:	e59f7094 	ldr	r7, [pc, #148]	; 5170cc <_ZN28AnimatorTreeNodeTrackBlenderI23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS1_ES0_IS2_S1_EED1Ev+0xfc>
  517034:	e2840028 	add	r0, r4, #40	; 0x28
  517038:	e7953007 	ldr	r3, [r5, r7]
  51703c:	e2833008 	add	r3, r3, #8	; 0x8
  517040:	e5843040 	str	r3, [r4, #64]
  517044:	eb0008ca 	bl	519374 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_ED1Ev>
  517048:	e59f3080 	ldr	r3, [pc, #128]	; 5170d0 <_ZN28AnimatorTreeNodeTrackBlenderI23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS1_ES0_IS2_S1_EED1Ev+0x100>
  51704c:	e7953003 	ldr	r3, [r5, r3]
  517050:	e2833008 	add	r3, r3, #8	; 0x8
  517054:	e5843020 	str	r3, [r4, #32]
  517058:	e5963004 	ldr	r3, [r6, #4]
  51705c:	e3530000 	cmp	r3, #0	; 0x0
  517060:	0a000003 	beq	517074 <_ZN28AnimatorTreeNodeTrackBlenderI23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS1_ES0_IS2_S1_EED1Ev+0xa4>
  517064:	e5932000 	ldr	r2, [r3]
  517068:	e512000c 	ldr	r0, [r2, #-12]
  51706c:	e0830000 	add	r0, r3, r0
  517070:	ebf9c959 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  517074:	e7953007 	ldr	r3, [r5, r7]
  517078:	e2840008 	add	r0, r4, #8	; 0x8
  51707c:	e2833008 	add	r3, r3, #8	; 0x8
  517080:	e5843020 	str	r3, [r4, #32]
  517084:	eb0008ba 	bl	519374 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_ED1Ev>
  517088:	e59f3044 	ldr	r3, [pc, #68]	; 5170d4 <_ZN28AnimatorTreeNodeTrackBlenderI23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS1_ES0_IS2_S1_EED1Ev+0x104>
  51708c:	e5942004 	ldr	r2, [r4, #4]
  517090:	e7953003 	ldr	r3, [r5, r3]
  517094:	e3520000 	cmp	r2, #0	; 0x0
  517098:	e2833008 	add	r3, r3, #8	; 0x8
  51709c:	e5843000 	str	r3, [r4]
  5170a0:	0a000003 	beq	5170b4 <_ZN28AnimatorTreeNodeTrackBlenderI23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS1_ES0_IS2_S1_EED1Ev+0xe4>
  5170a4:	e5923000 	ldr	r3, [r2]
  5170a8:	e513000c 	ldr	r0, [r3, #-12]
  5170ac:	e0820000 	add	r0, r2, r0
  5170b0:	ebf9c949 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  5170b4:	e1a00004 	mov	r0, r4
  5170b8:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5170bc:	0096e4c4 	.word	0x0096e4c4
  5170c0:	00000f78 	.word	0x00000f78
  5170c4:	0000474c 	.word	0x0000474c
  5170c8:	00002934 	.word	0x00002934
  5170cc:	00004280 	.word	0x00004280
  5170d0:	00001850 	.word	0x00001850
  5170d4:	00001fc4 	.word	0x00001fc4
