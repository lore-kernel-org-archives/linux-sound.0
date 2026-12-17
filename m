Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797498426;
	b=Owi3E0xDmFCWRPMn06BkYPELHX6kE+/ZRFbm83QLncysBI5kB0J58aipbrGVzX9YTEzD
	 qL1P1cY6usZCY8ISfvJItJNUnNDwI1d1XGLbO70p7s8nVH2HvdnNaXy1drUiXW0U9Ab1T
	 lIbMjY8t33nOq+jT4u6iGB8XCSkGZqJBHb8g6hjsLsuT8PRe6g30ysM5g3flOmr04L17+
	 UEA4k7Xkk1zP2I+uJwsPJp4+uUHg5ZWrwoQ8GG45JQnOnRKmdGQnvzGBBGKQQT1HLvZUm
	 nhVpakO1ufbsdimmd+VMmihrA+ywO7M15sTVyJr8FPF6ICU4VKQIJOcr4TslEaq/k1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498426;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 User-Agent:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id:X-Rspamd-Action:X-Spam-Flag:X-Rspamd-Server:
	 X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=4kQz48wJlgEMvOuXV5I0cBWLpgfiDe1YcS96PxZfbSc=;
	b=Qcs1qiXlR/HPhBj0Pfv5Ox95mXTnM83KC/V8Ka155Je0LD1vVD/M1Jw4MGZk9b9xd5pj
	 l8d/qUucdGnFbiKY7Xe7uT+lGZUj878oCAQaeYC1aYIIez1Iw58/dSZwz5lVwIEL5nn0n
	 M0t71TwO6z6lYk7Htj3+kPYk6VqYnt4TYwSIyFwc2QAmmwrwWn3kabJGqnCtvVrsYDQgb
	 2rF0itCjsOPnQZkzR+sDaUPv7TSYgVf6p7rCp6oURleGrxvvraaAFrug0HfIfFhHI4vec
	 JriGpdyrdf57D4CmLUpWen1O6j0C/Iu913oDcjFNzrzb0xsOTn/2mEE+5p6jbCdhemg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=dE27tVg2;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=H1IXfNjw;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=dE27tVg2;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=H1IXfNjw;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 434CF606A329;
	Thu, 17 Dec 2026 09:07:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 434CF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=dE27tVg2;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=H1IXfNjw;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=dE27tVg2;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=H1IXfNjw
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id EF15221ED3;
	Thu, 17 Dec 2026 09:07:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797498422; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=4kQz48wJlgEMvOuXV5I0cBWLpgfiDe1YcS96PxZfbSc=;
	b=dE27tVg2NBjEP3TAuu2+5KxQhCYjeF9yfQ3kbF0cQ3XVhMT2a+hC1bDOTEVy0RWohfqygt
	4Z1F1ChE05pXeqg0RY9mhNWmdBNmc83UVJ/kn6nljNWXloFP6wpxYE5ECT9APFvASXCby+
	Td8oNQ1icBCQI3vbvDdCB4DFpCUhWrM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797498422;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=4kQz48wJlgEMvOuXV5I0cBWLpgfiDe1YcS96PxZfbSc=;
	b=H1IXfNjwSlQGJC+M251I65p3DK4wz104H2NzINpfc8fdpAJFjJH1QpWZS09m2x2Pw28Qu6
	8p52poluGyY4kQAA==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=dE27tVg2;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=H1IXfNjw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797498422; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=4kQz48wJlgEMvOuXV5I0cBWLpgfiDe1YcS96PxZfbSc=;
	b=dE27tVg2NBjEP3TAuu2+5KxQhCYjeF9yfQ3kbF0cQ3XVhMT2a+hC1bDOTEVy0RWohfqygt
	4Z1F1ChE05pXeqg0RY9mhNWmdBNmc83UVJ/kn6nljNWXloFP6wpxYE5ECT9APFvASXCby+
	Td8oNQ1icBCQI3vbvDdCB4DFpCUhWrM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797498422;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=4kQz48wJlgEMvOuXV5I0cBWLpgfiDe1YcS96PxZfbSc=;
	b=H1IXfNjwSlQGJC+M251I65p3DK4wz104H2NzINpfc8fdpAJFjJH1QpWZS09m2x2Pw28Qu6
	8p52poluGyY4kQAA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 55DA213408;
	Thu, 17 Dec 2026 09:07:01 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id Ukl7EjWmI2vvRgAAD6G6ig
	(envelope-from <tiwai@suse.de>); Thu, 17 Dec 2026 09:07:01 +0000
Date: Thu, 17 Dec 2026 10:07:01 +0100
Message-ID: <87ld5oz362.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>,
 Linux Sound Mailing List <linux-sound@vger.kernel.org>, Linux Kernel
 Mailing List <linux-kernel@vger.kernel.org>
Subject: [GIT PULL] sound updates for 7.5-rc1
User-Agent: Wanderlust/2.15.9 (Almost Unreal) Emacs/30.2 Mule/6.0
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0 (generated by SEMI-EPG 1.14.7 - "Harue")
Content-Type: text/plain; charset=ISO-8859-2
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: EF15221ED3
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-13.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	DWL_DNSWL_LOW(-1.00)[suse.de:dkim];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RCVD_TLS_ALL(0.00)[];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	MIME_TRACE(0.00)[0:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[kernel.org,gmail.com,vger.kernel.org];
	RCPT_COUNT_FIVE(0.00)[5];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.de:dkim];
	TO_DN_ALL(0.00)[];
	DKIM_TRACE(0.00)[suse.de:+]
X-Spam-Level: 
X-Spam-Score: -13.51

Linus,

please pull sound updates for v7.5-rc1 from:

  git://git.kernel.org/pub/scm/linux/kernel/git/tiwai/sound.git tags/sound-7.5-rc1

The topmost commit is e98de5351ed1f153c653cd434b09554201607764

----------------------------------------------------------------

sound updates for 7.5-rc1

Unsurprisingly, we've received quite lots of fixes and updates at this
time: as usual, the vast majority of changes are in ASoC with numerous
new platform drivers, codecs, and continued core refactoring, while
ALSA core and driver areas received notable hardening, race condition
fixes, and device quirks.

Here are the highlights:

* ALSA core:
- PCM: Constrain period_bytes to integer, prevent opening disconnected
  PCMs, protect buffer access gate across read/write ioctls, and fix
  device leak on partial registration failure
- Core: Device type validation for dynamic minors, card index
  validation in lookup helpers, and file tracking for minors
- Control & Jack: New snd_pcm_add_named_chmap_ctls() API for custom
  control names, numeric field parsing fix, LED mode access sync,
  vmaster follower error propagation/rollback/retry, and jack cleanup
  fixes
- Timer, Sequencer & UMP: Re-evaluate timer read unit size after
  sleeping, atomic UMP client name change event, queue teardown race
  fixes, and extensive UMP / MIDI 2.0 conversion fixes (Note On/Off
  velocity, soft Note On, RPN/NRPN handling, and bank LSB in program
  changes)
- OSS emulation: Comprehensive concurrency serialization and hardening
  in PCM OSS (locking around sync, temporary unlocking during
  readv/writev, mmap restrictions and access checks), plus dmasound
  and mixer fixes
- Compress-offload: Fix task resource leak on copy_to_user() failure
- DMAEngine: Check DMA submission errors

* ASoC core:
- Continued componentization works for snd_soc_card_*() helpers
- Migrate remaining codecs to the standard set_jack() callback
- Fix volume limit calculation for SX controls in
  snd_soc_limit_volume()
- SDCA improvements: PDM data-port terminal support, companion
  amplifier preparation, and FunctionExtension ID/version handling
- Fix DAI phandle reference leaks and component re-probe issues

* ASoC SOF & platforms:
- SOF: Fix S4 resume with ASP carveout firmware loading on AMD ACP7x,
  control volume/switch range validation, and IPC4 bytes control
  restore/replay fixes
- Intel: HDMI-In DAI link support in skl_hda_dsp_generic, jack
  detection cleanup on exit in BYT/CHT machine drivers
- AMD: ACP7.B and ACP7.F SoundWire machine driver and configs,
  internal mic enablement on ASUS Zenbook 14 UM3406GA
- Qualcomm: LPASS macro codec v4.0 support for Shikra and Hawi
  (including SoundWire microphone capture and adaptive filters),
  Glymur LPASS macro, SM8350/SM8650 audio enablement without ADSP,
  Arduino UNO Q DP playback, and Motorola Signature sound card support
- NVIDIA Tegra: Consolidation of tegra_asoc_machine, Tegra268 AHUB
  support, and ASRC ratio control updates
- Others: Cadence I2S-SC/MC controller, Airoha AN7581, Amlogic GXBB
  I2S input and S4, Ingenic X1600, Xilinx AXI4/SPDIF, STM32, Atmel,
  NXP/FSL, and MediaTek cleanups and fixes

* ASoC codecs & amplifiers:
- New drivers: Awinic AW88461/AW8155, Everest ES7202 PDM ADC,
  Fortemedia FM34NE DSP, Iron Device MA5311, NXP TFA9865, Nuvoton
  NAU83G10, Texas Instruments TAS2557 and PCM1795/1796
- Cirrus Logic: CS35L45 brownout prevention engines and auxiliary
  noise gate, CS35L41 PLL programming from DAI sysclk, CS35L56
  companion amp prep and ASP register write blocking KUnit tests,
  CS42L43 pop performance improvements and ASUS UX5406AA volume
  limiting
- Various codec updates: Nuvoton NAU8810 MCLK/PLL support, Everest
  ES8328/ES8388 capture support, Qualcomm WCD937x USB Type-C analog
  audio mux, and Realtek RT5631 MCLK clock support

* HD-audio:
- New MAX98390 side codec driver and fixups for Samsung Galaxy Book4/5
  Pro
- Modularization of Intel NHLT parser into its own module
- Creative CA0132 on-card RGB LED support for Sound BlasterX AE-5 and
  front headphone jack reporting fix
- BDL reload after DSP load on resume, serialization of codec
  probe/remove on the same bus, and codec address validation
- Device-specific quirks and fixups for ASUS, HP, Dell, Lenovo, Acer,
  ONEXPLAYER, etc.

* USB-audio:
- Vendor controls and driver support for Topping E2x2 OTG and M62
  interfaces (with companion HID transport)
- EPOS GSX 1000 v2 volume ring handling and volume scale quirk
- Improved mixer volume range handling: table of fixed range quirks,
  documentation for mixer_range parameter, and min volume override
- Hardening for USX2Y, USB-US122L, Line6, caiaq, and 6fire against URB
  resubmissions, packet bounds, and disconnect races
- Qualcomm USB offload fixes and teardown ordering
- Hardware quirks for Steinberg UR22C/UR44, Roland FANTOM, JLab JBuds
  Lux ANC, Sony PlayStation Eye, ASRock X870E Taichi, Arturia
  AudioFuse, and others

* Misc:
- cs_dsp firmware: Store control cache in cs_dsp_coeff_ctl and resize
  members to save memory
- VirtIO sound: Report device xruns from pointer callbacks, refresh
  buffer/hw_ptr on prepare, and cancel control messages on reset
- Legacy drivers: CS46xx DSP download bounds validation, OPL3 patch
  table locking, EMUX hwdep registration, EMU10K1 CAP_SYS_ADMIN check
  for PCM_POKE, and Ice1712 TerraTec PHASE 88 support
- Selftests: Extensive new tests for sequencer UMP conversion (SysEx,
  RPN/NRPN, MIDI 2.0 RPN, bank/program changes, Note On/Off), pcmtest
  volume control with fault injection and capture tests, and test-only
  kconfig file

[ Note that you may get a trivial conflict in drivers/acpi/scan.c with
  Rafael's PM updates about the struct initialization ]

----------------------------------------------------------------

Abel Vesa (3):
      ALSA: pcm: Report writable chmap controls as variable
      ASoC: qcom: common: Add SNDRV channel map to Q6 slot helper
      ASoC: qcom: x1e80100: Allow userspace WSA RX chmap override

Ajay Kumar Nandam (10):
      ASoC: codecs: lpass-rx-macro: manage clocks in runtime PM
      ASoC: codecs: lpass-tx-macro: manage clocks in runtime PM
      ASoC: codecs: lpass-va-macro: manage clocks in runtime PM
      ASoC: codecs: lpass-wsa-macro: manage clocks in runtime PM
      ASoC: codecs: lpass-macro: drop PM_CLK dependency
      ASoC: dt-bindings: qcom,sm8250: add Shikra sound card compatibles
      ASoC: qcom: sc8280xp: add backend handling for Shikra sound cards
      ASoC: qcom: sc8280xp: Add shikra-cqm-evk compatible support
      ASoC: qcom: sc8280xp: Add shikra-cqs-evk compatible support
      ASoC: qcom: sc8280xp: Add shikra-iqs-evk compatible support

Alex Kazinsky (1):
      ASoC: cs35l36: Handle zero sysclk frequency

Alexandre Becholey (1):
      ALSA: caiaq: stop the iso packet parsers before a partial block

Alyandra Zahran Nadhir (2):
      ALSA: ump: Clear stale RPN selector on NRPN change
      ALSA: seq: ump: Clear stale selectors in sequencer conversion

Amadeusz S³awiñski (40):
      ASoC: soc-dapm: Remove overzealous check
      ASoC: codecs: wm8903: Implement set_jack callback
      ASoC: codecs: wm8962: Implement set_jack callback
      ASoC: codecs: wm8994: Implement set_jack callback
      ASoC: tegra: tegra_wm8903: Use standard callback to set jack
      ASoC: tegra: tegra_wm8962: Use standard callback to set jack
      ASoC: tegra: tegra_wm8994: Use standard callback to set jack
      ASoC: samsung: littlemill: Use standard callback to set jack
      ASoC: samsung: midas_wm1811: Use standard callback to set jack
      ASoC: samsung: tobermory: Use standard callback to set jack
      ASoC: codecs: wm8903: Make wm8903_mic_detect() static
      ASoC: codecs: wm8962: Make wm8962_mic_detect() static
      ASoC: codecs: wm8994: Make mic detect functions static
      ASoC: soc-dai: Remove orphaned DAI suspend/resume prototypes
      ASoC: cs48l32: Remove orphaned function prototypes
      ASoC: pcm3060: Remove orphaned pcm3060_remove() prototype
      ASoC: rt5682: Remove orphaned rt5682_register_component() prototype
      ASoC: codecs: rt700: Remove orphaned declarations from rt700.h
      ASoC: codecs: rt711: Remove orphaned declarations from rt711.h
      ASoC: rt711-sdca: Remove orphaned rt711_sdca_jack_detect() prototype
      ASoC: rt712-sdca: Remove orphaned rt712_sdca_jack_detect() prototype
      ASoC: rt722-sdca: Remove orphaned rt722_sdca_jack_detect() prototype
      ASoC: codecs: pm4125: Remove orphaned SoundWire helper declarations
      ASoC: codecs: wcd937x: Remove orphaned SoundWire helper declarations
      ASoC: SOF: ops: Remove orphaned snd_sof_dsp_register_poll() prototype
      ASoC: SOF: Remove orphaned function prototypes from sof-audio.h
      ASoC: SOF: Intel: hda: Remove orphaned hda_dsp_ipc_cmd_done() prototype
      ASoC: Intel: avs: Remove orphaned avs_parse_sched_cfg() prototype
      ASoC: Intel: atom: Remove orphaned function prototypes from sst.h
      ASoC: mediatek: mt8192: Remove orphaned DAI registration prototypes
      ASoC: mediatek: mt8196: Remove orphaned mt8196_dai_set_priv() prototype
      ASoC: mediatek: mt8365: Remove orphaned mt8365_dai_tdm_register() prototype
      ASoC: qcom: qdsp6: Remove orphaned audioreach_map_memory_position_buffer() prototype
      ASoC: rsnd: Remove orphaned function prototypes from rsnd.h
      ASoC: ux500: Remove orphaned ux500_msp_dai_set_data_delay() prototype
      ALSA: hda: Remove orphaned function prototypes from hda_local.h
      ALSA: hda: Remove orphaned snd_hda_get_codec_name() prototype
      ALSA: gus: Remove orphaned snd_gf1_mem_free_owner() prototype
      ALSA: sb8: Remove orphaned PCM open/close function prototypes
      ALSA: emu10k1: Remove orphaned snd_emu10k1_memhdr_init() prototype

Andreas Axelsson (1):
      ASoC: tas2781: Skip calibration data for other SPI devices

Andreas Paul (2):
      ASoC: amd: acp: Add ACP70 ACPI flag override for ASUS Zenbook 14 UM3406GA
      ASoC: amd: ps: Ignore _WOV on ASUS Zenbook 14 UM3406GA

Andrei Aleksandrov (3):
      ALSA: usb-audio: Make the DualSense input handle helpers generic
      ALSA: usb-audio: Add Windows volume scale quirk for EPOS GSX 1000 v2
      ALSA: usb-audio: Handle the EPOS GSX 1000 v2 volume ring in the driver

Andrei Rusu de Castro (1):
      ALSA: hda/realtek: disable internal mic boost on ASUS ROG Flow Z13 GZ302

Andrey Zakharov (2):
      ASoC: wm_adsp_fw_find_test: Replace strlcat() with seq_buf
      firmware: cs_dsp: Replace strlcat() with seq_buf in KUnit tests

Anton Protopopov (1):
      spi: wpcm-fiu: Check the error of the SHM syscon lookup

Anupama Kunkulagunta (2):
      ASoC: dt-bindings: Add Tegra268 AHUB support
      ASoC: tegra: AHUB: Add Tegra268 support

Arina Kharlamova (31):
      ASoC: Intel: atom: Fix double unlock in sst_register_dsp()
      ASoC: Intel: KMB: Unregister the dmaengine PCM on unbind
      ASoC: wm8993: Fix unbalanced regulator disables on remove
      ASoC: rockchip: rockchip_sai: Fix hclk and runtime PM handling in probe
      ASoC: pcm512x: Keep the no-PLL constraint in the private data
      ASoC: wm8994: Put the MCLK clocks when the codec is unbound
      ASoC: max98363: disable runtime PM on remove
      ASoC: codecs: tlv320adc3xxx: Add the GPIO chip with devres
      ASoC: wm8994: free only the mic detect IRQ that was requested
      ASoC: wm8994: free the Mic 2 short IRQ on component remove
      ASoC: bcm: bcm63xx-pcm-whistler: Fix dma_desc leak and double free
      ASoC: wm8903: Use devm_gpiochip_add_data() to add the GPIO chip
      ASoC: wm8903: Free the IRQ when component registration fails
      ASoC: rockchip: rockchip_pdm: Fix unbalanced clk disable in remove
      ASoC: codecs: aw88395_lib: Reset the profile info on each load
      ASoC: codecs: aw87390: Free firmware copy on component remove
      ASoC: codecs: aw88081: Free firmware copy on component remove
      ASoC: codecs: aw88261: Free firmware copy on component remove
      ASoC: codecs: aw88166: Free firmware copy on component remove
      ASoC: codecs: aw88399: Free firmware copy on component remove
      ASoC: cs35l33: Disable runtime PM on component registration failure
      ASoC: cs35l34: Disable runtime PM on component registration failure
      ASoC: cs47l24: Disable runtime PM on probe failure
      ASoC: es9356: disable runtime PM in remove unconditionally
      ASoC: codecs: rtq9128: Drop runtime PM reference on probe errors
      ASoC: codecs: wsa881x: Disable runtime PM on unbind
      ASoC: imx-pcm-rpmsg: Destroy the workqueue after the component is gone
      ASoC: adau7002: Allocate private data in platform probe
      ASoC: codecs: mt6358: Fix Avdd supply leak across card bind/unbind
      ASoC: codecs: twl6040: Allocate private data in the platform probe
      ASoC: ux500: Do not allocate the DMA data on every DAI probe

Arnav Kapoor (1):
      ALSA: hda: reject invalid values in the IEC958 switch put callbacks

Arun Iyengar (3):
      ASoC: rockchip: i2s-tdm: Register the PCM before the DAI
      ASoC: rockchip: i2s-tdm: add the reset value of XFER to the regmap defaults
      ASoC: rockchip: i2s-tdm: Mark the device active before enabling runtime PM

Aryan Sinha (1):
      ASoC: sn624x: use dev_err_probe() for the regmap failure

Atharva Vartak (1):
      ALSA: timer: re-evaluate read unit size after sleeping

Avi Weiss (5):
      ASoC: es9356: propagate HID button read errors
      ASoC: rt721-sdca: handle HID button read errors
      ASoC: rt711-sdca: handle HID button read errors
      ASoC: rt712-sdca: handle HID button read errors
      ASoC: rt722-sdca: handle HID button read errors

Bard Liao (7):
      ASoC: Intel: skl_hda_dsp_generic: add HDMI IN DAI link support
      ASoC: Intel: skl_hda_dsp_generic: Limit HDMI ignore to playback FE
      ASoC: Intel: sof_sdw: Limit HDMI ignore to playback FE
      ASoC: Intel: soc-acpi-intel-arl-match: use dummy topology for cs42l43 + cs35l56
      ASoC: Intel: soc-acpi-intel-arl-match: add rt721 on link 0 config
      ASoC: Intel: soc-acpi-intel-rpl-match: add rt722 l0 support
      ASoC: Intel: sof_sdw: Add quirk for HP OMEN 16 board 8A4D

Bartosz Golaszewski (1):
      ASoC: codecs: pcm3168a: do not request the reset GPIO as non-exclusive

Ben Dooks (1):
      ASoC: SDCA: fix __leXX types in find_sdca_control_range

Bin Luo (1):
      ALSA: serial-u16550: shut down buffer_timer on teardown

Binbin Zhou (1):
      ASoC: loongson: Set dai_fmt for auto format selection

Birk Skyum (1):
      ASoC: qcom: q6apm-lpass-dais: Reset the codec DMA channel map in hw_params

Bob Hui (2):
      ASoC: es8328: reset the codec at probe time
      ASoC: es8328: set SLRCK for the ES8388

Bob Song (1):
      ALSA: mixer: oss: Fix uninitialized index in recsrc ioctls

Brian Harring (2):
      ALSA: usb-audio: Use ALC4080 mixer map for ASRock X870E Taichi
      ALSA: usb-audio: Add ES9219 speaker volume for ASRock X870E Taichi

Brian Norris (3):
      ASoC: codecs: lpass: Discard pm_runtime_put_autosuspend() return values
      ASoC: intel: atom: Discard pm_runtime_put_autosuspend() return value
      ASoC: SOF: Discard pm_runtime_put_autosuspend() return values

Cen Zhang (5):
      ALSA: hda: Serialize codec probe and remove on the same bus
      ALSA: core: Add the card file while looking up a minor
      ALSA: pcm: Add the file to the card while looking up the minor
      ALSA: pcm: Refuse to open a disconnected PCM
      ALSA: hda: Wait for the files of the codec PCMs before freeing them

Cezary Rojewski (11):
      ASoC: Intel: avs: Do not skip error reporting when an IPC timeouts
      ASoC: Intel: avs: Do not skip errors from avs_path_pause()
      ASoC: Intel: avs: Have one location for dumping path-errors
      ASoC: Intel: avs: Small registers cleanup
      ASoC: Intel: avs: Enrich missing-format and token-parsing messages
      ASoC: Intel: avs: Unify code style for platform_device_id arrays
      ASoC: Intel: avs: Streamline topology parser names
      ASoC: Intel: avs: Streamline wording used for board configs
      ASoC: Intel: avs: Streamline naming of hw_params variables
      ASoC: Intel: avs: Streamline spacing used in the avs_ids table
      ASoC: Intel: avs: Remove soc-acpi-intel-match include

Chancel Liu (3):
      ASoC: fsl_mqs: Remove unnecessary semicolons
      ASoC: fsl_mqs: Disable runtime PM on probe failure
      ASoC: fsl_rpmsg: Add sample rate constraints

Charles Keepax (11):
      ASoC: cs42l43: Improve analogue mic pop performance
      ASoC: cs42l43: Factor out decimator startup data to an array
      ASoC: cs42l43: Improve pop performance of the input power up
      ASoC: SDCA: Move DAI constraint allocation
      ASoC: SDCA: Factor out helper for creating mask of Cluster channels
      ASoC: SDCA: Add port constraints into sdca_asoc_set_constraints()
      mfd: cs42l43: Add load detection register needed for cs42l43b
      ASoC: cs42l43: Update load detect procedure for cs42l43b
      ASoC: SDCA: Combine width_find_mask() and get_word_mask()
      ASoC: sdw_utils: Add support for Line In/Out jacks on cs42l45
      ASoC: wm8731: Power blocks before ACTIVE and OUTPD

Chen Liu (1):
      ASoC: wcd937x: bound the DT channel mapping to the channel tables

Chen Ni (1):
      ASoC: tegra: AHUB: Remove unneeded semicolon

Chen Yuxi (1):
      ASoC: SOF: Intel: hda: Fix NULL deref in hw_params and hw_free

Chia-Lin Kao (AceLan) (1):
      ALSA: hda/realtek: Add quirks for new HP HDA audio platforms

Christian Marangi (4):
      ASoC: dt-bindings: an7581-afe: add support for reset and secondary IRQ conf
      ASoC: dt-bindings: airoha: Add AN7581 PCM controller
      ASoC: airoha: Add support for AN7581 PCM driver
      ASoC: airoha: fix objtool warning with memif probe loop

Christophe JAILLET (2):
      ASoC: qcom: qdsp6: Add an error handling path in q6usb_component_probe()
      ASoC: atmel: Constify struct snd_kcontrol_new

Colin Ian King (1):
      ASoC: cs35l45: Fix spelling mistake "indductor" -> "inductor"

Cristiano Souza (1):
      ALSA: usb-audio: Skip broken playback feature unit on XiiSound chips

Cryolitia PukNgae (5):
      ALSA: usb-audio: apply quirk for TTGK Technology ECHO-A
      ALSA: usb-audio: report mixer resolution in procfs
      ALSA: usb-audio: move fixed mixer range quirks into a table
      ALSA: usb-audio: allow overriding mixer volume minima
      ALSA: docs: document the mixer_range USB audio parameter

Cyril Chao (1):
      ASoC: mediatek: mt8189: Use AVOUT for DP and HDMI jacks

Daisuke Yamane (2):
      ALSA: usb-audio: Don't read past the packet with pkt_offset_adj
      ALSA: usb-audio: Skip packet header in Yamaha ZG02 capture stream

Davide Gironi (2):
      ALSA: ice1712: add a board-specific EEPROM initialization hook
      ALSA: ice1712: add TerraTec PHASE 88 support

Dawid Wróbel (3):
      ASoC: cs35l41: Factor out PLL setup
      ASoC: cs35l41: Program PLL from DAI set_sysclk op
      ASoC: cs35l41: Skip PLL setup when PLL already runs

Demeter Barna (5):
      ASoC: dt-bindings: qcom,lpass-rx-macro: Add SM8350 LPASS RX
      ASoC: dt-bindings: qcom,lpass-tx-macro: Add SM8350 LPASS TX
      ASoC: dt-bindings: qcom,lpass-va-macro: Add SM8350 LPASS VA
      ASoC: dt-bindings: qcom,sm8250: Add SM8350 sound card
      ASoC: qcom: sm8250: Add SM8350 sound card

Derek J. Clark (1):
      ASoC: amd: acp-config: Add DMI override for MSI Claw A8 BZ2EM

Deukjung Kim (1):
      ALSA: usb-audio: Add Arturia AudioFuse 48V/Main mute mixer controls

Devin Christensen (1):
      ALSA: hda/ca0132: Add Sound BlasterX AE-5 on-card RGB LED support

Devon Openheim (2):
      ASoC: dapm: only warn on widget overwrite when falling back
      ASoC: qcom: apq8016_sbc: fix mi2s_clk_count leak on startup failure

Dhanunjanrao Katta (9):
      ASoC: dt-bindings: xlnx,spdif: describe AXI4-Stream and audio clocks
      ASoC: xlnx: spdif: namespace register macros and use a divider enum
      ASoC: xlnx: spdif: get clocks through the common clock framework
      ASoC: dt-bindings: xlnx,audio-formatter: move allOf to the bottom
      ASoC: dt-bindings: xlnx,audio-formatter: add the AXI4-Stream clocks
      ASoC: dt-bindings: xlnx,audio-formatter: add xlnx,addrwidth
      ASoC: xlnx: formatter: get the stream and audio clocks
      ASoC: xlnx: formatter: set the DMA mask from xlnx,addrwidth
      ASoC: xlnx: formatter: advertise up to eight channels

Dmitry Torokhov (6):
      ASoC: codecs: twl4030: fix external mute GPIO lookup
      dt-bindings: mfd: twl4030-audio: document preferred name for external mute
      ASoC: arizona: convert audio pdata parsing to generic device properties
      ASoC: arizona: always parse device properties regardless of platform data
      ASoC: arizona: drop unused HPDET accessory ID support
      ASoC: arizona: clean up coding style and formatting

Elkin Cruz (3):
      ASoC: mediatek: mt8196: clear afe->regmap on devm_regmap_init_mmio() error
      ASoC: mediatek: mt8189: clear afe->regmap on devm_regmap_init_mmio() error
      ASoC: zl38060: use bounce-buffered spi_write_then_read in bus write

Eric Curtin (1):
      ALSA: virtio: report device xruns from the pointer callbacks

Ethan Nelson-Moore (1):
      ALSA: remove dummy module parameters for compatibility with ancient drivers

Fabio Estevam (2):
      ASoC: dt-bindings: pcm512x: Add mute-gpios property
      ASoC: pcm512x: Support external mute GPIO

Frank Li (6):
      ASoC: fsl_asrc_m2m: use dma_chan directly for dma_async_issue_pending()
      ASoC/sound: use dmaengine_desc_set_callback()
      ASoC: apple: mca: Use dmaengine_get_dma_device() instead of chan->device->dev
      ASoC: fsl: asrc: Use dmaengine API instead of chan->device->dev
      ASoC: renesas: rcar: Use dmaengine_get_dma_device() instead of chan->device->dev
      ASoC: ti: davinci-mcasp: Use dmaengine_get_provider_device() API

Geert Uytterhoeven (1):
      ASoC: codecs: SND_SOC_LPASS_*_MACRO should depend on SND_SOC_QCOM

Geoffrey D. Bennett (3):
      ALSA: scarlett2: Allow config sets to override port counts
      ALSA: scarlett2: Update offsets for Gen 4 firmware 2432 and 2449
      ALSA: usb-audio: Don't wait for interfaces a quirk rejects

Gerard Marull-Paretas (1):
      ASoC: dt-bindings: awinic,aw8738: Add AW8155

Gianfranco Mariotti (4):
      ASoC: tlv320aic32x4: Add missing DAC and driver output mixer routes
      ASoC: tlv320aic32x4: Add Left and Right Mixer Amplifier DAPM support
      ASoC: tlv320aic32x4: Add IN1 and Mixer Amp analog bypass volume controls
      ASoC: tlv320aic32x4: Add CM2_L and CM2_R negative MicPGA input routing

Gianluca Boiano (2):
      ASoC: dt-bindings: add Texas Instruments TAS2557
      ASoC: codecs: add TAS2557 mono smart amplifier driver

Guangshuo Li (5):
      ASoC: wm8994: Fix potential DSP control text array leaks
      ALSA: pcm: Fix potential device leak on partial registration failure
      ASoC: tegra: Fix potential NULL dereference on AHUB removal
      ASoC: ak4642: Release the output clock provider on teardown
      ALSA: hda: cs35l41: Fix potential double free on firmware fallback

Gui-Dong Han (1):
      ALSA: usb-audio: add missing memory barrier in snd_usb_lock_shutdown()

Hanxiang Xu (3):
      ALSA: emu8000: sync the PCM emulation timer before freeing snd_emu8k_pcm (uaf from the in-flight softirq callback)
      ALSA: emux: expose the hwdep device only after ports are initialized
      ASoC: intel: atom: SST: log the byte-stream message header before handing it to the dispatch queue (uaf read of struct ipc_post)

Hao Jiang (1):
      ASoC: sma1307: unregister component in i2c remove

Haowen Tu (12):
      ASoC: ak4375: Power off the codec if runtime resume fails
      ASoC: pcm3168a: Disable runtime PM on component registration failure
      ASoC: rt9120: Disable runtime PM on component registration failure
      ASoC: cs42xx8: Restore cache-only mode on resume failure
      ASoC: max9860: Register the supply notifier after initializing regmap
      ASoC: ak4375: Power off the codec on probe failure
      ASoC: da7213: Disable runtime PM on component registration failure
      ASoC: ak4458: Handle errors when setting TDM slots
      ASoC: pcm3168a: Require an exact SCKI ratio in provider mode
      ASoC: max9867: Clear stale rate constraints when changing sysclk
      ASoC: ak4619: Turn off DAC de-emphasis when disabling it
      ASoC: max9860: Disable DVDDIO on runtime resume failure

Haoxiang Li (3):
      sound/oss/dmasound: unregister OSS devices on init failure
      ASoC: SOF: Free pin bindings on widget setup failure
      ASoC: amd: ps: Release child devices if machine registration fails

Harry Bit (2):
      ASoC: es8316: fix MCLK_DIV clearing and 20dB mic boost routing
      ASoC: dt-bindings: everest,es8316: add everest,es8336 compatible

Hsinyi Chien (2):
      ALSA: hda/realtek: Honor no_shutup_pins in alc225_shutup()
      ALSA: hda/realtek: Fix headphone jack pop on ASUS GU605C

HyeongJun An (28):
      ASoC: core: Warn about controls whose register fields overlap
      selftests: ALSA: pcmtest: Move the capture data check into a helper
      selftests: ALSA: pcmtest: Test errors from the PCM callbacks
      selftests: ALSA: pcmtest: Test pausing a capture stream
      ALSA: ump: Fix RPN/NRPN state handling at MIDI 1.0 CC conversion
      ALSA: seq: ump: Fix RPN/NRPN state handling at MIDI 1.0 CC conversion
      selftests/alsa: Add a test for the sequencer UMP conversion of RPN/NRPN
      ALSA: doc: pcmtest: Update to match the driver
      ALSA: pcmtest: Add a volume control with event fault injection
      ALSA: seq: ump: Don't turn a zero key pressure into a Note Off
      ALSA: seq: ump: Convert a zero-velocity Note On to Note Off for MIDI 2.0
      ALSA: seq: ump: Keep a soft MIDI 2.0 Note On from becoming a Note Off
      selftests/alsa: Test the sequencer UMP Note On/Off conversion
      ALSA: seq: ump: Don't drop MIDI 2.0 RPN and NRPN for MIDI 1.0 clients
      selftests/alsa: Test the sequencer UMP MIDI 2.0 RPN conversion
      ASoC: SOF: control: Report the volume range as ASoC does
      ASoC: SOF: control: Reject out of range volume and switch values
      selftests/alsa: Check that dB scaled controls are named Volume
      ALSA: seq: ump: Don't leave the bank LSB in a MIDI 1.0 program change
      selftests/alsa: Test the sequencer UMP bank and program change conversion
      selftests/alsa: Test the sequencer UMP SysEx conversion
      selftests/alsa: Test the sequencer UMP system message conversion
      ASoC: fsl_easrc: Set firmware_loaded only after a successful resume
      selftests/alsa: Add a config file for the test-only options
      selftests: ALSA: pcmtest: Load the module when it is missing
      ASoC: dapm: Don't shift by a NOPM widget's shift field
      selftests: ALSA: Count utimer ticks without an async handler
      ASoC: ops-test: Test snd_soc_limit_volume()

Hyunjung Ko (4):
      ASoC: ak4613: cancel dummy write work on component removal
      ASoC: codecs: wcd-mbhc-v2: cancel button long-press work on deinit
      ASoC: rt5665: cancel jack detect work on removal to avoid use-after-free
      ASoC: rt5665: do not block workqueue if card is unbound

Hyunuk Son (2):
      ASoC: dt-bindings: Add Iron Device MA5311
      ASoC: codecs: Add driver for Iron Device MA5311

Ian Rogers (7):
      ASoC: rt1320-sdw: Reject unknown dev_id in FU Capture Volume handlers
      ASoC: tas2781: Initialize subblk_offset in tasdevice_process_block()
      ASoC: codecs: aw88395: Validate 4-byte alignment and init ret in reg update
      ASoC: sti: Return irqreturn_t instead of -EPERM in uni_player_irq_handler()
      ASoC: codecs: lpass-rx-macro: Return early for non-HPH interpolators in HD2 control
      ASoC: qcom: lpass-platform: Return IRQ_NONE on invalid DAI ID in DMA ISR
      ASoC: tlv320aic32x4: Avoid storing stack pointers in static clock descriptor table

Igor Velkov (1):
      ASoC: rk817: Do not free the regmap of the parent PMIC

Ilia Chachanidze (1):
      ALSA: usb-audio: Add quirk flags for JLab JBuds Lux ANC

Ilya Muhamadeev (1):
      ASoC: es8316: Allow more time for headset mic bias to settle

Ingo A. Kubbilun (1):
      ASoC: qcom: common: report line-out plugs on the Headphone Jack pin

Ingyu Jang (5):
      ALSA: hda: Make snd_hda_multi_out_analog_{prepare,cleanup}() return void
      ALSA: cs4236: Make snd_cs423x_pnp_init_mpu() return void
      ALSA: vx222: Make put_xilinx_data() return void
      ALSA: ali5451: Make snd_ali_reset_5451() return void
      ALSA: ice1712: Make chip_init helpers return void

Ivan Novikov (1):
      ALSA: hda/realtek: Fix headset mic and buttons on Acer Predator PT315-53

J Sangster (3):
      ALSA: hda: Set up the BDL again after loading the DSP on resume
      ALSA: hda: Move block_report out of the bitfield in struct hda_jack_tbl
      ALSA: hda/ca0132: Report the front headphone jack after a plug event

Jack Yu (3):
      ASoC: rt1320-sdw: Update the driver to support rt1321_va2
      ASoC: rt1320-sdw: use ACPI SDCA init table on MSI MS-2631
      ASoC: rt721-sdca: Disable HP impedance sense on shutdown to fix pop

James Fu (1):
      ALSA: hda/realtek: Add micmute LED quirk for HP EliteBook 6 G2a

Javier Carrasco (2):
      ASoC: dt-bindings: xmos,xvf3500: update maintainer's email address
      MAINTAINERS: update my email address for touch-overlay

Jerome Brunet (2):
      ASoC: meson: card: leave the device drvdata to the ASoC card
      ASoC: meson: card: unregister the card before freeing its links

Jiale Yao (1):
      ASoC: sunxi: sun50i-dmic: resume device for control access

Jiebing Chen (2):
      dt-bindings: Asoc: axg-audio: Add S4 audio tocodec
      ASoC: meson: g12a-toacodec: Add S4 tocodec driver

Jiekai He (2):
      ASoC: qcom: q6afe: widen cdc_dma_cfg.sample_rate to u32
      ASoC: qcom: q6adm: mark endpoint_id_2 unused in device open

Jizhou Tong (1):
      ASoC: codecs: wcd-common: bound interrupt status retries

Joakim Zhang (4):
      ASoC: dt-bindings: Add Cadence I2S-SC controller
      ASoC: cdns: Add Cadence I2S-SC controller driver
      ASoC: dt-bindings: Add Cadence I2S-MC controller
      ASoC: cdns: Add Cadence I2S-MC controller driver

Joas Antonio dos Santos (1):
      ALSA: hda: hdmi: Protect channel-map put against runtime detach

Joseph Telaak (3):
      ALSA: hda/generic: Add indep_dig_outs hint
      ASoC: ti: omap-mcbsp: Use all 8 bits of CLKGDV
      ASoC: ti: omap-mcbsp: Implement set_tdm_slot

Jude Gyimah (10):
      ASoC: sunxi: sun50i-dmic: select REGMAP_MMIO
      ASoC: fsl_aud2htx: select missing dependencies
      ASoC: fsl: lpc3xxx-i2s: select REGMAP_MMIO
      ASoC: fsl_xcvr: select BITREVERSE
      ASoC: meson: aiu: select REGMAP_MMIO
      ASoC: meson: axg-pdm: select REGMAP_MMIO
      ASoC: meson: axg-spdifin: select REGMAP_MMIO
      ASoC: meson: axg-spdifout: select REGMAP_MMIO
      ASoC: Intel: kmb_platform: select BITREVERSE
      ALSA: hda: give the NHLT parser a module of its own

Julia Lawall (1):
      ASoC: mmp-sspa: add missing clk_puts

Jun Yan (2):
      dt-bindings: sound: add Everest ES7202
      ASoC: codecs: add support for Everest ES7202 PDM ADC

Karl Asseily (1):
      ASoC: es9039q2m: Document the FIR coefficient payload format

Kevin Cuperus (2):
      ACPI/platform: Add MAX98390 to serial-multi-instantiate
      ALSA: hda/realtek: Add MAX98390 fixup for Samsung Galaxy Book4 Pro 360

Kuninori Morimoto (79):
      ASoC: soc-core: fixup snd_soc_dai_compress_new() return
      ASoC: soc-card: move snd_soc_add_card_controls()
      ASoC: soc-card: move snd_soc_card_debugfs_xxx()
      ASoC: soc-card: move snd_soc_card_resume_init()
      ASoC: soc-card: move snd_soc_card_fill_dummy_dai()
      ASoC: soc-card: move snd_soc_card_init_pcm_runtime()
      ASoC: soc-card: move snd_soc_card_link_dais_xxx()
      ASoC: soc-card: move snd_soc_card_link_components_xxx()
      ASoC: soc-card: move snd_soc_card_aux_[un]bind()
      ASoC: soc-card: move snd_soc_card_aux_{remove/probe}()
      ASoC: soc-card: move snd_soc_card_set_dmi_name()
      ASoC: soc-card: move snd_soc_card_bind_call()
      ASoC: soc-card: add snd_soc_card_rebind()
      ASoC: soc-card: make unbind_card_list static
      ASoC: soc-internal: remove temporary funciton defines
      ASoC: mediatek: mt8173-afe-pcm: use snd_soc_register_component()
      ASoC: stm: stm32_adfsdm: use snd_soc_register_component()
      ASoC: tas2783-sdw: use snd_soc_register_component()
      ASoC: soc-generic-dmaengine-pcm: move devm_snd_dmaengine_pcm_register()
      ASoC: soc-component: rename snd_soc_component_{init/exit}_regmap() to snd_soc_component_regmap_{init/exit}()
      ASoC: soc-component: rename snd_soc_component_regmap_val_bytes()
      ASoC: soc-component: rename snd_soc_component_regmap_cache_sync()
      ASoC: soc-component: align snd_soc_component_{regmap/regcache}_xxx() functions
      ASoC: soc-core: move snd_soc_del_component_unlocked()
      ASoC: soc-core: add missing snd_soc_component_unregister()
      ASoC: soc-generic-dmaengine-pcm: use snd_soc_component_unregister()
      ASoC: soc-devres: use snd_soc_component_unregister() for devm_snd_soc_register_component()
      ASoC: soc-core: remove snd_soc_unregister_component_by_driver()
      ASoC: soc-component: move snd_soc_register_[un]component() to soc-component.c
      ASoC: soc-component: move devm_snd_soc_component_register()
      ASoC: soc-component: move snd_soc_of_xlate_dai_name() to soc-component.c
      ASoC: soc-component: add snd_soc_component_name_prefix()
      ASoC: soc-component: add snd_soc_component_to_dev()
      ASoC: soc-component: add snd_soc_component_to_driver()
      ASoC: soc-component: add snd_soc_component_to_card()
      ASoC: soc-component: add snd_soc_component_to_debugfs_root()
      ASoC: soc-component: add snd_soc_component_to_regmap()
      ASoC: soc-component: add snd_soc_component_regcache_mark_dirty()
      ASoC: soc-component: add snd_soc_component_regcache_cache_only()
      ASoC: soc-component: add snd_soc_component_regcache_cache_bypass()
      ASoC: soc-component: add snd_soc_component_regmap_multi_reg_write_bypassed()
      ASoC: soc-component: add snd_soc_component_num_dai()
      ASoC: soc-component: add snd_soc_component_connect_dai()
      ASoC: soc-component: add snd_soc_component_active_update()
      ASoC: soc-component: add snd_soc_component_device_link_{add/del}()
      ASoC: soc-dai: rename list to dai_list
      ASoC: soc-component: rename card_aux_list to aux_list
      ASoC: soc-component: rename list to component_total_list
      ASoC: soc-component: rename card_list to component_list
      ASoC: soc-core: rename list to rtd_list
      ASoC: soc-core: rename list to unbound_list
      ASoC: soc-dapm: rename list to dobj_list
      ASoC: soc-dapm: rename list to widget_list
      ASoC: soc-dapm: rename list to path_list
      ASoC: soc-dapm: rename list to dapm_list
      ASoC: soc-dapm: rename dirty to dapm_dirty_list
      ASoC: ma5311: don't use snd_soc_dpcm_mutex_lock()
      ASoC: soc-component: add soc_component_{to/from}_member()
      ASoC: soc-core: move snd_soc_fixup_dai_links_platform_name() to soc-core.c
      ASoC: soc-card: move snd_soc_card_mutex_xxx() to soc-card.c
      ASoC: soc-card: move snd_soc_card_dapm_mutex_xxx() to soc-card.c
      ASoC: soc-card: move snd_soc_card_dpcm_mutex_xxx() to soc-card.c
      ASoC: soc-card: move snd_soc_card_is_instantiated() to soc-card.c
      ASoC: soc-card: move snd_soc_card_to_dapm() to soc-card.c
      ASoC: soc-card: move snd_soc_card_{set/get}_drvdata() to soc-card.c
      ASoC: soc-card: move snd_soc_card_{set/get}_pci_ssid() to soc-card.c
      ASoC: soc-card: move snd_soc_card_get_codec_dai() to soc-card.c
      ASoC: soc-card: move snd_soc_get_pcm_runtime() to soc-card.c
      ASoC: soc-card: move soc_flush_all_delayed_work() to soc-card.c
      ASoC: soc-card: move snd_soc_[un]register_card() to soc-card.c
      ASoC: soc-card: move snd_soc_of_parse_audio_simple_widgets() to soc-card.c
      ASoC: soc-card: move snd_soc_of_parse_card_name() to soc-card.c
      ASoC: soc-card: move snd_soc_of_parse_pin_switches() to soc-card.c
      ASoC: soc-card: move snd_soc_of_parse_audio_routing() to soc-card.c
      ASoC: soc-card: move snd_soc_of_parse_aux_devs() to soc-card.c
      ASoC: soc-card: move snd_soc_of_parse_ignore_suspend_widgets() to soc-card.c
      ASoC: soc-card: move snd_soc_fixup_dai_links_platform_name() to soc-card.c
      ASoC: soc-card: move for_each_card_xxx() to soc-card.h
      ASoC: soc-card: move devm_snd_soc_register_card()

Laurentiu Mihalcea (4):
      ASoC: wm8962: implement GPIO .get/.direction_input callbacks
      ASoC: wm8962: add GPIO interrupt controller support
      ASoC: dt-bindings: add MR-NAVQ95 WM8962 compatible string
      ASoC: fsl-asoc-card: handle MR-NAVQ95 quirk

Lee Jones (18):
      ALSA: usb-audio: qcom: Terminate QMI message handler table
      ALSA: usb-audio: qcom: Fix QMI initialisation and teardown ordering
      ALSA: usb-audio: qcom: Fix error unwind in prepare_qmi_response()
      ALSA: usb-audio: qcom: Force final offload teardown on auxiliary remove
      ALSA: opl3: Reject 4-op voices beyond paired range in snd_opl3_note_on()
      ALSA: cs46xx: Validate bank and range in DSP download helpers
      ALSA: cs46xx: Check shadow_and_reallocate_code() error in module load
      ALSA: cs46xx: Validate capture hw_params before binding hw_buf
      ALSA: opl3: Synchronise patch table updates with voice_lock
      ALSA: line6: Drop oversized capture packets in handle_audio_in()
      ALSA: line6: Reset only the prepared stream under its spinlock
      ALSA: usx2y: Kill in04_urb before unlinking as04 sequence on disconnect
      ALSA: usb-us122l: Disallow writable mappings of read_size usb_stream pages
      ALSA: usb-us122l: Poison URBs during usb_stream_stop() to prevent resubmission
      ALSA: virtio: Always refresh buffer_bytes and hw_ptr in virtsnd_pcm_prepare()
      ALSA: usb-audio: Account for tx_length_quirk headers in playback URB bounds
      ALSA: caiaq: Publish cdev->input_dev only after input_register_device() succeeds
      ALSA: pcm: Constrain period_bytes to an integer

Lei Wang (1):
      sound: oss: dmasound: reject zero sample rate

Li Jun (2):
      ASoC: loongson: Check sysclk in hw_params
      ASoC: adau-utils: Fix divide-by-zero when freq_in is zero

Lin Tzu Yang (2):
      ASoC: hdmi-codec: Clear the parsed ELD on unplug
      ASoC: hdmi-codec: Hold the lock while the ELD is updated or read

Linus Walleij (2):
      ASoC: ux500: Drop the VAPE regulator
      ASoC: ab8500: Add AB8505 handsfree output gain

Lorena Tanase (1):
      ASoC: dt-bindings: wm8741: Convert to DT schema

Lorenzo Argentieri (1):
      ALSA: hda/realtek: Enable speaker amp on ONEXPLAYER X1 i

Lorenzo Golluscio (1):
      ASoC: qcom: audioreach: Use the exact PCM media-format payload size

Maciej Strozek (3):
      ASoC: SDCA: Use Function Extension info for FDL
      ASoC: ops: Fix volume limit for SX controls
      ASoC: sdw_utils: cs42l43: Limit headphone volume on ASUS UX5406AA

Manuel Ebner (6):
      ASoC: doc: Fix bracket
      ASoC: rt5514-spi: fix comment notation
      ASoC: imx-pcm-rpmsg: fix kernel-doc
      ASoC: SOF: fix kernel-doc
      ASoC: fsl_aud2htx: Fix kernel-doc
      ASoC: codecs: nau8310: remove unused variable

Maoyi Xie (3):
      ALSA: usb-audio: qcom: Check all 16 bits of the card number
      ALSA: usx2y: Check the playback descriptors from the shared memory
      ALSA: usx2y: Submit the playback URB in hwdep PCM mode

Marco Giunta (11):
      ASoC: aw88261: fix sign bit check in aw88261_dev_get_vcalk()
      ASoC: aw88399: fix sign bit check in aw88399_dev_get_vcalk()
      ASoC: aw88166: fix clearing of SYSCTRL bits
      ASoC: aw88399: fix clearing of SYSCTRL bits
      ASoC: aw88399: rename AW883XX_* macros to AW88399_*
      ASoC: aw88166: fix RE value accumulating bits across profile updates
      ASoC: aw88399: fix error checks in aw_dev_fw_crc_check()
      ASoC: aw88166: fix error checks in aw_dev_fw_crc_check()
      ASoC: aw88166: check chip ID at probe
      ASoC: aw88399: fix the expected value printed in aw_dev_check_sysst() error
      ASoC: aw88166: fix the expected value printed in aw_dev_check_sysst() error

Marek Szyprowski (1):
      ASoC: soc-generic-dmaengine: don't request default channels from dma_dev

Markus Elfring (1):
      ASoC: rockchip: pdm: Use devm_clk_get_enabled() in rockchip_pdm_probe()

Martin Szathmari (1):
      ALSA: hda/realtek: Fix speaker on ASUS ExpertBook B7402FEA after Windows

Matthew Schwartz (4):
      ASoC: amd: acp-config: force SoundWire probe on ASUS RC74XA
      ASoC: amd: acp: add ACP70 SoundWire machine entry for ASUS RC74XA
      ASoC: tas2783-sdw: use the BIOS speaker ID in the firmware name
      ASoC: rt721-sdca: wait for PDEs to reach PS0 after powering them up

Matvey Poloskov (1):
      docs: sound: fix typo in utimers.rst

Mehmet Fide (7):
      ASoC: dt-bindings: nau8810: Add MCLK clock
      ASoC: nau8810: move nau8810_set_sysclk()
      ASoC: nau8810: set NAU8810_REFIMP_80K only once
      ASoC: nau8810: Lower debug print priority
      ASoC: nau8810: Do not configure the PLL if freq_out is zero
      ASoC: nau8810: Don't reconfigure PLL to the same values
      ASoC: nau8810: add MCLK support

Michael Sikora (1):
      ASoC: adau7118: Advertise support for S32_LE format

Michael Trimarchi (1):
      ASoC: dt-bindings: Add ti,pcm1795 and ti,pcm1796

Micha³ Kopeæ (1):
      ASoC: mediatek: mt8188: Suspend the AFE across system sleep

Mikhail Gavrilov (8):
      HID: topping: transport for the M62's vendor controls
      ALSA: usb-audio: add the Topping M62's vendor controls
      HID: topping: add the E2x2 OTG
      ALSA: usb-audio: add the Topping E2x2 OTG's vendor controls
      HID: topping: report the M62's battery level
      ALSA: usb-audio: add the Topping M62's port power settings
      ALSA: usb-audio: add the Topping M62's mutes
      ALSA: usb-audio: add the Topping E2x2 OTG's input mutes

Minwoo Choi (1):
      ALSA: hda/tegra: Disable clocks when reset deassertion fails

Mohammad Rafi Shaik (5):
      ASoC: dt-bindings: qcom: Add Shikra RX and VA macro codecs
      ASoC: qcom: lpass-macro-common: Add missing v2.9 version string
      ASoC: qcom: lpass-rx-macro: Add shikra compatible
      ASoC: qcom: lpass-va-macro: Add shikra compatible
      ASoC: qcom: lpass-va-macro: Add SoundWire microphone support

Myeonghun Pak (10):
      ASoC: fsl_esai: Disable reset work before suspending on remove
      ASoC: rt5682: disable jack detection works on shutdown
      ASoC: wm8962: stop microphone work before component removal
      ASoC: rt5663: Stop jack work on probe failure and unbind
      ASoC: mediatek: mt2701: initialize IRQ dependencies before requesting it
      ASoC: mediatek: mt8186: Keep the AFE IRQ within its resource lifetime
      ASoC: mediatek: mt8189: Keep the AFE IRQ within its resource lifetime
      ASoC: mediatek: mt8196: Keep the AFE IRQ within its resource lifetime
      ASoC: mediatek: mt8195: Keep the AFE IRQ within its resource lifetime
      ASoC: mediatek: mt8188: Keep the AFE IRQ within its resource lifetime

Neil Armstrong (19):
      ASoC: qcom: lpass-cpu: fix RXTX WRDMA current address register readability
      ASoC: qcom: lpass-platform: disable the RXTX & VA DMA interrupts on stop
      ASoC: dt-bindings: qcom,lpass: add Senary & Septenary MI2S ids
      ASoC: dt-bindings: qcom,lpass: add WSA RX and TX channels ids
      ASoC: dt-bindings: qcom,lpass-*-macro: document less clock when ADSP is not used
      ASoC: dt-bindings: qcom,lpass-cpu: document the SM8650 LPASS
      ASoC: codecs: lpass-wsa-macro: handle the macro & dcodec power domains
      ASoC: qcom: lpass-cpu: get the optional codec_mem3 clock
      ASoC: qcom: lpass: add support for optional WSA interface
      ASoC: qcom: lpass-cdc-dma: add support for WSA codec DMA
      ASoC: qcom: lpass: prepare to handle multiple lpaifs for i2s
      ASoC: qcom: lpass: add support for MI2S_SENARY & MI2S_SEPTENARY
      ASoC: qcom: lpass: support mapping I2S ports to multiple LPAIFs
      ASoC: qcom: lpass: support LPM memory type for I2S LPAIFs
      ASoC: qcom: lpass: allocate LPM buffer memory to DAIs
      ASoC: qcom: lpass: enable the right codec_mem clock when usin LPM memory
      ASoC: qcom: add SM8650 LPASS CPU driver
      ASoC: qcom: sdw: allow LPASS_CDC_DMA_WSA_RX0 as soundwire dai
      ASoC: qcom: sc8280xp: allow using the sc8280xp card with lpass-cpu

Neo Chang (4):
      ASoC: dt-bindings: nuvoton,nau8310: Add NAU83G10
      ASoC: codecs: nau8310: Add support for NAU83G10 amplifier
      ASoC: nau8310: Propagate error code from nau8310_clock_config()
      ASoC: nau8310: Add support for NAU83G10VGT

Niranjan H Y (2):
      ASoC: tac5xx2-sdw: add missing 2-byte registers to tac_sdca_mbq_size()
      ASoC: sdw_utils: limit tac5xx2 speaker volume to 0 dBFS

Olivier Louvignes (5):
      ASoC: dt-bindings: ingenic,aic: Add the X1600
      ASoC: jz4740-i2s: Add support for the X1600
      ASoC: cs43130: Drop only the clock reference hw_params() took
      ASoC: cs43130: Take the frame layout from set_tdm_slot()
      ASoC: jz4740-i2s: Explain the X1600 capture divider field

Olivier Moysan (3):
      ASoC: stm32: spdifrx: Stop control DMA on setup errors
      ASoC: stm32: spdifrx: Balance refcount on control sync failure
      ASoC: stm32: spdifrx: Stop control DMA before disabling kclk

Parsa Jafari (1):
      ASoC: codecs: wcd937x: Use gpiod_set_value_cansleep() for the reset GPIO

Paul Menzel (1):
      ALSA: pcsp: Only autoload if the pcspkr input driver is disabled

Peng Fan (1):
      ASoC: imx-audmux: Convert to subsys_platform_driver()

Pengpeng Hou (9):
      ASoC: nau8821: restore safe state after resume errors
      ASoC: nau8824: restore safe state after resume errors
      ASoC: nau8825: restore safe state after resume errors
      ASoC: rt5663: restore safe state after resume errors
      ASoC: rt5682s: restore safe state after resume errors
      ASoC: rt5682: restore safe state after resume errors
      ASoC: wm8978: restore safe state after resume errors
      ASoC: rt5640: restore safe state after resume errors
      ASoC: rt5677: restore safe state after resume errors

Perry Dale (2):
      ASoC: qcom: q6apm-dai: queue playback buffers only while the graph runs
      ASoC: qcom: q6apm-dai: keep a playback stream running across a PCM reset

Petr Mrázek (1):
      ALSA: usb-audio: Add skip_iface_setup quirk for Steinberg UR44

Phil McSwiggan (1):
      ALSA: hda/realtek: Fix woofer bass on Dell Inspiron 16 7640 2-in-1

Piotr Golonka (1):
      ALSA: usb-audio: Fix MIDI ports for Roland FANTOM-6/7/8

Poojitha N (1):
      ASoC: amd: acp: add RT766 SoundWire machine entries for ACP7.F

Prasad Kumpatla (4):
      ASoC: dt-bindings: qcom: Add Hawi LPASS macro codecs
      ASoC: dt-bindings: qcom: Add Maili LPASS macro codecs
      ASoC: qcom: lpass-tx-macro: Add support for Hawi
      ASoC: qcom: lpass: Add support for Hawi

Qianghua Wang (2):
      ASoC: sdw_utils: senary: handle a missing name_prefix
      ASoC: sn624x: skip DMIC when ACPI DisCo has no MIC function

Qianhui Xu (2):
      ASoC: dt-bindings: awinic,aw88395: add the AW88461 variant
      ASoC: codecs: aw88461: add the Awinic AW88461 speaker amplifier driver

Rafael Diniz (1):
      ASoC: wm8731: use one sample width for both directions

Rafael Gago (1):
      ALSA: hdsp: allow sample rate changes from hw_params

Ravulapati Vishnuvardhan Rao (1):
      ASoC: soc-core: Increase the channel map size

Ricardo Rivera-Matos (7):
      ASoC: dt-bindings: cs35l45: Adds ABPE properties
      ASoC: cs35l45: Adds support for ABPE feature
      ASoC: dt-bindings: cs35l45: Adds Boost BPE properties
      ASoC: cs35l45: Adds Boost BPE configuration
      ASoC: dt-bindings: cs35l45: Tidy up BPE changes
      ASoC: dt-bindings: cs35l45: Adds Aux noise gate properties
      ASoC: cs35l45: Adds support for Aux NGATE feature

Riccardo Mereu (3):
      ASoC: qcom: q6afe: do not report the unvote response as unknown
      ASoC: codecs: pm4125: add compander channels to the RX channel table
      ASoC: qcom: sm8250: support 32-bit MI2S slots

Richard Fitzgerald (22):
      ASoC: cs35l56: Use Disco FEID and FEV to qualify firmware filenames
      ASoC: cs35l56: Add KUnit tests for FEID and FEV firmware names
      ASoC: cs35l56: Add KUnit test that widget init doesn't write ASP registers
      ASoC: cs35l56-shared: Add KUnit test cases for ASP config register writes
      ASoC: cs35l56: Remove SDW1 TX source controls and widgets
      ASoC: cs35l56: Rename the DP3 DAI to cs35l56-ot127
      ASoC: cs35l56: Eliminate trivial regmap patch
      ASoC: cs35l56: Add test that probe() doesn't write SDW mux registers
      ASoC: cs35l56: Make SoundWire DP3 mixer registers volatile
      ASoC: cs35l56-test: Initialize DP3 mixer registers in mock regmap
      ASoC: cs35l56: Volume/Mute/Posture controls don't need to wait for dsp_work
      firmware: cs_dsp: Resize members of cs_dsp_coeff_ctl to save bytes
      firmware: cs_dsp: Store control cache data in struct cs_dsp_coeff_ctl
      ASoC: cs35l56: Add module parameter to allow factory calibration
      ASoC: cs35l56: Use RUNTIME_PM_OPS() instead of SET_RUNTIME_PM_OPS()
      ASoC: cs35l56: Delete bogus dev_err() in cs35l56_runtime_resume_common()
      firmware: cs_dsp: Split coeff block header and footer into separate structs
      ASoC: cs35l56: Remove set_tdm_slot() callback from SoundWire DAI
      ASoC: cs35l56: Use snd_sdw_params_to_config()
      ASoC: cs35l56: Merge the SoundWire DAI hw_params() callbacks
      ASoC: cs35l56: Rename SoundWire DP defines to their SDCA terminal names
      ASoC: cs35l56: Remove symmetric_rate on unidirectional DAIs

Rob Herring (Arm) (1):
      ASoC: dt-bindings: mediatek: Fix MT8186 child node names

Romain TISSERAND (3):
      ASoC: dt-bindings: realtek,rt5631: Add the optional MCLK
      ASoC: codecs: rt5631: Enable the optional MCLK
      ASoC: sun8i-codec-analog: Add the headphone inversion switches

Roman Smr¾ (4):
      ASoC: pcm179x: Refactor regmap value lookup
      ASoC: pcm179x: Add left-justified formats for pcm1792a
      ASoC: pcm179x: Add compatible string for pcm1796 and spi_ids entry
      ASoC: pcm179x: Add support for pcm1975

Rong Zhang (4):
      ALSA: usb-audio: Unify dB scale override
      ALSA: usb-audio: Apply MV-SILICON linear volume quirk per mixer
      ALSA: usb-audio: Add dB scale quirk for an AB13X variant
      ALSA: usb-audio: Add dB scale quirk for Xiaomi Speaker Mini

Salih Efe Ergür (2):
      ALSA: hda/realtek: Fix headset microphone on ASUS UM5606WA
      ALSA: hda/realtek: Limit microphone gain on ASUS UM5606WA

Sanghyun Park (1):
      ALSA: seq: Close a re-opened queue timer before freeing the queues

Sasha Levin (1):
      ALSA: seq: Send the UMP client name change event in atomic mode

Shao Kaixin (1):
      ALSA: hda/realtek: Fix headphone hiss on ThinkPad X1 Carbon Gen 6

Shao Mingyin (5):
      ASoC: rsnd: fix NULL dereference when remote port has no endpoint
      ASoC: wcd9335: fix SLIM interface device double-put on error paths
      ASoC: rockchip: rk3399_gru_sound: fix codec node reference leak
      ASoC: sun8i-codec: fix bus clock leak in runtime resume error path
      ASoC: rsnd: fix SSIU node reference leak in rsnd_dma_of_path

Shawn Guo (1):
      ASoC: qcom: sc8280xp: Derive TDM channels from DT mask

Sheetal (2):
      ASoC: tegra: Update ASRC ratio controls
      ASoC: tegra: Cache ASRC ratios until streams are active

Shenghao Ding (7):
      ASoC: tas2781: add TAS2573 register definitions header
      ASoC: tas2781: add realtime speaker protection data control for TAS2573
      ASoC: tas2781: Refactor TAS2573 calibration status read
      ASoC: tas2781: read TAS2573 status registers by entry length
      ASoC: tas2781: Add TDM detection status to calibration status dump
      ASoC: tas2781: fix wrong page address of TAS2573 realtime registers
      ASoC: tas2781: Remove redundant ppc3_mapping_table

Shengjiu Wang (13):
      ASoC: fsl_asrc_dma: fix error handling for DMA channel retrieval
      ASoC: SOF: imx8: Switch imx8ulp DSP control to reset framework
      ASoC: fsl_easrc: reset prefilter exponent adjustments
      ASoC: fsl_easrc: select prefilter stage when restoring coefficients
      ASoC: soc-core: Drop the phandle reference if DAI lookup fails
      ASoC: soc-core: Release the phandle reference after DAI name lookup
      ASoC: fsl_easrc: retain and release the firmware image
      ASoC: fsl_xcvr: Check the IRQ status read result
      ASoC: fsl_easrc: check interrupt status read errors
      ASoC: fsl_sai: Enter cache-only mode before disabling clocks
      ASoC: imx-card: Release DAI link node references on teardown
      ASoC: ak4458: Balance shared reset on register sync failure
      ASoC: fsl_easrc: Restore cache-only mode on resume failure

Silvio Unkovic (1):
      ALSA: usb-audio: Add quirks for Sony PlayStation Eye

Siva Subramanian Ravi Saravanan (6):
      ASoC: soc-acpi: move common SOF topology helpers
      ASoC: amd: acp: add SOF function topology support
      ASoC: amd: acp: always append the DAI type to SoundWire DAI link names
      ASoC: amd: acp: enable function topologies for ACP7.B and ACP7.F SoundWire
      ASoC: SOF: amd: acp7x: enable ACPI target power states
      ASoC: SOF: amd: acp7x: reload firmware from disk on S4 resume

Sreeraj S Kurup (29):
      ALSA: pcm: Fix source frame count calculation
      ALSA: core: Validate device type for dynamic minors
      ALSA: control: Trim whitespace from sysfs input
      ALSA: control: Synchronize LED mode accesses
      ALSA: control: Fix parsing of numeric fields
      ALSA: control: Validate element info in compat ioctl
      ALSA: jack: Fix jack control cleanup on error paths
      ALSA: core: Validate card indices in lookup helpers
      ALSA: dmaengine: Check DMA submission errors
      ALSA: compress: Fix task resource leak on copy_to_user() failure
      ALSA: pcm: Fix incorrect numerator selection in snd_interval_ratden()
      ALSA: pcm: Avoid reading beyond ELD monitor name
      sound: core: Check return value of device_create()
      ALSA: core: Reject zero major number
      ALSA: vmaster: Restore follower values on put failure
      ALSA: vmaster: Check follower callback errors
      ALSA: atmel: ac97c: fix reset GPIO error handling
      ALSA: aoa: Return ENODEV when no sound card is available
      ALSA: aoa: Fix GPIO notification IRQ cleanup
      ALSA: aoa: Fix codec unregister handling
      ALSA: vmaster: Retry follower initialization on failure
      ALSA: hda: Fix shortname truncation warning
      ALSA: hda: cix-ipbloq: Fix shortname truncation warning
      ALSA: hda: tegra: Fix shortname truncation warning
      ALSA: hda: Use readl() to read PPCTL register
      ALSA: hda: intel: Validate master count before creating link mask
      ALSA: hda: Validate codec address before executing verb
      ALSA: hda: Reset jack_detect on failure
      ALSA: hda: Validate codec address in get_response

Srinivas Kandagatla (9):
      ASoC: qcom: q6asm: fix 24-bit PCM level via media format V4/V5
      ASoC: qcom: q6dsp: add S24_LE and S32_LE to MI2S playback DAIs
      ASoC: codecs: lpass-rx-macro: handle LPASS_CODEC_VERSION_2_9
      ASoC: dt-bindings: qcom: Add Glymur LPASS macro codecs
      ALSA: pcm: Add snd_pcm_add_named_chmap_ctls() for custom control names
      ASoC: SDCA: don't narrow DAI channels by port mask on DPCM BE links
      ASoC: qcom: common: setup fe dais before be dais
      ASoC: SDCA: add sdca_asoc_dai_is_pdm() helper
      ASoC: SDCA: class_function: mark PDM data-port terminals

Stefan Ghetu (1):
      ASoC: SOF: keep the topology module parameter on DT platforms

Stephan Lensky (4):
      ASoC: max98390: Move register definitions to include/sound
      ALSA: hda: Add MAX98390 side codec driver
      ALSA: hda/realtek: Add MAX98390 fixup for Samsung Galaxy Book5 Pro
      ALSA: hda: max98390: Record the global disable time after the write

Sungwoo Kim (2):
      ALSA: hda: remove unused chain_id entries from fixups
      ASoC: Intel: sof_es8336: Fix missing GPIO mapping terminator

Suyuan Wang (15):
      ALSA: sis7019: Don't shift the voice IRQ status by 32
      ALSA: emu10k1: Require CAP_SYS_ADMIN for SNDRV_EMU10K1_IOCTL_PCM_POKE
      ALSA: mixart: Don't touch the mailbox when the BAR mapping failed
      ASoC: SOF: ipc4-mtrace: fix the wrapped read when the user buffer is short
      ALSA: usx2y: Kill submitted URBs when usb_stream_start() fails
      ASoC: arizona-jack: Finish HPDET and reset state when disabling jack detection
      ASoC: arizona-jack: Keep the device resumed while disabling jack detection
      ASoC: arizona-jack: Use arizona_stop_mic() when disabling jack detection
      ASoC: arizona-jack: Put the micd-pol GPIO only after the component is gone
      ASoC: Intel: bytcr_wm5102: Disable jack detection on exit
      ASoC: Intel: bytcht_cx2072x: Disable jack detection on exit
      ASoC: Intel: bytcht_es8316: Disable jack detection on exit
      ASoC: Intel: bytcr_rt5640: Disable jack detection on exit
      ASoC: rt5651: Don't disable the IRQ twice when disabling jack detection
      ASoC: Intel: bytcr_rt5651: Disable jack detection on exit

Svyatoslav Ryhel (11):
      ASoC: dt-bindings: nvidia,tegra-audio: Consolidate all codec support into a single schema
      ASoC: dt-bindings: maxim,max98088: Document #sound-dai-cells property
      ASoC: dt-bindings: realtek,rt5631: Document #sound-dai-cells property
      ASoC: dt-bindings: wlf,wm8903: Document #sound-dai-cells property
      ASoC: dt-bindings: wlf,wm8994: Update #sound-dai-cells property
      ASoC: dt-bindings: nvidia,tegra20/tegra30: Document #sound-dai-cells property
      ASoC: dt-bindings: Document FM34NE DSP
      ASoC: codecs: Add support for Fortemedia FM34NE DSP
      ASoC: tegra: Consolidate remaining separate codec machine drivers into tegra_asoc_machine
      ASoC: tegra: Generalize forced DAPM pin enabling via tegra_asoc_data
      ASoC: tegra: Reorder the codec structures and sort the machine OF match table alphabetically

Syed Saba Kareem (2):
      ASoC: amd: acp: add Cirrus SoundWire configs for ACP7.F
      ASoC: amd: acp: add SoundWire speaker quirks for Dell platforms

Takashi Iwai (19):
      ALSA: pcm: oss: Compare max buffer size in bytes
      ALSA: pcm: Prevent PCM hw_params & co during mmap on OSS, too
      ALSA: pcm: Cover buffer access gate in all read/write ioctls
      Revert "ALSA: pcm: Prevent PCM hw_params & co during mmap on OSS, too"
      ALSA: pcm: oss: Serialize concurrent reads/writes
      ALSA: pcm: oss: Disallow multiple mmaps
      ALSA: pcm: oss: Prevent mmap while reading/writing
      ALSA: pcm: oss: Don't process after reset
      ALSA: pcm: oss: Rearrange sanity checks and VM_READ setup
      ALSA: pcm: oss: Set DSP_CAP_MMAP only when mmap-capable
      ALSA: pcm: oss: Change runtime->access properly on mmapping
      ALSA: pcm: oss: Unlock temporarily around schedule() in snd_pcm_oss_sync1()
      ALSA: pcm: oss: Use snd_pcm_lib_get_and_xfer() for snd_pcm_oss_sync()
      ALSA: pcm: oss: Fix races at preparing substreams
      ALSA: pcm: oss: Temporarily unlock during readv/writev calls
      ALSA: pcm: oss: Fix locking in snd_pcm_oss_sync() around writing out
      ALSA: seq: Call snd_seq_timer_open() and close() directly
      ALSA: seq: Don't assign to the queue during deletion
      ALSA: pcm: oss: Fix inconsistent runtime->oss.period_ptr

Tang Bin (4):
      ASoC: Intel: bytcr_rt5640: Add missing return after put_device()
      ASoC: qcom: storm: Fix of_node_put leak on error path
      ASoC: pcm512x: fix SCLK/supplies leak on resume failure
      ASoC: qdsp6: q6routing: Fix memory leak on probe failure

Temitope obabi (2):
      ASoC: Intel: Remove unused sst_ipc_inbox_rdata tracepoint
      ASoC: Intel: Remove unused intel-sst.h trace header

Thorsten Blum (2):
      ALSA: info: Use scnprintf() in snd_info_card_create()
      ALSA: timer: Simplify snd_timer_user_tselect()

Tian Xuechen (1):
      ASoC: wm_adsp: Fix potential host buffer region leak

Trevor Wu (15):
      ASoC: mediatek: common: add memif and IRQ parameters
      ASoC: mediatek: mt8188: drop channel number register write
      ASoC: mediatek: mt8195: drop channel number register write
      ASoC: mediatek: mt8196: drop channel number register write
      ASoC: mediatek: mt8901: add register definitions
      ASoC: mediatek: mt8901: add channel merge support
      ASoC: mediatek: mt8901: add memif and IRQ helpers
      ASoC: mediatek: mt8901: add front-end DAIs
      ASoC: mediatek: mt8901: add mixer controls, DAPM widgets and routes
      ASoC: mediatek: mt8901: add memif data, regmap and IRQ handling
      ASoC: mediatek: mt8901: add SoundWire DAI
      ASoC: mediatek: mt8901: add probe
      ASoC: mediatek: mt8901: add SoundWire legacy machine driver
      ASoC: mediatek: mt8901: set the card SSID from the machine parameters
      ASoC: mediatek: mt8901: add Kconfig and Makefile

Tristan Madani (7):
      ASoC: rt5668: cancel delayed works on component removal
      ASoC: rt5659: cancel jack_detect_work on component removal
      ASoC: twl6040: cancel headset jack work on component removal
      ASoC: wm8994: drain delayed works on remove and probe error
      ASoC: rt5668: initialize calibrate_mutex before first use
      ASoC: rt5659: fix teardown order and stale state across card rebind
      ASoC: rt5668: fix teardown order and stale state across card rebind

Val Packett (4):
      ASoC: dt-bindings: qcom,wcd937x: Add USB-C graph properties
      ASoC: codecs: wcd937x: add USB Type-C analog audio mux support
      ASoC: codecs: wcd-mbhc: guard against NULL cfg in typec_report_(un)plug
      ASoC: codecs: wcd939x: fix ref leak and NULL deref with USB-C audio

Valerio Setti (7):
      ASoC: fsl: imx-sgtl5000: release codec clock right after reading its rate
      ASoC: dt-bindings: add amlogic,gxbb-audin
      ASoC: meson: build gx-formatter as a separate module
      ASoC: meson: aiu-encoder-i2s: ensure clk divider gets disabled in hw_free
      ASoC: meson: add AUDIN driver
      ASoC: meson: aiu: add I2S Capture DAI
      ASoC: meson: gx-card: add support for audin FIFO

Venkat Yadlapati (6):
      ASoC: dt-bindings: Add NXP TFA9865 amplifier
      ASoC: codecs: Add NXP TFA9865 amplifier driver
      ASoC: dt-bindings: qcom,sm8250: Add Motorola Signature sound card
      ASoC: qcom: sc8280xp: Add Motorola Signature sound card
      ASoC: dt-bindings: Add NXP TFA9865 amplifier
      ASoC: codecs: Add NXP TFA9865 amplifier driver

Vijendar Mukunda (18):
      ASoC: amd: acp: fix missing cleanup on devm_kasprintf() failure in mc_probe()
      ASoC: amd: acp: fix missing cleanup on devm_kasprintf() failure in legacy SDW machine driver
      ASoC: amd: sdw: remove unused ACP63_SDW_MAX_CPU_DAIS define
      ASoC: amd: acp: add ACP7.B/7.F SoundWire link count for machine driver
      ASoC: amd: acp: add ACP7.B/7.F SoundWire DAI link support
      ASoC: amd: acp: add PDM controller selection for ACP7.B/7.F SoundWire machine driver
      ASoC: amd: acp: log ASOC_SDW_ACP_DMIC1 quirk in SOF SoundWire machine driver
      ASoC: amd: acp: enable DMIC DAI link based on PDM controller selection
      ASoC: amd: acp: move ignore_internal_dmic gate to DMIC enable condition
      ASoC: amd: acp: add DMIC components string for SOF SoundWire machine driver
      ASoC: amd: acp: set PCI subsystem ID for SOF SoundWire machine driver
      ASoC: amd: acp: fix MODULE_AUTHOR missing closing angle bracket
      ASoC: amd: acp: add ACPI machine tables for ACP7.F SoundWire
      ASoC: SOF: amd: add alt_machines for ACP7.F SOF SoundWire
      ASoC: amd: acp: add SoundWire machine table for ACP7.B platform
      ASoC: SOF: amd: register SoundWire alt_machines for ACP7.B
      ASoC: amd: acp: fix adr_device naming in ACP7.x ACPI match table
      ASoC: amd: acp: document PDM controller topology for ACP7.B/7.F

Vladyslav Tymoshchuk (1):
      ASoC: codecs: aw88261: complete the start at trigger time

Vytautas Liuolia (1):
      ALSA: usb-audio: Add quirk for VF0790

Weidong Wang (1):
      ASoC: SOF: debug: Fix out-of-bounds read in sof_dfsentry_read()

Wentao Liang (15):
      ASoC: audio-graph-card2: fix device node leaks in graph_count_c2c()
      ASoC: codecs: madera: release runtime PM ref on FLL config failure
      ASoC: fsl: imx-sgtl5000: drop codec device reference after probe
      ASoC: Intel: sof_cirrus_common: release the physical device reference
      ASoC: qcom: q6apm-dai: close the graph when PCM open fails
      ASoC: qcom: q6apm-dai: close the graph when compress open fails
      ASoC: qcom: q6usb: put the AFE port after sending the USB parameters
      ASoC: sti: fix the player clock reference leak
      ASoC: rt5677: register the GPIO chip through devm
      ASoC: SOF: amd: fix leaks when SoundWire probe fails
      ASoC: samsung: snow: release the I2S bus clock if registration fails
      ASoC: fsl: imx-audio-rpmsg: unregister platform devices on probe failure
      ASoC: stm32: spdifrx: keep the control DMA channel on config failure
      ASoC: samsung: i2s: unregister the secondary device when attach fails
      ASoC: fsl-asoc-card: drop the ASRC device reference on probe exit

XinCheng Wang (1):
      ASoC: SOF: Intel: Pair platform ops initialization with cleanup

Xincheng Wang (1):
      ALSA: emux: register only the hwdep device in snd_emux_init_hwdep()

Xinyu Wei (2):
      ALSA: usb-audio: name the interfaces of the Steinberg UR22C
      ALSA: usb-audio: fix the format bits of the Steinberg UR22C

Xu Rao (2):
      ALSA: cs8427: read the PCM stream IEC958 status from its own buffer
      ALSA: intel8x0: keep AC97 PCM descriptors for ICH4 capture

Yang Siyuan (1):
      ASoC: rockchip: i2s-tdm: add I2S_XFER to register defaults

Yannick Müller (2):
      ALSA: usb-audio: Limit the depth of the clock topology walk
      ALSA: usb-audio: Limit the unit nesting depth in the mixer parser

Yaohan Li (2):
      ASoC: rt5645: stop jack detection on component remove
      ASoC: rt5645: stop timer and delayed works on probe error

Ye Weihua (3):
      ASoC: SOF: ipc4-control: Fix out-of-bounds backup restore in bytes ext put
      ASoC: SOF: topology: Free bytes control backup on unload
      ASoC: SOF: ipc4-control: Rebuild replay message after restoring data

Yifei Gao (3):
      ALSA: hdsp: Serialize control_register updates in MIDI input paths
      ALSA: hdspm: Take hdspm->lock when masking MIDI interrupts in IRQ handler
      ALSA: hda: beep: Cancel beep work at disconnect when beep is disabled

Yige Jiang (6):
      ASoC: fsl: pcm030: release the platform node reference
      ASoC: cpcap: use the platform OF node setter
      ASoC: samsung: snow: Fix private data and node cleanup on remove
      ASoC: SDCA: keep runtime PM balanced in fdl_owner_handler()
      ASoC: sdw_utils: Drop rt_sdca_jack codec device reference on exit
      ASoC: sdw_utils: Drop senary_sdca_jack codec device reference on exit

Yogesh Gaur (1):
      ALSA: oxygen: Xonar DG(X): use s8 for the capture volumes

Yong Zhang (1):
      ASoC: qcom: q6apm/q6prm: publish driver data with release semantics

YuanZhe Liu (5):
      ALSA: line6: Stop URBs synchronously via sync_stop callback
      ALSA: 6fire: Don't resubmit an active MIDI URB
      ALSA: 6fire: Don't resubmit an active PCM out URB
      ALSA: caiaq: Serialize audio stream start and stop
      ALSA: line6: Fix endless MIDI transmit loop on closed substream

Yuanfu Xie (7):
      ALSA: pcxhr: allocate the common RMH before requesting the IRQ
      ALSA: atmel: ac97c: request IRQ after chip state initialization
      ALSA: korg1212: request the shared IRQ after initializing the MMIO pointers
      ALSA: mixart: init mgr->lock before requesting threaded IRQ
      ASoC: ti: omap-mcbsp-st: init st_data before exposing st_taps
      ASoC: stm32: i2s: register mclk after the regmap
      ASoC: xilinx: xlnx_spdif: init wait queue before the IRQ

Yuansheng Yang (1):
      ASoC: SOF: Intel: hda-codec: fix double put_device() on registration error

Yuehong Wu (1):
      ASoC: tlv320adcx140: zero-initialize the GPI configuration array

Yuho Choi (1):
      ALSA: virtio: cancel control messages after resetting the device

Yuwei Chen (4):
      ASoC: kirkwood: armada-370-db: fix device node leak in probe
      ASoC: ti: omap-abe-twl6040: fix device node leak in probe
      ASoC: samsung: smdk_wm8994: fix device node leak in probe
      ASoC: mediatek: mt2701-cs42448: fix device node leak in probe

Zhang Yi (2):
      ASoC: codecs: ES8389: Modify the startup configuration
      ASoC: codecs: ES8389: Fix CSM_JUMP write condition

Zhangfei Gao (1):
      ASoC: qcom: audioreach: support multichannel PCM formats

Zhao Feng (1):
      ASoC: qcom: qdsp6: Fix device node leaks when parsing "iommus" phandle

Zhiqi Zhang (3):
      ASoC: codecs: pm4125: check component match allocation
      ASoC: codecs: wcd937x: check component match allocation
      ASoC: codecs: wcd939x: check component match allocation

Zhu Jun (10):
      ASoC: pxa-ssp: Release the SSP port when clock lookup fails
      ASoC: cs48l32: Release the runtime PM reference on IRQ read errors
      ASoC: audio-graph-card2: Release multi-link ports references
      ASoC: lm49453: Use DMIC2R Switch for the HPR DMIC2 Right route
      ASoC: max98520: Handle reset and register restore errors on resume
      ASoC: es9356: Handle register cache sync failures on resume
      ASoC: qcom: lpass: Propagate IRQ lookup errors
      ASoC: ak4535: Fix AUX input DAPM routes
      ASoC: imx-audmix: Balance SAI node references with devres
      ASoC: sti: uniperif: Propagate the IRQ lookup error

Ziheng Wei (2):
      ALSA: usx2y: do not clear urb->transfer_flags after usb_submit_urb()
      ASoC: codecs: pm4125: use request_threaded_irq() for watchdog IRQs

bui duc phuc (129):
      ASoC: hisilicon: Remove redundant bit clearing
      ASoC: hisilicon: Disable clocks in reverse order
      ASoC: google: Fix frame size calculation in pointer callback
      ASoC: google: Propagate platform_get_irq() errors
      ASoC: google: Remove redundant error message
      ASoC: img: img-i2s-in: Fix clock leak on probe failure
      ASoC: img: img-spdif-in: Fix clock leak on probe failure
      ASoC: loongson: Fix IISConfig0 update in hw_params for rev 1
      ASoC: loongson: Use FIELD_PREP() for register fields
      ASoC: loongson: Handle clock enable errors in set_fmt
      ASoC: img: img-i2s-out: Fix double clock disable on probe failure
      ASoC: img: img-spdif-out: Fix double clock disable on probe failure
      ASoC: codec: cs4341: Handle hw_params return value
      ASoC: codecs: si476x: Handle hw_params return value
      ASoC: codecs: tfa989x: Handle hw_params return value
      ASoC: codecs: wm8994: Handle hw_params return value
      ASoC: codecs: ntp8918: Fix hw_params return values
      ASoC: codecs: ntp8835: Fix hw_params return values
      ASoC: kirkwood: kirkwood-i2s: Fix error handling for resource mapping
      ASoC: kirkwood: kirkwood-i2s: Improve error handling in probe
      ASoC: kirkwood: kirkwood-i2s: Check return value of clk_prepare_enable()
      ASoC: kirkwood: kirkwood-i2s: Disable extclk on internal clk error
      ASoC: kirkwood: kirkwood-i2s: Disable clocks in reverse order in remove()
      ASoC: mediatek: mt8196: Ensure the DAI is marked as started on success
      ASoC: fsl_sai: Fix PM QoS cleanup on resume failure
      ASoC: fsl_sai: Use optional clock getter for MCLKs
      ASoC: fsl_sai: Remove redundant error messages
      ASoC: fsl_sai: Propagate device tree property read errors
      ASoC: fsl_sai: Drop redundant dataline mask AND
      ASoC: fsl_sai: Warn if TE/RE does not clear on disable
      ASoC: fsl_sai: Clarify fsl_sai_dir_is_synced() documentation
      ASoC: fsl_sai: Check regmap_read() return value in ISR
      ASoC: fsl_sai: Reject bclk ratio smaller than slot width
      ASoC: fsl_sai: Don't write CHMOD to the other direction's xCR4
      ASoC: sunxi: sun50i-dmic: Reorder clock enable sequence
      ASoC: sunxi: sun4i-spdif: Use guard() for spin locks
      ASoC: sunxi: sun4i-spdif: Resume device before kcontrol register access
      ASoC: sunxi: sun4i-spdif: Reorder clock enable sequence
      ASoC: fsl_sai: Make fsl_sai_reset_hw() return void
      ASoC: fsl_sai: Report dataline configuration read errors
      ASoC: dwc: Fix bit clock rate in TDM mode
      ASoC: dwc: Fix error handling in dw_i2s_set_fmt()
      ASoC: dwc: Fix channels_max derived from COMP_PARAM_1
      ASoC: dwc: Fix DMA fifo_size calculation
      ASoC: dwc: Propagate optional IRQ lookup errors
      ASoC: dwc: Remove redundant error messages
      ASoC: atmel-i2s: Use devm_clk_get_enabled() for pclk
      ASoC: atmel-i2s: Fix I2SC_WS slot width configuration
      ASoC: fsl: lpc3xxx-i2s: Simplify error handling
      ASoC: fsl: lpc3xxx-i2s: Fix DMA depth configuration
      ASoC: fsl_asrc: Improve probe error handling
      ASoC: fsl_asrc: Fix handling of deferred spba clock
      ASoC: fsl_asrc: Fix runtime PM usage count on init failure
      ASoC: fsl_asrc: Request the IRQ after the device is initialized
      ASoC: fsl_asrc: Use devm for runtime PM cleanup
      ASoC: fsl_asrc: Use devm for m2m cleanup
      ASoC: atmel: mchp-i2s-mcc: Use devm_clk_get_optional() for gclk
      ASoC: atmel: mchp-i2s-mcc: Use devm_clk_get_enabled() for pclk
      ASoC: atmel: mchp-i2s-mcc: Request IRQ after enabling pclk
      ASoC: atmel-classd: Simplify probe error handling
      ASoC: atmel-classd: Enable pclk during probe
      ASoC: atmel: mchp-pdmc: Clear busy_stream in hw_free()
      ASoC: adi: axi-i2s: Use devm_clk_get_enabled()
      ASoC: adi: axi-spdif: Use devm_clk_get_enabled()
      ASoC: cirrus: ep93xx-i2s: Simplify platform_get_irq() error check
      ASoC: cirrus: ep93xx-i2s: Use devm_clk_get()
      ASoC: atmel: mchp-spdifrx: Improve probe error handling
      ASoC: atmel: mchp-spdifrx: Use devm helpers for runtime PM
      ASoC: atmel: mchp-spdifrx: Move IRQ request after runtime PM setup
      ASoC: atmel: mchp-spdifrx: Propagate runtime PM errors in ulock get
      ASoC: stm32: i2s: Use devm helpers and drop remove callback
      ASoC: atmel: mchp-pdmc: Mark IMR as volatile
      ASoC: atmel: mchp-spdiftx: Mark interrupt registers as volatile
      ASoC: atmel: mchp-spdiftx: Improve probe error handling
      ASoC: atmel: mchp-spdiftx: Use devm helpers for runtime PM
      ASoC: atmel: mchp-spdiftx: Move IRQ request after runtime PM setup
      ASoC: atmel: mchp-spdifrx: Fix 16-bit big-endian format check
      ASoC: atmel: mchp-spdifrx: Preserve MR defaults in hw_params
      ASoC: tegra: asrc: Use devm_pm_runtime_enable()
      ASoC: tegra: tegra186_dspk: Use devm_pm_runtime_enable()
      ASoC: tegra: tegra210_adx: Use devm_pm_runtime_enable()
      ASoC: tegra: tegra210_ahub: Use devm_pm_runtime_enable()
      ASoC: tegra: tegra210_amx: Use devm_pm_runtime_enable()
      ASoC: tegra: tegra210_dmic: Use devm_pm_runtime_enable()
      ASoC: tegra: tegra210_i2s: Use devm_pm_runtime_enable()
      ASoC: tegra: tegra210_mixer: Use devm_pm_runtime_enable()
      ASoC: tegra: tegra210_mvc: Use devm_pm_runtime_enable()
      ASoC: tegra: tegra210_ope: Use devm_pm_runtime_enable()
      ASoC: tegra: tegra210_sfc: Use devm_pm_runtime_enable()
      ASoC: stm32: spdifrx: Use devm helpers and drop remove callback
      ASoC: stm32: spdifrx: Enable clock before setting substream
      ASoC: codecs: ak4458: Use devm_pm_runtime_enable()
      ASoC: codecs: ak5558: Use devm_pm_runtime_enable()
      ASoC: fsl: fsl_aud2htx: Use devm_pm_runtime_enable()
      ASoC: fsl: aud2htx: Simplify probe error handling
      ASoC: bcm2835-i2s: Remove redundant clock start/stop in trigger path
      ASoC: bcm2835-i2s: Check clock enable return value
      ASoC: stm: stm32_adfsdm: Use devm helpers and drop remove callback
      ASoC: codecs: max98373-sdw: Use devm_pm_runtime_enable()
      ASoC: codecs: rt1308-sdw: Use devm_pm_runtime_enable()
      ASoC: codecs: rt1316-sdw: Use devm_pm_runtime_enable()
      ASoC: codecs: rt1318-sdw: Use devm_pm_runtime_enable()
      ASoC: codecs: rt712-sdca-dmic: Use devm_pm_runtime_enable()
      ASoC: codecs: rt715-sdca: Use devm_pm_runtime_enable()
      ASoC: codecs: rt715: Use devm_pm_runtime_enable()
      ASoC: codecs: rt766-sdca: Use devm_pm_runtime_enable()
      ASoC: codecs: rt766-sdca: Remove redundant devm cleanup
      ASoC: fsl_micfil: Fix regmap stuck in cache-only mode without runtime PM
      ASoC: fsl_micfil: Fix clock leak on probe error path
      ASoC: fsl_micfil: Simplify probe error handling
      ASoC: fsl_micfil: Use devm_pm_runtime_enable()
      ASoC: amd: ps: Use devm_pm_runtime_enable()
      ASoC: amd: ps: Simplify component registration
      ASoC: amd: raven: Use devm_pm_runtime_enable()
      ASoC: amd: raven: Preserve probe error codes
      ASoC: amd: renoir: Use devm_pm_runtime_enable()
      ASoC: amd: renoir: Preserve probe error codes
      ASoC: amd: vangogh: Use devm_pm_runtime_enable()
      ASoC: amd: vangogh: Remove redundant error messages
      ASoC: amd: yc: Use devm_pm_runtime_enable()
      ASoC: amd: yc: Simplify component registration
      ASoC: codecs: inno_rk3036: Use devm_clk_get_enabled()
      ASoC: codecs: msm8916-wcd-digital: Use devm_clk_get_enabled()
      ASoC: codecs: wm8994: Use devm_pm_runtime_enable()
      ASoC: codecs: cx2072x: Use devm_pm_runtime_enable()
      ASoC: codecs: da7213: Use devm_pm_runtime_enable()
      ASoC: codecs: rt5670: Use devm_pm_runtime_enable()
      ASoC: fsl_mqs: Use dev_err_probe() for initialization errors
      ASoC: fsl_mqs: Use devm_pm_runtime_enable()

doloers@hotmail.com (2):
      ASoC: codecs: wcd934x: capture needs the codec sysclk
      ASoC: codecs: wcd934x: do not leak SLIM channel bits across ports

laixiangwu (1):
      ASoC: mmp-sspa: Fix runtime PM refcount leak in mmp_sspa_open()

liruijian (1):
      ASoC: airoha: fix DAI node reference leak on an7581-wm8960 probe

renpanpan (1):
      ALSA: usb-audio: Fix card name for CVT Touch Device (1ff7:0f33)

---
 .../devicetree/bindings/dsp/asus,tf201-dsp.yaml    |   74 +
 .../bindings/sound/airoha,an7581-afe.yaml          |   19 +-
 .../bindings/sound/airoha,an7581-pcm.yaml          |   52 +
 .../bindings/sound/amlogic,g12a-toacodec.yaml      |    1 +
 .../bindings/sound/amlogic,gxbb-audin.yaml         |   69 +
 .../devicetree/bindings/sound/awinic,aw8738.yaml   |   18 +-
 .../devicetree/bindings/sound/awinic,aw88395.yaml  |   11 +
 .../devicetree/bindings/sound/cirrus,cs35l45.yaml  |  450 ++-
 .../devicetree/bindings/sound/cix,sky1-i2s-mc.yaml |  119 +
 .../devicetree/bindings/sound/cix,sky1-i2s-sc.yaml |   89 +
 .../devicetree/bindings/sound/everest,es7202.yaml  |   56 +
 .../devicetree/bindings/sound/everest,es8316.yaml  |   12 +-
 .../devicetree/bindings/sound/fsl-asoc-card.yaml   |    1 +
 .../devicetree/bindings/sound/ingenic,aic.yaml     |    1 +
 .../bindings/sound/irondevice,ma5311.yaml          |   84 +
 .../devicetree/bindings/sound/maxim,max98088.yaml  |    8 +-
 .../sound/mt8186-mt6366-da7219-max98357.yaml       |    2 +-
 .../sound/mt8186-mt6366-rt1019-rt5682s.yaml        |    2 +-
 .../devicetree/bindings/sound/nuvoton,nau8310.yaml |  186 ++
 .../devicetree/bindings/sound/nuvoton,nau8810.yaml |   51 +
 .../bindings/sound/nvidia,tegra-audio-alc5632.yaml |   74 -
 .../bindings/sound/nvidia,tegra-audio-common.yaml  |   92 -
 .../bindings/sound/nvidia,tegra-audio-complex.yaml |  235 ++
 .../bindings/sound/nvidia,tegra-audio-cpcap.yaml   |   90 -
 .../sound/nvidia,tegra-audio-max9808x.yaml         |   95 -
 .../sound/nvidia,tegra-audio-max98090.yaml         |   97 -
 .../bindings/sound/nvidia,tegra-audio-rt5631.yaml  |   85 -
 .../bindings/sound/nvidia,tegra-audio-rt5640.yaml  |   84 -
 .../bindings/sound/nvidia,tegra-audio-rt5677.yaml  |  100 -
 .../sound/nvidia,tegra-audio-sgtl5000.yaml         |   67 -
 .../sound/nvidia,tegra-audio-trimslice.yaml        |   33 -
 .../bindings/sound/nvidia,tegra-audio-wm8753.yaml  |   79 -
 .../bindings/sound/nvidia,tegra-audio-wm8903.yaml  |   93 -
 .../bindings/sound/nvidia,tegra-audio-wm8962.yaml  |   88 -
 .../bindings/sound/nvidia,tegra-audio-wm8994.yaml  |  110 -
 .../bindings/sound/nvidia,tegra-audio-wm9712.yaml  |   76 -
 .../bindings/sound/nvidia,tegra20-ac97.yaml        |    8 +-
 .../bindings/sound/nvidia,tegra20-i2s.yaml         |    8 +-
 .../bindings/sound/nvidia,tegra210-ahub.yaml       |    1 +
 .../bindings/sound/nvidia,tegra30-i2s.yaml         |    8 +-
 .../devicetree/bindings/sound/nxp,tfa9865.yaml     |   63 +
 .../devicetree/bindings/sound/qcom,lpass-cpu.yaml  |   74 +-
 .../bindings/sound/qcom,lpass-rx-macro.yaml        |   59 +-
 .../bindings/sound/qcom,lpass-tx-macro.yaml        |   46 +-
 .../bindings/sound/qcom,lpass-va-macro.yaml        |   50 +-
 .../bindings/sound/qcom,lpass-wsa-macro.yaml       |   29 +-
 .../devicetree/bindings/sound/qcom,sm8250.yaml     |    7 +
 .../devicetree/bindings/sound/qcom,wcd937x.yaml    |   15 +
 .../devicetree/bindings/sound/realtek,rt5631.yaml  |   16 +-
 .../devicetree/bindings/sound/ti,pcm512x.yaml      |    4 +
 .../devicetree/bindings/sound/ti,tas2557.yaml      |  158 ++
 .../bindings/sound/ti,twl4030-audio.yaml           |    8 +-
 .../devicetree/bindings/sound/trivial-codec.yaml   |    5 +-
 .../devicetree/bindings/sound/wlf,wm8741.yaml      |   77 +
 .../devicetree/bindings/sound/wlf,wm8903.yaml      |    8 +-
 .../devicetree/bindings/sound/wlf,wm8994.yaml      |    2 +-
 Documentation/devicetree/bindings/sound/wm8741.txt |   29 -
 .../bindings/sound/xlnx,audio-formatter.yaml       |   26 +-
 .../devicetree/bindings/sound/xlnx,spdif.yaml      |   54 +-
 .../devicetree/bindings/sound/xmos,xvf3500.yaml    |    2 +-
 Documentation/sound/alsa-configuration.rst         |   38 +-
 Documentation/sound/cards/pcmtest.rst              |   25 +-
 Documentation/sound/hd-audio/notes.rst             |    5 +
 Documentation/sound/kernel-api/alsa-driver-api.rst |    1 -
 Documentation/sound/soc/dpcm.rst                   |    1 +
 Documentation/sound/utimers.rst                    |    2 +-
 MAINTAINERS                                        |   36 +-
 drivers/acpi/scan.c                                |    2 +
 drivers/firmware/cirrus/cs_dsp.c                   |   83 +-
 drivers/firmware/cirrus/test/cs_dsp_mock_wmfw.c    |   30 +-
 drivers/firmware/cirrus/test/cs_dsp_test_bin.c     |    7 +-
 .../cirrus/test/cs_dsp_test_control_cache.c        |    5 +-
 drivers/firmware/cirrus/test/cs_dsp_test_wmfw.c    |    7 +-
 .../firmware/cirrus/test/cs_dsp_test_wmfw_error.c  |   20 +-
 drivers/hid/Kconfig                                |   22 +
 drivers/hid/Makefile                               |    1 +
 drivers/hid/hid-ids.h                              |    4 +
 drivers/hid/hid-quirks.c                           |    4 +
 drivers/hid/hid-topping.c                          |  716 +++++
 drivers/mfd/cs42l43.c                              |    2 +
 drivers/platform/x86/serial-multi-instantiate.c    |   13 +
 drivers/spi/spi-wpcm-fiu.c                         |    3 +
 drivers/staging/greybus/audio_helper.c             |   10 +-
 include/dt-bindings/sound/cs35l45.h                |   45 +
 include/dt-bindings/sound/qcom,lpass.h             |   24 +
 include/linux/firmware/cirrus/cs_dsp.h             |   13 +-
 include/linux/firmware/cirrus/wmfw.h               |   16 +-
 include/linux/mfd/arizona/pdata.h                  |   21 +-
 include/linux/mfd/cs42l43-regs.h                   |    2 +
 include/sound/aw88399.h                            |   14 +-
 include/sound/core.h                               |    7 +
 include/sound/cs35l56.h                            |    4 +-
 include/sound/dmaengine_pcm.h                      |    2 +-
 include/sound/gus.h                                |    1 -
 include/sound/hda_codec.h                          |    2 +-
 include/sound/hdaudio.h                            |    1 +
 include/sound/max98390.h                           |  656 +++++
 include/sound/opl3.h                               |    4 +-
 include/sound/pcm.h                                |   52 +-
 include/sound/pcm_oss.h                            |    3 +-
 include/sound/sb.h                                 |    4 -
 include/sound/sdca_asoc.h                          |   11 +-
 include/sound/soc-acpi.h                           |   34 +
 include/sound/soc-card.h                           |  123 +-
 include/sound/soc-component.h                      |   90 +-
 include/sound/soc-dai.h                            |    8 +-
 include/sound/soc-dapm.h                           |    6 +-
 include/sound/soc-topology.h                       |   12 +-
 include/sound/soc.h                                |  219 +-
 include/sound/tas2573-reg.h                        |  110 +
 include/sound/tas2781.h                            |   24 -
 include/sound/topping.h                            |   57 +
 include/trace/events/intel-sst.h                   |  156 -
 sound/aoa/core/alsa.c                              |    3 +-
 sound/aoa/core/core.c                              |    9 +-
 sound/aoa/core/gpio-feature.c                      |    4 +-
 sound/atmel/ac97c.c                                |   26 +-
 sound/core/compress_offload.c                      |   34 +-
 sound/core/control_compat.c                        |    4 +
 sound/core/control_led.c                           |   30 +-
 sound/core/info.c                                  |    2 +-
 sound/core/init.c                                  |   89 +-
 sound/core/jack.c                                  |   16 +-
 sound/core/oss/mixer_oss.c                         |   10 +-
 sound/core/oss/pcm_oss.c                           |  413 +--
 sound/core/oss/pcm_plugin.c                        |    8 +-
 sound/core/pcm.c                                   |   21 +-
 sound/core/pcm_compat.c                            |    3 +
 sound/core/pcm_dmaengine.c                         |    7 +-
 sound/core/pcm_drm_eld.c                           |    6 +-
 sound/core/pcm_lib.c                               |   61 +-
 sound/core/pcm_local.h                             |   26 -
 sound/core/pcm_native.c                            |   41 +-
 sound/core/seq/seq_clientmgr.c                     |    8 +-
 sound/core/seq/seq_queue.c                         |   66 +-
 sound/core/seq/seq_queue.h                         |    2 -
 sound/core/seq/seq_ump_client.c                    |    3 +-
 sound/core/seq/seq_ump_convert.c                   |   79 +-
 sound/core/sound.c                                 |   89 +-
 sound/core/sound_oss.c                             |   21 +
 sound/core/timer.c                                 |   62 +-
 sound/core/ump_convert.c                           |   28 +-
 sound/core/vmaster.c                               |   36 +-
 sound/drivers/Kconfig                              |    5 +-
 sound/drivers/opl3/opl3_lib.c                      |    3 +
 sound/drivers/opl3/opl3_midi.c                     |    5 +-
 sound/drivers/opl3/opl3_seq.c                      |    2 -
 sound/drivers/opl3/opl3_synth.c                    |   58 +-
 sound/drivers/pcmtest.c                            |   68 +
 sound/drivers/pcsp/pcsp.c                          |    7 +
 sound/drivers/serial-u16550.c                      |   35 +-
 sound/hda/codecs/ca0132.c                          |  106 +-
 sound/hda/codecs/conexant.c                        |    1 -
 sound/hda/codecs/generic.c                         |   85 +-
 sound/hda/codecs/generic.h                         |    7 +-
 sound/hda/codecs/realtek/alc269.c                  |  316 ++-
 sound/hda/codecs/realtek/alc662.c                  |    1 -
 sound/hda/codecs/side-codecs/Kconfig               |   19 +-
 sound/hda/codecs/side-codecs/Makefile              |    4 +
 sound/hda/codecs/side-codecs/cs35l41_hda.c         |    6 +-
 sound/hda/codecs/side-codecs/max98390_hda.c        |  436 +++
 sound/hda/codecs/side-codecs/max98390_hda.h        |   18 +
 sound/hda/codecs/side-codecs/max98390_hda_i2c.c    |   79 +
 sound/hda/common/beep.c                            |    2 +
 sound/hda/common/bind.c                            |   43 +
 sound/hda/common/codec.c                           |   27 +-
 sound/hda/common/controller.c                      |   11 +-
 sound/hda/common/hda_jack.h                        |    3 +-
 sound/hda/common/hda_local.h                       |   17 +-
 sound/hda/common/jack.c                            |    4 +-
 sound/hda/common/sysfs.c                           |    2 +-
 sound/hda/controllers/acpi.c                       |    4 +-
 sound/hda/controllers/cix-ipbloq.c                 |    4 +-
 sound/hda/controllers/intel.c                      |    2 +-
 sound/hda/controllers/tegra.c                      |    8 +-
 sound/hda/core/Kconfig                             |    6 +-
 sound/hda/core/Makefile                            |    4 +-
 sound/hda/core/bus.c                               |    5 +
 sound/hda/core/controller.c                        |    4 +
 sound/hda/core/ext/stream.c                        |    2 +-
 sound/hda/core/hdmi_chmap.c                        |   16 +-
 sound/hda/core/intel-nhlt.c                        |    4 +
 sound/hda/core/intel-sdw-acpi.c                    |   12 +-
 sound/i2c/cs8427.c                                 |    4 +-
 sound/isa/cs423x/cs4236.c                          |    9 +-
 sound/isa/opti9xx/opti92x-ad1848.c                 |    3 -
 sound/isa/sb/emu8000_pcm.c                         |    4 +
 sound/oss/dmasound/dmasound_core.c                 |   21 +-
 sound/pci/ali5451/ali5451.c                        |   15 +-
 sound/pci/atiixp.c                                 |    8 -
 sound/pci/atiixp_modem.c                           |    8 -
 sound/pci/cs46xx/cs46xx_lib.c                      |   33 +-
 sound/pci/cs46xx/dsp_spos.c                        |    6 +-
 sound/pci/emu10k1/emu10k1_synth_local.h            |    1 -
 sound/pci/emu10k1/emufx.c                          |    2 +
 sound/pci/ice1712/ews.c                            |  141 +-
 sound/pci/ice1712/ews.h                            |    7 +
 sound/pci/ice1712/ice1712.c                        |   43 +-
 sound/pci/ice1712/ice1712.h                        |    1 +
 sound/pci/ice1712/ice1724.c                        |   12 +-
 sound/pci/intel8x0.c                               |   13 +-
 sound/pci/intel8x0m.c                              |    4 -
 sound/pci/korg1212/korg1212.c                      |   23 +-
 sound/pci/mixart/mixart.c                          |   23 +-
 sound/pci/nm256/nm256.c                            |    6 -
 sound/pci/oxygen/xonar_dg.h                        |    2 +-
 sound/pci/oxygen/xonar_dg_mixer.c                  |    2 +-
 sound/pci/pcxhr/pcxhr.c                            |   18 +-
 sound/pci/rme9652/hdsp.c                           |   81 +-
 sound/pci/rme9652/hdspm.c                          |    8 +-
 sound/pci/sis7019.c                                |   10 +-
 sound/pci/via82xx.c                                |    5 -
 sound/pci/via82xx_modem.c                          |    5 -
 sound/pci/vx222/vx222_ops.c                        |    7 +-
 sound/soc/Kconfig                                  |    2 +
 sound/soc/Makefile                                 |    4 +-
 sound/soc/adi/axi-i2s.c                            |   22 +-
 sound/soc/adi/axi-spdif.c                          |   22 +-
 sound/soc/airoha/Kconfig                           |   11 +
 sound/soc/airoha/Makefile                          |    3 +
 sound/soc/airoha/an7581-pcm.c                      |  929 ++++++
 sound/soc/amd/acp-config.c                         |   21 +
 sound/soc/amd/acp/Kconfig                          |    3 +-
 sound/soc/amd/acp/Makefile                         |    3 +-
 sound/soc/amd/acp/acp-legacy-mach.c                |    7 +-
 sound/soc/amd/acp/acp-mach-common.c                |   35 +-
 sound/soc/amd/acp/acp-mach.h                       |    2 +-
 sound/soc/amd/acp/acp-sdw-legacy-mach.c            |    8 +-
 sound/soc/amd/acp/acp-sdw-mach-common.c            |   48 +
 sound/soc/amd/acp/acp-sdw-sof-mach.c               |  160 +-
 sound/soc/amd/acp/acp-sof-mach.c                   |    4 +-
 sound/soc/amd/acp/acp3x-es83xx/acp3x-es83xx.c      |    2 +-
 sound/soc/amd/acp/amd-acp70-acpi-match.c           |   44 +
 sound/soc/amd/acp/amd-acp7x-acpi-match.c           |  702 +++++
 sound/soc/amd/acp/amd-sof-function-topology-lib.c  |  140 +
 sound/soc/amd/acp/amd-sof-function-topology-lib.h  |   19 +
 sound/soc/amd/acp/soc_amd_sdw_common.h             |   54 +-
 sound/soc/amd/mach-config.h                        |    2 +
 sound/soc/amd/ps/pci-ps.c                          |   33 +-
 sound/soc/amd/ps/ps-pdm-dma.c                      |   20 +-
 sound/soc/amd/ps/ps-sdw-dma.c                      |   21 +-
 sound/soc/amd/raven/acp3x-pcm-dma.c                |   35 +-
 sound/soc/amd/renoir/acp3x-pdm-dma.c               |   31 +-
 sound/soc/amd/vangogh/acp5x-pcm-dma.c              |   36 +-
 sound/soc/amd/yc/acp6x-pdm-dma.c                   |   20 +-
 sound/soc/apple/mca.c                              |    4 +-
 sound/soc/atmel/atmel-classd.c                     |   50 +-
 sound/soc/atmel/atmel-i2s.c                        |   45 +-
 sound/soc/atmel/mchp-i2s-mcc.c                     |   46 +-
 sound/soc/atmel/mchp-pdmc.c                        |   13 +-
 sound/soc/atmel/mchp-spdifrx.c                     |   89 +-
 sound/soc/atmel/mchp-spdiftx.c                     |   91 +-
 sound/soc/atmel/sam9x5_wm8731.c                    |    2 +-
 sound/soc/bcm/bcm2835-i2s.c                        |   58 +-
 sound/soc/bcm/bcm63xx-pcm-whistler.c               |    5 +
 sound/soc/cdns/Kconfig                             |   23 +
 sound/soc/cdns/Makefile                            |    7 +
 sound/soc/cdns/cdns-i2s-mc.c                       | 1152 ++++++++
 sound/soc/cdns/cdns-i2s-sc.c                       | 1171 ++++++++
 sound/soc/cirrus/ep93xx-i2s.c                      |   51 +-
 sound/soc/codecs/Kconfig                           |  114 +-
 sound/soc/codecs/Makefile                          |   14 +
 sound/soc/codecs/ab8500-codec.c                    |   30 +
 sound/soc/codecs/ab8500-codec.h                    |   15 +
 sound/soc/codecs/adau-utils.c                      |    3 +
 sound/soc/codecs/adau7002.c                        |   28 +-
 sound/soc/codecs/adau7118.c                        |    2 +-
 sound/soc/codecs/ak4375.c                          |   30 +-
 sound/soc/codecs/ak4458.c                          |   38 +-
 sound/soc/codecs/ak4535.c                          |    4 +-
 sound/soc/codecs/ak4613.c                          |    8 +
 sound/soc/codecs/ak4619.c                          |   19 +-
 sound/soc/codecs/ak4642.c                          |   13 +-
 sound/soc/codecs/ak5558.c                          |   14 +-
 sound/soc/codecs/arizona-jack.c                    |  318 +--
 sound/soc/codecs/arizona.c                         |  123 +-
 sound/soc/codecs/arizona.h                         |    9 +-
 sound/soc/codecs/aw87390.c                         |   18 +-
 sound/soc/codecs/aw88081.c                         |   11 +-
 sound/soc/codecs/aw88166.c                         |   30 +-
 sound/soc/codecs/aw88261.c                         |  196 +-
 sound/soc/codecs/aw88261.h                         |    4 +
 sound/soc/codecs/aw88395/aw88395_device.c          |   12 +-
 sound/soc/codecs/aw88395/aw88395_lib.c             |    9 +
 sound/soc/codecs/aw88399-lib.c                     |   10 +-
 sound/soc/codecs/aw88399.c                         |   13 +-
 sound/soc/codecs/aw88461.c                         |  657 +++++
 sound/soc/codecs/cpcap.c                           |    4 +-
 sound/soc/codecs/cs35l33.c                         |    1 +
 sound/soc/codecs/cs35l34.c                         |    1 +
 sound/soc/codecs/cs35l36.c                         |    3 +
 sound/soc/codecs/cs35l41.c                         |   32 +-
 sound/soc/codecs/cs35l45-tables.c                  |  165 ++
 sound/soc/codecs/cs35l45.c                         |  704 +++++
 sound/soc/codecs/cs35l45.h                         |  215 ++
 sound/soc/codecs/cs35l56-sdw.c                     |   18 +-
 sound/soc/codecs/cs35l56-shared-test.c             |  144 +
 sound/soc/codecs/cs35l56-shared.c                  |   67 +-
 sound/soc/codecs/cs35l56-test.c                    |  656 ++++-
 sound/soc/codecs/cs35l56.c                         |  394 ++-
 sound/soc/codecs/cs35l56.h                         |    5 +-
 sound/soc/codecs/cs42l43-jack.c                    |  101 +-
 sound/soc/codecs/cs42l43.c                         |  235 +-
 sound/soc/codecs/cs42l43.h                         |    3 +-
 sound/soc/codecs/cs42xx8.c                         |    1 +
 sound/soc/codecs/cs43130.c                         |   91 +-
 sound/soc/codecs/cs43130.h                         |    5 +
 sound/soc/codecs/cs4341.c                          |   14 +-
 sound/soc/codecs/cs47l24.c                         |   12 +-
 sound/soc/codecs/cs48l32.c                         |    4 +-
 sound/soc/codecs/cs48l32.h                         |    4 -
 sound/soc/codecs/cx2072x.c                         |   22 +-
 sound/soc/codecs/da7213.c                          |   35 +-
 sound/soc/codecs/es7202.c                          |  373 +++
 sound/soc/codecs/es7202.h                          |  131 +
 sound/soc/codecs/es8316.c                          |   13 +-
 sound/soc/codecs/es8328-i2c.c                      |   18 +-
 sound/soc/codecs/es8328-spi.c                      |   20 +-
 sound/soc/codecs/es8328.c                          |  205 +-
 sound/soc/codecs/es8328.h                          |   11 +-
 sound/soc/codecs/es8389.c                          |   15 +-
 sound/soc/codecs/es8389.h                          |    3 +
 sound/soc/codecs/es9039q2m.c                       |   14 +
 sound/soc/codecs/es9356.c                          |   21 +-
 sound/soc/codecs/fm34ne-dsp.c                      |  388 +++
 sound/soc/codecs/fm34ne-dsp.h                      | 1030 +++++++
 sound/soc/codecs/hdmi-codec.c                      |   11 +-
 sound/soc/codecs/inno_rk3036.c                     |   59 +-
 sound/soc/codecs/lm49453.c                         |    2 +-
 sound/soc/codecs/lpass-macro-common.h              |    8 +
 sound/soc/codecs/lpass-rx-macro.c                  |  112 +-
 sound/soc/codecs/lpass-tx-macro.c                  |  670 ++++-
 sound/soc/codecs/lpass-va-macro.c                  |  603 +++-
 sound/soc/codecs/lpass-wsa-macro.c                 |   97 +-
 sound/soc/codecs/ma5311.c                          | 2298 +++++++++++++++
 sound/soc/codecs/ma5311.h                          |  558 ++++
 sound/soc/codecs/madera.c                          |   13 +-
 sound/soc/codecs/max98363.c                        |    6 +
 sound/soc/codecs/max98373-sdw.c                    |   12 +-
 sound/soc/codecs/max98390.h                        |  647 +----
 sound/soc/codecs/max98520.c                        |   11 +-
 sound/soc/codecs/max9860.c                         |   23 +-
 sound/soc/codecs/max9867.c                         |    1 +
 sound/soc/codecs/msm8916-wcd-digital.c             |   76 +-
 sound/soc/codecs/mt6358.c                          |   19 +-
 sound/soc/codecs/nau8310-dsp.c                     |  678 +++++
 sound/soc/codecs/nau8310-dsp.h                     |  111 +
 sound/soc/codecs/nau8310.c                         | 2107 ++++++++++++++
 sound/soc/codecs/nau8310.h                         |  644 +++++
 sound/soc/codecs/nau8810.c                         |   87 +-
 sound/soc/codecs/nau8810.h                         |    3 +
 sound/soc/codecs/nau8821.c                         |   16 +-
 sound/soc/codecs/nau8821.h                         |    1 +
 sound/soc/codecs/nau8824.c                         |   17 +-
 sound/soc/codecs/nau8824.h                         |    1 +
 sound/soc/codecs/nau8825.c                         |   17 +-
 sound/soc/codecs/nau8825.h                         |    1 +
 sound/soc/codecs/ntp8835.c                         |   19 +-
 sound/soc/codecs/ntp8918.c                         |   19 +-
 sound/soc/codecs/pcm179x-i2c.c                     |    2 +
 sound/soc/codecs/pcm179x-spi.c                     |    4 +
 sound/soc/codecs/pcm179x.c                         |  103 +-
 sound/soc/codecs/pcm179x.h                         |   10 +-
 sound/soc/codecs/pcm3060.h                         |    1 -
 sound/soc/codecs/pcm3168a.c                        |   14 +-
 sound/soc/codecs/pcm512x.c                         |   35 +-
 sound/soc/codecs/pm4125-sdw.c                      |    2 +
 sound/soc/codecs/pm4125.c                          |   43 +-
 sound/soc/codecs/pm4125.h                          |   16 -
 sound/soc/codecs/rk817_codec.c                     |    2 +-
 sound/soc/codecs/rt-sdw-common.c                   |    6 +-
 sound/soc/codecs/rt1308-sdw.c                      |   12 +-
 sound/soc/codecs/rt1316-sdw.c                      |   12 +-
 sound/soc/codecs/rt1318-sdw.c                      |   12 +-
 sound/soc/codecs/rt1320-sdw.c                      |  689 +++--
 sound/soc/codecs/rt1320-sdw.h                      |   27 +
 sound/soc/codecs/rt5514-spi.h                      |    4 +-
 sound/soc/codecs/rt5631.c                          |   18 +-
 sound/soc/codecs/rt5640.c                          |   37 +-
 sound/soc/codecs/rt5640.h                          |    3 +
 sound/soc/codecs/rt5645.c                          |  106 +-
 sound/soc/codecs/rt5651.c                          |    3 +
 sound/soc/codecs/rt5659.c                          |   56 +-
 sound/soc/codecs/rt5659.h                          |    4 +
 sound/soc/codecs/rt5663.c                          |   42 +-
 sound/soc/codecs/rt5665.c                          |   41 +-
 sound/soc/codecs/rt5668.c                          |   49 +-
 sound/soc/codecs/rt5670.c                          |   23 +-
 sound/soc/codecs/rt5677.c                          |   56 +-
 sound/soc/codecs/rt5677.h                          |    2 +
 sound/soc/codecs/rt5682-i2c.c                      |    4 +-
 sound/soc/codecs/rt5682.c                          |   16 +-
 sound/soc/codecs/rt5682.h                          |    2 +-
 sound/soc/codecs/rt5682s.c                         |   16 +-
 sound/soc/codecs/rt5682s.h                         |    1 +
 sound/soc/codecs/rt700.h                           |    3 -
 sound/soc/codecs/rt711-sdca.c                      |   22 +-
 sound/soc/codecs/rt711-sdca.h                      |    1 -
 sound/soc/codecs/rt711.h                           |    3 -
 sound/soc/codecs/rt712-sdca-dmic.c                 |   11 +-
 sound/soc/codecs/rt712-sdca.c                      |   22 +-
 sound/soc/codecs/rt712-sdca.h                      |    1 -
 sound/soc/codecs/rt715-sdca-sdw.c                  |    6 -
 sound/soc/codecs/rt715-sdca.c                      |    5 +-
 sound/soc/codecs/rt715-sdw.c                       |    6 -
 sound/soc/codecs/rt715.c                           |    6 +-
 sound/soc/codecs/rt721-sdca-sdw.c                  |   34 +
 sound/soc/codecs/rt721-sdca.c                      |   44 +
 sound/soc/codecs/rt721-sdca.h                      |    1 +
 sound/soc/codecs/rt722-sdca.c                      |   22 +-
 sound/soc/codecs/rt722-sdca.h                      |    1 -
 sound/soc/codecs/rt766-sdca-sdw.c                  |    6 -
 sound/soc/codecs/rt766-sdca.c                      |   34 +-
 sound/soc/codecs/rt9120.c                          |   10 +-
 sound/soc/codecs/rtq9128.c                         |    7 +-
 sound/soc/codecs/si476x.c                          |    6 +
 sound/soc/codecs/sma1307.c                         |    7 +-
 sound/soc/codecs/sn624x-sdca-sdw.c                 |  109 +-
 sound/soc/codecs/tac5xx2-sdw.c                     |   49 +
 sound/soc/codecs/tac5xx2.h                         |    9 +
 sound/soc/codecs/tas2557.c                         | 2973 ++++++++++++++++++++
 sound/soc/codecs/tas2557.h                         |  207 ++
 sound/soc/codecs/tas2781-fmwlib.c                  |   27 +-
 sound/soc/codecs/tas2781-i2c.c                     |  162 +-
 sound/soc/codecs/tas2783-sdw.c                     |  131 +-
 sound/soc/codecs/tfa9865.c                         |  400 +++
 sound/soc/codecs/tfa989x.c                         |   17 +-
 sound/soc/codecs/tlv320adc3xxx.c                   |   10 +-
 sound/soc/codecs/tlv320adcx140.c                   |    2 +-
 sound/soc/codecs/tlv320aic32x4-clk.c               |   23 +-
 sound/soc/codecs/tlv320aic32x4.c                   |  155 +-
 sound/soc/codecs/tlv320aic32x4.h                   |    4 +
 sound/soc/codecs/twl4030.c                         |  103 +-
 sound/soc/codecs/twl6040.c                         |   25 +-
 sound/soc/codecs/wcd-common.c                      |   25 +-
 sound/soc/codecs/wcd-mbhc-v2.c                     |    6 +-
 sound/soc/codecs/wcd9335.c                         |    4 -
 sound/soc/codecs/wcd934x.c                         |   31 +-
 sound/soc/codecs/wcd937x-sdw.c                     |    8 +
 sound/soc/codecs/wcd937x.c                         |  187 +-
 sound/soc/codecs/wcd937x.h                         |   20 -
 sound/soc/codecs/wcd939x.c                         |   34 +-
 sound/soc/codecs/wm5102.c                          |   11 +-
 sound/soc/codecs/wm5110.c                          |   11 +-
 sound/soc/codecs/wm8731.c                          |   26 +-
 sound/soc/codecs/wm8903.c                          |   35 +-
 sound/soc/codecs/wm8903.h                          |    5 -
 sound/soc/codecs/wm8960.c                          |    2 +-
 sound/soc/codecs/wm8962.c                          |  275 +-
 sound/soc/codecs/wm8962.h                          |    2 -
 sound/soc/codecs/wm8978.c                          |   31 +-
 sound/soc/codecs/wm8993.c                          |    8 +-
 sound/soc/codecs/wm8994.c                          |  142 +-
 sound/soc/codecs/wm8994.h                          |    6 -
 sound/soc/codecs/wm8997.c                          |   11 +-
 sound/soc/codecs/wm8998.c                          |   11 +-
 sound/soc/codecs/wm_adsp.c                         |    1 +
 sound/soc/codecs/wm_adsp_fw_find_test.c            |   17 +-
 sound/soc/codecs/wsa881x.c                         |    5 +-
 sound/soc/codecs/zl38060.c                         |    2 +-
 sound/soc/dwc/dwc-i2s.c                            |   59 +-
 sound/soc/fsl/Kconfig                              |    5 +
 sound/soc/fsl/fsl-asoc-card.c                      |   23 +-
 sound/soc/fsl/fsl_asrc.c                           |  113 +-
 sound/soc/fsl/fsl_asrc_dma.c                       |    9 +-
 sound/soc/fsl/fsl_asrc_m2m.c                       |    7 +-
 sound/soc/fsl/fsl_aud2htx.c                        |   35 +-
 sound/soc/fsl/fsl_aud2htx.h                        |    2 +-
 sound/soc/fsl/fsl_easrc.c                          |   48 +-
 sound/soc/fsl/fsl_esai.c                           |    5 +-
 sound/soc/fsl/fsl_micfil.c                         |  133 +-
 sound/soc/fsl/fsl_mqs.c                            |   49 +-
 sound/soc/fsl/fsl_rpmsg.c                          |   10 +-
 sound/soc/fsl/fsl_rpmsg.h                          |    4 +
 sound/soc/fsl/fsl_sai.c                            |  102 +-
 sound/soc/fsl/fsl_xcvr.c                           |    5 +-
 sound/soc/fsl/imx-audio-rpmsg.c                    |    7 +-
 sound/soc/fsl/imx-audmix.c                         |   11 +
 sound/soc/fsl/imx-audmux.c                         |   13 +-
 sound/soc/fsl/imx-card.c                           |   18 +
 sound/soc/fsl/imx-pcm-rpmsg.c                      |   36 +-
 sound/soc/fsl/imx-pcm-rpmsg.h                      |    2 +-
 sound/soc/fsl/imx-rpmsg.c                          |    4 +-
 sound/soc/fsl/imx-sgtl5000.c                       |   26 +-
 sound/soc/fsl/lpc3xxx-i2s.c                        |    9 +-
 sound/soc/fsl/pcm030-audio-fabric.c                |   10 +
 sound/soc/generic/audio-graph-card2.c              |   10 +-
 sound/soc/google/chv3-i2s.c                        |    8 +-
 sound/soc/hisilicon/hi6210-i2s.c                   |    8 +-
 sound/soc/img/img-i2s-in.c                         |    8 +-
 sound/soc/img/img-i2s-out.c                        |    4 +
 sound/soc/img/img-spdif-in.c                       |   11 +-
 sound/soc/img/img-spdif-out.c                      |    4 +
 sound/soc/intel/Kconfig                            |    3 +-
 sound/soc/intel/atom/sst-atom-controls.c           |    4 +-
 sound/soc/intel/atom/sst-mfld-platform-pcm.c       |    1 -
 sound/soc/intel/atom/sst/sst.h                     |   12 +-
 sound/soc/intel/atom/sst/sst_drv_interface.c       |    4 +-
 sound/soc/intel/atom/sst/sst_pvt.c                 |    9 +-
 sound/soc/intel/atom/sst/sst_stream.c              |    2 +-
 sound/soc/intel/avs/avs.h                          |    2 -
 sound/soc/intel/avs/boards/Kconfig                 |    6 +-
 sound/soc/intel/avs/boards/probe.c                 |    4 +-
 sound/soc/intel/avs/boards/rt274.c                 |    4 +-
 sound/soc/intel/avs/boards/rt286.c                 |    4 +-
 sound/soc/intel/avs/boards/rt298.c                 |    4 +-
 sound/soc/intel/avs/boards/rt5514.c                |    4 +-
 sound/soc/intel/avs/boards/rt5640.c                |    4 +-
 sound/soc/intel/avs/boards/rt5663.c                |    4 +-
 sound/soc/intel/avs/boards/rt5682.c                |    4 +-
 sound/soc/intel/avs/boards/ssm4567.c               |    4 +-
 sound/soc/intel/avs/core.c                         |   16 +-
 sound/soc/intel/avs/ipc.c                          |    8 +-
 sound/soc/intel/avs/messages.h                     |    4 +-
 sound/soc/intel/avs/path.c                         |   35 +-
 sound/soc/intel/avs/pcm.c                          |  111 +-
 sound/soc/intel/avs/registers.h                    |    2 +-
 sound/soc/intel/avs/topology.c                     |   27 +-
 sound/soc/intel/boards/bdw-rt5677.c                |    2 +-
 sound/soc/intel/boards/bdw_rt286.c                 |    2 +-
 sound/soc/intel/boards/bytcht_cx2072x.c            |    8 +
 sound/soc/intel/boards/bytcht_es8316.c             |    2 +
 sound/soc/intel/boards/bytcr_rt5640.c              |    5 +
 sound/soc/intel/boards/bytcr_rt5651.c              |   10 +
 sound/soc/intel/boards/bytcr_wm5102.c              |    8 +
 sound/soc/intel/boards/skl_hda_dsp_generic.c       |    8 +-
 sound/soc/intel/boards/sof_cirrus_common.c         |    8 +-
 sound/soc/intel/boards/sof_es8336.c                |    1 +
 sound/soc/intel/boards/sof_sdw.c                   |   13 +-
 sound/soc/intel/common/soc-acpi-intel-arl-match.c  |   31 +-
 sound/soc/intel/common/soc-acpi-intel-rpl-match.c  |   45 +
 sound/soc/intel/common/sof-function-topology-lib.c |  129 +-
 sound/soc/intel/keembay/kmb_platform.c             |    4 +-
 sound/soc/jz4740/jz4740-i2s.c                      |   54 +-
 sound/soc/kirkwood/armada-370-db.c                 |   30 +
 sound/soc/kirkwood/kirkwood-i2s.c                  |   28 +-
 sound/soc/loongson/loongson_card.c                 |   12 +-
 sound/soc/loongson/loongson_i2s.c                  |   63 +-
 sound/soc/loongson/loongson_i2s.h                  |   11 +
 sound/soc/mediatek/Kconfig                         |   28 +
 sound/soc/mediatek/Makefile                        |    1 +
 sound/soc/mediatek/an7581/an7581-afe-pcm.c         |    2 +-
 sound/soc/mediatek/an7581/an7581-wm8960.c          |   30 +-
 sound/soc/mediatek/common/mtk-afe-fe-dai.c         |    5 +
 sound/soc/mediatek/common/mtk-base-afe.h           |   15 +
 sound/soc/mediatek/mt2701/mt2701-afe-pcm.c         |   27 +-
 sound/soc/mediatek/mt2701/mt2701-cs42448.c         |   17 +
 sound/soc/mediatek/mt8173/mt8173-afe-pcm.c         |    5 +-
 sound/soc/mediatek/mt8186/mt8186-afe-common.h      |    1 +
 sound/soc/mediatek/mt8186/mt8186-afe-pcm.c         |   42 +-
 sound/soc/mediatek/mt8188/mt8188-afe-pcm.c         |   21 +-
 sound/soc/mediatek/mt8189/mt8189-afe-common.h      |    1 +
 sound/soc/mediatek/mt8189/mt8189-afe-pcm.c         |   17 +-
 sound/soc/mediatek/mt8189/mt8189-nau8825.c         |    8 +-
 sound/soc/mediatek/mt8192/mt8192-afe-common.h      |    2 -
 sound/soc/mediatek/mt8195/mt8195-afe-common.h      |    1 +
 sound/soc/mediatek/mt8195/mt8195-afe-pcm.c         |   27 +-
 sound/soc/mediatek/mt8196/mt8196-afe-common.h      |    3 +-
 sound/soc/mediatek/mt8196/mt8196-afe-pcm.c         |   42 +-
 sound/soc/mediatek/mt8365/mt8365-afe-common.h      |    2 -
 sound/soc/mediatek/mt8901/Makefile                 |    9 +
 sound/soc/mediatek/mt8901/mt8901-afe-clk.c         |   29 +
 sound/soc/mediatek/mt8901/mt8901-afe-clk.h         |   17 +
 sound/soc/mediatek/mt8901/mt8901-afe-common.h      |   89 +
 sound/soc/mediatek/mt8901/mt8901-afe-pcm.c         | 1922 +++++++++++++
 sound/soc/mediatek/mt8901/mt8901-dai-soundwire.c   |  231 ++
 sound/soc/mediatek/mt8901/mt8901-reg.h             | 2190 ++++++++++++++
 sound/soc/mediatek/mt8901/mt8901-sdw-legacy-mach.c |  614 ++++
 sound/soc/meson/Kconfig                            |   18 +
 sound/soc/meson/Makefile                           |    7 +-
 sound/soc/meson/aiu-encoder-i2s.c                  |   12 +-
 sound/soc/meson/aiu.c                              |    7 +
 sound/soc/meson/audin-fifo.c                       |  392 +++
 sound/soc/meson/audin-formatter-i2s.c              |  174 ++
 sound/soc/meson/audin.c                            |  188 ++
 sound/soc/meson/audin.h                            |   30 +
 sound/soc/meson/g12a-toacodec.c                    |   64 +
 sound/soc/meson/gx-card.c                          |   16 +-
 sound/soc/meson/meson-card-utils.c                 |    7 +-
 sound/soc/pxa/mmp-sspa.c                           |   22 +-
 sound/soc/pxa/pxa-ssp.c                            |    1 +
 sound/soc/qcom/Kconfig                             |   12 +
 sound/soc/qcom/Makefile                            |    2 +
 sound/soc/qcom/apq8016_sbc.c                       |   14 +-
 sound/soc/qcom/common.c                            |  264 +-
 sound/soc/qcom/common.h                            |   10 +
 sound/soc/qcom/lpass-apq8016.c                     |    9 +-
 sound/soc/qcom/lpass-cdc-dma.c                     |   48 +-
 sound/soc/qcom/lpass-cpu.c                         |  463 ++-
 sound/soc/qcom/lpass-lpaif-reg.h                   |   51 +-
 sound/soc/qcom/lpass-platform.c                    |  536 +++-
 sound/soc/qcom/lpass-sc7180.c                      |   10 +-
 sound/soc/qcom/lpass-sc7280.c                      |   10 +-
 sound/soc/qcom/lpass-sm8650.c                      |  653 +++++
 sound/soc/qcom/lpass.h                             |  199 +-
 sound/soc/qcom/qdsp6/audioreach.c                  |   36 +-
 sound/soc/qcom/qdsp6/audioreach.h                  |    6 +-
 sound/soc/qcom/qdsp6/q6adm.c                       |    2 +
 sound/soc/qcom/qdsp6/q6afe.c                       |    3 +
 sound/soc/qcom/qdsp6/q6afe.h                       |    2 +-
 sound/soc/qcom/qdsp6/q6apm-dai.c                   |  195 +-
 sound/soc/qcom/qdsp6/q6apm-lpass-dais.c            |   11 +-
 sound/soc/qcom/qdsp6/q6apm.c                       |   10 +-
 sound/soc/qcom/qdsp6/q6asm-dai.c                   |   30 +-
 sound/soc/qcom/qdsp6/q6asm.c                       |  182 +-
 sound/soc/qcom/qdsp6/q6asm.h                       |    6 +-
 sound/soc/qcom/qdsp6/q6dsp-lpass-ports.c           |   19 +-
 sound/soc/qcom/qdsp6/q6prm.c                       |    9 +-
 sound/soc/qcom/qdsp6/q6routing.c                   |    6 +-
 sound/soc/qcom/qdsp6/q6usb.c                       |   21 +-
 sound/soc/qcom/sc8280xp.c                          |  204 +-
 sound/soc/qcom/sdw.c                               |   43 +-
 sound/soc/qcom/sm8250.c                            |  115 +-
 sound/soc/qcom/storm.c                             |    1 +
 sound/soc/qcom/x1e80100.c                          |  246 +-
 sound/soc/renesas/fsi.c                            |    3 +-
 sound/soc/renesas/rcar/core.c                      |    2 +
 sound/soc/renesas/rcar/dma.c                       |    7 +-
 sound/soc/renesas/rcar/rsnd.h                      |    5 -
 sound/soc/renesas/siu_pcm.c                        |    6 +-
 sound/soc/rockchip/rk3399_gru_sound.c              |    8 +-
 sound/soc/rockchip/rockchip_i2s_tdm.c              |   18 +-
 sound/soc/rockchip/rockchip_pdm.c                  |   14 +-
 sound/soc/rockchip/rockchip_sai.c                  |   34 +-
 sound/soc/samsung/bells.c                          |   12 +-
 sound/soc/samsung/i2s.c                            |    2 +-
 sound/soc/samsung/littlemill.c                     |    6 +-
 sound/soc/samsung/midas_wm1811.c                   |    3 +-
 sound/soc/samsung/smdk_wm8994.c                    |   24 +-
 sound/soc/samsung/snow.c                           |    8 +-
 sound/soc/samsung/tobermory.c                      |    2 +-
 sound/soc/sdca/sdca_asoc.c                         |  285 +-
 sound/soc/sdca/sdca_class_function.c               |    9 +-
 sound/soc/sdca/sdca_fdl.c                          |  144 +-
 sound/soc/sdca/sdca_functions.c                    |    6 +-
 sound/soc/sdca/sdca_interrupts.c                   |   10 +-
 sound/soc/sdw_utils/soc_sdw_cs42l43.c              |   11 +
 sound/soc/sdw_utils/soc_sdw_cs42l45.c              |   11 +-
 sound/soc/sdw_utils/soc_sdw_rt_sdca_jack_common.c  |    5 +-
 sound/soc/sdw_utils/soc_sdw_senary_dmic.c          |   19 +-
 sound/soc/sdw_utils/soc_sdw_senary_sdca.c          |   24 +-
 .../sdw_utils/soc_sdw_senary_sdca_jack_common.c    |   68 +-
 sound/soc/sdw_utils/soc_sdw_ti_amp.c               |   18 +-
 sound/soc/soc-acpi.c                               |   55 +
 sound/soc/soc-card.c                               | 1397 ++++++++-
 sound/soc/soc-component.c                          |  577 +++-
 sound/soc/soc-core.c                               | 1581 +----------
 sound/soc/soc-dai.c                                |   20 +-
 sound/soc/soc-dapm.c                               |  105 +-
 sound/soc/soc-devres.c                             |  105 -
 sound/soc/soc-generic-dmaengine-pcm.c              |   41 +-
 sound/soc/soc-internal.h                           |   73 +-
 sound/soc/soc-ops-test.c                           |  175 ++
 sound/soc/soc-ops.c                                |   57 +-
 sound/soc/soc-pcm.c                                |    2 +-
 sound/soc/soc-topology.c                           |   58 +-
 sound/soc/sof/Kconfig                              |    1 +
 sound/soc/sof/amd/acp.c                            |   14 +-
 sound/soc/sof/amd/pci-acp7x.c                      |    4 +
 sound/soc/sof/control.c                            |   55 +-
 sound/soc/sof/core.c                               |    4 +-
 sound/soc/sof/debug.c                              |   14 +-
 sound/soc/sof/imx/imx8.c                           |   72 +-
 sound/soc/sof/intel/hda-codec.c                    |    1 -
 sound/soc/sof/intel/hda-dai.c                      |   10 +-
 sound/soc/sof/intel/hda.h                          |    1 -
 sound/soc/sof/intel/pci-lnl.c                      |    1 +
 sound/soc/sof/intel/pci-nvl.c                      |    2 +
 sound/soc/sof/intel/pci-ptl.c                      |    2 +
 sound/soc/sof/ipc4-control.c                       |  104 +-
 sound/soc/sof/ipc4-fw-reg.h                        |    2 +-
 sound/soc/sof/ipc4-mtrace.c                        |   13 +-
 sound/soc/sof/ops.h                                |    4 -
 sound/soc/sof/sof-audio.h                          |   11 -
 sound/soc/sof/sof-client-ipc-flood-test.c          |    5 +-
 sound/soc/sof/sof-client-ipc-kernel-injector.c     |    4 +-
 sound/soc/sof/sof-client-ipc-msg-injector.c        |    6 +-
 sound/soc/sof/sof-client-probes.c                  |   18 +-
 sound/soc/sof/topology.c                           |    4 +
 sound/soc/sprd/sprd-pcm-compress.c                 |    5 +-
 sound/soc/sprd/sprd-pcm-dma.c                      |    5 +-
 sound/soc/sti/sti_uniperif.c                       |    2 +-
 sound/soc/sti/uniperif_player.c                    |    3 +-
 sound/soc/stm/stm32_adfsdm.c                       |   27 +-
 sound/soc/stm/stm32_i2s.c                          |   56 +-
 sound/soc/stm/stm32_spdifrx.c                      |  112 +-
 sound/soc/sunxi/Kconfig                            |    1 +
 sound/soc/sunxi/sun4i-spdif.c                      |   78 +-
 sound/soc/sunxi/sun50i-dmic.c                      |   71 +-
 sound/soc/sunxi/sun8i-codec-analog.c               |    7 +
 sound/soc/sunxi/sun8i-codec.c                      |    1 +
 sound/soc/tegra/Makefile                           |    6 -
 sound/soc/tegra/tegra186_asrc.c                    |  517 ++--
 sound/soc/tegra/tegra186_asrc.h                    |    5 +
 sound/soc/tegra/tegra186_dspk.c                    |   12 +-
 sound/soc/tegra/tegra210_adx.c                     |   12 +-
 sound/soc/tegra/tegra210_ahub.c                    |  363 ++-
 sound/soc/tegra/tegra210_ahub.h                    |   27 +
 sound/soc/tegra/tegra210_amx.c                     |   12 +-
 sound/soc/tegra/tegra210_dmic.c                    |   12 +-
 sound/soc/tegra/tegra210_i2s.c                     |   12 +-
 sound/soc/tegra/tegra210_mixer.c                   |   12 +-
 sound/soc/tegra/tegra210_mvc.c                     |   12 +-
 sound/soc/tegra/tegra210_ope.c                     |   12 +-
 sound/soc/tegra/tegra210_sfc.c                     |   12 +-
 sound/soc/tegra/tegra30_ahub.c                     |    1 +
 sound/soc/tegra/tegra_asoc_machine.c               |  651 +++--
 sound/soc/tegra/tegra_asoc_machine.h               |    4 +-
 sound/soc/tegra/tegra_wm8903.c                     |  189 --
 sound/soc/tegra/tegra_wm8962.c                     |  165 --
 sound/soc/tegra/tegra_wm8994.c                     |  175 --
 sound/soc/ti/davinci-mcasp.c                       |   10 +-
 sound/soc/ti/omap-abe-twl6040.c                    |   15 +
 sound/soc/ti/omap-mcbsp-priv.h                     |   14 +-
 sound/soc/ti/omap-mcbsp-st.c                       |   10 +-
 sound/soc/ti/omap-mcbsp.c                          |  351 ++-
 sound/soc/ux500/ux500_msp_dai.c                    |   38 +-
 sound/soc/ux500/ux500_msp_dai.h                    |    7 +-
 sound/soc/xilinx/xlnx_formatter_pcm.c              |   31 +-
 sound/soc/xilinx/xlnx_spdif.c                      |  109 +-
 sound/sound_core.c                                 |   29 +-
 sound/synth/emux/emux.c                            |   11 +-
 sound/synth/emux/emux_hwdep.c                      |    2 +-
 sound/usb/6fire/midi.c                             |   24 +-
 sound/usb/6fire/midi.h                             |    1 +
 sound/usb/6fire/pcm.c                              |   16 +-
 sound/usb/6fire/pcm.h                              |    2 +
 sound/usb/Kconfig                                  |    1 +
 sound/usb/Makefile                                 |    2 +
 sound/usb/caiaq/audio.c                            |   32 +-
 sound/usb/caiaq/device.c                           |    1 +
 sound/usb/caiaq/device.h                           |    1 +
 sound/usb/caiaq/input.c                            |   13 +-
 sound/usb/card.c                                   |   96 +-
 sound/usb/clock.c                                  |   20 +-
 sound/usb/endpoint.c                               |   14 +-
 sound/usb/format.c                                 |    5 +
 sound/usb/line6/capture.c                          |    8 +-
 sound/usb/line6/midi.c                             |    2 +-
 sound/usb/line6/pcm.c                              |  117 +-
 sound/usb/line6/pcm.h                              |    2 +-
 sound/usb/line6/playback.c                         |    1 +
 sound/usb/midi.c                                   |   24 +-
 sound/usb/mixer.c                                  |  511 ++--
 sound/usb/mixer.h                                  |   24 +
 sound/usb/mixer_maps.c                             |   60 +-
 sound/usb/mixer_quirks.c                           | 1104 +++++++-
 sound/usb/mixer_quirks.h                           |    6 +
 sound/usb/mixer_scarlett2.c                        |  287 +-
 sound/usb/mixer_topping.c                          | 1452 ++++++++++
 sound/usb/mixer_topping.h                          |    7 +
 sound/usb/pcm.c                                    |    9 +-
 sound/usb/qcom/qc_audio_offload.c                  |   91 +-
 sound/usb/quirk/mixers/range.c                     |  188 ++
 sound/usb/quirks-table.h                           |   69 +
 sound/usb/quirks.c                                 |   23 +
 sound/usb/quirks.h                                 |    1 +
 sound/usb/usx2y/us122l.c                           |    2 +
 sound/usb/usx2y/usb_stream.c                       |   21 +-
 sound/usb/usx2y/usbusx2y.c                         |    2 +-
 sound/usb/usx2y/usbusx2yaudio.c                    |    1 -
 sound/usb/usx2y/usx2yhwdeppcm.c                    |   26 +-
 sound/virtio/virtio_card.c                         |    4 +-
 sound/virtio/virtio_pcm_ops.c                      |   36 +-
 tools/testing/selftests/alsa/.gitignore            |    1 +
 tools/testing/selftests/alsa/Makefile              |    3 +-
 tools/testing/selftests/alsa/config                |    7 +
 tools/testing/selftests/alsa/global-timer.c        |   20 +-
 tools/testing/selftests/alsa/mixer-test.c          |   25 +
 tools/testing/selftests/alsa/seq-ump-test.c        |  798 ++++++
 tools/testing/selftests/alsa/test-pcmtest-driver.c |  187 +-
 771 files changed, 51648 insertions(+), 11246 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/dsp/asus,tf201-dsp.yaml
 create mode 100644 Documentation/devicetree/bindings/sound/airoha,an7581-pcm.yaml
 create mode 100644 Documentation/devicetree/bindings/sound/amlogic,gxbb-audin.yaml
 create mode 100644 Documentation/devicetree/bindings/sound/cix,sky1-i2s-mc.yaml
 create mode 100644 Documentation/devicetree/bindings/sound/cix,sky1-i2s-sc.yaml
 create mode 100644 Documentation/devicetree/bindings/sound/everest,es7202.yaml
 create mode 100644 Documentation/devicetree/bindings/sound/irondevice,ma5311.yaml
 create mode 100644 Documentation/devicetree/bindings/sound/nuvoton,nau8310.yaml
 create mode 100644 Documentation/devicetree/bindings/sound/nuvoton,nau8810.yaml
 delete mode 100644 Documentation/devicetree/bindings/sound/nvidia,tegra-audio-alc5632.yaml
 delete mode 100644 Documentation/devicetree/bindings/sound/nvidia,tegra-audio-common.yaml
 create mode 100644 Documentation/devicetree/bindings/sound/nvidia,tegra-audio-complex.yaml
 delete mode 100644 Documentation/devicetree/bindings/sound/nvidia,tegra-audio-cpcap.yaml
 delete mode 100644 Documentation/devicetree/bindings/sound/nvidia,tegra-audio-max9808x.yaml
 delete mode 100644 Documentation/devicetree/bindings/sound/nvidia,tegra-audio-max98090.yaml
 delete mode 100644 Documentation/devicetree/bindings/sound/nvidia,tegra-audio-rt5631.yaml
 delete mode 100644 Documentation/devicetree/bindings/sound/nvidia,tegra-audio-rt5640.yaml
 delete mode 100644 Documentation/devicetree/bindings/sound/nvidia,tegra-audio-rt5677.yaml
 delete mode 100644 Documentation/devicetree/bindings/sound/nvidia,tegra-audio-sgtl5000.yaml
 delete mode 100644 Documentation/devicetree/bindings/sound/nvidia,tegra-audio-trimslice.yaml
 delete mode 100644 Documentation/devicetree/bindings/sound/nvidia,tegra-audio-wm8753.yaml
 delete mode 100644 Documentation/devicetree/bindings/sound/nvidia,tegra-audio-wm8903.yaml
 delete mode 100644 Documentation/devicetree/bindings/sound/nvidia,tegra-audio-wm8962.yaml
 delete mode 100644 Documentation/devicetree/bindings/sound/nvidia,tegra-audio-wm8994.yaml
 delete mode 100644 Documentation/devicetree/bindings/sound/nvidia,tegra-audio-wm9712.yaml
 create mode 100644 Documentation/devicetree/bindings/sound/nxp,tfa9865.yaml
 create mode 100644 Documentation/devicetree/bindings/sound/ti,tas2557.yaml
 create mode 100644 Documentation/devicetree/bindings/sound/wlf,wm8741.yaml
 delete mode 100644 Documentation/devicetree/bindings/sound/wm8741.txt
 create mode 100644 drivers/hid/hid-topping.c
 create mode 100644 include/sound/max98390.h
 create mode 100644 include/sound/tas2573-reg.h
 create mode 100644 include/sound/topping.h
 delete mode 100644 include/trace/events/intel-sst.h
 create mode 100644 sound/hda/codecs/side-codecs/max98390_hda.c
 create mode 100644 sound/hda/codecs/side-codecs/max98390_hda.h
 create mode 100644 sound/hda/codecs/side-codecs/max98390_hda_i2c.c
 create mode 100644 sound/soc/airoha/Kconfig
 create mode 100644 sound/soc/airoha/Makefile
 create mode 100644 sound/soc/airoha/an7581-pcm.c
 create mode 100644 sound/soc/amd/acp/amd-acp7x-acpi-match.c
 create mode 100644 sound/soc/amd/acp/amd-sof-function-topology-lib.c
 create mode 100644 sound/soc/amd/acp/amd-sof-function-topology-lib.h
 create mode 100644 sound/soc/cdns/Kconfig
 create mode 100644 sound/soc/cdns/Makefile
 create mode 100644 sound/soc/cdns/cdns-i2s-mc.c
 create mode 100644 sound/soc/cdns/cdns-i2s-sc.c
 create mode 100644 sound/soc/codecs/aw88461.c
 create mode 100644 sound/soc/codecs/es7202.c
 create mode 100644 sound/soc/codecs/es7202.h
 create mode 100644 sound/soc/codecs/fm34ne-dsp.c
 create mode 100644 sound/soc/codecs/fm34ne-dsp.h
 create mode 100644 sound/soc/codecs/ma5311.c
 create mode 100644 sound/soc/codecs/ma5311.h
 create mode 100644 sound/soc/codecs/nau8310-dsp.c
 create mode 100644 sound/soc/codecs/nau8310-dsp.h
 create mode 100644 sound/soc/codecs/nau8310.c
 create mode 100644 sound/soc/codecs/nau8310.h
 create mode 100644 sound/soc/codecs/tas2557.c
 create mode 100644 sound/soc/codecs/tas2557.h
 create mode 100644 sound/soc/codecs/tfa9865.c
 create mode 100644 sound/soc/mediatek/mt8901/Makefile
 create mode 100644 sound/soc/mediatek/mt8901/mt8901-afe-clk.c
 create mode 100644 sound/soc/mediatek/mt8901/mt8901-afe-clk.h
 create mode 100644 sound/soc/mediatek/mt8901/mt8901-afe-common.h
 create mode 100644 sound/soc/mediatek/mt8901/mt8901-afe-pcm.c
 create mode 100644 sound/soc/mediatek/mt8901/mt8901-dai-soundwire.c
 create mode 100644 sound/soc/mediatek/mt8901/mt8901-reg.h
 create mode 100644 sound/soc/mediatek/mt8901/mt8901-sdw-legacy-mach.c
 create mode 100644 sound/soc/meson/audin-fifo.c
 create mode 100644 sound/soc/meson/audin-formatter-i2s.c
 create mode 100644 sound/soc/meson/audin.c
 create mode 100644 sound/soc/meson/audin.h
 create mode 100644 sound/soc/qcom/lpass-sm8650.c
 delete mode 100644 sound/soc/soc-devres.c
 delete mode 100644 sound/soc/tegra/tegra_wm8903.c
 delete mode 100644 sound/soc/tegra/tegra_wm8962.c
 delete mode 100644 sound/soc/tegra/tegra_wm8994.c
 create mode 100644 sound/usb/mixer_topping.c
 create mode 100644 sound/usb/mixer_topping.h
 create mode 100644 sound/usb/quirk/mixers/range.c
 create mode 100644 tools/testing/selftests/alsa/config
 create mode 100644 tools/testing/selftests/alsa/seq-ump-test.c

