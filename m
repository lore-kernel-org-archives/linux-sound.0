Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031667;
	b=quCFBvhD4Z0ROs0USmvGYKoXD4v2Q0+Vlufqx4IMJ/w6/kmq9GTHgscLXGKmZb4FtWGZ
	 el5HmOfwgpiLPjlgtkGYoRxVdfi/g+gWkiUw1gsDTCKChjYPAt3rRdiHrFogPkJvneNQ9
	 M8PrBDemybCcixl2Guhr4byrgFE4qxHrMX2uDjP6zrUn0BbG5PlOtnlAEKimgTtkhtyq/
	 4vnS7Jf/kNhDtZCJqPa0uQo6SXnZq7p1RiKAqRnGPBm9w8jvw8Q8RnEmAjKdQ1AFWJWaO
	 7XPx1eEAddIAHik5D+vbYSiphalv6hbuOZ9eCKRgFMgdVM+QCQPdqmAmj87HiCLXnnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QYtb+hfDpQp6ezRIabLjc4rxUkAzoJtzR8DbD5b0euM=;
	b=GQzcd5Sex6NjhwSIvJLvDMR9d86zKujkzRQ5NHK7rPECLAIByfsr/0+RW8iKFpWOQQDb
	 NSnGG48hv5gaFvobpXnqXQpJ5csGuWEVg0pN6W6xwusJjy5LkkSfEjQCna6u0O3i5Rrrs
	 59b2GbgQYGEMKTZVgEIs3kd2fB/ApZrkeYCEWAR2uF4+oeI7H4UafEcZRoN65AOko6GGq
	 yx6k0xeAal0udIkjOQI5MtINWVP82eXi0AnILSgu1CVRkVCQP+E+Urj9vT823feDXFqPk
	 I97taUXVBVrf8NBa/7HnFJ8GGrCG/MpQpTYRslJD8W0JAifjVWPdGl2gxdKWnBfueqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ylh3VpXx;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DED1606A31A
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 13:14:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DED1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ylh3VpXx
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so17290515e9.0
        for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 05:14:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798031666; x=1798636466; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QYtb+hfDpQp6ezRIabLjc4rxUkAzoJtzR8DbD5b0euM=;
        b=ylh3VpXxg/YiW0sPHogYBz3AjcWtcRPpH4Zsano7zmP17KNEo4gfcabtFSaLH1FQJM
         Rbg/T3C0xcta3F0ZxpzY9Sd7OcIGU+j3jtwn6XlUJAgCjT/4UeG0TtpFAiVDPZotynDS
         gj063LaSP3M4i/ldsX9Ayecf50Q//XeV5XN+q9mnGHhYaMOjvBY/cZHhpNfz8QuxGXAy
         T1GkxQtjFBO7VZ08XrDDOyzaqTSWeffgGLdGp+8eHKXl0HFvYQpCLQqTB9gB6FZjahQ0
         sDPWyUMewiGMZfdSlTbUSFx08+9QI5ZJdAw+KcmiSsCHrZP+on1qVw1SS/Dwzt0NnUFR
         //tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798031666; x=1798636466;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QYtb+hfDpQp6ezRIabLjc4rxUkAzoJtzR8DbD5b0euM=;
        b=Z/8E87EOT5wTY3/8eBbrhTLtWCsgbfZJgcyHe/0mawTTGzvcT0HXOmthvU4k41c1i3
         kxRoOsya8f4enREll2uiJjZMpkbv5JCihs4mc0p44i9H7LYsxUvygZS2S+9ArVH2tEKO
         OwX9xYtyPHi9zHl0i3zF84eKQendi06zHeky0YzjoCLXG2pg+bSu6vtxfOXB1TFkE7IV
         L0hsCKzK5DhFdG6gtxTruMZ296bQVOO6nO5l5y5Vja5NvrEe3V/BXWBhsEj8VRli2+ny
         Cq81yuZTz3Ew8uCSeyT8rtp5hn/2VUAJA5lG9/JHzDsMua4WZn+HNcb9xT2J3zfj/y5y
         N+tg==
X-Forwarded-Encrypted: i=1; AL+hErGGYDNUAw4309qa8hFKKdrRHZocDdnb8dim5RGy+eKkDIrZrUzGsONwO+S/1/KbI2W5VErKHpZX9+BaUQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uH0QX5HYaydjVZBSOsJ5d1xIMBf9Up66AblPlmBr+i4h1d4bVcY
	IC5SBNyX3V3sSpPmH/PwYT8BhgKj8ftV7QMRuzRSHeySb12xyx4/r7t8
X-Gm-Gg: AZFdTZepbfPVb/fCmcPjNFwlUUIJlxwt0O7vJ5Zc9j5cnQLtzvZ2WErL0LRjtc1kFmL
	ICuqkiipLrXfKoEtQX6PJE/EzrFwWERTqhmEGu5fkjhze83I4WJeNal/NMyBsLRDW6OcSHnRcBD
	haDp9TTTs8qBRfdulVYItz8Ca4nPvwyI5W9bqOn61XEu2yWQZNacRIwYbfZz01T+TPnBEpNzTt1
	/YsBpp6S0ngxKvto9wWDWEfMS9VUrblwL/gL/Kxqj9/jaTs3TlmEuazARMkdulwi+powwbpe68a
	tcXr9w40w3R3gF6INAAvH3hUJyR0N7FOShcx70jOfiqUE/ZCVszijouon8qhVJJT5MFoCC9BKCp
	3E5KycL3s+akA5xcjl5oF2Lq2zPzeGq4p2MY3dIt8H7OPbaPHAuahhD96MQY47xQjoLLkiGBtGO
	f+b0eHp4hNBjXXyDUj/CKSYmsBKEESMK8sSvtPSh0lCDEkxcf51UwzcKruHvXgpBnnhvzHV2HOx
	WxrZtZ7mm8q8UorihlFgo8ZjNi3Tmc4Kt9S/dlbdVkJK9n4PP0y5IcjmcXyGUG3cade4JSubwGH
	qdtmH7WpIGxHy+QcJy/+CrGMzVNgqlxSrnYTIKIrmD/IHGn2EKb4BC9C1papNWVm2E6qS97GKQZ
	WHCrx+blysSCZs+aYQyBUbMGkMPRgJycd6hoU
X-Received: by 2002:a05:600c:a06:b0:4bc:8888:bf00 with SMTP id 5b1f17b1804b1-4bdcf8b5dc6mr94407235e9.24.1798031665551;
        Wed, 23 Dec 2026 05:14:25 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:be98:7419:996e:39c0:c980])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm342495005e9.14.2026.12.23.05.14.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:14:25 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: broonie@kernel.org,
	linux-sound@vger.kernel.org
Cc: lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	cezary.rojewski@intel.com,
	peter.ujfalusi@linux.intel.com,
	yung-chuan.liao@linux.intel.com,
	kai.vehmanen@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	oder_chiou@realtek.com,
	jekhor@gmail.com
Subject: [PATCH v2 0/5] ASoC: ts3a227e: Recover headset buttons and sequence microphone bias
Date: Wed, 23 Dec 2026 14:14:08 +0100
Message-ID: <20261223131413.3654591-1-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Hi,

Please use this series in place of v1. It fixes TS3A227E jack state
handling after register errors and headset replacement, then adds
an opt-in bias path for the Yoga Book YB1-X91L. Patches 1 and 2 can
be taken together independently of the bias changes.

Changes since v1, following Sashiko's review and further testing:

- Read initial accessory status before publishing the IRQ and
  component. Persist the need to recheck state across interrupts.
- Drop stale key bits when restoring detection after a swap.
- Replace direct access to the supplying DAPM context and jack pin
  list with a jack pin and a separate RT5677 bias path. Run the
  existing VREF callback on jack-only power-up.
- Disconnect before card suspend and on link exit. Cancel pending
  work and release held keys. Reconnect after codec resume.
- Move the wait out of the jack and DAPM locks. Recheck after the
  card reaches D0 so the final endpoint sync cannot consume part
  of the settling interval.

During development, a timer started in resume_post() enabled keys
as little as 14 ms after the endpoint powered up. The machine
driver requests 50 ms. With this revision, the interval from the
Headset Buttons POST_PMU callback completing to KP_ENABLE was
70 to 84 ms across five s2idle resumes, including two swaps from
a JBL headset to a Blukar. All four play/pause presses produced
one press and release each. No extra keys appeared in this run.

Testing used a local Linux 7.4 build on the X91L with the reviewed
RT5677 sources, an external TS3A227E module and local platform
prerequisites. A separate board change sets the switch reference
to 2.7 V. One swap used a temporary 1 s insertion debounce and the
other used the default 90 ms. This series changes neither setting.

Earlier tests showed intermittent headset misclassification and
spurious volume events, including on awake insertion. These remain
unexplained. The headsets had no dedicated volume buttons. Playback
was disabled and the idle power cost has not been established.

I checked the shared driver with W=1 on x86, arm and arm64 and
Sparse on x86. Tests included injected register errors and a QEMU
ASoC card with mocked hardware. Persistent I/O faults can require
a later interrupt for recovery.

OpenAI Codex assisted with analysis, code, tests and patch text.

v1: https://lore.kernel.org/r/20261223023842.1652671-1-mauriziocasciano7@gmail.com

Maurizio Casciano (5):
  ASoC: ts3a227e: Check accessory reads before reporting jack state
  ASoC: ts3a227e: Restore button detection after a headset swap
  ASoC: ts3a227e: Defer key detection for jack-powered bias
  ASoC: rt5677: Provide a bias path for headset buttons
  ASoC: Intel: cht_rt5677: Sequence headset keys with codec bias

 sound/soc/codecs/rt5677.c           |  22 +++
 sound/soc/codecs/rt5677.h           |   1 +
 sound/soc/codecs/ts3a227e.c         | 253 ++++++++++++++++++++++++----
 sound/soc/codecs/ts3a227e.h         |   3 +
 sound/soc/intel/boards/cht_rt5677.c |  45 ++++-
 5 files changed, 291 insertions(+), 33 deletions(-)


base-commit: fb77217c25b3dac0d19830c2841c17f2b5287e2a

With Best Regards,
Maurizio Casciano
