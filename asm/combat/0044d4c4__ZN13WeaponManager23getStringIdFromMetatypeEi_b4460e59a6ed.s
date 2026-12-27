/* _ZN13WeaponManager23getStringIdFromMetatypeEi
 * WeaponManager::getStringIdFromMetatype(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19791
 * Address: 0x0044d4c4  Size: 0x218
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 19791
 * Status: analysis listing
 */

0044d4c4 <_ZN13WeaponManager23getStringIdFromMetatypeEi>:
  44d4c4:	e35100f8 	cmp	r1, #248	; 0xf8
  44d4c8:	0303008c 	movweq	r0, #12428	; 0x308c
  44d4cc:	012fff1e 	bxeq	lr
  44d4d0:	da000012 	ble	44d520 <_ZN13WeaponManager23getStringIdFromMetatypeEi+0x5c>
  44d4d4:	e300317b 	movw	r3, #379	; 0x17b
  44d4d8:	e1510003 	cmp	r1, r3
  44d4dc:	03030078 	movweq	r0, #12408	; 0x3078
  44d4e0:	012fff1e 	bxeq	lr
  44d4e4:	da00001d 	ble	44d560 <_ZN13WeaponManager23getStringIdFromMetatypeEi+0x9c>
  44d4e8:	e300319a 	movw	r3, #410	; 0x19a
  44d4ec:	e1510003 	cmp	r1, r3
  44d4f0:	03030075 	movweq	r0, #12405	; 0x3075
  44d4f4:	012fff1e 	bxeq	lr
  44d4f8:	da00004c 	ble	44d630 <_ZN13WeaponManager23getStringIdFromMetatypeEi+0x16c>
  44d4fc:	e30031fa 	movw	r3, #506	; 0x1fa
  44d500:	e1510003 	cmp	r1, r3
  44d504:	03030074 	movweq	r0, #12404	; 0x3074
  44d508:	012fff1e 	bxeq	lr
  44d50c:	ca000062 	bgt	44d69c <_ZN13WeaponManager23getStringIdFromMetatypeEi+0x1d8>
  44d510:	e3510e1a 	cmp	r1, #416	; 0x1a0
  44d514:	1a000039 	bne	44d600 <_ZN13WeaponManager23getStringIdFromMetatypeEi+0x13c>
  44d518:	e3030077 	movw	r0, #12407	; 0x3077
  44d51c:	e12fff1e 	bx	lr
  44d520:	e35100b0 	cmp	r1, #176	; 0xb0
  44d524:	03030088 	movweq	r0, #12424	; 0x3088
  44d528:	012fff1e 	bxeq	lr
  44d52c:	da00001d 	ble	44d5a8 <_ZN13WeaponManager23getStringIdFromMetatypeEi+0xe4>
  44d530:	e35100c5 	cmp	r1, #197	; 0xc5
  44d534:	0303022f 	movweq	r0, #12847	; 0x322f
  44d538:	012fff1e 	bxeq	lr
  44d53c:	da000027 	ble	44d5e0 <_ZN13WeaponManager23getStringIdFromMetatypeEi+0x11c>
  44d540:	e35100ca 	cmp	r1, #202	; 0xca
  44d544:	03030073 	movweq	r0, #12403	; 0x3073
  44d548:	012fff1e 	bxeq	lr
  44d54c:	ca00005b 	bgt	44d6c0 <_ZN13WeaponManager23getStringIdFromMetatypeEi+0x1fc>
  44d550:	e35100c8 	cmp	r1, #200	; 0xc8
  44d554:	1a000029 	bne	44d600 <_ZN13WeaponManager23getStringIdFromMetatypeEi+0x13c>
  44d558:	e303022a 	movw	r0, #12842	; 0x322a
  44d55c:	e12fff1e 	bx	lr
  44d560:	e3003135 	movw	r3, #309	; 0x135
  44d564:	e1510003 	cmp	r1, r3
  44d568:	0303008d 	movweq	r0, #12429	; 0x308d
  44d56c:	012fff1e 	bxeq	lr
  44d570:	da000039 	ble	44d65c <_ZN13WeaponManager23getStringIdFromMetatypeEi+0x198>
  44d574:	e3003146 	movw	r3, #326	; 0x146
  44d578:	e1510003 	cmp	r1, r3
  44d57c:	0303008f 	movweq	r0, #12431	; 0x308f
  44d580:	012fff1e 	bxeq	lr
  44d584:	e300314d 	movw	r3, #333	; 0x14d
  44d588:	e1510003 	cmp	r1, r3
  44d58c:	0303007c 	movweq	r0, #12412	; 0x307c
  44d590:	012fff1e 	bxeq	lr
  44d594:	e3003141 	movw	r3, #321	; 0x141
  44d598:	e1510003 	cmp	r1, r3
  44d59c:	1a000017 	bne	44d600 <_ZN13WeaponManager23getStringIdFromMetatypeEi+0x13c>
  44d5a0:	e303008a 	movw	r0, #12426	; 0x308a
  44d5a4:	e12fff1e 	bx	lr
  44d5a8:	e351000f 	cmp	r1, #15	; 0xf
  44d5ac:	0303022c 	movweq	r0, #12844	; 0x322c
  44d5b0:	012fff1e 	bxeq	lr
  44d5b4:	da000013 	ble	44d608 <_ZN13WeaponManager23getStringIdFromMetatypeEi+0x144>
  44d5b8:	e3510050 	cmp	r1, #80	; 0x50
  44d5bc:	03030251 	movweq	r0, #12881	; 0x3251
  44d5c0:	012fff1e 	bxeq	lr
  44d5c4:	e35100ae 	cmp	r1, #174	; 0xae
  44d5c8:	03030082 	movweq	r0, #12418	; 0x3082
  44d5cc:	012fff1e 	bxeq	lr
  44d5d0:	e3510033 	cmp	r1, #51	; 0x33
  44d5d4:	1a000009 	bne	44d600 <_ZN13WeaponManager23getStringIdFromMetatypeEi+0x13c>
  44d5d8:	e3030086 	movw	r0, #12422	; 0x3086
  44d5dc:	e12fff1e 	bx	lr
  44d5e0:	e35100c2 	cmp	r1, #194	; 0xc2
  44d5e4:	03030087 	movweq	r0, #12423	; 0x3087
  44d5e8:	012fff1e 	bxeq	lr
  44d5ec:	e35100c4 	cmp	r1, #196	; 0xc4
  44d5f0:	03030089 	movweq	r0, #12425	; 0x3089
  44d5f4:	012fff1e 	bxeq	lr
  44d5f8:	e35100b1 	cmp	r1, #177	; 0xb1
  44d5fc:	0a000024 	beq	44d694 <_ZN13WeaponManager23getStringIdFromMetatypeEi+0x1d0>
  44d600:	e3e00000 	mvn	r0, #0	; 0x0
  44d604:	e12fff1e 	bx	lr
  44d608:	e3510002 	cmp	r1, #2	; 0x2
  44d60c:	0303022b 	movweq	r0, #12843	; 0x322b
  44d610:	012fff1e 	bxeq	lr
  44d614:	e3510008 	cmp	r1, #8	; 0x8
  44d618:	0303007b 	movweq	r0, #12411	; 0x307b
  44d61c:	012fff1e 	bxeq	lr
  44d620:	e3510001 	cmp	r1, #1	; 0x1
  44d624:	1afffff5 	bne	44d600 <_ZN13WeaponManager23getStringIdFromMetatypeEi+0x13c>
  44d628:	e3030076 	movw	r0, #12406	; 0x3076
  44d62c:	e12fff1e 	bx	lr
  44d630:	e300318e 	movw	r3, #398	; 0x18e
  44d634:	e1510003 	cmp	r1, r3
  44d638:	0a000013 	beq	44d68c <_ZN13WeaponManager23getStringIdFromMetatypeEi+0x1c8>
  44d63c:	e3003191 	movw	r3, #401	; 0x191
  44d640:	e1510003 	cmp	r1, r3
  44d644:	03030229 	movweq	r0, #12841	; 0x3229
  44d648:	012fff1e 	bxeq	lr
  44d64c:	e3510f5f 	cmp	r1, #380	; 0x17c
  44d650:	1affffea 	bne	44d600 <_ZN13WeaponManager23getStringIdFromMetatypeEi+0x13c>
  44d654:	e303022d 	movw	r0, #12845	; 0x322d
  44d658:	e12fff1e 	bx	lr
  44d65c:	e3003126 	movw	r3, #294	; 0x126
  44d660:	e1510003 	cmp	r1, r3
  44d664:	0303008b 	movweq	r0, #12427	; 0x308b
  44d668:	012fff1e 	bxeq	lr
  44d66c:	e300312d 	movw	r3, #301	; 0x12d
  44d670:	e1510003 	cmp	r1, r3
  44d674:	03030230 	movweq	r0, #12848	; 0x3230
  44d678:	012fff1e 	bxeq	lr
  44d67c:	e3510f43 	cmp	r1, #268	; 0x10c
  44d680:	1affffde 	bne	44d600 <_ZN13WeaponManager23getStringIdFromMetatypeEi+0x13c>
  44d684:	e3030090 	movw	r0, #12432	; 0x3090
  44d688:	e12fff1e 	bx	lr
  44d68c:	e3030081 	movw	r0, #12417	; 0x3081
  44d690:	e12fff1e 	bx	lr
  44d694:	e303022e 	movw	r0, #12846	; 0x322e
  44d698:	e12fff1e 	bx	lr
  44d69c:	e30031fb 	movw	r3, #507	; 0x1fb
  44d6a0:	e1510003 	cmp	r1, r3
  44d6a4:	03030228 	movweq	r0, #12840	; 0x3228
  44d6a8:	012fff1e 	bxeq	lr
  44d6ac:	e3003207 	movw	r3, #519	; 0x207
  44d6b0:	e1510003 	cmp	r1, r3
  44d6b4:	1affffd1 	bne	44d600 <_ZN13WeaponManager23getStringIdFromMetatypeEi+0x13c>
  44d6b8:	e3030083 	movw	r0, #12419	; 0x3083
  44d6bc:	e12fff1e 	bx	lr
  44d6c0:	e35100cb 	cmp	r1, #203	; 0xcb
  44d6c4:	03030227 	movweq	r0, #12839	; 0x3227
  44d6c8:	012fff1e 	bxeq	lr
  44d6cc:	e35100f5 	cmp	r1, #245	; 0xf5
  44d6d0:	1affffca 	bne	44d600 <_ZN13WeaponManager23getStringIdFromMetatypeEi+0x13c>
  44d6d4:	e303008e 	movw	r0, #12430	; 0x308e
  44d6d8:	e12fff1e 	bx	lr
