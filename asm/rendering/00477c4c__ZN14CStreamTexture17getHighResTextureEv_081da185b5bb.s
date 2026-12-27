/* _ZN14CStreamTexture17getHighResTextureEv
 * CStreamTexture::getHighResTexture()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21121
 * Address: 0x00477c4c  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTexture; source candidate from embedded path
 * Source file candidate: CStreamTexture.cpp
 * Section: .text
 * Alias symbol indices: 21121
 * Status: analysis listing
 */

00477c4c <_ZN14CStreamTexture17getHighResTextureEv>:
  477c4c:	e92d4010 	push	{r4, lr}
  477c50:	e591309c 	ldr	r3, [r1, #156]
  477c54:	e1a04000 	mov	r4, r0
  477c58:	e3530000 	cmp	r3, #0	; 0x0
  477c5c:	e5803000 	str	r3, [r0]
  477c60:	0a000002 	beq	477c70 <_ZN14CStreamTexture17getHighResTextureEv+0x24>
  477c64:	e2830004 	add	r0, r3, #4	; 0x4
  477c68:	e3a01001 	mov	r1, #1	; 0x1
  477c6c:	ebfc3bf3 	bl	386c40 <__aeabi_uwrite8+0x610>
  477c70:	e1a00004 	mov	r0, r4
  477c74:	e8bd8010 	pop	{r4, pc}
