Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606789;
	b=2chk+6LwKmXR7P8rk7PO69AWM5SX16MZ8n23ZNEHIAhFoqzYcZEZRngvaFC9JculPnyZ
	 alfQ6+TTTYsRMwfir4YkRDgsyyGD2WXkdZVo1gswnj/c2qOa9bwdIWL9uqgKK/nzyl9/A
	 O6M8h4Bl/L8gi9uoTqnvkHsRXFVeo0TkJkfGKfXErL47VyOtNnQRsVNT4cGiL18sGTE/G
	 26WZy/4fDFTcF64KNy5sT9PsLcufocon3mOxfPWhyQhthX5SFGIGqNnS19SMu7ujzNZy3
	 /vR7JtsM6pYWGdv4cmTY73rHy8mynSfpAp6+5X1zqBrFbS+ewAxRNYGJm0ByOfWZHqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606789;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Debian-User;
	bh=4DENKikom42Flq08K/+vmZ8Fi+dsmmR1rjUwGHn+bP0=;
	b=TIlBU/4vnVxuHDmEPrE3D4yPQOtFqnbWm4TWHLKLAFLUI6Iw2e2wBzp5VeRns2PEo8ce
	 NAI5hjPtkPxfnAS9jb3D6M3O48dDE59zXPbgd6UISyal9Xhht/UqvXnA/LNyyAAsRmVz5
	 ZxPHpqblRPlxsMpIINCb3CijfEUokuRy7+zfq1s3eoPRlflFUo6VjwQBKmvOGvXme2JyL
	 k/v4GW4/tdga+Fl15A8TtHKK68uu+EHntJ6ppqWURkBmJ5Mgw7f7EGOwp/xshxi8AXpys
	 SHPrhhP+AL2zH3LUj1qQ8Azw7sjK2bq+uz2kAkJ4OdtXWBZPmUohtQiyYWb5eW+CCSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=tFgL409F;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 817BF606A681;
	Fri, 18 Dec 2026 15:12:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 817BF606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=tFgL409F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=4DENKikom42Flq08K/+vmZ8Fi+dsmmR1rjUwGHn+bP0=; b=tFgL409Fs3MJ3oNK5ar3KGSEA4
	z0i70CmTat4if4u1IDuDn8iDYHCg1dQzQzk33VKCByEIrDuwzpXdWK+rllMhbhLszjKqFglrY/GDE
	PRT4M0yF4vpeF+kGMfswgVoLrq9Us9aCf/jhzSvj6HtJiiPCyVa/EeJGp4enULD+tEnXnam5BPqUL
	2W36aLAvp1wcMVupiRfJ3hPkS/Yp4wxM9biPLnm0/fvet7XnWolZdHYS/MpGwGT3wSndct0Q7Q89G
	HN+/zWR5se3oRsY20pmYJCv2PcNVW3UgfhPZbraXbB5pPzSSej+CezP1D3Wm+e5igCGE9vd7UcG/3
	9h3xnndw==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <fourdollars@debian.org>)
	id 1xeZdS-000aib-1p;
	Fri, 18 Dec 2026 15:12:43 +0000
From: Shih-Yuan Lee <fourdollars@debian.org>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Andrea Righi <arighi@nvidia.com>,
	linux-sound@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Shih-Yuan Lee <fourdollars@debian.org>
Subject: [PATCH v6 0/2] ALSA: hda/cs420x: Add MacBook8,1 speaker and headset mic support
Date: Fri, 18 Dec 2026 23:12:29 +0800
Message-Id: <20261218151231.8617-1-fourdollars@debian.org>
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

This Cirrus-only 2-patch series adds full speaker and 3.5 mm combo-jack
headset microphone support for the 12-inch MacBook (MacBook8,1, CS4208
codec SSID 0x106b:0x6400), touching only sound/hda/codecs/cirrus/cs420x.c
and Documentation/sound/hd-audio/models.rst:

- Patch 1/2 configures the 4-channel TDM digital speaker path (pin 0x1d,
  converter 0x0a, Boot Camp CONF_0807 NID 0x24 coefficients, GPIO0
  amplifier gating, { FL, FR, NA, NA } chmap, and disabling analog-to-SPDIF
  stream sharing).
- Patch 2/2 adds CTIA/OMTP 4-pole headset microphone detection and
  switching (GPIO4/GPIO5 DFETs, NID 0x24 CIR 0x19/0x1a/0x1b auto detector
  with manual comparator fallback, pin 0x18 power/auto-mic integration,
  and debounced runtime/S3 PM handling).

As discussed earlier, generic ALSA / HD-audio core lifecycle and jack
polling improvements (sound/core/jack.c input_dev refcounting,
sound/hda/common/bind.c unbind runtime PM protection, software-managed
jack flag in sound/hda/common/jack.c, unbind fixup cleanup in
sound/hda/common/codec.c, and optional hda_gen_spec share_spdif
suppression) are kept out of this series and will be submitted separately.

Changes in v6:
- Rebased onto latest sound/master (220f033ef463, which already includes
  fa6c7b8cc73f moving block_report out of the hda_jack_tbl bitfield).
- Patch 2/2: In cs_init() on S3/S4 resume (sys_resume), call
  cs4208_mb81_reset_hs_state(codec, false) so hs_mic_present is cleared
  alongside hs_switch and hs_detected; previously hs_mic_present remained
  true while hardware HS3/HS4 were grounded, which could leave capture
  stuck on grounded pin 0x18 if re-detection aborted on a bus error.
- Patch 2/2: Remove the custom SNDRV_DEV_JACK snd_device lifecycle hook
  and codec->card->releasing checks (-91 lines) so cs420x.c stays
  self-contained and never touches the unlocked card->devices list during
  concurrent unbind/card removal:
  * Run initial headset detection synchronously at the end of
    cs_build_controls() while probe holds codec_bind_lock, the codec is in
    D0, unsol events are gated by !codec->core.registered, and pin 0x18's
    jack already exists with block_report set (0 ms when unplugged).
  * Simplify cs_remove() to cs4208_mb81_stop_detect(mb81) and unify stop
    checks in cs4208_mb81_is_stopping() (hs_stopping || card->shutdown ||
    cs_is_shutting_down()).

Changes in v5 (https://lore.kernel.org/linux-sound/20261215102627.12834-1-fourdollars@debian.org/):
- Patch 1/2: Propagate -ENOMEM from cs4208_probe() if allocating
  spec->mb81 fails.
- Patch 2/2: Propagate snd_device_new() errors, handle late-bind -EACCES,
  and synchronize cold-boot detection with runtime PM.

Changes in v4 (https://lore.kernel.org/linux-sound/20261214233714.30393-1-fourdollars@debian.org/):
- Split into a pure Cirrus-only 2-patch series per Takashi's guidance.
- Fixed jack_detect=0 in cs4208_mb81_hp_present(), share_spdif_kctl
  notification order, hp_cb() recheck, bus_err out_abort preservation,
  jack-bounce pending work handoff, and avoiding mid-stream re-detection
  on normal runtime resume.

Testing:
- Tested on MacBook8,1 (CS4208 SSID 106b:6400) with both unplugged and
  4-pole TRRS headset states: cold boot (~192 ms sync detect when plugged),
  D3 runtime PM autosuspend/wake capture, sysfs unbind/bind from D3,
  sysfs reconfig, and S3 deep suspend/resume followed by capture (all
  clean with zero dmesg warnings/errors).
- Compile-tested with W=1 under both CONFIG_PM=y and CONFIG_PM=n,
  scripts/checkpatch.pl --strict (0 errors, 0 warnings, 0 checks), and
  verified state-machine transitions with SPIN.

Shih-Yuan Lee (2):
  ALSA: hda/cs420x: Add CS4208 TDM speaker fixup for MacBook8,1
  ALSA: hda/cs420x: Support headset mic type detection on MacBook8,1

 Documentation/sound/hd-audio/models.rst |   2 +
 sound/hda/codecs/cirrus/cs420x.c        | 900 +++++++++++++++++++++++-
 2 files changed, 896 insertions(+), 6 deletions(-)


base-commit: 220f033ef463fb0fd12984255bd5ed20989afe45
-- 
2.39.5

