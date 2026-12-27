/* _ZN7GasTankC2Eb
 * GasTank::GasTank(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12035
 * Address: 0x004f7b8c  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GasTank
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12035
 * Status: analysis listing
 */

004f7b8c <_ZN7GasTankC2Eb>:
  4f7b8c:	e92d4070 	push	{r4, r5, r6, lr}
  4f7b90:	e59f5034 	ldr	r5, [pc, #52]	; 4f7bcc <_ZN7GasTankC2Eb+0x40>
  4f7b94:	e1a04000 	mov	r4, r0
  4f7b98:	ebfffabe 	bl	4f6698 <_ZN10GameObjectC2Eb>
  4f7b9c:	e59f302c 	ldr	r3, [pc, #44]	; 4f7bd0 <_ZN7GasTankC2Eb+0x44>
  4f7ba0:	e08f5005 	add	r5, pc, r5
  4f7ba4:	e3a02000 	mov	r2, #0	; 0x0
  4f7ba8:	e1a00004 	mov	r0, r4
  4f7bac:	e584210c 	str	r2, [r4, #268]
  4f7bb0:	e7953003 	ldr	r3, [r5, r3]
  4f7bb4:	e5842108 	str	r2, [r4, #264]
  4f7bb8:	e2832e16 	add	r2, r3, #352	; 0x160
  4f7bbc:	e2833008 	add	r3, r3, #8	; 0x8
  4f7bc0:	e5842004 	str	r2, [r4, #4]
  4f7bc4:	e5843000 	str	r3, [r4]
  4f7bc8:	e8bd8070 	pop	{r4, r5, r6, pc}
  4f7bcc:	0098d904 	.word	0x0098d904
  4f7bd0:	000035a0 	.word	0x000035a0
