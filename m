Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291490;
	b=oFx7WZy4x8vIv6tg9wPI/jizycegy4n38e8VsXjBwEtxbA2kTJbjLTBDovnzxabvq4yg
	 h1jyGK8eRrzz7cMv7aQ9YfJe7Kh7ckTxOSZ5xPm1PfQzTy4CFqlSpQFZe67mXlk2wTwGj
	 FY9BGb5fwuQj2RwzZXEm8pbd8EfNzBYIXA7zkJyUc3Nxa/rpFo6uoIhoi20vRaiGjoyJj
	 Vte5sZd+OClUWGg1ulQOYMTyMMIxbiAQ8LbdFnxZtHlmMnTl5fwUbh7Cvi0AsoVES6RAl
	 sBum5Sk4vxmjWqmYH1UB5g5j6ECISdTWLnIoFx70NgIzWT6ANfzIiLAUAlc56Bo5LyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291490;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Debian-User;
	bh=ODP7YuzUAvKFL/09dOvj8Q4fLZoOnnmwtgisUmPhtSU=;
	b=aWdsGxgt/X6io1pPZAgkPAL3v0dTtyydOiTToC3c/QuKdkaIOVQDyYktzP1+yJ5rhHl/
	 aU5boMNNt52kky+RBogFGIbm/aRWESoaRDUb1kt0Ep1YlEtqE61zoT7T9fUtgESPufx2g
	 oQlChRBo1nMuhz8uvsguPAcOvHox3Xyh/TvUnsVA5Wt5vzruy5ujpAtWKw41NKxiO0clu
	 wmOsJWkoNjO4DVYGV80AkMkoYWzhtyS174gFyQjT79NMemc/R1zXy7T/acR3Ha7sNeBmT
	 lucpkZLT4vnLn3CF9FwnfEA2Z9nFzbNjiUBfdLPRmOGqHoqB6hofu1khAmYIFE0zUUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=mcWmZ+4O;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AB3B606A31D;
	Mon, 14 Dec 2026 23:38:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AB3B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=mcWmZ+4O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=ODP7YuzUAvKFL/09dOvj8Q4fLZoOnnmwtgisUmPhtSU=; b=mcWmZ+4OneJTaQ/ZDDsuk3vZpm
	8odL1/RW9iijOvKjDv7StgA6TZpt91awuSu+z9CAEJ48mSNbNTo2SLEGnLb00/LBZ8IHF3JiB2EF6
	kWsmraq93mdFxiRJ1u+oPHbPcwfnggitTiMgk0QM38MDG9DHnbU1yd7TKDEfOyNHfYOB/Q/Fmn5R4
	qX+IHQSygfL9PsKLoIEL+YxYVWQR4pGF7S3d/UsMOFA3vxtICkpe2rygBBU4/sI5f0auN+4ekAxTz
	qndVJXggxZLpif6uUqrMQaV11fsJBQfz/5m9BvVv/4DGF2suGbSVKdn+vVAT4nRPjzEyOmVa3ymly
	Z6QCx5gw==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <fourdollars@debian.org>)
	id 1xdFcJ-0042pL-0y;
	Mon, 14 Dec 2026 23:38:04 +0000
From: Shih-Yuan Lee <fourdollars@debian.org>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Andrea Righi <arighi@nvidia.com>,
	linux-sound@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Shih-Yuan Lee <fourdollars@debian.org>
Subject: [PATCH v4 0/2] ALSA: hda/cs420x: Add MacBook8,1 speaker and headset mic support
Date: Tue, 15 Dec 2026 07:37:12 +0800
Message-Id: <20261214233714.30393-1-fourdollars@debian.org>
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

This series adds speaker and 3.5 mm combo-jack headset microphone support
for the 12-inch MacBook (MacBook8,1, Cirrus Logic CS4208 SSID 106b:6400).

Per Takashi's suggestion, this series is now scoped strictly to Cirrus
codec changes (sound/hda/codecs/cirrus/cs420x.c and models.rst); the
generic HD-audio core lifecycle fixes from v3 will be submitted in a
separate follow-up series.

Patch 1/2 adds the MacBook8,1 CS4208 TDM digital speaker fixup (NID 0x1d /
converter 0x0a, GPIO0 amplifier power, { FL, FR, NA, NA } channel map, and
disabled analog-to-SPDIF sharing).

Patch 2/2 adds asynchronous 3.5 mm TRRS headset microphone polarity
detection (CTIA / OMTP / 3-pole headphone) on pin 0x18 via the CS4208
HS3/HS4 impedance detector.

Changes in v4:
- Drop the generic HD-audio core patch (bind.c/jack.c) from this series
  so Cirrus-specific changes can be reviewed and merged independently.
- Patch 1/2:
  - Check is_jack_detectable() in cs4208_mb81_hp_present() so
    jack_detect=0 configurations do not treat phantom jacks as plugged.
  - Access spec->gen.multiout.share_spdif_kctl directly instead of
    snd_hda_find_mixer_ctl(), and emit SNDRV_CTL_EVENT_MASK_INFO | VALUE
    after clearing share_spdif.
- Patch 2/2:
  - Register the lifecycle device as SNDRV_DEV_JACK (after CS4208 jacks)
    instead of SNDRV_DEV_CONTROL, which snd_device_free_all() skips in
    pass 1, so hs_detect_work is always drained before CS4208 jack free.
  - Make cs4208_mb81_dev_disconnect() strictly non-blocking to avoid
    deadlocking when azx_acquire_irq() invokes snd_card_disconnect()
    synchronously under bus->core.cmd_mutex; drain synchronously only in
    .dev_free() and cs_remove().
  - Track mb81->hs_detected so normal runtime resume restores the cached
    HS switch immediately without re-running destructive impedance
    detection (avoiding mid-stream capture dropouts and D0 wake inflation)
    while still re-detecting on boot, S3/S4 resume, and D3 insertions.
  - Re-check hs_stopping inside hs_mutex in cs4208_mb81_hp_cb().
  - In cs4208_mb81_hs_detect_work(), preserve the debounce PM reference
    and defer if a newer debounced timer is already pending after waking
    from snd_hda_power_up(); move non-blocking cancel_delayed_work()
    under hs_mutex across hp_cb(), cs_suspend(), and cs_init().
  - In cs4208_mb81_hs_detect_locked() out_abort, preserve hs_mic_present
    on bus read errors instead of clearing it without syncing the jack.

Testing and tooling note:
- Runtime-tested on MacBook8,1 (CS4208 SSID 106b:6400) via DKMS: cold
  boot auto-match, 4ch TDM speakers, read-only IEC958 Default PCM switch,
  TRRS headset mic detection/plug-unplug, runtime PM, and S3
  suspend/resume.
- Compile-tested per commit with W=1 under CONFIG_PM=y and CONFIG_PM=n;
  checkpatch.pl --strict clean.
- Concurrency and lifecycle fixes were cross-checked with a Promela/SPIN
  model and automated review tooling (sashiko).

Link: https://lore.kernel.org/linux-sound/20261209143431.19529-1-fourdollars@debian.org/

Shih-Yuan Lee (2):
  ALSA: hda/cs420x: Add CS4208 TDM speaker fixup for MacBook8,1
  ALSA: hda/cs420x: Support headset mic type detection on MacBook8,1

 Documentation/sound/hd-audio/models.rst |   2 +
 sound/hda/codecs/cirrus/cs420x.c        | 949 +++++++++++++++++++++++-
 2 files changed, 945 insertions(+), 6 deletions(-)


base-commit: b3edb5894c81528937dcd2f9d8e61072d1a98f04
-- 
2.39.5
