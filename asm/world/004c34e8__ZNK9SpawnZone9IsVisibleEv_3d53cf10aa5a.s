/* _ZNK9SpawnZone9IsVisibleEv
 * SpawnZone::IsVisible() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13940
 * Address: 0x004c34e8  Size: 0xa0
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnZone
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13940
 * Status: analysis listing
 */

004c34e8 <_ZNK9SpawnZone9IsVisibleEv>:
  4c34e8:	e5903088 	ldr	r3, [r0, #136]
  4c34ec:	e59f208c 	ldr	r2, [pc, #140]	; 4c3580 <_ZNK9SpawnZone9IsVisibleEv+0x98>
  4c34f0:	e2433001 	sub	r3, r3, #1	; 0x1
  4c34f4:	e08f2002 	add	r2, pc, r2
  4c34f8:	e3530004 	cmp	r3, #4	; 0x4
  4c34fc:	908ff103 	addls	pc, pc, r3, lsl #2
  4c3500:	ea000004 	b	4c3518 <_ZNK9SpawnZone9IsVisibleEv+0x30>
  4c3504:	ea00000d 	b	4c3540 <_ZNK9SpawnZone9IsVisibleEv+0x58>
  4c3508:	ea000010 	b	4c3550 <_ZNK9SpawnZone9IsVisibleEv+0x68>
  4c350c:	ea000013 	b	4c3560 <_ZNK9SpawnZone9IsVisibleEv+0x78>
  4c3510:	ea000016 	b	4c3570 <_ZNK9SpawnZone9IsVisibleEv+0x88>
  4c3514:	ea000005 	b	4c3530 <_ZNK9SpawnZone9IsVisibleEv+0x48>
  4c3518:	e59f3064 	ldr	r3, [pc, #100]	; 4c3584 <_ZNK9SpawnZone9IsVisibleEv+0x9c>
  4c351c:	e7923003 	ldr	r3, [r2, r3]
  4c3520:	e2802098 	add	r2, r0, #152	; 0x98
  4c3524:	e5931010 	ldr	r1, [r3, #16]
  4c3528:	e2830028 	add	r0, r3, #40	; 0x28
  4c352c:	eaffffc4 	b	4c3444 <_Z9IntersectRKN6glitch4core8vector3dIfEEfRKNS0_8aabbox3dIfEE>
  4c3530:	e59f304c 	ldr	r3, [pc, #76]	; 4c3584 <_ZNK9SpawnZone9IsVisibleEv+0x9c>
  4c3534:	e7923003 	ldr	r3, [r2, r3]
  4c3538:	e2833f41 	add	r3, r3, #260	; 0x104
  4c353c:	eafffff7 	b	4c3520 <_ZNK9SpawnZone9IsVisibleEv+0x38>
  4c3540:	e59f303c 	ldr	r3, [pc, #60]	; 4c3584 <_ZNK9SpawnZone9IsVisibleEv+0x9c>
  4c3544:	e7923003 	ldr	r3, [r2, r3]
  4c3548:	e2833034 	add	r3, r3, #52	; 0x34
  4c354c:	eafffff3 	b	4c3520 <_ZNK9SpawnZone9IsVisibleEv+0x38>
  4c3550:	e59f302c 	ldr	r3, [pc, #44]	; 4c3584 <_ZNK9SpawnZone9IsVisibleEv+0x9c>
  4c3554:	e7923003 	ldr	r3, [r2, r3]
  4c3558:	e2833068 	add	r3, r3, #104	; 0x68
  4c355c:	eaffffef 	b	4c3520 <_ZNK9SpawnZone9IsVisibleEv+0x38>
  4c3560:	e59f301c 	ldr	r3, [pc, #28]	; 4c3584 <_ZNK9SpawnZone9IsVisibleEv+0x9c>
  4c3564:	e7923003 	ldr	r3, [r2, r3]
  4c3568:	e283309c 	add	r3, r3, #156	; 0x9c
  4c356c:	eaffffeb 	b	4c3520 <_ZNK9SpawnZone9IsVisibleEv+0x38>
  4c3570:	e59f300c 	ldr	r3, [pc, #12]	; 4c3584 <_ZNK9SpawnZone9IsVisibleEv+0x9c>
  4c3574:	e7923003 	ldr	r3, [r2, r3]
  4c3578:	e28330d0 	add	r3, r3, #208	; 0xd0
  4c357c:	eaffffe7 	b	4c3520 <_ZNK9SpawnZone9IsVisibleEv+0x38>
  4c3580:	009c1fb0 	.word	0x009c1fb0
  4c3584:	000049e8 	.word	0x000049e8
