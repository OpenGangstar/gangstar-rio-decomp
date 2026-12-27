/* _ZN12ExplosiveCarD1Ev
 * ExplosiveCar::~ExplosiveCar()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9509
 * Address: 0x0051aa00  Size: 0xec
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:ExplosiveCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9509
 * Status: analysis listing
 */

0051aa00 <_ZN12ExplosiveCarD1Ev>:
  51aa00:	e92d4070 	push	{r4, r5, r6, lr}
  51aa04:	e59f50d4 	ldr	r5, [pc, #212]	; 51aae0 <_ZN12ExplosiveCarD1Ev+0xe0>
  51aa08:	e59f30d4 	ldr	r3, [pc, #212]	; 51aae4 <_ZN12ExplosiveCarD1Ev+0xe4>
  51aa0c:	e1a04000 	mov	r4, r0
  51aa10:	e08f5005 	add	r5, pc, r5
  51aa14:	e59001c0 	ldr	r0, [r0, #448]
  51aa18:	e7953003 	ldr	r3, [r5, r3]
  51aa1c:	e3500000 	cmp	r0, #0	; 0x0
  51aa20:	e2832e17 	add	r2, r3, #368	; 0x170
  51aa24:	e2833008 	add	r3, r3, #8	; 0x8
  51aa28:	e5842004 	str	r2, [r4, #4]
  51aa2c:	e5843000 	str	r3, [r4]
  51aa30:	0a000001 	beq	51aa3c <_ZN12ExplosiveCarD1Ev+0x3c>
  51aa34:	e3a01000 	mov	r1, #0	; 0x0
  51aa38:	ebf9c650 	bl	38c380 <_Z10CustomFreePvi>
  51aa3c:	e59401b4 	ldr	r0, [r4, #436]
  51aa40:	e3500000 	cmp	r0, #0	; 0x0
  51aa44:	0a000001 	beq	51aa50 <_ZN12ExplosiveCarD1Ev+0x50>
  51aa48:	e3a01000 	mov	r1, #0	; 0x0
  51aa4c:	ebf9c64b 	bl	38c380 <_Z10CustomFreePvi>
  51aa50:	e59401a8 	ldr	r0, [r4, #424]
  51aa54:	e3500000 	cmp	r0, #0	; 0x0
  51aa58:	0a000001 	beq	51aa64 <_ZN12ExplosiveCarD1Ev+0x64>
  51aa5c:	e3a01000 	mov	r1, #0	; 0x0
  51aa60:	ebf9c646 	bl	38c380 <_Z10CustomFreePvi>
  51aa64:	e594019c 	ldr	r0, [r4, #412]
  51aa68:	e3500000 	cmp	r0, #0	; 0x0
  51aa6c:	0a000001 	beq	51aa78 <_ZN12ExplosiveCarD1Ev+0x78>
  51aa70:	e3a01000 	mov	r1, #0	; 0x0
  51aa74:	ebf9c641 	bl	38c380 <_Z10CustomFreePvi>
  51aa78:	e5940190 	ldr	r0, [r4, #400]
  51aa7c:	e3500000 	cmp	r0, #0	; 0x0
  51aa80:	0a000001 	beq	51aa8c <_ZN12ExplosiveCarD1Ev+0x8c>
  51aa84:	e3a01000 	mov	r1, #0	; 0x0
  51aa88:	ebf9c63c 	bl	38c380 <_Z10CustomFreePvi>
  51aa8c:	e2840e16 	add	r0, r4, #352	; 0x160
  51aa90:	eb0ff758 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  51aa94:	e5943158 	ldr	r3, [r4, #344]
  51aa98:	e3530000 	cmp	r3, #0	; 0x0
  51aa9c:	0a000003 	beq	51aab0 <_ZN12ExplosiveCarD1Ev+0xb0>
  51aaa0:	e5932000 	ldr	r2, [r3]
  51aaa4:	e512000c 	ldr	r0, [r2, #-12]
  51aaa8:	e0830000 	add	r0, r3, r0
  51aaac:	ebf9baca 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  51aab0:	e59f3030 	ldr	r3, [pc, #48]	; 51aae8 <_ZN12ExplosiveCarD1Ev+0xe8>
  51aab4:	e2840074 	add	r0, r4, #116	; 0x74
  51aab8:	e7953003 	ldr	r3, [r5, r3]
  51aabc:	e2832e16 	add	r2, r3, #352	; 0x160
  51aac0:	e2833008 	add	r3, r3, #8	; 0x8
  51aac4:	e5842004 	str	r2, [r4, #4]
  51aac8:	e5843000 	str	r3, [r4]
  51aacc:	ebfb22d1 	bl	3e3618 <_ZN13CollisionMeshD1Ev>
  51aad0:	e1a00004 	mov	r0, r4
  51aad4:	ebfabfa2 	bl	3ca964 <_ZN11LevelObjectD2Ev>
  51aad8:	e1a00004 	mov	r0, r4
  51aadc:	e8bd8070 	pop	{r4, r5, r6, pc}
  51aae0:	0096aa94 	.word	0x0096aa94
  51aae4:	00002ae0 	.word	0x00002ae0
  51aae8:	00002d7c 	.word	0x00002d7c
