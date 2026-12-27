/* _ZNK8Behavior12resolveChildEPK11LevelObjecti
 * Behavior::resolveChild(LevelObject const*, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19073
 * Address: 0x0044f704  Size: 0xbc
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:Behavior; source candidate from embedded path
 * Source file candidate: Behavior.cpp
 * Section: .text
 * Alias symbol indices: 19073
 * Status: analysis listing
 */

0044f704 <_ZNK8Behavior12resolveChildEPK11LevelObjecti>:
  44f704:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  44f708:	e282a002 	add	sl, r2, #2	; 0x2
  44f70c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  44f710:	e1a0b002 	mov	fp, r2
  44f714:	e790310a 	ldr	r3, [r0, sl, lsl #2]
  44f718:	e1a05000 	mov	r5, r0
  44f71c:	e1a08001 	mov	r8, r1
  44f720:	e3530000 	cmp	r3, #0	; 0x0
  44f724:	da00001e 	ble	44f7a4 <_ZNK8Behavior12resolveChildEPK11LevelObjecti+0xa0>
  44f728:	e3a04000 	mov	r4, #0	; 0x0
  44f72c:	e2826004 	add	r6, r2, #4	; 0x4
  44f730:	e28d9004 	add	r9, sp, #4	; 0x4
  44f734:	e7953106 	ldr	r3, [r5, r6, lsl #2]
  44f738:	e3a02000 	mov	r2, #0	; 0x0
  44f73c:	e1a07104 	lsl	r7, r4, #2
  44f740:	e1a01008 	mov	r1, r8
  44f744:	e1a00009 	mov	r0, r9
  44f748:	e7933104 	ldr	r3, [r3, r4, lsl #2]
  44f74c:	e2844001 	add	r4, r4, #1	; 0x1
  44f750:	e593300c 	ldr	r3, [r3, #12]
  44f754:	e1530002 	cmp	r3, r2
  44f758:	e58d3004 	str	r3, [sp, #4]
  44f75c:	0a000002 	beq	44f76c <_ZNK8Behavior12resolveChildEPK11LevelObjecti+0x68>
  44f760:	eb0003bd 	bl	45065c <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  44f764:	e3500000 	cmp	r0, #0	; 0x0
  44f768:	0a00000a 	beq	44f798 <_ZNK8Behavior12resolveChildEPK11LevelObjecti+0x94>
  44f76c:	e7953106 	ldr	r3, [r5, r6, lsl #2]
  44f770:	e1a01008 	mov	r1, r8
  44f774:	e7933007 	ldr	r3, [r3, r7]
  44f778:	e5930008 	ldr	r0, [r3, #8]
  44f77c:	ebffff8f 	bl	44f5c0 <_ZNK8Behavior8canEnterEPK11LevelObject>
  44f780:	e3500000 	cmp	r0, #0	; 0x0
  44f784:	0a000003 	beq	44f798 <_ZNK8Behavior12resolveChildEPK11LevelObjecti+0x94>
  44f788:	e7953106 	ldr	r3, [r5, r6, lsl #2]
  44f78c:	e7930007 	ldr	r0, [r3, r7]
  44f790:	e28dd00c 	add	sp, sp, #12	; 0xc
  44f794:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  44f798:	e795310a 	ldr	r3, [r5, sl, lsl #2]
  44f79c:	e1530004 	cmp	r3, r4
  44f7a0:	caffffe3 	bgt	44f734 <_ZNK8Behavior12resolveChildEPK11LevelObjecti+0x30>
  44f7a4:	e5950028 	ldr	r0, [r5, #40]
  44f7a8:	e3500000 	cmp	r0, #0	; 0x0
  44f7ac:	0afffff7 	beq	44f790 <_ZNK8Behavior12resolveChildEPK11LevelObjecti+0x8c>
  44f7b0:	e1a01008 	mov	r1, r8
  44f7b4:	e1a0200b 	mov	r2, fp
  44f7b8:	ebffffd1 	bl	44f704 <_ZNK8Behavior12resolveChildEPK11LevelObjecti>
  44f7bc:	eafffff3 	b	44f790 <_ZNK8Behavior12resolveChildEPK11LevelObjecti+0x8c>
