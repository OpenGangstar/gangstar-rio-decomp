/* _ZN4Data11TutorialPop4readEP11IStreamBase
 * Data::TutorialPop::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17768
 * Address: 0x005f99b4  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::TutorialPop
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17768
 * Status: analysis listing
 */

005f99b4 <_ZN4Data11TutorialPop4readEP11IStreamBase>:
  5f99b4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5f99b8:	e2807004 	add	r7, r0, #4	; 0x4
  5f99bc:	e1a04001 	mov	r4, r1
  5f99c0:	e591c000 	ldr	ip, [r1]
  5f99c4:	e1a05000 	mov	r5, r0
  5f99c8:	e3a02004 	mov	r2, #4	; 0x4
  5f99cc:	e3a03000 	mov	r3, #0	; 0x0
  5f99d0:	e1a00001 	mov	r0, r1
  5f99d4:	e1a01007 	mov	r1, r7
  5f99d8:	e2856008 	add	r6, r5, #8	; 0x8
  5f99dc:	e1a0e00f 	mov	lr, pc
  5f99e0:	e59cf014 	ldr	pc, [ip, #20]
  5f99e4:	e1a00007 	mov	r0, r7
  5f99e8:	ebfd3976 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f99ec:	e594c000 	ldr	ip, [r4]
  5f99f0:	e3a02004 	mov	r2, #4	; 0x4
  5f99f4:	e3a03000 	mov	r3, #0	; 0x0
  5f99f8:	e1a00004 	mov	r0, r4
  5f99fc:	e1a01006 	mov	r1, r6
  5f9a00:	e1a0e00f 	mov	lr, pc
  5f9a04:	e59cf014 	ldr	pc, [ip, #20]
  5f9a08:	e285500c 	add	r5, r5, #12	; 0xc
  5f9a0c:	e1a00006 	mov	r0, r6
  5f9a10:	ebfd396c 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f9a14:	e1a00004 	mov	r0, r4
  5f9a18:	e594c000 	ldr	ip, [r4]
  5f9a1c:	e1a01005 	mov	r1, r5
  5f9a20:	e3a02004 	mov	r2, #4	; 0x4
  5f9a24:	e3a03000 	mov	r3, #0	; 0x0
  5f9a28:	e1a0e00f 	mov	lr, pc
  5f9a2c:	e59cf014 	ldr	pc, [ip, #20]
  5f9a30:	e1a00005 	mov	r0, r5
  5f9a34:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  5f9a38:	eafd3962 	b	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
