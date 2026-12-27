/* _ZN11CoverObject3NewEb
 * CoverObject::New(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25127
 * Address: 0x00486f60  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:CoverObject; source candidate from embedded path
 * Source file candidate: CoverObject.cpp
 * Section: .text
 * Alias symbol indices: 25127
 * Status: analysis listing
 */

00486f60 <_ZN11CoverObject3NewEb>:
  486f60:	e59f102c 	ldr	r1, [pc, #44]	; 486f94 <_ZN11CoverObject3NewEb+0x34>
  486f64:	e3a020e3 	mov	r2, #227	; 0xe3
  486f68:	e92d4070 	push	{r4, r5, r6, lr}
  486f6c:	e3a03001 	mov	r3, #1	; 0x1
  486f70:	e1a04000 	mov	r4, r0
  486f74:	e08f1001 	add	r1, pc, r1
  486f78:	e3a00070 	mov	r0, #112	; 0x70
  486f7c:	ebfc14ca 	bl	38c2ac <_Z11CustomAllocjPKcii>
  486f80:	e1a01004 	mov	r1, r4
  486f84:	e1a05000 	mov	r5, r0
  486f88:	eb00003f 	bl	48708c <_ZN11CoverObjectC1Eb>
  486f8c:	e1a00005 	mov	r0, r5
  486f90:	e8bd8070 	pop	{r4, r5, r6, pc}
  486f94:	008a6938 	.word	0x008a6938
