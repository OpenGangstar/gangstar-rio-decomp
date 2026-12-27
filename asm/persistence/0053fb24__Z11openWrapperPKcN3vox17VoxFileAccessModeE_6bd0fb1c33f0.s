/* _Z11openWrapperPKcN3vox17VoxFileAccessModeE
 * openWrapper(char const*, vox::VoxFileAccessMode)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18803
 * Address: 0x0053fb24  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:openWrapper
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18803
 * Status: analysis listing
 */

0053fb24 <_Z11openWrapperPKcN3vox17VoxFileAccessModeE>:
  53fb24:	e59f106c 	ldr	r1, [pc, #108]	; 53fb98 <_Z11openWrapperPKcN3vox17VoxFileAccessModeE+0x74>
  53fb28:	e3073abc 	movw	r3, #31420	; 0x7abc
  53fb2c:	e92d4010 	push	{r4, lr}
  53fb30:	e79f1001 	ldr	r1, [pc, r1]
  53fb34:	e3403001 	movt	r3, #1	; 0x1
  53fb38:	e24dd008 	sub	sp, sp, #8	; 0x8
  53fb3c:	e5911000 	ldr	r1, [r1]
  53fb40:	e1a02000 	mov	r2, r0
  53fb44:	e28d0004 	add	r0, sp, #4	; 0x4
  53fb48:	e7913003 	ldr	r3, [r1, r3]
  53fb4c:	e593302c 	ldr	r3, [r3, #44]
  53fb50:	e1a01003 	mov	r1, r3
  53fb54:	e5933000 	ldr	r3, [r3]
  53fb58:	e1a0e00f 	mov	lr, pc
  53fb5c:	e593f00c 	ldr	pc, [r3, #12]
  53fb60:	e59d4004 	ldr	r4, [sp, #4]
  53fb64:	e3540000 	cmp	r4, #0	; 0x0
  53fb68:	0a000007 	beq	53fb8c <_Z11openWrapperPKcN3vox17VoxFileAccessModeE+0x68>
  53fb6c:	e2840004 	add	r0, r4, #4	; 0x4
  53fb70:	e3a01001 	mov	r1, #1	; 0x1
  53fb74:	ebf91c31 	bl	386c40 <__aeabi_uwrite8+0x610>
  53fb78:	e59d4004 	ldr	r4, [sp, #4]
  53fb7c:	e3540000 	cmp	r4, #0	; 0x0
  53fb80:	0a000001 	beq	53fb8c <_Z11openWrapperPKcN3vox17VoxFileAccessModeE+0x68>
  53fb84:	e1a00004 	mov	r0, r4
  53fb88:	ebf92693 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  53fb8c:	e1a00004 	mov	r0, r4
  53fb90:	e28dd008 	add	sp, sp, #8	; 0x8
  53fb94:	e8bd8010 	pop	{r4, pc}
  53fb98:	0094a154 	.word	0x0094a154
