/* _ZN10CSniperHudC1EP11CHudManager
 * CSniperHud::CSniperHud(CHudManager*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34988
 * Address: 0x00426b24  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CSniperHud
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34988
 * Status: analysis listing
 */

00426b24 <_ZN10CSniperHudC1EP11CHudManager>:
  426b24:	e59f203c 	ldr	r2, [pc, #60]	; 426b68 <_ZN10CSniperHudC1EP11CHudManager+0x44>
  426b28:	e59fc03c 	ldr	ip, [pc, #60]	; 426b6c <_ZN10CSniperHudC1EP11CHudManager+0x48>
  426b2c:	e08f2002 	add	r2, pc, r2
  426b30:	e5801010 	str	r1, [r0, #16]
  426b34:	e92d00d0 	push	{r4, r6, r7}
  426b38:	e792c00c 	ldr	ip, [r2, ip]
  426b3c:	e3016d00 	movw	r6, #7424	; 0x1d00
  426b40:	e3a04000 	mov	r4, #0	; 0x0
  426b44:	e3466000 	movt	r6, #24576	; 0x6000
  426b48:	e3a07000 	mov	r7, #0	; 0x0
  426b4c:	e28cc008 	add	ip, ip, #8	; 0x8
  426b50:	e1c060f8 	strd	r6, [r0, #8]
  426b54:	e5804014 	str	r4, [r0, #20]
  426b58:	e580c000 	str	ip, [r0]
  426b5c:	e5c04004 	strb	r4, [r0, #4]
  426b60:	e8bd00d0 	pop	{r4, r6, r7}
  426b64:	e12fff1e 	bx	lr
  426b68:	00a5e978 	.word	0x00a5e978
  426b6c:	00003448 	.word	0x00003448
