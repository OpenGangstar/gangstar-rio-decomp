/* _ZN13ScriptManager6unloadEv
 * ScriptManager::unload()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33515
 * Address: 0x00553684  Size: 0xec
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 33515
 * Status: analysis listing
 */

00553684 <_ZN13ScriptManager6unloadEv>:
  553684:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  553688:	e1a06000 	mov	r6, r0
  55368c:	eb0005dc 	bl	554e04 <_ZN13ScriptManager10clearPropsEv>
  553690:	e59f50c0 	ldr	r5, [pc, #192]	; 553758 <_ZN13ScriptManager6unloadEv+0xd4>
  553694:	e1a00006 	mov	r0, r6
  553698:	eb0002cb 	bl	5541cc <_ZN13ScriptManager13unloadScriptsEv>
  55369c:	e59f20b8 	ldr	r2, [pc, #184]	; 55375c <_ZN13ScriptManager6unloadEv+0xd8>
  5536a0:	e08f5005 	add	r5, pc, r5
  5536a4:	e59f10b4 	ldr	r1, [pc, #180]	; 553760 <_ZN13ScriptManager6unloadEv+0xdc>
  5536a8:	e30f3c19 	movw	r3, #64537	; 0xfc19
  5536ac:	e3a04000 	mov	r4, #0	; 0x0
  5536b0:	e7957002 	ldr	r7, [r5, r2]
  5536b4:	e34f3fff 	movt	r3, #65535	; 0xffff
  5536b8:	e59f20a4 	ldr	r2, [pc, #164]	; 553764 <_ZN13ScriptManager6unloadEv+0xe0>
  5536bc:	e795c001 	ldr	ip, [r5, r1]
  5536c0:	e59f10a0 	ldr	r1, [pc, #160]	; 553768 <_ZN13ScriptManager6unloadEv+0xe4>
  5536c4:	e7950002 	ldr	r0, [r5, r2]
  5536c8:	e59f209c 	ldr	r2, [pc, #156]	; 55376c <_ZN13ScriptManager6unloadEv+0xe8>
  5536cc:	e7951001 	ldr	r1, [r5, r1]
  5536d0:	e5874000 	str	r4, [r7]
  5536d4:	e7952002 	ldr	r2, [r5, r2]
  5536d8:	e58c3000 	str	r3, [ip]
  5536dc:	e5803000 	str	r3, [r0]
  5536e0:	e5814000 	str	r4, [r1]
  5536e4:	e5824000 	str	r4, [r2]
  5536e8:	e5963578 	ldr	r3, [r6, #1400]
  5536ec:	e1530004 	cmp	r3, r4
  5536f0:	da00000b 	ble	553724 <_ZN13ScriptManager6unloadEv+0xa0>
  5536f4:	e1a08004 	mov	r8, r4
  5536f8:	e596557c 	ldr	r5, [r6, #1404]
  5536fc:	e1a07104 	lsl	r7, r4, #2
  553700:	e7953104 	ldr	r3, [r5, r4, lsl #2]
  553704:	e2844001 	add	r4, r4, #1	; 0x1
  553708:	e2530000 	subs	r0, r3, #0	; 0x0
  55370c:	0a000000 	beq	553714 <_ZN13ScriptManager6unloadEv+0x90>
  553710:	ebf8e3d5 	bl	38c66c <_ZdaPv>
  553714:	e7858007 	str	r8, [r5, r7]
  553718:	e5963578 	ldr	r3, [r6, #1400]
  55371c:	e1530004 	cmp	r3, r4
  553720:	cafffff4 	bgt	5536f8 <_ZN13ScriptManager6unloadEv+0x74>
  553724:	e596057c 	ldr	r0, [r6, #1404]
  553728:	e3500000 	cmp	r0, #0	; 0x0
  55372c:	0a000000 	beq	553734 <_ZN13ScriptManager6unloadEv+0xb0>
  553730:	ebf8e3cd 	bl	38c66c <_ZdaPv>
  553734:	e5960580 	ldr	r0, [r6, #1408]
  553738:	e3a03000 	mov	r3, #0	; 0x0
  55373c:	e586357c 	str	r3, [r6, #1404]
  553740:	e1500003 	cmp	r0, r3
  553744:	0a000000 	beq	55374c <_ZN13ScriptManager6unloadEv+0xc8>
  553748:	ebf8e3c7 	bl	38c66c <_ZdaPv>
  55374c:	e3a03000 	mov	r3, #0	; 0x0
  553750:	e5863580 	str	r3, [r6, #1408]
  553754:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  553758:	00931e04 	.word	0x00931e04
  55375c:	00000c7c 	.word	0x00000c7c
  553760:	00000db4 	.word	0x00000db4
  553764:	000015a4 	.word	0x000015a4
  553768:	0000336c 	.word	0x0000336c
  55376c:	000043f0 	.word	0x000043f0
