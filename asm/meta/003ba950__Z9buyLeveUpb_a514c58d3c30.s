/* _Z9buyLeveUpb
 * buyLeveUp(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25907
 * Address: 0x003ba950  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:buyLeveUp
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25907
 * Status: analysis listing
 */

003ba950 <_Z9buyLeveUpb>:
  3ba950:	e92d4010 	push	{r4, lr}
  3ba954:	eb029950 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  3ba958:	e59f3020 	ldr	r3, [pc, #32]	; 3ba980 <_Z9buyLeveUpb+0x30>
  3ba95c:	e79f4003 	ldr	r4, [pc, r3]
  3ba960:	e5943000 	ldr	r3, [r4]
  3ba964:	e593167c 	ldr	r1, [r3, #1660]
  3ba968:	e2811001 	add	r1, r1, #1	; 0x1
  3ba96c:	eb02a1a4 	bl	463004 <_ZNK12StoryManager13getReputationEi>
  3ba970:	e1a01000 	mov	r1, r0
  3ba974:	e5940000 	ldr	r0, [r4]
  3ba978:	e8bd4010 	pop	{r4, lr}
  3ba97c:	ea03f357 	b	4b76e0 <_ZN6Player13setReputationEi>
  3ba980:	00ace290 	.word	0x00ace290
