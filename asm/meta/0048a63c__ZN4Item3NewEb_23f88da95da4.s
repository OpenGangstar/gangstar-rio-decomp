/* _ZN4Item3NewEb
 * Item::New(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9263
 * Address: 0x0048a63c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Item
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9263
 * Status: analysis listing
 */

0048a63c <_ZN4Item3NewEb>:
  48a63c:	e59f102c 	ldr	r1, [pc, #44]	; 48a670 <_ZN4Item3NewEb+0x34>
  48a640:	e3a020e3 	mov	r2, #227	; 0xe3
  48a644:	e92d4070 	push	{r4, r5, r6, lr}
  48a648:	e3a03001 	mov	r3, #1	; 0x1
  48a64c:	e1a04000 	mov	r4, r0
  48a650:	e08f1001 	add	r1, pc, r1
  48a654:	e3a000a8 	mov	r0, #168	; 0xa8
  48a658:	ebfc0713 	bl	38c2ac <_Z11CustomAllocjPKcii>
  48a65c:	e1a01004 	mov	r1, r4
  48a660:	e1a05000 	mov	r5, r0
  48a664:	eb000197 	bl	48acc8 <_ZN4ItemC1Eb>
  48a668:	e1a00005 	mov	r0, r5
  48a66c:	e8bd8070 	pop	{r4, r5, r6, pc}
  48a670:	008a325c 	.word	0x008a325c
