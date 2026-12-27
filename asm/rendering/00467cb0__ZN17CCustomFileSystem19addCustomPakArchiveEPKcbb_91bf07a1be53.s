/* _ZN17CCustomFileSystem19addCustomPakArchiveEPKcbb
 * CCustomFileSystem::addCustomPakArchive(char const*, bool, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20655
 * Address: 0x00467cb0  Size: 0x21c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomFileSystem; source candidate from embedded path
 * Source file candidate: CCustomFileSystem.cpp
 * Section: .text
 * Alias symbol indices: 20655
 * Status: analysis listing
 */

00467cb0 <_ZN17CCustomFileSystem19addCustomPakArchiveEPKcbb>:
  467cb0:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  467cb4:	e1a04000 	mov	r4, r0
  467cb8:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  467cbc:	e590c000 	ldr	ip, [r0]
  467cc0:	e1a07002 	mov	r7, r2
  467cc4:	e28d0014 	add	r0, sp, #20	; 0x14
  467cc8:	e1a02001 	mov	r2, r1
  467ccc:	e1a01004 	mov	r1, r4
  467cd0:	e1a08003 	mov	r8, r3
  467cd4:	e1a0e00f 	mov	lr, pc
  467cd8:	e59cf00c 	ldr	pc, [ip, #12]
  467cdc:	e59d3014 	ldr	r3, [sp, #20]
  467ce0:	e3530000 	cmp	r3, #0	; 0x0
  467ce4:	0a000074 	beq	467ebc <_ZN17CCustomFileSystem19addCustomPakArchiveEPKcbb+0x20c>
  467ce8:	e28d5018 	add	r5, sp, #24	; 0x18
  467cec:	e2830004 	add	r0, r3, #4	; 0x4
  467cf0:	e3a01001 	mov	r1, #1	; 0x1
  467cf4:	e5253008 	str	r3, [r5, #-8]!
  467cf8:	ebfc7bd0 	bl	386c40 <__aeabi_uwrite8+0x610>
  467cfc:	e59f31c4 	ldr	r3, [pc, #452]	; 467ec8 <_ZN17CCustomFileSystem19addCustomPakArchiveEPKcbb+0x218>
  467d00:	e3a01000 	mov	r1, #0	; 0x0
  467d04:	e3a00030 	mov	r0, #48	; 0x30
  467d08:	e1a02001 	mov	r2, r1
  467d0c:	e08f3003 	add	r3, pc, r3
  467d10:	e3a0c0b6 	mov	ip, #182	; 0xb6
  467d14:	e58dc000 	str	ip, [sp]
  467d18:	ebfc924b 	bl	38c64c <_ZnwjiiPKci>
  467d1c:	e1a01005 	mov	r1, r5
  467d20:	e1a02007 	mov	r2, r7
  467d24:	e1a03008 	mov	r3, r8
  467d28:	e1a06000 	mov	r6, r0
  467d2c:	eb00030e 	bl	46896c <_ZN16CCustomPakReaderC1EN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEbb>
  467d30:	e59d0010 	ldr	r0, [sp, #16]
  467d34:	e3500000 	cmp	r0, #0	; 0x0
  467d38:	0a000000 	beq	467d40 <_ZN17CCustomFileSystem19addCustomPakArchiveEPKcbb+0x90>
  467d3c:	ebfc8626 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  467d40:	e3560000 	cmp	r6, #0	; 0x0
  467d44:	059d0014 	ldreq	r0, [sp, #20]
  467d48:	0a00005c 	beq	467ec0 <_ZN17CCustomFileSystem19addCustomPakArchiveEPKcbb+0x210>
  467d4c:	e5947034 	ldr	r7, [r4, #52]
  467d50:	e5945038 	ldr	r5, [r4, #56]
  467d54:	e1570005 	cmp	r7, r5
  467d58:	1a000050 	bne	467ea0 <_ZN17CCustomFileSystem19addCustomPakArchiveEPKcbb+0x1f0>
  467d5c:	e5948030 	ldr	r8, [r4, #48]
  467d60:	e0688007 	rsb	r8, r8, r7
  467d64:	e1b08148 	asrs	r8, r8, #2
  467d68:	03a03001 	moveq	r3, #1	; 0x1
  467d6c:	0a000042 	beq	467e7c <_ZN17CCustomFileSystem19addCustomPakArchiveEPKcbb+0x1cc>
  467d70:	e1a03088 	lsl	r3, r8, #1
  467d74:	e1530008 	cmp	r3, r8
  467d78:	33e0a003 	mvncc	sl, #3	; 0x3
  467d7c:	2a00003e 	bcs	467e7c <_ZN17CCustomFileSystem19addCustomPakArchiveEPKcbb+0x1cc>
  467d80:	e1a0000a 	mov	r0, sl
  467d84:	e3a01000 	mov	r1, #0	; 0x0
  467d88:	ebfc91c8 	bl	38c4b0 <_Z11GlitchAllocjN6glitch6memory13E_MEMORY_HINTE>
  467d8c:	e1a0b000 	mov	fp, r0
  467d90:	e1a03000 	mov	r3, r0
  467d94:	e2809004 	add	r9, r0, #4	; 0x4
  467d98:	e08b2108 	add	r2, fp, r8, lsl #2
  467d9c:	e3520000 	cmp	r2, #0	; 0x0
  467da0:	178b6108 	strne	r6, [fp, r8, lsl #2]
  467da4:	e5940030 	ldr	r0, [r4, #48]
  467da8:	e1570000 	cmp	r7, r0
  467dac:	0a00000e 	beq	467dec <_ZN17CCustomFileSystem19addCustomPakArchiveEPKcbb+0x13c>
  467db0:	e2801004 	add	r1, r0, #4	; 0x4
  467db4:	e3a02000 	mov	r2, #0	; 0x0
  467db8:	e0615005 	rsb	r5, r1, r5
  467dbc:	e3c55003 	bic	r5, r5, #3	; 0x3
  467dc0:	e2855004 	add	r5, r5, #4	; 0x4
  467dc4:	e08b1002 	add	r1, fp, r2
  467dc8:	e3510000 	cmp	r1, #0	; 0x0
  467dcc:	17901002 	ldrne	r1, [r0, r2]
  467dd0:	178b1002 	strne	r1, [fp, r2]
  467dd4:	e2822004 	add	r2, r2, #4	; 0x4
  467dd8:	e1520005 	cmp	r2, r5
  467ddc:	1afffff8 	bne	467dc4 <_ZN17CCustomFileSystem19addCustomPakArchiveEPKcbb+0x114>
  467de0:	e08b9002 	add	r9, fp, r2
  467de4:	e0805002 	add	r5, r0, r2
  467de8:	e2899004 	add	r9, r9, #4	; 0x4
  467dec:	e5941034 	ldr	r1, [r4, #52]
  467df0:	e1550001 	cmp	r5, r1
  467df4:	0a00000c 	beq	467e2c <_ZN17CCustomFileSystem19addCustomPakArchiveEPKcbb+0x17c>
  467df8:	e2850004 	add	r0, r5, #4	; 0x4
  467dfc:	e3a02000 	mov	r2, #0	; 0x0
  467e00:	e0600001 	rsb	r0, r0, r1
  467e04:	e3c00003 	bic	r0, r0, #3	; 0x3
  467e08:	e2800004 	add	r0, r0, #4	; 0x4
  467e0c:	e0891002 	add	r1, r9, r2
  467e10:	e3510000 	cmp	r1, #0	; 0x0
  467e14:	17951002 	ldrne	r1, [r5, r2]
  467e18:	17891002 	strne	r1, [r9, r2]
  467e1c:	e2822004 	add	r2, r2, #4	; 0x4
  467e20:	e1520000 	cmp	r2, r0
  467e24:	1afffff8 	bne	467e0c <_ZN17CCustomFileSystem19addCustomPakArchiveEPKcbb+0x15c>
  467e28:	e0899002 	add	r9, r9, r2
  467e2c:	e5940030 	ldr	r0, [r4, #48]
  467e30:	e3500000 	cmp	r0, #0	; 0x0
  467e34:	0a000002 	beq	467e44 <_ZN17CCustomFileSystem19addCustomPakArchiveEPKcbb+0x194>
  467e38:	e58d300c 	str	r3, [sp, #12]
  467e3c:	ebfc91ae 	bl	38c4fc <_Z10GlitchFreePv>
  467e40:	e59d300c 	ldr	r3, [sp, #12]
  467e44:	e08ba00a 	add	sl, fp, sl
  467e48:	e584b030 	str	fp, [r4, #48]
  467e4c:	e584a038 	str	sl, [r4, #56]
  467e50:	e5849034 	str	r9, [r4, #52]
  467e54:	e0639009 	rsb	r9, r3, r9
  467e58:	e59d0014 	ldr	r0, [sp, #20]
  467e5c:	e1a09149 	asr	r9, r9, #2
  467e60:	e2499001 	sub	r9, r9, #1	; 0x1
  467e64:	e3500000 	cmp	r0, #0	; 0x0
  467e68:	0a000000 	beq	467e70 <_ZN17CCustomFileSystem19addCustomPakArchiveEPKcbb+0x1c0>
  467e6c:	ebfc85da 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  467e70:	e1a00009 	mov	r0, r9
  467e74:	e28dd01c 	add	sp, sp, #28	; 0x1c
  467e78:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  467e7c:	e3e02103 	mvn	r2, #-1073741824	; 0xc0000000
  467e80:	e1530002 	cmp	r3, r2
  467e84:	21a03002 	movcs	r3, r2
  467e88:	e3530000 	cmp	r3, #0	; 0x0
  467e8c:	e1a0a103 	lsl	sl, r3, #2
  467e90:	03a09004 	moveq	r9, #4	; 0x4
  467e94:	01a0b003 	moveq	fp, r3
  467e98:	0affffbe 	beq	467d98 <_ZN17CCustomFileSystem19addCustomPakArchiveEPKcbb+0xe8>
  467e9c:	eaffffb7 	b	467d80 <_ZN17CCustomFileSystem19addCustomPakArchiveEPKcbb+0xd0>
  467ea0:	e3570000 	cmp	r7, #0	; 0x0
  467ea4:	15876000 	strne	r6, [r7]
  467ea8:	e5943030 	ldr	r3, [r4, #48]
  467eac:	15947034 	ldrne	r7, [r4, #52]
  467eb0:	e2879004 	add	r9, r7, #4	; 0x4
  467eb4:	e5849034 	str	r9, [r4, #52]
  467eb8:	eaffffe5 	b	467e54 <_ZN17CCustomFileSystem19addCustomPakArchiveEPKcbb+0x1a4>
  467ebc:	e1a00003 	mov	r0, r3
  467ec0:	e3e09000 	mvn	r9, #0	; 0x0
  467ec4:	eaffffe6 	b	467e64 <_ZN17CCustomFileSystem19addCustomPakArchiveEPKcbb+0x1b4>
  467ec8:	008cfef0 	.word	0x008cfef0
