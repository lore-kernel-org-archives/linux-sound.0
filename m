Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354271;
	b=QKWUwy85Hc6avkLoPEDasgg7jIpX6CGYLt2NoTBhhbWHeUF3T/ZmrX9Ppwdc382ZWuEN
	 odtWuTjBdENVp1E7tlccNlly1vWkXAsIBMch5T/1LFeWFfFOjeQUWfl2uuMbRdSEt0uft
	 Qg2b2nV2xQTHuOOsSQRDkimL3BnNvuf5DL4kEpbnKU0M5v6mXE1pdKOcxU1+Od6rWZ16p
	 51y79GxcLwvmJLb+IFk+MPgAA19C4k360/LsXbZ+8XiunQW0rxRo/WgL1kKQxZsbVtasf
	 goEYCtTCiUlH6MwEN3Q2XpamvUbP0pEhOYGgQ75bQeblX5SRAPuPY7LDDvmvMRhFgDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354271;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LRz96CZzCUp+vQpzdqDZoVKV+pxI82gj+QGoeeGgUcU=;
	b=19GVSq96TA4jHPcU0sId+9qaVKp7zXg9Rjj36Lnj9gu1wVip47pub40Snl+pJHQdrUGr
	 OQW/K/2r0wV4+1CghIAtOahz0we28MRZeLM/3En6k2T+5XEa3hozrIALLDAxVNO3b9g4O
	 mBp0QL/8AZtV/Bqi801af/M49q8rDegUYfPvDtPUHvoPH4UYF/P1sv2yM3pfggtpba0ds
	 oXljvFEYI5edc+NDmyS06hRCES11IL7/CQDCwxiLqbgeZeyr5xYj4Wq/pw+C82T+W0qqW
	 9/f0MbrfDna8pax95yLCxeuc4tkvUEKvidifT3T91acOvD7VOdFUKB1+sS5QyoZrWbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q34heZI4;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4B2D606A32C
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 03:17:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4B2D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q34heZI4
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cde5a7d7849so282176a12.0
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 19:17:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796354270; x=1796959070; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LRz96CZzCUp+vQpzdqDZoVKV+pxI82gj+QGoeeGgUcU=;
        b=Q34heZI4WwzPUTsMjOKsfrzGZ9bx4dlpt7KFvqsjpia3SKnJKj/NPEjPlsb0E/E2jr
         6uRFHmOO/twzUXZ9ESNvU0tvd9dbK+nR2wA/YFVRpZCNWCMSAgKY4RyH6dBhiHbjdQKd
         NqISlMb0BBWHRv8hRgHcfqsrkOqd16ppwGkoOJckj/cFLomj6ENKWNkPRFcm5p2uP+Sl
         p4cexQN7W4OmHAGzHz72pdPBbMH0J6GK5lqckw98OZZQ5XVB3d9aiwQ3V72HPv52eWg4
         Bu0QL2A2WlyImlpSTD/WE6f7OyHdMxg1kU6TuACb0Hk8LcdhYgSJ8JubW8hnh2VRXerc
         BZ7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796354270; x=1796959070;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LRz96CZzCUp+vQpzdqDZoVKV+pxI82gj+QGoeeGgUcU=;
        b=Oo0JoZBv0HusYP4SNA4NFNemYOyEQtazGUlhyH3GyvCzBQ5sZ62o5VGT+012TJg+tf
         Lh0ATyP/eGuCJfP5+bdAjU8eAm/PzAN/eAGtxaWZAy3Yf9iNrmdbvX11CdsW8hN7YZT5
         aw5xGMqYAMQgC1nimon5yCLf5vtXiid089PSZPU6smYFZS8LgxioarNgEmPv+j9uVZ53
         XtyiLl1q5936OQFn9HqTBW6z7SMGAgK5xStyMjzErIiIehBHahHJtSyoaJsxq/rb2nyL
         qRdAWzIKkMPvsO0eL+IxuPvSbtFMjXOMLZJdh2KGiFXV1MglI/UGfPuuv3dsFaCUkWMJ
         vElA==
X-Forwarded-Encrypted: i=1; AL+hErEx3J6YmoNc+19qvd+db90wueMmEKiksN3PZsx8etDcHXaVv7SeLOSqe7MX1tF95BZXTP51LQKeBcVy5Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z9Hlgi+4yUlm8LuTEMqZ0Dcn8Nc3u3f60XPVHC5OBIaSQKGDUgF
	5yeiWROfSWb9tgRoGVqNV5ewjrYu4mmX4lG0ob4O3hcybxaJwWSJ+fbK876ciA==
X-Gm-Gg: AZFdTZf6LBfueVO4rRBIbw276JP5DmyErj2H3EJYBLKZTJjj4PTfCPNZBNkB5yxBvSR
	WTsfoDxXom9jCQJJpi3IP4HN2unHCLDhNMkJ/v3vTeGekM1g+QGydjWFovnj0dKFBFaIY9iS89Z
	aUKLtIDVXvvbwvKr0sgKmLHmyijJoeKBoObs5mIgnAmyoZxAA1bAmDIiDySUX7BWND6NTuUt/V3
	6zIMG737QpvYEX4wvBPCxo52UZUxsYzIEDtVUC57V2dlIioTwVBTnZsmuSzvxoTXg5uacc3qod+
	z3ynOaQqzAT721veHXzYwiihfpaoRIJomjGjjKkCJvCqmSP0Q/XeSSIQHMQldoixJjuj0ThHPR+
	czNMg1kJvBcp0YXFx4g3QKpPuxXq6FrNLL6cnjMZ/PCkrGHkAbMdPp276JCto9JTtTl0zuhHtu6
	HY98tIJ9jdzeVBx3UqpAkBWDq1sHl37oJ/3allwP3l/4yK8NO7V4SRjG62gD0AbJTZqNvgiqe5C
	p80ms/ErZZhOlMePnbD3xnTuoM8/4U8TjtvNBzYUud2KG876J5+VBSkWAXd0JEFTzrgsd4bKiKn
	bCcG/17VPq+82NBIvxBxMNW40ppBV2VTin3nmLeTD76VrDGcaeDHPCTQc9sGE0Tlx4cyrdaxHlF
	V4kp7GUblKZYziQZvkpOFeV1b589JleJVX03UPgg7yXdmngCmnRTTCo5NqzOdg77A9w==
X-Received: by 2002:a17:90b:2dc5:b0:3ae:8106:6074 with SMTP id 98e67ed59e1d1-3b5e0693f8bmr590094a91.16.1796354270114;
        Thu, 03 Dec 2026 19:17:50 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5de2aeab8sm602899a91.1.2026.12.03.19.17.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 19:17:49 -0800 (PST)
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
Subject: [PATCH v2 2/2] ASoC: bcm2835-i2s: Check clock enable return value
Date: Fri,  4 Dec 2026 10:17:16 +0700
Message-ID: <20261204031716.9685-3-phucduc.bui@gmail.com>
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

bcm2835_i2s_start_clock() ignores the return value of
clk_prepare_enable() and marks the clock as prepared even on failure,
so bcm2835_i2s_stop_clock() later disables a clock that was never
enabled.

Return the error and only set clk_prepared on success. Propagate it
from .hw_params and .prepare, and skip clearing the FIFOs when the
clock cannot be enabled.

Fixes: 517e7a1537ae ("ASoC: bcm2835: move to use the clock framework")
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes in v2: 
 - Change bcm2835_i2s_clear_fifos() to return int and propagate 
   the error to its callers.

 sound/soc/bcm/bcm2835-i2s.c | 42 ++++++++++++++++++++++++++-----------
 1 file changed, 30 insertions(+), 12 deletions(-)

diff --git a/sound/soc/bcm/bcm2835-i2s.c b/sound/soc/bcm/bcm2835-i2s.c
index 68be1ded6f93..385e2ba803b8 100644
--- a/sound/soc/bcm/bcm2835-i2s.c
+++ b/sound/soc/bcm/bcm2835-i2s.c
@@ -125,22 +125,29 @@ struct bcm2835_i2s_dev {
 	int					clk_rate;
 };
 
-static void bcm2835_i2s_start_clock(struct bcm2835_i2s_dev *dev)
+static int bcm2835_i2s_start_clock(struct bcm2835_i2s_dev *dev)
 {
 	unsigned int provider = dev->fmt & SND_SOC_DAIFMT_CLOCK_PROVIDER_MASK;
+	int ret;
 
 	if (dev->clk_prepared)
-		return;
+		return 0;
 
 	switch (provider) {
 	case SND_SOC_DAIFMT_BP_FP:
 	case SND_SOC_DAIFMT_BP_FC:
-		clk_prepare_enable(dev->clk);
+		ret = clk_prepare_enable(dev->clk);
+		if (ret) {
+			dev_err(dev->dev, "Failed to enable clock: %d\n", ret);
+			return ret;
+		}
 		dev->clk_prepared = true;
 		break;
 	default:
 		break;
 	}
+
+	return 0;
 }
 
 static void bcm2835_i2s_stop_clock(struct bcm2835_i2s_dev *dev)
@@ -150,10 +157,11 @@ static void bcm2835_i2s_stop_clock(struct bcm2835_i2s_dev *dev)
 	dev->clk_prepared = false;
 }
 
-static void bcm2835_i2s_clear_fifos(struct bcm2835_i2s_dev *dev,
-				    bool tx, bool rx)
+static int bcm2835_i2s_clear_fifos(struct bcm2835_i2s_dev *dev,
+				   bool tx, bool rx)
 {
 	int timeout = 1000;
+	int ret;
 	uint32_t syncval;
 	uint32_t csreg;
 	uint32_t i2s_active_state;
@@ -173,8 +181,11 @@ static void bcm2835_i2s_clear_fifos(struct bcm2835_i2s_dev *dev,
 
 	/* Start clock if not running */
 	clk_was_prepared = dev->clk_prepared;
-	if (!clk_was_prepared)
-		bcm2835_i2s_start_clock(dev);
+	if (!clk_was_prepared) {
+		ret = bcm2835_i2s_start_clock(dev);
+		if (ret)
+			return ret;
+	}
 
 	/* Stop I2S module */
 	regmap_update_bits(dev->i2s_regmap, BCM2835_I2S_CS_A_REG, off, 0);
@@ -214,6 +225,8 @@ static void bcm2835_i2s_clear_fifos(struct bcm2835_i2s_dev *dev,
 	/* Restore I2S state */
 	regmap_update_bits(dev->i2s_regmap, BCM2835_I2S_CS_A_REG,
 			BCM2835_I2S_RXON | BCM2835_I2S_TXON, i2s_active_state);
+
+	return 0;
 }
 
 static int bcm2835_i2s_set_dai_fmt(struct snd_soc_dai *dai,
@@ -424,7 +437,9 @@ static int bcm2835_i2s_hw_params(struct snd_pcm_substream *substream,
 			dev->clk_rate = bclk_rate;
 		}
 
-		bcm2835_i2s_start_clock(dev);
+		ret = bcm2835_i2s_start_clock(dev);
+		if (ret)
+			return ret;
 	}
 
 	/* Setup the frame format */
@@ -589,7 +604,9 @@ static int bcm2835_i2s_hw_params(struct snd_pcm_substream *substream,
 			| BCM2835_I2S_RX(0x20), 0xffffffff);
 
 	/* Clear FIFOs */
-	bcm2835_i2s_clear_fifos(dev, true, true);
+	ret = bcm2835_i2s_clear_fifos(dev, true, true);
+	if (ret)
+		return ret;
 
 	dev_dbg(dev->dev,
 		"slots: %d width: %d rx mask: 0x%02x tx_mask: 0x%02x\n",
@@ -619,6 +636,7 @@ static int bcm2835_i2s_prepare(struct snd_pcm_substream *substream,
 {
 	struct bcm2835_i2s_dev *dev = snd_soc_dai_get_drvdata(dai);
 	uint32_t cs_reg;
+	int ret = 0;
 
 	/*
 	 * Clear both FIFOs if the one that should be started
@@ -630,12 +648,12 @@ static int bcm2835_i2s_prepare(struct snd_pcm_substream *substream,
 
 	if (substream->stream == SNDRV_PCM_STREAM_PLAYBACK
 			&& !(cs_reg & BCM2835_I2S_TXE))
-		bcm2835_i2s_clear_fifos(dev, true, false);
+		ret = bcm2835_i2s_clear_fifos(dev, true, false);
 	else if (substream->stream == SNDRV_PCM_STREAM_CAPTURE
 			&& (cs_reg & BCM2835_I2S_RXD))
-		bcm2835_i2s_clear_fifos(dev, false, true);
+		ret = bcm2835_i2s_clear_fifos(dev, false, true);
 
-	return 0;
+	return ret;
 }
 
 static void bcm2835_i2s_stop(struct bcm2835_i2s_dev *dev,
-- 
2.43.0

