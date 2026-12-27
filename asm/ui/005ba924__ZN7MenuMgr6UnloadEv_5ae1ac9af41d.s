/* _ZN7MenuMgr6UnloadEv
 * MenuMgr::Unload()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27938
 * Address: 0x005ba924  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27938
 * Status: analysis listing
 */

005ba924 <_ZN7MenuMgr6UnloadEv>:
  5ba924:	e92d4010 	push	{r4, lr}
  5ba928:	e59030a8 	ldr	r3, [r0, #168]
  5ba92c:	e59010a4 	ldr	r1, [r0, #164]
  5ba930:	e1a04000 	mov	r4, r0
  5ba934:	e1510003 	cmp	r1, r3
  5ba938:	0a00000b 	beq	5ba96c <_ZN7MenuMgr6UnloadEv+0x48>
  5ba93c:	e5332004 	ldr	r2, [r3, #-4]!
  5ba940:	e2520000 	subs	r0, r2, #0	; 0x0
  5ba944:	0a000005 	beq	5ba960 <_ZN7MenuMgr6UnloadEv+0x3c>
  5ba948:	e5923000 	ldr	r3, [r2]
  5ba94c:	e1a0e00f 	mov	lr, pc
  5ba950:	e593f004 	ldr	pc, [r3, #4]
  5ba954:	e59430a8 	ldr	r3, [r4, #168]
  5ba958:	e59410a4 	ldr	r1, [r4, #164]
  5ba95c:	e2433004 	sub	r3, r3, #4	; 0x4
  5ba960:	e1510003 	cmp	r1, r3
  5ba964:	e58430a8 	str	r3, [r4, #168]
  5ba968:	1afffff3 	bne	5ba93c <_ZN7MenuMgr6UnloadEv+0x18>
  5ba96c:	e8bd8010 	pop	{r4, pc}
