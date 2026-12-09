Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826893;
	b=3bbN/Y00auxA6m8wxkea9Otgn3D6RrVRrFsqXOdmgm1o3p4TplyAy6nzk1jBVEEIXGEG
	 o1mzkNoGUOUndezgWdIuCG0JiP8gDFwj3emf0PgG9yeeIVmkFmlhww5GMeil4YoJF82MN
	 DFW7O+xDUCdzqSTjrVdrWWHb6C1/IUSPsd/jNCfGTx0Jva8zdiTieaZpSg12jDphAzU4Z
	 kW/lLb7oTX2lJOqebNKBWAzDahosV+4w5r3zQhYR3SqasJ+JVACQSI043+cEsl235oEiP
	 cgYb+X9iGNx4Whd/wPnH0FuZUysluqKehnXReqa8lYo5pZcc9J59hBBDuJD0fL1mHMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826893;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Debian-User;
	bh=uU7yDUJXuvoHw0JkPb0WwufUiz/MKzz6e89OtkQsJaw=;
	b=r4T6KlOlnvg0bIP+Vi7DNOb3k/3PHGundkb98L5m/AcmsLfzD0W7GHKOsKYBMILHWNZi
	 CnkNPJVsxrIo3OUyDkk2p/IkfdyBgFDRNEQyMEoLEfQHtUP215Wne8dQcZm9CCmDCTjCV
	 Rf5vphBBzCxyUjSxa3zaYjyDLreRMD4jfxuUAnlhnqGAwEOMeJOZEwt/dti33PMRA4gaI
	 NWXMPfuBH+20FPq0p0vqSyrVfVZoB77mB4O0gjPKfypXgghRzSYWPaLuSM3DbQL2DfKb9
	 xu7obHmE8WQmONXa3p5E89I+YxqY3ifJCFaYQGxzO9jkFD7BYrV9DkYiGmdE+vZK2GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=lecCA+Gx;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7E9E606A330;
	Wed,  9 Dec 2026 14:34:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7E9E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=lecCA+Gx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=uU7yDUJXuvoHw0JkPb0WwufUiz/MKzz6e89OtkQsJaw=; b=lecCA+GxQXa4vRk/gaZufrz4Dl
	1yPuNnEk+5NslHDY5CkBOSMLxVFo42wPJPyWuKn215Qyq0/A2c53qaHCZbbB8j86jrYJacSTpqr7t
	Lzv4tvRow+sM4ABnU/V9bo1uvi+3sjppUNmAl3dQSXt1yfexdpz+1IcvWoR0DPYZBg1AJpDJuRGbp
	GXcZgiEiveji+dpxZGUrYHYLt+gR7ppirdqfJODCOX99ytjIq7XCAzvoXUN5a2ve1MASHYJ1XGUYT
	UB6SJXL79fHmZU1F6jTnNCBLM98FF80BcdxoQlsgovKiu9wca1rTMQp6/e+h2PrP6/o4TL7C53YHo
	wIss6P1A==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <fourdollars@debian.org>)
	id 1xbIki-0077cN-2d;
	Wed, 09 Dec 2026 14:34:41 +0000
From: Shih-Yuan Lee <fourdollars@debian.org>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Andrea Righi <arighi@nvidia.com>,
	linux-sound@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Shih-Yuan Lee <fourdollars@debian.org>
Subject: [PATCH v3 0/3] ALSA: hda/cs420x: Support speakers and headset mic on MacBook8,1
Date: Wed,  9 Dec 2026 22:34:28 +0800
Message-Id: <20261209143431.19529-1-fourdollars@debian.org>
X-Mailer: git-send-email 2.39.5
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Debian-User: fourdollars

This series adds audio support for the 12-inch MacBook (MacBook8,1,
CS4208 SSID 106b:6400):

- Patch 1/3 fixes three core HD-audio codec teardown and jack-polling
  races exposed while hardening this driver (and also affecting existing
  drivers such as ca0132 and cm9825).
- Patch 2/3 adds the CS4208_MB81 fixup for the four Maxim MAX98357B
  Class-D TDM digital speaker amplifiers (pin 0x1d, converter 0x0a,
  GPIO0) and speaker/headphone automute.
- Patch 3/3 adds 3.5 mm combo-jack headset microphone support (NID 0x18
  on ADC2 0x07) with asynchronous CTIA/OMTP/3-pole impedance detection
  and runtime PM / system sleep / teardown synchronization.

Thanks to Andrea Righi for testing v2!  His Tested-by tag has been
dropped for v3 due to the substantial lifecycle and concurrency changes
since v2.

Changes in v3:
- Patch 1/3 (new):
  - In hda_codec_driver_remove(), pin runtime PM active with
    pm_runtime_get_sync() across driver->ops->remove() and
    snd_hda_codec_cleanup_for_unbind() (canceling jackpoll_work again in
    case resuming re-armed it), then drop it with pm_runtime_put_noidle()
    once runtime PM is disabled.  This prevents pm_wq from racing
    ops->suspend()/resume() against codec->spec teardown.
  - Move snd_hda_jack_tbl_disconnect() after driver->ops->remove() so
    codec delayed jack work canceled in ->remove() cannot race
    input_dev teardown.
  - Skip jack->block_report entries in snd_hda_jack_set_dirty_all() and
    snd_hda_jack_poll_all() so jackpoll_ms and resume do not overwrite
    software-managed or transitional jacks.
- Patch 2/3:
  - In HDA_FIXUP_ACT_BUILD, update the IEC958 Default PCM Playback
    Switch kcontrol access under card->controls_rwsem (with
    snd_ctl_notify(INFO)) before clearing share_spdif under
    codec->spdif_mutex, preserving controls_rwsem -> spdif_mutex order.
  - Check HDA_JACK_PRESENT in cs4208_mb81_hp_present() and gate callback
    registration on is_jack_detectable() so jack_detect=0 phantom jacks
    do not permanently mute the speakers.
- Patch 3/3:
  - Register an SNDRV_DEV_CONTROL lifecycle device so boot detection
    starts only after SNDRV_DEV_JACK registration and hs_detect_work is
    stopped and drained before SNDRV_DEV_JACK teardown on card free;
    remove cs_pm_ready() / pm_retries polling.  Synchronize mb81->ready
    and need_boot_detect under hs_mutex.
  - Pin runtime PM via CLASS(snd_hda_power_pm) before taking hs_mutex in
    cs4208_mb81_mic_autoswitch() to maintain runtime PM -> hs_mutex
    ordering.
  - Hold a runtime PM reference across the 500 ms plug/S3 debounce
    window so short autosuspend_delay_ms values do not cancel pending
    detection.
  - Cache mb81->hs_switch and restore it immediately on runtime resume
    to avoid capture-start silence, while still queuing debounced
    re-verification (as MacBook8,1 lacks D3 jack wake).
  - Preserve hs_mic_present when a detection run is superseded by a
    jack bounce, check all HDA verb reads against -1U and COEF reads
    against < 0, and guard CONFIG_PM=n shutdown paths.
  - Clarify that pin 0x18 needs snd_hda_gen_fix_pin_power() because
    path->pin_enabled is never set without mechanical jack sense
    (superseding the dyn_adc_switch question from v2).

Open question for maintainers:
- For disabling analog-to-SPDIF sharing on MacBook8,1 (Patch 2/3), v3
  clears SNDRV_CTL_ELEM_ACCESS_WRITE and share_spdif in
  HDA_FIXUP_ACT_BUILD under controls_rwsem -> spdif_mutex.  Would you
  prefer a generic `no_share_spdif` flag in `struct hda_gen_spec` so
  snd_hda_gen_build_controls() skips creating the share switch
  altogether?

Testing & tooling note:
- All three commits were individually compile-tested with W=1 under both
  CONFIG_PM=y and CONFIG_PM=n, and pass checkpatch.pl --strict.
- Patches 2/3 and 3/3 were tested on MacBook8,1 hardware (CS4208 SSID
  106b:6400), covering 4ch TDM speaker playback, runtime PM suspend and
  resume, physical 3.5 mm TRRS headset plug/unplug detection, and S3
  suspend/resume (S3 tested with unrelated platform workarounds: LID0
  disabled, brcmfmac unloaded, and work-in-progress applespi/spi-pxa2xx
  patches applied).  Patch 1/3 was compile-tested and checked against a
  SPIN Promela concurrency model (not yet runtime-tested on hardware).
- Automated review (Sashiko), formal concurrency modeling (SPIN), and an
  AI coding assistant were used to locate and verify the v2 -> v3
  concurrency/lifecycle fixes; all code and commit messages have been
  reviewed and verified by the author.

Link: https://lore.kernel.org/linux-sound/20261208143548.7333-1-fourdollars@debian.org/

Shih-Yuan Lee (3):
  ALSA: hda: Fix unbind PM/jack teardown ordering and skip blocked jacks
    on poll
  ALSA: hda/cs420x: Add CS4208 TDM speaker fixup for MacBook8,1
  ALSA: hda/cs420x: Support headset mic type detection on MacBook8,1

 Documentation/sound/hd-audio/models.rst |   2 +
 sound/hda/codecs/cirrus/cs420x.c        | 931 +++++++++++++++++++++++-
 sound/hda/common/bind.c                 |  13 +-
 sound/hda/common/jack.c                 |   5 +-
 4 files changed, 942 insertions(+), 9 deletions(-)


base-commit: b3edb5894c81528937dcd2f9d8e61072d1a98f04
-- 
2.39.5

