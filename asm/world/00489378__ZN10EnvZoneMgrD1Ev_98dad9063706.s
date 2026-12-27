/* _ZN10EnvZoneMgrD1Ev
 * EnvZoneMgr::~EnvZoneMgr()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7480
 * Address: 0x00489378  Size: 0x8c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:EnvZoneMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7480
 * Status: analysis listing
 */

00489378 <_ZN10EnvZoneMgrD1Ev>:
  489378:	e92d4070 	push	{r4, r5, r6, lr}
  48937c:	e59f5074 	ldr	r5, [pc, #116]	; 4893f8 <_ZN10EnvZoneMgrD1Ev+0x80>
  489380:	e59f6074 	ldr	r6, [pc, #116]	; 4893fc <_ZN10EnvZoneMgrD1Ev+0x84>
  489384:	e1a04000 	mov	r4, r0
  489388:	e08f5005 	add	r5, pc, r5
  48938c:	e7953006 	ldr	r3, [r5, r6]
  489390:	e5933000 	ldr	r3, [r3]
  489394:	e3530000 	cmp	r3, #0	; 0x0
  489398:	0a000003 	beq	4893ac <_ZN10EnvZoneMgrD1Ev+0x34>
  48939c:	e1a00003 	mov	r0, r3
  4893a0:	e5933000 	ldr	r3, [r3]
  4893a4:	e1a0e00f 	mov	lr, pc
  4893a8:	e593f004 	ldr	pc, [r3, #4]
  4893ac:	e59f304c 	ldr	r3, [pc, #76]	; 489400 <_ZN10EnvZoneMgrD1Ev+0x88>
  4893b0:	e3a01000 	mov	r1, #0	; 0x0
  4893b4:	e7952006 	ldr	r2, [r5, r6]
  4893b8:	e7953003 	ldr	r3, [r5, r3]
  4893bc:	e5821000 	str	r1, [r2]
  4893c0:	e5831000 	str	r1, [r3]
  4893c4:	e5940020 	ldr	r0, [r4, #32]
  4893c8:	e1500001 	cmp	r0, r1
  4893cc:	0a000000 	beq	4893d4 <_ZN10EnvZoneMgrD1Ev+0x5c>
  4893d0:	ebfc0bea 	bl	38c380 <_Z10CustomFreePvi>
  4893d4:	e594301c 	ldr	r3, [r4, #28]
  4893d8:	e3530000 	cmp	r3, #0	; 0x0
  4893dc:	0a000003 	beq	4893f0 <_ZN10EnvZoneMgrD1Ev+0x78>
  4893e0:	e5932000 	ldr	r2, [r3]
  4893e4:	e512000c 	ldr	r0, [r2, #-12]
  4893e8:	e0830000 	add	r0, r3, r0
  4893ec:	ebfc007a 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4893f0:	e1a00004 	mov	r0, r4
  4893f4:	e8bd8070 	pop	{r4, r5, r6, pc}
  4893f8:	009fc11c 	.word	0x009fc11c
  4893fc:	000021f8 	.word	0x000021f8
  489400:	00001784 	.word	0x00001784
