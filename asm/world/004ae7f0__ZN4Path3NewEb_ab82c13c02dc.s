/* _ZN4Path3NewEb
 * Path::New(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13376
 * Address: 0x004ae7f0  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Path
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13376
 * Status: analysis listing
 */

004ae7f0 <_ZN4Path3NewEb>:
  4ae7f0:	e59f102c 	ldr	r1, [pc, #44]	; 4ae824 <_ZN4Path3NewEb+0x34>
  4ae7f4:	e3a020e3 	mov	r2, #227	; 0xe3
  4ae7f8:	e92d4070 	push	{r4, r5, r6, lr}
  4ae7fc:	e3a03001 	mov	r3, #1	; 0x1
  4ae800:	e1a04000 	mov	r4, r0
  4ae804:	e08f1001 	add	r1, pc, r1
  4ae808:	e3a000bc 	mov	r0, #188	; 0xbc
  4ae80c:	ebfb76a6 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4ae810:	e1a01004 	mov	r1, r4
  4ae814:	e1a05000 	mov	r5, r0
  4ae818:	eb00008d 	bl	4aea54 <_ZN4PathC1Eb>
  4ae81c:	e1a00005 	mov	r0, r5
  4ae820:	e8bd8070 	pop	{r4, r5, r6, pc}
  4ae824:	0087f0a8 	.word	0x0087f0a8
