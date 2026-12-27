/* _ZN9Character3NewEb
 * Character::New(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34581
 * Address: 0x00565320  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 34581
 * Status: analysis listing
 */

00565320 <_ZN9Character3NewEb>:
  565320:	e59f102c 	ldr	r1, [pc, #44]	; 565354 <_ZN9Character3NewEb+0x34>
  565324:	e3a020e3 	mov	r2, #227	; 0xe3
  565328:	e92d4070 	push	{r4, r5, r6, lr}
  56532c:	e3a03001 	mov	r3, #1	; 0x1
  565330:	e1a04000 	mov	r4, r0
  565334:	e08f1001 	add	r1, pc, r1
  565338:	e3a00eb1 	mov	r0, #2832	; 0xb10
  56533c:	ebf89bda 	bl	38c2ac <_Z11CustomAllocjPKcii>
  565340:	e1a01004 	mov	r1, r4
  565344:	e1a05000 	mov	r5, r0
  565348:	eb000287 	bl	565d6c <_ZN9CharacterC1Eb>
  56534c:	e1a00005 	mov	r0, r5
  565350:	e8bd8070 	pop	{r4, r5, r6, pc}
  565354:	007c8578 	.word	0x007c8578
