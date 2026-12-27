/* _ZN4Data12ObjectAssign4readEP11IStreamBase
 * Data::ObjectAssign::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36004
 * Address: 0x005f3958  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ObjectAssign
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 36004
 * Status: analysis listing
 */

005f3958 <_ZN4Data12ObjectAssign4readEP11IStreamBase>:
  5f3958:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5f395c:	e2807004 	add	r7, r0, #4	; 0x4
  5f3960:	e1a04001 	mov	r4, r1
  5f3964:	e591c000 	ldr	ip, [r1]
  5f3968:	e1a05000 	mov	r5, r0
  5f396c:	e3a02004 	mov	r2, #4	; 0x4
  5f3970:	e3a03000 	mov	r3, #0	; 0x0
  5f3974:	e1a00001 	mov	r0, r1
  5f3978:	e1a01007 	mov	r1, r7
  5f397c:	e2856008 	add	r6, r5, #8	; 0x8
  5f3980:	e1a0e00f 	mov	lr, pc
  5f3984:	e59cf014 	ldr	pc, [ip, #20]
  5f3988:	e1a00007 	mov	r0, r7
  5f398c:	ebfd518d 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f3990:	e594c000 	ldr	ip, [r4]
  5f3994:	e3a02004 	mov	r2, #4	; 0x4
  5f3998:	e3a03000 	mov	r3, #0	; 0x0
  5f399c:	e1a00004 	mov	r0, r4
  5f39a0:	e1a01006 	mov	r1, r6
  5f39a4:	e1a0e00f 	mov	lr, pc
  5f39a8:	e59cf014 	ldr	pc, [ip, #20]
  5f39ac:	e285500c 	add	r5, r5, #12	; 0xc
  5f39b0:	e1a00006 	mov	r0, r6
  5f39b4:	ebfd5183 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f39b8:	e1a00004 	mov	r0, r4
  5f39bc:	e594c000 	ldr	ip, [r4]
  5f39c0:	e1a01005 	mov	r1, r5
  5f39c4:	e3a02004 	mov	r2, #4	; 0x4
  5f39c8:	e3a03000 	mov	r3, #0	; 0x0
  5f39cc:	e1a0e00f 	mov	lr, pc
  5f39d0:	e59cf014 	ldr	pc, [ip, #20]
  5f39d4:	e1a00005 	mov	r0, r5
  5f39d8:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  5f39dc:	eafd5179 	b	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
