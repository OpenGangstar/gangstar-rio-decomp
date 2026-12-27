/* _ZN13ScriptManager18dressMainCharacterEPKcS1_
 * ScriptManager::dressMainCharacter(char const*, char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26052
 * Address: 0x005596e4  Size: 0x114
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 26052
 * Status: analysis listing
 */

005596e4 <_ZN13ScriptManager18dressMainCharacterEPKcS1_>:
  5596e4:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5596e8:	e59f6100 	ldr	r6, [pc, #256]	; 5597f0 <_ZN13ScriptManager18dressMainCharacterEPKcS1_+0x10c>
  5596ec:	e59f8100 	ldr	r8, [pc, #256]	; 5597f4 <_ZN13ScriptManager18dressMainCharacterEPKcS1_+0x110>
  5596f0:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5596f4:	e08f6006 	add	r6, pc, r6
  5596f8:	e1a0b001 	mov	fp, r1
  5596fc:	e58d2004 	str	r2, [sp, #4]
  559700:	e3067db7 	movw	r7, #28087	; 0x6db7
  559704:	e7962008 	ldr	r2, [r6, r8]
  559708:	e34b76db 	movt	r7, #46811	; 0xb6db
  55970c:	e8921008 	ldm	r2, {r3, ip}
  559710:	e063100c 	rsb	r1, r3, ip
  559714:	e1a01141 	asr	r1, r1, #2
  559718:	e0010197 	mul	r1, r7, r1
  55971c:	e3510000 	cmp	r1, #0	; 0x0
  559720:	0a00002f 	beq	5597e4 <_ZN13ScriptManager18dressMainCharacterEPKcS1_+0x100>
  559724:	e3a04000 	mov	r4, #0	; 0x0
  559728:	e1a05004 	mov	r5, r4
  55972c:	e1a01004 	mov	r1, r4
  559730:	ea000008 	b	559758 <_ZN13ScriptManager18dressMainCharacterEPKcS1_+0x74>
  559734:	e7962008 	ldr	r2, [r6, r8]
  559738:	e8921008 	ldm	r2, {r3, ip}
  55973c:	e063200c 	rsb	r2, r3, ip
  559740:	e2855001 	add	r5, r5, #1	; 0x1
  559744:	e284401c 	add	r4, r4, #28	; 0x1c
  559748:	e1a02142 	asr	r2, r2, #2
  55974c:	e0020297 	mul	r2, r7, r2
  559750:	e1550002 	cmp	r5, r2
  559754:	2a000022 	bcs	5597e4 <_ZN13ScriptManager18dressMainCharacterEPKcS1_+0x100>
  559758:	e0832004 	add	r2, r3, r4
  55975c:	e5920008 	ldr	r0, [r2, #8]
  559760:	e3500000 	cmp	r0, #0	; 0x0
  559764:	0afffff4 	beq	55973c <_ZN13ScriptManager18dressMainCharacterEPKcS1_+0x58>
  559768:	e5d23019 	ldrb	r3, [r2, #25]
  55976c:	e3530000 	cmp	r3, #0	; 0x0
  559770:	0affffef 	beq	559734 <_ZN13ScriptManager18dressMainCharacterEPKcS1_+0x50>
  559774:	eb0027b1 	bl	563640 <_Z18GetModularSkinMeshPN6glitch5scene10ISceneNodeE>
  559778:	e1a0100b 	mov	r1, fp
  55977c:	e250a000 	subs	sl, r0, #0	; 0x0
  559780:	0a00000d 	beq	5597bc <_ZN13ScriptManager18dressMainCharacterEPKcS1_+0xd8>
  559784:	eb09ccd7 	bl	7ccae8 <_ZNK6glitch7collada28CModularSkinnedMeshSceneNode13getCategoryIdEPKc>
  559788:	e59d1004 	ldr	r1, [sp, #4]
  55978c:	e1a09000 	mov	r9, r0
  559790:	e1a0000a 	mov	r0, sl
  559794:	eb09ccd7 	bl	7ccaf8 <_ZNK6glitch7collada28CModularSkinnedMeshSceneNode11getModuleIdEPKc>
  559798:	e3a01001 	mov	r1, #1	; 0x1
  55979c:	e3500000 	cmp	r0, #0	; 0x0
  5597a0:	a3590000 	cmpge	r9, #0	; 0x0
  5597a4:	e1a02000 	mov	r2, r0
  5597a8:	baffffe1 	blt	559734 <_ZN13ScriptManager18dressMainCharacterEPKcS1_+0x50>
  5597ac:	e1a0000a 	mov	r0, sl
  5597b0:	e1a01009 	mov	r1, r9
  5597b4:	e3a03001 	mov	r3, #1	; 0x1
  5597b8:	eb09ccda 	bl	7ccb28 <_ZN6glitch7collada28CModularSkinnedMeshSceneNode17setCategoryModuleEiib>
  5597bc:	e7962008 	ldr	r2, [r6, r8]
  5597c0:	e2855001 	add	r5, r5, #1	; 0x1
  5597c4:	e3a01001 	mov	r1, #1	; 0x1
  5597c8:	e284401c 	add	r4, r4, #28	; 0x1c
  5597cc:	e8921008 	ldm	r2, {r3, ip}
  5597d0:	e063200c 	rsb	r2, r3, ip
  5597d4:	e1a02142 	asr	r2, r2, #2
  5597d8:	e0020297 	mul	r2, r7, r2
  5597dc:	e1550002 	cmp	r5, r2
  5597e0:	3affffdc 	bcc	559758 <_ZN13ScriptManager18dressMainCharacterEPKcS1_+0x74>
  5597e4:	e1a00001 	mov	r0, r1
  5597e8:	e28dd00c 	add	sp, sp, #12	; 0xc
  5597ec:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5597f0:	0092bdb0 	.word	0x0092bdb0
  5597f4:	00001984 	.word	0x00001984
