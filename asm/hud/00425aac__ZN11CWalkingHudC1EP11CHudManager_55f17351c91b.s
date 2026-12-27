/* _ZN11CWalkingHudC1EP11CHudManager
 * CWalkingHud::CWalkingHud(CHudManager*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30152
 * Address: 0x00425aac  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CWalkingHud
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30152
 * Status: analysis listing
 */

00425aac <_ZN11CWalkingHudC1EP11CHudManager>:
  425aac:	e59f2038 	ldr	r2, [pc, #56]	; 425aec <_ZN11CWalkingHudC1EP11CHudManager+0x40>
  425ab0:	e59fc038 	ldr	ip, [pc, #56]	; 425af0 <_ZN11CWalkingHudC1EP11CHudManager+0x44>
  425ab4:	e08f2002 	add	r2, pc, r2
  425ab8:	e5801010 	str	r1, [r0, #16]
  425abc:	e92d0030 	push	{r4, r5}
  425ac0:	e792c00c 	ldr	ip, [r2, ip]
  425ac4:	e3a04000 	mov	r4, #0	; 0x0
  425ac8:	e5c04004 	strb	r4, [r0, #4]
  425acc:	e3034dc1 	movw	r4, #15809	; 0x3dc1
  425ad0:	e3005402 	movw	r5, #1026	; 0x402
  425ad4:	e3434040 	movt	r4, #12352	; 0x3040
  425ad8:	e28cc008 	add	ip, ip, #8	; 0x8
  425adc:	e1c040f8 	strd	r4, [r0, #8]
  425ae0:	e580c000 	str	ip, [r0]
  425ae4:	e8bd0030 	pop	{r4, r5}
  425ae8:	e12fff1e 	bx	lr
  425aec:	00a5f9f0 	.word	0x00a5f9f0
  425af0:	000021c4 	.word	0x000021c4
