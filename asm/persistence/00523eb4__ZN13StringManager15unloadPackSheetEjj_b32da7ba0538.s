/* _ZN13StringManager15unloadPackSheetEjj
 * StringManager::unloadPackSheet(unsigned int, unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5195
 * Address: 0x00523eb4  Size: 0x134
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StringManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5195
 * Status: analysis listing
 */

00523eb4 <_ZN13StringManager15unloadPackSheetEjj>:
  523eb4:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  523eb8:	e24dd014 	sub	sp, sp, #20	; 0x14
  523ebc:	e1a08000 	mov	r8, r0
  523ec0:	e1a0a002 	mov	sl, r2
  523ec4:	ebfff985 	bl	5224e0 <_ZNK13StringManager17isPackSheetLoadedEjj>
  523ec8:	e59f7110 	ldr	r7, [pc, #272]	; 523fe0 <_ZN13StringManager15unloadPackSheetEjj+0x12c>
  523ecc:	e08f7007 	add	r7, pc, r7
  523ed0:	e3500000 	cmp	r0, #0	; 0x0
  523ed4:	0a000037 	beq	523fb8 <_ZN13StringManager15unloadPackSheetEjj+0x104>
  523ed8:	e08aa10a 	add	sl, sl, sl, lsl #2
  523edc:	e598c010 	ldr	ip, [r8, #16]
  523ee0:	e1a0a10a 	lsl	sl, sl, #2
  523ee4:	e08cc00a 	add	ip, ip, sl
  523ee8:	e59c000c 	ldr	r0, [ip, #12]
  523eec:	e59c1008 	ldr	r1, [ip, #8]
  523ef0:	e0613000 	rsb	r3, r1, r0
  523ef4:	e1b031a3 	lsrs	r3, r3, #3
  523ef8:	0a00002c 	beq	523fb0 <_ZN13StringManager15unloadPackSheetEjj+0xfc>
  523efc:	e59f20e0 	ldr	r2, [pc, #224]	; 523fe4 <_ZN13StringManager15unloadPackSheetEjj+0x130>
  523f00:	e3a04000 	mov	r4, #0	; 0x0
  523f04:	e28d300c 	add	r3, sp, #12	; 0xc
  523f08:	e1a06004 	mov	r6, r4
  523f0c:	e58d3000 	str	r3, [sp]
  523f10:	e58d2004 	str	r2, [sp, #4]
  523f14:	ea000003 	b	523f28 <_ZN13StringManager15unloadPackSheetEjj+0x74>
  523f18:	e0613000 	rsb	r3, r1, r0
  523f1c:	e2844001 	add	r4, r4, #1	; 0x1
  523f20:	e15401c3 	cmp	r4, r3, asr #3
  523f24:	2a000021 	bcs	523fb0 <_ZN13StringManager15unloadPackSheetEjj+0xfc>
  523f28:	e0815184 	add	r5, r1, r4, lsl #3
  523f2c:	e5952004 	ldr	r2, [r5, #4]
  523f30:	e242300c 	sub	r3, r2, #12	; 0xc
  523f34:	e512200c 	ldr	r2, [r2, #-12]
  523f38:	e3520000 	cmp	r2, #0	; 0x0
  523f3c:	0afffff5 	beq	523f18 <_ZN13StringManager15unloadPackSheetEjj+0x64>
  523f40:	e593c008 	ldr	ip, [r3, #8]
  523f44:	e3a00000 	mov	r0, #0	; 0x0
  523f48:	e59d2000 	ldr	r2, [sp]
  523f4c:	e15c0000 	cmp	ip, r0
  523f50:	e5931004 	ldr	r1, [r3, #4]
  523f54:	da00000a 	ble	523f84 <_ZN13StringManager15unloadPackSheetEjj+0xd0>
  523f58:	eb00a1c1 	bl	54c664 <_ZNSbIc9ci_traitsIcESaIcEE4_Rep9_S_createEjjRKS1_>
  523f5c:	e59d2004 	ldr	r2, [sp, #4]
  523f60:	e595b004 	ldr	fp, [r5, #4]
  523f64:	e7973002 	ldr	r3, [r7, r2]
  523f68:	e24bb00c 	sub	fp, fp, #12	; 0xc
  523f6c:	e15b0003 	cmp	fp, r3
  523f70:	e1a09000 	mov	r9, r0
  523f74:	1a000011 	bne	523fc0 <_ZN13StringManager15unloadPackSheetEjj+0x10c>
  523f78:	e1a03009 	mov	r3, r9
  523f7c:	e289900c 	add	r9, r9, #12	; 0xc
  523f80:	e5859004 	str	r9, [r5, #4]
  523f84:	e5c3600c 	strb	r6, [r3, #12]
  523f88:	e2844001 	add	r4, r4, #1	; 0x1
  523f8c:	e5836008 	str	r6, [r3, #8]
  523f90:	e5836000 	str	r6, [r3]
  523f94:	e598c010 	ldr	ip, [r8, #16]
  523f98:	e08cc00a 	add	ip, ip, sl
  523f9c:	e59c000c 	ldr	r0, [ip, #12]
  523fa0:	e59c1008 	ldr	r1, [ip, #8]
  523fa4:	e0613000 	rsb	r3, r1, r0
  523fa8:	e15401c3 	cmp	r4, r3, asr #3
  523fac:	3affffdd 	bcc	523f28 <_ZN13StringManager15unloadPackSheetEjj+0x74>
  523fb0:	e3a03000 	mov	r3, #0	; 0x0
  523fb4:	e5cc3000 	strb	r3, [ip]
  523fb8:	e28dd014 	add	sp, sp, #20	; 0x14
  523fbc:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  523fc0:	e3e01000 	mvn	r1, #0	; 0x0
  523fc4:	e28b0008 	add	r0, fp, #8	; 0x8
  523fc8:	eb1d7fc4 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  523fcc:	e3500000 	cmp	r0, #0	; 0x0
  523fd0:	caffffe8 	bgt	523f78 <_ZN13StringManager15unloadPackSheetEjj+0xc4>
  523fd4:	e1a0000b 	mov	r0, fp
  523fd8:	ebf9a1a1 	bl	38c664 <_ZdlPv>
  523fdc:	eaffffe5 	b	523f78 <_ZN13StringManager15unloadPackSheetEjj+0xc4>
  523fe0:	009615d8 	.word	0x009615d8
  523fe4:	00000918 	.word	0x00000918
