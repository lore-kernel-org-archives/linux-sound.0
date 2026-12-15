Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330409;
	b=w0JExvdnSy2U9CNPzXagZ2zPDXd5YlYChpVyVHVW+MIY3R5Vs+CwI5KyHABOEQTpytTz
	 fmzoF8uiVn6qOyYQ7Ty8taBh5UOtS5sftmIEXCH0sufsa+uKVgOZZL6fak7gcnRyBF8GM
	 2/sxxJBWmk+E2e4BomGq7RV/uK9Cc0Ko1qW+2+628iPc9B+r2FAY/SFr/mQRg27in4GFv
	 KrEbMNFy7SuSi5jJHOoO0tE4uO7qrK7EkxJiliXyFY/UApjus7fMRd5wEcVMJcUmNyhVS
	 aG6I0vgVZyLy2pzUgtkbRwiMmFhtAWnC33nBpppH+dTCHzVGlkRf2ehyTSf3Ft1WEwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330409;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Debian-User;
	bh=JPH2UqWVMplm3ZcBtHcJ0p/s2tQ5iIt6+cBfhWXwiLM=;
	b=JQCrJC3NSjMKOFDcnC2XmjLZ+9wRZP4TLrHIptajJPbo9oOiTqCfhIbqztDocPQJazbu
	 oQsmqQ/TEIzgKMOXUdJ3iOb/DkSprx7IuPymoMPf7F49vDeCaEAW9/xsZQ1fyV2Zh3GOg
	 SvRqK8tQpUiwjGhDRFkCXNxZ4tq8mBNUMTprD1N/uWSFvdw1AqWt3M2xnldPtUU9C0L/L
	 a4wCKc23AGPsI/BiHVnV5ANdhAa7bGOMG4ZCXqj7kzxZ+MQwKgTW5G7Y9ufQKtKRZdet9
	 mqAeLRbmXRX5gN/iDh7qz8DqGeovorglmTz/s6klhslq54p4SzJL+xTN9uyFLUeKCHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b="RLom/yL4";
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11D12606A31D;
	Tue, 15 Dec 2026 10:26:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11D12606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=RLom/yL4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=JPH2UqWVMplm3ZcBtHcJ0p/s2tQ5iIt6+cBfhWXwiLM=; b=RLom/yL4wCAk8DWJr+/cjw+QIv
	D2QusLtSRN5nAR+Xr4kgJDWMtsRoK+ev1CDLZqbOQ5IzwEWjIFlX+oLkID5Cp8VM79i60aQT0jU7a
	3gMxN7s5xr2O9cjKgc3OIS5s28qOc2YSuIrdgKPKe9xAjYt4d7md+Z4fLgFDmeUlNaxWRLEF0i52y
	GWBtM+/vnOepOcONuZl+h5B7NHL7DT6OVE7rBlzp9JHu4yFYQ99vSkCJeh/RcYHuVVCY3u8NhgKgP
	mKgD4FHzLVDL7wNhy15bckOSa7sh+Jr/u4f2FqQ5vEWo4e9lQzS4nO0rNivKvxqAYm+UBpEuwKpnO
	tCGcFnmw==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <fourdollars@debian.org>)
	id 1xdPjx-004OWO-14;
	Tue, 15 Dec 2026 10:26:37 +0000
From: Shih-Yuan Lee <fourdollars@debian.org>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Andrea Righi <arighi@nvidia.com>,
	linux-sound@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Shih-Yuan Lee <fourdollars@debian.org>
Subject: [PATCH v5 0/2] ALSA: hda/cs420x: Add MacBook8,1 speaker and headset mic support
Date: Tue, 15 Dec 2026 18:26:25 +0800
Message-Id: <20261215102627.12834-1-fourdollars@debian.org>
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

Per Takashi's suggestion, this series remains scoped strictly to Cirrus
codec changes (sound/hda/codecs/cirrus/cs420x.c and models.rst); the
generic HD-audio / ALSA core lifecycle fixes (bind.c runtime PM unbind,
sound/core/jack.c input_dev refcounting, and software-managed jack
polling) will be submitted in a separate follow-up series.

Patch 1/2 adds the MacBook8,1 CS4208 TDM digital speaker fixup (NID 0x1d /
converter 0x0a, GPIO0 amplifier power, { FL, FR, NA, NA } channel map, and
disabled analog-to-SPDIF sharing).

Patch 2/2 adds asynchronous 3.5 mm TRRS headset microphone polarity
detection (CTIA / OMTP / 3-pole headphone) on pin 0x18 via the CS4208
HS3/HS4 impedance detector.

Changes in v5:
- Patch 1/2:
  - Propagate -ENOMEM from cs4208_probe() if allocating spec->mb81 fails
    in HDA_FIXUP_ACT_PRE_PROBE.
- Patch 2/2:
  - Prevent use-after-free when cs_remove() races azx_remove() ->
    snd_device_free_all(): signal dev_free_done at the end of
    cs4208_mb81_dev_free(), skip snd_device_free() in cs_remove() when
    codec->card->releasing is set, and wait on dev_free_done before
    destroying mutexes and freeing mb81.
  - Move snd_device_new(..., SNDRV_DEV_JACK, ...) from HDA_FIXUP_ACT_BUILD
    into cs_build_controls() so registration failures propagate instead of
    leaving mb81->ready permanently false.
  - In cs4208_mb81_hs_detect_work(), retry briefly (50 ms, up to 20 times)
    on -EACCES while retaining hs_pm_held so late bind / rebind (where
    snd_card_register() runs before snd_hda_codec_register() enables
    runtime PM) does not drop initial headset detection.
  - In cs4208_mb81_dev_register(), synchronize against any early runtime
    suspend via snd_hda_power_up() outside hs_mutex before pinning
    hs_pm_held and queueing boot detection.

Testing and tooling note:
- Runtime-tested on MacBook8,1 (CS4208 SSID 106b:6400) via DKMS: cold
  boot auto-match, 4ch TDM speakers, read-only IEC958 Default PCM switch,
  TRRS headset mic detection and plug/unplug, runtime PM D3 idle and
  capture resume, S3 deep suspend/resume, and sysfs unbind/rebind from
  runtime-suspended state with TRRS headset plugged in.
- Compile-tested per commit with W=1 under CONFIG_PM=y and CONFIG_PM=n;
  checkpatch.pl --strict clean.
- Concurrency and lifecycle fixes were cross-checked with a Promela/SPIN
  model and automated review tooling (sashiko).

Link: https://lore.kernel.org/linux-sound/20261214233714.30393-1-fourdollars@debian.org/

Shih-Yuan Lee (2):
  ALSA: hda/cs420x: Add CS4208 TDM speaker fixup for MacBook8,1
  ALSA: hda/cs420x: Support headset mic type detection on MacBook8,1

 Documentation/sound/hd-audio/models.rst |   2 +
 sound/hda/codecs/cirrus/cs420x.c        | 991 +++++++++++++++++++++++-
 2 files changed, 987 insertions(+), 6 deletions(-)


base-commit: b3edb5894c81528937dcd2f9d8e61072d1a98f04
-- 
2.39.5
