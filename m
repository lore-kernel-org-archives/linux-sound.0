Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796279693;
	b=Bz6hnZoIB1huV78xe4utEWNGH5OYqUNngOQy7EqoJfB8yvmeO07ufTKLcO684nsXRfHI
	 tkGQd2nQKFUwJmjoHVhi1ThiYENq60H8gT3CsQ3QUwLaranmSauNCcNcn+2sAdp2a41gA
	 +aIcyQapIuz/pDzLBM+v/EZOusgLv6wYGzVFxMhngiqik3IdumZ/jTYJWaFQLDx+fRCWw
	 C/qEEtRCdrkwcLQfZ+Gj24jw4lJ5094raHsfEskqbMFBbGIPjihht85v6i+yQXhZnX93f
	 ds4ShT0uDU39XPL8jDaOF2fWJdW7qpPKQiqJsBQ1krskW/rNY0Lsi8hE/4VkIRxFTgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796279693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nwpQwTqcfxsqVl93rEc1rIuh2rl36fJeDKxsZRmMhlk=;
	b=AsHxw1HQ4turm4J2kbP4uV4F4PtrgT79HwPHvQwPCQk02/xWXT9I6PDtORasaazT/hhF
	 +g+W6YkmkdcVXxlXd1A3ArYYCU24lW7YJg/YVr4So/4KA7XLWON99r9NHvYEX6XB+8suG
	 6MtBdbbAMm1S1Uwl3llqXFdGfVKL1Gh91S5lb0wWQ8Hgw2+pM+eJc7BOi6whVR0ivE//5
	 M6/FtDFLVzUzBCPySPNk/w316XkaJelvFMbWrD4SB+hGuxYECXdEGw4R0g7C+1+BG+X6t
	 kSrqc2aNHlMUYop96YIcjiD93GJFGBOJPitk4Dy0/jAWd8Z7KlnhOpT6oo4jkY4yuXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CDN5rqYU;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10E4F606A33A
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 06:34:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10E4F606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CDN5rqYU
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8b6b22be970so5333365b3a.1
        for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 22:34:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796279692; x=1796884492; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nwpQwTqcfxsqVl93rEc1rIuh2rl36fJeDKxsZRmMhlk=;
        b=CDN5rqYU2nLwqqKuJXSeAwTYeW0B7nsi6iyhxiAfMsRku6hu+qkxk+rJiNKGNWYEIW
         t+58cGH8VtTSDUzyNWUO+Iuvg1PuQv6b0XSh4J7rV3IEV+AU5EIC8yB64oTxL5tf6JK+
         0mhSJfjGqs462Vt/LxlQ+vMd/uTQ2nlwuo5Vs6RGYjKZLIV9RJJoHsUW27AXaGdri2dI
         x1Vzgf0KJXZ+ojAG14SS9czF1u++gDbZkgFan9katd9mUDg43xkLRlq/FOsG/L82V+kI
         s5MQoIVWVa30S91TdKoUiLniQOBqyCXJqTegWPoGr5lEdqXVPGFMHf+ZX4Zo3kb6zjg0
         kurA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796279692; x=1796884492;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nwpQwTqcfxsqVl93rEc1rIuh2rl36fJeDKxsZRmMhlk=;
        b=14TVou/qODTidDzYK9jtNYqw/Syonyo2OcTCVtoeo3z/vUZ9ZYjV63KY2sBXWMVPcD
         V5/6HB8gKKUpmDK/rFpN+Tt+QyRrNIKilr/c+FaUFHiQXoYoJvlyOeqtFo2c9ln9bAve
         0omcOFEnbtgQW21SHDfVIkm48eifhsvylXv1qpHziKytMkYwrVyCJYGe7glZ0X8vBhtg
         JPjs7kIAAreOcfa9NPWkpe/waTn7CqSKO5XvSYONehDa26rWR1c/R6YBMq9iL4sfDZCG
         6gbhy8rpk3QzAVTfwJ8BJZjKS0BRAtONpAqtDncxdfvbxAham/R3s54oVvZfCYxK1vzU
         pYMg==
X-Forwarded-Encrypted: i=1; AL+hErEqV+GiSDO+we8398jQlY1KLZrvWtYH75+3C/9w7iK0BUO5B8vjX+JNM621TqnCgYsfKe7Roh8HWJLQuw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/G2y8vbNJHxqZ8yJ7/i8Remc/IOLdLWSlMT2W9FYzoxGj703OE
	AXvGfdY9GuPn/RYTM9sTL7LeKbzwggiaXttt1LtjnkrcfgjLiBuddgWq
X-Gm-Gg: AZFdTZfY3Csi9NVP2ID5+ZBtMmrEF7L52oeNIxtQpWqNNXaWuKBtqB369IuA2N6A+mf
	avi45NgdVbqAMdjKRF7vR3L3QDCWDx2uyV4jwvLwCyB5zKWWLByeiZatBY26QikL8hWqvRBv6tl
	pNjYg6MYOA06+MWHs5Cnf874r1HkfKs84BfHOwVHM+OplLarAoQHlYmmEzHGqKEKjpr3G43pHLZ
	PkqK3S1sQjvpWYZCg/mV9kh3xlDKz/DIIWPR+8iZHzXxfYPha9AD/jfiiNPOOgFzvwMsG64Le9d
	btZvr1c6ye6nu8LRkHL+reDemsf5NwsXuf11qCn08jS1JL2Gn6Xhk15yAsQIURy1BqrdoqJXMb0
	HQ/cpmuskjijYy0pueIJ//2a2V+rawsIGD35tC9m4jP4+ECw/dFDLPSmDdE0hMznaKdKbGXzg02
	JQZGI3oM7eI68BQJPI4zPkmfNzTac1uZA0yef3QXVkNpgpcI20lKxDKw8q4+R2lfJJKRQOPnai1
	6w9rkrs9XGo0jiUkWUgdAqaUgHE6s5KMV7fdQeFN2jXgN64TobrCgbVNy9XlvdU0JRu2IH3C5IQ
	r0rbVwXBd5K/HZkAZS8Jjx1O7K9kNZSkLDGfy9IwcPf79DQTh2iPqR+L+RJyF+IzOuVyVpFc9Ev
	xmYNbz+QPlyZJs0ZmoOShTL9L6zGfMLN+aKcD2XKbQnmlUA==
X-Received: by 2002:a05:6a21:115:b0:3e2:a07b:f383 with SMTP id adf61e73a8af0-4014e752d44mr46292037637.70.1796279692131;
        Wed, 02 Dec 2026 22:34:52 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873c1e2f3sm22767820b3a.54.2026.12.02.22.34.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:34:51 -0800 (PST)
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
Subject: [PATCH 1/2] ASoC: bcm2835-i2s: Remove redundant clock start/stop in trigger path
Date: Thu,  3 Dec 2026 13:34:33 +0700
Message-ID: <20261203063435.13517-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203063435.13517-1-phucduc.bui@gmail.com>
References: <20261203063435.13517-1-phucduc.bui@gmail.com>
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

