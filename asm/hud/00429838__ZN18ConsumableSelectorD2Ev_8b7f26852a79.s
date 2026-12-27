/* _ZN18ConsumableSelectorD2Ev
 * ConsumableSelector::~ConsumableSelector()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32420
 * Address: 0x00429838  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:ConsumableSelector
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32420
 * Status: analysis listing
 */

00429838 <_ZN18ConsumableSelectorD2Ev>:
  429838:	e59f2030 	ldr	r2, [pc, #48]	; 429870 <_ZN18ConsumableSelectorD2Ev+0x38>
  42983c:	e59f3030 	ldr	r3, [pc, #48]	; 429874 <_ZN18ConsumableSelectorD2Ev+0x3c>
  429840:	e08f2002 	add	r2, pc, r2
  429844:	e92d4010 	push	{r4, lr}
  429848:	e7923003 	ldr	r3, [r2, r3]
  42984c:	e1a04000 	mov	r4, r0
  429850:	e283208c 	add	r2, r3, #140	; 0x8c
  429854:	e580200c 	str	r2, [r0, #12]
  429858:	e2832008 	add	r2, r3, #8	; 0x8
  42985c:	e283306c 	add	r3, r3, #108	; 0x6c
  429860:	e880000c 	stm	r0, {r2, r3}
  429864:	eb004349 	bl	43a590 <_ZN13SlideSelectorD2Ev>
  429868:	e1a00004 	mov	r0, r4
  42986c:	e8bd8010 	pop	{r4, pc}
  429870:	00a5bc64 	.word	0x00a5bc64
  429874:	00000dac 	.word	0x00000dac
