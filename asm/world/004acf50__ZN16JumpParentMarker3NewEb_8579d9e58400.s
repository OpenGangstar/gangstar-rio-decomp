/* _ZN16JumpParentMarker3NewEb
 * JumpParentMarker::New(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32383
 * Address: 0x004acf50  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:JumpParentMarker
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32383
 * Status: analysis listing
 */

004acf50 <_ZN16JumpParentMarker3NewEb>:
  4acf50:	e59f102c 	ldr	r1, [pc, #44]	; 4acf84 <_ZN16JumpParentMarker3NewEb+0x34>
  4acf54:	e3a020e3 	mov	r2, #227	; 0xe3
  4acf58:	e92d4070 	push	{r4, r5, r6, lr}
  4acf5c:	e3a03001 	mov	r3, #1	; 0x1
  4acf60:	e1a04000 	mov	r4, r0
  4acf64:	e08f1001 	add	r1, pc, r1
  4acf68:	e3a000b8 	mov	r0, #184	; 0xb8
  4acf6c:	ebfb7cce 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4acf70:	e1a01004 	mov	r1, r4
  4acf74:	e1a05000 	mov	r5, r0
  4acf78:	eb0000c0 	bl	4ad280 <_ZN16JumpParentMarkerC1Eb>
  4acf7c:	e1a00005 	mov	r0, r5
  4acf80:	e8bd8070 	pop	{r4, r5, r6, pc}
  4acf84:	00880948 	.word	0x00880948
