Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798122922;
	b=jHYTsvj9e0DsCM7NW9z73+46zofyu/Jc3Nni3StsIi+T6QcjITJcmUCm3Bnb8hOdaxw9
	 6s83rptcywgImV9HK3qkTfYuuDwt6jvGeIZeake5oy1nYsn20+bS7yWyR9xVbUEHhsYa/
	 uTdiVQxEge4IQmwKU1RgKJWJeYnu8kVcetKgYXM6eNujzLboKNGvtEwvLKqqGMySOaoQW
	 nvGzI7ZhHALZ8TpgqmDgQtt85z4I1r7O/m1juO5Ax0qpvfXokRphGulQDOn192BX07VW0
	 g2PyBRTDZ9tmR9I9pKaAUqco9K1rMr3oYKa1v+K6MWHLG+/QFGsJlZXxLSXrsaMWFoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798122922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/SDIJ3sH+Wpmb2LojU7qNNOprQ61MDjOkFCDl+S6kgM=;
	b=nGXJ1W39ztqqTXaG65k7gJ98XyErPtOpn8JA47n+qfxkqL0AcKS1KJ836EXuuFOQFEGT
	 kW1RPTa2vPB22mkWN/QlE+wfAC3cP4pzqM12IVIDx+D8Gvy4Bk1O1mv63KePHu7bvzlNv
	 AOiA3vgppYpV1KtREvmI++SdYH6NpkiB6Q9CUsRnZpAMIbAXVw4gO+I8Z1NvZgVirVCDw
	 wLwgR+oyU5ackB3M9ey2Q39vsujOHSQMyYAKlC2FlKJTo2BoTkWs7e1UtShS7B43JY5sP
	 XoDauW+M42uwVQprjqQFEWeD6jJYniVDvBF5nfJurMYhnEBXQLNgYMiNaLvZjEb3K9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tuxon.dev;
	spf=pass smtp.mailfrom=tuxon.dev;
	dkim=pass header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=AZT3uvWH;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80C16606A31F
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 14:35:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80C16606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=AZT3uvWH
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso2563109f8f.1
        for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 06:35:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1798122921; x=1798727721; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/SDIJ3sH+Wpmb2LojU7qNNOprQ61MDjOkFCDl+S6kgM=;
        b=AZT3uvWHwgQNi58hw0n6KY1vQpOsdxb7cfnKvtixrpu+M76JdTiRA2t/2O6Bq0gh5+
         zy3aWeDf8efUJjcbkJm+yX7PiBknolGtGK10wuKJOOTIi3ycjABf+rZGdm68ouQ5drn9
         YqukREtgLBTsINx89koSQV/dKDU++X0NYf+ILILyW7iY+QgnNSdiWC/TBHx8qqW5W8z2
         MHdCN1CYMWPtE75LJCoJ5K0RnOJPIIPfABUQ/+otNON8NFPtOiWuA/bBXaNQdKDD0N5P
         +bB2Lmm8Y8+lm2KZCUqogH+KpWUvfLy6e6PZ2R2eU+NgsEunhU/Y4k/frYA3YOVGH1Lz
         LnvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798122921; x=1798727721;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/SDIJ3sH+Wpmb2LojU7qNNOprQ61MDjOkFCDl+S6kgM=;
        b=HTE4q9qmxr5xG48/aocY2rlAxZTJvGj0vOq4sdkyonyKiOSzVF62gPoCSlUh/tf4FT
         Oo559DwBrnIBEJHGsvTfoAn9AMA9aGZvCbQ3AfFgJ2jq4BQ7gmX9AuaFzcvrxofmA5Vt
         KImWEvFZ58zJp+cI7wipdO0YGPjfuWG6qCmTujqwxcqlCVVumk2Sp41ZXkSgje4Pp7Zm
         eLDBCLB5g0mV0KGPE44x2u4YASVT8nXYWTX7U8/Gq6vIcH5Z6kaaRRy2PWlrGjiHHAgT
         AODfM2dw7H80GLRyTwnEWDKeSxFrdUVTaq/RBLvZs7zBhesWuGaKC7xvcGT33MBAbObI
         4QBg==
X-Forwarded-Encrypted: i=1; AL+hErHt6tf/CuF4o8IEjrzGkdvPpiFKjex3HofvmY6Xo8UyuLSY0Yy+w9QWd3T3IeM/z4Pwb86+Px/kAm1oaQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFDhGK9BuB9lArILklSjhnwZZvD1zI+L2+7OFySUsAB4mdSTsWN
	tcsw1D+JXsoEDLvXYZsMFirqHtn6Amsqfrxi71xysKPLNcgkrBsLzDNDsIY9lKYFGAM=
X-Gm-Gg: AZFdTZe4Ej7Zj6Y5oRTc1szcX7LDXb0zJttC/Hxz35Ku3EW6lGTMJ4WbjGD9KrgJ/EF
	DitsDX6RP4qhSbu7T5ZZBvhSuJQs2CgZGzGt2S4zAB0lPg/+82jj5yakw00JNcYTtB1SkiaWvPw
	7NrQFuWhTt0aO9qp+6mc8ISIlT0ndkhavP+nT2KTj9pOHJj49nM/EZRI+h7RhMooITH3Z3j3z+E
	pVJxA1+JnAgV9Xtf+95eIS10KTfSm2ggl3KOPYWtcLy+AIeFuPYj2EJxCLOqY2Od5ehIeAfax0Q
	W9yDFEIkdIO/3nzbQqbbb+4MrC+uYowcYi7BaUxbCvYTCFhYZ0FNudPRZVP4QMBj5yHQ6vP0L93
	vEX4bRPkQJXPLbJ/4p1/nGLOfYNiH2WTeLK4NniTO6h2sLCGx7ZsvZUVjGpNaY5GNH/qY2lbTAo
	J0+bh0Qh2G5nN9YyBKjNc+Jn0pp1Egxc2dL0WQ9v8X/NTAujexbnvO/kHSAt1tZCp9tAOHRPr7V
	bb0ps1W1tomB0O9Enof6p/7g458OZzKTVvAKEN6VWK0gOOHkI3oA1AKdbA4897uisZ4LMwgidaA
	eV58ILvimEvJAaWkrFcYQkdq1RXLe7nIv4SwKpo06EraXBYvghnx0vd/9C2AUQ7jOInpQXO+9gF
	7ARJvlTNCEWRhrbkTMiWedAJlaiQ=
X-Received: by 2002:a05:6000:2504:b0:4f1:52c5:8b6f with SMTP id ffacd0b85a97d-4f152c58d3fmr2859284f8f.14.1798122921001;
        Thu, 24 Dec 2026 06:35:21 -0800 (PST)
Received: from claudiu-TUXEDO-InfinityBook-Pro-AMD-Gen9.. ([2a02:2f04:6106:d400:dc87:53ff:bc66:8841])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff4c22bf5sm20929326f8f.54.2026.12.24.06.35.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:35:20 -0800 (PST)
From: Claudiu Beznea <claudiu.beznea@tuxon.dev>
X-Google-Original-From: Claudiu Beznea <claudiu.beznea@kernel.org>
To: biju.das.jz@bp.renesas.com,
	prabhakar.mahadev-lad.rj@bp.renesas.com,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	perex@perex.cz,
	tiwai@suse.com,
	tony.tang.ks@renesas.com,
	kuninori.morimoto.gx@renesas.com,
	claudiu.beznea.uj@bp.renesas.com
Cc: claudiu.beznea@tuxon.dev,
	linux-sound@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 5/6] ASoC: renesas: rz-ssi: Scale SSI state change timeout with sample rate
Date: Thu, 24 Dec 2026 16:34:46 +0200
Message-ID: <20261224143447.519469-6-claudiu.beznea@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224143447.519469-1-claudiu.beznea@kernel.org>
References: <20261224143447.519469-1-claudiu.beznea@kernel.org>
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

From: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>

Enabling/disabling the SSI takes effect only on the next frame boundary.
The fixed 100us timeout used when waiting for the SSI to start or go idle
is shorter than a frame at low sample rates (e.g. 125us at 8kHz), so
"timeout waiting for SSI idle/start" warnings can be triggered when
start/stop is requested just after a new frame TX/RX began.

Compute the timeout in hw_params() as 2 frame periods, store it in
struct rz_ssi_priv and use it in rz_ssi_start() and rz_ssi_set_idle().

Fixes: 4f8cd05a4305 ("ASoC: sh: rz-ssi: Add full duplex support")
Cc: stable@vger.kernel.org
Signed-off-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---
 sound/soc/renesas/rz-ssi.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/sound/soc/renesas/rz-ssi.c b/sound/soc/renesas/rz-ssi.c
index 43d12f4d6337..5afeeef49170 100644
--- a/sound/soc/renesas/rz-ssi.c
+++ b/sound/soc/renesas/rz-ssi.c
@@ -126,6 +126,8 @@ struct rz_ssi_priv {
 	unsigned long audio_clk_1;
 	unsigned long audio_clk_2;
 
+	unsigned int state_chg_timeout_us;
+
 	bool lrckp_fsync_fall;	/* LR clock polarity (SSICR.LRCKP) */
 	bool bckp_rise;	/* Bit clock polarity (SSICR.BCKP) */
 	bool dma_rt;
@@ -296,7 +298,8 @@ static void rz_ssi_set_idle(struct rz_ssi_priv *ssi)
 			      SSISR_RUIRQ), 0);
 
 	/* Wait for idle */
-	ret = readl_poll_timeout_atomic(ssi->base + SSISR, tmp, (tmp & SSISR_IIRQ), 1, 100);
+	ret = readl_poll_timeout_atomic(ssi->base + SSISR, tmp, (tmp & SSISR_IIRQ),
+					1, ssi->state_chg_timeout_us);
 	if (ret)
 		dev_warn_ratelimited(ssi->dev, "timeout waiting for SSI idle\n");
 
@@ -377,8 +380,8 @@ static int rz_ssi_start(struct rz_ssi_priv *ssi, struct rz_ssi_stream *strm)
 
 	rz_ssi_reg_writel(ssi, SSICR, ssicr);
 
-	if (readl_poll_timeout_atomic(ssi->base + SSISR, tmp,
-				      !(tmp & SSISR_IIRQ), 1, 100))
+	if (readl_poll_timeout_atomic(ssi->base + SSISR, tmp, !(tmp & SSISR_IIRQ),
+				      1, ssi->state_chg_timeout_us))
 		dev_warn_ratelimited(ssi->dev, "timeout waiting for SSI start\n");
 
 	return 0;
@@ -881,6 +884,13 @@ static int rz_ssi_dai_hw_params(struct snd_pcm_substream *substream,
 		return -EINVAL;
 	}
 
+	/*
+	 * SSI enable/disable takes effect on the next frame boundary. Use 2 frames
+	 * timeout to cover corner cases when start/stop is triggered just after a
+	 * new frame TX/RX start.
+	 */
+	ssi->state_chg_timeout_us = 2 * DIV_ROUND_UP(USEC_PER_SEC, rate);
+
 	rz_ssi_cache_hw_params(ssi, rate, channels, sample_width, sample_bits);
 
 	ret = rz_ssi_swreset(ssi);
-- 
2.43.0

