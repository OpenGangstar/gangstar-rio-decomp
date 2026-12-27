/* _ZN11MyBillboardD1Ev
 * MyBillboard::~MyBillboard()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 615
 * Address: 0x004955e4  Size: 0xb4
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:MyBillboard
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 615
 * Status: analysis listing
 */

004955e4 <_ZN11MyBillboardD1Ev>:
  4955e4:	e92d4070 	push	{r4, r5, r6, lr}
  4955e8:	e59f509c 	ldr	r5, [pc, #156]	; 49568c <_ZN11MyBillboardD1Ev+0xa8>
  4955ec:	e59f609c 	ldr	r6, [pc, #156]	; 495690 <_ZN11MyBillboardD1Ev+0xac>
  4955f0:	e1a04000 	mov	r4, r0
  4955f4:	e08f5005 	add	r5, pc, r5
  4955f8:	e59f2094 	ldr	r2, [pc, #148]	; 495694 <_ZN11MyBillboardD1Ev+0xb0>
  4955fc:	e2800f71 	add	r0, r0, #452	; 0x1c4
  495600:	e7953006 	ldr	r3, [r5, r6]
  495604:	e7952002 	ldr	r2, [r5, r2]
  495608:	e5931004 	ldr	r1, [r3, #4]
  49560c:	e2822f5f 	add	r2, r2, #380	; 0x17c
  495610:	e593c024 	ldr	ip, [r3, #36]
  495614:	e58421dc 	str	r2, [r4, #476]
  495618:	e8841002 	stm	r4, {r1, ip}
  49561c:	e593c028 	ldr	ip, [r3, #40]
  495620:	e511100c 	ldr	r1, [r1, #-12]
  495624:	e593202c 	ldr	r2, [r3, #44]
  495628:	e784c001 	str	ip, [r4, r1]
  49562c:	e5943000 	ldr	r3, [r4]
  495630:	e5133010 	ldr	r3, [r3, #-16]
  495634:	e7842003 	str	r2, [r4, r3]
  495638:	ebfd7d21 	bl	3f4ac4 <_ZN5boost13intrusive_ptrIN6glitch5video14CVertexStreamsEED1Ev>
  49563c:	e594012c 	ldr	r0, [r4, #300]
  495640:	e3500000 	cmp	r0, #0	; 0x0
  495644:	0a000000 	beq	49564c <_ZN11MyBillboardD1Ev+0x68>
  495648:	ebfe25b5 	bl	41ed24 <_ZN6glitch5video21intrusive_ptr_releaseEPKNS0_9CMaterialE>
  49564c:	e7953006 	ldr	r3, [r5, r6]
  495650:	e2840004 	add	r0, r4, #4	; 0x4
  495654:	e283100c 	add	r1, r3, #12	; 0xc
  495658:	e5932008 	ldr	r2, [r3, #8]
  49565c:	e593c018 	ldr	ip, [r3, #24]
  495660:	e593e01c 	ldr	lr, [r3, #28]
  495664:	e8841004 	stm	r4, {r2, ip}
  495668:	e512c00c 	ldr	ip, [r2, #-12]
  49566c:	e5932020 	ldr	r2, [r3, #32]
  495670:	e784e00c 	str	lr, [r4, ip]
  495674:	e5943000 	ldr	r3, [r4]
  495678:	e5133010 	ldr	r3, [r3, #-16]
  49567c:	e7842003 	str	r2, [r4, r3]
  495680:	eb080761 	bl	69740c <_ZN6glitch5scene10ISceneNodeD2Ev>
  495684:	e1a00004 	mov	r0, r4
  495688:	e8bd8070 	pop	{r4, r5, r6, pc}
  49568c:	009efeb0 	.word	0x009efeb0
  495690:	00001854 	.word	0x00001854
  495694:	00001700 	.word	0x00001700
