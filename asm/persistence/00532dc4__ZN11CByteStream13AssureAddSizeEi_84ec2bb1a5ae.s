/* _ZN11CByteStream13AssureAddSizeEi
 * CByteStream::AssureAddSize(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12090
 * Address: 0x00532dc4  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12090
 * Status: analysis listing
 */

00532dc4 <_ZN11CByteStream13AssureAddSizeEi>:
  532dc4:	e92d4070 	push	{r4, r5, r6, lr}
  532dc8:	e1a04000 	mov	r4, r0
  532dcc:	e5900004 	ldr	r0, [r0, #4]
  532dd0:	e3500000 	cmp	r0, #0	; 0x0
  532dd4:	08bd8070 	popeq	{r4, r5, r6, pc}
  532dd8:	e594600c 	ldr	r6, [r4, #12]
  532ddc:	e0811006 	add	r1, r1, r6
  532de0:	e1500001 	cmp	r0, r1
  532de4:	ba000001 	blt	532df0 <_ZN11CByteStream13AssureAddSizeEi+0x2c>
  532de8:	e3a00001 	mov	r0, #1	; 0x1
  532dec:	e8bd8070 	pop	{r4, r5, r6, pc}
  532df0:	e1a06081 	lsl	r6, r1, #1
  532df4:	e5945000 	ldr	r5, [r4]
  532df8:	e1a00006 	mov	r0, r6
  532dfc:	ebf96617 	bl	38c660 <_Znaj>
  532e00:	e1a01005 	mov	r1, r5
  532e04:	e5942004 	ldr	r2, [r4, #4]
  532e08:	e5840000 	str	r0, [r4]
  532e0c:	ebf8f868 	bl	370fb4 <memcpy@plt>
  532e10:	e3550000 	cmp	r5, #0	; 0x0
  532e14:	e5846004 	str	r6, [r4, #4]
  532e18:	0afffff2 	beq	532de8 <_ZN11CByteStream13AssureAddSizeEi+0x24>
  532e1c:	e1a00005 	mov	r0, r5
  532e20:	ebf96611 	bl	38c66c <_ZdaPv>
  532e24:	e3a00001 	mov	r0, #1	; 0x1
  532e28:	e8bd8070 	pop	{r4, r5, r6, pc}
