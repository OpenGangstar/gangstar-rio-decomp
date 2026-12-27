/* _ZN8AirplaneC1Eb
 * Airplane::Airplane(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12146
 * Address: 0x004cfb8c  Size: 0x188
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Airplane; source candidate from embedded path
 * Source file candidate: Airplane.cpp
 * Section: .text
 * Alias symbol indices: 12146
 * Status: analysis listing
 */

004cfb8c <_ZN8AirplaneC1Eb>:
  4cfb8c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4cfb90:	e59f516c 	ldr	r5, [pc, #364]	; 4cfd04 <_ZN8AirplaneC1Eb+0x178>
  4cfb94:	e1a04000 	mov	r4, r0
  4cfb98:	eb05288b 	bl	619dcc <_ZN7VehicleC2Eb>
  4cfb9c:	e59f0164 	ldr	r0, [pc, #356]	; 4cfd08 <_ZN8AirplaneC1Eb+0x17c>
  4cfba0:	e08f5005 	add	r5, pc, r5
  4cfba4:	e59f2160 	ldr	r2, [pc, #352]	; 4cfd0c <_ZN8AirplaneC1Eb+0x180>
  4cfba8:	e300c848 	movw	ip, #2120	; 0x848
  4cfbac:	e3e06000 	mvn	r6, #0	; 0x0
  4cfbb0:	e3e07000 	mvn	r7, #0	; 0x0
  4cfbb4:	e7950000 	ldr	r0, [r5, r0]
  4cfbb8:	eddf7a50 	flds	s15, [pc, #320]
  4cfbbc:	e7952002 	ldr	r2, [r5, r2]
  4cfbc0:	e2803f79 	add	r3, r0, #484	; 0x1e4
  4cfbc4:	e5843004 	str	r3, [r4, #4]
  4cfbc8:	e2822008 	add	r2, r2, #8	; 0x8
  4cfbcc:	e5842840 	str	r2, [r4, #2112]
  4cfbd0:	e5842868 	str	r2, [r4, #2152]
  4cfbd4:	e2800008 	add	r0, r0, #8	; 0x8
  4cfbd8:	e18460fc 	strd	r6, [r4, ip]
  4cfbdc:	e3a0ce87 	mov	ip, #2160	; 0x870
  4cfbe0:	e59f1128 	ldr	r1, [pc, #296]	; 4cfd10 <_ZN8AirplaneC1Eb+0x184>
  4cfbe4:	e3a03000 	mov	r3, #0	; 0x0
  4cfbe8:	e18460fc 	strd	r6, [r4, ip]
  4cfbec:	ee17ca90 	fmrs	ip, s15
  4cfbf0:	e5840000 	str	r0, [r4]
  4cfbf4:	e3000898 	movw	r0, #2200	; 0x898
  4cfbf8:	e584c83c 	str	ip, [r4, #2108]
  4cfbfc:	e18460f0 	strd	r6, [r4, r0]
  4cfc00:	e3a00d23 	mov	r0, #2240	; 0x8c0
  4cfc04:	e18460f0 	strd	r6, [r4, r0]
  4cfc08:	e1a00004 	mov	r0, r4
  4cfc0c:	e584c81c 	str	ip, [r4, #2076]
  4cfc10:	e584c820 	str	ip, [r4, #2080]
  4cfc14:	e584c824 	str	ip, [r4, #2084]
  4cfc18:	e584c828 	str	ip, [r4, #2088]
  4cfc1c:	e300c938 	movw	ip, #2360	; 0x938
  4cfc20:	e5843838 	str	r3, [r4, #2104]
  4cfc24:	e5843850 	str	r3, [r4, #2128]
  4cfc28:	e5843854 	str	r3, [r4, #2132]
  4cfc2c:	e5843858 	str	r3, [r4, #2136]
  4cfc30:	e584385c 	str	r3, [r4, #2140]
  4cfc34:	e5843860 	str	r3, [r4, #2144]
  4cfc38:	e5843878 	str	r3, [r4, #2168]
  4cfc3c:	e584387c 	str	r3, [r4, #2172]
  4cfc40:	e5843880 	str	r3, [r4, #2176]
  4cfc44:	e5843884 	str	r3, [r4, #2180]
  4cfc48:	e5843888 	str	r3, [r4, #2184]
  4cfc4c:	e58438a0 	str	r3, [r4, #2208]
  4cfc50:	e58438a4 	str	r3, [r4, #2212]
  4cfc54:	e58438a8 	str	r3, [r4, #2216]
  4cfc58:	e58438ac 	str	r3, [r4, #2220]
  4cfc5c:	e58438b0 	str	r3, [r4, #2224]
  4cfc60:	e5842890 	str	r2, [r4, #2192]
  4cfc64:	e58438c8 	str	r3, [r4, #2248]
  4cfc68:	e58438cc 	str	r3, [r4, #2252]
  4cfc6c:	e18460fc 	strd	r6, [r4, ip]
  4cfc70:	e300c8e8 	movw	ip, #2280	; 0x8e8
  4cfc74:	e7951001 	ldr	r1, [r5, r1]
  4cfc78:	e18460fc 	strd	r6, [r4, ip]
  4cfc7c:	e3a0ce91 	mov	ip, #2320	; 0x910
  4cfc80:	e281100c 	add	r1, r1, #12	; 0xc
  4cfc84:	e18460fc 	strd	r6, [r4, ip]
  4cfc88:	e3a0c001 	mov	ip, #1	; 0x1
  4cfc8c:	e5842930 	str	r2, [r4, #2352]
  4cfc90:	e5c4c958 	strb	ip, [r4, #2392]
  4cfc94:	e5c43962 	strb	r3, [r4, #2402]
  4cfc98:	e5841968 	str	r1, [r4, #2408]
  4cfc9c:	e58438d0 	str	r3, [r4, #2256]
  4cfca0:	e58438d4 	str	r3, [r4, #2260]
  4cfca4:	e58438d8 	str	r3, [r4, #2264]
  4cfca8:	e58428b8 	str	r2, [r4, #2232]
  4cfcac:	e58438f0 	str	r3, [r4, #2288]
  4cfcb0:	e58438f4 	str	r3, [r4, #2292]
  4cfcb4:	e58438f8 	str	r3, [r4, #2296]
  4cfcb8:	e58438fc 	str	r3, [r4, #2300]
  4cfcbc:	e5843900 	str	r3, [r4, #2304]
  4cfcc0:	e58428e0 	str	r2, [r4, #2272]
  4cfcc4:	e5843918 	str	r3, [r4, #2328]
  4cfcc8:	e584391c 	str	r3, [r4, #2332]
  4cfccc:	e5843920 	str	r3, [r4, #2336]
  4cfcd0:	e5843924 	str	r3, [r4, #2340]
  4cfcd4:	e5843928 	str	r3, [r4, #2344]
  4cfcd8:	e5842908 	str	r2, [r4, #2312]
  4cfcdc:	e5843940 	str	r3, [r4, #2368]
  4cfce0:	e5843944 	str	r3, [r4, #2372]
  4cfce4:	e5843948 	str	r3, [r4, #2376]
  4cfce8:	e584394c 	str	r3, [r4, #2380]
  4cfcec:	e5843950 	str	r3, [r4, #2384]
  4cfcf0:	e584395c 	str	r3, [r4, #2396]
  4cfcf4:	e5c43960 	strb	r3, [r4, #2400]
  4cfcf8:	e5841964 	str	r1, [r4, #2404]
  4cfcfc:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4cfd00:	00000000 	.word	0x00000000
  4cfd04:	009b5904 	.word	0x009b5904
  4cfd08:	00003c18 	.word	0x00003c18
  4cfd0c:	00002e28 	.word	0x00002e28
  4cfd10:	000041b8 	.word	0x000041b8
