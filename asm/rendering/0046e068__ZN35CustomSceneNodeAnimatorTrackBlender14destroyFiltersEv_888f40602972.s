/* _ZN35CustomSceneNodeAnimatorTrackBlender14destroyFiltersEv
 * CustomSceneNodeAnimatorTrackBlender::destroyFilters()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10770
 * Address: 0x0046e068  Size: 0x120
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSceneNodeAnimatorTrackBlender
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10770
 * Status: analysis listing
 */

0046e068 <_ZN35CustomSceneNodeAnimatorTrackBlender14destroyFiltersEv>:
  46e068:	e92d4070 	push	{r4, r5, r6, lr}
  46e06c:	e59f410c 	ldr	r4, [pc, #268]	; 46e180 <_ZN35CustomSceneNodeAnimatorTrackBlender14destroyFiltersEv+0x118>
  46e070:	e59f510c 	ldr	r5, [pc, #268]	; 46e184 <_ZN35CustomSceneNodeAnimatorTrackBlender14destroyFiltersEv+0x11c>
  46e074:	e3a02000 	mov	r2, #0	; 0x0
  46e078:	e08f4004 	add	r4, pc, r4
  46e07c:	e7943005 	ldr	r3, [r4, r5]
  46e080:	e5936000 	ldr	r6, [r3]
  46e084:	e5832000 	str	r2, [r3]
  46e088:	e1560002 	cmp	r6, r2
  46e08c:	0a000004 	beq	46e0a4 <_ZN35CustomSceneNodeAnimatorTrackBlender14destroyFiltersEv+0x3c>
  46e090:	e2860004 	add	r0, r6, #4	; 0x4
  46e094:	e3a01001 	mov	r1, #1	; 0x1
  46e098:	ebfc62f6 	bl	386c78 <__aeabi_uwrite8+0x648>
  46e09c:	e3500000 	cmp	r0, #0	; 0x0
  46e0a0:	0a00002d 	beq	46e15c <_ZN35CustomSceneNodeAnimatorTrackBlender14destroyFiltersEv+0xf4>
  46e0a4:	e7943005 	ldr	r3, [r4, r5]
  46e0a8:	e3a02000 	mov	r2, #0	; 0x0
  46e0ac:	e5936004 	ldr	r6, [r3, #4]
  46e0b0:	e5832004 	str	r2, [r3, #4]
  46e0b4:	e1560002 	cmp	r6, r2
  46e0b8:	0a000004 	beq	46e0d0 <_ZN35CustomSceneNodeAnimatorTrackBlender14destroyFiltersEv+0x68>
  46e0bc:	e2860004 	add	r0, r6, #4	; 0x4
  46e0c0:	e3a01001 	mov	r1, #1	; 0x1
  46e0c4:	ebfc62eb 	bl	386c78 <__aeabi_uwrite8+0x648>
  46e0c8:	e3500000 	cmp	r0, #0	; 0x0
  46e0cc:	0a000013 	beq	46e120 <_ZN35CustomSceneNodeAnimatorTrackBlender14destroyFiltersEv+0xb8>
  46e0d0:	e7943005 	ldr	r3, [r4, r5]
  46e0d4:	e3a02000 	mov	r2, #0	; 0x0
  46e0d8:	e5934008 	ldr	r4, [r3, #8]
  46e0dc:	e5832008 	str	r2, [r3, #8]
  46e0e0:	e1540002 	cmp	r4, r2
  46e0e4:	08bd8070 	popeq	{r4, r5, r6, pc}
  46e0e8:	e2840004 	add	r0, r4, #4	; 0x4
  46e0ec:	e3a01001 	mov	r1, #1	; 0x1
  46e0f0:	ebfc62e0 	bl	386c78 <__aeabi_uwrite8+0x648>
  46e0f4:	e3500000 	cmp	r0, #0	; 0x0
  46e0f8:	18bd8070 	popne	{r4, r5, r6, pc}
  46e0fc:	e1a00004 	mov	r0, r4
  46e100:	e5943000 	ldr	r3, [r4]
  46e104:	e1a0e00f 	mov	lr, pc
  46e108:	e593f008 	ldr	pc, [r3, #8]
  46e10c:	e1a00004 	mov	r0, r4
  46e110:	e5943000 	ldr	r3, [r4]
  46e114:	e1a0e00f 	mov	lr, pc
  46e118:	e593f004 	ldr	pc, [r3, #4]
  46e11c:	e8bd8070 	pop	{r4, r5, r6, pc}
  46e120:	e1a00006 	mov	r0, r6
  46e124:	e5963000 	ldr	r3, [r6]
  46e128:	e1a0e00f 	mov	lr, pc
  46e12c:	e593f008 	ldr	pc, [r3, #8]
  46e130:	e5963000 	ldr	r3, [r6]
  46e134:	e1a00006 	mov	r0, r6
  46e138:	e1a0e00f 	mov	lr, pc
  46e13c:	e593f004 	ldr	pc, [r3, #4]
  46e140:	e7943005 	ldr	r3, [r4, r5]
  46e144:	e3a02000 	mov	r2, #0	; 0x0
  46e148:	e5934008 	ldr	r4, [r3, #8]
  46e14c:	e5832008 	str	r2, [r3, #8]
  46e150:	e1540002 	cmp	r4, r2
  46e154:	1affffe3 	bne	46e0e8 <_ZN35CustomSceneNodeAnimatorTrackBlender14destroyFiltersEv+0x80>
  46e158:	e8bd8070 	pop	{r4, r5, r6, pc}
  46e15c:	e1a00006 	mov	r0, r6
  46e160:	e5963000 	ldr	r3, [r6]
  46e164:	e1a0e00f 	mov	lr, pc
  46e168:	e593f008 	ldr	pc, [r3, #8]
  46e16c:	e1a00006 	mov	r0, r6
  46e170:	e5963000 	ldr	r3, [r6]
  46e174:	e1a0e00f 	mov	lr, pc
  46e178:	e593f004 	ldr	pc, [r3, #4]
  46e17c:	eaffffc8 	b	46e0a4 <_ZN35CustomSceneNodeAnimatorTrackBlender14destroyFiltersEv+0x3c>
  46e180:	00a1742c 	.word	0x00a1742c
  46e184:	00003d78 	.word	0x00003d78
