/* _ZN11CDrivingHudC1EP11CHudManager
 * CDrivingHud::CDrivingHud(CHudManager*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26235
 * Address: 0x003f1da8  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CDrivingHud
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26235
 * Status: analysis listing
 */

003f1da8 <_ZN11CDrivingHudC1EP11CHudManager>:
  3f1da8:	e59f2038 	ldr	r2, [pc, #56]	; 3f1de8 <_ZN11CDrivingHudC1EP11CHudManager+0x40>
  3f1dac:	e59fc038 	ldr	ip, [pc, #56]	; 3f1dec <_ZN11CDrivingHudC1EP11CHudManager+0x44>
  3f1db0:	e08f2002 	add	r2, pc, r2
  3f1db4:	e5801010 	str	r1, [r0, #16]
  3f1db8:	e92d0030 	push	{r4, r5}
  3f1dbc:	e792c00c 	ldr	ip, [r2, ip]
  3f1dc0:	e3a04000 	mov	r4, #0	; 0x0
  3f1dc4:	e5c04004 	strb	r4, [r0, #4]
  3f1dc8:	e3034998 	movw	r4, #14744	; 0x3998
  3f1dcc:	e3a05000 	mov	r5, #0	; 0x0
  3f1dd0:	e34149b0 	movt	r4, #6576	; 0x19b0
  3f1dd4:	e28cc008 	add	ip, ip, #8	; 0x8
  3f1dd8:	e1c040f8 	strd	r4, [r0, #8]
  3f1ddc:	e580c000 	str	ip, [r0]
  3f1de0:	e8bd0030 	pop	{r4, r5}
  3f1de4:	e12fff1e 	bx	lr
  3f1de8:	00a936f4 	.word	0x00a936f4
  3f1dec:	0000433c 	.word	0x0000433c
