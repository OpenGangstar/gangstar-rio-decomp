/* _ZN10CSniperHudC2EP11CHudManager
 * CSniperHud::CSniperHud(CHudManager*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22503
 * Address: 0x00426ad8  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CSniperHud
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22503
 * Status: analysis listing
 */

00426ad8 <_ZN10CSniperHudC2EP11CHudManager>:
  426ad8:	e59f203c 	ldr	r2, [pc, #60]	; 426b1c <_ZN10CSniperHudC2EP11CHudManager+0x44>
  426adc:	e59fc03c 	ldr	ip, [pc, #60]	; 426b20 <_ZN10CSniperHudC2EP11CHudManager+0x48>
  426ae0:	e08f2002 	add	r2, pc, r2
  426ae4:	e5801010 	str	r1, [r0, #16]
  426ae8:	e92d00d0 	push	{r4, r6, r7}
  426aec:	e792c00c 	ldr	ip, [r2, ip]
  426af0:	e3016d00 	movw	r6, #7424	; 0x1d00
  426af4:	e3a04000 	mov	r4, #0	; 0x0
  426af8:	e3466000 	movt	r6, #24576	; 0x6000
  426afc:	e3a07000 	mov	r7, #0	; 0x0
  426b00:	e28cc008 	add	ip, ip, #8	; 0x8
  426b04:	e1c060f8 	strd	r6, [r0, #8]
  426b08:	e5804014 	str	r4, [r0, #20]
  426b0c:	e580c000 	str	ip, [r0]
  426b10:	e5c04004 	strb	r4, [r0, #4]
  426b14:	e8bd00d0 	pop	{r4, r6, r7}
  426b18:	e12fff1e 	bx	lr
  426b1c:	00a5e9c4 	.word	0x00a5e9c4
  426b20:	00003448 	.word	0x00003448
