/* _ZN27CustomTexturePolicySelectorD0Ev
 * CustomTexturePolicySelector::~CustomTexturePolicySelector()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19640
 * Address: 0x00468194  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomTexturePolicySelector
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19640
 * Status: analysis listing
 */

00468194 <_ZN27CustomTexturePolicySelectorD0Ev>:
  468194:	e59f2044 	ldr	r2, [pc, #68]	; 4681e0 <_ZN27CustomTexturePolicySelectorD0Ev+0x4c>
  468198:	e59f1044 	ldr	r1, [pc, #68]	; 4681e4 <_ZN27CustomTexturePolicySelectorD0Ev+0x50>
  46819c:	e92d4010 	push	{r4, lr}
  4681a0:	e08f2002 	add	r2, pc, r2
  4681a4:	e5903004 	ldr	r3, [r0, #4]
  4681a8:	e1a04000 	mov	r4, r0
  4681ac:	e7921001 	ldr	r1, [r2, r1]
  4681b0:	e3530000 	cmp	r3, #0	; 0x0
  4681b4:	e2811008 	add	r1, r1, #8	; 0x8
  4681b8:	e5801000 	str	r1, [r0]
  4681bc:	0a000003 	beq	4681d0 <_ZN27CustomTexturePolicySelectorD0Ev+0x3c>
  4681c0:	e1a00003 	mov	r0, r3
  4681c4:	e5933000 	ldr	r3, [r3]
  4681c8:	e1a0e00f 	mov	lr, pc
  4681cc:	e593f004 	ldr	pc, [r3, #4]
  4681d0:	e1a00004 	mov	r0, r4
  4681d4:	ebfc9122 	bl	38c664 <_ZdlPv>
  4681d8:	e1a00004 	mov	r0, r4
  4681dc:	e8bd8010 	pop	{r4, pc}
  4681e0:	00a1d304 	.word	0x00a1d304
  4681e4:	00004248 	.word	0x00004248
