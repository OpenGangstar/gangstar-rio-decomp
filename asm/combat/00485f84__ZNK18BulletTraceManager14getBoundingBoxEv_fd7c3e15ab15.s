/* _ZNK18BulletTraceManager14getBoundingBoxEv
 * BulletTraceManager::getBoundingBox() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5350
 * Address: 0x00485f84  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:BulletTraceManager; source candidate from embedded path
 * Source file candidate: BulletTraceManager.cpp
 * Section: .text
 * Alias symbol indices: 5350
 * Status: analysis listing
 */

00485f84 <_ZNK18BulletTraceManager14getBoundingBoxEv>:
  485f84:	e92d4010 	push	{r4, lr}
  485f88:	e59f405c 	ldr	r4, [pc, #92]	; 485fec <_ZNK18BulletTraceManager14getBoundingBoxEv+0x68>
  485f8c:	e08f4004 	add	r4, pc, r4
  485f90:	e5943000 	ldr	r3, [r4]
  485f94:	e3130001 	tst	r3, #1	; 0x1
  485f98:	0a000002 	beq	485fa8 <_ZNK18BulletTraceManager14getBoundingBoxEv+0x24>
  485f9c:	e59f004c 	ldr	r0, [pc, #76]	; 485ff0 <_ZNK18BulletTraceManager14getBoundingBoxEv+0x6c>
  485fa0:	e08f0000 	add	r0, pc, r0
  485fa4:	e8bd8010 	pop	{r4, pc}
  485fa8:	e1a00004 	mov	r0, r4
  485fac:	ebfbabc1 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  485fb0:	e3500000 	cmp	r0, #0	; 0x0
  485fb4:	0afffff8 	beq	485f9c <_ZNK18BulletTraceManager14getBoundingBoxEv+0x18>
  485fb8:	e59f3034 	ldr	r3, [pc, #52]	; 485ff4 <_ZNK18BulletTraceManager14getBoundingBoxEv+0x70>
  485fbc:	eddf7a09 	flds	s15, [pc, #36]
  485fc0:	e1a00004 	mov	r0, r4
  485fc4:	e08f3003 	add	r3, pc, r3
  485fc8:	edc37a05 	fsts	s15, [r3, #20]
  485fcc:	edc37a00 	fsts	s15, [r3]
  485fd0:	edc37a01 	fsts	s15, [r3, #4]
  485fd4:	edc37a02 	fsts	s15, [r3, #8]
  485fd8:	edc37a03 	fsts	s15, [r3, #12]
  485fdc:	edc37a04 	fsts	s15, [r3, #16]
  485fe0:	ebfbac62 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  485fe4:	eaffffec 	b	485f9c <_ZNK18BulletTraceManager14getBoundingBoxEv+0x18>
  485fe8:	00000000 	.word	0x00000000
  485fec:	00b99a44 	.word	0x00b99a44
  485ff0:	00b99a38 	.word	0x00b99a38
  485ff4:	00b99a14 	.word	0x00b99a14
