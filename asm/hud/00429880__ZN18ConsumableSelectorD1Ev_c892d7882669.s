/* _ZN18ConsumableSelectorD1Ev
 * ConsumableSelector::~ConsumableSelector()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20888
 * Address: 0x00429880  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:ConsumableSelector
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20888
 * Status: analysis listing
 */

00429880 <_ZN18ConsumableSelectorD1Ev>:
  429880:	e59f2030 	ldr	r2, [pc, #48]	; 4298b8 <_ZN18ConsumableSelectorD1Ev+0x38>
  429884:	e59f3030 	ldr	r3, [pc, #48]	; 4298bc <_ZN18ConsumableSelectorD1Ev+0x3c>
  429888:	e08f2002 	add	r2, pc, r2
  42988c:	e92d4010 	push	{r4, lr}
  429890:	e7923003 	ldr	r3, [r2, r3]
  429894:	e1a04000 	mov	r4, r0
  429898:	e283208c 	add	r2, r3, #140	; 0x8c
  42989c:	e580200c 	str	r2, [r0, #12]
  4298a0:	e2832008 	add	r2, r3, #8	; 0x8
  4298a4:	e283306c 	add	r3, r3, #108	; 0x6c
  4298a8:	e880000c 	stm	r0, {r2, r3}
  4298ac:	eb004337 	bl	43a590 <_ZN13SlideSelectorD2Ev>
  4298b0:	e1a00004 	mov	r0, r4
  4298b4:	e8bd8010 	pop	{r4, pc}
  4298b8:	00a5bc1c 	.word	0x00a5bc1c
  4298bc:	00000dac 	.word	0x00000dac
