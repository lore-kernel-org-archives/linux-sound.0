Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354263;
	b=20uXtfo+KTKfhe9v2M9t+4OBcAwSqsMk7kReCL61NJxs7DgF0jTdiggwXJV0Q1e3/8bp
	 E4cOemW9q90QFE4h4Lbwe/9SVtkyC93DfGL0i179Lx/1UYEyWJdmCh3B+kDJ5H18zLHNR
	 s4YCYNyrKWUH8Z6aa4NhrWP7TCrHtNkXhVH6gBfXg8bOjW0R7J8lsPWALLDzy/NAzj+US
	 +tnKysGkBXc7ekOAdWeE9iX/znKMG4OhnUyQupDvPIYNp4A/qzBLJXNDoR2+qL7y5OIBm
	 6Z+pet3+2FOYaWQs469CjR5+Z5tEP8H7swUVYSJKBgZYGCmNCVBXYhUN/B7LNkUZUqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354263;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nwpQwTqcfxsqVl93rEc1rIuh2rl36fJeDKxsZRmMhlk=;
	b=TspzL5ei0rxu+aaebgweGHqgNWcggWTrJLJ0qI0RCVixCWA+zOO4ZISqZCQY14zYaUpB
	 MUqgW20p2kwSyWljLpQs51/z7Bc1pv9sPeSyUeF4rRucqtKYiVg+cmRa8jzpJEI8N5kVD
	 A3D5Q/pSeH42cUJCs8OO/3zGVqhkjCbooh6woWa/z3AytUutjBJJHd7TEjKkNIUJGidsf
	 8jkDPQlbhkLaCz+ibFRzlNce5JM59rWwQgZXGoUoQy9WVghKYAIYRcm9Y3ZEUeSh687Lt
	 MaNvPXGRjU3XJ28+yBF1YoDXbG5+JfC2NQMcP1h0jGtG7doV2wk0OQJi/9Adch81zPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YTg7fq9m;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0160C606A32D
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 03:17:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0160C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YTg7fq9m
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so350164b3a.1
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 19:17:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796354262; x=1796959062; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nwpQwTqcfxsqVl93rEc1rIuh2rl36fJeDKxsZRmMhlk=;
        b=YTg7fq9mkGDdNI/HvVCbJA1cz6LqF3mrfAr2rX81o7VHPE8pFLHmZ3b/UjcxMHSdwv
         FMxPuYgPKr9zYCPtjf72FF38GpP4WF6bV+Mi77MWeDGFavtLUV7Rtnado4N7sunyYI44
         g17o4imVxETJy1GGnAqnP6VEjSSYRawF3CsXB6bsQLNRQToqKcbfjUZoFgUazHAevfKz
         7y976gi7JjT9x9H0HWzbciV41XEJUs1IQMBSCffpSzYTTaqfUmmB5LPU8N3lUyM0XBvP
         2RwpHkBCYQRrWDvvEoaaJw1xqyWSOqewkxCNd65lx2qeRvCs+zkC5P5GcPrtlPFA7wBX
         aiBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796354262; x=1796959062;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nwpQwTqcfxsqVl93rEc1rIuh2rl36fJeDKxsZRmMhlk=;
        b=NJ0T5BS4S0TSfIlx8woOyXhwuqYrIl3gvqjQwFpDbvtAlD6LGolBm1lIo8E9q3Xt/H
         DovFACdZ8qjgbCo0HZz7GsrfG7ajOzImKIrZXfULI5lUpxnXFjXwKWoowd+4HGjUmWSJ
         aJw7VBwt6bOdEB1nIOW9MjH6rNDkrOISr92ed663v0t3q+WJnhWxdIA3zhJa1yRp81Oo
         ZgGA+MIb0O0+J016r5vS6xe6F/84JArWZ+WhaMrrVkWvquAZ1/eVSBoAEfjU7ghI3LCq
         FMdPV6VBErFEu66Dr3oEXKUqOMLnHx/JTu1Fqdp8BARwU64YWwdT+CcYCdXiWEOpVqfm
         1c3w==
X-Forwarded-Encrypted: i=1; AL+hErGoNT6RAJ1k0nU4BLuSHJIqz7x53UUfIcsJcGJl/6PhvKj0t7vsv/rkS971lgyR799Swrkj6/7+oBd+7A==@vger.kernel.org
X-Gm-Message-State: APuU4Z+As59da8hsVVdsLgu/ionBO35Ye7G27QMhbRsH6B9TEUKp1/vU
	zFgyosVFka2oeiGFeCuqykosFIbRuHVgfyLad87/G7qEuJ9HzcetVp0k
X-Gm-Gg: AZFdTZe+capLWCvBfxnFYwVIhWNIuqCF3bRVThNefWwNm6SYu0CbmMpFPvUQEhwSFHy
	Cn4jK7Y6o5rgLdYSHczvqRaZIM7B1e6TEeHgDCwBkp9nbaj6aKGEPswzZ/mtxsKrpi92yh+612H
	Gi1CT/SqcwRlLkYMLHz14SYtLVTpW09bsFDHbC7eYV52WxxdUMo+xdiNZ2Qd4+u7ibn0SXb13pl
	yrIMeuOXbzanTpeBFWnKz0I7qiBsYn+RQGZ6ePpsGGg/7zZyONl2NZGuuX7rmGpvrcCDPqblfY5
	4ykxXIfpSbTaqTJb4l6hNghKrBrgHH580Tvc+cPB4XFYbYvnIJoZ6hzNrUBV3XbYswWpxx0aCpO
	e4nMRV1c9Pj1+xIWv/pm/ItJlKYaFvkb9GKR+7dfwUNky/vYVPtEnN8MJB5V1Ax30Fq3/KbT42f
	BbuKz7VshVmr1I2kLD4/rhWHZNj76A4LpFUnCfyqpJNSmO89WwObQcfpkV5lyRxkb8zCSkBgYuH
	1ylerNo+7XXl2YKtiR9IHu2XsSJ4IDoZUkI5S83hI4rdwtTvYjZRGYr7+ANiIgd1LFuHI7bngFy
	adXBEC9BTma1LZ48cAiV6FE9I38NiT+onJ1sotgx094spPCeQpSPVmKfZCrDsYr9xILH6IgeZ3+
	XjshDVEsFYk9yPyiANlmR/YBZKD/zLG37EvUpSvOWWxqk
X-Received: by 2002:a17:90a:dfcf:b0:3b0:9e2c:9b57 with SMTP id 98e67ed59e1d1-3b5e053b045mr530513a91.4.1796354262223;
        Thu, 03 Dec 2026 19:17:42 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5de2aeab8sm602899a91.1.2026.12.03.19.17.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 19:17:41 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Ray Jui <rjui@broadcom.com>,
	Scott Branden <sbranden@broadcom.com>,
	linux-sound@vger.kernel.org,
	Kees Cook <kees+treewide@kernel.org>,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v2 1/2] ASoC: bcm2835-i2s: Remove redundant clock start/stop in trigger path
Date: Fri,  4 Dec 2026 10:17:15 +0700
Message-ID: <20261204031716.9685-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204031716.9685-1-phucduc.bui@gmail.com>
References: <20261204031716.9685-1-phucduc.bui@gmail.com>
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

bcm2835_i2s_stop() is called from .trigger and .shutdown, and stops
the clock when the DAI is no longer active and SND_SOC_DAIFMT_CONT is
not set. In .trigger the DAI is always active, so the clock is never
stopped there. In .shutdown, bcm2835_i2s_shutdown() stops the clock
itself right after calling bcm2835_i2s_stop() once no stream is left.
The check in bcm2835_i2s_stop() is therefore not needed and can be
removed.

Likewise, the bcm2835_i2s_start_clock() call in .trigger has no
effect, as the clock has already been started in .hw_params and is
not stopped before the stream is started.

Remove both, which also keeps clk_prepare_enable() and
clk_disable_unprepare(), which may sleep, out of the atomic .trigger
callback. Drop the now unused dai argument of bcm2835_i2s_stop() and
the outdated comment in bcm2835_i2s_shutdown().

No functional change intended.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/bcm/bcm2835-i2s.c | 16 +++-------------
 1 file changed, 3 insertions(+), 13 deletions(-)

diff --git a/sound/soc/bcm/bcm2835-i2s.c b/sound/soc/bcm/bcm2835-i2s.c
index 8702f1d062df..68be1ded6f93 100644
--- a/sound/soc/bcm/bcm2835-i2s.c
+++ b/sound/soc/bcm/bcm2835-i2s.c
@@ -639,8 +639,7 @@ static int bcm2835_i2s_prepare(struct snd_pcm_substream *substream,
 }
 
 static void bcm2835_i2s_stop(struct bcm2835_i2s_dev *dev,
-		struct snd_pcm_substream *substream,
-		struct snd_soc_dai *dai)
+			     struct snd_pcm_substream *substream)
 {
 	uint32_t mask;
 
@@ -651,10 +650,6 @@ static void bcm2835_i2s_stop(struct bcm2835_i2s_dev *dev,
 
 	regmap_update_bits(dev->i2s_regmap,
 			BCM2835_I2S_CS_A_REG, mask, 0);
-
-	/* Stop also the clock when not SND_SOC_DAIFMT_CONT */
-	if (!snd_soc_dai_active(dai) && !(dev->fmt & SND_SOC_DAIFMT_CONT))
-		bcm2835_i2s_stop_clock(dev);
 }
 
 static int bcm2835_i2s_trigger(struct snd_pcm_substream *substream, int cmd,
@@ -667,7 +662,6 @@ static int bcm2835_i2s_trigger(struct snd_pcm_substream *substream, int cmd,
 	case SNDRV_PCM_TRIGGER_START:
 	case SNDRV_PCM_TRIGGER_RESUME:
 	case SNDRV_PCM_TRIGGER_PAUSE_RELEASE:
-		bcm2835_i2s_start_clock(dev);
 
 		if (substream->stream == SNDRV_PCM_STREAM_CAPTURE)
 			mask = BCM2835_I2S_RXON;
@@ -681,7 +675,7 @@ static int bcm2835_i2s_trigger(struct snd_pcm_substream *substream, int cmd,
 	case SNDRV_PCM_TRIGGER_STOP:
 	case SNDRV_PCM_TRIGGER_SUSPEND:
 	case SNDRV_PCM_TRIGGER_PAUSE_PUSH:
-		bcm2835_i2s_stop(dev, substream, dai);
+		bcm2835_i2s_stop(dev, substream);
 		break;
 	default:
 		return -EINVAL;
@@ -720,7 +714,7 @@ static void bcm2835_i2s_shutdown(struct snd_pcm_substream *substream,
 {
 	struct bcm2835_i2s_dev *dev = snd_soc_dai_get_drvdata(dai);
 
-	bcm2835_i2s_stop(dev, substream, dai);
+	bcm2835_i2s_stop(dev, substream);
 
 	/* If both streams are stopped, disable module and clock */
 	if (snd_soc_dai_active(dai))
@@ -730,10 +724,6 @@ static void bcm2835_i2s_shutdown(struct snd_pcm_substream *substream,
 	regmap_update_bits(dev->i2s_regmap, BCM2835_I2S_CS_A_REG,
 			BCM2835_I2S_EN, 0);
 
-	/*
-	 * Stopping clock is necessary, because stop does
-	 * not stop the clock when SND_SOC_DAIFMT_CONT
-	 */
 	bcm2835_i2s_stop_clock(dev);
 }
 
-- 
2.43.0

