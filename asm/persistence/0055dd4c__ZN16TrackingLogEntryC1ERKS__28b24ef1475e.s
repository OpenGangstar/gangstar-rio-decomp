/* _ZN16TrackingLogEntryC1ERKS_
 * TrackingLogEntry::TrackingLogEntry(TrackingLogEntry const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8338
 * Address: 0x0055dd4c  Size: 0x180
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:TrackingLogEntry
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8338
 * Status: analysis listing
 */

0055dd4c <_ZN16TrackingLogEntryC1ERKS_>:
  55dd4c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  55dd50:	e5913000 	ldr	r3, [r1]
  55dd54:	e281400c 	add	r4, r1, #12	; 0xc
  55dd58:	e1a06001 	mov	r6, r1
  55dd5c:	e1a05000 	mov	r5, r0
  55dd60:	e280c00c 	add	ip, r0, #12	; 0xc
  55dd64:	e5803000 	str	r3, [r0]
  55dd68:	e5913004 	ldr	r3, [r1, #4]
  55dd6c:	e5803004 	str	r3, [r0, #4]
  55dd70:	e5913008 	ldr	r3, [r1, #8]
  55dd74:	e5803008 	str	r3, [r0, #8]
  55dd78:	e8b4000f 	ldm	r4!, {r0, r1, r2, r3}
  55dd7c:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  55dd80:	e8940007 	ldm	r4, {r0, r1, r2}
  55dd84:	e88c0007 	stm	ip, {r0, r1, r2}
  55dd88:	e5963028 	ldr	r3, [r6, #40]
  55dd8c:	e5853028 	str	r3, [r5, #40]
  55dd90:	e596302c 	ldr	r3, [r6, #44]
  55dd94:	e585302c 	str	r3, [r5, #44]
  55dd98:	e5964030 	ldr	r4, [r6, #48]
  55dd9c:	e244800c 	sub	r8, r4, #12	; 0xc
  55dda0:	e5983008 	ldr	r3, [r8, #8]
  55dda4:	e3530000 	cmp	r3, #0	; 0x0
  55dda8:	ba000007 	blt	55ddcc <_ZN16TrackingLogEntryC1ERKS_+0x80>
  55ddac:	e59f3110 	ldr	r3, [pc, #272]	; 55dec4 <_ZN16TrackingLogEntryC1ERKS_+0x178>
  55ddb0:	e79f3003 	ldr	r3, [pc, r3]
  55ddb4:	e1580003 	cmp	r8, r3
  55ddb8:	1a00003a 	bne	55dea8 <_ZN16TrackingLogEntryC1ERKS_+0x15c>
  55ddbc:	e288600c 	add	r6, r8, #12	; 0xc
  55ddc0:	e1a00005 	mov	r0, r5
  55ddc4:	e5856030 	str	r6, [r5, #48]
  55ddc8:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  55ddcc:	e514600c 	ldr	r6, [r4, #-12]
  55ddd0:	e5983004 	ldr	r3, [r8, #4]
  55ddd4:	e3760113 	cmn	r6, #-1073741820	; 0xc0000004
  55ddd8:	8a000036 	bhi	55deb8 <_ZN16TrackingLogEntryC1ERKS_+0x16c>
  55dddc:	e1560003 	cmp	r6, r3
  55dde0:	9a000002 	bls	55ddf0 <_ZN16TrackingLogEntryC1ERKS_+0xa4>
  55dde4:	e1a02083 	lsl	r2, r3, #1
  55dde8:	e1560002 	cmp	r6, r2
  55ddec:	31a06002 	movcc	r6, r2
  55ddf0:	e286201d 	add	r2, r6, #29	; 0x1d
  55ddf4:	e286000d 	add	r0, r6, #13	; 0xd
  55ddf8:	e3520a01 	cmp	r2, #4096	; 0x1000
  55ddfc:	93a01000 	movls	r1, #0	; 0x0
  55de00:	83a01001 	movhi	r1, #1	; 0x1
  55de04:	e1530006 	cmp	r3, r6
  55de08:	23a01000 	movcs	r1, #0	; 0x0
  55de0c:	e3510000 	cmp	r1, #0	; 0x0
  55de10:	0a000008 	beq	55de38 <_ZN16TrackingLogEntryC1ERKS_+0xec>
  55de14:	e1a02a02 	lsl	r2, r2, #20
  55de18:	e2866a01 	add	r6, r6, #4096	; 0x1000
  55de1c:	e3e0310f 	mvn	r3, #-1073741821	; 0xc0000003
  55de20:	e1a02a22 	lsr	r2, r2, #20
  55de24:	e0622006 	rsb	r2, r2, r6
  55de28:	e1520003 	cmp	r2, r3
  55de2c:	31a06002 	movcc	r6, r2
  55de30:	21a06003 	movcs	r6, r3
  55de34:	e286000d 	add	r0, r6, #13	; 0xd
  55de38:	ebf8b94a 	bl	38c368 <_Z11CustomAllocj>
  55de3c:	e3a03000 	mov	r3, #0	; 0x0
  55de40:	e5806004 	str	r6, [r0, #4]
  55de44:	e1a07000 	mov	r7, r0
  55de48:	e5803008 	str	r3, [r0, #8]
  55de4c:	e514200c 	ldr	r2, [r4, #-12]
  55de50:	e1520003 	cmp	r2, r3
  55de54:	0280600c 	addeq	r6, r0, #12	; 0xc
  55de58:	1a000006 	bne	55de78 <_ZN16TrackingLogEntryC1ERKS_+0x12c>
  55de5c:	e5872000 	str	r2, [r7]
  55de60:	e3a03000 	mov	r3, #0	; 0x0
  55de64:	e1a00005 	mov	r0, r5
  55de68:	e5873008 	str	r3, [r7, #8]
  55de6c:	e7c63002 	strb	r3, [r6, r2]
  55de70:	e5856030 	str	r6, [r5, #48]
  55de74:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  55de78:	e3520001 	cmp	r2, #1	; 0x1
  55de7c:	e280600c 	add	r6, r0, #12	; 0xc
  55de80:	e288100c 	add	r1, r8, #12	; 0xc
  55de84:	0a000003 	beq	55de98 <_ZN16TrackingLogEntryC1ERKS_+0x14c>
  55de88:	e1a00006 	mov	r0, r6
  55de8c:	ebf84c48 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  55de90:	e514200c 	ldr	r2, [r4, #-12]
  55de94:	eafffff0 	b	55de5c <_ZN16TrackingLogEntryC1ERKS_+0x110>
  55de98:	e5d8300c 	ldrb	r3, [r8, #12]
  55de9c:	e5c0300c 	strb	r3, [r0, #12]
  55dea0:	e514200c 	ldr	r2, [r4, #-12]
  55dea4:	eaffffec 	b	55de5c <_ZN16TrackingLogEntryC1ERKS_+0x110>
  55dea8:	e2880008 	add	r0, r8, #8	; 0x8
  55deac:	e3a01001 	mov	r1, #1	; 0x1
  55deb0:	eb1c9853 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  55deb4:	eaffffc0 	b	55ddbc <_ZN16TrackingLogEntryC1ERKS_+0x70>
  55deb8:	e59f0008 	ldr	r0, [pc, #8]	; 55dec8 <_ZN16TrackingLogEntryC1ERKS_+0x17c>
  55debc:	e08f0000 	add	r0, pc, r0
  55dec0:	eb1b6d9a 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  55dec4:	0092b8ac 	.word	0x0092b8ac
  55dec8:	007d0420 	.word	0x007d0420
