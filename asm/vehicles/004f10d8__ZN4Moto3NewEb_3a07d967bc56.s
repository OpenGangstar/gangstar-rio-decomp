/* _ZN4Moto3NewEb
 * Moto::New(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26975
 * Address: 0x004f10d8  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto; source candidate from embedded path
 * Source file candidate: Moto.cpp
 * Section: .text
 * Alias symbol indices: 26975
 * Status: analysis listing
 */

004f10d8 <_ZN4Moto3NewEb>:
  4f10d8:	e59f102c 	ldr	r1, [pc, #44]	; 4f110c <_ZN4Moto3NewEb+0x34>
  4f10dc:	e3a020e3 	mov	r2, #227	; 0xe3
  4f10e0:	e92d4070 	push	{r4, r5, r6, lr}
  4f10e4:	e3a03001 	mov	r3, #1	; 0x1
  4f10e8:	e1a04000 	mov	r4, r0
  4f10ec:	e08f1001 	add	r1, pc, r1
  4f10f0:	e3a00d21 	mov	r0, #2112	; 0x840
  4f10f4:	ebfa6c6c 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4f10f8:	e1a01004 	mov	r1, r4
  4f10fc:	e1a05000 	mov	r5, r0
  4f1100:	eb0000ab 	bl	4f13b4 <_ZN4MotoC1Eb>
  4f1104:	e1a00005 	mov	r0, r5
  4f1108:	e8bd8070 	pop	{r4, r5, r6, pc}
  4f110c:	0083c7c0 	.word	0x0083c7c0
