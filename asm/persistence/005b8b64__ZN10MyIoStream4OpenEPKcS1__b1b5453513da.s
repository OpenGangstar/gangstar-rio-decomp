/* _ZN10MyIoStream4OpenEPKcS1_
 * MyIoStream::Open(char const*, char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14127
 * Address: 0x005b8b64  Size: 0x9c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:MyIoStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14127
 * Status: analysis listing
 */

005b8b64 <_ZN10MyIoStream4OpenEPKcS1_>:
  5b8b64:	e1a02001 	mov	r2, r1
  5b8b68:	e59f108c 	ldr	r1, [pc, #140]	; 5b8bfc <_ZN10MyIoStream4OpenEPKcS1_+0x98>
  5b8b6c:	e92d4030 	push	{r4, r5, lr}
  5b8b70:	e79f1001 	ldr	r1, [pc, r1]
  5b8b74:	e3073abc 	movw	r3, #31420	; 0x7abc
  5b8b78:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5b8b7c:	e5911000 	ldr	r1, [r1]
  5b8b80:	e3403001 	movt	r3, #1	; 0x1
  5b8b84:	e1a04000 	mov	r4, r0
  5b8b88:	e28d0004 	add	r0, sp, #4	; 0x4
  5b8b8c:	e7913003 	ldr	r3, [r1, r3]
  5b8b90:	e593302c 	ldr	r3, [r3, #44]
  5b8b94:	e1a01003 	mov	r1, r3
  5b8b98:	e5933000 	ldr	r3, [r3]
  5b8b9c:	e1a0e00f 	mov	lr, pc
  5b8ba0:	e593f00c 	ldr	pc, [r3, #12]
  5b8ba4:	e59d5004 	ldr	r5, [sp, #4]
  5b8ba8:	e3550000 	cmp	r5, #0	; 0x0
  5b8bac:	0a000002 	beq	5b8bbc <_ZN10MyIoStream4OpenEPKcS1_+0x58>
  5b8bb0:	e2850004 	add	r0, r5, #4	; 0x4
  5b8bb4:	e3a01001 	mov	r1, #1	; 0x1
  5b8bb8:	ebf73820 	bl	386c40 <__aeabi_uwrite8+0x610>
  5b8bbc:	e5940020 	ldr	r0, [r4, #32]
  5b8bc0:	e5845020 	str	r5, [r4, #32]
  5b8bc4:	e3500000 	cmp	r0, #0	; 0x0
  5b8bc8:	0a000000 	beq	5b8bd0 <_ZN10MyIoStream4OpenEPKcS1_+0x6c>
  5b8bcc:	ebf74282 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  5b8bd0:	e59d0004 	ldr	r0, [sp, #4]
  5b8bd4:	e3500000 	cmp	r0, #0	; 0x0
  5b8bd8:	0a000000 	beq	5b8be0 <_ZN10MyIoStream4OpenEPKcS1_+0x7c>
  5b8bdc:	ebf7427e 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  5b8be0:	e5943020 	ldr	r3, [r4, #32]
  5b8be4:	e3a00001 	mov	r0, #1	; 0x1
  5b8be8:	e2533000 	subs	r3, r3, #0	; 0x0
  5b8bec:	13a03001 	movne	r3, #1	; 0x1
  5b8bf0:	e5c43008 	strb	r3, [r4, #8]
  5b8bf4:	e28dd00c 	add	sp, sp, #12	; 0xc
  5b8bf8:	e8bd8030 	pop	{r4, r5, pc}
  5b8bfc:	008d1114 	.word	0x008d1114
