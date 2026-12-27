/* _ZN7Vehicle10debugDoorsEv
 * Vehicle::debugDoors()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10388
 * Address: 0x0062d988  Size: 0x9c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 10388
 * Status: analysis listing
 */

0062d988 <_ZN7Vehicle10debugDoorsEv>:
  62d988:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  62d98c:	e1a05000 	mov	r5, r0
  62d990:	e59f0080 	ldr	r0, [pc, #128]	; 62da18 <_ZN7Vehicle10debugDoorsEv+0x90>
  62d994:	e08f0000 	add	r0, pc, r0
  62d998:	eb0b5d5a 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  62d99c:	e59537d4 	ldr	r3, [r5, #2004]
  62d9a0:	e3530000 	cmp	r3, #0	; 0x0
  62d9a4:	d8bd81f0 	pople	{r4, r5, r6, r7, r8, pc}
  62d9a8:	e59f606c 	ldr	r6, [pc, #108]	; 62da1c <_ZN7Vehicle10debugDoorsEv+0x94>
  62d9ac:	e3a04000 	mov	r4, #0	; 0x0
  62d9b0:	e59f7068 	ldr	r7, [pc, #104]	; 62da20 <_ZN7Vehicle10debugDoorsEv+0x98>
  62d9b4:	e08f6006 	add	r6, pc, r6
  62d9b8:	e08f7007 	add	r7, pc, r7
  62d9bc:	ea000004 	b	62d9d4 <_ZN7Vehicle10debugDoorsEv+0x4c>
  62d9c0:	ebfffe6c 	bl	62d378 <_ZNK7Vehicle11getDoorUserEi>
  62d9c4:	e59537d4 	ldr	r3, [r5, #2004]
  62d9c8:	e2844001 	add	r4, r4, #1	; 0x1
  62d9cc:	e1530004 	cmp	r3, r4
  62d9d0:	da00000f 	ble	62da14 <_ZN7Vehicle10debugDoorsEv+0x8c>
  62d9d4:	e1a01004 	mov	r1, r4
  62d9d8:	e1a00006 	mov	r0, r6
  62d9dc:	eb0b5d49 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  62d9e0:	e1a01004 	mov	r1, r4
  62d9e4:	e1a00005 	mov	r0, r5
  62d9e8:	ebfffe62 	bl	62d378 <_ZNK7Vehicle11getDoorUserEi>
  62d9ec:	e1a01004 	mov	r1, r4
  62d9f0:	e3500000 	cmp	r0, #0	; 0x0
  62d9f4:	e1a00005 	mov	r0, r5
  62d9f8:	1afffff0 	bne	62d9c0 <_ZN7Vehicle10debugDoorsEv+0x38>
  62d9fc:	e1a00007 	mov	r0, r7
  62da00:	e2844001 	add	r4, r4, #1	; 0x1
  62da04:	eb0b5d3f 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  62da08:	e59537d4 	ldr	r3, [r5, #2004]
  62da0c:	e1530004 	cmp	r3, r4
  62da10:	caffffef 	bgt	62d9d4 <_ZN7Vehicle10debugDoorsEv+0x4c>
  62da14:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  62da18:	00727e6c 	.word	0x00727e6c
  62da1c:	00727e54 	.word	0x00727e54
  62da20:	0076834c 	.word	0x0076834c
