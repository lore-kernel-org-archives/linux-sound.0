Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740566;
	b=FubxbdCifq8vakqE6EPWFwIy1HJj8iGRKdEFtSL93/kV0M0Qz3z704jsmdxRs9o40Jaf
	 eQeIagCICzrbgRpZw4M4Qv19bNUpKFSOfDsB47obFdcbjMpTqWoO5o4mSkMtCUX+De9fF
	 ZLNBUJ9i2GQ93QDRh7FmbOBrO7WArr7mgPNQ2U1HvnHbqghSWn36gA/tk+EJNcV5sCJ41
	 vcY5gDO2QTCSxAXSeWMB+OtOc37070QAHvj/ZsQxp/8YzCXZuGQXrsLbeD/0KzxYiq9Bt
	 cLJd4bFvt46q2U3YdWHm8q1P/9E8t9pXVk8cHoDT2HSLwn/3T+r1RhCcQIQDRmF3cPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740566;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Debian-User;
	bh=ErN8aXK0iidt4hYZNSmtA21jP4YklVewwK54jB9E+BQ=;
	b=1ONQ4BmOQ2uMvdjN0Nkz/TIJ6t7vQZeyZZlRNWrq0euiLHBYXI3ti5eykx8/EEkClXEB
	 BMFTJM+9CiYkUSLnzsjFesIc4Abp/1e3NQQj47fwxxe3B8YeE2BoI6pUWhHmI65cVlcEr
	 PUYR7tZo5x10TVO+N7QwZbOVv+224p4ySKw/cSuxoDauoyyzez+BZWxWVXHJh6XLzz5Jr
	 pyy2SlUlxbrX2hpYK0fdJmJ7qUXPuqDuHdpniOs/5xWEUjO0u9dt9yjcSSzswrhu2Szbq
	 syG8mdsYihqDtl80eHicZELIgmTZfZJFLEr3QGe16OKPf/wot9dQ05e4VLk2Q1bPLSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=qc22WoLc;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97E9B606A32F;
	Tue,  8 Dec 2026 14:36:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97E9B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=qc22WoLc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=ErN8aXK0iidt4hYZNSmtA21jP4YklVewwK54jB9E+BQ=; b=qc22WoLc0bMRea7qyN1wW4FFd7
	htyzv0XYN7YFO+i9wlKSwAojNP5pLVrrWHWjAhdfb304Ao4M8gpu6qeHyTgcIwcnbFDXKGHoG7YIU
	hIqnkHglA3qW2DMoEVVgAKL1rWzF5izgJbrCh/hx1U++D7nuKpyRHRklzSfHqvA4r8sxiH5RPB8R8
	wUeQec/YJys9npk6bIQUuzj8BdErXxwO6aDLGU7P+iH37LpawpvPdDSVp+lN4fdygR4r0ZwPZnuiS
	Vv+epEpO7dJAXLxExqg9K7p8LXRAH6dj918Hm+ois4ACThs4DLffDu0kreYR1/9CjjbLKOsoPsy8u
	rt8Quo7A==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <fourdollars@debian.org>)
	id 1xawIQ-006Fxg-1B;
	Tue, 08 Dec 2026 14:35:58 +0000
From: Shih-Yuan Lee <fourdollars@debian.org>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Andrea Righi <arighi@nvidia.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Shih-Yuan Lee <fourdollars@debian.org>
Subject: [PATCH v2 0/2] ALSA: hda/cs420x: MacBook8,1 speakers and headset mic
Date: Tue,  8 Dec 2026 22:35:46 +0800
Message-Id: <20261208143548.7333-1-fourdollars@debian.org>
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
codec SSID 106b:6400, Cirrus Logic CS4208), which currently has no
working internal speakers or headset microphone on mainline.

Patch 1 adds a CS4208_MB81 fixup for the four MAX98357B TDM speaker
amplifiers (digital pin 0x1d / converter 0x0a, enabled via GPIO0), with
a { FL, FR, NA, NA } channel map and GPIO0 automute on headphone
plug/unplug.

Patch 2 adds 4-pole TRRS headset mic support.  Pin 0x18 has no
mechanical jack sense, so CTIA/OMTP/3-pole polarity is detected with the
CS4208 HS3/HS4 impedance detector and routed via NID 0x24 CIR 0x1a.

Changes since v1 [1]:

 - Patch 1: Pin runtime PM with CLASS(snd_hda_power_pm, pm)(codec)
   before taking mb81->gpio_mutex in cs4208_mb81_update_gpio() to fix
   the runtime PM <-> gpio_mutex lock inversion / deadlock reported by
   Sashiko AI review and confirmed by Andrea Righi.
 - Both patches: Add Tested-by: Andrea Righi <arighi@nvidia.com>
   (independently verified on another MacBook8,1, Early 2015, Core
   M-5Y31, CS4208).
 - Rebased onto tiwai/sound master (989f9fa70f46) so the series applies
   cleanly on top of the MacBookPro 11,1 CS4208 quirk (0x106b:0x5d00).

[1] https://lore.kernel.org/linux-sound/20261201153214.25157-1-fourdollars@debian.org/

Userspace needs a matching alsa-ucm-conf profile (SplitPCM to expose the
4-channel TDM PCM as a stereo sink); I will send that once this is
settled.  Background and reverse-engineering credits are in
https://bugzilla.kernel.org/show_bug.cgi?id=110561 (Leif Liddy,
Thomas Shirley, Zach Robinson and others).

Questions for review:

 - Patch 1 locks the "IEC958 Default PCM Playback Switch" read-only in
   HDA_FIXUP_ACT_BUILD to stop analog playback from being mirrored onto
   the 4-channel TDM converter.  Would you prefer a flag in
   hda_gen_spec (e.g. no_share_spdif) that skips
   snd_hda_create_spdif_share_sw() instead?
 - Patch 2 calls snd_hda_gen_fix_pin_power() for pin 0x18, because
   dyn_adc_switch does not propagate stream_enabled to the newly
   selected input pin when switching an already open capture stream.
   Should this be fixed in generic.c rather than worked around here?

Known limitations: speaker protection (pin 0x22 IV-sense) is not
implemented, so keep volume moderate.  Only MacBook8,1 was tested;
MacBook9,1/10,1 share the hardware family but are not added.

Testing, on a real MacBook8,1 (Ubuntu 7.0.0-44-generic, built as an
out-of-tree module of this cs420x.c since no mainline kernel with this
base is installed there), plus independent testing by Andrea Righi on a
second MacBook8,1:

 - Cold boot matches the quirk; speaker playback (4ch/44.1kHz/S16_LE
   via UCM SplitPCM), headphone plug/unplug with GPIO0 automute,
   internal mic, and TRRS headset mic hotplug all work.
 - Runtime PM D3 -> D0 -> D3 transitions (with power_save=1) keep
   runtime_usage balanced at 0, restore GPIO0/4/5, and work across S3
   suspend/resume.  On this machine the codec does not wake the HDA link
   from D3 on jack plug/unplug, hence cs_init() re-runs debounced
   detection on resume.
 - Caveat for S3: on this MacBook8,1 suspend/resume is only reliable
   with three platform workarounds that are unrelated to this series:
   the ACPI LID0 wakeup source is disabled (otherwise the machine
   wakes again about 2 seconds after suspending with the lid open),
   the WiFi/Bluetooth kernel modules are unloaded before suspending,
   and my separate spi-pxa2xx patchset (currently under review) is
   applied.  Without those, suspend/resume fails or wakes up
   immediately regardless of this driver.
 - Analog headphone playback (hw:PCH,0, 48/96 kHz S32_LE) leaves
   converter 0x0a idle (stream=0).
 - checkpatch.pl --strict is clean and W=1 builds with no warnings on
   tiwai/sound master.
 - The locking and runtime-PM interaction (hs_mutex and gpio_mutex vs.
   runtime PM, mixer automute callbacks, unplug vs. resume, unsol vs.
   resume) was modelled in SPIN and checked exhaustively (0 errors;
   reproducing both the self-deadlock and AB-BA deadlock when the
   CLASS(snd_hda_power_pm) guard is removed).

Tool disclosure: I used an AI coding assistant for review feedback and
iteration on the code and for drafting parts of the changelogs, and the
SPIN model above was written with its help.  I reviewed and tested
everything myself and take responsibility for the submission.

Shih-Yuan Lee (2):
  ALSA: hda/cs420x: Add CS4208 TDM speaker fixup for MacBook8,1
  ALSA: hda/cs420x: Support headset mic type detection on MacBook8,1

 Documentation/sound/hd-audio/models.rst |   2 +
 sound/hda/codecs/cirrus/cs420x.c        | 756 +++++++++++++++++++++++-
 2 files changed, 752 insertions(+), 6 deletions(-)


base-commit: 989f9fa70f465ec623af9fe0e5bcc4c643f55db1
-- 
2.39.5

