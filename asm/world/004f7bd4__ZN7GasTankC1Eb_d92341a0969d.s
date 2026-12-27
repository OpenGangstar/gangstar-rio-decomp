/* _ZN7GasTankC1Eb
 * GasTank::GasTank(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23888
 * Address: 0x004f7bd4  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GasTank
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23888
 * Status: analysis listing
 */

004f7bd4 <_ZN7GasTankC1Eb>:
  4f7bd4:	e92d4070 	push	{r4, r5, r6, lr}
  4f7bd8:	e59f5034 	ldr	r5, [pc, #52]	; 4f7c14 <_ZN7GasTankC1Eb+0x40>
  4f7bdc:	e1a04000 	mov	r4, r0
  4f7be0:	ebfffaac 	bl	4f6698 <_ZN10GameObjectC2Eb>
  4f7be4:	e59f302c 	ldr	r3, [pc, #44]	; 4f7c18 <_ZN7GasTankC1Eb+0x44>
  4f7be8:	e08f5005 	add	r5, pc, r5
  4f7bec:	e3a02000 	mov	r2, #0	; 0x0
  4f7bf0:	e1a00004 	mov	r0, r4
  4f7bf4:	e584210c 	str	r2, [r4, #268]
  4f7bf8:	e7953003 	ldr	r3, [r5, r3]
  4f7bfc:	e5842108 	str	r2, [r4, #264]
  4f7c00:	e2832e16 	add	r2, r3, #352	; 0x160
  4f7c04:	e2833008 	add	r3, r3, #8	; 0x8
  4f7c08:	e5842004 	str	r2, [r4, #4]
  4f7c0c:	e5843000 	str	r3, [r4]
  4f7c10:	e8bd8070 	pop	{r4, r5, r6, pc}
  4f7c14:	0098d8bc 	.word	0x0098d8bc
  4f7c18:	000035a0 	.word	0x000035a0
