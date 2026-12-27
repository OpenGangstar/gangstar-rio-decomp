/* _ZN16PhysicAttributes15ResetPhysicInfoEv
 * PhysicAttributes::ResetPhysicInfo()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24870
 * Address: 0x003d763c  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes; source candidate from embedded path
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Alias symbol indices: 24870
 * Status: analysis listing
 */

003d763c <_ZN16PhysicAttributes15ResetPhysicInfoEv>:
  3d763c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3d7640:	e5903098 	ldr	r3, [r0, #152]
  3d7644:	e1a05000 	mov	r5, r0
  3d7648:	e3530000 	cmp	r3, #0	; 0x0
  3d764c:	d8bd81f0 	pople	{r4, r5, r6, r7, r8, pc}
  3d7650:	e59f3050 	ldr	r3, [pc, #80]	; 3d76a8 <_ZN16PhysicAttributes15ResetPhysicInfoEv+0x6c>
  3d7654:	e3a04000 	mov	r4, #0	; 0x0
  3d7658:	e1a06004 	mov	r6, r4
  3d765c:	e79f7003 	ldr	r7, [pc, r3]
  3d7660:	e5950094 	ldr	r0, [r5, #148]
  3d7664:	e5971000 	ldr	r1, [r7]
  3d7668:	e0800004 	add	r0, r0, r4
  3d766c:	ebffe155 	bl	3cfbc8 <_ZN10PhysicInfo5ResetEP7b2World>
  3d7670:	e5952094 	ldr	r2, [r5, #148]
  3d7674:	e2763001 	rsbs	r3, r6, #1	; 0x1
  3d7678:	33a03000 	movcc	r3, #0	; 0x0
  3d767c:	e2866001 	add	r6, r6, #1	; 0x1
  3d7680:	e0822004 	add	r2, r2, r4
  3d7684:	e5c23250 	strb	r3, [r2, #592]
  3d7688:	e5952094 	ldr	r2, [r5, #148]
  3d768c:	e0822004 	add	r2, r2, r4
  3d7690:	e2844f9a 	add	r4, r4, #616	; 0x268
  3d7694:	e5c23251 	strb	r3, [r2, #593]
  3d7698:	e5953098 	ldr	r3, [r5, #152]
  3d769c:	e1530006 	cmp	r3, r6
  3d76a0:	caffffee 	bgt	3d7660 <_ZN16PhysicAttributes15ResetPhysicInfoEv+0x24>
  3d76a4:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3d76a8:	00aaf774 	.word	0x00aaf774
