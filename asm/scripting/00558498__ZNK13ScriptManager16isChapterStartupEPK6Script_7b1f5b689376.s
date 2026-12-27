/* _ZNK13ScriptManager16isChapterStartupEPK6Script
 * ScriptManager::isChapterStartup(Script const*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26752
 * Address: 0x00558498  Size: 0x98
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 26752
 * Status: analysis listing
 */

00558498 <_ZNK13ScriptManager16isChapterStartupEPK6Script>:
  558498:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  55849c:	e5904470 	ldr	r4, [r0, #1136]
  5584a0:	e3540000 	cmp	r4, #0	; 0x0
  5584a4:	da00001f 	ble	558528 <_ZNK13ScriptManager16isChapterStartupEPK6Script+0x90>
  5584a8:	e5902458 	ldr	r2, [r0, #1112]
  5584ac:	e5923000 	ldr	r3, [r2]
  5584b0:	e1530001 	cmp	r3, r1
  5584b4:	13a03000 	movne	r3, #0	; 0x0
  5584b8:	1a000003 	bne	5584cc <_ZNK13ScriptManager16isChapterStartupEPK6Script+0x34>
  5584bc:	ea000019 	b	558528 <_ZNK13ScriptManager16isChapterStartupEPK6Script+0x90>
  5584c0:	e5b2c004 	ldr	ip, [r2, #4]!
  5584c4:	e15c0001 	cmp	ip, r1
  5584c8:	0a000002 	beq	5584d8 <_ZNK13ScriptManager16isChapterStartupEPK6Script+0x40>
  5584cc:	e2833001 	add	r3, r3, #1	; 0x1
  5584d0:	e1530004 	cmp	r3, r4
  5584d4:	1afffff9 	bne	5584c0 <_ZNK13ScriptManager16isChapterStartupEPK6Script+0x28>
  5584d8:	e590c534 	ldr	ip, [r0, #1332]
  5584dc:	e35c0000 	cmp	ip, #0	; 0x0
  5584e0:	da00000b 	ble	558514 <_ZNK13ScriptManager16isChapterStartupEPK6Script+0x7c>
  5584e4:	e5901538 	ldr	r1, [r0, #1336]
  5584e8:	e5912000 	ldr	r2, [r1]
  5584ec:	e1520003 	cmp	r2, r3
  5584f0:	13a02000 	movne	r2, #0	; 0x0
  5584f4:	1a000003 	bne	558508 <_ZNK13ScriptManager16isChapterStartupEPK6Script+0x70>
  5584f8:	ea000008 	b	558520 <_ZNK13ScriptManager16isChapterStartupEPK6Script+0x88>
  5584fc:	e5b10004 	ldr	r0, [r1, #4]!
  558500:	e1500003 	cmp	r0, r3
  558504:	0a000005 	beq	558520 <_ZNK13ScriptManager16isChapterStartupEPK6Script+0x88>
  558508:	e2822001 	add	r2, r2, #1	; 0x1
  55850c:	e152000c 	cmp	r2, ip
  558510:	1afffff9 	bne	5584fc <_ZNK13ScriptManager16isChapterStartupEPK6Script+0x64>
  558514:	e3a00000 	mov	r0, #0	; 0x0
  558518:	e8bd0010 	pop	{r4}
  55851c:	e12fff1e 	bx	lr
  558520:	e3a00001 	mov	r0, #1	; 0x1
  558524:	eafffffb 	b	558518 <_ZNK13ScriptManager16isChapterStartupEPK6Script+0x80>
  558528:	e3a03000 	mov	r3, #0	; 0x0
  55852c:	eaffffe9 	b	5584d8 <_ZNK13ScriptManager16isChapterStartupEPK6Script+0x40>
