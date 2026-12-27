/* _ZN6Weapon7ReleaseEv
 * Weapon::Release()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1039
 * Address: 0x00445658  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1039
 * Status: analysis listing
 */

00445658 <_ZN6Weapon7ReleaseEv>:
  445658:	e92d4010 	push	{r4, lr}
  44565c:	e5903160 	ldr	r3, [r0, #352]
  445660:	e1a04000 	mov	r4, r0
  445664:	e3530000 	cmp	r3, #0	; 0x0
  445668:	0a000005 	beq	445684 <_ZN6Weapon7ReleaseEv+0x2c>
  44566c:	e1a00003 	mov	r0, r3
  445670:	e5933000 	ldr	r3, [r3]
  445674:	e1a0e00f 	mov	lr, pc
  445678:	e593f07c 	ldr	pc, [r3, #124]
  44567c:	e2840e16 	add	r0, r4, #352	; 0x160
  445680:	eb04776f 	bl	563444 <_Z12dropAllInOneRKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEE>
  445684:	e5943100 	ldr	r3, [r4, #256]
  445688:	e3530000 	cmp	r3, #0	; 0x0
  44568c:	0a000005 	beq	4456a8 <_ZN6Weapon7ReleaseEv+0x50>
  445690:	e1a00003 	mov	r0, r3
  445694:	e5933000 	ldr	r3, [r3]
  445698:	e1a0e00f 	mov	lr, pc
  44569c:	e593f020 	ldr	pc, [r3, #32]
  4456a0:	e3a03000 	mov	r3, #0	; 0x0
  4456a4:	e5843100 	str	r3, [r4, #256]
  4456a8:	e1a00004 	mov	r0, r4
  4456ac:	e8bd4010 	pop	{r4, lr}
  4456b0:	eafe1514 	b	3cab08 <_ZN11LevelObject7ReleaseEv>
