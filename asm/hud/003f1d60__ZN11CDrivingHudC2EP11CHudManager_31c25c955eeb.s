/* _ZN11CDrivingHudC2EP11CHudManager
 * CDrivingHud::CDrivingHud(CHudManager*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17614
 * Address: 0x003f1d60  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CDrivingHud
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17614
 * Status: analysis listing
 */

003f1d60 <_ZN11CDrivingHudC2EP11CHudManager>:
  3f1d60:	e59f2038 	ldr	r2, [pc, #56]	; 3f1da0 <_ZN11CDrivingHudC2EP11CHudManager+0x40>
  3f1d64:	e59fc038 	ldr	ip, [pc, #56]	; 3f1da4 <_ZN11CDrivingHudC2EP11CHudManager+0x44>
  3f1d68:	e08f2002 	add	r2, pc, r2
  3f1d6c:	e5801010 	str	r1, [r0, #16]
  3f1d70:	e92d0030 	push	{r4, r5}
  3f1d74:	e792c00c 	ldr	ip, [r2, ip]
  3f1d78:	e3a04000 	mov	r4, #0	; 0x0
  3f1d7c:	e5c04004 	strb	r4, [r0, #4]
  3f1d80:	e3034998 	movw	r4, #14744	; 0x3998
  3f1d84:	e3a05000 	mov	r5, #0	; 0x0
  3f1d88:	e34149b0 	movt	r4, #6576	; 0x19b0
  3f1d8c:	e28cc008 	add	ip, ip, #8	; 0x8
  3f1d90:	e1c040f8 	strd	r4, [r0, #8]
  3f1d94:	e580c000 	str	ip, [r0]
  3f1d98:	e8bd0030 	pop	{r4, r5}
  3f1d9c:	e12fff1e 	bx	lr
  3f1da0:	00a9373c 	.word	0x00a9373c
  3f1da4:	0000433c 	.word	0x0000433c
