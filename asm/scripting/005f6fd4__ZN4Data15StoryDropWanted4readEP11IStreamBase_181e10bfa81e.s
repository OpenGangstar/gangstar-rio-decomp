/* _ZN4Data15StoryDropWanted4readEP11IStreamBase
 * Data::StoryDropWanted::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8831
 * Address: 0x005f6fd4  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::StoryDropWanted
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8831
 * Status: analysis listing
 */

005f6fd4 <_ZN4Data15StoryDropWanted4readEP11IStreamBase>:
  5f6fd4:	e92d4070 	push	{r4, r5, r6, lr}
  5f6fd8:	e2806004 	add	r6, r0, #4	; 0x4
  5f6fdc:	e1a04001 	mov	r4, r1
  5f6fe0:	e591c000 	ldr	ip, [r1]
  5f6fe4:	e3a02004 	mov	r2, #4	; 0x4
  5f6fe8:	e3a03000 	mov	r3, #0	; 0x0
  5f6fec:	e1a05000 	mov	r5, r0
  5f6ff0:	e1a00001 	mov	r0, r1
  5f6ff4:	e1a01006 	mov	r1, r6
  5f6ff8:	e2855008 	add	r5, r5, #8	; 0x8
  5f6ffc:	e1a0e00f 	mov	lr, pc
  5f7000:	e59cf014 	ldr	pc, [ip, #20]
  5f7004:	e1a00006 	mov	r0, r6
  5f7008:	ebfd43ee 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f700c:	e1a00004 	mov	r0, r4
  5f7010:	e594c000 	ldr	ip, [r4]
  5f7014:	e1a01005 	mov	r1, r5
  5f7018:	e3a02004 	mov	r2, #4	; 0x4
  5f701c:	e3a03000 	mov	r3, #0	; 0x0
  5f7020:	e1a0e00f 	mov	lr, pc
  5f7024:	e59cf014 	ldr	pc, [ip, #20]
  5f7028:	e1a00005 	mov	r0, r5
  5f702c:	e8bd4070 	pop	{r4, r5, r6, lr}
  5f7030:	eafd43e4 	b	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
