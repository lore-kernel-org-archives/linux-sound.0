Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796118297;
	b=Wzlo81sG5uVo/Y3BORg7+fqbLOkKpNEhwEj9Tvvpk2A/jCzMl/v4PWLfLBs922lLZtK+
	 oWY2Aih1+d0NEjf4pYhVf94zzXXBin9tiXr41iyrPXd5fr/jSn8Bt6KgYW1TfeTadul9U
	 G18y1OWK62Kay/UkCyL9K/ybWX0bD830JjU2mKBrfaTb+YHTJ8wJFyyBRFYc820DhGmVR
	 ZgY3y8MUT1ZdlynmWxkWapWg1tV8sXHVtZ6u0+j2gg+PfKrgvUvjs1CppmRNThmaAu181
	 tNAtdIdy1sGkQ7aTC/X9GX24njtF/kXf0cYdph5V1NFN+s57ipN1oC6w76fdZd9tbyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796118297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GCKOmD7u2sYYYHT3rMeO/6ssJL+04kpnDFV3aieCMl0=;
	b=1xZV1VtbQB7+yr/ygwpkg+DEzNpGRUHsOX7rrubPSRde6NbfOvtJ9o6H6AvjjB3vRbng
	 4aZudpLF1MbfhoEpc/sQRH3Ml44BCWYF1GMMBgPNVYrnTlyTZgX8oDuT3ttes5hppiooN
	 uuZ+kFKO+k34A/nOtdy94iWm3ozYNHsgRQulQ6KHpi+4zsDioHXlFDfmzkx+IHggC6q5q
	 +Ou64gOLRjbnjnGflb9wphpNytHP2dzIIjw9MBCN6EDQl9Y17siLRMP+CanhdxE65wjyu
	 oDsQ8xgSmVEvWmfWThHL3vHJG6EfeHLLlAhhZ0XhSBRLp8a8IZS4vpTAwAa3XbAdd0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G6udD6ql;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E57AE606A329
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 09:44:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E57AE606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G6udD6ql
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b532f8a51eso1892351a91.1
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 01:44:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796118296; x=1796723096; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GCKOmD7u2sYYYHT3rMeO/6ssJL+04kpnDFV3aieCMl0=;
        b=G6udD6qlQXF085BMMjOIl/KrB3nsKBJpcEsVgCeS8G8nzy4ur+pWrMDKxnoR1RWMky
         PSfQ/5gnBbzAC6G4yEvYGg8kdqBkSmuyyIUiyhprUHeBRZJS3SdGczZQ5QDZmsOYbiug
         JtqxQ1ludaXsM8szucN1L0iFM/mIO9UP0eFaG+YPjT8QtSotQGDfM5yRaZmKnne8BvbM
         ZPMXCcJXjc7foe9Ny4+bOzuXr8trpdB7CclC4r4pTV5YsZN9Qr7SdWaEhF4JMRzqenDP
         9z73bLNWQR8hFVl7PQbZXuO7wY4JjP4Ejzo/QpJwpl33OPa0hhD/0ig3hfyQDs/Pps9f
         xhIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796118296; x=1796723096;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GCKOmD7u2sYYYHT3rMeO/6ssJL+04kpnDFV3aieCMl0=;
        b=ZmA4h49NKeD/8Dwme+cHVALMr7YPv3A788eyT+gsuECzhG7V9IPzEpzS9qGjgz87bF
         R4fNgBjxr9E6xzAUmUSd7eGImpf1zP7D6pPO9uN09xUVG6wni+aImH3Lvb8rb+GMBrCp
         sjQjGPQjUpPPWvDSBuU1HLm+9iqADv/y7Gmnfuf+XTsDsSAO7z/WaSSO/vqU0ybp+Owe
         WzkwE33DsUMVr7hSVBowTeg8jZtDNBjj0TMYFvFjXE76tJQeGyLNboPHNNf2pToSPdD1
         jRp/CHm5vmOEs/u/AcKY90UkhqoKo+HJRGwypvRJfbsCAM8+S3PXOlOrH/M/VroVPaXI
         15fg==
X-Forwarded-Encrypted: i=1; AL+hErFF6ZF/3tIig12pkaUmBRQ4oWAnnwP6AjfLqUzIlVoDpOxvSt6p7puWMWMZBCgKEDGOAypt+AE0xd9zUA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9M4USB21iwUdXNXTZXq7DAy8uZkfIKuhcXyTGdkyaFMtHKIpor
	Hv9VIAumUHqplI6XIHuDL4ihe0kc5LDPRW7oiXpQSNncsZSlIP6ijM6w
X-Gm-Gg: AZFdTZdu5wRrjz3UMglHzR34WzbSqBrAhGGQqfXeEqwNyy0Cu0ddgOTOaRzIedcpCCZ
	TkliMJznjuSJ1zl5VB3SUom6N8vBy0pfWPM/ZEIfFuY3MPdwL+QdqxbFu/9Zoi66G6rwSgHjMbU
	Z3g8FuEMOaM/NycjiKj8twgurZIwnSDMt8G/xkVl/5pL5y542ALFYnumT7ytl3IAjl2SRKU2BZL
	PB73EORwFXxn0Ogtlyi2dtm8Frgczwe6WRYXxMq0C+2yVWjN7zrH0xi1v0jfcev0VQyCrUzex0T
	D/oTqWyjqlrpFdFF4/cf0prW9Q2IN1p2aDBQh1HihS/eogCwNQalOYhs1RdT40Y41SZV2318ivE
	DW+IDIdgaCNDQn90oT18LUIaOZFU8uS/UVDEK7LXLPRRmG7GuasVoAN67BKIJo+DP8SgMkar1GL
	x7i7yNvAFO2MqfD6brS8Er1Rs5jfi0QuBNZej5MxcHat3zUQRX0Kw7/+iHWtDP991G5cgt8vwi/
	4620nU32GqSWNFEq/7HSvkXc8MYsJfQHS3MpzRdldccnamyEvrBnYOAKvHf3ZrUAGJPHeROPkJ6
	Hl6SdN60OwUBeoeIWRQP5NgaFAv7tjnNrwAfc7D8CfQThH0nZXfyr3BJ7M5UJkSHAHyL5GKspSN
	RZHRHY/4qqz6DbG+i2vAPmhZZ/zFJhq6tlSQly/zU343+p4ayJX1U2QHA+Hl0jW1R9A==
X-Received: by 2002:a17:90b:390f:b0:3b0:9cc6:62c1 with SMTP id 98e67ed59e1d1-3b41c9aeaa6mr38082469a91.63.1796118296016;
        Tue, 01 Dec 2026 01:44:56 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4afeaaa84sm41309113a91.10.2026.12.01.01.44.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:44:55 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Olivier Moysan <olivier.moysan@foss.st.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v2 2/2] ASoC: stm32: spdifrx: Enable clock before setting substream
Date: Tue,  1 Dec 2026 16:43:43 +0700
Message-ID: <20261201094343.26675-3-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201094343.26675-1-phucduc.bui@gmail.com>
References: <20261201094343.26675-1-phucduc.bui@gmail.com>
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

Enable the clock before assigning the substream to avoid leaving
a stale substream pointer if clock enabling fails.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/stm/stm32_spdifrx.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/sound/soc/stm/stm32_spdifrx.c b/sound/soc/stm/stm32_spdifrx.c
index 467c3c583a00..f594634c07c4 100644
--- a/sound/soc/stm/stm32_spdifrx.c
+++ b/sound/soc/stm/stm32_spdifrx.c
@@ -747,14 +747,16 @@ static int stm32_spdifrx_startup(struct snd_pcm_substream *substream,
 	struct stm32_spdifrx_data *spdifrx = snd_soc_dai_get_drvdata(cpu_dai);
 	int ret;
 
+	ret = clk_prepare_enable(spdifrx->kclk);
+	if (ret) {
+		dev_err(&spdifrx->pdev->dev, "Enable kclk failed: %d\n", ret);
+		return ret;
+	}
+
 	scoped_guard(spinlock_irqsave, &spdifrx->irq_lock)
 		spdifrx->substream = substream;
 
-	ret = clk_prepare_enable(spdifrx->kclk);
-	if (ret)
-		dev_err(&spdifrx->pdev->dev, "Enable kclk failed: %d\n", ret);
-
-	return ret;
+	return 0;
 }
 
 static int stm32_spdifrx_hw_params(struct snd_pcm_substream *substream,
-- 
2.43.0

