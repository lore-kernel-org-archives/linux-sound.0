Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796279708;
	b=qqphp5knJCcW/9ApdUobSeufdI5yxjYg019SHHhtERTgZ542o2TxAB+uNpzsctnMCpU+
	 z99YXPlHNXZMAOxntMvjwuN0fWNX1SV34q+fGvFUeJwsJ3r9fBzeyBEO67Xzna/Si6Ilv
	 wIE3KbwQstTohT70ycHGo8mk+8KV1yIgpEerCoqwIgX7OvxUQGZHcLlfrVgJqQodWTCok
	 SzrVnJkYuhWQdz8tShq4gFn5fDFUPbPVaNBr32EhIMMVZmi8SNbnEkniSbAKPyHDZASFW
	 UIBxljdhXSaaB+tOMRImdz1b3slu/aMyCYRQnXvU1ddJ9IjYfF5nr2ZTBPE3M7nBqXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796279708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9VxlA4HIi9lsB1fXgqCryTMcank9UUPkZPrGgWzYQWE=;
	b=hxcHrwiS94hb8D3h4Hhvfzbs/v53ZgqwoouhD+T08xTCEdmPqIqAhaPePjJA5VwMP5N6
	 2cNPVkuowJm6IfR320Gqc9eJqbhY6FKrG9rtLgAiE7iiG3/XVuyvnUld4AizpgqDorHQE
	 CWNPTZ7Ak4fPJeDmK+RDDhE//y1vxyU2i2mBq8UGvyon3ZTqu+fOlJFdL/K8bwSQGOe3u
	 EAnlR7Zv8c5ZYsZSvJaq1Z8Xy0o+F64weosuCwqpzdjFAGyxcRTsYi/bidw8c+E530Zu+
	 WF1ylPB2t6c1c0GPawTt9S2iw+rOPnzuM8HYXyl9/5+1H0CseLWbpWr/YuiIRETTbPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q0bigirO;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 589A2606A322
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 06:35:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 589A2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q0bigirO
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8d1aec63541so2983149b3a.3
        for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 22:35:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796279707; x=1796884507; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9VxlA4HIi9lsB1fXgqCryTMcank9UUPkZPrGgWzYQWE=;
        b=q0bigirOM0IXXr/47GwDwEvlXExxb1VVv5j6cA1poq4KMqHdkz+QTxR0RT0CS7NN8y
         04BRhY9liCXdcexUnNtoEQDYbyARWiW1n8uX6PAoxJpzL+I7wefbk7hsw+3TDovAi1ub
         asEZgJsAZ0ehzJoTWni6gA3rkUi6W6Ss8aaf+Z38R0a+o7Dm8nElqzVj2V8hq3uRsM5u
         X7dtACZvXtpVpQPd+GEpZ/AjtQKR1mKqegqXRB0wDc74MG9BS5HlwpGD3jtcCUcx6aXj
         +FeLdLpW0A1dXPymUr6pD7Xvi6eU62OJVK4ho+dGQ/H27ogmTNfa3YyLveBCev8yM/Ok
         +2GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796279707; x=1796884507;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9VxlA4HIi9lsB1fXgqCryTMcank9UUPkZPrGgWzYQWE=;
        b=Hv9Z1Ih9IcVNDAfvQ/u1Sm93yR4e2+Lni2bKTUHddHOYvYpwbfxqlbUhkO1VY5x9NH
         b07miv8HrUkWqbxUqOSdTSVzlE9BaheU2Q9en6CuOiyQ0DRBT8dI4JtLF6t1jOrNIthH
         Tk1Sqs37Cv7Zo8YUwA6uo0tGkPMGpoJBvo5MVY/tjo+XYhio+Rf+Y9gIDoIOIpfa5VHF
         MDUPdtsgaB25HcdQkkW7zBJxqQmxoLZqqoT/Wz9/znhrHuA6JxA0bNgQpcTMcaMjmE2m
         9oV+UEBVTF7dYcIlvl3/+xOA0+Gmxtp0XiL/eObzk+E2fThBUBawdiFHdmck75GQCRWi
         VxTQ==
X-Forwarded-Encrypted: i=1; AL+hErGl5JQuTaAU/tgSF41bV0mvFX71w3QOVK+6NovRP+U5vmrERfg/D4LpKO6pz2Jw+U7Ahac+gmDnf84Adw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+5emJSglgqHLYJB0c3YSWYLOMKCWvURhKxm9Q8UsnqXhfUvUu8
	5oJ/2LMBtYVpIWLg1k3TSrhZ8dA4pwI1TtFaOwYZaZAzCwCsO+VRXoDy
X-Gm-Gg: AZFdTZfimbkLI0mMwqLVAnRtaQSVWfVGNuRoQ9OBWa6hjRVSmAIlO+sILI77gqGGuD5
	B6CLrg3PvFWuPUbZODI/jaBdErmpKEeiR3snhqz36IXtu+slo7Do+yqddrdZuU/zdV7xFWtuavl
	hOF7z5nnVeabamDTtEQT/HMuB4ih9co2LPtuuq9wXs3pV6vxdMLRv2VbjkFJpXB7eWvI7riE7Kh
	CrJDqvLxxVX96I5keiwtyBtmjXrDrSbHoYcJl58JhPyLWDP313XNkTdPEyZdU1oZS7krVcQpNBV
	u/a+zDAIL6CRWMzK107FPHtVm7sTndncVvZ6VSSWvMLmzz1fbrbrmwIMnaovzi7mxwlzaGM6UZ7
	qd7dmzx0E1q7b+S1texJN97TTg2g76pwFf0CtwdrVQ7hKtueXtiHtH2NwWyY/wGbUG+1KU6UM/Z
	8qppTzHsKovY1J1Eh1ImgcLHASSqbe/rTTBcfGpm5w4+M4wWZblRLErEjZHANSnOI386swruZsZ
	qOuE/HP86AG/lwbTjxd/ggWrN5T4/JapKZdNmUccvzUnaZHlYTozb0riGGHjah/NAVgBQ2x3/bD
	DxTREJfXIEB/Goy8wth+XZiDYpWgYuHJN9MyrL4NS5GT06erLxfanPjvDU2ukKQ9GKvfMFYwkfm
	vC0DzqdRPqIf98WvQzIUtYLCPcDGsygbsO/afy6Dprb3f
X-Received: by 2002:a05:6a00:1817:b0:8a0:5f63:5521 with SMTP id d2e1a72fcca58-8c8792bef60mr41237902b3a.8.1796279707448;
        Wed, 02 Dec 2026 22:35:07 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873c1e2f3sm22767820b3a.54.2026.12.02.22.35.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:35:07 -0800 (PST)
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
Subject: [PATCH 2/2] ASoC: bcm2835-i2s: Check clock enable return value
Date: Thu,  3 Dec 2026 13:34:34 +0700
Message-ID: <20261203063435.13517-3-phucduc.bui@gmail.com>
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

bcm2835_i2s_start_clock() ignores the return value of
clk_prepare_enable() and marks the clock as prepared even on failure,
so bcm2835_i2s_stop_clock() later disables a clock that was never
enabled.

Return the error and only set clk_prepared on success. Propagate it
from .hw_params, and skip clearing the FIFOs in
bcm2835_i2s_clear_fifos(), which cannot be done without the clock.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/bcm/bcm2835-i2s.c | 25 +++++++++++++++++++------
 1 file changed, 19 insertions(+), 6 deletions(-)

diff --git a/sound/soc/bcm/bcm2835-i2s.c b/sound/soc/bcm/bcm2835-i2s.c
index 68be1ded6f93..f367ca070e3a 100644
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
@@ -154,6 +161,7 @@ static void bcm2835_i2s_clear_fifos(struct bcm2835_i2s_dev *dev,
 				    bool tx, bool rx)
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
+			return;
+	}
 
 	/* Stop I2S module */
 	regmap_update_bits(dev->i2s_regmap, BCM2835_I2S_CS_A_REG, off, 0);
@@ -424,7 +435,9 @@ static int bcm2835_i2s_hw_params(struct snd_pcm_substream *substream,
 			dev->clk_rate = bclk_rate;
 		}
 
-		bcm2835_i2s_start_clock(dev);
+		ret = bcm2835_i2s_start_clock(dev);
+		if (ret)
+			return ret;
 	}
 
 	/* Setup the frame format */
-- 
2.43.0

