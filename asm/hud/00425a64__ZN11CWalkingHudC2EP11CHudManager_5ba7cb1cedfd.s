/* _ZN11CWalkingHudC2EP11CHudManager
 * CWalkingHud::CWalkingHud(CHudManager*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10106
 * Address: 0x00425a64  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CWalkingHud
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10106
 * Status: analysis listing
 */

00425a64 <_ZN11CWalkingHudC2EP11CHudManager>:
  425a64:	e59f2038 	ldr	r2, [pc, #56]	; 425aa4 <_ZN11CWalkingHudC2EP11CHudManager+0x40>
  425a68:	e59fc038 	ldr	ip, [pc, #56]	; 425aa8 <_ZN11CWalkingHudC2EP11CHudManager+0x44>
  425a6c:	e08f2002 	add	r2, pc, r2
  425a70:	e5801010 	str	r1, [r0, #16]
  425a74:	e92d0030 	push	{r4, r5}
  425a78:	e792c00c 	ldr	ip, [r2, ip]
  425a7c:	e3a04000 	mov	r4, #0	; 0x0
  425a80:	e5c04004 	strb	r4, [r0, #4]
  425a84:	e3034dc1 	movw	r4, #15809	; 0x3dc1
  425a88:	e3005402 	movw	r5, #1026	; 0x402
  425a8c:	e3434040 	movt	r4, #12352	; 0x3040
  425a90:	e28cc008 	add	ip, ip, #8	; 0x8
  425a94:	e1c040f8 	strd	r4, [r0, #8]
  425a98:	e580c000 	str	ip, [r0]
  425a9c:	e8bd0030 	pop	{r4, r5}
  425aa0:	e12fff1e 	bx	lr
  425aa4:	00a5fa38 	.word	0x00a5fa38
  425aa8:	000021c4 	.word	0x000021c4
