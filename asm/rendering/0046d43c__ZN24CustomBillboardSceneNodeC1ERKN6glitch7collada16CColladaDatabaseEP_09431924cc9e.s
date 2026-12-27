/* _ZN24CustomBillboardSceneNodeC1ERKN6glitch7collada16CColladaDatabaseEPNS1_5SNodeE
 * CustomBillboardSceneNode::CustomBillboardSceneNode(glitch::collada::CColladaDatabase const&, glitch::collada::SNode*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18272
 * Address: 0x0046d43c  Size: 0xb4
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomBillboardSceneNode
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18272
 * Status: analysis listing
 */

0046d43c <_ZN24CustomBillboardSceneNodeC1ERKN6glitch7collada16CColladaDatabaseEPNS1_5SNodeE>:
  46d43c:	e2803f71 	add	r3, r0, #452	; 0x1c4
  46d440:	e59fc098 	ldr	ip, [pc, #152]	; 46d4e0 <_ZN24CustomBillboardSceneNodeC1ERKN6glitch7collada16CColladaDatabaseEPNS1_5SNodeE+0xa4>
  46d444:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  46d448:	e59f6094 	ldr	r6, [pc, #148]	; 46d4e4 <_ZN24CustomBillboardSceneNodeC1ERKN6glitch7collada16CColladaDatabaseEPNS1_5SNodeE+0xa8>
  46d44c:	e3a05000 	mov	r5, #0	; 0x0
  46d450:	e5835004 	str	r5, [r3, #4]
  46d454:	e59f308c 	ldr	r3, [pc, #140]	; 46d4e8 <_ZN24CustomBillboardSceneNodeC1ERKN6glitch7collada16CColladaDatabaseEPNS1_5SNodeE+0xac>
  46d458:	e08f6006 	add	r6, pc, r6
  46d45c:	e1a0e001 	mov	lr, r1
  46d460:	e1a07002 	mov	r7, r2
  46d464:	e1a0200e 	mov	r2, lr
  46d468:	e796c00c 	ldr	ip, [r6, ip]
  46d46c:	e7963003 	ldr	r3, [r6, r3]
  46d470:	e1a04000 	mov	r4, r0
  46d474:	e28cc008 	add	ip, ip, #8	; 0x8
  46d478:	e580c1c4 	str	ip, [r0, #452]
  46d47c:	e2831004 	add	r1, r3, #4	; 0x4
  46d480:	e593e03c 	ldr	lr, [r3, #60]
  46d484:	e593c040 	ldr	ip, [r3, #64]
  46d488:	e580e000 	str	lr, [r0]
  46d48c:	e51e300c 	ldr	r3, [lr, #-12]
  46d490:	e780c003 	str	ip, [r0, r3]
  46d494:	eb0d7ffe 	bl	7cd494 <_ZN6glitch7collada14CRootSceneNodeC2ERKNS0_16CColladaDatabaseE>
  46d498:	e59f304c 	ldr	r3, [pc, #76]	; 46d4ec <_ZN24CustomBillboardSceneNodeC1ERKN6glitch7collada16CColladaDatabaseEPNS1_5SNodeE+0xb0>
  46d49c:	e1a00004 	mov	r0, r4
  46d4a0:	e5847138 	str	r7, [r4, #312]
  46d4a4:	e1a01005 	mov	r1, r5
  46d4a8:	e5c451b0 	strb	r5, [r4, #432]
  46d4ac:	e7963003 	ldr	r3, [r6, r3]
  46d4b0:	e5c451b1 	strb	r5, [r4, #433]
  46d4b4:	e2832f49 	add	r2, r3, #292	; 0x124
  46d4b8:	e58451b4 	str	r5, [r4, #436]
  46d4bc:	e283301c 	add	r3, r3, #28	; 0x1c
  46d4c0:	e58421c4 	str	r2, [r4, #452]
  46d4c4:	e5843000 	str	r3, [r4]
  46d4c8:	e58451b8 	str	r5, [r4, #440]
  46d4cc:	e58451bc 	str	r5, [r4, #444]
  46d4d0:	e58451c0 	str	r5, [r4, #448]
  46d4d4:	eb000005 	bl	46d4f0 <_ZN24CustomBillboardSceneNode9setParentEPN6glitch5scene10ISceneNodeE>
  46d4d8:	e1a00004 	mov	r0, r4
  46d4dc:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  46d4e0:	00002b58 	.word	0x00002b58
  46d4e4:	00a1804c 	.word	0x00a1804c
  46d4e8:	000036bc 	.word	0x000036bc
  46d4ec:	00004ab8 	.word	0x00004ab8
