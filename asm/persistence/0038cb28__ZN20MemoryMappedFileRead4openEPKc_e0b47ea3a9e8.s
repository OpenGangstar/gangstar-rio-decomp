/* _ZN20MemoryMappedFileRead4openEPKc
 * MemoryMappedFileRead::open(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27917
 * Address: 0x0038cb28  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:MemoryMappedFileRead
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27917
 * Status: analysis listing
 */

0038cb28 <_ZN20MemoryMappedFileRead4openEPKc>:
  38cb28:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  38cb2c:	e59f7080 	ldr	r7, [pc, #128]	; 38cbb4 <_ZN20MemoryMappedFileRead4openEPKc+0x8c>
  38cb30:	e59f8080 	ldr	r8, [pc, #128]	; 38cbb8 <_ZN20MemoryMappedFileRead4openEPKc+0x90>
  38cb34:	e24dde41 	sub	sp, sp, #1040	; 0x410
  38cb38:	e08f7007 	add	r7, pc, r7
  38cb3c:	e28d5010 	add	r5, sp, #16	; 0x10
  38cb40:	e1a06001 	mov	r6, r1
  38cb44:	e3a04000 	mov	r4, #0	; 0x0
  38cb48:	e7973008 	ldr	r3, [r7, r8]
  38cb4c:	e2455004 	sub	r5, r5, #4	; 0x4
  38cb50:	e5933000 	ldr	r3, [r3]
  38cb54:	e58d340c 	str	r3, [sp, #1036]
  38cb58:	eb000017 	bl	38cbbc <_ZN20MemoryMappedFileRead5closeEv>
  38cb5c:	ea000008 	b	38cb84 <_ZN20MemoryMappedFileRead4openEPKc+0x5c>
  38cb60:	e1a00004 	mov	r0, r4
  38cb64:	e2844001 	add	r4, r4, #1	; 0x1
  38cb68:	eb15ff40 	bl	90c870 <_ZN3glf2fs19GetAlternateDataDirEj>
  38cb6c:	e3a01b01 	mov	r1, #1024	; 0x400
  38cb70:	e3a02002 	mov	r2, #2	; 0x2
  38cb74:	e58d6000 	str	r6, [sp]
  38cb78:	e1a03000 	mov	r3, r0
  38cb7c:	e1a00005 	mov	r0, r5
  38cb80:	eb15fccc 	bl	90beb8 <_ZN3glf9VJoinPathEPcjjz>
  38cb84:	eb15ff3e 	bl	90c884 <_ZN3glf2fs24GetAlternateDataDirCountEv>
  38cb88:	e1500004 	cmp	r0, r4
  38cb8c:	8afffff3 	bhi	38cb60 <_ZN20MemoryMappedFileRead4openEPKc+0x38>
  38cb90:	e7973008 	ldr	r3, [r7, r8]
  38cb94:	e3a00000 	mov	r0, #0	; 0x0
  38cb98:	e59d240c 	ldr	r2, [sp, #1036]
  38cb9c:	e5933000 	ldr	r3, [r3]
  38cba0:	e1520003 	cmp	r2, r3
  38cba4:	1a000001 	bne	38cbb0 <_ZN20MemoryMappedFileRead4openEPKc+0x88>
  38cba8:	e28dde41 	add	sp, sp, #1040	; 0x410
  38cbac:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  38cbb0:	ebff8f9d 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  38cbb4:	00af896c 	.word	0x00af896c
  38cbb8:	00004038 	.word	0x00004038
