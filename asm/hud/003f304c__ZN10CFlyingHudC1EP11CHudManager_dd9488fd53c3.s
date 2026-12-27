/* _ZN10CFlyingHudC1EP11CHudManager
 * CFlyingHud::CFlyingHud(CHudManager*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27360
 * Address: 0x003f304c  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CFlyingHud
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27360
 * Status: analysis listing
 */

003f304c <_ZN10CFlyingHudC1EP11CHudManager>:
  3f304c:	e59f2038 	ldr	r2, [pc, #56]	; 3f308c <_ZN10CFlyingHudC1EP11CHudManager+0x40>
  3f3050:	e59fc038 	ldr	ip, [pc, #56]	; 3f3090 <_ZN10CFlyingHudC1EP11CHudManager+0x44>
  3f3054:	e08f2002 	add	r2, pc, r2
  3f3058:	e5801010 	str	r1, [r0, #16]
  3f305c:	e92d0030 	push	{r4, r5}
  3f3060:	e792c00c 	ldr	ip, [r2, ip]
  3f3064:	e3a04000 	mov	r4, #0	; 0x0
  3f3068:	e5c04004 	strb	r4, [r0, #4]
  3f306c:	e3034990 	movw	r4, #14736	; 0x3990
  3f3070:	e3a05000 	mov	r5, #0	; 0x0
  3f3074:	e341490f 	movt	r4, #6415	; 0x190f
  3f3078:	e28cc008 	add	ip, ip, #8	; 0x8
  3f307c:	e1c040f8 	strd	r4, [r0, #8]
  3f3080:	e580c000 	str	ip, [r0]
  3f3084:	e8bd0030 	pop	{r4, r5}
  3f3088:	e12fff1e 	bx	lr
  3f308c:	00a92450 	.word	0x00a92450
  3f3090:	000038ec 	.word	0x000038ec
