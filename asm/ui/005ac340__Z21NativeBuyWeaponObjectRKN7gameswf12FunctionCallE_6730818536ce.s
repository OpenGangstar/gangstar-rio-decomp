/* _Z21NativeBuyWeaponObjectRKN7gameswf12FunctionCallE
 * NativeBuyWeaponObject(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8907
 * Address: 0x005ac340  Size: 0x98
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8907
 * Status: analysis listing
 */

005ac340 <_Z21NativeBuyWeaponObjectRKN7gameswf12FunctionCallE>:
  5ac340:	e92d4070 	push	{r4, r5, r6, lr}
  5ac344:	e5903014 	ldr	r3, [r0, #20]
  5ac348:	e590200c 	ldr	r2, [r0, #12]
  5ac34c:	e0833083 	add	r3, r3, r3, lsl #1
  5ac350:	e5922000 	ldr	r2, [r2]
  5ac354:	e0820103 	add	r0, r2, r3, lsl #2
  5ac358:	eb11afd6 	bl	a182b8 <_ZNK7gameswf7ASValue8toNumberEv>
  5ac35c:	e59f206c 	ldr	r2, [pc, #108]	; 5ac3d0 <_Z21NativeBuyWeaponObjectRKN7gameswf12FunctionCallE+0x90>
  5ac360:	e3073af0 	movw	r3, #31472	; 0x7af0
  5ac364:	e59fc068 	ldr	ip, [pc, #104]	; 5ac3d4 <_Z21NativeBuyWeaponObjectRKN7gameswf12FunctionCallE+0x94>
  5ac368:	e79f6002 	ldr	r6, [pc, r2]
  5ac36c:	e3403001 	movt	r3, #1	; 0x1
  5ac370:	e79fc00c 	ldr	ip, [pc, ip]
  5ac374:	e5962000 	ldr	r2, [r6]
  5ac378:	e59c4000 	ldr	r4, [ip]
  5ac37c:	e7923003 	ldr	r3, [r2, r3]
  5ac380:	e1a02004 	mov	r2, r4
  5ac384:	e593c010 	ldr	ip, [r3, #16]
  5ac388:	e59c3000 	ldr	r3, [ip]
  5ac38c:	ec410b17 	vmov	d7, r0, r1
  5ac390:	eefd7bc7 	ftosizd	s15, d7
  5ac394:	e1a0000c 	mov	r0, ip
  5ac398:	ee171a90 	fmrs	r1, s15
  5ac39c:	ee175a90 	fmrs	r5, s15
  5ac3a0:	e1a0e00f 	mov	lr, pc
  5ac3a4:	e593f008 	ldr	pc, [r3, #8]
  5ac3a8:	e3500000 	cmp	r0, #0	; 0x0
  5ac3ac:	08bd8070 	popeq	{r4, r5, r6, pc}
  5ac3b0:	e5960000 	ldr	r0, [r6]
  5ac3b4:	e3073aec 	movw	r3, #31468	; 0x7aec
  5ac3b8:	e3403001 	movt	r3, #1	; 0x1
  5ac3bc:	e1a01005 	mov	r1, r5
  5ac3c0:	e1a02004 	mov	r2, r4
  5ac3c4:	e7900003 	ldr	r0, [r0, r3]
  5ac3c8:	e8bd4070 	pop	{r4, r5, r6, lr}
  5ac3cc:	eaf8f218 	b	3e8c34 <_ZN15ShopItemManager5EquipEiP6Player>
  5ac3d0:	008dd91c 	.word	0x008dd91c
  5ac3d4:	008dc87c 	.word	0x008dc87c
