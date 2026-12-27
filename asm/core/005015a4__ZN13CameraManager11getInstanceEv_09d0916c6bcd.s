/* _ZN13CameraManager11getInstanceEv
 * CameraManager::getInstance()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7138
 * Address: 0x005015a4  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CameraManager; source candidate from embedded path
 * Source file candidate: CameraManager.cpp
 * Section: .text
 * Alias symbol indices: 7138
 * Status: analysis listing
 */

005015a4 <_ZN13CameraManager11getInstanceEv>:
  5015a4:	e59f3068 	ldr	r3, [pc, #104]	; 501614 <_ZN13CameraManager11getInstanceEv+0x70>
  5015a8:	e92d4030 	push	{r4, r5, lr}
  5015ac:	e79f5003 	ldr	r5, [pc, r3]
  5015b0:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5015b4:	e5954000 	ldr	r4, [r5]
  5015b8:	e3540000 	cmp	r4, #0	; 0x0
  5015bc:	0a000002 	beq	5015cc <_ZN13CameraManager11getInstanceEv+0x28>
  5015c0:	e1a00004 	mov	r0, r4
  5015c4:	e28dd00c 	add	sp, sp, #12	; 0xc
  5015c8:	e8bd8030 	pop	{r4, r5, pc}
  5015cc:	e59f1044 	ldr	r1, [pc, #68]	; 501618 <_ZN13CameraManager11getInstanceEv+0x74>
  5015d0:	e3a0202e 	mov	r2, #46	; 0x2e
  5015d4:	e3a03001 	mov	r3, #1	; 0x1
  5015d8:	e3a000ac 	mov	r0, #172	; 0xac
  5015dc:	e08f1001 	add	r1, pc, r1
  5015e0:	ebfa2b31 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5015e4:	e3001000 	movw	r1, #0	; 0x0
  5015e8:	e3002000 	movw	r2, #0	; 0x0
  5015ec:	e30636f3 	movw	r3, #26355	; 0x66f3
  5015f0:	e3441220 	movt	r1, #16928	; 0x4220
  5015f4:	e34425fa 	movt	r2, #17914	; 0x45fa
  5015f8:	e3433f5f 	movt	r3, #16223	; 0x3f5f
  5015fc:	e3a0c000 	mov	ip, #0	; 0x0
  501600:	e58dc000 	str	ip, [sp]
  501604:	e1a04000 	mov	r4, r0
  501608:	eb000106 	bl	501a28 <_ZN13CameraManagerC1EfffP11LevelObject>
  50160c:	e5854000 	str	r4, [r5]
  501610:	eaffffea 	b	5015c0 <_ZN13CameraManager11getInstanceEv+0x1c>
  501614:	009845c0 	.word	0x009845c0
  501618:	00842950 	.word	0x00842950
