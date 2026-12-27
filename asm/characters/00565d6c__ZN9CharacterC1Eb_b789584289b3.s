/* _ZN9CharacterC1Eb
 * Character::Character(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34774
 * Address: 0x00565d6c  Size: 0x87c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 34774
 * Status: analysis listing
 */

00565d6c <_ZN9CharacterC1Eb>:
  565d6c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  565d70:	ed2d8b02 	vstmdb	sp!, {d8}
  565d74:	e1a04000 	mov	r4, r0
  565d78:	ed9f8afb 	flds	s16, [pc, #1004]
  565d7c:	e24dd03c 	sub	sp, sp, #60	; 0x3c
  565d80:	eef78a00 	fconsts	s17, #112
  565d84:	ebf99298 	bl	3ca7ec <_ZN11LevelObjectC2Eb>
  565d88:	e284006c 	add	r0, r4, #108	; 0x6c
  565d8c:	ebfd9c8f 	bl	4ccfd0 <_ZN17CharacterAnimatorC2Ev>
  565d90:	e59f03e8 	ldr	r0, [pc, #1000]	; 566180 <_ZN9CharacterC1Eb+0x414>
  565d94:	e59f13e8 	ldr	r1, [pc, #1000]	; 566184 <_ZN9CharacterC1Eb+0x418>
  565d98:	e3a05000 	mov	r5, #0	; 0x0
  565d9c:	e08f0000 	add	r0, pc, r0
  565da0:	ee18aa10 	fmrs	sl, s16
  565da4:	e58d0004 	str	r0, [sp, #4]
  565da8:	e30e2c78 	movw	r2, #60536	; 0xec78
  565dac:	e7901001 	ldr	r1, [r0, r1]
  565db0:	e3a06001 	mov	r6, #1	; 0x1
  565db4:	e584a570 	str	sl, [r4, #1392]
  565db8:	e3e07000 	mvn	r7, #0	; 0x0
  565dbc:	e584a574 	str	sl, [r4, #1396]
  565dc0:	e2813f86 	add	r3, r1, #536	; 0x218
  565dc4:	e584a578 	str	sl, [r4, #1400]
  565dc8:	e2811008 	add	r1, r1, #8	; 0x8
  565dcc:	eef07a00 	fconsts	s15, #0
  565dd0:	e884000a 	stm	r4, {r1, r3}
  565dd4:	ee183a10 	fmrs	r3, s16
  565dd8:	e584a57c 	str	sl, [r4, #1404]
  565ddc:	e3011388 	movw	r1, #5000	; 0x1388
  565de0:	e5843568 	str	r3, [r4, #1384]
  565de4:	ee18ba90 	fmrs	fp, s17
  565de8:	e584356c 	str	r3, [r4, #1388]
  565dec:	e34f2fff 	movt	r2, #65535	; 0xffff
  565df0:	e58415d4 	str	r1, [r4, #1492]
  565df4:	e30019c4 	movw	r1, #2500	; 0x9c4
  565df8:	e584a580 	str	sl, [r4, #1408]
  565dfc:	ed9f7adb 	flds	s14, [pc, #876]
  565e00:	e58415dc 	str	r1, [r4, #1500]
  565e04:	ee17ca10 	fmrs	ip, s14
  565e08:	e584a584 	str	sl, [r4, #1412]
  565e0c:	ed9f7ad8 	flds	s14, [pc, #864]
  565e10:	e584a588 	str	sl, [r4, #1416]
  565e14:	ee171a10 	fmrs	r1, s14
  565e18:	e584a58c 	str	sl, [r4, #1420]
  565e1c:	ed9f7ad5 	flds	s14, [pc, #852]
  565e20:	e584a590 	str	sl, [r4, #1424]
  565e24:	e3a03064 	mov	r3, #100	; 0x64
  565e28:	e584a594 	str	sl, [r4, #1428]
  565e2c:	e3a00088 	mov	r0, #136	; 0x88
  565e30:	e584a598 	str	sl, [r4, #1432]
  565e34:	e284805c 	add	r8, r4, #92	; 0x5c
  565e38:	e584a59c 	str	sl, [r4, #1436]
  565e3c:	e58455b4 	str	r5, [r4, #1460]
  565e40:	e584a5a0 	str	sl, [r4, #1440]
  565e44:	ee17aa90 	fmrs	sl, s15
  565e48:	eef67a00 	fconsts	s15, #96
  565e4c:	e584b5e0 	str	fp, [r4, #1504]
  565e50:	e584b5e4 	str	fp, [r4, #1508]
  565e54:	ee18ba10 	fmrs	fp, s16
  565e58:	e58455b8 	str	r5, [r4, #1464]
  565e5c:	e58455bc 	str	r5, [r4, #1468]
  565e60:	e58455c0 	str	r5, [r4, #1472]
  565e64:	e58455c4 	str	r5, [r4, #1476]
  565e68:	e58455c8 	str	r5, [r4, #1480]
  565e6c:	e58455d0 	str	r5, [r4, #1488]
  565e70:	e58455d8 	str	r5, [r4, #1496]
  565e74:	e5c455e8 	strb	r5, [r4, #1512]
  565e78:	e5c455ec 	strb	r5, [r4, #1516]
  565e7c:	e584c634 	str	ip, [r4, #1588]
  565e80:	ee18ca90 	fmrs	ip, s17
  565e84:	e5841658 	str	r1, [r4, #1624]
  565e88:	e3a01002 	mov	r1, #2	; 0x2
  565e8c:	e584c614 	str	ip, [r4, #1556]
  565e90:	e584a610 	str	sl, [r4, #1552]
  565e94:	e584b604 	str	fp, [r4, #1540]
  565e98:	e584b608 	str	fp, [r4, #1544]
  565e9c:	e584b618 	str	fp, [r4, #1560]
  565ea0:	e584b640 	str	fp, [r4, #1600]
  565ea4:	e584b648 	str	fp, [r4, #1608]
  565ea8:	e584b644 	str	fp, [r4, #1604]
  565eac:	e584b64c 	str	fp, [r4, #1612]
  565eb0:	e58455f0 	str	r5, [r4, #1520]
  565eb4:	e58475f4 	str	r7, [r4, #1524]
  565eb8:	e58475f8 	str	r7, [r4, #1528]
  565ebc:	e58475fc 	str	r7, [r4, #1532]
  565ec0:	e5847600 	str	r7, [r4, #1536]
  565ec4:	e584560c 	str	r5, [r4, #1548]
  565ec8:	e5c4561c 	strb	r5, [r4, #1564]
  565ecc:	e5c4561d 	strb	r5, [r4, #1565]
  565ed0:	e5c4561e 	strb	r5, [r4, #1566]
  565ed4:	e5c4561f 	strb	r5, [r4, #1567]
  565ed8:	e5c45620 	strb	r5, [r4, #1568]
  565edc:	e5c46621 	strb	r6, [r4, #1569]
  565ee0:	e5c46622 	strb	r6, [r4, #1570]
  565ee4:	e5c45623 	strb	r5, [r4, #1571]
  565ee8:	e5c45624 	strb	r5, [r4, #1572]
  565eec:	e5c45625 	strb	r5, [r4, #1573]
  565ef0:	e584562c 	str	r5, [r4, #1580]
  565ef4:	e5c45630 	strb	r5, [r4, #1584]
  565ef8:	e5845638 	str	r5, [r4, #1592]
  565efc:	e5c4563c 	strb	r5, [r4, #1596]
  565f00:	e5846650 	str	r6, [r4, #1616]
  565f04:	e5c46654 	strb	r6, [r4, #1620]
  565f08:	e5c4565c 	strb	r5, [r4, #1628]
  565f0c:	e584b660 	str	fp, [r4, #1632]
  565f10:	e584b664 	str	fp, [r4, #1636]
  565f14:	e58416d0 	str	r1, [r4, #1744]
  565f18:	ee171a10 	fmrs	r1, s14
  565f1c:	e58426e0 	str	r2, [r4, #1760]
  565f20:	ed9f7a95 	flds	s14, [pc, #596]
  565f24:	e584b68c 	str	fp, [r4, #1676]
  565f28:	e3a02ffa 	mov	r2, #1000	; 0x3e8
  565f2c:	e584b690 	str	fp, [r4, #1680]
  565f30:	e584b694 	str	fp, [r4, #1684]
  565f34:	e584b6ac 	str	fp, [r4, #1708]
  565f38:	e584b6bc 	str	fp, [r4, #1724]
  565f3c:	e584b6c0 	str	fp, [r4, #1728]
  565f40:	e584b6c4 	str	fp, [r4, #1732]
  565f44:	e584b6c8 	str	fp, [r4, #1736]
  565f48:	e3a0b000 	mov	fp, #0	; 0x0
  565f4c:	e5c45668 	strb	r5, [r4, #1640]
  565f50:	e5c45669 	strb	r5, [r4, #1641]
  565f54:	e5c4566a 	strb	r5, [r4, #1642]
  565f58:	e5c4666c 	strb	r6, [r4, #1644]
  565f5c:	e5845670 	str	r5, [r4, #1648]
  565f60:	e5847674 	str	r7, [r4, #1652]
  565f64:	e584567c 	str	r5, [r4, #1660]
  565f68:	e5845680 	str	r5, [r4, #1664]
  565f6c:	e5847684 	str	r7, [r4, #1668]
  565f70:	e5c45688 	strb	r5, [r4, #1672]
  565f74:	e5845698 	str	r5, [r4, #1688]
  565f78:	e5c456a8 	strb	r5, [r4, #1704]
  565f7c:	e5c456b0 	strb	r5, [r4, #1712]
  565f80:	e5c456b1 	strb	r5, [r4, #1713]
  565f84:	e58456b4 	str	r5, [r4, #1716]
  565f88:	e58456b8 	str	r5, [r4, #1720]
  565f8c:	e5c466cc 	strb	r6, [r4, #1740]
  565f90:	e58456d4 	str	r5, [r4, #1748]
  565f94:	e58456d8 	str	r5, [r4, #1752]
  565f98:	e5c456dc 	strb	r5, [r4, #1756]
  565f9c:	e5c456dd 	strb	r5, [r4, #1757]
  565fa0:	e5c456de 	strb	r5, [r4, #1758]
  565fa4:	e58426e4 	str	r2, [r4, #1764]
  565fa8:	ee172a10 	fmrs	r2, s14
  565fac:	e5c456df 	strb	r5, [r4, #1759]
  565fb0:	e5c456e8 	strb	r5, [r4, #1768]
  565fb4:	e5c456e9 	strb	r5, [r4, #1769]
  565fb8:	e5c456ea 	strb	r5, [r4, #1770]
  565fbc:	e5c456eb 	strb	r5, [r4, #1771]
  565fc0:	e58476ec 	str	r7, [r4, #1772]
  565fc4:	e58456f0 	str	r5, [r4, #1776]
  565fc8:	e58456f4 	str	r5, [r4, #1780]
  565fcc:	e58456f8 	str	r5, [r4, #1784]
  565fd0:	e58476fc 	str	r7, [r4, #1788]
  565fd4:	e5845700 	str	r5, [r4, #1792]
  565fd8:	e5847704 	str	r7, [r4, #1796]
  565fdc:	e584570c 	str	r5, [r4, #1804]
  565fe0:	e5845710 	str	r5, [r4, #1808]
  565fe4:	e5845714 	str	r5, [r4, #1812]
  565fe8:	e5845718 	str	r5, [r4, #1816]
  565fec:	e584571c 	str	r5, [r4, #1820]
  565ff0:	e5845720 	str	r5, [r4, #1824]
  565ff4:	e5845724 	str	r5, [r4, #1828]
  565ff8:	e5845728 	str	r5, [r4, #1832]
  565ffc:	e584572c 	str	r5, [r4, #1836]
  566000:	e5c45730 	strb	r5, [r4, #1840]
  566004:	e5c45731 	strb	r5, [r4, #1841]
  566008:	e5c45732 	strb	r5, [r4, #1842]
  56600c:	e5c45733 	strb	r5, [r4, #1843]
  566010:	e5c45734 	strb	r5, [r4, #1844]
  566014:	e5c45735 	strb	r5, [r4, #1845]
  566018:	e5c45736 	strb	r5, [r4, #1846]
  56601c:	e5c45737 	strb	r5, [r4, #1847]
  566020:	e5c45738 	strb	r5, [r4, #1848]
  566024:	e5c45739 	strb	r5, [r4, #1849]
  566028:	e5c4573a 	strb	r5, [r4, #1850]
  56602c:	e5c4573b 	strb	r5, [r4, #1851]
  566030:	e5842748 	str	r2, [r4, #1864]
  566034:	e30028b8 	movw	r2, #2232	; 0x8b8
  566038:	e5841744 	str	r1, [r4, #1860]
  56603c:	e584a74c 	str	sl, [r4, #1868]
  566040:	ee17aa90 	fmrs	sl, s15
  566044:	e5c4573c 	strb	r5, [r4, #1852]
  566048:	e584a750 	str	sl, [r4, #1872]
  56604c:	e3a0a000 	mov	sl, #0	; 0x0
  566050:	e5c4573d 	strb	r5, [r4, #1853]
  566054:	e5c4673e 	strb	r6, [r4, #1854]
  566058:	e5c4573f 	strb	r5, [r4, #1855]
  56605c:	e5c45740 	strb	r5, [r4, #1856]
  566060:	e5c45741 	strb	r5, [r4, #1857]
  566064:	e5c45742 	strb	r5, [r4, #1858]
  566068:	e5c45754 	strb	r5, [r4, #1876]
  56606c:	e5c45755 	strb	r5, [r4, #1877]
  566070:	e5845758 	str	r5, [r4, #1880]
  566074:	e584575c 	str	r5, [r4, #1884]
  566078:	e5845760 	str	r5, [r4, #1888]
  56607c:	e5847764 	str	r7, [r4, #1892]
  566080:	e5c45768 	strb	r5, [r4, #1896]
  566084:	e5c45769 	strb	r5, [r4, #1897]
  566088:	e584576c 	str	r5, [r4, #1900]
  56608c:	e5845770 	str	r5, [r4, #1904]
  566090:	e5c45774 	strb	r5, [r4, #1908]
  566094:	e5c46775 	strb	r6, [r4, #1909]
  566098:	e5845778 	str	r5, [r4, #1912]
  56609c:	e5c4577c 	strb	r5, [r4, #1916]
  5660a0:	e5c4577d 	strb	r5, [r4, #1917]
  5660a4:	e5c4577e 	strb	r5, [r4, #1918]
  5660a8:	e5c4577f 	strb	r5, [r4, #1919]
  5660ac:	e5c45780 	strb	r5, [r4, #1920]
  5660b0:	e5845784 	str	r5, [r4, #1924]
  5660b4:	e5845788 	str	r5, [r4, #1928]
  5660b8:	e584778c 	str	r7, [r4, #1932]
  5660bc:	e5c46790 	strb	r6, [r4, #1936]
  5660c0:	e5845794 	str	r5, [r4, #1940]
  5660c4:	e5845798 	str	r5, [r4, #1944]
  5660c8:	e584779c 	str	r7, [r4, #1948]
  5660cc:	e5c467a0 	strb	r6, [r4, #1952]
  5660d0:	e58457a4 	str	r5, [r4, #1956]
  5660d4:	e58457a8 	str	r5, [r4, #1960]
  5660d8:	e58477ac 	str	r7, [r4, #1964]
  5660dc:	e5c467b0 	strb	r6, [r4, #1968]
  5660e0:	e58457b4 	str	r5, [r4, #1972]
  5660e4:	e58457b8 	str	r5, [r4, #1976]
  5660e8:	e58477bc 	str	r7, [r4, #1980]
  5660ec:	e5c467c0 	strb	r6, [r4, #1984]
  5660f0:	e58457c4 	str	r5, [r4, #1988]
  5660f4:	e58457c8 	str	r5, [r4, #1992]
  5660f8:	e58477cc 	str	r7, [r4, #1996]
  5660fc:	e5c467d0 	strb	r6, [r4, #2000]
  566100:	e58457d4 	str	r5, [r4, #2004]
  566104:	e58457d8 	str	r5, [r4, #2008]
  566108:	e58477dc 	str	r7, [r4, #2012]
  56610c:	e5c467e0 	strb	r6, [r4, #2016]
  566110:	e58457e4 	str	r5, [r4, #2020]
  566114:	e58457e8 	str	r5, [r4, #2024]
  566118:	e58477ec 	str	r7, [r4, #2028]
  56611c:	e5c467f0 	strb	r6, [r4, #2032]
  566120:	e58457f4 	str	r5, [r4, #2036]
  566124:	e58457f8 	str	r5, [r4, #2040]
  566128:	e58477fc 	str	r7, [r4, #2044]
  56612c:	e5c46800 	strb	r6, [r4, #2048]
  566130:	e5845804 	str	r5, [r4, #2052]
  566134:	e5845808 	str	r5, [r4, #2056]
  566138:	e584780c 	str	r7, [r4, #2060]
  56613c:	e5c46810 	strb	r6, [r4, #2064]
  566140:	e5845814 	str	r5, [r4, #2068]
  566144:	e5845818 	str	r5, [r4, #2072]
  566148:	e584781c 	str	r7, [r4, #2076]
  56614c:	e5c46820 	strb	r6, [r4, #2080]
  566150:	e5845824 	str	r5, [r4, #2084]
  566154:	e184a0f2 	strd	sl, [r4, r2]
  566158:	ee18ba10 	fmrs	fp, s16
  56615c:	e584389c 	str	r3, [r4, #2204]
  566160:	e5843868 	str	r3, [r4, #2152]
  566164:	e5843894 	str	r3, [r4, #2196]
  566168:	ea000008 	b	566190 <_ZN9CharacterC1Eb+0x424>
  56616c:	00000000 	.word	0x00000000
  566170:	3851b717 	.word	0x3851b717
  566174:	459c4000 	.word	0x459c4000
  566178:	3eaaaaab 	.word	0x3eaaaaab
  56617c:	3f2aaaab 	.word	0x3f2aaaab
  566180:	0091f708 	.word	0x0091f708
  566184:	00002dfc 	.word	0x00002dfc
  566188:	00002e28 	.word	0x00002e28
  56618c:	007e81d0 	.word	0x007e81d0
  566190:	e584b85c 	str	fp, [r4, #2140]
  566194:	e584b860 	str	fp, [r4, #2144]
  566198:	e584b864 	str	fp, [r4, #2148]
  56619c:	e584b870 	str	fp, [r4, #2160]
  5661a0:	e584b874 	str	fp, [r4, #2164]
  5661a4:	e584b878 	str	fp, [r4, #2168]
  5661a8:	e584b87c 	str	fp, [r4, #2172]
  5661ac:	e5845828 	str	r5, [r4, #2088]
  5661b0:	e584782c 	str	r7, [r4, #2092]
  5661b4:	e5c46830 	strb	r6, [r4, #2096]
  5661b8:	e5845834 	str	r5, [r4, #2100]
  5661bc:	e5845838 	str	r5, [r4, #2104]
  5661c0:	e584583c 	str	r5, [r4, #2108]
  5661c4:	e5845840 	str	r5, [r4, #2112]
  5661c8:	e5845844 	str	r5, [r4, #2116]
  5661cc:	e5845848 	str	r5, [r4, #2120]
  5661d0:	e5845850 	str	r5, [r4, #2128]
  5661d4:	e584786c 	str	r7, [r4, #2156]
  5661d8:	e5845880 	str	r5, [r4, #2176]
  5661dc:	e5845884 	str	r5, [r4, #2180]
  5661e0:	e5845888 	str	r5, [r4, #2184]
  5661e4:	e584588c 	str	r5, [r4, #2188]
  5661e8:	e5845890 	str	r5, [r4, #2192]
  5661ec:	e58458a0 	str	r5, [r4, #2208]
  5661f0:	e58458a4 	str	r5, [r4, #2212]
  5661f4:	e58458a8 	str	r5, [r4, #2216]
  5661f8:	e58458ac 	str	r5, [r4, #2220]
  5661fc:	e58458b0 	str	r5, [r4, #2224]
  566200:	e584b8e8 	str	fp, [r4, #2280]
  566204:	e58458b4 	str	r5, [r4, #2228]
  566208:	e58458d4 	str	r5, [r4, #2260]
  56620c:	e58478d8 	str	r7, [r4, #2264]
  566210:	e5c458dc 	strb	r5, [r4, #2268]
  566214:	e5c458dd 	strb	r5, [r4, #2269]
  566218:	e5c458de 	strb	r5, [r4, #2270]
  56621c:	e5c458df 	strb	r5, [r4, #2271]
  566220:	e5c468e0 	strb	r6, [r4, #2272]
  566224:	e5c458e1 	strb	r5, [r4, #2273]
  566228:	e58458e4 	str	r5, [r4, #2276]
  56622c:	e58478ec 	str	r7, [r4, #2284]
  566230:	e58458f0 	str	r5, [r4, #2288]
  566234:	e5c468f4 	strb	r6, [r4, #2292]
  566238:	e5c468f5 	strb	r6, [r4, #2293]
  56623c:	e5c468f6 	strb	r6, [r4, #2294]
  566240:	e5c468f7 	strb	r6, [r4, #2295]
  566244:	e5c468f8 	strb	r6, [r4, #2296]
  566248:	e5c468f9 	strb	r6, [r4, #2297]
  56624c:	e5c468fa 	strb	r6, [r4, #2298]
  566250:	e5c45902 	strb	r5, [r4, #2306]
  566254:	e5c45903 	strb	r5, [r4, #2307]
  566258:	e5847904 	str	r7, [r4, #2308]
  56625c:	e5845908 	str	r5, [r4, #2312]
  566260:	e584590c 	str	r5, [r4, #2316]
  566264:	e5845910 	str	r5, [r4, #2320]
  566268:	e5845914 	str	r5, [r4, #2324]
  56626c:	e5845918 	str	r5, [r4, #2328]
  566270:	e5c4591c 	strb	r5, [r4, #2332]
  566274:	e5c4591d 	strb	r5, [r4, #2333]
  566278:	e5c4591e 	strb	r5, [r4, #2334]
  56627c:	e5c4591f 	strb	r5, [r4, #2335]
  566280:	e5845920 	str	r5, [r4, #2336]
  566284:	e5847924 	str	r7, [r4, #2340]
  566288:	e584b934 	str	fp, [r4, #2356]
  56628c:	e584b938 	str	fp, [r4, #2360]
  566290:	e584b93c 	str	fp, [r4, #2364]
  566294:	e584b940 	str	fp, [r4, #2368]
  566298:	e5845928 	str	r5, [r4, #2344]
  56629c:	e584592c 	str	r5, [r4, #2348]
  5662a0:	e5c45944 	strb	r5, [r4, #2372]
  5662a4:	ebf898ec 	bl	38c65c <_Znwj>
  5662a8:	e1a01006 	mov	r1, r6
  5662ac:	e1a09000 	mov	r9, r0
  5662b0:	ebfd894e 	bl	4c87f0 <_ZN14TransformationC1Eb>
  5662b4:	e1a00009 	mov	r0, r9
  5662b8:	e5849930 	str	r9, [r4, #2352]
  5662bc:	e3a01f4f 	mov	r1, #316	; 0x13c
  5662c0:	ebf995b3 	bl	3cb994 <_ZN11LevelObject11setMetatypeEi>
  5662c4:	eeff7a00 	fconsts	s15, #240
  5662c8:	ee18ca90 	fmrs	ip, s17
  5662cc:	e584b96c 	str	fp, [r4, #2412]
  5662d0:	e584b970 	str	fp, [r4, #2416]
  5662d4:	e1a03006 	mov	r3, r6
  5662d8:	e584b974 	str	fp, [r4, #2420]
  5662dc:	e3002716 	movw	r2, #1814	; 0x716
  5662e0:	e584c978 	str	ip, [r4, #2424]
  5662e4:	e3a00f62 	mov	r0, #392	; 0x188
  5662e8:	e584b98c 	str	fp, [r4, #2444]
  5662ec:	e584b990 	str	fp, [r4, #2448]
  5662f0:	e584b994 	str	fp, [r4, #2452]
  5662f4:	e584b998 	str	fp, [r4, #2456]
  5662f8:	e584b99c 	str	fp, [r4, #2460]
  5662fc:	ee17aa90 	fmrs	sl, s15
  566300:	e584b9a0 	str	fp, [r4, #2464]
  566304:	e584b9a4 	str	fp, [r4, #2468]
  566308:	e584b9a8 	str	fp, [r4, #2472]
  56630c:	e584b9ac 	str	fp, [r4, #2476]
  566310:	e584b9b8 	str	fp, [r4, #2488]
  566314:	e5c45948 	strb	r5, [r4, #2376]
  566318:	e5845960 	str	r5, [r4, #2400]
  56631c:	e5845964 	str	r5, [r4, #2404]
  566320:	e5c4597c 	strb	r5, [r4, #2428]
  566324:	e5c4597d 	strb	r5, [r4, #2429]
  566328:	e5c4597e 	strb	r5, [r4, #2430]
  56632c:	e5c4597f 	strb	r5, [r4, #2431]
  566330:	e5c46980 	strb	r6, [r4, #2432]
  566334:	e5c459b0 	strb	r5, [r4, #2480]
  566338:	e5c459b1 	strb	r5, [r4, #2481]
  56633c:	e5c469b2 	strb	r6, [r4, #2482]
  566340:	e5c459b3 	strb	r5, [r4, #2483]
  566344:	e5c459b4 	strb	r5, [r4, #2484]
  566348:	e5c459b5 	strb	r5, [r4, #2485]
  56634c:	e5c459b6 	strb	r5, [r4, #2486]
  566350:	e5c459b7 	strb	r5, [r4, #2487]
  566354:	e58459bc 	str	r5, [r4, #2492]
  566358:	e58459c0 	str	r5, [r4, #2496]
  56635c:	e58459c4 	str	r5, [r4, #2500]
  566360:	e51f11e0 	ldr	r1, [pc, #-480]	; 566188 <_ZN9CharacterC1Eb+0x41c>
  566364:	e58459c8 	str	r5, [r4, #2504]
  566368:	e584aa00 	str	sl, [r4, #2560]
  56636c:	e3e0a000 	mvn	sl, #0	; 0x0
  566370:	e584ca40 	str	ip, [r4, #2624]
  566374:	e584b9f4 	str	fp, [r4, #2548]
  566378:	e584b9f8 	str	fp, [r4, #2552]
  56637c:	e584b9fc 	str	fp, [r4, #2556]
  566380:	e584ca28 	str	ip, [r4, #2600]
  566384:	e584ca30 	str	ip, [r4, #2608]
  566388:	e3a0cd2a 	mov	ip, #2688	; 0xa80
  56638c:	e584ba3c 	str	fp, [r4, #2620]
  566390:	e58459cc 	str	r5, [r4, #2508]
  566394:	e58459d0 	str	r5, [r4, #2512]
  566398:	e58459d4 	str	r5, [r4, #2516]
  56639c:	e58459d8 	str	r5, [r4, #2520]
  5663a0:	e58459dc 	str	r5, [r4, #2524]
  5663a4:	e58459e0 	str	r5, [r4, #2528]
  5663a8:	e58459e4 	str	r5, [r4, #2532]
  5663ac:	e58459e8 	str	r5, [r4, #2536]
  5663b0:	e58459ec 	str	r5, [r4, #2540]
  5663b4:	e58459f0 	str	r5, [r4, #2544]
  5663b8:	e5c45a04 	strb	r5, [r4, #2564]
  5663bc:	e5c45a05 	strb	r5, [r4, #2565]
  5663c0:	e5c46a06 	strb	r6, [r4, #2566]
  5663c4:	e5c45a07 	strb	r5, [r4, #2567]
  5663c8:	e5c45a08 	strb	r5, [r4, #2568]
  5663cc:	e5845a20 	str	r5, [r4, #2592]
  5663d0:	e5845a48 	str	r5, [r4, #2632]
  5663d4:	e5845a4c 	str	r5, [r4, #2636]
  5663d8:	e5845a50 	str	r5, [r4, #2640]
  5663dc:	e5c45a54 	strb	r5, [r4, #2644]
  5663e0:	e5845a58 	str	r5, [r4, #2648]
  5663e4:	e5c45a64 	strb	r5, [r4, #2660]
  5663e8:	e5c45a65 	strb	r5, [r4, #2661]
  5663ec:	e5845a68 	str	r5, [r4, #2664]
  5663f0:	e5845a6c 	str	r5, [r4, #2668]
  5663f4:	e5c45a70 	strb	r5, [r4, #2672]
  5663f8:	e59db004 	ldr	fp, [sp, #4]
  5663fc:	e79b1001 	ldr	r1, [fp, r1]
  566400:	e3e0b000 	mvn	fp, #0	; 0x0
  566404:	e184a0fc 	strd	sl, [r4, ip]
  566408:	ee18ca10 	fmrs	ip, s16
  56640c:	e2811008 	add	r1, r1, #8	; 0x8
  566410:	e5841a78 	str	r1, [r4, #2680]
  566414:	e51f1290 	ldr	r1, [pc, #-656]	; 56618c <_ZN9CharacterC1Eb+0x420>
  566418:	e584cafc 	str	ip, [r4, #2812]
  56641c:	e584cb00 	str	ip, [r4, #2816]
  566420:	e08f1001 	add	r1, pc, r1
  566424:	e584cb04 	str	ip, [r4, #2820]
  566428:	e5845a88 	str	r5, [r4, #2696]
  56642c:	e5845a8c 	str	r5, [r4, #2700]
  566430:	e5845a90 	str	r5, [r4, #2704]
  566434:	e5845a94 	str	r5, [r4, #2708]
  566438:	e5845a98 	str	r5, [r4, #2712]
  56643c:	e5847aa0 	str	r7, [r4, #2720]
  566440:	e5846aa4 	str	r6, [r4, #2724]
  566444:	e5c45aac 	strb	r5, [r4, #2732]
  566448:	e5c45aad 	strb	r5, [r4, #2733]
  56644c:	e5c45aae 	strb	r5, [r4, #2734]
  566450:	e5c45aaf 	strb	r5, [r4, #2735]
  566454:	e5845ab4 	str	r5, [r4, #2740]
  566458:	e5c45ab8 	strb	r5, [r4, #2744]
  56645c:	e5845abc 	str	r5, [r4, #2748]
  566460:	e5845ac0 	str	r5, [r4, #2752]
  566464:	e5845ac4 	str	r5, [r4, #2756]
  566468:	e5845ac8 	str	r5, [r4, #2760]
  56646c:	e5845acc 	str	r5, [r4, #2764]
  566470:	e5845ad4 	str	r5, [r4, #2772]
  566474:	e5845ad8 	str	r5, [r4, #2776]
  566478:	e5845adc 	str	r5, [r4, #2780]
  56647c:	e5c45af0 	strb	r5, [r4, #2800]
  566480:	e5c45af1 	strb	r5, [r4, #2801]
  566484:	e5c45af2 	strb	r5, [r4, #2802]
  566488:	e5847b08 	str	r7, [r4, #2824]
  56648c:	ebf89786 	bl	38c2ac <_Z11CustomAllocjPKcii>
  566490:	e1a01004 	mov	r1, r4
  566494:	e1a0a000 	mov	sl, r0
  566498:	ebfb9f21 	bl	44e124 <_ZN12AIControllerC1EP11LevelObject>
  56649c:	e28d1038 	add	r1, sp, #56	; 0x38
  5664a0:	e2843d1e 	add	r3, r4, #1920	; 0x780
  5664a4:	ee182a10 	fmrs	r2, s16
  5664a8:	e584a848 	str	sl, [r4, #2120]
  5664ac:	e5c46557 	strb	r6, [r4, #1367]
  5664b0:	e1a00008 	mov	r0, r8
  5664b4:	e5847560 	str	r7, [r4, #1376]
  5664b8:	e2833004 	add	r3, r3, #4	; 0x4
  5664bc:	e5213004 	str	r3, [r1, #-4]!
  5664c0:	e3a03004 	mov	r3, #4	; 0x4
  5664c4:	e5842564 	str	r2, [r4, #1380]
  5664c8:	e584355c 	str	r3, [r4, #1372]
  5664cc:	e5c455b0 	strb	r5, [r4, #1456]
  5664d0:	e5c45554 	strb	r5, [r4, #1364]
  5664d4:	e5c45558 	strb	r5, [r4, #1368]
  5664d8:	e5c45559 	strb	r5, [r4, #1369]
  5664dc:	e58455ac 	str	r5, [r4, #1452]
  5664e0:	e5844428 	str	r4, [r4, #1064]
  5664e4:	eb00bd83 	bl	595af8 <_ZNSt6vectorIPN11LevelObject22AttachedParticleSystemE13GameAllocatorIS2_EE9push_backERKS2_>
  5664e8:	e28d1038 	add	r1, sp, #56	; 0x38
  5664ec:	e2843e79 	add	r3, r4, #1936	; 0x790
  5664f0:	e1a00008 	mov	r0, r8
  5664f4:	e2833004 	add	r3, r3, #4	; 0x4
  5664f8:	e5213008 	str	r3, [r1, #-8]!
  5664fc:	eb00bd7d 	bl	595af8 <_ZNSt6vectorIPN11LevelObject22AttachedParticleSystemE13GameAllocatorIS2_EE9push_backERKS2_>
  566500:	e28d1038 	add	r1, sp, #56	; 0x38
  566504:	e2843e7a 	add	r3, r4, #1952	; 0x7a0
  566508:	e1a00008 	mov	r0, r8
  56650c:	e2833004 	add	r3, r3, #4	; 0x4
  566510:	e521300c 	str	r3, [r1, #-12]!
  566514:	eb00bd77 	bl	595af8 <_ZNSt6vectorIPN11LevelObject22AttachedParticleSystemE13GameAllocatorIS2_EE9push_backERKS2_>
  566518:	e28d1038 	add	r1, sp, #56	; 0x38
  56651c:	e2843e7b 	add	r3, r4, #1968	; 0x7b0
  566520:	e1a00008 	mov	r0, r8
  566524:	e2833004 	add	r3, r3, #4	; 0x4
  566528:	e5213010 	str	r3, [r1, #-16]!
  56652c:	eb00bd71 	bl	595af8 <_ZNSt6vectorIPN11LevelObject22AttachedParticleSystemE13GameAllocatorIS2_EE9push_backERKS2_>
  566530:	e28d1038 	add	r1, sp, #56	; 0x38
  566534:	e2843d1f 	add	r3, r4, #1984	; 0x7c0
  566538:	e1a00008 	mov	r0, r8
  56653c:	e2833004 	add	r3, r3, #4	; 0x4
  566540:	e5213014 	str	r3, [r1, #-20]!
  566544:	eb00bd6b 	bl	595af8 <_ZNSt6vectorIPN11LevelObject22AttachedParticleSystemE13GameAllocatorIS2_EE9push_backERKS2_>
  566548:	e28d1038 	add	r1, sp, #56	; 0x38
  56654c:	e2843e7d 	add	r3, r4, #2000	; 0x7d0
  566550:	e1a00008 	mov	r0, r8
  566554:	e2833004 	add	r3, r3, #4	; 0x4
  566558:	e5213018 	str	r3, [r1, #-24]!
  56655c:	eb00bd65 	bl	595af8 <_ZNSt6vectorIPN11LevelObject22AttachedParticleSystemE13GameAllocatorIS2_EE9push_backERKS2_>
  566560:	e28d1038 	add	r1, sp, #56	; 0x38
  566564:	e2843e7e 	add	r3, r4, #2016	; 0x7e0
  566568:	e1a00008 	mov	r0, r8
  56656c:	e2833004 	add	r3, r3, #4	; 0x4
  566570:	e521301c 	str	r3, [r1, #-28]!
  566574:	eb00bd5f 	bl	595af8 <_ZNSt6vectorIPN11LevelObject22AttachedParticleSystemE13GameAllocatorIS2_EE9push_backERKS2_>
  566578:	e28d1038 	add	r1, sp, #56	; 0x38
  56657c:	e2843e7f 	add	r3, r4, #2032	; 0x7f0
  566580:	e1a00008 	mov	r0, r8
  566584:	e2833004 	add	r3, r3, #4	; 0x4
  566588:	e5213020 	str	r3, [r1, #-32]!
  56658c:	eb00bd59 	bl	595af8 <_ZNSt6vectorIPN11LevelObject22AttachedParticleSystemE13GameAllocatorIS2_EE9push_backERKS2_>
  566590:	e28d1038 	add	r1, sp, #56	; 0x38
  566594:	e2843b02 	add	r3, r4, #2048	; 0x800
  566598:	e1a00008 	mov	r0, r8
  56659c:	e2833004 	add	r3, r3, #4	; 0x4
  5665a0:	e5213024 	str	r3, [r1, #-36]!
  5665a4:	eb00bd53 	bl	595af8 <_ZNSt6vectorIPN11LevelObject22AttachedParticleSystemE13GameAllocatorIS2_EE9push_backERKS2_>
  5665a8:	e28d1038 	add	r1, sp, #56	; 0x38
  5665ac:	e2843e81 	add	r3, r4, #2064	; 0x810
  5665b0:	e1a00008 	mov	r0, r8
  5665b4:	e2833004 	add	r3, r3, #4	; 0x4
  5665b8:	e5213028 	str	r3, [r1, #-40]!
  5665bc:	eb00bd4d 	bl	595af8 <_ZNSt6vectorIPN11LevelObject22AttachedParticleSystemE13GameAllocatorIS2_EE9push_backERKS2_>
  5665c0:	e28d1038 	add	r1, sp, #56	; 0x38
  5665c4:	e2843e82 	add	r3, r4, #2080	; 0x820
  5665c8:	e1a00008 	mov	r0, r8
  5665cc:	e2833004 	add	r3, r3, #4	; 0x4
  5665d0:	e521302c 	str	r3, [r1, #-44]!
  5665d4:	eb00bd47 	bl	595af8 <_ZNSt6vectorIPN11LevelObject22AttachedParticleSystemE13GameAllocatorIS2_EE9push_backERKS2_>
  5665d8:	e1a00004 	mov	r0, r4
  5665dc:	e28dd03c 	add	sp, sp, #60	; 0x3c
  5665e0:	ecbd8b02 	vldmia	sp!, {d8}
  5665e4:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
