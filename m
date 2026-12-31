Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798687114;
	b=usDoOe7tTimU7HG73YyWobkp7QlepsVRuwbMCZT1lsUcERxr6iZjgMhtuOKO1V1zRs3y
	 pdQWYkSL7NzLp6azCpx65UVZ6Xjzxx3SU0OXKxoIa7rCcCwtINoRbckvHBRSHjnu9sMCT
	 MmHHntgO8oe1u4i2MjjgxeW2zftWhI8mVGRL2EaBWrVYo5cisM6ZnZoZKi7qjEQS8Jfg4
	 M2MJySnywyDtQtjYE6mApPCYCx3OqnxQBkubzGPOsPTVOQ26d35ahRInvEhpazO6q+CDb
	 n4SVbR2HqpxwlqzEAKSo0lmPc3NDVcOrxaX6xl5u/UZB+zfgkJYTcwT6GjIKJZB46Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798687114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bkk8W1rfct6+vdIMJXs7zziFwwvrnd6MgzkuDbHxq+0=;
	b=JSaOheST/Z5ED7Tre5mLrvzTbLsEQTR2AQ+jVBjUG9EtwE0eMLanwuO/jYv/B5GUgexq
	 9LPY0wIXKWiAJTnk2Hx7kNRtfbWdKwSVxapgfim6ShszD+qv6p/OWCCuB50EovgiBpg2u
	 Vqw6xxGT1eZU3jUXEirtewcqjHLxEIoxB9KW0/teZn/DzUB3x22fi03TUnSbRQTmaQSKG
	 EzWtc1rBb02aiYJOAeKTc15Z7/xvV1iNihkzIs//nQGjoiqmPEliFECd/lSIu8k/cp+AH
	 Z2nB1TYQeJYVcJH5tExHpXtD7nWLxMRUDNK3IH15wmCNahMzU98saVQ+/SwUl0WT7Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UoxqdEqe;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBB80606A683
	for <linux-sound@vger.kernel.org>; Thu, 31 Dec 2026 03:18:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBB80606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UoxqdEqe
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3bcb13eb3a3so1395829a91.0
        for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 19:18:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798687113; x=1799291913; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bkk8W1rfct6+vdIMJXs7zziFwwvrnd6MgzkuDbHxq+0=;
        b=UoxqdEqeffW/f+wxXIE3vOf23usz6vbkvuu2/cHMDiAhVgHiK8in6Cmx5/5fjyIsci
         ctKlzWvILZonPKrNpW4wXv+2TAPs4QsoXIvyubJZzOFD8VoyaOqs6wemcRWnUbrBMA/O
         82tjmdxcYJhXlK5Uny/zyJbrrbwJ1gbQI8k8zZ15i3yNQUTmdSp40sYyUMeHPuHKITle
         Rl6/jPTeAHeGFNaHsQkSpPqtakVkD4iZocTnK/E7gkazQnQRU0h4BJ4KyWhmaHtZSOWG
         GwfYHg/jRQ4FcLNIhjMBRip8GFftAdYRB9VAYwDM38L2r5TXnYCL6l23REkydL1l6SYC
         oOug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798687113; x=1799291913;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bkk8W1rfct6+vdIMJXs7zziFwwvrnd6MgzkuDbHxq+0=;
        b=TTdP4cPvLRug/g8bJFehBLCv97sJ5yQRYFgGsMzxNsmnmjFr2MpoVfZeOtE6J+ZaMA
         mkDDDai5Y+X6Icphx+UMR6khZSWQahn2URweojqEnmiVF695b6Rt+nEm1pSSzCcp8M0+
         o7/B+6r1lrVLSGzNV/KJ/cEjLjGeqWzL3q1Ve9+EUVuJT5mccMZmll+gFRrgJb1KnlOW
         HwXb68erETMr7iY5kN9nwKMD0y2Y8JhXNPfhR1Cs+2CJO5gYHIqHgqb2v/ktG08jH87q
         9jypcEptJZl0/Y6W76cEevlvV23sY4dqKbnl3aOnhtgkknIIRQZ5GxafEHXcoCu7AZU4
         Begg==
X-Forwarded-Encrypted: i=1; AL+hErHXu09i2EWI1n6n7LWfSVkwJ13NvlXLHu3/aus3xrGoOSkehFZkjBkwWT68BJTP9ggQK64HFlH++El7Fg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEZno5knm5WA4f1sZ8j7bvb90INQfvajtmOJlNembwsKMqICxCE
	sIbWFoFl3PngbRuLc+Pss3Qcnv+RMiFXvnLyl6OmzTQDTDywlp3RLPKH
X-Gm-Gg: AZFdTZfC2hq9C6r4Rh7nyzrezPQzmi75+12kPGmmJfxljLHWAdFjsN4wHcqbidAEYd1
	DJ3VK0t772zZ7MUTfpxmYZHrydy+3fom0OQ1p9aXANdOTdh+z5AtKeW0x2w0bus5+ShGZAVIBKc
	xsBOTmvG4DagDzDTCkA5gLED8fUEumXc+nFvsyv5aoUJhWIah+QFxy47yPv3XF4NZQCZ0kZHmTU
	LrYBRl5/S+BDdcr2rfx2gqVo+fEyZcEBlqlWxvLksYa979rFfWnf6dWR+0IMggCUdHpBgWp++53
	yee49xig2KvFIVgrXkvP38yDF2wZheyPJZ5PfnI/7W6l0CJU/ndBFLGAtaF8xjhmdZ87kQZrXm/
	pAPnrbFveQbmJFEF5qk4ecwt/NC/Bo13xu9tDqAxKGVSdFFT91DBb1A+0gfLd03VfoBgGlDJmOg
	F7u7fVkomDsNYm/yiek7ZKxerJHm1wpDtI5iaBfjvjJ7+DAMmXJaiqNGhRJAXNfyoxY8rn7dhLT
	/tnyMSHs7QIYoukH70JbusEirlXaiVRZdVKgIB6FRahuv/V9YSCv8/sDR4XDFnqHorqg1OY/+dJ
	TnUhhEkTtk10q++1+sPI5ePE+o2jyoHqQcgRGKKiHoFLAKtc9YRmIEoexrDXWlFdVfam2RoTLAE
	PmSHx3fMlt0PZst8h+nSqO95uAaU5dYr8gXxFeScX1x3Wsd1RPh4LmFQ+mTG3cgHDANr201C6j6
	syfB2zmRHgjrs=
X-Received: by 2002:a17:90b:4c10:b0:3b5:cef6:12b5 with SMTP id 98e67ed59e1d1-3bbbb8e2bf4mr21460621a91.66.1798687113014;
        Wed, 30 Dec 2026 19:18:33 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcf781cd61sm5108586a91.16.2026.12.30.19.18.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 19:18:32 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Hsieh Hung-En <hungen3108@gmail.com>,
	Bob Hui <bg9oxa@163.com>,
	Binbin Zhou <zhoubinbin@loongson.cn>,
	Chancel Liu <chancel.liu@nxp.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Romain Perier <romain.perier@collabora.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	John Keeping <john@keeping.me.uk>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-sound@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v2 2/2] arm64: dts: rockchip: Remove fixed MCLK frequency from Sige5
Date: Thu, 31 Dec 2026 10:17:05 +0700
Message-ID: <20261231031705.261930-3-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231031705.261930-1-phucduc.bui@gmail.com>
References: <20261231031705.261930-1-phucduc.bui@gmail.com>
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

From: bui duc phuc <phucduc.bui@gmail.com>

The ES8388 MCLK on the Sige5 board is connected directly to the
SAI1_MCLK_M0 output, rather than to an external crystal or oscillator.
Its frequency can therefore be adjusted by the SAI1 controller
depending on the audio sample rate.

Currently, the device tree specifies system-clock-frequency as
12.288 MHz, which causes simple-card-utils to treat the clock as
fixed. Combined with mclk-fs = <256>, this adds a PCM constraint
that only allows a sample rate of 48 kHz.

Remove the system-clock-frequency property to avoid treating MCLK
as fixed and allow the clock frequency to be configured according
to the requested sample rate.

Fixes: f4a9c9fbf02c ("arm64: dts: rockchip: Add analog audio on RK3576 Sige5")
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dts | 1 -
 1 file changed, 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dts b/arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dts
index c5b2f22402f5..4308e6e712b6 100644
--- a/arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dts
@@ -82,7 +82,6 @@ simple-audio-card,cpu {
 
 		simple-audio-card,codec {
 			sound-dai = <&es8388>;
-			system-clock-frequency = <12288000>;
 		};
 	};
 
-- 
2.43.0

