/* _ZN4Race13setPlayerPathEPK4Path
 * Race::setPlayerPath(Path const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29203
 * Address: 0x0047fc90  Size: 0x184
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Race
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29203
 * Status: analysis listing
 */

0047fc90 <_ZN4Race13setPlayerPathEPK4Path>:
  47fc90:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  47fc94:	e59f4164 	ldr	r4, [pc, #356]	; 47fe00 <_ZN4Race13setPlayerPathEPK4Path+0x170>
  47fc98:	e59f8164 	ldr	r8, [pc, #356]	; 47fe04 <_ZN4Race13setPlayerPathEPK4Path+0x174>
  47fc9c:	e24dd03c 	sub	sp, sp, #60	; 0x3c
  47fca0:	e08f4004 	add	r4, pc, r4
  47fca4:	e3a05000 	mov	r5, #0	; 0x0
  47fca8:	e1a06000 	mov	r6, r0
  47fcac:	e1a03005 	mov	r3, r5
  47fcb0:	e7947008 	ldr	r7, [r4, r8]
  47fcb4:	e3a00001 	mov	r0, #1	; 0x1
  47fcb8:	e58d5000 	str	r5, [sp]
  47fcbc:	e1a02005 	mov	r2, r5
  47fcc0:	e58d5008 	str	r5, [sp, #8]
  47fcc4:	e1a0a001 	mov	sl, r1
  47fcc8:	e58d0004 	str	r0, [sp, #4]
  47fccc:	e5970000 	ldr	r0, [r7]
  47fcd0:	eb03a713 	bl	569924 <_ZN9Character13setFollowPathEPK4Pathbbbii>
  47fcd4:	e5973000 	ldr	r3, [r7]
  47fcd8:	eddf7a47 	flds	s15, [pc, #284]
  47fcdc:	e5835924 	str	r5, [r3, #2340]
  47fce0:	e5963004 	ldr	r3, [r6, #4]
  47fce4:	edcd7a07 	fsts	s15, [sp, #28]
  47fce8:	edcd7a05 	fsts	s15, [sp, #20]
  47fcec:	edcd7a06 	fsts	s15, [sp, #24]
  47fcf0:	e1530005 	cmp	r3, r5
  47fcf4:	0a000025 	beq	47fd90 <_ZN4Race13setPlayerPathEPK4Path+0x100>
  47fcf8:	e7943008 	ldr	r3, [r4, r8]
  47fcfc:	e28d5014 	add	r5, sp, #20	; 0x14
  47fd00:	e1a0000a 	mov	r0, sl
  47fd04:	e1a02005 	mov	r2, r5
  47fd08:	e5933000 	ldr	r3, [r3]
  47fd0c:	e5931924 	ldr	r1, [r3, #2340]
  47fd10:	eb00bc65 	bl	4aeeac <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  47fd14:	e3500000 	cmp	r0, #0	; 0x0
  47fd18:	0a000013 	beq	47fd6c <_ZN4Race13setPlayerPathEPK4Path+0xdc>
  47fd1c:	e1a00006 	mov	r0, r6
  47fd20:	e1a01005 	mov	r1, r5
  47fd24:	eb00003a 	bl	47fe14 <_ZN4Race19setNextTurnRotationERKN6glitch4core8vector3dIfEE>
  47fd28:	e59f30d8 	ldr	r3, [pc, #216]	; 47fe08 <_ZN4Race13setPlayerPathEPK4Path+0x178>
  47fd2c:	e5961004 	ldr	r1, [r6, #4]
  47fd30:	e7940003 	ldr	r0, [r4, r3]
  47fd34:	eb057c95 	bl	5def90 <_ZN17GameObjectManager6enableEP11LevelObject>
  47fd38:	e5963004 	ldr	r3, [r6, #4]
  47fd3c:	e1a01005 	mov	r1, r5
  47fd40:	e1a00003 	mov	r0, r3
  47fd44:	e5933000 	ldr	r3, [r3]
  47fd48:	e1a0e00f 	mov	lr, pc
  47fd4c:	e593f07c 	ldr	pc, [r3, #124]
  47fd50:	ebfc432d 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  47fd54:	e5961004 	ldr	r1, [r6, #4]
  47fd58:	ebff56e9 	bl	455904 <_ZN7MenuMgr15AddTrackingSpotEP11LevelObject>
  47fd5c:	e3a01001 	mov	r1, #1	; 0x1
  47fd60:	e5960004 	ldr	r0, [r6, #4]
  47fd64:	e1a02001 	mov	r2, r1
  47fd68:	ebfe81e6 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  47fd6c:	e7943008 	ldr	r3, [r4, r8]
  47fd70:	e3a01000 	mov	r1, #0	; 0x0
  47fd74:	e5932000 	ldr	r2, [r3]
  47fd78:	e58218d4 	str	r1, [r2, #2260]
  47fd7c:	e3e02000 	mvn	r2, #0	; 0x0
  47fd80:	e5933000 	ldr	r3, [r3]
  47fd84:	e58328d8 	str	r2, [r3, #2264]
  47fd88:	e28dd03c 	add	sp, sp, #60	; 0x3c
  47fd8c:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  47fd90:	e59f1074 	ldr	r1, [pc, #116]	; 47fe0c <_ZN4Race13setPlayerPathEPK4Path+0x17c>
  47fd94:	e28d7024 	add	r7, sp, #36	; 0x24
  47fd98:	e28d2034 	add	r2, sp, #52	; 0x34
  47fd9c:	e1a00007 	mov	r0, r7
  47fda0:	e08f1001 	add	r1, pc, r1
  47fda4:	e28d5020 	add	r5, sp, #32	; 0x20
  47fda8:	ebfdd4a6 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  47fdac:	e1a00007 	mov	r0, r7
  47fdb0:	eb035a06 	bl	5565d0 <_ZN13ScriptManager10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  47fdb4:	e59d3024 	ldr	r3, [sp, #36]
  47fdb8:	e28d102c 	add	r1, sp, #44	; 0x2c
  47fdbc:	e5860004 	str	r0, [r6, #4]
  47fdc0:	e243000c 	sub	r0, r3, #12	; 0xc
  47fdc4:	ebfe14a5 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  47fdc8:	e59f1040 	ldr	r1, [pc, #64]	; 47fe10 <_ZN4Race13setPlayerPathEPK4Path+0x180>
  47fdcc:	e28d2030 	add	r2, sp, #48	; 0x30
  47fdd0:	e1a00005 	mov	r0, r5
  47fdd4:	e08f1001 	add	r1, pc, r1
  47fdd8:	ebfdd49a 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  47fddc:	e1a00005 	mov	r0, r5
  47fde0:	eb0359fa 	bl	5565d0 <_ZN13ScriptManager10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  47fde4:	e59d3020 	ldr	r3, [sp, #32]
  47fde8:	e28d1028 	add	r1, sp, #40	; 0x28
  47fdec:	e5860008 	str	r0, [r6, #8]
  47fdf0:	e243000c 	sub	r0, r3, #12	; 0xc
  47fdf4:	ebfe1499 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  47fdf8:	eaffffbe 	b	47fcf8 <_ZN4Race13setPlayerPathEPK4Path+0x68>
  47fdfc:	00000000 	.word	0x00000000
  47fe00:	00a05804 	.word	0x00a05804
  47fe04:	00003748 	.word	0x00003748
  47fe08:	00003600 	.word	0x00003600
  47fe0c:	008b8bc4 	.word	0x008b8bc4
  47fe10:	008b8ba8 	.word	0x008b8ba8
