/* _ZN10CFlyingHudC2EP11CHudManager
 * CFlyingHud::CFlyingHud(CHudManager*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19141
 * Address: 0x003f3004  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CFlyingHud
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19141
 * Status: analysis listing
 */

003f3004 <_ZN10CFlyingHudC2EP11CHudManager>:
  3f3004:	e59f2038 	ldr	r2, [pc, #56]	; 3f3044 <_ZN10CFlyingHudC2EP11CHudManager+0x40>
  3f3008:	e59fc038 	ldr	ip, [pc, #56]	; 3f3048 <_ZN10CFlyingHudC2EP11CHudManager+0x44>
  3f300c:	e08f2002 	add	r2, pc, r2
  3f3010:	e5801010 	str	r1, [r0, #16]
  3f3014:	e92d0030 	push	{r4, r5}
  3f3018:	e792c00c 	ldr	ip, [r2, ip]
  3f301c:	e3a04000 	mov	r4, #0	; 0x0
  3f3020:	e5c04004 	strb	r4, [r0, #4]
  3f3024:	e3034990 	movw	r4, #14736	; 0x3990
  3f3028:	e3a05000 	mov	r5, #0	; 0x0
  3f302c:	e341490f 	movt	r4, #6415	; 0x190f
  3f3030:	e28cc008 	add	ip, ip, #8	; 0x8
  3f3034:	e1c040f8 	strd	r4, [r0, #8]
  3f3038:	e580c000 	str	ip, [r0]
  3f303c:	e8bd0030 	pop	{r4, r5}
  3f3040:	e12fff1e 	bx	lr
  3f3044:	00a92498 	.word	0x00a92498
  3f3048:	000038ec 	.word	0x000038ec
