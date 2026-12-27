/* _ZN7Vehicle13cleanupSoundsEv
 * Vehicle::cleanupSounds()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7567
 * Address: 0x0061ed5c  Size: 0xdc
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 7567
 * Status: analysis listing
 */

0061ed5c <_ZN7Vehicle13cleanupSoundsEv>:
  61ed5c:	e59f30d0 	ldr	r3, [pc, #208]	; 61ee34 <_ZN7Vehicle13cleanupSoundsEv+0xd8>
  61ed60:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  61ed64:	e79f5003 	ldr	r5, [pc, r3]
  61ed68:	e1a04000 	mov	r4, r0
  61ed6c:	e5953000 	ldr	r3, [r5]
  61ed70:	e1a00003 	mov	r0, r3
  61ed74:	e5933000 	ldr	r3, [r3]
  61ed78:	e1a0e00f 	mov	lr, pc
  61ed7c:	e593f140 	ldr	pc, [r3, #320]
  61ed80:	e1540000 	cmp	r4, r0
  61ed84:	0a000016 	beq	61ede4 <_ZN7Vehicle13cleanupSoundsEv+0x88>
  61ed88:	e594557c 	ldr	r5, [r4, #1404]
  61ed8c:	e3550000 	cmp	r5, #0	; 0x0
  61ed90:	0a000009 	beq	61edbc <_ZN7Vehicle13cleanupSoundsEv+0x60>
  61ed94:	e5942050 	ldr	r2, [r4, #80]
  61ed98:	e300311d 	movw	r3, #285	; 0x11d
  61ed9c:	e1520003 	cmp	r2, r3
  61eda0:	0a000003 	beq	61edb4 <_ZN7Vehicle13cleanupSoundsEv+0x58>
  61eda4:	e1a00005 	mov	r0, r5
  61eda8:	ebfc6395 	bl	537c04 <_ZN9CarSoundsD1Ev>
  61edac:	e1a00005 	mov	r0, r5
  61edb0:	ebf5b62b 	bl	38c664 <_ZdlPv>
  61edb4:	e3a03000 	mov	r3, #0	; 0x0
  61edb8:	e584357c 	str	r3, [r4, #1404]
  61edbc:	e5945580 	ldr	r5, [r4, #1408]
  61edc0:	e3550000 	cmp	r5, #0	; 0x0
  61edc4:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  61edc8:	e1a00005 	mov	r0, r5
  61edcc:	ebfc5de9 	bl	536578 <_ZN18CSUpdateParametersD1Ev>
  61edd0:	e1a00005 	mov	r0, r5
  61edd4:	ebf5b622 	bl	38c664 <_ZdlPv>
  61edd8:	e3a03000 	mov	r3, #0	; 0x0
  61eddc:	e5843580 	str	r3, [r4, #1408]
  61ede0:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  61ede4:	e5952000 	ldr	r2, [r5]
  61ede8:	e30038b8 	movw	r3, #2232	; 0x8b8
  61edec:	e3a06c01 	mov	r6, #256	; 0x100
  61edf0:	e3a07000 	mov	r7, #0	; 0x0
  61edf4:	e18200d3 	ldrd	r0, [r2, r3]
  61edf8:	e0002006 	and	r2, r0, r6
  61edfc:	e0013007 	and	r3, r1, r7
  61ee00:	e3520c01 	cmp	r2, #256	; 0x100
  61ee04:	1affffdf 	bne	61ed88 <_ZN7Vehicle13cleanupSoundsEv+0x2c>
  61ee08:	e3530000 	cmp	r3, #0	; 0x0
  61ee0c:	1affffdd 	bne	61ed88 <_ZN7Vehicle13cleanupSoundsEv+0x2c>
  61ee10:	e3a06502 	mov	r6, #8388608	; 0x800000
  61ee14:	e3a07000 	mov	r7, #0	; 0x0
  61ee18:	e0002006 	and	r2, r0, r6
  61ee1c:	e0013007 	and	r3, r1, r7
  61ee20:	e3520502 	cmp	r2, #8388608	; 0x800000
  61ee24:	1affffd7 	bne	61ed88 <_ZN7Vehicle13cleanupSoundsEv+0x2c>
  61ee28:	e3530000 	cmp	r3, #0	; 0x0
  61ee2c:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  61ee30:	eaffffd4 	b	61ed88 <_ZN7Vehicle13cleanupSoundsEv+0x2c>
  61ee34:	00869e88 	.word	0x00869e88
