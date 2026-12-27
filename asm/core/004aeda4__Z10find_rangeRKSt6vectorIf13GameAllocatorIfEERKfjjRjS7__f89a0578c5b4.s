/* _Z10find_rangeRKSt6vectorIf13GameAllocatorIfEERKfjjRjS7_
 * find_range(std::vector<float, GameAllocator<float> > const&, float const&, unsigned int, unsigned int, unsigned int&, unsigned int&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22080
 * Address: 0x004aeda4  Size: 0x108
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:find_range
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22080
 * Status: analysis listing
 */

004aeda4 <_Z10find_rangeRKSt6vectorIf13GameAllocatorIfEERKfjjRjS7_>:
  4aeda4:	e92d0070 	push	{r4, r5, r6}
  4aeda8:	e59d500c 	ldr	r5, [sp, #12]
  4aedac:	e59d6010 	ldr	r6, [sp, #16]
  4aedb0:	e1520003 	cmp	r2, r3
  4aedb4:	e5852000 	str	r2, [r5]
  4aedb8:	e5863000 	str	r3, [r6]
  4aedbc:	2a000024 	bcs	4aee54 <_Z10find_rangeRKSt6vectorIf13GameAllocatorIfEERKfjjRjS7_+0xb0>
  4aedc0:	e0624003 	rsb	r4, r2, r3
  4aedc4:	e590c000 	ldr	ip, [r0]
  4aedc8:	e3540001 	cmp	r4, #1	; 0x1
  4aedcc:	1dd17a00 	fldsne	s15, [r1]
  4aedd0:	e08c4102 	add	r4, ip, r2, lsl #2
  4aedd4:	edd46a00 	flds	s13, [r4]
  4aedd8:	e08c4103 	add	r4, ip, r3, lsl #2
  4aeddc:	ed947a00 	flds	s14, [r4]
  4aede0:	0a00001d 	beq	4aee5c <_Z10find_rangeRKSt6vectorIf13GameAllocatorIfEERKfjjRjS7_+0xb8>
  4aede4:	eef46ae7 	fcmpes	s13, s15
  4aede8:	eef1fa10 	fmstat
  4aedec:	aa000024 	bge	4aee84 <_Z10find_rangeRKSt6vectorIf13GameAllocatorIfEERKfjjRjS7_+0xe0>
  4aedf0:	eeb47ae7 	fcmpes	s14, s15
  4aedf4:	eef1fa10 	fmstat
  4aedf8:	9a000029 	bls	4aeea4 <_Z10find_rangeRKSt6vectorIf13GameAllocatorIfEERKfjjRjS7_+0x100>
  4aedfc:	e0834002 	add	r4, r3, r2
  4aee00:	e1a040a4 	lsr	r4, r4, #1
  4aee04:	e08cc104 	add	ip, ip, r4, lsl #2
  4aee08:	ed9c6a00 	flds	s12, [ip]
  4aee0c:	eeb46ae7 	fcmpes	s12, s15
  4aee10:	eef1fa10 	fmstat
  4aee14:	da000003 	ble	4aee28 <_Z10find_rangeRKSt6vectorIf13GameAllocatorIfEERKfjjRjS7_+0x84>
  4aee18:	eef46ae7 	fcmpes	s13, s15
  4aee1c:	eef1fa10 	fmstat
  4aee20:	41a03004 	movmi	r3, r4
  4aee24:	4affffe1 	bmi	4aedb0 <_Z10find_rangeRKSt6vectorIf13GameAllocatorIfEERKfjjRjS7_+0xc>
  4aee28:	eeb46ae7 	fcmpes	s12, s15
  4aee2c:	eef1fa10 	fmstat
  4aee30:	5a000016 	bpl	4aee90 <_Z10find_rangeRKSt6vectorIf13GameAllocatorIfEERKfjjRjS7_+0xec>
  4aee34:	eeb47ae7 	fcmpes	s14, s15
  4aee38:	eef1fa10 	fmstat
  4aee3c:	da000013 	ble	4aee90 <_Z10find_rangeRKSt6vectorIf13GameAllocatorIfEERKfjjRjS7_+0xec>
  4aee40:	e1a02004 	mov	r2, r4
  4aee44:	e5852000 	str	r2, [r5]
  4aee48:	e1520003 	cmp	r2, r3
  4aee4c:	e5863000 	str	r3, [r6]
  4aee50:	3affffda 	bcc	4aedc0 <_Z10find_rangeRKSt6vectorIf13GameAllocatorIfEERKfjjRjS7_+0x1c>
  4aee54:	e8bd0070 	pop	{r4, r5, r6}
  4aee58:	e12fff1e 	bx	lr
  4aee5c:	edd17a00 	flds	s15, [r1]
  4aee60:	eef47ae6 	fcmpes	s15, s13
  4aee64:	eef1fa10 	fmstat
  4aee68:	daffffdd 	ble	4aede4 <_Z10find_rangeRKSt6vectorIf13GameAllocatorIfEERKfjjRjS7_+0x40>
  4aee6c:	eeb47ae7 	fcmpes	s14, s15
  4aee70:	eef1fa10 	fmstat
  4aee74:	cafffff6 	bgt	4aee54 <_Z10find_rangeRKSt6vectorIf13GameAllocatorIfEERKfjjRjS7_+0xb0>
  4aee78:	eef46ae7 	fcmpes	s13, s15
  4aee7c:	eef1fa10 	fmstat
  4aee80:	baffffda 	blt	4aedf0 <_Z10find_rangeRKSt6vectorIf13GameAllocatorIfEERKfjjRjS7_+0x4c>
  4aee84:	e5953000 	ldr	r3, [r5]
  4aee88:	e5863000 	str	r3, [r6]
  4aee8c:	eafffff0 	b	4aee54 <_Z10find_rangeRKSt6vectorIf13GameAllocatorIfEERKfjjRjS7_+0xb0>
  4aee90:	eef47a46 	fcmps	s15, s12
  4aee94:	eef1fa10 	fmstat
  4aee98:	05864000 	streq	r4, [r6]
  4aee9c:	05854000 	streq	r4, [r5]
  4aeea0:	eaffffeb 	b	4aee54 <_Z10find_rangeRKSt6vectorIf13GameAllocatorIfEERKfjjRjS7_+0xb0>
  4aeea4:	e5853000 	str	r3, [r5]
  4aeea8:	eaffffe9 	b	4aee54 <_Z10find_rangeRKSt6vectorIf13GameAllocatorIfEERKfjjRjS7_+0xb0>
