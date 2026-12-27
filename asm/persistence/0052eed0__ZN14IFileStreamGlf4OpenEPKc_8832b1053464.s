/* _ZN14IFileStreamGlf4OpenEPKc
 * IFileStreamGlf::Open(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17693
 * Address: 0x0052eed0  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:IFileStreamGlf
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17693
 * Status: analysis listing
 */

0052eed0 <_ZN14IFileStreamGlf4OpenEPKc>:
  52eed0:	e1a02001 	mov	r2, r1
  52eed4:	e59f1084 	ldr	r1, [pc, #132]	; 52ef60 <_ZN14IFileStreamGlf4OpenEPKc+0x90>
  52eed8:	e92d4030 	push	{r4, r5, lr}
  52eedc:	e79f1001 	ldr	r1, [pc, r1]
  52eee0:	e3073abc 	movw	r3, #31420	; 0x7abc
  52eee4:	e24dd00c 	sub	sp, sp, #12	; 0xc
  52eee8:	e5911000 	ldr	r1, [r1]
  52eeec:	e3403001 	movt	r3, #1	; 0x1
  52eef0:	e1a04000 	mov	r4, r0
  52eef4:	e28d0004 	add	r0, sp, #4	; 0x4
  52eef8:	e7913003 	ldr	r3, [r1, r3]
  52eefc:	e593302c 	ldr	r3, [r3, #44]
  52ef00:	e1a01003 	mov	r1, r3
  52ef04:	e5933000 	ldr	r3, [r3]
  52ef08:	e1a0e00f 	mov	lr, pc
  52ef0c:	e593f00c 	ldr	pc, [r3, #12]
  52ef10:	e59d5004 	ldr	r5, [sp, #4]
  52ef14:	e3550000 	cmp	r5, #0	; 0x0
  52ef18:	0a000002 	beq	52ef28 <_ZN14IFileStreamGlf4OpenEPKc+0x58>
  52ef1c:	e2850004 	add	r0, r5, #4	; 0x4
  52ef20:	e3a01001 	mov	r1, #1	; 0x1
  52ef24:	ebf95f45 	bl	386c40 <__aeabi_uwrite8+0x610>
  52ef28:	e5940004 	ldr	r0, [r4, #4]
  52ef2c:	e5845004 	str	r5, [r4, #4]
  52ef30:	e3500000 	cmp	r0, #0	; 0x0
  52ef34:	0a000000 	beq	52ef3c <_ZN14IFileStreamGlf4OpenEPKc+0x6c>
  52ef38:	ebf969a7 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  52ef3c:	e59d0004 	ldr	r0, [sp, #4]
  52ef40:	e3500000 	cmp	r0, #0	; 0x0
  52ef44:	0a000000 	beq	52ef4c <_ZN14IFileStreamGlf4OpenEPKc+0x7c>
  52ef48:	ebf969a3 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  52ef4c:	e5940004 	ldr	r0, [r4, #4]
  52ef50:	e2500000 	subs	r0, r0, #0	; 0x0
  52ef54:	13a00001 	movne	r0, #1	; 0x1
  52ef58:	e28dd00c 	add	sp, sp, #12	; 0xc
  52ef5c:	e8bd8030 	pop	{r4, r5, pc}
  52ef60:	0095ada8 	.word	0x0095ada8
