/* _ZN12DebugConsole15onKeyboardEventERKN3glf13KeyboardEventE
 * DebugConsole::onKeyboardEvent(glf::KeyboardEvent const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16456
 * Address: 0x005294bc  Size: 0xb4
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:DebugConsole
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16456
 * Status: analysis listing
 */

005294bc <_ZN12DebugConsole15onKeyboardEventERKN3glf13KeyboardEventE>:
  5294bc:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5294c0:	e1a05001 	mov	r5, r1
  5294c4:	e5911014 	ldr	r1, [r1, #20]
  5294c8:	e59f4094 	ldr	r4, [pc, #148]	; 529564 <_ZN12DebugConsole15onKeyboardEventERKN3glf13KeyboardEventE+0xa8>
  5294cc:	e2413029 	sub	r3, r1, #41	; 0x29
  5294d0:	e353000a 	cmp	r3, #10	; 0xa
  5294d4:	e08f4004 	add	r4, pc, r4
  5294d8:	8a000005 	bhi	5294f4 <_ZN12DebugConsole15onKeyboardEventERKN3glf13KeyboardEventE+0x38>
  5294dc:	e1d530b0 	ldrh	r3, [r5]
  5294e0:	e35300cd 	cmp	r3, #205	; 0xcd
  5294e4:	18bd81f0 	popne	{r4, r5, r6, r7, r8, pc}
  5294e8:	e2411028 	sub	r1, r1, #40	; 0x28
  5294ec:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  5294f0:	eaffffc8 	b	529418 <_ZN12DebugConsole15activateProfileEi>
  5294f4:	e59f306c 	ldr	r3, [pc, #108]	; 529568 <_ZN12DebugConsole15onKeyboardEventERKN3glf13KeyboardEventE+0xac>
  5294f8:	e7943003 	ldr	r3, [r4, r3]
  5294fc:	e5936000 	ldr	r6, [r3]
  529500:	e3560000 	cmp	r6, #0	; 0x0
  529504:	da000002 	ble	529514 <_ZN12DebugConsole15onKeyboardEventERKN3glf13KeyboardEventE+0x58>
  529508:	eb009635 	bl	54ede4 <_ZNSt6vectorIP12DebugProfile13GameAllocatorIS1_EED1Ev+0xa48>
  52950c:	e1560000 	cmp	r6, r0
  529510:	3a000009 	bcc	52953c <_ZN12DebugConsole15onKeyboardEventERKN3glf13KeyboardEventE+0x80>
  529514:	e59f7050 	ldr	r7, [pc, #80]	; 52956c <_ZN12DebugConsole15onKeyboardEventERKN3glf13KeyboardEventE+0xb0>
  529518:	e7943007 	ldr	r3, [r4, r7]
  52951c:	e1a01005 	mov	r1, r5
  529520:	e5933000 	ldr	r3, [r3]
  529524:	e5933000 	ldr	r3, [r3]
  529528:	e1a00003 	mov	r0, r3
  52952c:	e5933000 	ldr	r3, [r3]
  529530:	e1a0e00f 	mov	lr, pc
  529534:	e593f00c 	ldr	pc, [r3, #12]
  529538:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  52953c:	e59f7028 	ldr	r7, [pc, #40]	; 52956c <_ZN12DebugConsole15onKeyboardEventERKN3glf13KeyboardEventE+0xb0>
  529540:	e1a01005 	mov	r1, r5
  529544:	e7943007 	ldr	r3, [r4, r7]
  529548:	e5933000 	ldr	r3, [r3]
  52954c:	e7933106 	ldr	r3, [r3, r6, lsl #2]
  529550:	e1a00003 	mov	r0, r3
  529554:	e5933000 	ldr	r3, [r3]
  529558:	e1a0e00f 	mov	lr, pc
  52955c:	e593f00c 	ldr	pc, [r3, #12]
  529560:	eaffffec 	b	529518 <_ZN12DebugConsole15onKeyboardEventERKN3glf13KeyboardEventE+0x5c>
  529564:	0095bfd0 	.word	0x0095bfd0
  529568:	0000459c 	.word	0x0000459c
  52956c:	00002a68 	.word	0x00002a68
