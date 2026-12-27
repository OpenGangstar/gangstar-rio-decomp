/* _Z17setParamIfPresentIN6glitch5video6SColorEEvRN5boost13intrusive_ptrINS1_9CMaterialEEENS1_23E_SHADER_PARAMETER_TYPEET_
 * void setParamIfPresent<glitch::video::SColor>(boost::intrusive_ptr<glitch::video::CMaterial>&, glitch::video::E_SHADER_PARAMETER_TYPE, glitch::video::SColor)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28743
 * Address: 0x00490260  Size: 0x114
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:setParamIfPresent
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28743
 * Status: analysis listing
 */

00490260 <_Z17setParamIfPresentIN6glitch5video6SColorEEvRN5boost13intrusive_ptrINS1_9CMaterialEEENS1_23E_SHADER_PARAMETER_TYPEET_>:
  490260:	e92d4070 	push	{r4, r5, r6, lr}
  490264:	e24dd008 	sub	sp, sp, #8	; 0x8
  490268:	e1a05000 	mov	r5, r0
  49026c:	e1a06001 	mov	r6, r1
  490270:	e58d2004 	str	r2, [sp, #4]
  490274:	e5904000 	ldr	r4, [r0]
  490278:	e3540000 	cmp	r4, #0	; 0x0
  49027c:	0a000013 	beq	4902d0 <_Z17setParamIfPresentIN6glitch5video6SColorEEvRN5boost13intrusive_ptrINS1_9CMaterialEEENS1_23E_SHADER_PARAMETER_TYPEET_+0x70>
  490280:	e5940004 	ldr	r0, [r4, #4]
  490284:	e3500000 	cmp	r0, #0	; 0x0
  490288:	0a00001c 	beq	490300 <_Z17setParamIfPresentIN6glitch5video6SColorEEvRN5boost13intrusive_ptrINS1_9CMaterialEEENS1_23E_SHADER_PARAMETER_TYPEET_+0xa0>
  49028c:	e3a02000 	mov	r2, #0	; 0x0
  490290:	e1a01006 	mov	r1, r6
  490294:	e1a03002 	mov	r3, r2
  490298:	eb0af7c0 	bl	74e1a0 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEtb>
  49029c:	e30f3fff 	movw	r3, #65535	; 0xffff
  4902a0:	e1500003 	cmp	r0, r3
  4902a4:	e1a04000 	mov	r4, r0
  4902a8:	0a000006 	beq	4902c8 <_Z17setParamIfPresentIN6glitch5video6SColorEEvRN5boost13intrusive_ptrINS1_9CMaterialEEENS1_23E_SHADER_PARAMETER_TYPEET_+0x68>
  4902ac:	e5950000 	ldr	r0, [r5]
  4902b0:	e3500000 	cmp	r0, #0	; 0x0
  4902b4:	0a00001b 	beq	490328 <_Z17setParamIfPresentIN6glitch5video6SColorEEvRN5boost13intrusive_ptrINS1_9CMaterialEEENS1_23E_SHADER_PARAMETER_TYPEET_+0xc8>
  4902b8:	e1a01004 	mov	r1, r4
  4902bc:	e3a02000 	mov	r2, #0	; 0x0
  4902c0:	e28d3004 	add	r3, sp, #4	; 0x4
  4902c4:	eb0bcdb7 	bl	7839a8 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE15setParameterCvtINS0_6SColorEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSC_>
  4902c8:	e28dd008 	add	sp, sp, #8	; 0x8
  4902cc:	e8bd8070 	pop	{r4, r5, r6, pc}
  4902d0:	e59f0078 	ldr	r0, [pc, #120]	; 490350 <_Z17setParamIfPresentIN6glitch5video6SColorEEvRN5boost13intrusive_ptrINS1_9CMaterialEEENS1_23E_SHADER_PARAMETER_TYPEET_+0xf0>
  4902d4:	e3a010a6 	mov	r1, #166	; 0xa6
  4902d8:	e59f2074 	ldr	r2, [pc, #116]	; 490354 <_Z17setParamIfPresentIN6glitch5video6SColorEEvRN5boost13intrusive_ptrINS1_9CMaterialEEENS1_23E_SHADER_PARAMETER_TYPEET_+0xf4>
  4902dc:	e59f3074 	ldr	r3, [pc, #116]	; 490358 <_Z17setParamIfPresentIN6glitch5video6SColorEEvRN5boost13intrusive_ptrINS1_9CMaterialEEENS1_23E_SHADER_PARAMETER_TYPEET_+0xf8>
  4902e0:	e08f0000 	add	r0, pc, r0
  4902e4:	e08f2002 	add	r2, pc, r2
  4902e8:	e08f3003 	add	r3, pc, r3
  4902ec:	ebfb8423 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4902f0:	e5954000 	ldr	r4, [r5]
  4902f4:	e5940004 	ldr	r0, [r4, #4]
  4902f8:	e3500000 	cmp	r0, #0	; 0x0
  4902fc:	1affffe2 	bne	49028c <_Z17setParamIfPresentIN6glitch5video6SColorEEvRN5boost13intrusive_ptrINS1_9CMaterialEEENS1_23E_SHADER_PARAMETER_TYPEET_+0x2c>
  490300:	e59f0054 	ldr	r0, [pc, #84]	; 49035c <_Z17setParamIfPresentIN6glitch5video6SColorEEvRN5boost13intrusive_ptrINS1_9CMaterialEEENS1_23E_SHADER_PARAMETER_TYPEET_+0xfc>
  490304:	e3a010a6 	mov	r1, #166	; 0xa6
  490308:	e59f2050 	ldr	r2, [pc, #80]	; 490360 <_Z17setParamIfPresentIN6glitch5video6SColorEEvRN5boost13intrusive_ptrINS1_9CMaterialEEENS1_23E_SHADER_PARAMETER_TYPEET_+0x100>
  49030c:	e59f3050 	ldr	r3, [pc, #80]	; 490364 <_Z17setParamIfPresentIN6glitch5video6SColorEEvRN5boost13intrusive_ptrINS1_9CMaterialEEENS1_23E_SHADER_PARAMETER_TYPEET_+0x104>
  490310:	e08f0000 	add	r0, pc, r0
  490314:	e08f2002 	add	r2, pc, r2
  490318:	e08f3003 	add	r3, pc, r3
  49031c:	ebfb8417 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  490320:	e5940004 	ldr	r0, [r4, #4]
  490324:	eaffffd8 	b	49028c <_Z17setParamIfPresentIN6glitch5video6SColorEEvRN5boost13intrusive_ptrINS1_9CMaterialEEENS1_23E_SHADER_PARAMETER_TYPEET_+0x2c>
  490328:	e59f0038 	ldr	r0, [pc, #56]	; 490368 <_Z17setParamIfPresentIN6glitch5video6SColorEEvRN5boost13intrusive_ptrINS1_9CMaterialEEENS1_23E_SHADER_PARAMETER_TYPEET_+0x108>
  49032c:	e3a010a6 	mov	r1, #166	; 0xa6
  490330:	e59f2034 	ldr	r2, [pc, #52]	; 49036c <_Z17setParamIfPresentIN6glitch5video6SColorEEvRN5boost13intrusive_ptrINS1_9CMaterialEEENS1_23E_SHADER_PARAMETER_TYPEET_+0x10c>
  490334:	e59f3034 	ldr	r3, [pc, #52]	; 490370 <_Z17setParamIfPresentIN6glitch5video6SColorEEvRN5boost13intrusive_ptrINS1_9CMaterialEEENS1_23E_SHADER_PARAMETER_TYPEET_+0x110>
  490338:	e08f0000 	add	r0, pc, r0
  49033c:	e08f2002 	add	r2, pc, r2
  490340:	e08f3003 	add	r3, pc, r3
  490344:	ebfb840d 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  490348:	e5950000 	ldr	r0, [r5]
  49034c:	eaffffd9 	b	4902b8 <_Z17setParamIfPresentIN6glitch5video6SColorEEvRN5boost13intrusive_ptrINS1_9CMaterialEEENS1_23E_SHADER_PARAMETER_TYPEET_+0x58>
  490350:	00899ab4 	.word	0x00899ab4
  490354:	008a9450 	.word	0x008a9450
  490358:	00899ae8 	.word	0x00899ae8
  49035c:	00899a84 	.word	0x00899a84
  490360:	008a9240 	.word	0x008a9240
  490364:	00899ab8 	.word	0x00899ab8
  490368:	00899a5c 	.word	0x00899a5c
  49036c:	008a93f8 	.word	0x008a93f8
  490370:	00899a90 	.word	0x00899a90
