/* _ZN16CCustomIrrFactor18createSceneManagerERKN5boost13intrusive_ptrIN6glitch5video12IVideoDriverEEERKNS1_INS2_2io11IFileSystemEEERKNS1_INS2_3gui14ICursorControlEEERKNS1_INSD_15IGUIEnvironmentEEE
 * CCustomIrrFactor::createSceneManager(boost::intrusive_ptr<glitch::video::IVideoDriver> const&, boost::intrusive_ptr<glitch::io::IFileSystem> const&, boost::intrusive_ptr<glitch::gui::ICursorControl> const&, boost::intrusive_ptr<glitch::gui::IGUIEnvironment> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35856
 * Address: 0x00467f74  Size: 0x98
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomIrrFactor
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35856
 * Status: analysis listing
 */

00467f74 <_ZN16CCustomIrrFactor18createSceneManagerERKN5boost13intrusive_ptrIN6glitch5video12IVideoDriverEEERKNS1_INS2_2io11IFileSystemEEERKNS1_INS2_3gui14ICursorControlEEERKNS1_INSD_15IGUIEnvironmentEEE>:
  467f74:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  467f78:	e59f1088 	ldr	r1, [pc, #136]	; 468008 <_ZN16CCustomIrrFactor18createSceneManagerERKN5boost13intrusive_ptrIN6glitch5video12IVideoDriverEEERKNS1_INS2_2io11IFileSystemEEERKNS1_INS2_3gui14ICursorControlEEERKNS1_INSD_15IGUIEnvironmentEEE+0x94>
  467f7c:	e24dd010 	sub	sp, sp, #16	; 0x10
  467f80:	e1a06000 	mov	r6, r0
  467f84:	e28d5010 	add	r5, sp, #16	; 0x10
  467f88:	e1a07002 	mov	r7, r2
  467f8c:	e1a08003 	mov	r8, r3
  467f90:	e08f1001 	add	r1, pc, r1
  467f94:	e3a02013 	mov	r2, #19	; 0x13
  467f98:	e3a03001 	mov	r3, #1	; 0x1
  467f9c:	e3a00f5e 	mov	r0, #376	; 0x178
  467fa0:	e3a0c000 	mov	ip, #0	; 0x0
  467fa4:	e525c004 	str	ip, [r5, #-4]!
  467fa8:	ebfc90bf 	bl	38c2ac <_Z11CustomAllocjPKcii>
  467fac:	e59dc02c 	ldr	ip, [sp, #44]
  467fb0:	e1a01007 	mov	r1, r7
  467fb4:	e1a02008 	mov	r2, r8
  467fb8:	e59d3028 	ldr	r3, [sp, #40]
  467fbc:	e88d1020 	stm	sp, {r5, ip}
  467fc0:	e1a04000 	mov	r4, r0
  467fc4:	eb000947 	bl	46a4e8 <_ZN19CCustomSceneManagerC1ERKN5boost13intrusive_ptrIN6glitch5video12IVideoDriverEEERKNS1_INS2_2io11IFileSystemEEERKNS1_INS2_3gui14ICursorControlEEERKNS1_INS2_5scene10IMeshCacheEEERKNS1_INSD_15IGUIEnvironmentEEE>
  467fc8:	e3540000 	cmp	r4, #0	; 0x0
  467fcc:	e5864000 	str	r4, [r6]
  467fd0:	0a000005 	beq	467fec <_ZN16CCustomIrrFactor18createSceneManagerERKN5boost13intrusive_ptrIN6glitch5video12IVideoDriverEEERKNS1_INS2_2io11IFileSystemEEERKNS1_INS2_3gui14ICursorControlEEERKNS1_INSD_15IGUIEnvironmentEEE+0x78>
  467fd4:	e5943000 	ldr	r3, [r4]
  467fd8:	e3a01001 	mov	r1, #1	; 0x1
  467fdc:	e5130010 	ldr	r0, [r3, #-16]
  467fe0:	e2800004 	add	r0, r0, #4	; 0x4
  467fe4:	e0840000 	add	r0, r4, r0
  467fe8:	ebfc7b14 	bl	386c40 <__aeabi_uwrite8+0x610>
  467fec:	e59d000c 	ldr	r0, [sp, #12]
  467ff0:	e3500000 	cmp	r0, #0	; 0x0
  467ff4:	0a000000 	beq	467ffc <_ZN16CCustomIrrFactor18createSceneManagerERKN5boost13intrusive_ptrIN6glitch5video12IVideoDriverEEERKNS1_INS2_2io11IFileSystemEEERKNS1_INS2_3gui14ICursorControlEEERKNS1_INSD_15IGUIEnvironmentEEE+0x88>
  467ff8:	ebfc8577 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  467ffc:	e1a00006 	mov	r0, r6
  468000:	e28dd010 	add	sp, sp, #16	; 0x10
  468004:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  468008:	008cfccc 	.word	0x008cfccc
