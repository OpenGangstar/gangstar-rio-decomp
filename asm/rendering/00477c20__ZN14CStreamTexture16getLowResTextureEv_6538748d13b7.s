/* _ZN14CStreamTexture16getLowResTextureEv
 * CStreamTexture::getLowResTexture()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29469
 * Address: 0x00477c20  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTexture; source candidate from embedded path
 * Source file candidate: CStreamTexture.cpp
 * Section: .text
 * Alias symbol indices: 29469
 * Status: analysis listing
 */

00477c20 <_ZN14CStreamTexture16getLowResTextureEv>:
  477c20:	e92d4010 	push	{r4, lr}
  477c24:	e5913098 	ldr	r3, [r1, #152]
  477c28:	e1a04000 	mov	r4, r0
  477c2c:	e3530000 	cmp	r3, #0	; 0x0
  477c30:	e5803000 	str	r3, [r0]
  477c34:	0a000002 	beq	477c44 <_ZN14CStreamTexture16getLowResTextureEv+0x24>
  477c38:	e2830004 	add	r0, r3, #4	; 0x4
  477c3c:	e3a01001 	mov	r1, #1	; 0x1
  477c40:	ebfc3bfe 	bl	386c40 <__aeabi_uwrite8+0x610>
  477c44:	e1a00004 	mov	r0, r4
  477c48:	e8bd8010 	pop	{r4, pc}
