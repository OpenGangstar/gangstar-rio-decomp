/* _ZN16JumpParentMarkerD1Ev
 * JumpParentMarker::~JumpParentMarker()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14668
 * Address: 0x004abd38  Size: 0xc8
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:JumpParentMarker
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14668
 * Status: analysis listing
 */

004abd38 <_ZN16JumpParentMarkerD1Ev>:
  4abd38:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4abd3c:	e59fa0ac 	ldr	sl, [pc, #172]	; 4abdf0 <_ZN16JumpParentMarkerD1Ev+0xb8>
  4abd40:	e59f30ac 	ldr	r3, [pc, #172]	; 4abdf4 <_ZN16JumpParentMarkerD1Ev+0xbc>
  4abd44:	e1a08000 	mov	r8, r0
  4abd48:	e08fa00a 	add	sl, pc, sl
  4abd4c:	e5904088 	ldr	r4, [r0, #136]
  4abd50:	e590608c 	ldr	r6, [r0, #140]
  4abd54:	e79a3003 	ldr	r3, [sl, r3]
  4abd58:	e1540006 	cmp	r4, r6
  4abd5c:	e2832f46 	add	r2, r3, #280	; 0x118
  4abd60:	e2833008 	add	r3, r3, #8	; 0x8
  4abd64:	e5802004 	str	r2, [r0, #4]
  4abd68:	e5803000 	str	r3, [r0]
  4abd6c:	0a000007 	beq	4abd90 <_ZN16JumpParentMarkerD1Ev+0x58>
  4abd70:	e59f3080 	ldr	r3, [pc, #128]	; 4abdf8 <_ZN16JumpParentMarkerD1Ev+0xc0>
  4abd74:	e79a7003 	ldr	r7, [sl, r3]
  4abd78:	e4945004 	ldr	r5, [r4], #4
  4abd7c:	e245500c 	sub	r5, r5, #12	; 0xc
  4abd80:	e1550007 	cmp	r5, r7
  4abd84:	1a000010 	bne	4abdcc <_ZN16JumpParentMarkerD1Ev+0x94>
  4abd88:	e1560004 	cmp	r6, r4
  4abd8c:	1afffff9 	bne	4abd78 <_ZN16JumpParentMarkerD1Ev+0x40>
  4abd90:	e5980088 	ldr	r0, [r8, #136]
  4abd94:	e3500000 	cmp	r0, #0	; 0x0
  4abd98:	0a000001 	beq	4abda4 <_ZN16JumpParentMarkerD1Ev+0x6c>
  4abd9c:	e3a01000 	mov	r1, #0	; 0x0
  4abda0:	ebfb8176 	bl	38c380 <_Z10CustomFreePvi>
  4abda4:	e59f3050 	ldr	r3, [pc, #80]	; 4abdfc <_ZN16JumpParentMarkerD1Ev+0xc4>
  4abda8:	e1a00008 	mov	r0, r8
  4abdac:	e79a3003 	ldr	r3, [sl, r3]
  4abdb0:	e2832f45 	add	r2, r3, #276	; 0x114
  4abdb4:	e2833008 	add	r3, r3, #8	; 0x8
  4abdb8:	e5882004 	str	r2, [r8, #4]
  4abdbc:	e5883000 	str	r3, [r8]
  4abdc0:	ebfc7ae7 	bl	3ca964 <_ZN11LevelObjectD2Ev>
  4abdc4:	e1a00008 	mov	r0, r8
  4abdc8:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  4abdcc:	e3e01000 	mvn	r1, #0	; 0x0
  4abdd0:	e2850008 	add	r0, r5, #8	; 0x8
  4abdd4:	eb1f6041 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4abdd8:	e3500000 	cmp	r0, #0	; 0x0
  4abddc:	caffffe9 	bgt	4abd88 <_ZN16JumpParentMarkerD1Ev+0x50>
  4abde0:	e1a00005 	mov	r0, r5
  4abde4:	e3a01000 	mov	r1, #0	; 0x0
  4abde8:	ebfb8164 	bl	38c380 <_Z10CustomFreePvi>
  4abdec:	eaffffe5 	b	4abd88 <_ZN16JumpParentMarkerD1Ev+0x50>
  4abdf0:	009d975c 	.word	0x009d975c
  4abdf4:	00001df4 	.word	0x00001df4
  4abdf8:	000041b8 	.word	0x000041b8
  4abdfc:	00000824 	.word	0x00000824
