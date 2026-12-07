Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643752;
	b=eUqzheqaiHiZWa/2Yg1Sxi8+Ew8QklvUTCW5SNSAVXHdmE4o3MVZs3feVenWtbaWIHRN
	 26dezzYq8rrzI7RqZODBAuxVPFIg8vDt0atBkUZby4RVKhPh+vsTqM1uZ27vfe4j3Qtd8
	 0jblyL/0fSnB4DmrXZGwuPWi/ynY4uGhciPJpzyGuGtkPvzdBdRsNMa3kAX6XXHO7NHfX
	 sfrt09YwLk/bBQvoxSFVvtGK29iD3bOQ1tKDOpFYL6eHa/HsbEp903DSaAQBS5F7uJm7/
	 26c2QDBl2B6bMylnlTIAQZd3b/WI+hgn2M/KK0gkzlpT4UWW/eLpKx62LGaGw3rDFlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UvDGqo5MvA5D7X+Onny4KEd1gN0LNp1gli5AaiP7nSU=;
	b=KyTfWQi7aJ8svDEF43norsebUi0EfPjW2SLeIOIHvvMrlrO1IqwDrHedMLdQS5IATVnn
	 KuyursF6GXjnv0+YX6JBvdWmHmErOyUnkyFMyhEwWOLZBmoson32GlRDe7mHZ2pajTyx3
	 87dD+x58R4akguNyutOOiCxVMWQvOPgTH047BxsomHXlsanzYt57v9CaZv6dLlAkkx30v
	 GUyOUfyvRYjFl6/iCgc4cu8Ui3p79BUn6po0/9OPxcJ9KTei4N77rPNeCMqPfA4PxtMaA
	 r/84d+a2m11SRyBHZb+ZpFVZdfTQPVNAuUePCeWv4JtXBS6gwbfJWvdz2dqHoZz+zXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lZ5D4AZ8;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B2F4606A31D
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 11:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B2F4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lZ5D4AZ8
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f0918f9e6cso12792535ad.1
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 03:42:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796643751; x=1797248551; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UvDGqo5MvA5D7X+Onny4KEd1gN0LNp1gli5AaiP7nSU=;
        b=lZ5D4AZ8x0fLVgn1lfoKGgtU3x+TsZ7xDPyGP4D3IfyXyN6/kF1IqdRptoCVtEXRP4
         NVp0lY5TB0vTB9OOQ6PNtYom33Ea3BfaSjhY1RF2iV09PvCr+1Vpm8h9gTupeDo53Mfl
         63UGW9NfyIjdTOZzDaLIz9ahGO4hhSzYw39Mw+Ct9oHDVZNJPsc3zJNf9NdfdiltLfYv
         fiNw2eIWawectTTsxiA9vRjfl+g4enD10eqXRJFTPeroluVQsYCj0cEsb1UhRwWUlwnN
         dk//8fQesIKgXUMsoK0Ufm1yG0fOlkwbrJQIp+X0sz60nallhd1tq2ZKr8WMcjTTF7tu
         OhgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643751; x=1797248551;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UvDGqo5MvA5D7X+Onny4KEd1gN0LNp1gli5AaiP7nSU=;
        b=RLDAbhJc1yGw83+HwcY2LXDQnm7wodgNhX7vEaqzppr4kCwoG67JhSyJ7UOEmd3Y+u
         gEntTYiyVISV3KQgB50aWsWmxuMmvxJz5PuSTcsGbZtUkhfgLVabHSPuE2XMLX5pmyDz
         0mBWnbmpFIbb+2L16k7f63PpxbFbWYXYKodx1UMdF3n1/8DXcjuFq3mAW247bYnsfbXP
         r22O5H5yCBlI35hnL9x/PwoUEC4wgjkY2EkxVUfFwmbUFFmi1DCwCCbEtCigeonAM+Hy
         0j+6mN7dN7sKXMzL3PzscM+fIxB+w1yCfKeDcRtM3J/z4JmBOIqmBYs5tt2+eZIL84RW
         L6Ow==
X-Forwarded-Encrypted: i=1; AL+hErFqLx/pC7SCAf8yyQsPvefNbfMgFzPyqCJnKqy7gue8vruTs7feBVF9352f/+0N/MiCAu+Cu0YG0W4R4g==@vger.kernel.org
X-Gm-Message-State: AB4q+uGfBR5/RuessYsbEvpNM+W47Ogxe7sJGEzNnD/y9uBH4y/pPDWE
	mQHBG92H3c2pL7yFKCtM9nlzCAJOVpDFXtwXekIs4sUxznSPO2LRQeHm
X-Gm-Gg: AZFdTZfiC7DvPfaoZMvfnA7+5+ERq8goENApo6MogGhOoRIPEUA4zam06oWwDQPky8H
	lnozAuP9KJXO9RxGKGCW+UQiB8IzWdIeRTosZ5IIDB7PcuaPUEzPIAbC93XJrKI1qQUCw7pMEGJ
	hGBXA8YpAc7DGHfCKMs6H594+8I6NcCjdyxOstLp40zwnY8weNY5cYJVKFOTNG/2AU2BJ4iG8nI
	WvGFYItiZQjdq7ZAGEQJxiTGheSW/Zc3uiM6fC6eMcUB7gWLiQwnhyaHWlJWITloiPGjHIc9HU4
	myVNKO+bGD2CWvT802Vssq3vI0JSo5qk2r+Ssa4hoUXjZO2wFbaHx+cSmq2pjgS28Dm3BTs4WNz
	kpPayoFNU3GxdqQmb1InScXFNrB3xkdIR9VHoPDyPHzucZc29zqWVpUTBUmqs8DJYeA7YrIjMdx
	q4Eg/ywU4FCap1Qq0s25AqirvwC2B8sTg88LZTuVZNEXG148hYzAODv9KSXRl2Hr/P9Y6H0IEM7
	nwy9+b470pRwLYr92qgY9pKA77Tf+cdZ093gkL7b0XKlK5JmFq8gz3F0nCq+UgHYQtEeSSt7Vx4
	aHhoyfwmKLdVOYdBTq2FPJoDPeZvOd1QPmrzbZfaSIfukwIlU6Al1gEHuNverCnn9o+xpNPIoN4
	M+zsKIGJ3BA94MX2oOsgmE62dSE+Dj2RlONR9A2aB4thDbQ==
X-Received: by 2002:a17:903:3887:b0:2f0:8c3f:b59d with SMTP id d9443c01a7336-2f1ba19ef96mr89018595ad.62.1796643751524;
        Mon, 07 Dec 2026 03:42:31 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784da61sm48491605ad.1.2026.12.07.03.42.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:42:31 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Shengjiu Wang <shengjiu.wang@nxp.com>,
	Xiubo Li <Xiubo.Lee@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Shengjiu Wang <shengjiu.wang@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Nicolin Chen <nicoleotsuka@gmail.com>,
	Viorel Suman <viorel.suman@nxp.com>,
	Chancel Liu <chancel.liu@nxp.com>,
	linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 6/6] ASoC: fsl_micfil: Check regmap_read() return value in IRQ handlers
Date: Mon,  7 Dec 2026 18:41:43 +0700
Message-ID: <20261207114143.491580-7-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207114143.491580-1-phucduc.bui@gmail.com>
References: <20261207114143.491580-1-phucduc.bui@gmail.com>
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

The IRQs are shared, so the MICFIL interrupt handlers may run
while the device is runtime suspended. The regmap is then in
cache-only mode, so regmap_read() may fail and the status
register values are used uninitialized.

Check the return value of regmap_read() and return IRQ_NONE
on failure.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/fsl/fsl_micfil.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/sound/soc/fsl/fsl_micfil.c b/sound/soc/fsl/fsl_micfil.c
index 972ddf3a81a6..d1e7906df882 100644
--- a/sound/soc/fsl/fsl_micfil.c
+++ b/sound/soc/fsl/fsl_micfil.c
@@ -1365,7 +1365,8 @@ static irqreturn_t micfil_isr(int irq, void *devid)
 	bool dma_enabled;
 	int i;
 
-	regmap_read(micfil->regmap, REG_MICFIL_STAT, &stat_reg);
+	if (regmap_read(micfil->regmap, REG_MICFIL_STAT, &stat_reg))
+		return IRQ_NONE;
 	regmap_read(micfil->regmap, REG_MICFIL_CTRL1, &ctrl1_reg);
 	regmap_read(micfil->regmap, REG_MICFIL_FIFO_STAT, &fifo_stat_reg);
 
@@ -1409,7 +1410,8 @@ static irqreturn_t micfil_err_isr(int irq, void *devid)
 	u32 out_stat_reg;
 	u32 stat_reg;
 
-	regmap_read(micfil->regmap, REG_MICFIL_STAT, &stat_reg);
+	if (regmap_read(micfil->regmap, REG_MICFIL_STAT, &stat_reg))
+		return IRQ_NONE;
 
 	if (stat_reg & MICFIL_STAT_BSY_FIL)
 		dev_dbg(&pdev->dev, "isr: Decimation Filter is running\n");
@@ -1461,7 +1463,8 @@ static irqreturn_t hwvad_isr(int irq, void *devid)
 	u32 vad0_reg;
 	int ret;
 
-	regmap_read(micfil->regmap, REG_MICFIL_VAD0_STAT, &vad0_reg);
+	if (regmap_read(micfil->regmap, REG_MICFIL_VAD0_STAT, &vad0_reg))
+		return IRQ_NONE;
 
 	/*
 	 * The only difference between MICFIL_VAD0_STAT_EF and
-- 
2.43.0

