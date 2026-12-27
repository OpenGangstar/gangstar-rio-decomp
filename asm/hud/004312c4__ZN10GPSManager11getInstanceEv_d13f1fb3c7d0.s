/* _ZN10GPSManager11getInstanceEv
 * GPSManager::getInstance()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10853
 * Address: 0x004312c4  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:GPSManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10853
 * Status: analysis listing
 */

004312c4 <_ZN10GPSManager11getInstanceEv>:
  4312c4:	e92d4070 	push	{r4, r5, r6, lr}
  4312c8:	e59f405c 	ldr	r4, [pc, #92]	; 43132c <_ZN10GPSManager11getInstanceEv+0x68>
  4312cc:	e08f4004 	add	r4, pc, r4
  4312d0:	e5943000 	ldr	r3, [r4]
  4312d4:	e3130001 	tst	r3, #1	; 0x1
  4312d8:	0a000002 	beq	4312e8 <_ZN10GPSManager11getInstanceEv+0x24>
  4312dc:	e59f004c 	ldr	r0, [pc, #76]	; 431330 <_ZN10GPSManager11getInstanceEv+0x6c>
  4312e0:	e08f0000 	add	r0, pc, r0
  4312e4:	e8bd8070 	pop	{r4, r5, r6, pc}
  4312e8:	e1a00004 	mov	r0, r4
  4312ec:	ebfcfef1 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  4312f0:	e3500000 	cmp	r0, #0	; 0x0
  4312f4:	0afffff8 	beq	4312dc <_ZN10GPSManager11getInstanceEv+0x18>
  4312f8:	e59f5034 	ldr	r5, [pc, #52]	; 431334 <_ZN10GPSManager11getInstanceEv+0x70>
  4312fc:	e08f5005 	add	r5, pc, r5
  431300:	e1a00005 	mov	r0, r5
  431304:	ebfffebf 	bl	430e08 <_ZN10GPSManagerC1Ev>
  431308:	e1a00004 	mov	r0, r4
  43130c:	ebfcff97 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  431310:	e59f3020 	ldr	r3, [pc, #32]	; 431338 <_ZN10GPSManager11getInstanceEv+0x74>
  431314:	e1a00005 	mov	r0, r5
  431318:	e79f1003 	ldr	r1, [pc, r3]
  43131c:	e59f3018 	ldr	r3, [pc, #24]	; 43133c <_ZN10GPSManager11getInstanceEv+0x78>
  431320:	e79f2003 	ldr	r2, [pc, r3]
  431324:	ebfcfdbd 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  431328:	eaffffeb 	b	4312dc <_ZN10GPSManager11getInstanceEv+0x18>
  43132c:	00bee314 	.word	0x00bee314
  431330:	00bee304 	.word	0x00bee304
  431334:	00bee2e8 	.word	0x00bee2e8
  431338:	00a585a8 	.word	0x00a585a8
  43133c:	00a559bc 	.word	0x00a559bc
