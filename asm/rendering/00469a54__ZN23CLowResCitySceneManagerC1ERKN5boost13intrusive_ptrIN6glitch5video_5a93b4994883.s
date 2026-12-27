/* _ZN23CLowResCitySceneManagerC1ERKN5boost13intrusive_ptrIN6glitch5video12IVideoDriverEEERKNS1_INS2_2io11IFileSystemEEERKNS1_INS2_3gui14ICursorControlEEERKNS1_INS2_5scene10IMeshCacheEEERKNS1_INSD_15IGUIEnvironmentEEE
 * CLowResCitySceneManager::CLowResCitySceneManager(boost::intrusive_ptr<glitch::video::IVideoDriver> const&, boost::intrusive_ptr<glitch::io::IFileSystem> const&, boost::intrusive_ptr<glitch::gui::ICursorControl> const&, boost::intrusive_ptr<glitch::scene::IMeshCache> const&, boost::intrusive_ptr<glitch::gui::IGUIEnvironment> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3792
 * Address: 0x00469a54  Size: 0xd0
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CLowResCitySceneManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3792
 * Status: analysis listing
 */

00469a54 <_ZN23CLowResCitySceneManagerC1ERKN5boost13intrusive_ptrIN6glitch5video12IVideoDriverEEERKNS1_INS2_2io11IFileSystemEEERKNS1_INS2_3gui14ICursorControlEEERKNS1_INS2_5scene10IMeshCacheEEERKNS1_INSD_15IGUIEnvironmentEEE>:
  469a54:	e280cf61 	add	ip, r0, #388	; 0x184
  469a58:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  469a5c:	e59f50b0 	ldr	r5, [pc, #176]	; 469b14 <_ZN23CLowResCitySceneManagerC1ERKN5boost13intrusive_ptrIN6glitch5video12IVideoDriverEEERKNS1_INS2_2io11IFileSystemEEERKNS1_INS2_3gui14ICursorControlEEERKNS1_INS2_5scene10IMeshCacheEEERKNS1_INSD_15IGUIEnvironmentEEE+0xc0>
  469a60:	e3a06000 	mov	r6, #0	; 0x0
  469a64:	e58c6004 	str	r6, [ip, #4]
  469a68:	e59fc0a8 	ldr	ip, [pc, #168]	; 469b18 <_ZN23CLowResCitySceneManagerC1ERKN5boost13intrusive_ptrIN6glitch5video12IVideoDriverEEERKNS1_INS2_2io11IFileSystemEEERKNS1_INS2_3gui14ICursorControlEEERKNS1_INS2_5scene10IMeshCacheEEERKNS1_INSD_15IGUIEnvironmentEEE+0xc4>
  469a6c:	e08f5005 	add	r5, pc, r5
  469a70:	e59fe0a4 	ldr	lr, [pc, #164]	; 469b1c <_ZN23CLowResCitySceneManagerC1ERKN5boost13intrusive_ptrIN6glitch5video12IVideoDriverEEERKNS1_INS2_2io11IFileSystemEEERKNS1_INS2_3gui14ICursorControlEEERKNS1_INS2_5scene10IMeshCacheEEERKNS1_INSD_15IGUIEnvironmentEEE+0xc8>
  469a74:	e1a08001 	mov	r8, r1
  469a78:	e24dd010 	sub	sp, sp, #16	; 0x10
  469a7c:	e2809d06 	add	r9, r0, #384	; 0x180
  469a80:	e795c00c 	ldr	ip, [r5, ip]
  469a84:	e1a0a002 	mov	sl, r2
  469a88:	e795e00e 	ldr	lr, [r5, lr]
  469a8c:	e1a02008 	mov	r2, r8
  469a90:	e28c1004 	add	r1, ip, #4	; 0x4
  469a94:	e1a04000 	mov	r4, r0
  469a98:	e59c7024 	ldr	r7, [ip, #36]
  469a9c:	e28ee008 	add	lr, lr, #8	; 0x8
  469aa0:	e59cc028 	ldr	ip, [ip, #40]
  469aa4:	e580e184 	str	lr, [r0, #388]
  469aa8:	e5807180 	str	r7, [r0, #384]
  469aac:	e517e00c 	ldr	lr, [r7, #-12]
  469ab0:	e58d3000 	str	r3, [sp]
  469ab4:	e1a0300a 	mov	r3, sl
  469ab8:	e789c00e 	str	ip, [r9, lr]
  469abc:	e59dc030 	ldr	ip, [sp, #48]
  469ac0:	e58dc004 	str	ip, [sp, #4]
  469ac4:	e59dc034 	ldr	ip, [sp, #52]
  469ac8:	e58dc008 	str	ip, [sp, #8]
  469acc:	eb000240 	bl	46a3d4 <_ZN19CCustomSceneManagerC2ERKN5boost13intrusive_ptrIN6glitch5video12IVideoDriverEEERKNS1_INS2_2io11IFileSystemEEERKNS1_INS2_3gui14ICursorControlEEERKNS1_INS2_5scene10IMeshCacheEEERKNS1_INSD_15IGUIEnvironmentEEE>
  469ad0:	e59f3048 	ldr	r3, [pc, #72]	; 469b20 <_ZN23CLowResCitySceneManagerC1ERKN5boost13intrusive_ptrIN6glitch5video12IVideoDriverEEERKNS1_INS2_2io11IFileSystemEEERKNS1_INS2_3gui14ICursorControlEEERKNS1_INS2_5scene10IMeshCacheEEERKNS1_INSD_15IGUIEnvironmentEEE+0xcc>
  469ad4:	eddf7a0d 	flds	s15, [pc, #52]
  469ad8:	e1a00004 	mov	r0, r4
  469adc:	e5846178 	str	r6, [r4, #376]
  469ae0:	edc47a5f 	fsts	s15, [r4, #380]
  469ae4:	e5846170 	str	r6, [r4, #368]
  469ae8:	e7953003 	ldr	r3, [r5, r3]
  469aec:	e5846174 	str	r6, [r4, #372]
  469af0:	e28320bc 	add	r2, r3, #188	; 0xbc
  469af4:	e5842184 	str	r2, [r4, #388]
  469af8:	e2832010 	add	r2, r3, #16	; 0x10
  469afc:	e283309c 	add	r3, r3, #156	; 0x9c
  469b00:	e5842000 	str	r2, [r4]
  469b04:	e5843180 	str	r3, [r4, #384]
  469b08:	e28dd010 	add	sp, sp, #16	; 0x10
  469b0c:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  469b10:	469c4000 	.word	0x469c4000
  469b14:	00a1ba38 	.word	0x00a1ba38
  469b18:	00004778 	.word	0x00004778
  469b1c:	00002b58 	.word	0x00002b58
  469b20:	00002aa8 	.word	0x00002aa8
