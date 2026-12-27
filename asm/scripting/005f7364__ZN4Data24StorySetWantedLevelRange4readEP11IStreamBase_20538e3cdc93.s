/* _ZN4Data24StorySetWantedLevelRange4readEP11IStreamBase
 * Data::StorySetWantedLevelRange::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31833
 * Address: 0x005f7364  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::StorySetWantedLevelRange
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31833
 * Status: analysis listing
 */

005f7364 <_ZN4Data24StorySetWantedLevelRange4readEP11IStreamBase>:
  5f7364:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5f7368:	e2807004 	add	r7, r0, #4	; 0x4
  5f736c:	e1a04001 	mov	r4, r1
  5f7370:	e591c000 	ldr	ip, [r1]
  5f7374:	e1a05000 	mov	r5, r0
  5f7378:	e3a02004 	mov	r2, #4	; 0x4
  5f737c:	e3a03000 	mov	r3, #0	; 0x0
  5f7380:	e1a00001 	mov	r0, r1
  5f7384:	e1a01007 	mov	r1, r7
  5f7388:	e2856008 	add	r6, r5, #8	; 0x8
  5f738c:	e1a0e00f 	mov	lr, pc
  5f7390:	e59cf014 	ldr	pc, [ip, #20]
  5f7394:	e1a00007 	mov	r0, r7
  5f7398:	ebfd430a 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f739c:	e594c000 	ldr	ip, [r4]
  5f73a0:	e3a02004 	mov	r2, #4	; 0x4
  5f73a4:	e3a03000 	mov	r3, #0	; 0x0
  5f73a8:	e1a00004 	mov	r0, r4
  5f73ac:	e1a01006 	mov	r1, r6
  5f73b0:	e1a0e00f 	mov	lr, pc
  5f73b4:	e59cf014 	ldr	pc, [ip, #20]
  5f73b8:	e285500c 	add	r5, r5, #12	; 0xc
  5f73bc:	e1a00006 	mov	r0, r6
  5f73c0:	ebfd4300 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f73c4:	e1a00004 	mov	r0, r4
  5f73c8:	e594c000 	ldr	ip, [r4]
  5f73cc:	e1a01005 	mov	r1, r5
  5f73d0:	e3a02004 	mov	r2, #4	; 0x4
  5f73d4:	e3a03000 	mov	r3, #0	; 0x0
  5f73d8:	e1a0e00f 	mov	lr, pc
  5f73dc:	e59cf014 	ldr	pc, [ip, #20]
  5f73e0:	e1a00005 	mov	r0, r5
  5f73e4:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  5f73e8:	eafd42f6 	b	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
