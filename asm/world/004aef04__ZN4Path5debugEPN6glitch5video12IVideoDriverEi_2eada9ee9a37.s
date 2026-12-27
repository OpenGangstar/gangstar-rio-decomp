/* _ZN4Path5debugEPN6glitch5video12IVideoDriverEi
 * Path::debug(glitch::video::IVideoDriver*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19317
 * Address: 0x004aef04  Size: 0x120
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Path
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19317
 * Status: analysis listing
 */

004aef04 <_ZN4Path5debugEPN6glitch5video12IVideoDriverEi>:
  4aef04:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4aef08:	ed2d8b02 	vstmdb	sp!, {d8}
  4aef0c:	e1a0a002 	mov	sl, r2
  4aef10:	e59030a4 	ldr	r3, [r0, #164]
  4aef14:	e24dd010 	sub	sp, sp, #16	; 0x10
  4aef18:	e59020a8 	ldr	r2, [r0, #168]
  4aef1c:	e1a06000 	mov	r6, r0
  4aef20:	e0632002 	rsb	r2, r3, r2
  4aef24:	e1a02142 	asr	r2, r2, #2
  4aef28:	e0821102 	add	r1, r2, r2, lsl #2
  4aef2c:	e0811201 	add	r1, r1, r1, lsl #4
  4aef30:	e0811401 	add	r1, r1, r1, lsl #8
  4aef34:	e0811801 	add	r1, r1, r1, lsl #16
  4aef38:	e0822081 	add	r2, r2, r1, lsl #1
  4aef3c:	e3520000 	cmp	r2, #0	; 0x0
  4aef40:	0a000033 	beq	4af014 <_ZN4Path5debugEPN6glitch5video12IVideoDriverEi+0x110>
  4aef44:	e3a0c000 	mov	ip, #0	; 0x0
  4aef48:	e1a0700d 	mov	r7, sp
  4aef4c:	e1a0400c 	mov	r4, ip
  4aef50:	e28d800c 	add	r8, sp, #12	; 0xc
  4aef54:	e3e05000 	mvn	r5, #0	; 0x0
  4aef58:	e1a0900c 	mov	r9, ip
  4aef5c:	ed9f8a2f 	flds	s16, [pc, #188]
  4aef60:	ea00000b 	b	4aef94 <_ZN4Path5debugEPN6glitch5video12IVideoDriverEi+0x90>
  4aef64:	e59620a8 	ldr	r2, [r6, #168]
  4aef68:	e1a0c004 	mov	ip, r4
  4aef6c:	e59630a4 	ldr	r3, [r6, #164]
  4aef70:	e0632002 	rsb	r2, r3, r2
  4aef74:	e1a02142 	asr	r2, r2, #2
  4aef78:	e0821102 	add	r1, r2, r2, lsl #2
  4aef7c:	e0811201 	add	r1, r1, r1, lsl #4
  4aef80:	e0811401 	add	r1, r1, r1, lsl #8
  4aef84:	e0811801 	add	r1, r1, r1, lsl #16
  4aef88:	e0822081 	add	r2, r2, r1, lsl #1
  4aef8c:	e1520004 	cmp	r2, r4
  4aef90:	9a00001f 	bls	4af014 <_ZN4Path5debugEPN6glitch5video12IVideoDriverEi+0x110>
  4aef94:	e08cc08c 	add	ip, ip, ip, lsl #1
  4aef98:	e154000a 	cmp	r4, sl
  4aef9c:	e5cd500f 	strb	r5, [sp, #15]
  4aefa0:	e3001000 	movw	r1, #0	; 0x0
  4aefa4:	05cd900d 	strbeq	r9, [sp, #13]
  4aefa8:	e083e10c 	add	lr, r3, ip, lsl #2
  4aefac:	05cd900e 	strbeq	r9, [sp, #14]
  4aefb0:	e1a0000d 	mov	r0, sp
  4aefb4:	15cd500d 	strbne	r5, [sp, #13]
  4aefb8:	e34412c8 	movt	r1, #17096	; 0x42c8
  4aefbc:	15cd500e 	strbne	r5, [sp, #14]
  4aefc0:	e3a02f5a 	mov	r2, #360	; 0x168
  4aefc4:	e5cd500c 	strb	r5, [sp, #12]
  4aefc8:	edde7a00 	flds	s15, [lr]
  4aefcc:	edcd7a00 	fsts	s15, [sp]
  4aefd0:	edde7a01 	flds	s15, [lr, #4]
  4aefd4:	edcd7a01 	fsts	s15, [sp, #4]
  4aefd8:	edde7a02 	flds	s15, [lr, #8]
  4aefdc:	ee777a88 	fadds	s15, s15, s16
  4aefe0:	e1a03008 	mov	r3, r8
  4aefe4:	edcd7a02 	fsts	s15, [sp, #8]
  4aefe8:	ebfc0fd3 	bl	3b2f3c <_ZN9GS3DStuff10drawCircleERKN6glitch4core8vector3dIfEEfjRKNS0_5video6SColorE>
  4aefec:	e3540000 	cmp	r4, #0	; 0x0
  4aeff0:	e2844001 	add	r4, r4, #1	; 0x1
  4aeff4:	1affffda 	bne	4aef64 <_ZN4Path5debugEPN6glitch5video12IVideoDriverEi+0x60>
  4aeff8:	e3001000 	movw	r1, #0	; 0x0
  4aeffc:	e1a0000d 	mov	r0, sp
  4af000:	e3441120 	movt	r1, #16672	; 0x4120
  4af004:	e3a02f5a 	mov	r2, #360	; 0x168
  4af008:	e1a03008 	mov	r3, r8
  4af00c:	ebfc0fca 	bl	3b2f3c <_ZN9GS3DStuff10drawCircleERKN6glitch4core8vector3dIfEEfjRKNS0_5video6SColorE>
  4af010:	eaffffd3 	b	4aef64 <_ZN4Path5debugEPN6glitch5video12IVideoDriverEi+0x60>
  4af014:	e28dd010 	add	sp, sp, #16	; 0x10
  4af018:	ecbd8b02 	vldmia	sp!, {d8}
  4af01c:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  4af020:	42480000 	.word	0x42480000
