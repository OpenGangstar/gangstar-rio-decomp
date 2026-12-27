/* _ZN9CharacterC2Eb
 * Character::Character(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19832
 * Address: 0x005654f0  Size: 0x87c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 19832
 * Status: analysis listing
 */

005654f0 <_ZN9CharacterC2Eb>:
  5654f0:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5654f4:	ed2d8b02 	vstmdb	sp!, {d8}
  5654f8:	e1a04000 	mov	r4, r0
  5654fc:	ed9f8afb 	flds	s16, [pc, #1004]
  565500:	e24dd03c 	sub	sp, sp, #60	; 0x3c
  565504:	eef78a00 	fconsts	s17, #112
  565508:	ebf994b7 	bl	3ca7ec <_ZN11LevelObjectC2Eb>
  56550c:	e284006c 	add	r0, r4, #108	; 0x6c
  565510:	ebfd9eae 	bl	4ccfd0 <_ZN17CharacterAnimatorC2Ev>
  565514:	e59f03e8 	ldr	r0, [pc, #1000]	; 565904 <_ZN9CharacterC2Eb+0x414>
  565518:	e59f13e8 	ldr	r1, [pc, #1000]	; 565908 <_ZN9CharacterC2Eb+0x418>
  56551c:	e3a05000 	mov	r5, #0	; 0x0
  565520:	e08f0000 	add	r0, pc, r0
  565524:	ee18aa10 	fmrs	sl, s16
  565528:	e58d0004 	str	r0, [sp, #4]
  56552c:	e30e2c78 	movw	r2, #60536	; 0xec78
  565530:	e7901001 	ldr	r1, [r0, r1]
  565534:	e3a06001 	mov	r6, #1	; 0x1
  565538:	e584a570 	str	sl, [r4, #1392]
  56553c:	e3e07000 	mvn	r7, #0	; 0x0
  565540:	e584a574 	str	sl, [r4, #1396]
  565544:	e2813f86 	add	r3, r1, #536	; 0x218
  565548:	e584a578 	str	sl, [r4, #1400]
  56554c:	e2811008 	add	r1, r1, #8	; 0x8
  565550:	eef07a00 	fconsts	s15, #0
  565554:	e884000a 	stm	r4, {r1, r3}
  565558:	ee183a10 	fmrs	r3, s16
  56555c:	e584a57c 	str	sl, [r4, #1404]
  565560:	e3011388 	movw	r1, #5000	; 0x1388
  565564:	e5843568 	str	r3, [r4, #1384]
  565568:	ee18ba90 	fmrs	fp, s17
  56556c:	e584356c 	str	r3, [r4, #1388]
  565570:	e34f2fff 	movt	r2, #65535	; 0xffff
  565574:	e58415d4 	str	r1, [r4, #1492]
  565578:	e30019c4 	movw	r1, #2500	; 0x9c4
  56557c:	e584a580 	str	sl, [r4, #1408]
  565580:	ed9f7adb 	flds	s14, [pc, #876]
  565584:	e58415dc 	str	r1, [r4, #1500]
  565588:	ee17ca10 	fmrs	ip, s14
  56558c:	e584a584 	str	sl, [r4, #1412]
  565590:	ed9f7ad8 	flds	s14, [pc, #864]
  565594:	e584a588 	str	sl, [r4, #1416]
  565598:	ee171a10 	fmrs	r1, s14
  56559c:	e584a58c 	str	sl, [r4, #1420]
  5655a0:	ed9f7ad5 	flds	s14, [pc, #852]
  5655a4:	e584a590 	str	sl, [r4, #1424]
  5655a8:	e3a03064 	mov	r3, #100	; 0x64
  5655ac:	e584a594 	str	sl, [r4, #1428]
  5655b0:	e3a00088 	mov	r0, #136	; 0x88
  5655b4:	e584a598 	str	sl, [r4, #1432]
  5655b8:	e284805c 	add	r8, r4, #92	; 0x5c
  5655bc:	e584a59c 	str	sl, [r4, #1436]
  5655c0:	e58455b4 	str	r5, [r4, #1460]
  5655c4:	e584a5a0 	str	sl, [r4, #1440]
  5655c8:	ee17aa90 	fmrs	sl, s15
  5655cc:	eef67a00 	fconsts	s15, #96
  5655d0:	e584b5e0 	str	fp, [r4, #1504]
  5655d4:	e584b5e4 	str	fp, [r4, #1508]
  5655d8:	ee18ba10 	fmrs	fp, s16
  5655dc:	e58455b8 	str	r5, [r4, #1464]
  5655e0:	e58455bc 	str	r5, [r4, #1468]
  5655e4:	e58455c0 	str	r5, [r4, #1472]
  5655e8:	e58455c4 	str	r5, [r4, #1476]
  5655ec:	e58455c8 	str	r5, [r4, #1480]
  5655f0:	e58455d0 	str	r5, [r4, #1488]
  5655f4:	e58455d8 	str	r5, [r4, #1496]
  5655f8:	e5c455e8 	strb	r5, [r4, #1512]
  5655fc:	e5c455ec 	strb	r5, [r4, #1516]
  565600:	e584c634 	str	ip, [r4, #1588]
  565604:	ee18ca90 	fmrs	ip, s17
  565608:	e5841658 	str	r1, [r4, #1624]
  56560c:	e3a01002 	mov	r1, #2	; 0x2
  565610:	e584c614 	str	ip, [r4, #1556]
  565614:	e584a610 	str	sl, [r4, #1552]
  565618:	e584b604 	str	fp, [r4, #1540]
  56561c:	e584b608 	str	fp, [r4, #1544]
  565620:	e584b618 	str	fp, [r4, #1560]
  565624:	e584b640 	str	fp, [r4, #1600]
  565628:	e584b648 	str	fp, [r4, #1608]
  56562c:	e584b644 	str	fp, [r4, #1604]
  565630:	e584b64c 	str	fp, [r4, #1612]
  565634:	e58455f0 	str	r5, [r4, #1520]
  565638:	e58475f4 	str	r7, [r4, #1524]
  56563c:	e58475f8 	str	r7, [r4, #1528]
  565640:	e58475fc 	str	r7, [r4, #1532]
  565644:	e5847600 	str	r7, [r4, #1536]
  565648:	e584560c 	str	r5, [r4, #1548]
  56564c:	e5c4561c 	strb	r5, [r4, #1564]
  565650:	e5c4561d 	strb	r5, [r4, #1565]
  565654:	e5c4561e 	strb	r5, [r4, #1566]
  565658:	e5c4561f 	strb	r5, [r4, #1567]
  56565c:	e5c45620 	strb	r5, [r4, #1568]
  565660:	e5c46621 	strb	r6, [r4, #1569]
  565664:	e5c46622 	strb	r6, [r4, #1570]
  565668:	e5c45623 	strb	r5, [r4, #1571]
  56566c:	e5c45624 	strb	r5, [r4, #1572]
  565670:	e5c45625 	strb	r5, [r4, #1573]
  565674:	e584562c 	str	r5, [r4, #1580]
  565678:	e5c45630 	strb	r5, [r4, #1584]
  56567c:	e5845638 	str	r5, [r4, #1592]
  565680:	e5c4563c 	strb	r5, [r4, #1596]
  565684:	e5846650 	str	r6, [r4, #1616]
  565688:	e5c46654 	strb	r6, [r4, #1620]
  56568c:	e5c4565c 	strb	r5, [r4, #1628]
  565690:	e584b660 	str	fp, [r4, #1632]
  565694:	e584b664 	str	fp, [r4, #1636]
  565698:	e58416d0 	str	r1, [r4, #1744]
  56569c:	ee171a10 	fmrs	r1, s14
  5656a0:	e58426e0 	str	r2, [r4, #1760]
  5656a4:	ed9f7a95 	flds	s14, [pc, #596]
  5656a8:	e584b68c 	str	fp, [r4, #1676]
  5656ac:	e3a02ffa 	mov	r2, #1000	; 0x3e8
  5656b0:	e584b690 	str	fp, [r4, #1680]
  5656b4:	e584b694 	str	fp, [r4, #1684]
  5656b8:	e584b6ac 	str	fp, [r4, #1708]
  5656bc:	e584b6bc 	str	fp, [r4, #1724]
  5656c0:	e584b6c0 	str	fp, [r4, #1728]
  5656c4:	e584b6c4 	str	fp, [r4, #1732]
  5656c8:	e584b6c8 	str	fp, [r4, #1736]
  5656cc:	e3a0b000 	mov	fp, #0	; 0x0
  5656d0:	e5c45668 	strb	r5, [r4, #1640]
  5656d4:	e5c45669 	strb	r5, [r4, #1641]
  5656d8:	e5c4566a 	strb	r5, [r4, #1642]
  5656dc:	e5c4666c 	strb	r6, [r4, #1644]
  5656e0:	e5845670 	str	r5, [r4, #1648]
  5656e4:	e5847674 	str	r7, [r4, #1652]
  5656e8:	e584567c 	str	r5, [r4, #1660]
  5656ec:	e5845680 	str	r5, [r4, #1664]
  5656f0:	e5847684 	str	r7, [r4, #1668]
  5656f4:	e5c45688 	strb	r5, [r4, #1672]
  5656f8:	e5845698 	str	r5, [r4, #1688]
  5656fc:	e5c456a8 	strb	r5, [r4, #1704]
  565700:	e5c456b0 	strb	r5, [r4, #1712]
  565704:	e5c456b1 	strb	r5, [r4, #1713]
  565708:	e58456b4 	str	r5, [r4, #1716]
  56570c:	e58456b8 	str	r5, [r4, #1720]
  565710:	e5c466cc 	strb	r6, [r4, #1740]
  565714:	e58456d4 	str	r5, [r4, #1748]
  565718:	e58456d8 	str	r5, [r4, #1752]
  56571c:	e5c456dc 	strb	r5, [r4, #1756]
  565720:	e5c456dd 	strb	r5, [r4, #1757]
  565724:	e5c456de 	strb	r5, [r4, #1758]
  565728:	e58426e4 	str	r2, [r4, #1764]
  56572c:	ee172a10 	fmrs	r2, s14
  565730:	e5c456df 	strb	r5, [r4, #1759]
  565734:	e5c456e8 	strb	r5, [r4, #1768]
  565738:	e5c456e9 	strb	r5, [r4, #1769]
  56573c:	e5c456ea 	strb	r5, [r4, #1770]
  565740:	e5c456eb 	strb	r5, [r4, #1771]
  565744:	e58476ec 	str	r7, [r4, #1772]
  565748:	e58456f0 	str	r5, [r4, #1776]
  56574c:	e58456f4 	str	r5, [r4, #1780]
  565750:	e58456f8 	str	r5, [r4, #1784]
  565754:	e58476fc 	str	r7, [r4, #1788]
  565758:	e5845700 	str	r5, [r4, #1792]
  56575c:	e5847704 	str	r7, [r4, #1796]
  565760:	e584570c 	str	r5, [r4, #1804]
  565764:	e5845710 	str	r5, [r4, #1808]
  565768:	e5845714 	str	r5, [r4, #1812]
  56576c:	e5845718 	str	r5, [r4, #1816]
  565770:	e584571c 	str	r5, [r4, #1820]
  565774:	e5845720 	str	r5, [r4, #1824]
  565778:	e5845724 	str	r5, [r4, #1828]
  56577c:	e5845728 	str	r5, [r4, #1832]
  565780:	e584572c 	str	r5, [r4, #1836]
  565784:	e5c45730 	strb	r5, [r4, #1840]
  565788:	e5c45731 	strb	r5, [r4, #1841]
  56578c:	e5c45732 	strb	r5, [r4, #1842]
  565790:	e5c45733 	strb	r5, [r4, #1843]
  565794:	e5c45734 	strb	r5, [r4, #1844]
  565798:	e5c45735 	strb	r5, [r4, #1845]
  56579c:	e5c45736 	strb	r5, [r4, #1846]
  5657a0:	e5c45737 	strb	r5, [r4, #1847]
  5657a4:	e5c45738 	strb	r5, [r4, #1848]
  5657a8:	e5c45739 	strb	r5, [r4, #1849]
  5657ac:	e5c4573a 	strb	r5, [r4, #1850]
  5657b0:	e5c4573b 	strb	r5, [r4, #1851]
  5657b4:	e5842748 	str	r2, [r4, #1864]
  5657b8:	e30028b8 	movw	r2, #2232	; 0x8b8
  5657bc:	e5841744 	str	r1, [r4, #1860]
  5657c0:	e584a74c 	str	sl, [r4, #1868]
  5657c4:	ee17aa90 	fmrs	sl, s15
  5657c8:	e5c4573c 	strb	r5, [r4, #1852]
  5657cc:	e584a750 	str	sl, [r4, #1872]
  5657d0:	e3a0a000 	mov	sl, #0	; 0x0
  5657d4:	e5c4573d 	strb	r5, [r4, #1853]
  5657d8:	e5c4673e 	strb	r6, [r4, #1854]
  5657dc:	e5c4573f 	strb	r5, [r4, #1855]
  5657e0:	e5c45740 	strb	r5, [r4, #1856]
  5657e4:	e5c45741 	strb	r5, [r4, #1857]
  5657e8:	e5c45742 	strb	r5, [r4, #1858]
  5657ec:	e5c45754 	strb	r5, [r4, #1876]
  5657f0:	e5c45755 	strb	r5, [r4, #1877]
  5657f4:	e5845758 	str	r5, [r4, #1880]
  5657f8:	e584575c 	str	r5, [r4, #1884]
  5657fc:	e5845760 	str	r5, [r4, #1888]
  565800:	e5847764 	str	r7, [r4, #1892]
  565804:	e5c45768 	strb	r5, [r4, #1896]
  565808:	e5c45769 	strb	r5, [r4, #1897]
  56580c:	e584576c 	str	r5, [r4, #1900]
  565810:	e5845770 	str	r5, [r4, #1904]
  565814:	e5c45774 	strb	r5, [r4, #1908]
  565818:	e5c46775 	strb	r6, [r4, #1909]
  56581c:	e5845778 	str	r5, [r4, #1912]
  565820:	e5c4577c 	strb	r5, [r4, #1916]
  565824:	e5c4577d 	strb	r5, [r4, #1917]
  565828:	e5c4577e 	strb	r5, [r4, #1918]
  56582c:	e5c4577f 	strb	r5, [r4, #1919]
  565830:	e5c45780 	strb	r5, [r4, #1920]
  565834:	e5845784 	str	r5, [r4, #1924]
  565838:	e5845788 	str	r5, [r4, #1928]
  56583c:	e584778c 	str	r7, [r4, #1932]
  565840:	e5c46790 	strb	r6, [r4, #1936]
  565844:	e5845794 	str	r5, [r4, #1940]
  565848:	e5845798 	str	r5, [r4, #1944]
  56584c:	e584779c 	str	r7, [r4, #1948]
  565850:	e5c467a0 	strb	r6, [r4, #1952]
  565854:	e58457a4 	str	r5, [r4, #1956]
  565858:	e58457a8 	str	r5, [r4, #1960]
  56585c:	e58477ac 	str	r7, [r4, #1964]
  565860:	e5c467b0 	strb	r6, [r4, #1968]
  565864:	e58457b4 	str	r5, [r4, #1972]
  565868:	e58457b8 	str	r5, [r4, #1976]
  56586c:	e58477bc 	str	r7, [r4, #1980]
  565870:	e5c467c0 	strb	r6, [r4, #1984]
  565874:	e58457c4 	str	r5, [r4, #1988]
  565878:	e58457c8 	str	r5, [r4, #1992]
  56587c:	e58477cc 	str	r7, [r4, #1996]
  565880:	e5c467d0 	strb	r6, [r4, #2000]
  565884:	e58457d4 	str	r5, [r4, #2004]
  565888:	e58457d8 	str	r5, [r4, #2008]
  56588c:	e58477dc 	str	r7, [r4, #2012]
  565890:	e5c467e0 	strb	r6, [r4, #2016]
  565894:	e58457e4 	str	r5, [r4, #2020]
  565898:	e58457e8 	str	r5, [r4, #2024]
  56589c:	e58477ec 	str	r7, [r4, #2028]
  5658a0:	e5c467f0 	strb	r6, [r4, #2032]
  5658a4:	e58457f4 	str	r5, [r4, #2036]
  5658a8:	e58457f8 	str	r5, [r4, #2040]
  5658ac:	e58477fc 	str	r7, [r4, #2044]
  5658b0:	e5c46800 	strb	r6, [r4, #2048]
  5658b4:	e5845804 	str	r5, [r4, #2052]
  5658b8:	e5845808 	str	r5, [r4, #2056]
  5658bc:	e584780c 	str	r7, [r4, #2060]
  5658c0:	e5c46810 	strb	r6, [r4, #2064]
  5658c4:	e5845814 	str	r5, [r4, #2068]
  5658c8:	e5845818 	str	r5, [r4, #2072]
  5658cc:	e584781c 	str	r7, [r4, #2076]
  5658d0:	e5c46820 	strb	r6, [r4, #2080]
  5658d4:	e5845824 	str	r5, [r4, #2084]
  5658d8:	e184a0f2 	strd	sl, [r4, r2]
  5658dc:	ee18ba10 	fmrs	fp, s16
  5658e0:	e584389c 	str	r3, [r4, #2204]
  5658e4:	e5843868 	str	r3, [r4, #2152]
  5658e8:	e5843894 	str	r3, [r4, #2196]
  5658ec:	ea000008 	b	565914 <_ZN9CharacterC2Eb+0x424>
  5658f0:	00000000 	.word	0x00000000
  5658f4:	3851b717 	.word	0x3851b717
  5658f8:	459c4000 	.word	0x459c4000
  5658fc:	3eaaaaab 	.word	0x3eaaaaab
  565900:	3f2aaaab 	.word	0x3f2aaaab
  565904:	0091ff84 	.word	0x0091ff84
  565908:	00002dfc 	.word	0x00002dfc
  56590c:	00002e28 	.word	0x00002e28
  565910:	007e8a4c 	.word	0x007e8a4c
  565914:	e584b85c 	str	fp, [r4, #2140]
  565918:	e584b860 	str	fp, [r4, #2144]
  56591c:	e584b864 	str	fp, [r4, #2148]
  565920:	e584b870 	str	fp, [r4, #2160]
  565924:	e584b874 	str	fp, [r4, #2164]
  565928:	e584b878 	str	fp, [r4, #2168]
  56592c:	e584b87c 	str	fp, [r4, #2172]
  565930:	e5845828 	str	r5, [r4, #2088]
  565934:	e584782c 	str	r7, [r4, #2092]
  565938:	e5c46830 	strb	r6, [r4, #2096]
  56593c:	e5845834 	str	r5, [r4, #2100]
  565940:	e5845838 	str	r5, [r4, #2104]
  565944:	e584583c 	str	r5, [r4, #2108]
  565948:	e5845840 	str	r5, [r4, #2112]
  56594c:	e5845844 	str	r5, [r4, #2116]
  565950:	e5845848 	str	r5, [r4, #2120]
  565954:	e5845850 	str	r5, [r4, #2128]
  565958:	e584786c 	str	r7, [r4, #2156]
  56595c:	e5845880 	str	r5, [r4, #2176]
  565960:	e5845884 	str	r5, [r4, #2180]
  565964:	e5845888 	str	r5, [r4, #2184]
  565968:	e584588c 	str	r5, [r4, #2188]
  56596c:	e5845890 	str	r5, [r4, #2192]
  565970:	e58458a0 	str	r5, [r4, #2208]
  565974:	e58458a4 	str	r5, [r4, #2212]
  565978:	e58458a8 	str	r5, [r4, #2216]
  56597c:	e58458ac 	str	r5, [r4, #2220]
  565980:	e58458b0 	str	r5, [r4, #2224]
  565984:	e584b8e8 	str	fp, [r4, #2280]
  565988:	e58458b4 	str	r5, [r4, #2228]
  56598c:	e58458d4 	str	r5, [r4, #2260]
  565990:	e58478d8 	str	r7, [r4, #2264]
  565994:	e5c458dc 	strb	r5, [r4, #2268]
  565998:	e5c458dd 	strb	r5, [r4, #2269]
  56599c:	e5c458de 	strb	r5, [r4, #2270]
  5659a0:	e5c458df 	strb	r5, [r4, #2271]
  5659a4:	e5c468e0 	strb	r6, [r4, #2272]
  5659a8:	e5c458e1 	strb	r5, [r4, #2273]
  5659ac:	e58458e4 	str	r5, [r4, #2276]
  5659b0:	e58478ec 	str	r7, [r4, #2284]
  5659b4:	e58458f0 	str	r5, [r4, #2288]
  5659b8:	e5c468f4 	strb	r6, [r4, #2292]
  5659bc:	e5c468f5 	strb	r6, [r4, #2293]
  5659c0:	e5c468f6 	strb	r6, [r4, #2294]
  5659c4:	e5c468f7 	strb	r6, [r4, #2295]
  5659c8:	e5c468f8 	strb	r6, [r4, #2296]
  5659cc:	e5c468f9 	strb	r6, [r4, #2297]
  5659d0:	e5c468fa 	strb	r6, [r4, #2298]
  5659d4:	e5c45902 	strb	r5, [r4, #2306]
  5659d8:	e5c45903 	strb	r5, [r4, #2307]
  5659dc:	e5847904 	str	r7, [r4, #2308]
  5659e0:	e5845908 	str	r5, [r4, #2312]
  5659e4:	e584590c 	str	r5, [r4, #2316]
  5659e8:	e5845910 	str	r5, [r4, #2320]
  5659ec:	e5845914 	str	r5, [r4, #2324]
  5659f0:	e5845918 	str	r5, [r4, #2328]
  5659f4:	e5c4591c 	strb	r5, [r4, #2332]
  5659f8:	e5c4591d 	strb	r5, [r4, #2333]
  5659fc:	e5c4591e 	strb	r5, [r4, #2334]
  565a00:	e5c4591f 	strb	r5, [r4, #2335]
  565a04:	e5845920 	str	r5, [r4, #2336]
  565a08:	e5847924 	str	r7, [r4, #2340]
  565a0c:	e584b934 	str	fp, [r4, #2356]
  565a10:	e584b938 	str	fp, [r4, #2360]
  565a14:	e584b93c 	str	fp, [r4, #2364]
  565a18:	e584b940 	str	fp, [r4, #2368]
  565a1c:	e5845928 	str	r5, [r4, #2344]
  565a20:	e584592c 	str	r5, [r4, #2348]
  565a24:	e5c45944 	strb	r5, [r4, #2372]
  565a28:	ebf89b0b 	bl	38c65c <_Znwj>
  565a2c:	e1a01006 	mov	r1, r6
  565a30:	e1a09000 	mov	r9, r0
  565a34:	ebfd8b6d 	bl	4c87f0 <_ZN14TransformationC1Eb>
  565a38:	e1a00009 	mov	r0, r9
  565a3c:	e5849930 	str	r9, [r4, #2352]
  565a40:	e3a01f4f 	mov	r1, #316	; 0x13c
  565a44:	ebf997d2 	bl	3cb994 <_ZN11LevelObject11setMetatypeEi>
  565a48:	eeff7a00 	fconsts	s15, #240
  565a4c:	ee18ca90 	fmrs	ip, s17
  565a50:	e584b96c 	str	fp, [r4, #2412]
  565a54:	e584b970 	str	fp, [r4, #2416]
  565a58:	e1a03006 	mov	r3, r6
  565a5c:	e584b974 	str	fp, [r4, #2420]
  565a60:	e3002716 	movw	r2, #1814	; 0x716
  565a64:	e584c978 	str	ip, [r4, #2424]
  565a68:	e3a00f62 	mov	r0, #392	; 0x188
  565a6c:	e584b98c 	str	fp, [r4, #2444]
  565a70:	e584b990 	str	fp, [r4, #2448]
  565a74:	e584b994 	str	fp, [r4, #2452]
  565a78:	e584b998 	str	fp, [r4, #2456]
  565a7c:	e584b99c 	str	fp, [r4, #2460]
  565a80:	ee17aa90 	fmrs	sl, s15
  565a84:	e584b9a0 	str	fp, [r4, #2464]
  565a88:	e584b9a4 	str	fp, [r4, #2468]
  565a8c:	e584b9a8 	str	fp, [r4, #2472]
  565a90:	e584b9ac 	str	fp, [r4, #2476]
  565a94:	e584b9b8 	str	fp, [r4, #2488]
  565a98:	e5c45948 	strb	r5, [r4, #2376]
  565a9c:	e5845960 	str	r5, [r4, #2400]
  565aa0:	e5845964 	str	r5, [r4, #2404]
  565aa4:	e5c4597c 	strb	r5, [r4, #2428]
  565aa8:	e5c4597d 	strb	r5, [r4, #2429]
  565aac:	e5c4597e 	strb	r5, [r4, #2430]
  565ab0:	e5c4597f 	strb	r5, [r4, #2431]
  565ab4:	e5c46980 	strb	r6, [r4, #2432]
  565ab8:	e5c459b0 	strb	r5, [r4, #2480]
  565abc:	e5c459b1 	strb	r5, [r4, #2481]
  565ac0:	e5c469b2 	strb	r6, [r4, #2482]
  565ac4:	e5c459b3 	strb	r5, [r4, #2483]
  565ac8:	e5c459b4 	strb	r5, [r4, #2484]
  565acc:	e5c459b5 	strb	r5, [r4, #2485]
  565ad0:	e5c459b6 	strb	r5, [r4, #2486]
  565ad4:	e5c459b7 	strb	r5, [r4, #2487]
  565ad8:	e58459bc 	str	r5, [r4, #2492]
  565adc:	e58459c0 	str	r5, [r4, #2496]
  565ae0:	e58459c4 	str	r5, [r4, #2500]
  565ae4:	e51f11e0 	ldr	r1, [pc, #-480]	; 56590c <_ZN9CharacterC2Eb+0x41c>
  565ae8:	e58459c8 	str	r5, [r4, #2504]
  565aec:	e584aa00 	str	sl, [r4, #2560]
  565af0:	e3e0a000 	mvn	sl, #0	; 0x0
  565af4:	e584ca40 	str	ip, [r4, #2624]
  565af8:	e584b9f4 	str	fp, [r4, #2548]
  565afc:	e584b9f8 	str	fp, [r4, #2552]
  565b00:	e584b9fc 	str	fp, [r4, #2556]
  565b04:	e584ca28 	str	ip, [r4, #2600]
  565b08:	e584ca30 	str	ip, [r4, #2608]
  565b0c:	e3a0cd2a 	mov	ip, #2688	; 0xa80
  565b10:	e584ba3c 	str	fp, [r4, #2620]
  565b14:	e58459cc 	str	r5, [r4, #2508]
  565b18:	e58459d0 	str	r5, [r4, #2512]
  565b1c:	e58459d4 	str	r5, [r4, #2516]
  565b20:	e58459d8 	str	r5, [r4, #2520]
  565b24:	e58459dc 	str	r5, [r4, #2524]
  565b28:	e58459e0 	str	r5, [r4, #2528]
  565b2c:	e58459e4 	str	r5, [r4, #2532]
  565b30:	e58459e8 	str	r5, [r4, #2536]
  565b34:	e58459ec 	str	r5, [r4, #2540]
  565b38:	e58459f0 	str	r5, [r4, #2544]
  565b3c:	e5c45a04 	strb	r5, [r4, #2564]
  565b40:	e5c45a05 	strb	r5, [r4, #2565]
  565b44:	e5c46a06 	strb	r6, [r4, #2566]
  565b48:	e5c45a07 	strb	r5, [r4, #2567]
  565b4c:	e5c45a08 	strb	r5, [r4, #2568]
  565b50:	e5845a20 	str	r5, [r4, #2592]
  565b54:	e5845a48 	str	r5, [r4, #2632]
  565b58:	e5845a4c 	str	r5, [r4, #2636]
  565b5c:	e5845a50 	str	r5, [r4, #2640]
  565b60:	e5c45a54 	strb	r5, [r4, #2644]
  565b64:	e5845a58 	str	r5, [r4, #2648]
  565b68:	e5c45a64 	strb	r5, [r4, #2660]
  565b6c:	e5c45a65 	strb	r5, [r4, #2661]
  565b70:	e5845a68 	str	r5, [r4, #2664]
  565b74:	e5845a6c 	str	r5, [r4, #2668]
  565b78:	e5c45a70 	strb	r5, [r4, #2672]
  565b7c:	e59db004 	ldr	fp, [sp, #4]
  565b80:	e79b1001 	ldr	r1, [fp, r1]
  565b84:	e3e0b000 	mvn	fp, #0	; 0x0
  565b88:	e184a0fc 	strd	sl, [r4, ip]
  565b8c:	ee18ca10 	fmrs	ip, s16
  565b90:	e2811008 	add	r1, r1, #8	; 0x8
  565b94:	e5841a78 	str	r1, [r4, #2680]
  565b98:	e51f1290 	ldr	r1, [pc, #-656]	; 565910 <_ZN9CharacterC2Eb+0x420>
  565b9c:	e584cafc 	str	ip, [r4, #2812]
  565ba0:	e584cb00 	str	ip, [r4, #2816]
  565ba4:	e08f1001 	add	r1, pc, r1
  565ba8:	e584cb04 	str	ip, [r4, #2820]
  565bac:	e5845a88 	str	r5, [r4, #2696]
  565bb0:	e5845a8c 	str	r5, [r4, #2700]
  565bb4:	e5845a90 	str	r5, [r4, #2704]
  565bb8:	e5845a94 	str	r5, [r4, #2708]
  565bbc:	e5845a98 	str	r5, [r4, #2712]
  565bc0:	e5847aa0 	str	r7, [r4, #2720]
  565bc4:	e5846aa4 	str	r6, [r4, #2724]
  565bc8:	e5c45aac 	strb	r5, [r4, #2732]
  565bcc:	e5c45aad 	strb	r5, [r4, #2733]
  565bd0:	e5c45aae 	strb	r5, [r4, #2734]
  565bd4:	e5c45aaf 	strb	r5, [r4, #2735]
  565bd8:	e5845ab4 	str	r5, [r4, #2740]
  565bdc:	e5c45ab8 	strb	r5, [r4, #2744]
  565be0:	e5845abc 	str	r5, [r4, #2748]
  565be4:	e5845ac0 	str	r5, [r4, #2752]
  565be8:	e5845ac4 	str	r5, [r4, #2756]
  565bec:	e5845ac8 	str	r5, [r4, #2760]
  565bf0:	e5845acc 	str	r5, [r4, #2764]
  565bf4:	e5845ad4 	str	r5, [r4, #2772]
  565bf8:	e5845ad8 	str	r5, [r4, #2776]
  565bfc:	e5845adc 	str	r5, [r4, #2780]
  565c00:	e5c45af0 	strb	r5, [r4, #2800]
  565c04:	e5c45af1 	strb	r5, [r4, #2801]
  565c08:	e5c45af2 	strb	r5, [r4, #2802]
  565c0c:	e5847b08 	str	r7, [r4, #2824]
  565c10:	ebf899a5 	bl	38c2ac <_Z11CustomAllocjPKcii>
  565c14:	e1a01004 	mov	r1, r4
  565c18:	e1a0a000 	mov	sl, r0
  565c1c:	ebfba140 	bl	44e124 <_ZN12AIControllerC1EP11LevelObject>
  565c20:	e28d1038 	add	r1, sp, #56	; 0x38
  565c24:	e2843d1e 	add	r3, r4, #1920	; 0x780
  565c28:	ee182a10 	fmrs	r2, s16
  565c2c:	e584a848 	str	sl, [r4, #2120]
  565c30:	e5c46557 	strb	r6, [r4, #1367]
  565c34:	e1a00008 	mov	r0, r8
  565c38:	e5847560 	str	r7, [r4, #1376]
  565c3c:	e2833004 	add	r3, r3, #4	; 0x4
  565c40:	e5213004 	str	r3, [r1, #-4]!
  565c44:	e3a03004 	mov	r3, #4	; 0x4
  565c48:	e5842564 	str	r2, [r4, #1380]
  565c4c:	e584355c 	str	r3, [r4, #1372]
  565c50:	e5c455b0 	strb	r5, [r4, #1456]
  565c54:	e5c45554 	strb	r5, [r4, #1364]
  565c58:	e5c45558 	strb	r5, [r4, #1368]
  565c5c:	e5c45559 	strb	r5, [r4, #1369]
  565c60:	e58455ac 	str	r5, [r4, #1452]
  565c64:	e5844428 	str	r4, [r4, #1064]
  565c68:	eb00bfa2 	bl	595af8 <_ZNSt6vectorIPN11LevelObject22AttachedParticleSystemE13GameAllocatorIS2_EE9push_backERKS2_>
  565c6c:	e28d1038 	add	r1, sp, #56	; 0x38
  565c70:	e2843e79 	add	r3, r4, #1936	; 0x790
  565c74:	e1a00008 	mov	r0, r8
  565c78:	e2833004 	add	r3, r3, #4	; 0x4
  565c7c:	e5213008 	str	r3, [r1, #-8]!
  565c80:	eb00bf9c 	bl	595af8 <_ZNSt6vectorIPN11LevelObject22AttachedParticleSystemE13GameAllocatorIS2_EE9push_backERKS2_>
  565c84:	e28d1038 	add	r1, sp, #56	; 0x38
  565c88:	e2843e7a 	add	r3, r4, #1952	; 0x7a0
  565c8c:	e1a00008 	mov	r0, r8
  565c90:	e2833004 	add	r3, r3, #4	; 0x4
  565c94:	e521300c 	str	r3, [r1, #-12]!
  565c98:	eb00bf96 	bl	595af8 <_ZNSt6vectorIPN11LevelObject22AttachedParticleSystemE13GameAllocatorIS2_EE9push_backERKS2_>
  565c9c:	e28d1038 	add	r1, sp, #56	; 0x38
  565ca0:	e2843e7b 	add	r3, r4, #1968	; 0x7b0
  565ca4:	e1a00008 	mov	r0, r8
  565ca8:	e2833004 	add	r3, r3, #4	; 0x4
  565cac:	e5213010 	str	r3, [r1, #-16]!
  565cb0:	eb00bf90 	bl	595af8 <_ZNSt6vectorIPN11LevelObject22AttachedParticleSystemE13GameAllocatorIS2_EE9push_backERKS2_>
  565cb4:	e28d1038 	add	r1, sp, #56	; 0x38
  565cb8:	e2843d1f 	add	r3, r4, #1984	; 0x7c0
  565cbc:	e1a00008 	mov	r0, r8
  565cc0:	e2833004 	add	r3, r3, #4	; 0x4
  565cc4:	e5213014 	str	r3, [r1, #-20]!
  565cc8:	eb00bf8a 	bl	595af8 <_ZNSt6vectorIPN11LevelObject22AttachedParticleSystemE13GameAllocatorIS2_EE9push_backERKS2_>
  565ccc:	e28d1038 	add	r1, sp, #56	; 0x38
  565cd0:	e2843e7d 	add	r3, r4, #2000	; 0x7d0
  565cd4:	e1a00008 	mov	r0, r8
  565cd8:	e2833004 	add	r3, r3, #4	; 0x4
  565cdc:	e5213018 	str	r3, [r1, #-24]!
  565ce0:	eb00bf84 	bl	595af8 <_ZNSt6vectorIPN11LevelObject22AttachedParticleSystemE13GameAllocatorIS2_EE9push_backERKS2_>
  565ce4:	e28d1038 	add	r1, sp, #56	; 0x38
  565ce8:	e2843e7e 	add	r3, r4, #2016	; 0x7e0
  565cec:	e1a00008 	mov	r0, r8
  565cf0:	e2833004 	add	r3, r3, #4	; 0x4
  565cf4:	e521301c 	str	r3, [r1, #-28]!
  565cf8:	eb00bf7e 	bl	595af8 <_ZNSt6vectorIPN11LevelObject22AttachedParticleSystemE13GameAllocatorIS2_EE9push_backERKS2_>
  565cfc:	e28d1038 	add	r1, sp, #56	; 0x38
  565d00:	e2843e7f 	add	r3, r4, #2032	; 0x7f0
  565d04:	e1a00008 	mov	r0, r8
  565d08:	e2833004 	add	r3, r3, #4	; 0x4
  565d0c:	e5213020 	str	r3, [r1, #-32]!
  565d10:	eb00bf78 	bl	595af8 <_ZNSt6vectorIPN11LevelObject22AttachedParticleSystemE13GameAllocatorIS2_EE9push_backERKS2_>
  565d14:	e28d1038 	add	r1, sp, #56	; 0x38
  565d18:	e2843b02 	add	r3, r4, #2048	; 0x800
  565d1c:	e1a00008 	mov	r0, r8
  565d20:	e2833004 	add	r3, r3, #4	; 0x4
  565d24:	e5213024 	str	r3, [r1, #-36]!
  565d28:	eb00bf72 	bl	595af8 <_ZNSt6vectorIPN11LevelObject22AttachedParticleSystemE13GameAllocatorIS2_EE9push_backERKS2_>
  565d2c:	e28d1038 	add	r1, sp, #56	; 0x38
  565d30:	e2843e81 	add	r3, r4, #2064	; 0x810
  565d34:	e1a00008 	mov	r0, r8
  565d38:	e2833004 	add	r3, r3, #4	; 0x4
  565d3c:	e5213028 	str	r3, [r1, #-40]!
  565d40:	eb00bf6c 	bl	595af8 <_ZNSt6vectorIPN11LevelObject22AttachedParticleSystemE13GameAllocatorIS2_EE9push_backERKS2_>
  565d44:	e28d1038 	add	r1, sp, #56	; 0x38
  565d48:	e2843e82 	add	r3, r4, #2080	; 0x820
  565d4c:	e1a00008 	mov	r0, r8
  565d50:	e2833004 	add	r3, r3, #4	; 0x4
  565d54:	e521302c 	str	r3, [r1, #-44]!
  565d58:	eb00bf66 	bl	595af8 <_ZNSt6vectorIPN11LevelObject22AttachedParticleSystemE13GameAllocatorIS2_EE9push_backERKS2_>
  565d5c:	e1a00004 	mov	r0, r4
  565d60:	e28dd03c 	add	sp, sp, #60	; 0x3c
  565d64:	ecbd8b02 	vldmia	sp!, {d8}
  565d68:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
