/* _ZN7EnvZone3NewEb
 * EnvZone::New(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34100
 * Address: 0x004885a0  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:EnvZone; source candidate from embedded path
 * Source file candidate: EnvZone.cpp
 * Section: .text
 * Alias symbol indices: 34100
 * Status: analysis listing
 */

004885a0 <_ZN7EnvZone3NewEb>:
  4885a0:	e59f102c 	ldr	r1, [pc, #44]	; 4885d4 <_ZN7EnvZone3NewEb+0x34>
  4885a4:	e3a020e3 	mov	r2, #227	; 0xe3
  4885a8:	e92d4070 	push	{r4, r5, r6, lr}
  4885ac:	e3a03001 	mov	r3, #1	; 0x1
  4885b0:	e1a04000 	mov	r4, r0
  4885b4:	e08f1001 	add	r1, pc, r1
  4885b8:	e3a000f0 	mov	r0, #240	; 0xf0
  4885bc:	ebfc0f3a 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4885c0:	e1a01004 	mov	r1, r4
  4885c4:	e1a05000 	mov	r5, r0
  4885c8:	eb0000cd 	bl	488904 <_ZN7EnvZoneC1Eb>
  4885cc:	e1a00005 	mov	r0, r5
  4885d0:	e8bd8070 	pop	{r4, r5, r6, pc}
  4885d4:	008a52f8 	.word	0x008a52f8
