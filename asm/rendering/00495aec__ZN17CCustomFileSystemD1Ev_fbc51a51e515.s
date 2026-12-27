/* _ZN17CCustomFileSystemD1Ev
 * CCustomFileSystem::~CCustomFileSystem()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27342
 * Address: 0x00495aec  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomFileSystem; source candidate from embedded path
 * Source file candidate: CCustomFileSystem.cpp
 * Section: .text
 * Alias symbol indices: 27342
 * Status: analysis listing
 */

00495aec <_ZN17CCustomFileSystemD1Ev>:
  495aec:	e59f3098 	ldr	r3, [pc, #152]	; 495b8c <_ZN17CCustomFileSystemD1Ev+0xa0>
  495af0:	e59f2098 	ldr	r2, [pc, #152]	; 495b90 <_ZN17CCustomFileSystemD1Ev+0xa4>
  495af4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  495af8:	e08f3003 	add	r3, pc, r3
  495afc:	e590403c 	ldr	r4, [r0, #60]
  495b00:	e1a08000 	mov	r8, r0
  495b04:	e5906040 	ldr	r6, [r0, #64]
  495b08:	e7932002 	ldr	r2, [r3, r2]
  495b0c:	e1540006 	cmp	r4, r6
  495b10:	e2822008 	add	r2, r2, #8	; 0x8
  495b14:	e5802000 	str	r2, [r0]
  495b18:	0a000007 	beq	495b3c <_ZN17CCustomFileSystemD1Ev+0x50>
  495b1c:	e59f2070 	ldr	r2, [pc, #112]	; 495b94 <_ZN17CCustomFileSystemD1Ev+0xa8>
  495b20:	e7937002 	ldr	r7, [r3, r2]
  495b24:	e4945004 	ldr	r5, [r4], #4
  495b28:	e245500c 	sub	r5, r5, #12	; 0xc
  495b2c:	e1570005 	cmp	r7, r5
  495b30:	1a00000d 	bne	495b6c <_ZN17CCustomFileSystemD1Ev+0x80>
  495b34:	e1560004 	cmp	r6, r4
  495b38:	1afffff9 	bne	495b24 <_ZN17CCustomFileSystemD1Ev+0x38>
  495b3c:	e598003c 	ldr	r0, [r8, #60]
  495b40:	e3500000 	cmp	r0, #0	; 0x0
  495b44:	0a000000 	beq	495b4c <_ZN17CCustomFileSystemD1Ev+0x60>
  495b48:	ebfbdac5 	bl	38c664 <_ZdlPv>
  495b4c:	e5980030 	ldr	r0, [r8, #48]
  495b50:	e3500000 	cmp	r0, #0	; 0x0
  495b54:	0a000000 	beq	495b5c <_ZN17CCustomFileSystemD1Ev+0x70>
  495b58:	ebfbda67 	bl	38c4fc <_Z10GlitchFreePv>
  495b5c:	e1a00008 	mov	r0, r8
  495b60:	eb08f885 	bl	6d3d7c <_ZN6glitch2io14CGlfFileSystemD2Ev>
  495b64:	e1a00008 	mov	r0, r8
  495b68:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  495b6c:	e3e01000 	mvn	r1, #0	; 0x0
  495b70:	e2850008 	add	r0, r5, #8	; 0x8
  495b74:	eb1fb8d9 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  495b78:	e3500000 	cmp	r0, #0	; 0x0
  495b7c:	caffffec 	bgt	495b34 <_ZN17CCustomFileSystemD1Ev+0x48>
  495b80:	e1a00005 	mov	r0, r5
  495b84:	ebfbda5c 	bl	38c4fc <_Z10GlitchFreePv>
  495b88:	eaffffe9 	b	495b34 <_ZN17CCustomFileSystemD1Ev+0x48>
  495b8c:	009ef9ac 	.word	0x009ef9ac
  495b90:	000034e0 	.word	0x000034e0
  495b94:	00002a74 	.word	0x00002a74
