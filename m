Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796982586;
	b=D0ddLrrVgmufwtHG0A5F6aIpqgMlp96SJG35NS1Px/r2Rix6ya2bzcgRiHXfMX6djbSK
	 NqUrqwnUdbA2GOQysmqBUj1YzZEHzVFEOnz0yPTSvKNT0ozeMhodNBX3F3UGwdyw6VrGJ
	 wocsnApPmtdiTra76D05NfG1RDmK25EzK8+QPDsH89DQLkfmXixrclPYTdyBpg7VinbgA
	 jfPvKT2yw3vnSzhYtFOZBdLaHoU8xEVvttRwAaYSTdpNiADmwer5bRm0AG6nIasJrlGmE
	 3fqbv1DSwrQsZQtT/Ns6q4F15QtXBRJ0z/DynbOzmqkaNfxD1U8Xg9davp9UXCEPQpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982586;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 User-Agent:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Spam-Flag:X-Spam-Score:X-Spamd-Result:X-Spam-Level;
	bh=A6/vNmN0O3bO4VcBSsbVAe2av4J0+Fn8xvt+W2r6+KQ=;
	b=vGFE9r/Q6q2WziFj+r11GopQ4w59rOudq2kgG2Aw5fkn8d21tXeJkki/Mqa29Mg5fsaa
	 LkOxiv/cRsLjUk/LO8nMaKejaTOanbW2lpCCBSNLhOnhsovCD5z/1SgxffgAo8/Iix27F
	 OFuQYyYfDGsg3UsdU025gPmgUzEKqgYcm5ETPVwMFN0OFEBpYMRy7kNeJOy18pcGnnIW3
	 hZbQ8CscwQBM3NmY73h4hNFFfVW6lBEJUepETeRW2sRI/ZRxMoDBMWv97uDtJ0Mmha0xp
	 N4ckNp9bFXyDSvkpmFV1bHZyvey+Dwl4XWBM8kj9TnJ2gjsoPtdCZiEJ/NBauFy4LRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=gc7Y5TRh;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="Pn+G/rXc";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=gc7Y5TRh;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="Pn+G/rXc";
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E8F2606A33F;
	Fri, 11 Dec 2026 09:49:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E8F2606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=gc7Y5TRh;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Pn+G/rXc;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=gc7Y5TRh;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Pn+G/rXc
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id C26071FB20;
	Fri, 11 Dec 2026 09:49:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796982583; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=A6/vNmN0O3bO4VcBSsbVAe2av4J0+Fn8xvt+W2r6+KQ=;
	b=gc7Y5TRhi24yUjZTR4di2naGHUtzbVE13yqCvF+tEO3Zj7Apg2U6MvkQ8f/bqvqn2xViyo
	2ByIZIg1u2EIS1VFrtAW6EvDxbdCsE+bB9ul0ye88ViNmgleFHMgInyHr8B59nkUr13vjf
	ZDo1lHGbBQf0GoXOpoWUv2z/PP6SXc8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796982583;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=A6/vNmN0O3bO4VcBSsbVAe2av4J0+Fn8xvt+W2r6+KQ=;
	b=Pn+G/rXcO+6dm/ygp9KMo1UBKEVwRe0IXBruB3YwrOcMWdc/CwB+Uo0S0wgjP0qBFoC9fk
	YsfcrjI9kaVQ4RDA==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796982583; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=A6/vNmN0O3bO4VcBSsbVAe2av4J0+Fn8xvt+W2r6+KQ=;
	b=gc7Y5TRhi24yUjZTR4di2naGHUtzbVE13yqCvF+tEO3Zj7Apg2U6MvkQ8f/bqvqn2xViyo
	2ByIZIg1u2EIS1VFrtAW6EvDxbdCsE+bB9ul0ye88ViNmgleFHMgInyHr8B59nkUr13vjf
	ZDo1lHGbBQf0GoXOpoWUv2z/PP6SXc8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796982583;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=A6/vNmN0O3bO4VcBSsbVAe2av4J0+Fn8xvt+W2r6+KQ=;
	b=Pn+G/rXcO+6dm/ygp9KMo1UBKEVwRe0IXBruB3YwrOcMWdc/CwB+Uo0S0wgjP0qBFoC9fk
	YsfcrjI9kaVQ4RDA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 7A73E1344D;
	Fri, 11 Dec 2026 09:49:43 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 7ZlUEzfHG2uvUwAAD6G6ig
	(envelope-from <tiwai@suse.de>); Fri, 11 Dec 2026 09:49:43 +0000
Date: Fri, 11 Dec 2026 10:49:42 +0100
Message-ID: <87jylg6tah.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>,
 Linux Sound Mailing List <linux-sound@vger.kernel.org>, Linux Kernel
 Mailing List <linux-kernel@vger.kernel.org>
Subject: [GIT PULL] sound fixes for 7.4-rc7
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
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
X-Spam-Flag: NO
X-Spam-Score: -12.30
X-Spamd-Result: default: False [-12.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_DN_ALL(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[kernel.org,gmail.com,vger.kernel.org];
	RCPT_COUNT_FIVE(0.00)[5];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Level: 

Linus,

please pull sound fixes for v7.4-rc7 from:

  git://git.kernel.org/pub/scm/linux/kernel/git/tiwai/sound.git tags/sound-7.4-rc7

The topmost commit is 44a441dbb431a9a15f5ed4e6ed6f6269d66b59b4

----------------------------------------------------------------

sound fixes for 7.4-rc7

Nothing thrilling here, just a collection of small fixes.
There is one core fix for sequencer, and all the rest are
device-specific ones as usual.

* ALSA core
- Fix race / potential UAF at SNDRV_SEQ_IOCTL_SET_QUEUE_TIMER ioctl

* HD-audio
- Fix incorrect fixup definitions in Realtek ALC269
- Mute and mic-mute LED quirks for various HP laptops

* USB-audio
- Skip controls of UAC2/3 mixer units with short bitmap
- Fix mixer index bit collision for RME Babyface Pro
- Skip sample rate readback for Razer Kiyo X

* ASoC
- Fixes for AMD ACP70 ES9356 SoundWire support, MECHREVO WUJIE jack
  and ACPI fixes, quirk for Acer Extensa
- Fixes for TAS2781 firmware handling, TAS2783 SoundWire, and RT712
  SDCA PLL2
- Fix Qualcomm payload size calculation in AudioReach
- DT bindings for sun4i-i2s sun50i-h6-dmic

----------------------------------------------------------------

Andrey Starostin (1):
      ASoC: amd: yc: Add DMI entry for Acer Extensa 215-23

Bharat Dev Burman (1):
      ALSA: hda/realtek: Enable mute LED on HP Pavilion Gaming 15 dk-2xxx

Binye Qi (weearc) (3):
      ASoC: amd: Add ACP ACPI flag override for MECHREVO WUJIE
      ASoC: amd: Add ES9356 SoundWire support for ACP70
      ASoC: es9356: Fix jack detection on MECHREVO WUJIE

Derin Eryilmaz (1):
      ALSA: hda/realtek: Enable mic-mute LED on HP OmniBook X 16-bg0xxx

Ismaïl Bahloul (1):
      ALSA: usb-audio: Babyface Pro: keep the mixer value out of the index bits

J Sangster (1):
      ALSA: usb-audio: Skip controls of UAC2/3 mixer units with short bitmap

Jack Yu (1):
      ASoC: rt712-sdca: extend settling time in PLL2 clock patch

Lee Mann (2):
      ASoC: tas2783-sdw: restore the stereo split when no SDCA function data
      ASoC: tas2783-sdw: only split the stereo stream when the amps share a link

Lorenzo Golluscio (1):
      ASoC: qcom: audioreach: Fix payload_size in audioreach_shmem_set_media_format()

Nguyen Minh Tien (2):
      ASoC: dt-bindings: sun4i-i2s: Add Allwinner A733 compatible
      ASoC: dt-bindings: sun50i-h6-dmic: Add Allwinner A733 compatible

Roman Popov (1):
      ALSA: hda/realtek: Add quirk for HP ProBook 455 G8 mute LED

Seyediman Seyedarab (1):
      ALSA: usb-audio: Add QUIRK_FLAG_GET_SAMPLE_RATE for Razer Kiyo X

Shenghao Ding (1):
      ASoC: tas2781: Fix wrong config count used in fw header parsing

Sungwoo Kim (1):
      ALSA: hda/realtek: Fix incorrect fixup definitions in alc269

Takashi Iwai (1):
      ALSA: core: seq: Fix race at SNDRV_SEQ_IOCTL_SET_QUEUE_TIMER ioctl

Zhang Heng (1):
      ALSA: hda/realtek: Fix mute LEDs on HP 255 G10 Notebook PC

---
 .../bindings/sound/allwinner,sun4i-a10-i2s.yaml    |  1 +
 .../bindings/sound/allwinner,sun50i-h6-dmic.yaml   |  1 +
 sound/core/seq/seq_clientmgr.c                     |  4 +--
 sound/core/seq/seq_queue.c                         |  8 ++----
 sound/core/seq/seq_queue.h                         |  4 +--
 sound/hda/codecs/realtek/alc269.c                  | 12 ++++++---
 sound/soc/amd/acp-config.c                         |  6 +++++
 sound/soc/amd/acp/amd-acp70-acpi-match.c           | 30 ++++++++++++++++++++++
 sound/soc/amd/yc/acp6x-mach.c                      |  7 +++++
 sound/soc/codecs/es9356.c                          |  8 +++++-
 sound/soc/codecs/rt712-sdca.c                      |  9 ++++---
 sound/soc/codecs/tas2781-fmwlib.c                  |  4 +--
 sound/soc/codecs/tas2783-sdw.c                     | 27 +++++++++++++++++++
 sound/soc/qcom/qdsp6/audioreach.c                  |  8 +++---
 sound/usb/mixer.c                                  | 20 ++++++++++++---
 sound/usb/mixer_quirks.c                           |  2 +-
 sound/usb/quirks.c                                 |  2 ++
 17 files changed, 124 insertions(+), 29 deletions(-)

