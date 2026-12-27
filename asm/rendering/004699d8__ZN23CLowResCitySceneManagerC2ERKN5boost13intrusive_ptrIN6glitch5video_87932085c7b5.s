/* _ZN23CLowResCitySceneManagerC2ERKN5boost13intrusive_ptrIN6glitch5video12IVideoDriverEEERKNS1_INS2_2io11IFileSystemEEERKNS1_INS2_3gui14ICursorControlEEERKNS1_INS2_5scene10IMeshCacheEEERKNS1_INSD_15IGUIEnvironmentEEE
 * CLowResCitySceneManager::CLowResCitySceneManager(boost::intrusive_ptr<glitch::video::IVideoDriver> const&, boost::intrusive_ptr<glitch::io::IFileSystem> const&, boost::intrusive_ptr<glitch::gui::ICursorControl> const&, boost::intrusive_ptr<glitch::scene::IMeshCache> const&, boost::intrusive_ptr<glitch::gui::IGUIEnvironment> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19740
 * Address: 0x004699d8  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CLowResCitySceneManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19740
 * Status: analysis listing
 */

004699d8 <_ZN23CLowResCitySceneManagerC2ERKN5boost13intrusive_ptrIN6glitch5video12IVideoDriverEEERKNS1_INS2_2io11IFileSystemEEERKNS1_INS2_3gui14ICursorControlEEERKNS1_INS2_5scene10IMeshCacheEEERKNS1_INSD_15IGUIEnvironmentEEE>:
  4699d8:	e92d4030 	push	{r4, r5, lr}
  4699dc:	e24dd014 	sub	sp, sp, #20	; 0x14
  4699e0:	e1a05001 	mov	r5, r1
  4699e4:	e2811004 	add	r1, r1, #4	; 0x4
  4699e8:	e59dc020 	ldr	ip, [sp, #32]
  4699ec:	e1a04000 	mov	r4, r0
  4699f0:	e58dc000 	str	ip, [sp]
  4699f4:	e59dc024 	ldr	ip, [sp, #36]
  4699f8:	e58dc004 	str	ip, [sp, #4]
  4699fc:	e59dc028 	ldr	ip, [sp, #40]
  469a00:	e58dc008 	str	ip, [sp, #8]
  469a04:	eb000272 	bl	46a3d4 <_ZN19CCustomSceneManagerC2ERKN5boost13intrusive_ptrIN6glitch5video12IVideoDriverEEERKNS1_INS2_2io11IFileSystemEEERKNS1_INS2_3gui14ICursorControlEEERKNS1_INS2_5scene10IMeshCacheEEERKNS1_INSD_15IGUIEnvironmentEEE>
  469a08:	e5952000 	ldr	r2, [r5]
  469a0c:	e3a03000 	mov	r3, #0	; 0x0
  469a10:	eddf7a0e 	flds	s15, [pc, #56]
  469a14:	e1a00004 	mov	r0, r4
  469a18:	e5842000 	str	r2, [r4]
  469a1c:	e512200c 	ldr	r2, [r2, #-12]
  469a20:	e595101c 	ldr	r1, [r5, #28]
  469a24:	e7841002 	str	r1, [r4, r2]
  469a28:	e5942000 	ldr	r2, [r4]
  469a2c:	e5951020 	ldr	r1, [r5, #32]
  469a30:	e5122010 	ldr	r2, [r2, #-16]
  469a34:	e7841002 	str	r1, [r4, r2]
  469a38:	edc47a5f 	fsts	s15, [r4, #380]
  469a3c:	e5843178 	str	r3, [r4, #376]
  469a40:	e5843170 	str	r3, [r4, #368]
  469a44:	e5843174 	str	r3, [r4, #372]
  469a48:	e28dd014 	add	sp, sp, #20	; 0x14
  469a4c:	e8bd8030 	pop	{r4, r5, pc}
  469a50:	469c4000 	.word	0x469c4000
