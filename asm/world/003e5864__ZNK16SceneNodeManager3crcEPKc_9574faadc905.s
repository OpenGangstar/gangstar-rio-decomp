/* _ZNK16SceneNodeManager3crcEPKc
 * SceneNodeManager::crc(char const*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26112
 * Address: 0x003e5864  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneNodeManager; source candidate from embedded path
 * Source file candidate: SceneNodeManager.cpp
 * Section: .text
 * Alias symbol indices: 26112
 * Status: analysis listing
 */

003e5864 <_ZNK16SceneNodeManager3crcEPKc>:
  3e5864:	e92d4070 	push	{r4, r5, r6, lr}
  3e5868:	e1a04000 	mov	r4, r0
  3e586c:	e1a00001 	mov	r0, r1
  3e5870:	e1a05001 	mov	r5, r1
  3e5874:	ebfe2b3a 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  3e5878:	e3500000 	cmp	r0, #0	; 0x0
  3e587c:	d3a00000 	movle	r0, #0	; 0x0
  3e5880:	d8bd8070 	pople	{r4, r5, r6, pc}
  3e5884:	e3e03000 	mvn	r3, #0	; 0x0
  3e5888:	e0850000 	add	r0, r5, r0
  3e588c:	e4d52001 	ldrb	r2, [r5], #1
  3e5890:	e6ef1073 	uxtb	r1, r3
  3e5894:	e0212002 	eor	r2, r1, r2
  3e5898:	e1550000 	cmp	r5, r0
  3e589c:	e0842102 	add	r2, r4, r2, lsl #2
  3e58a0:	e5922024 	ldr	r2, [r2, #36]
  3e58a4:	e0223423 	eor	r3, r2, r3, lsr #8
  3e58a8:	1afffff7 	bne	3e588c <_ZNK16SceneNodeManager3crcEPKc+0x28>
  3e58ac:	e1e00003 	mvn	r0, r3
  3e58b0:	e8bd8070 	pop	{r4, r5, r6, pc}
