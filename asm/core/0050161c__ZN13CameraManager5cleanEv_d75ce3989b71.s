/* _ZN13CameraManager5cleanEv
 * CameraManager::clean()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17509
 * Address: 0x0050161c  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CameraManager; source candidate from embedded path
 * Source file candidate: CameraManager.cpp
 * Section: .text
 * Alias symbol indices: 17509
 * Status: analysis listing
 */

0050161c <_ZN13CameraManager5cleanEv>:
  50161c:	e59f3030 	ldr	r3, [pc, #48]	; 501654 <_ZN13CameraManager5cleanEv+0x38>
  501620:	e92d4070 	push	{r4, r5, r6, lr}
  501624:	e79f5003 	ldr	r5, [pc, r3]
  501628:	e5954000 	ldr	r4, [r5]
  50162c:	e3540000 	cmp	r4, #0	; 0x0
  501630:	08bd8070 	popeq	{r4, r5, r6, pc}
  501634:	e1a00004 	mov	r0, r4
  501638:	eb0001e7 	bl	501ddc <_ZN13CameraManagerD1Ev>
  50163c:	e1a00004 	mov	r0, r4
  501640:	ebfa2c07 	bl	38c664 <_ZdlPv>
  501644:	e3a03000 	mov	r3, #0	; 0x0
  501648:	e5853000 	str	r3, [r5]
  50164c:	e8bd4070 	pop	{r4, r5, r6, lr}
  501650:	eafffdc9 	b	500d7c <_ZN6Camera5cleanEv>
  501654:	00984548 	.word	0x00984548
