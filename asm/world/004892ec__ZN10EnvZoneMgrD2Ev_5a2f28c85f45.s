/* _ZN10EnvZoneMgrD2Ev
 * EnvZoneMgr::~EnvZoneMgr()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18194
 * Address: 0x004892ec  Size: 0x8c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:EnvZoneMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18194
 * Status: analysis listing
 */

004892ec <_ZN10EnvZoneMgrD2Ev>:
  4892ec:	e92d4070 	push	{r4, r5, r6, lr}
  4892f0:	e59f5074 	ldr	r5, [pc, #116]	; 48936c <_ZN10EnvZoneMgrD2Ev+0x80>
  4892f4:	e59f6074 	ldr	r6, [pc, #116]	; 489370 <_ZN10EnvZoneMgrD2Ev+0x84>
  4892f8:	e1a04000 	mov	r4, r0
  4892fc:	e08f5005 	add	r5, pc, r5
  489300:	e7953006 	ldr	r3, [r5, r6]
  489304:	e5933000 	ldr	r3, [r3]
  489308:	e3530000 	cmp	r3, #0	; 0x0
  48930c:	0a000003 	beq	489320 <_ZN10EnvZoneMgrD2Ev+0x34>
  489310:	e1a00003 	mov	r0, r3
  489314:	e5933000 	ldr	r3, [r3]
  489318:	e1a0e00f 	mov	lr, pc
  48931c:	e593f004 	ldr	pc, [r3, #4]
  489320:	e59f304c 	ldr	r3, [pc, #76]	; 489374 <_ZN10EnvZoneMgrD2Ev+0x88>
  489324:	e3a01000 	mov	r1, #0	; 0x0
  489328:	e7952006 	ldr	r2, [r5, r6]
  48932c:	e7953003 	ldr	r3, [r5, r3]
  489330:	e5821000 	str	r1, [r2]
  489334:	e5831000 	str	r1, [r3]
  489338:	e5940020 	ldr	r0, [r4, #32]
  48933c:	e1500001 	cmp	r0, r1
  489340:	0a000000 	beq	489348 <_ZN10EnvZoneMgrD2Ev+0x5c>
  489344:	ebfc0c0d 	bl	38c380 <_Z10CustomFreePvi>
  489348:	e594301c 	ldr	r3, [r4, #28]
  48934c:	e3530000 	cmp	r3, #0	; 0x0
  489350:	0a000003 	beq	489364 <_ZN10EnvZoneMgrD2Ev+0x78>
  489354:	e5932000 	ldr	r2, [r3]
  489358:	e512000c 	ldr	r0, [r2, #-12]
  48935c:	e0830000 	add	r0, r3, r0
  489360:	ebfc009d 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  489364:	e1a00004 	mov	r0, r4
  489368:	e8bd8070 	pop	{r4, r5, r6, pc}
  48936c:	009fc1a8 	.word	0x009fc1a8
  489370:	000021f8 	.word	0x000021f8
  489374:	00001784 	.word	0x00001784
