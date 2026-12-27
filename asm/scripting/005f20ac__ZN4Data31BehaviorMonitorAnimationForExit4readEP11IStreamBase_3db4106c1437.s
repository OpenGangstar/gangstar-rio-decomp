/* _ZN4Data31BehaviorMonitorAnimationForExit4readEP11IStreamBase
 * Data::BehaviorMonitorAnimationForExit::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29627
 * Address: 0x005f20ac  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::BehaviorMonitorAnimationForExit
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29627
 * Status: analysis listing
 */

005f20ac <_ZN4Data31BehaviorMonitorAnimationForExit4readEP11IStreamBase>:
  5f20ac:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f20b0:	e2807004 	add	r7, r0, #4	; 0x4
  5f20b4:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f20b8:	e1a04001 	mov	r4, r1
  5f20bc:	e1a05000 	mov	r5, r0
  5f20c0:	e591c000 	ldr	ip, [r1]
  5f20c4:	e3a02004 	mov	r2, #4	; 0x4
  5f20c8:	e3a03000 	mov	r3, #0	; 0x0
  5f20cc:	e1a00001 	mov	r0, r1
  5f20d0:	e1a01007 	mov	r1, r7
  5f20d4:	e1a0e00f 	mov	lr, pc
  5f20d8:	e59cf014 	ldr	pc, [ip, #20]
  5f20dc:	e2856008 	add	r6, r5, #8	; 0x8
  5f20e0:	e1a00007 	mov	r0, r7
  5f20e4:	e28d7004 	add	r7, sp, #4	; 0x4
  5f20e8:	ebfd57b6 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f20ec:	e594c000 	ldr	ip, [r4]
  5f20f0:	e3a02004 	mov	r2, #4	; 0x4
  5f20f4:	e3a03000 	mov	r3, #0	; 0x0
  5f20f8:	e1a00004 	mov	r0, r4
  5f20fc:	e1a01006 	mov	r1, r6
  5f2100:	e1a0e00f 	mov	lr, pc
  5f2104:	e59cf014 	ldr	pc, [ip, #20]
  5f2108:	e1a00006 	mov	r0, r6
  5f210c:	ebfd57ad 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f2110:	e594c000 	ldr	ip, [r4]
  5f2114:	e3a02004 	mov	r2, #4	; 0x4
  5f2118:	e3a03000 	mov	r3, #0	; 0x0
  5f211c:	e1a00004 	mov	r0, r4
  5f2120:	e1a01007 	mov	r1, r7
  5f2124:	e1a0e00f 	mov	lr, pc
  5f2128:	e59cf014 	ldr	pc, [ip, #20]
  5f212c:	e285600c 	add	r6, r5, #12	; 0xc
  5f2130:	e1a00007 	mov	r0, r7
  5f2134:	eb009019 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f2138:	e59d1004 	ldr	r1, [sp, #4]
  5f213c:	e1a00006 	mov	r0, r6
  5f2140:	ebfd59f8 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f2144:	e1a00006 	mov	r0, r6
  5f2148:	eb009765 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f214c:	e59d2004 	ldr	r2, [sp, #4]
  5f2150:	e3a03000 	mov	r3, #0	; 0x0
  5f2154:	e1a01000 	mov	r1, r0
  5f2158:	e1a00004 	mov	r0, r4
  5f215c:	ebf674af 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f2160:	e1a00004 	mov	r0, r4
  5f2164:	e2851010 	add	r1, r5, #16	; 0x10
  5f2168:	e594c000 	ldr	ip, [r4]
  5f216c:	e3a02001 	mov	r2, #1	; 0x1
  5f2170:	e3a03000 	mov	r3, #0	; 0x0
  5f2174:	e1a0e00f 	mov	lr, pc
  5f2178:	e59cf014 	ldr	pc, [ip, #20]
  5f217c:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f2180:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
