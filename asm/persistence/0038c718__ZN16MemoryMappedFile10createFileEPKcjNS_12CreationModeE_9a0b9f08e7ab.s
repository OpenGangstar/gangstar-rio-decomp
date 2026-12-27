/* _ZN16MemoryMappedFile10createFileEPKcjNS_12CreationModeE
 * MemoryMappedFile::createFile(char const*, unsigned int, MemoryMappedFile::CreationMode)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5233
 * Address: 0x0038c718  Size: 0x8c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:MemoryMappedFile
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5233
 * Status: analysis listing
 */

0038c718 <_ZN16MemoryMappedFile10createFileEPKcjNS_12CreationModeE>:
  38c718:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  38c71c:	e59f4078 	ldr	r4, [pc, #120]	; 38c79c <_ZN16MemoryMappedFile10createFileEPKcjNS_12CreationModeE+0x84>
  38c720:	e59f5078 	ldr	r5, [pc, #120]	; 38c7a0 <_ZN16MemoryMappedFile10createFileEPKcjNS_12CreationModeE+0x88>
  38c724:	e1a08003 	mov	r8, r3
  38c728:	e08f4004 	add	r4, pc, r4
  38c72c:	e24dde41 	sub	sp, sp, #1040	; 0x410
  38c730:	e1a07001 	mov	r7, r1
  38c734:	e28d6010 	add	r6, sp, #16	; 0x10
  38c738:	e7943005 	ldr	r3, [r4, r5]
  38c73c:	e2466004 	sub	r6, r6, #4	; 0x4
  38c740:	e5933000 	ldr	r3, [r3]
  38c744:	e58d340c 	str	r3, [sp, #1036]
  38c748:	eb15ffec 	bl	90c700 <_ZN3glf2fs10GetHomeDirEv>
  38c74c:	e3a01b01 	mov	r1, #1024	; 0x400
  38c750:	e3a02002 	mov	r2, #2	; 0x2
  38c754:	e58d7000 	str	r7, [sp]
  38c758:	e1a03000 	mov	r3, r0
  38c75c:	e1a00006 	mov	r0, r6
  38c760:	eb15fdd4 	bl	90beb8 <_ZN3glf9VJoinPathEPcjjz>
  38c764:	e3580001 	cmp	r8, #1	; 0x1
  38c768:	0a000007 	beq	38c78c <_ZN16MemoryMappedFile10createFileEPKcjNS_12CreationModeE+0x74>
  38c76c:	e7943005 	ldr	r3, [r4, r5]
  38c770:	e3a00000 	mov	r0, #0	; 0x0
  38c774:	e59d240c 	ldr	r2, [sp, #1036]
  38c778:	e5933000 	ldr	r3, [r3]
  38c77c:	e1520003 	cmp	r2, r3
  38c780:	1a000004 	bne	38c798 <_ZN16MemoryMappedFile10createFileEPKcjNS_12CreationModeE+0x80>
  38c784:	e28dde41 	add	sp, sp, #1040	; 0x410
  38c788:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  38c78c:	e1a00006 	mov	r0, r6
  38c790:	eb160021 	bl	90c81c <_ZN3glf2fs13DoesFileExistEPKc>
  38c794:	eafffff4 	b	38c76c <_ZN16MemoryMappedFile10createFileEPKcjNS_12CreationModeE+0x54>
  38c798:	ebff90a3 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  38c79c:	00af8d7c 	.word	0x00af8d7c
  38c7a0:	00004038 	.word	0x00004038
