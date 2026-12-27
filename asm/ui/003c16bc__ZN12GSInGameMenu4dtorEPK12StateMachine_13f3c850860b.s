/* _ZN12GSInGameMenu4dtorEPK12StateMachine
 * GSInGameMenu::dtor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2052
 * Address: 0x003c16bc  Size: 0x1a8
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSInGameMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2052
 * Status: analysis listing
 */

003c16bc <_ZN12GSInGameMenu4dtorEPK12StateMachine>:
  3c16bc:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3c16c0:	e59f4184 	ldr	r4, [pc, #388]	; 3c184c <_ZN12GSInGameMenu4dtorEPK12StateMachine+0x190>
  3c16c4:	e59f6184 	ldr	r6, [pc, #388]	; 3c1850 <_ZN12GSInGameMenu4dtorEPK12StateMachine+0x194>
  3c16c8:	e24dd014 	sub	sp, sp, #20	; 0x14
  3c16cc:	e08f4004 	add	r4, pc, r4
  3c16d0:	e1a07000 	mov	r7, r0
  3c16d4:	e7943006 	ldr	r3, [r4, r6]
  3c16d8:	e5933000 	ldr	r3, [r3]
  3c16dc:	e5932884 	ldr	r2, [r3, #2180]
  3c16e0:	e3520000 	cmp	r2, #0	; 0x0
  3c16e4:	0a000007 	beq	3c1708 <_ZN12GSInGameMenu4dtorEPK12StateMachine+0x4c>
  3c16e8:	e30028b8 	movw	r2, #2232	; 0x8b8
  3c16ec:	e3a08c01 	mov	r8, #256	; 0x100
  3c16f0:	e3a09000 	mov	r9, #0	; 0x0
  3c16f4:	e183a0d2 	ldrd	sl, [r3, r2]
  3c16f8:	e00a0008 	and	r0, sl, r8
  3c16fc:	e00b1009 	and	r1, fp, r9
  3c1700:	e3500c01 	cmp	r0, #256	; 0x100
  3c1704:	0a00004d 	beq	3c1840 <_ZN12GSInGameMenu4dtorEPK12StateMachine+0x184>
  3c1708:	e5d32623 	ldrb	r2, [r3, #1571]
  3c170c:	e3520000 	cmp	r2, #0	; 0x0
  3c1710:	0a00003f 	beq	3c1814 <_ZN12GSInGameMenu4dtorEPK12StateMachine+0x158>
  3c1714:	ebff3d85 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3c1718:	e2877008 	add	r7, r7, #8	; 0x8
  3c171c:	e3a02000 	mov	r2, #0	; 0x0
  3c1720:	e1a01007 	mov	r1, r7
  3c1724:	e3a05000 	mov	r5, #0	; 0x0
  3c1728:	e1a08000 	mov	r8, r0
  3c172c:	eb05ff64 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  3c1730:	e1a01007 	mov	r1, r7
  3c1734:	e1a00008 	mov	r0, r8
  3c1738:	eb05fec4 	bl	541250 <_ZN12SoundManager18resetEmitterHandleERN3vox13EmitterHandleE>
  3c173c:	e1a07005 	mov	r7, r5
  3c1740:	ebff3d36 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3c1744:	eb064f08 	bl	55536c <_ZN13ScriptManager6resumeEv>
  3c1748:	e59f3104 	ldr	r3, [pc, #260]	; 3c1854 <_ZN12GSInGameMenu4dtorEPK12StateMachine+0x198>
  3c174c:	e7943003 	ldr	r3, [r4, r3]
  3c1750:	e5930000 	ldr	r0, [r3]
  3c1754:	eb05b78f 	bl	52f598 <_ZN15TouchScreenBase5clearEv>
  3c1758:	ebff9403 	bl	3a676c <_ZN7DayTime3GetEv>
  3c175c:	e7943006 	ldr	r3, [r4, r6]
  3c1760:	e28d1004 	add	r1, sp, #4	; 0x4
  3c1764:	e5c05034 	strb	r5, [r0, #52]
  3c1768:	e5930000 	ldr	r0, [r3]
  3c176c:	e58d5004 	str	r5, [sp, #4]
  3c1770:	e2800eb1 	add	r0, r0, #2832	; 0xb10
  3c1774:	e58d5008 	str	r5, [sp, #8]
  3c1778:	e58d500c 	str	r5, [sp, #12]
  3c177c:	eb042126 	bl	4c9c1c <_ZNK6Skills14GetSkillsLevelERSt6vectorIi13GameAllocatorIiEE>
  3c1780:	e59d1008 	ldr	r1, [sp, #8]
  3c1784:	e59d3004 	ldr	r3, [sp, #4]
  3c1788:	ea000002 	b	3c1798 <_ZN12GSInGameMenu4dtorEPK12StateMachine+0xdc>
  3c178c:	e4932004 	ldr	r2, [r3], #4
  3c1790:	e352000e 	cmp	r2, #14	; 0xe
  3c1794:	c2877001 	addgt	r7, r7, #1	; 0x1
  3c1798:	e1510003 	cmp	r1, r3
  3c179c:	1afffffa 	bne	3c178c <_ZN12GSInGameMenu4dtorEPK12StateMachine+0xd0>
  3c17a0:	e3570000 	cmp	r7, #0	; 0x0
  3c17a4:	0a000007 	beq	3c17c8 <_ZN12GSInGameMenu4dtorEPK12StateMachine+0x10c>
  3c17a8:	e59f30a8 	ldr	r3, [pc, #168]	; 3c1858 <_ZN12GSInGameMenu4dtorEPK12StateMachine+0x19c>
  3c17ac:	e7945003 	ldr	r5, [r4, r3]
  3c17b0:	e1a00005 	mov	r0, r5
  3c17b4:	eb027b6f 	bl	460578 <_ZN18AchievementManager20recordMaxOutOneSkillEv>
  3c17b8:	e3570003 	cmp	r7, #3	; 0x3
  3c17bc:	da000001 	ble	3c17c8 <_ZN12GSInGameMenu4dtorEPK12StateMachine+0x10c>
  3c17c0:	e1a00005 	mov	r0, r5
  3c17c4:	eb027b79 	bl	4605b0 <_ZN18AchievementManager21recordMaxOutAllSkillsEv>
  3c17c8:	ebff3c8f 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c17cc:	e3a05000 	mov	r5, #0	; 0x0
  3c17d0:	e5c050c8 	strb	r5, [r0, #200]
  3c17d4:	ebff3d55 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3c17d8:	eb05fefa 	bl	5413c8 <_ZN12SoundManager15resumeAllSoundsEv>
  3c17dc:	e59f3078 	ldr	r3, [pc, #120]	; 3c185c <_ZN12GSInGameMenu4dtorEPK12StateMachine+0x1a0>
  3c17e0:	e59d0004 	ldr	r0, [sp, #4]
  3c17e4:	e3a01001 	mov	r1, #1	; 0x1
  3c17e8:	e7942003 	ldr	r2, [r4, r3]
  3c17ec:	e1500005 	cmp	r0, r5
  3c17f0:	e59f3068 	ldr	r3, [pc, #104]	; 3c1860 <_ZN12GSInGameMenu4dtorEPK12StateMachine+0x1a4>
  3c17f4:	e5c21000 	strb	r1, [r2]
  3c17f8:	e7943003 	ldr	r3, [r4, r3]
  3c17fc:	e5c35000 	strb	r5, [r3]
  3c1800:	0a000001 	beq	3c180c <_ZN12GSInGameMenu4dtorEPK12StateMachine+0x150>
  3c1804:	e1a01005 	mov	r1, r5
  3c1808:	ebff2adc 	bl	38c380 <_Z10CustomFreePvi>
  3c180c:	e28dd014 	add	sp, sp, #20	; 0x14
  3c1810:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3c1814:	e5d32624 	ldrb	r2, [r3, #1572]
  3c1818:	e3520000 	cmp	r2, #0	; 0x0
  3c181c:	1affffbc 	bne	3c1714 <_ZN12GSInGameMenu4dtorEPK12StateMachine+0x58>
  3c1820:	e5932778 	ldr	r2, [r3, #1912]
  3c1824:	e3520000 	cmp	r2, #0	; 0x0
  3c1828:	1affffb9 	bne	3c1714 <_ZN12GSInGameMenu4dtorEPK12StateMachine+0x58>
  3c182c:	e1a00003 	mov	r0, r3
  3c1830:	e5933000 	ldr	r3, [r3]
  3c1834:	e1a0e00f 	mov	lr, pc
  3c1838:	e593f0c4 	ldr	pc, [r3, #196]
  3c183c:	eaffffb4 	b	3c1714 <_ZN12GSInGameMenu4dtorEPK12StateMachine+0x58>
  3c1840:	e3510000 	cmp	r1, #0	; 0x0
  3c1844:	1affffaf 	bne	3c1708 <_ZN12GSInGameMenu4dtorEPK12StateMachine+0x4c>
  3c1848:	eaffffb1 	b	3c1714 <_ZN12GSInGameMenu4dtorEPK12StateMachine+0x58>
  3c184c:	00ac3dd8 	.word	0x00ac3dd8
  3c1850:	00003748 	.word	0x00003748
  3c1854:	00000654 	.word	0x00000654
  3c1858:	00001670 	.word	0x00001670
  3c185c:	00002344 	.word	0x00002344
  3c1860:	00002930 	.word	0x00002930
