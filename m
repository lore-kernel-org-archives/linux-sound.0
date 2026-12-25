Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798238236;
	b=cj1rAFFn7Be7tfrWz6u41S5YcPavncaggK5EgrBm+f7MxBdGOR9h4hnPoctx5C9ikpla
	 tnDqKc3+4WLutgleq/f8oLWyvz8krygJ/7Fg7Yzzz8XRu4gX84GjVEpkEdKI6ZWSke//o
	 i3hOUqRApuAyRJzuwElb/UUvPyAm6/sO3LPdUdmiIcw+p6ZFeCnRARTsdJCS8kv4UOo8h
	 h/XQeuB9gWTkFCzxNU+64sGSWRFUXGfzUSUXsXpJi/QybZhpmg+llpBrYp+nlikPlQeci
	 bGfQrWKpGEAaer4qSXjC/8Jx/WC7rosBboBb5YNuvTmRFrSpeznUUJjZxjCUKu2LX3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798238236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vWe7KkGBTEH+yenA4CetBVw9l4Nr+9CveMMHnSCEXlo=;
	b=fUI0N+6X8VwRfFROK7feYM1gGwCxpmDR1JA7kpx3UoPgxcz+I2qDThSAv3GoTjxYGsdt
	 w6+3RX5O2whM2kJkR2a0UN1X/zFQCYCJyCR1okzHUGrkWFUQH8j+w+aAmxyOKGfnbPpzL
	 1Cn0kosvyeeLNPxygFIbCF/uqwtPO7V9Tja/X8XFRCBDhyyg48kYYyT5B8bb8LegTwsU1
	 y9tlnmZgYvOzSYOPaCiUetbk5KdP2lAgKKWI/1l36RUHooIliHnAynzuvCmz8GIU1nWhb
	 002/vg3xRlmCd8vRp6LcXUCqBv7SRylDteBKuMCydSQdC0qb/uNqO3uIoWNYi139P4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eB71j63B;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBFDC606A31F
	for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 22:37:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBFDC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eB71j63B
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so34113585e9.3
        for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 14:37:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798238234; x=1798843034; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vWe7KkGBTEH+yenA4CetBVw9l4Nr+9CveMMHnSCEXlo=;
        b=eB71j63BI3y2np/Qn4NVBLRz5MvfgHt4zqEFKVAf9caq0PvL5MF1z5nJOUILPt+utf
         6WWRuS3pXKlUMnGw9ZtP/Yn3c78RbVAa/WFh25ACnjVOkf1dlOlY/6f1fUIRcz1XXdZ6
         iz4n+JGIy+kl9WNaJWJRLIkj/48j9x2nftsrXMXyDVlBQK+zhv2S3EZhFIwofgBNEM3l
         Ps8sEuPE/euf+uBRsBGdGw2TNgAsgbJ1X8UKJ7D736+RGsrQA99bqZrytZBr2V1qTTjQ
         xF2xUcoNNfeeQfr2DzAfca3ajeV/B2Zv+AZ/1oXOZutfv080vAnWCTyvKzTMI/CbFPzK
         oyXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798238234; x=1798843034;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vWe7KkGBTEH+yenA4CetBVw9l4Nr+9CveMMHnSCEXlo=;
        b=gVeXoEzRBzwjDCWxsLhwxXO1FK2oH5pQR9BZ08s6VmfH3EUXG3gkldWz4NWGw2jhEl
         3jtl0KLANvzzZrBf8gBo/VcQWDdrYJQSFXA7jgu7YwxG4MAoLpFIrfh7DfDMG/bTMWGw
         ZuSwoJ6bigpNRZcSJfuK8wU11SnWsNI/xyt1IiTSTto6IqC0+TeC2Q7Xhv4kkaTRcthw
         AS43aVENs9H3G9Ij8cwxwlBIGLViNVQzMO9UWzbnZ8Tvya1+eX8gTlCOJz9Pp7sZygE5
         SP5nU9Fg4CMDLK6zGVqpmgq9+nNZfrOxQAr5nbHVwPilPN4WBsuqJQR/ZE6HWZRE+ct+
         +E5g==
X-Forwarded-Encrypted: i=1; AL+hErH+PMk+dbWWEfdQglvwh6RhPpHvVTJxLj04kbDN0aNL9wPqBjE8rbSrQB9eMqgvqT+YuwxShNp3rTGdMg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFXQrjdiEU2mjyUEnHVYAWFgk65ol+hwMFVqmLj+gTvxy2p4sD9
	aWZx1D8U9nZwvrmKoLC6/V9u8q0tfV2+whCsawDnEuuR7cCP9UGnKune
X-Gm-Gg: AZFdTZeuCkYyTExlvFmZO6xsbViZMxQA2hvA15rNVxAsogAruSHnkXNig3OO/RtyzFF
	ljLF3GALU4DNKpWHm7Kfj+NIeVZIEbpBqoPwtnzEBK/uXFk8zt5B9gCsF5DirpwV1SNfA00HWCf
	RPXLDeFJe2x2owt7ZuZlBIDgfWonAFC/KI+bKJMQYCvipRjb2sdw23e1vqehafXBJ4A61o4zPUB
	U+Mu6BUgv/x9pbs4HBZGGJ6aBGxnWiCwY08qcB2HHvwFwCVb2E7I2REKMyPjhnMfapnApmjy9G4
	wpXpB+E/J6mVaPNwsTkCR9fAnaZa4MsN3fmTAWGxCybw2rhZwiro8Ztd3Ucs0XASO8c0CQAxHZt
	I3iZxZIqgB2TtzKo3059QSWqT7lZvTSFDHj3AXwq32I1uQ2K6pfgqg4UkZrgeaBRVjYBziVFGVU
	JPid/42XSJWAyClc2Uwtr6AUEdifCBy5AfUd5h1Xh1eZjEVLhRchDSmSfX2bMJmlHZT7U+C7rmO
	z9yEGhpKqjHP74+VzM4fChKhlBIyMq8SSzwzCv+Ld/dddR3thUpXHGEmxBsfWpL1+l7ZobwJiZ4
	bdDSktxcYQY8GdtG0Ja/1gvp0s1absfiIKZlEeS/FNvg/aDPaX3I3DVDZ5SGntwFNwhNPUzh/eo
	WwKs2DUNsIYLFNJoHuKQDP5zm47pQxb8tFeQ=
X-Received: by 2002:a05:600c:4e08:b0:4bc:3399:c9bb with SMTP id 5b1f17b1804b1-4bdcf8c05ebmr199189255e9.14.1798238234093;
        Fri, 25 Dec 2026 14:37:14 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:746f:d947:3656:4878:f22a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm433222285e9.12.2026.12.25.14.37.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 14:37:13 -0800 (PST)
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
	jekhor@gmail.com,
	oder_chiou@realtek.com,
	dmitry.torokhov@gmail.com,
	linusw@kernel.org,
	brgl@kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH v12 00/10] ASoC: Yoga Book headset buttons and GPIO handling
Date: Fri, 25 Dec 2026 23:36:57 +0100
Message-ID: <20261225223707.128843-1-mauriziocasciano7@gmail.com>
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
swap during suspend and restore the amplifier outputs after codec
reset. The companion platform series instantiates the detector.
https://lore.kernel.org/r/20261224232935.572695-1-mauriziocasciano7@gmail.com/

This series supersedes v11.
https://lore.kernel.org/r/20261225212705.67862-1-mauriziocasciano7@gmail.com/

Changes since v11

- Patch 7 forces masked VAD writes on retry, clears failed startup
  requests and respects the MCLK delay across bias changes. Drop
  the DAPM lock during SPI transfer. Retry incomplete DSP shutdown
  before restoring cached registers on resume.
- Patch 10 preserves GPIO state when suspend blocks a transfer
  and ends cache restoration under the GPIO lock.
- All other patches are unchanged. Patch 3 retains the existing
  bind and D0 checks. Replacing them with lifecycle callbacks
  would require a wider change to the ASoC core.

Built the affected objects at each step on sound/for-next with
W=1 and Sparse on x86. Cross-built the core and codec objects on
ARM and arm64. QEMU covered jack registration and power changes.
Separate tests with mocked transfers covered jack
recovery, failed bias writes, DSP cleanup and amplifier failures.

Tested on a YB1-X91L running Linux 7.4 with SOF. The headset
microphone was detected and play/pause worked before and after
s2idle. Both empty-jack and headset suspend tests passed. These
were silent checks.

During earlier partial withdrawal tests the TS3A227E sometimes
reported key 4 before removal. Replaying all three traces with
both the base and v12 IRQ handlers produced volume-down followed
by release. This series preserves that mapping.

SPI hotword operation and legacy SST were not tested on hardware.

Sashiko reported issues in v11. OpenAI Codex assisted with analysis,
implementation, tests and patch descriptions.

Base commit eaaf7f79bea5c7341e435014631eea2bdba91ee1

With Best Regards,
Maurizio Casciano
