Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728370;
	b=D8Lb0Y37Y2ZF9pQ+BqMZTPIH7PSU7cVTWi5H9a5tWUKPubDZ+q0IyvR/JkOdJWzfPqCw
	 3K/bzOYLDFrohdoiwkMnc3h7/cLZ9kVrgx7w1o6tO06NJdVKm4DXYd7DqdOm1bl8W8zy3
	 /Y0j7Ijkety/+XJjPZ+BatMDZZAXQFTazCmiL4zNw1YLIXF2sSBY3KWTcPAOKs1PrtFmq
	 k/n+GYiLKEDljDZJfDu9NcTLseDpUneA6OdxU7ez0bNG5VQyncXKSGBy+Fasdq7t2H/m0
	 oA4aZ/02nnWPeAC7X7wv9Q5IAylJ70cNIgbJA/hv90hnThGJomCVraSnqGMTqLJUyPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QtKLP8VYddJXCfXccwb17la0I3gYhBtp7cvEeQy9X8E=;
	b=EIxJmxf6mpH9SIh9HKobPoARec69UJvfCuPaHbdGa5ul/9Cp0nYUd8ejWVsS4nbWPemj
	 EEPS6ekCWp2rFXa/ZqlbupK6jgMtwTCQqUy2G3MYqewvHjD/9oujHiRDI5etuVXuVl7qh
	 HTfu/ScKZpbOjTSo5PyviCZRN03TweJnTQuywAnrwFzcJRMw5VBOOGG6xd4Sc9A1TGxsY
	 YUarezxb7pL8d2Gv2lrO1p5GPaUvCYauTahCCeyCyJOAphwGi4dMM+uf8GxHZG6SYPQ6C
	 jYE5NYSdXTYg0OpERnaytu3PG17u05T/0uRUZy+pj/ilZhB+tgHInvQpfQoa9xbKCLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VSi8IlLW;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51BE9606A33C
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 11:12:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51BE9606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VSi8IlLW
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b83df6b9baso622558a91.3
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 03:12:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728369; x=1797333169; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QtKLP8VYddJXCfXccwb17la0I3gYhBtp7cvEeQy9X8E=;
        b=VSi8IlLWfAmLjZ9OWrlsrroU16ENM+OfjC6+gXiY42jDiwCX42+oFH1uwU320OOmxU
         ZhqtkEyw8wIWo0lUpC3YVty2M2TzYYjWHM+ylSwzOreNbhbnFOP+qkLVelQFcOWXycBg
         ItLj2YHoBDP72QimxVG7TPmwCk/PSECODQgjRTuCiwR0ewjSZ319XO024i/44wGS2dYO
         Sayez5Xr+hzejyuL/REc9E8HITNY4kU9GsYJ1VGKaH9n4oMehLjNA13te/dWDWKEchYc
         z65Y8R705i7m12w1+8+tjxWS7h8z6oYkZIQyp0ehqXmncqU0isO05H9k0RpNho2yCIdN
         wgqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728369; x=1797333169;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QtKLP8VYddJXCfXccwb17la0I3gYhBtp7cvEeQy9X8E=;
        b=Q8gQzsmHX/51XMlvkFONBdPHCq8ggzKYBRO/5SQ5NJH6aMB3+nfLonnPMLRGGaIhvZ
         UOnSIzBtV6ExsBDVw3StDaYzvm9ITU6x1ueUH0jRX9el6vUPTLXFHr85UojfImaWLUTi
         hvkiL+Zp48QpgY8z0fNH2Hy91o1tfDz3fHJ6AJRWyKm0gtEdVSzT1RPSbz/cZJu0bvLC
         qBcRXbf7aIQ8GW6AlE+hCe+4JhfvcGy3dNwnfhaUXO3ftl5ClOA99Nb2UUhd//lm5wO7
         k56DHu5vSsMxC8D6o2cAoKg3ECRRkwN++Hu7aeDepM6UzBIiOcfgbMal8bu3xEKscIEX
         wSCg==
X-Forwarded-Encrypted: i=1; AL+hErE2qeYlNJHX57sPwWbI+ek6BToP5TobcZoOZelqVr9xV6B4s6QvbQZTPyQJvXlZNJyAq53zOQDsN1hOZg==@vger.kernel.org
X-Gm-Message-State: AB4q+uH/RRZhuG2pPebvC6fqGmIPxwPmrv3BbGRmXF37cFLWewi2uFPJ
	TOIf7Xfc0Tfx8uGIXNMDMwqn5LpTTovyZvYH2rWCSqGdwECN+ADs9IjJ
X-Gm-Gg: AZFdTZf/aVU/RCpLM3wVpgzJx35QWecaS9hzENeeTqN8Gi9fw8toUwsWCOvSWXo4PXE
	c6NYr8LaaPP9j63v+FuJgI4JJz00bjG8tRSNOvzrbvUfL8/O45b+UWqMEQ14KHds3Ex4vRKr8Wp
	+ys0oLpJKl8fNySs5iOMDcVv7nuWFxfeHdebBqJuzs5Uygt3YnQfBFHl9rlL/0a0AZ2SSKattZr
	iQLEP/Qj8ZbzC9DXqJwi1TlZ3Uf+v4OpkO6krqNofpTN6v+2T7svS63AQsRijr+KLyfwZrMGCrS
	k5djBf/6SfsNX05UUMTtkqu93QUuaqUg3UqwD3fWQa3bwzJW6JoMQs37rk0yBqGymC1v1tEs7EM
	2U2oNof+eNywIIDShq5Ddv+v3h3oqYCuVhH25FY9ahiGobZqe6Ds3YC/cPGsMF1gozwhz92ncp0
	EZxtkDqeiKfYofzAfdylRZSgz9eK5js7JhlnImMnJ/oX7zyVlZX2P3vFafIBZ0/drbbiOYjhQhs
	GRb79aNPLLSJdX3njhi5dGgUX+mQ9VL648v4wqTIuDXSxq1Jj8nzZzJlMMAD5XnX7EHcPsghaSJ
	NCQpXOWgAZUygkIO5sXeno8QeEQ1SNsgZNlygrsJlKBYXSEON545L0PKUj6DmQUPLWeEjC2bfeI
	cKMIuPtszzJxdYSVm/EI2oYleBVJpAaY2QxebKTJV4MEm
X-Received: by 2002:a17:90b:57e5:b0:3b3:b0f4:1bed with SMTP id 98e67ed59e1d1-3b5e061c0d8mr11803434a91.19.1796728369521;
        Tue, 08 Dec 2026 03:12:49 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd8c7c8sm3845968a91.6.2026.12.08.03.12.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:12:49 -0800 (PST)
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
Subject: [PATCH v2 6/6] ASoC: fsl_micfil: Check regmap_read() return value in IRQ handlers
Date: Tue,  8 Dec 2026 18:12:08 +0700
Message-ID: <20261208111208.58926-7-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208111208.58926-1-phucduc.bui@gmail.com>
References: <20261208111208.58926-1-phucduc.bui@gmail.com>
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

Fixes: 29dbfeecab85 ("ASoC: fsl_micfil: Add Hardware Voice Activity Detector support")
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes since v1:
 - Updated the Fixes tags based on Sashiko's review.
 - Checked all volatile register reads in interrupt handlers.

 sound/soc/fsl/fsl_micfil.c | 21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/sound/soc/fsl/fsl_micfil.c b/sound/soc/fsl/fsl_micfil.c
index 972ddf3a81a6..6fc3e537e361 100644
--- a/sound/soc/fsl/fsl_micfil.c
+++ b/sound/soc/fsl/fsl_micfil.c
@@ -1365,9 +1365,11 @@ static irqreturn_t micfil_isr(int irq, void *devid)
 	bool dma_enabled;
 	int i;
 
-	regmap_read(micfil->regmap, REG_MICFIL_STAT, &stat_reg);
+	if (regmap_read(micfil->regmap, REG_MICFIL_STAT, &stat_reg))
+		return IRQ_NONE;
 	regmap_read(micfil->regmap, REG_MICFIL_CTRL1, &ctrl1_reg);
-	regmap_read(micfil->regmap, REG_MICFIL_FIFO_STAT, &fifo_stat_reg);
+	if (regmap_read(micfil->regmap, REG_MICFIL_FIFO_STAT, &fifo_stat_reg))
+		return IRQ_NONE;
 
 	dma_enabled = FIELD_GET(MICFIL_CTRL1_DISEL, ctrl1_reg) == MICFIL_CTRL1_DISEL_DMA;
 
@@ -1409,7 +1411,8 @@ static irqreturn_t micfil_err_isr(int irq, void *devid)
 	u32 out_stat_reg;
 	u32 stat_reg;
 
-	regmap_read(micfil->regmap, REG_MICFIL_STAT, &stat_reg);
+	if (regmap_read(micfil->regmap, REG_MICFIL_STAT, &stat_reg))
+		return IRQ_NONE;
 
 	if (stat_reg & MICFIL_STAT_BSY_FIL)
 		dev_dbg(&pdev->dev, "isr: Decimation Filter is running\n");
@@ -1423,11 +1426,13 @@ static irqreturn_t micfil_err_isr(int irq, void *devid)
 				  MICFIL_STAT_LOWFREQF, MICFIL_STAT_LOWFREQF);
 	}
 
-	regmap_read(micfil->regmap, REG_MICFIL_FIFO_STAT, &fifo_stat_reg);
+	if (regmap_read(micfil->regmap, REG_MICFIL_FIFO_STAT, &fifo_stat_reg))
+		return IRQ_NONE;
 	regmap_write_bits(micfil->regmap, REG_MICFIL_FIFO_STAT,
 			  fifo_stat_reg, fifo_stat_reg);
 
-	regmap_read(micfil->regmap, REG_MICFIL_OUT_STAT, &out_stat_reg);
+	if (regmap_read(micfil->regmap, REG_MICFIL_OUT_STAT, &out_stat_reg))
+		return IRQ_NONE;
 	regmap_write_bits(micfil->regmap, REG_MICFIL_OUT_STAT,
 			  out_stat_reg, out_stat_reg);
 
@@ -1461,7 +1466,8 @@ static irqreturn_t hwvad_isr(int irq, void *devid)
 	u32 vad0_reg;
 	int ret;
 
-	regmap_read(micfil->regmap, REG_MICFIL_VAD0_STAT, &vad0_reg);
+	if (regmap_read(micfil->regmap, REG_MICFIL_VAD0_STAT, &vad0_reg))
+		return IRQ_NONE;
 
 	/*
 	 * The only difference between MICFIL_VAD0_STAT_EF and
@@ -1491,7 +1497,8 @@ static irqreturn_t hwvad_err_isr(int irq, void *devid)
 	struct device *dev = &micfil->pdev->dev;
 	u32 vad0_reg;
 
-	regmap_read(micfil->regmap, REG_MICFIL_VAD0_STAT, &vad0_reg);
+	if (regmap_read(micfil->regmap, REG_MICFIL_VAD0_STAT, &vad0_reg))
+		return IRQ_NONE;
 
 	if (vad0_reg & MICFIL_VAD0_STAT_INSATF)
 		dev_dbg(dev, "voice activity input overflow/underflow detected\n");
-- 
2.43.0

