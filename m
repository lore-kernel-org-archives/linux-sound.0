Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823582;
	b=cdbTDJcdCZ89rhAByv1YvdkqfGSifDChGWHHVynZAMoicCtGiN14rkkcpUdbpPu16wNj
	 YVcyuHb/4LnVWcSicbLgZ4BWsUBix1P8GS702WTmAZND2I7nf257BTjrO3Ge45zomaa/b
	 w3h+FIHbyXtTfq6bzHhBZbfecuWJjL1LFkAY/plRqZwtIR58snRVNQw1VrL8UGFjVPE/j
	 MJmsMLh4URwRa2Xc7VHO+J/yyKaJYyVUov+3nhgYAFkePia2wgdq/EXg3My4eeTR8RxbN
	 7E2KWB4a0FhIWAKQOTavHjFnCV4tZ2AfdE1mHOV0xLHlLdvhcJS/kM2OECxdGJf7L8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823582;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qBKsVvIvuddL3oejXFi1mgoQaC3HyTUvw8sjk5Dq1G0=;
	b=RryQv1Qr8f5Vz+rsVd7IQZQLWmi31kvPy/sNECIAydD+u92eVIwL8vamiV5LANFxiv/K
	 tuiEkyaw09mNnuBN55AfWg9C0UBX1iE/fUeHP1FoAwoB6BWDN1/RT+CciCmjdEfeSTWUn
	 0974/3Hk9nFjjbhFlpmaprteKyT0P0HDtgCpNJ8Hb/64v5qtNBuIoDTkHegS1c6CNT6/3
	 cB0jCf27BdoeaPSzU8WXqlf6DYCXPkPQfkmceA/26xNWsRI+/NoO+wYYdPujazfAXV1xl
	 SJfYph3PaIFZK1KE0Pzn7/PA/Qvig/jv6UFlW4ARwSzbx8cocCnIzeaWXRU/HMHMKRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ktBaikeN;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8851D606A32D
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 13:39:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8851D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ktBaikeN
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-3874cf36e63so1420927eec.0
        for <linux-sound@vger.kernel.org>; Wed, 09 Dec 2026 05:39:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823582; x=1797428382; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qBKsVvIvuddL3oejXFi1mgoQaC3HyTUvw8sjk5Dq1G0=;
        b=ktBaikeNBxL5IoG4R01zbvLGFkr7mBnTro6wAfv+3BuNXgiMQvun6tVt40HcMuk5J+
         bdRqE/6+JKPgxW0NSn9oJ98Cklwj6i451mRgm3q+Yl3zYSfratY5OnmVq4SE60eCso0Q
         lNGd7MbnNHmN6jfZvEiFtBzGxUq4GyDkfN+/k/67YRUp74O7p+djM8ix1UicxAte96d0
         XpU4T6MUC+/BUDeJDCFiErrql1iKntyxq+zAlSzVJL+Mq3AJkr3rcWq7bJW/OdiS2Z8B
         SEFC5GuA+wZQNpCDKVb4hxySn9bMcp6BZcBT9g4ZyAGWTK8RtNqxOKmXLT/3HpzaNQjs
         vSzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823582; x=1797428382;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qBKsVvIvuddL3oejXFi1mgoQaC3HyTUvw8sjk5Dq1G0=;
        b=SLdFQxgeQg9mC1IBcZx0+OE0ycmpafyhtx/lLSPGqQeNFnfqEXh3UMsEkgf5FP04d/
         aMJnFhKyktzO8M+qBg17uIefIv1HDZB4ugXx3938Qvo3rMRY3mF9ZaQHsGxHSbMCwOIS
         ofwNl0GVRTbIXUoZUCi6LknRMacD9WbeesRmx5wlmAtKq0wIXGPGmDF/NmZBI3v9m+vZ
         0LUg34MXt08SVWeicomgaEjxmfQe3M3kBHc9LVvllnqynWUkIC5joJolJNqy/2R2O0cv
         wYB+zyiG8DK4mWnJnd7MOesYqgQF+VZJNE4i8xyX5hw49310IlW5d+bY3QZ8vHJTHNB/
         vFLg==
X-Forwarded-Encrypted: i=1; AL+hErFQz7C1K8HQPQZQP4RWGGFc3jiMnNmtmfI3xq7NESgep7a0H2BSI0hzMYD/ExnlwybYdLuzK3oapti4qw==@vger.kernel.org
X-Gm-Message-State: AB4q+uES+sFV9uyx48atdyzCCbrzz62kDnnyWG0U8xfWXfck3HqpwP+j
	FuerspXp6PrOC1GS3jtDIDlNJa2VFxQV8fZQp0ZX2Vw3wr5Kcx2PaciK
X-Gm-Gg: AZFdTZfHrkrUSYsgUcjmG0isK7GlixvuPkBg4CIcXjnPN9xWPsDihmo1a2/qt3ctJha
	2c1mgy4Pq8eYqMxx6iq2PhambV+Tmwg5wwBtWkkslYqEAz0JBYcjtzEQaq5er8iSFass42tnEH+
	tSowRBE+R+vjdPLs/aQdlwr4YteEabdcWSs1r2u/2zOkwZgM8z/G81LLNMvPQZmpmaQHgkm/RFE
	J7w6qA/PKHKTwbZyfK2eBYh9DDK2Q5vXHN3nQlXkZHlFn7gEcC6uFCYuepqKIpSuMJDaBU6Cugh
	lu5jTnLAd2Ut6Trz9yCYMWnMNx/z5CUD6h2PRn7TQ9En5y7dP6NL2jxSbIizETCI9r9xgr0x/Oy
	oHJjrguwGvYql/mANIqO1ViRIuVCTfO5ZMV0gT4FhflfJK9oqFO3Bv6nxoXy8twuGdZtogK7Q5K
	wApUihQd2+2GeP8RvULIq+Ev8mnBl7fWfXhKSH8gk64ISdMSGiFjLQn/fYGvAHXLfP4g+712wfT
	5QfLsb7l9T6kk1EMkQOGDdM/T/j9RMt/xgRW8Y+DokbUSwf+5aBAu8PEgr1AG9jDyvOnhu4cnbz
	qyO1Sm+DVorZ0I1MQyECKq0/GXumRYVnsDoPfeYuOaOicCwM5BsAClx12We637k/1HtkLbYYnUB
	S5Y2+YGfblf5e0dqqXjruwBRtiry8wNaTbfVP4kmm1hbCs+7mY1EtKG5Fgh4eOerD7P4/wvWAe9
	5M
X-Received: by 2002:a05:693c:8801:20b0:386:a01f:a36b with SMTP id 5a478bee46e88-389bc3e079bmr2505317eec.35.1796823581341;
        Wed, 09 Dec 2026 05:39:41 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:ac50:3303:1047:e03c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm19051573eec.3.2026.12.09.05.39.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 05:39:41 -0800 (PST)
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
Subject: [PATCH v3 6/6] ASoC: fsl_micfil: Hold a runtime PM reference in IRQ handlers
Date: Wed,  9 Dec 2026 20:38:51 +0700
Message-Id: <20261209133851.1244-7-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
In-Reply-To: <20261209133851.1244-1-phucduc.bui@gmail.com>
References: <20261209133851.1244-1-phucduc.bui@gmail.com>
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

The MICFIL IRQs are shared, so the handlers may run while the device
is runtime suspended, when the regmap is cache-only.

Take a runtime PM reference with pm_runtime_get_if_active() in each
handler and return IRQ_NONE if the device is not active. This also
prevents the device from suspending while a handler is running.

Fixes: 47a70e6fc9a8 ("ASoC: Add MICFIL SoC Digital Audio Interface driver.")
Fixes: cc3ae21f360b ("ASoC: fsl_micfil: Enable micfil error interrupt")
Fixes: 29dbfeecab85 ("ASoC: fsl_micfil: Add Hardware Voice Activity Detector support")
Suggested-by: Mark Brown <broonie@kernel.org>
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
Changes since v2:
 - Hold a runtime PM reference in the IRQ handlers instead of checking
   regmap_read() return values, as suggested by Mark Brown.
 - Updated the Fixes tags based on Sashiko's review.
Changes since v1:
 - Updated the Fixes tags based on Sashiko's review.
 - Checked all volatile register reads in interrupt handlers.

 sound/soc/fsl/fsl_micfil.c | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/sound/soc/fsl/fsl_micfil.c b/sound/soc/fsl/fsl_micfil.c
index 972ddf3a81a6..653aaa1c3be0 100644
--- a/sound/soc/fsl/fsl_micfil.c
+++ b/sound/soc/fsl/fsl_micfil.c
@@ -1364,6 +1364,11 @@ static irqreturn_t micfil_isr(int irq, void *devid)
 	u32 ctrl1_reg;
 	bool dma_enabled;
 	int i;
+	int pm_ret;
+
+	pm_ret = pm_runtime_get_if_active(&pdev->dev);
+	if (!pm_ret)
+		return IRQ_NONE;
 
 	regmap_read(micfil->regmap, REG_MICFIL_STAT, &stat_reg);
 	regmap_read(micfil->regmap, REG_MICFIL_CTRL1, &ctrl1_reg);
@@ -1398,6 +1403,9 @@ static irqreturn_t micfil_isr(int irq, void *devid)
 				i);
 	}
 
+	if (pm_ret > 0)
+		pm_runtime_put(&pdev->dev);
+
 	return IRQ_HANDLED;
 }
 
@@ -1408,6 +1416,11 @@ static irqreturn_t micfil_err_isr(int irq, void *devid)
 	u32 fifo_stat_reg;
 	u32 out_stat_reg;
 	u32 stat_reg;
+	int pm_ret;
+
+	pm_ret = pm_runtime_get_if_active(&pdev->dev);
+	if (!pm_ret)
+		return IRQ_NONE;
 
 	regmap_read(micfil->regmap, REG_MICFIL_STAT, &stat_reg);
 
@@ -1431,6 +1444,9 @@ static irqreturn_t micfil_err_isr(int irq, void *devid)
 	regmap_write_bits(micfil->regmap, REG_MICFIL_OUT_STAT,
 			  out_stat_reg, out_stat_reg);
 
+	if (pm_ret > 0)
+		pm_runtime_put(&pdev->dev);
+
 	return IRQ_HANDLED;
 }
 
@@ -1460,6 +1476,11 @@ static irqreturn_t hwvad_isr(int irq, void *devid)
 	struct device *dev = &micfil->pdev->dev;
 	u32 vad0_reg;
 	int ret;
+	int pm_ret;
+
+	pm_ret = pm_runtime_get_if_active(dev);
+	if (!pm_ret)
+		return IRQ_NONE;
 
 	regmap_read(micfil->regmap, REG_MICFIL_VAD0_STAT, &vad0_reg);
 
@@ -1482,6 +1503,9 @@ static irqreturn_t hwvad_isr(int irq, void *devid)
 	if (ret)
 		dev_err(dev, "Failed to disable hwvad\n");
 
+	if (pm_ret > 0)
+		pm_runtime_put(dev);
+
 	return IRQ_WAKE_THREAD;
 }
 
@@ -1490,12 +1514,20 @@ static irqreturn_t hwvad_err_isr(int irq, void *devid)
 	struct fsl_micfil *micfil = (struct fsl_micfil *)devid;
 	struct device *dev = &micfil->pdev->dev;
 	u32 vad0_reg;
+	int pm_ret;
+
+	pm_ret = pm_runtime_get_if_active(dev);
+	if (!pm_ret)
+		return IRQ_NONE;
 
 	regmap_read(micfil->regmap, REG_MICFIL_VAD0_STAT, &vad0_reg);
 
 	if (vad0_reg & MICFIL_VAD0_STAT_INSATF)
 		dev_dbg(dev, "voice activity input overflow/underflow detected\n");
 
+	if (pm_ret > 0)
+		pm_runtime_put(dev);
+
 	return IRQ_HANDLED;
 }
 
-- 
2.43.0

