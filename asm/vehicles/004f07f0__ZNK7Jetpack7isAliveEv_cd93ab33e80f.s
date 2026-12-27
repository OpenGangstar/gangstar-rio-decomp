/* _ZNK7Jetpack7isAliveEv
 * Jetpack::isAlive() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 342
 * Address: 0x004f07f0  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Jetpack; source candidate from embedded path
 * Source file candidate: Jetpack.cpp
 * Section: .text
 * Alias symbol indices: 342
 * Status: analysis listing
 */

004f07f0 <_ZNK7Jetpack7isAliveEv>:
  4f07f0:	e92d4010 	push	{r4, lr}
  4f07f4:	e1a04000 	mov	r4, r0
  4f07f8:	ebfb77f1 	bl	3ce7c4 <_ZNK11LevelObject7isAliveEv>
  4f07fc:	e3500000 	cmp	r0, #0	; 0x0
  4f0800:	0a000008 	beq	4f0828 <_ZNK7Jetpack7isAliveEv+0x38>
  4f0804:	e5d43791 	ldrb	r3, [r4, #1937]
  4f0808:	e3530000 	cmp	r3, #0	; 0x0
  4f080c:	1a000005 	bne	4f0828 <_ZNK7Jetpack7isAliveEv+0x38>
  4f0810:	e5943374 	ldr	r3, [r4, #884]
  4f0814:	e3530000 	cmp	r3, #0	; 0x0
  4f0818:	1a000002 	bne	4f0828 <_ZNK7Jetpack7isAliveEv+0x38>
  4f081c:	e5d404f4 	ldrb	r0, [r4, #1268]
  4f0820:	e2200001 	eor	r0, r0, #1	; 0x1
  4f0824:	e8bd8010 	pop	{r4, pc}
  4f0828:	e3a00000 	mov	r0, #0	; 0x0
  4f082c:	e8bd8010 	pop	{r4, pc}
