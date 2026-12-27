/* _ZN11FileManager7DestroyEv
 * FileManager::Destroy()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28438
 * Address: 0x0038f948  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileManager; source candidate from embedded path
 * Source file candidate: FileManager.cpp
 * Section: .text
 * Alias symbol indices: 28438
 * Status: analysis listing
 */

0038f948 <_ZN11FileManager7DestroyEv>:
  38f948:	e92d4070 	push	{r4, r5, r6, lr}
  38f94c:	e59f4034 	ldr	r4, [pc, #52]	; 38f988 <_ZN11FileManager7DestroyEv+0x40>
  38f950:	e59f6034 	ldr	r6, [pc, #52]	; 38f98c <_ZN11FileManager7DestroyEv+0x44>
  38f954:	e08f4004 	add	r4, pc, r4
  38f958:	e7943006 	ldr	r3, [r4, r6]
  38f95c:	e5935000 	ldr	r5, [r3]
  38f960:	e3550000 	cmp	r5, #0	; 0x0
  38f964:	0a000004 	beq	38f97c <_ZN11FileManager7DestroyEv+0x34>
  38f968:	e1a00005 	mov	r0, r5
  38f96c:	eb00012a 	bl	38fe1c <_ZN11FileManagerD1Ev>
  38f970:	e1a00005 	mov	r0, r5
  38f974:	ebfff33a 	bl	38c664 <_ZdlPv>
  38f978:	e7943006 	ldr	r3, [r4, r6]
  38f97c:	e3a02000 	mov	r2, #0	; 0x0
  38f980:	e5832000 	str	r2, [r3]
  38f984:	e8bd8070 	pop	{r4, r5, r6, pc}
  38f988:	00af5b50 	.word	0x00af5b50
  38f98c:	00003850 	.word	0x00003850
