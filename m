Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728482;
	b=HsrqytXx3qetQ4WLhVUQvFR+jF9O7BkVQQCiL4VXLfCYLCP3avi0sQJBmLKQfia76lHs
	 libc9CWpPdsb6LOran+X3hrId474RDQm8/n83p8RAoLGCLI0XdNI4axRI0sOxwHmDS00y
	 oDbj+HI5z0oTBlCRVajUAobYkvRLuY3bt5NWTEWEIqDE1tmdAf9slGM9ar/W3ibLkfB2L
	 qZmmxTMAH+E2SjEmxU60eDdf2NSPPW25kJGzQWS2KSV+wREclPZyfGMLJr8/jjBAtkyDN
	 WSs04kFsyLIH4jxHMDGSeRDGv7b20Y8oz3vw62JcuW7J9pP19nNEnnBkz0L5gimfv0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728482;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LgPFH2WaFVr7fOulZJXyXI+KPi3wUlB/PHGlXjUgDcM=;
	b=hxDZeo+sJrVhSZasotZ2ZoxnaGCdAZRkEpz9D9XnWAgquZPEStT6qnf4KzFp/nkq0OEw
	 yEUJ1HbSkAI3pz9h5vYfaLelwBnDpKiMfGQPZZXI7or1UyVpkj3IPA2WExp7ecXsyDWH2
	 vAiYC0zu2CiL0i5teA+iNDSHVzpV9ElM90FZDquMfWthfGCaheV+aynMuSU+IPS489eHR
	 CPj4lX1dVo77xP9hT1KQ1spJpDUomsvfrqBmeyLdn0lBcDmhCDgEcKsNm1//Nl2TzCSou
	 22dpj8qTzuOUeyu6acZ/97dp2yIp8iw+yV19XyJ5mcXcblg0ReFKkbwIgHXhHk4hIAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AmBXTTBO;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75D1E606A330
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 11:14:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75D1E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AmBXTTBO
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f0414c1062so26176145ad.2
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 03:14:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728482; x=1797333282; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LgPFH2WaFVr7fOulZJXyXI+KPi3wUlB/PHGlXjUgDcM=;
        b=AmBXTTBOfNb1/BvMZplgU5TEWj1jHc6f7JZMfGHh86Yu9J1WqHkbmsqqi1WUE0e9QS
         f3pHIFH2nCKvpj1LlAcofuhccapfoKNtkIgcM2tCBRDO/lm0ON19SdueI4IaABifsJi5
         tW9Xw4srxi6EjhrbxBZ8hYdCEP1GejS+a7+/2DAd2pNpP/S1cnBrgGzqOosaHZR5SH9C
         TD+5dRUMVFUlGaX/N6gm1iTAKUa4EZ218NWyBONNF73SH9M/g85A1MQ5KT91xiNUbUIO
         /Q1jTKF4ATh/5JT0xglgomXZ/CmtXIadE++rgMtSZYmN4opuNqXmHXfBjRgxV9qgLBhj
         5A4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728482; x=1797333282;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LgPFH2WaFVr7fOulZJXyXI+KPi3wUlB/PHGlXjUgDcM=;
        b=0JHp8gGsqOPzdbwFKKviA3LG26K8M62jS+UbALH3jX3BGUATGql7Kyu5bBq1bT5rj/
         DSPlOa6/YVrcDnipfX3IqDxgj1ADrMNkau+0InOPJV7M+kmVIc0lXnN2Plat2MRtsEr5
         Wa4st0eyh2lA7oqYoaOK3k+UlnP06SQiaNF3r1CzZ41lSjWUw04Ng0T9MBMgbtjf1id7
         UQtvKZdYKeOH+BbIUJ+62D9+oNIq56W0jGIkHMwJ/WnYz8Al/aNQ7rHwk5G1vgD61e46
         OS56vRkUKsLRaW7VUVXxz3PGRICew7usR7CO0lMy1D0kHJQw0cT2SLtM0yQ7hkLHpWeS
         6G7A==
X-Forwarded-Encrypted: i=1; AL+hErHhjEGAWyg5CWT7tmp3tcdLciaRHiKzf/EmJCKAND7VNm34+nehF0vGVOebZ+ilDfaeXuleNEfyIwdFjw==@vger.kernel.org
X-Gm-Message-State: AB4q+uE2yON9h1aehCDUFoMha4o54tnx3hZg8NbKsdiBJu+u/3rp56Go
	wt5wMXxjjE9Hj2//sHJ7CeHrTDiL8HD16QYXcKK+Pkw2cZEsE0j0oTit
X-Gm-Gg: AZFdTZe0TNKpVlgJxLxIa5tKkLP+7nLGSZchr8R6YD1qh7RA8dhn/Ppz+SbfRdJW96z
	5SS+vcrjxeZSMlv2JpRTnYNPVt7w/3Z73g22mC5CyMDniq7ht8LWZSBGXBrUoJc0P4lv4LVX8+0
	bgrAKREiC4AvuXQGzl5UkFvDRHFvbN/5krfOrI+HQgBjnMu2mPowlvliZkIC9ohLKpALcVamRJ3
	SHiSVRQCZvnJvlfUf13Q0t2+7Eg3UTU6Tae5ZEgVqt57f+6w6ojnroST75ZpINiJmcPnjWe7tIg
	ExsG8ohj0MnMsmTEUvmCwZox/BYihuqgAh+FvzXm6DbTAeoQCRgKFe9wWJO+TjJBXDLC41dSzIG
	9d9Nrio5o0rB+S0OWnM2OsVaAno2gi7kEzVUC8rm5YeJJfxp7J+JSnE0ZoEJtEj8oRflZtCBkp1
	/OYsaQQKr0SNP1BH464pg4seN84jeW/8RGzSKptWjBIB4ZP7YfVx0i2SScr9kLXb3AKJVJZombp
	jHgGN6bBiYBOtAKwF5PuILGUxMLvWWVbW/SO50v/l7HKtyrixrKSSy/sqacw4smkxtcmRXJ8kzs
	4eGnUR4Aq6rCDLsAu+Rnm0fJ3yst28povRA5b4f9hEloY81RfcJfZcGgmu3WCZOoK2/Sbue60zT
	wS26dCqyduaRm/RRTJ8U+SiUuZF6QR70JNzrUL672qo0N
X-Received: by 2002:a17:902:e546:b0:2ea:19bc:2fe2 with SMTP id d9443c01a7336-2f1ba00a4b6mr134916655ad.10.1796728481803;
        Tue, 08 Dec 2026 03:14:41 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f3d10f2770sm28326125ad.59.2026.12.08.03.14.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:14:41 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
	Syed Saba Kareem <syed.sabakareem@amd.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	wangdicheng <wangdicheng@kylinos.cn>,
	Chris Bainbridge <chris.bainbridge@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v3 04/10] ASoC: amd: raven: Preserve probe error codes
Date: Tue,  8 Dec 2026 18:14:03 +0700
Message-ID: <20261208111409.59054-5-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208111409.59054-1-phucduc.bui@gmail.com>
References: <20261208111409.59054-1-phucduc.bui@gmail.com>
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

Return the original error codes from devm_request_irq() and
devm_snd_soc_register_component() instead of converting them
to -ENODEV.

Remove the redundant error messages.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/amd/raven/acp3x-pcm-dma.c | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/sound/soc/amd/raven/acp3x-pcm-dma.c b/sound/soc/amd/raven/acp3x-pcm-dma.c
index b397559143bc..65a0022fbca7 100644
--- a/sound/soc/amd/raven/acp3x-pcm-dma.c
+++ b/sound/soc/amd/raven/acp3x-pcm-dma.c
@@ -420,16 +420,13 @@ static int acp3x_audio_probe(struct platform_device *pdev)
 	status = devm_snd_soc_register_component(&pdev->dev,
 						 &acp3x_i2s_component,
 						 NULL, 0);
-	if (status) {
-		dev_err(&pdev->dev, "Fail to register acp i2s component\n");
-		return -ENODEV;
-	}
+	if (status)
+		return status;
+
 	status = devm_request_irq(&pdev->dev, adata->i2s_irq, i2s_irq_handler,
 				  irqflags, "ACP3x_I2S_IRQ", adata);
-	if (status) {
-		dev_err(&pdev->dev, "ACP3x I2S IRQ request failed\n");
-		return -ENODEV;
-	}
+	if (status)
+		return status;
 
 	rv_writel(1, adata->acp3x_base + mmACP_EXTERNAL_INTR_ENB);
 
-- 
2.43.0

