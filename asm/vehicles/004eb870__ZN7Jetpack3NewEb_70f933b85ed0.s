/* _ZN7Jetpack3NewEb
 * Jetpack::New(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22024
 * Address: 0x004eb870  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Jetpack; source candidate from embedded path
 * Source file candidate: Jetpack.cpp
 * Section: .text
 * Alias symbol indices: 22024
 * Status: analysis listing
 */

004eb870 <_ZN7Jetpack3NewEb>:
  4eb870:	e59f102c 	ldr	r1, [pc, #44]	; 4eb8a4 <_ZN7Jetpack3NewEb+0x34>
  4eb874:	e3a020e3 	mov	r2, #227	; 0xe3
  4eb878:	e92d4070 	push	{r4, r5, r6, lr}
  4eb87c:	e3a03001 	mov	r3, #1	; 0x1
  4eb880:	e1a04000 	mov	r4, r0
  4eb884:	e08f1001 	add	r1, pc, r1
  4eb888:	e3a00e92 	mov	r0, #2336	; 0x920
  4eb88c:	ebfa8286 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4eb890:	e1a01004 	mov	r1, r4
  4eb894:	e1a05000 	mov	r5, r0
  4eb898:	eb000115 	bl	4ebcf4 <_ZN7JetpackC1Eb>
  4eb89c:	e1a00005 	mov	r0, r5
  4eb8a0:	e8bd8070 	pop	{r4, r5, r6, pc}
  4eb8a4:	00842028 	.word	0x00842028
