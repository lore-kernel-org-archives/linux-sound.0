Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798305445;
	b=U55t5qTaYc51bVE5QzQrv0H2hSBHowk4KaChU75M5QztJSL5e/35NaXxhYb66e7tel4u
	 xNs/L0C2DsiTniToTly57ySddKEt4UjTkLeld2g1ccCbEHLvj4ThDDXlzYNcZDsfp4NX/
	 3e030wYRO5DRvYQr4FDK9skc6JDfCR8eFA0C1x5v3qaItPFPI2uepHIG/absIU0z1m/3c
	 3N8pB3iZy8AMNXcVWNoxbyfTPBbr2Qccj5tJpOg4DrmE/kgP9dIDzAPhwQpzDGJ0QDHGI
	 WbCrGyQEbxwqZC8lCVCr2yOM/jFdf/aFcC7j1b1ZfME0EevLDhLetOMvUHBFDwKkRgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798305445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mRu8YnPkNebqC1LLC01f6W2JRjIG269tEeF/HjC0boY=;
	b=Na2iIgGOV9D1G+RECIvVbXuBTDmz3aDriosJZtNKBjvzZUazMkG8pY6owDkQ5vRPA2pE
	 6lm+Qk9IvSYrsC9IzNCXqWTvvW4kRQddJB436LfNrqgxR7bbFHQMxm6jXpM8Boq+rcsCP
	 AgDpHfVc4JtiM4Fq3NuPhQEWMXP+552pPnDe23w1lG+ujwKCRI41a+vWcJzr+KNGPuB5Q
	 HZ6cXYcIEi3dadOTGltNuZ/Huc0ubvD9PZFzbWr2kiIb/UeS0awWNOX9+UOnOGpSE0T1D
	 BVjUm6xXxjnetMd9Fd5yntEOdBCNQ4U3BvlFEhM4FZ4sQes7h2oKlkp6mBrbin+A9KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dHFl2Iex;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2551606A31A
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 17:17:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2551606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dHFl2Iex
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so34263305e9.3
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 09:17:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798305443; x=1798910243; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mRu8YnPkNebqC1LLC01f6W2JRjIG269tEeF/HjC0boY=;
        b=dHFl2IexAErrgEaF6+kYBaeHSGNCwj7P7YNzHbcGzg/oK6LYHRp05+ZZge/SLOjeZb
         USvKb/mUuAVL9eVa90FVcyjYzJCnlm7fEuQ/Kw4m5GpYBfOTjGmaHTCQBX6Lufh4+zMM
         w0Ng1stLD7gFuP4wAVuZQthk+klxpvpEsw5rtUbtFlORxiS2/DVSHuyyVJNn+f9deEP7
         cRvRuXNwHc2X5+VAgoIelYu8cPSVhihxf7qLCPIAp1FqNZ30aIhnhEpPKcADEtRB1hxy
         9ZcrA8cBvh+WtOJ2kQfo2arKGgkuY6H44kCyXO01nkMrm124Fz+WaRsoaWvco7m/mxgl
         Y1hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798305443; x=1798910243;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mRu8YnPkNebqC1LLC01f6W2JRjIG269tEeF/HjC0boY=;
        b=tPHKR0tTg+uZl8uEA20g75MjSpMR404Jao5ietXHsH4xjREbowYOnnQN+0/gSFdJjT
         YICEp6utTVneCLlXrfu8okAeAZO71Mclsq931bZHd+LY4qUG7o4sVa+ZDAMFY13BQD/o
         LaCQWmgP9aEoKEP4v1+KbUp2dcqXDG/jB2rVxJP40DotRiaufQF5VnLeb1H5zkUC0knj
         8W4bC4JqSo/5RZRZQjdWP6PqW9wFWaQFsNgSjqpQW05jF83x7uZnz6CuZi43rZ5j4l6E
         zfFy2raJrrJOdUoyv2OJAUgTDgzY06qpfEcdz8QhH34WEmVAeBW+qZvtTkj3NaATG3Ao
         WamQ==
X-Forwarded-Encrypted: i=1; AL+hErF6lHn5X+oN0G7Y+XKrGz6K1ofHV1C/GQo5WtMYOow+WWun64oc8F/2Uy9JlE34Evgj30NhTEJNqtbBfg==@vger.kernel.org
X-Gm-Message-State: AB4q+uELscCkG4GRHEoua6fxVA+wrg1BZq0zsBDY0cIJyEry52O3PH1d
	bNhjujcLEOhH5+CpsoWEeWmU69cNrPhdusN68FM6XHaX2jyNvcW/Veq2
X-Gm-Gg: AZFdTZduJtA9NAohevo/OfVaXuYG58FZSMEPTryo1FEzDPkXSZ6UyxN4DOAE4cfx/cA
	JN2839U3SxCnoIIr124Hw1XS3SjxjjCvDJdhH8UGRJSkUPKPdVPLqkdpYfAPpstOvj/ZXm+0pMa
	sBb9MdGOD5mjO0aD3Cvi7q16nQPfZW7+xSiLChkJJSniSCpwI2l7EgOIAWZ/RF785DETJm2Jfdu
	z4QwlRy08kR8diPLeEJe69w1xmklExokp0fZ4RLsV571BlA8sQ5jil8Zp+zsLmOZW6c+NuVvm3r
	8MFmNi1yIKIVlRTrGTsM+hcDA1aUuIITaVAbL7Pn+DiS39sPgP+5un86z593YHfrrCgeqviMRRi
	4eCyjeR2z31cNW+UD7AF0OgVRHdbRbAgFyuEDiLZDTX0HrWuSzeW5Gs2IW7kjvwTvdXPwxWyHEO
	yRNbEYgS/4AUDe8PqRnXvxGiMGBjuqPkglFvoY7R6WtTrXs4ilNOKZK4vtpE2w7wCCziqelccNl
	dj7h+QvT6leUbQ6ScRQw+okxX7YyKh/z4TfK359To5XeAiiteiKzvcTjzdEgzsANL26Z1EzSoIY
	5XLbjPYfAmG0V0hmshe3giiLbnwVLkeAkY9L+nqmKer+tBa4zSfMp8i14Ox1AI3AwMB2A0jgjKZ
	jv5jhastI/lYvpYSQco2kjlTkbd61om+v/g==
X-Received: by 2002:a05:600c:a00e:b0:4bc:1aec:987e with SMTP id 5b1f17b1804b1-4bdcf8b5779mr256536275e9.20.1798305443041;
        Sat, 26 Dec 2026 09:17:23 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8012:ea9:d9e0:b35c:f5e0:8f1e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm403242095e9.1.2026.12.26.09.17.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 09:17:22 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: broonie@kernel.org,
	linux-sound@vger.kernel.org
Cc: Markus.Elfring@web.de,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	cezary.rojewski@intel.com,
	peter.ujfalusi@linux.intel.com,
	yung-chuan.liao@linux.intel.com,
	kai.vehmanen@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	jekhor@gmail.com,
	oder_chiou@realtek.com,
	dmitry.torokhov@gmail.com,
	linusw@kernel.org,
	brgl@kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH v17 00/11] ASoC: Yoga Book headset buttons and GPIO handling
Date: Sat, 26 Dec 2026 18:17:06 +0100
Message-ID: <20261226171717.1271512-1-mauriziocasciano7@gmail.com>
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

The Lenovo Yoga Book YB1-X91F/L uses RT5677 microphone bias for
TS3A227E headset buttons. Restore button detection after a headset
swap during suspend and restore the amplifier GPIOs after codec
reset. The companion platform series instantiates the detector.
https://lore.kernel.org/r/20261224232935.572695-1-mauriziocasciano7@gmail.com/

This series supersedes v16.
https://lore.kernel.org/r/20261226152027.1039334-1-mauriziocasciano7@gmail.com/

Changes since v16

- 02 serializes the D2 transition with active jack reports.
- 03 samples the accessory at bind instead of requiring a successful
  probe-time read. If the last interrupt read fails after clearing
  a change, check live status. If the headset type is unchanged but
  key detection is off, use the reserved retry.
- 07 preserves live DAPM widget bits during deferred bias shutdown.
  Drop the DSP mutex between groups of four SPI bursts and check for
  cancellation. Account for a leading 32-bit word on unaligned bursts.
- 09 serializes bind, PM entry and unbind in the core. Allow SOF
  quiesce to fail before D3 and keep the SST notifier path. Quiesce
  the parent IRQ before non-Yoga power-off only if we acquired it.
- 10 drains both GPIO banks before reset. Preserve the direction
  sampled at request until gpiolib can initialize the descriptor.
  Keep explicit amplifier direction writes so rollback can restore
  direction and level after an uncertain transition.

Patches 01, 04, 05, 06, 08 and 11 are unchanged.

Validation

Built the affected objects at each step on sound/for-next with W=1
and Sparse. Cross-built core and codec objects on ARM and arm64.
Also checked builds without jack input and without PM, with GPIO
enabled and disabled. QEMU passed 120 checks across 11 guests.
GCC and Clang tests covered failed latch reads, PM and unbind
ordering, IRQ ownership, interrupted SPI transfers and GPIO replay.

On a Yoga Book YB1-X91L running a Linux 7.4 integration with the
card hooks adapted for 7.4, s2idle passed with the jack empty and
with a JBL headset attached. The microphone was detected before
and after resume. Each play/pause press produced one press and
one release. On removal, microphone bias switched off and no
extra key was reported. Playback stayed muted with outputs off.

The only change after that build was the SPI chunk alignment in
07. I rebuilt the series and repeated the software tests, including
both supported word alignments and lengths from 1 to 32768 bytes.
The headset path does not use this DSP firmware loader.

Limitations

- Partial withdrawal can make the TS3A227E report volume-down
  before disconnect. This also occurred during removal in v15.
  The event can look like a real press while the plug is still
  reported as connected. The mapping is unchanged.
- Repeated I/O failures can exhaust the recovery budget. Jack
  status or keys may then need another event or resume to recover.
  Failed cache sync can delay bias readiness. A GPIO that fails
  all restore attempts may need a later consumer write.
- No physical tests of volume keys, SPI hotword operation, legacy
  SST or non-Yoga rebind. The silent checks do not verify audible
  output.

Sashiko flagged PM, bias, IRQ and GPIO issues in v16. I used
OpenAI Codex to trace those paths, revise the code, build fault
injection tests and prepare the messages. I also used independent
reviews with review-prompts to check the changes against v16.

Base commit eaaf7f79bea5c7341e435014631eea2bdba91ee1

With Best Regards,
Maurizio Casciano
