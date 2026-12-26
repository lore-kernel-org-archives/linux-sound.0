Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798322091;
	b=LDEDfQo50ke6jPD6Vh+mM3VUl8kKj/q3Rq2dKtI/CmsqHBIVcnN36XnOssneFB4fdH3E
	 aKsdyKm6Rt56b0TNNnYc5+lKUDS2xewjX0ixuyjn2EXYDgaSr6xtE9uQBOkebL8wtUzgA
	 CGW7Rq1TNQh/zg86SSfVIlFs1rcnJRZSNBJHzth+sqygqXIYg+AgaHDdQFsDAAFm/50Jx
	 YacCxzX9VKNWBlNmlQ1+6EKjcomHX8vOfthfcG4genqC3lpRqHdUt0KziemortnadjBww
	 Hg8P+0bAlD5b3DIkwdw9CgK45ADOUObFSZ92F1AgvrvGCH58rU7kK4feMQdf+2Gx5Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798322091;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aVelGG6rIdmBgu8gb6vOQ1dOv1Q99V/A+UPHUlnhn40=;
	b=T2H4CrHmHcce/VQ/sIsMSMCjcHuMz9m0pWWmVbqIkSCbEQFVKPOSoKaMeOosllnsD4Tw
	 kZHkd5YVoNfkSdj2hgnAwKpE2eFnTiys+KpcqDW5AtwnuEr1XEsGeL9J5ffUlU70afZIE
	 vTEndOkzNUE9pg6IY8gYBPBBPyWWZRw0oh8bqB0KJxAC2+yA68Lz22g5I3OJeeno7iL/p
	 AhHC+J0hKu0UHHU+e3BJRzsfk9fLIgPlpg2L2nOc7AEszxwbxHGxLLCCajcTk8SBlHn++
	 u36pMTdOBikI5kHFsnMw9lqaaYVnrJHfmxPys8nRN1riUu2k1l9eDJpxB3wcwZx+C8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZeCDnS15;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B3DD606A320
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 21:54:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B3DD606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZeCDnS15
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso3838826f8f.1
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 13:54:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798322090; x=1798926890; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aVelGG6rIdmBgu8gb6vOQ1dOv1Q99V/A+UPHUlnhn40=;
        b=ZeCDnS15aUETcO+BGlOty3ejL6nAfiwGzU6TJ79F/f6VvgyVSd9aBiHe9XLdeSePu9
         YdiqwkKmDyjNzRPnr5moYa593Jnfk977rl5sWca5phaR5xWOpnAGnLnNM3norclEJagF
         4bd5IpOas5QXmdYLk14CEcMCS/C8TGmhdNjHVPuIyotFGKed6aUwSptXX9u1SFTKkeeB
         oTXom6ary0+qBrqQEWR3WAxk00yyrRhnMKbX5fUWxn2nTOtWsTOgAwqSPmJRZl5d3185
         fSt7IhXLrjUWj1N0W5gkuw6E9acY6Zp984B3wOfUY9mBl1ep1JnxZnwSjTbJ1nPtImEK
         kfsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798322090; x=1798926890;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aVelGG6rIdmBgu8gb6vOQ1dOv1Q99V/A+UPHUlnhn40=;
        b=fO7uyrxnCqXQbsVIUleB6HHd4ajJMIcrJWY2Io+8qCKewF1bAdM8enPUU3B/zB3CAF
         xdADcTrrM2UjbN05Vt4a3RBr/E9/mjX3PeK6KhfuAI1uweMn9XRNIexEE2BjzYS6/XkO
         qey0ELecidSSZ6FLL+XPeQmDPlqrn2y2JOQ45ZpspwCLQs/PGzogalgOE3a1iPIvIgNG
         ETYXbNMPc/GeQ6YcEh5Coq2SWIl8wnAJXzvvlJI+N/Ak3NBD0GogEFCT0r0xMxEGPBsC
         Og4X8lx5G7SBf82sjEJ3irLAP5uvBba4MVROW9w/lVaV27yezwuuTqqPLiC7MmUmZk6S
         L53g==
X-Forwarded-Encrypted: i=1; AL+hErGGhJH7T8+cY22un/SC1I5+10JhuTlkEfUEHnNNge+TvB1fGgsUAHCypGsqBLtIwX4pQB5gHOZvlRB01g==@vger.kernel.org
X-Gm-Message-State: AB4q+uEcMyu0JnHXECB55HmgHQYB53oY31vqE1AO3g3sKnyh+WrNqOZs
	TmVjX6HMhif7rk2u+JZKBLGiRNMnbC7kF1OUZlL3jHKCSRMI0SeS+bu3
X-Gm-Gg: AZFdTZe6Q/wNLGG74EcxLvws5BSjzlbI9GTaAq1Fh1kZEiM0CCjW7lY9zTfOo555UGs
	mGCgrxa1+oeoB667ZV7rMGT7Rtzw/qgJUvzQZxMGXVx+UH7HuhjExzJz7aH84rGteLxVZo8EzH5
	hIr3SbtlW0x2zUI+JxO5yYb3Ydz73cZ2fYk1V+C4Gb/VuduSqVOnT6Bprow9rxB22b6EWuKKI+C
	vnzJ3qu98XBWogRxdqzqBOb+ro0hSDWjOpzldHMHVPJ28yx75lb/fxoXxwDOyuAgr4Xt8ti3scP
	5I7Ra4NvlWYu/mD+njGGy6diVsHmOKt4+NfYn/3flrsYMUSmh+XQV/NDuXBYVDIOiVrUFmqBnuT
	DdfR/n96hN3ot8Gtvg6OWutb46ywI+TnBeUG5yb+V/iDXHHMZDPwL+MWAyxiZ80tBIJSTLeXBum
	3DThPPbvny0sftb4uzf4pqiR/apYA13MYhv9zWBhffOwlTkrbkB39cBdZULjNxc8Hbip7bFJ6AD
	1uJMOI/7Bwwfzm70Ri2Kg9/uFxnzNUa6C8ql5b173YMuRPUcIghN+PwZ/VoQlenTZX1YS87D9Nm
	u6AJBYuz5isCmwa7N59KblNa9m565xwaD9cgSG8MJ5rlYTeXAfOsd+kvrgMdTgQxPs3p5oDEM38
	cD5gpPKZTbTrzc+GWocQY8oDEqoavM6lutAz1LLbEdZ+/ean1ucOnHcbs
X-Received: by 2002:a05:6000:41d1:b0:4eb:b895:f01c with SMTP id ffacd0b85a97d-4f00e1d7096mr24523735f8f.53.1798322089543;
        Sat, 26 Dec 2026 13:54:49 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:be8d:c8bc:b9ea:5d20:cf2f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef44748f1dsm46787370f8f.21.2026.12.26.13.54.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 13:54:48 -0800 (PST)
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
Subject: [PATCH v20 12/12] ASoC: Intel: cht_rt5677: Undo failed amplifier enables
Date: Sat, 26 Dec 2026 22:54:04 +0100
Message-ID: <20261226215405.1641970-13-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226215405.1641970-1-mauriziocasciano7@gmail.com>
References: <20261226215405.1641970-1-mauriziocasciano7@gmail.com>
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

The codec may apply a GPIO write even when the bus reports an
error. The headphone path then leaves the amplifier enabled.
The speaker path turns off the boost but can leave the second
enable asserted.

Drive the affected enable low after an ambiguous error. Preserve
the original error and warn if cleanup fails. Always attempt to
disable the boost even if the second GPIO cannot be cleared.

Fault injection in the DAPM callbacks reproduced both cases and
checked recovery on the next power cycle. OpenAI Codex assisted
with the change, testing and description.

Fixes: 5a0c90cb911c ("ASoC: Intel: Add Cherry Trail RT5677 machine driver")
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/intel/boards/cht_rt5677.c | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/sound/soc/intel/boards/cht_rt5677.c b/sound/soc/intel/boards/cht_rt5677.c
index 47ba0217fcddfb9ff38f87940c89a445a91e1db3..6d9735989e1bab0ce4129530a887578ec7631c82 100644
--- a/sound/soc/intel/boards/cht_rt5677.c
+++ b/sound/soc/intel/boards/cht_rt5677.c
@@ -128,9 +128,17 @@ static int cht_rt5677_hp_event(struct snd_soc_dapm_widget *w,
 {
 	struct snd_soc_card *card = snd_soc_dapm_to_card(w->dapm);
 	struct cht_rt5677_private *ctx = snd_soc_card_get_drvdata(card);
-
-	return gpiod_set_value_cansleep(ctx->gpio_hp_en,
-					 SND_SOC_DAPM_EVENT_ON(event));
+	bool enable = SND_SOC_DAPM_EVENT_ON(event);
+	int ret, err;
+
+	ret = gpiod_set_value_cansleep(ctx->gpio_hp_en, enable);
+	if (ret && enable) {
+		/* The failed write may have reached the codec. */
+		err = gpiod_set_value_cansleep(ctx->gpio_hp_en, 0);
+		if (err)
+			dev_warn(card->dev, "disabling headphone GPIO failed: %d\n", err);
+	}
+	return ret;
 }
 
 static int cht_rt5677_spk_event(struct snd_soc_dapm_widget *w,
@@ -163,8 +171,13 @@ static int cht_rt5677_spk_event(struct snd_soc_dapm_widget *w,
 		goto disable_boost;
 
 	ret = gpiod_set_value_cansleep(ctx->gpio_spk_en2, 1);
-	if (ret)
+	if (ret) {
+		rollback_ret = gpiod_set_value_cansleep(ctx->gpio_spk_en2, 0);
+		if (rollback_ret)
+			dev_warn(card->dev, "disabling speaker GPIO failed: %d\n",
+				 rollback_ret);
 		goto disable_boost;
+	}
 
 	msleep(50);
 
