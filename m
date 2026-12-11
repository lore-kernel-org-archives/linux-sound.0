Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989624;
	b=13Qaw//hn7kT8OdyOAFTRaIhEFinaMWtV2izcB9jBGt8t+kgX0K0N3dj5OTtA29n0Fxu
	 IisvEOxSLnhFU3PRNDTrcn3ScfuHINoMv6Dz18y2lQ+uyt6A0JVNG1DVW4q9CtjKykviC
	 zZIK7mrde7jriP5mPDhXueL5kYOZl6igtsDQmnpwHoEPfF1iNuPunmRD2t4r2DfndjxOm
	 dwf1lsL3WHQRhJJ7ZlXAF352Hh7lpQWXsfNS/sn6Lrjz4ZGHvH1l79DOIxKZSCs1ogqda
	 BMMkAtxtr37AILH3kkoc7o/v/7t9bmbObNPgLbmly0gbMLN+pLQgaM4xePH90I2DyKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989624;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KY7vAoLvWwkpmyJMQ8ILCPjyD16v8gwwPZOs6flUA3c=;
	b=mS1ZtP5IAVaxZhAMcAueps5vJxy0oT6ck1kbdHFbAgdQYOeJIPug2cMp6qpTCUpPfwLV
	 VlhCsoFfJhCJSaXeOnZ0ch0MT64388PX0pxWpHX1VPIWWZzuDMf4HHk7cEs4E6uvNQyia
	 yy0elGdCH5zU9Q9qAp80nfWX3E2/Gy7Z/bWV/oVU1vlrUwKIHtb+RgP+9XMnzKzCef+Ms
	 wyVoFZ6IJLIsvsxK2ERiVqzYg9k+EWM9Q4DO27NrVYYBBkzaAo337e91doXHV2HU7ZWPl
	 W94EIHHQ00nGh5FPPzzpclkntwh+I7fw31llWnCEwi2BOl4VjcmulOe4+VWSvGciOfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tE1Swf+V;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11BB1606A335
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 11:47:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11BB1606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tE1Swf+V
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f04bea9a93so6610945ad.3
        for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 03:47:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796989623; x=1797594423; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KY7vAoLvWwkpmyJMQ8ILCPjyD16v8gwwPZOs6flUA3c=;
        b=tE1Swf+V4coRbPQEdm10AnbX7kfC2Tu0Yajtlzq8BGH/x1g2Bz7TgoVvmO2nU14m58
         vLUpB2yzYnn80GJh2Lc9qTmNrqrsH3gebr6YgNdi8T+oUeZHpoLYBb+Bd0g1xtqu3/HW
         ZUP7+t2ZiNn0+2sbNl79rROeUXPv4eEp7i8casqaGlQz94MwZYy7kZ1oQehAIEsAesAH
         oBDiUj1je7aL+AENk4yRkRibhAuAR5Gt+W1Jh5ChPKNCb2i2MC5N3OzcDAv2rx4B3iXe
         haqzsc5aAjBQCHZ7G2OgaFxtg87hIfW53eMJyVbwxGXfnZVyGdQ4/FC2TmxAeT8141TP
         l/pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796989623; x=1797594423;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KY7vAoLvWwkpmyJMQ8ILCPjyD16v8gwwPZOs6flUA3c=;
        b=sUVjiRsBVKmgLYZhdQbQYwRGQBWLzW7iDsPwzQb4+XREz+y4R/UN3UOTyltmwVSInF
         4gqGVnFXU1SgVj5Hzg5RD9XVOe3WTot8y9p8Mz5NTvYzMIqN95o4J9rTBgCgRYgdbOuk
         CJ5Q4ukCky6OkBcUxaDi0ixuq29sPxX27iHDaEaCEz02TtPfiwjLtzb0U4XX0YJ0sgWR
         1KL2ThrpnXlch0IzZGmdJsqODqkPhY0O2mugEJiT+fyJ5M5Rxd9UJkmFSEUdj+sjTgNs
         BSqO6FVRkRtNvirRtdhKUTf0ymUJmD44/WPQkBObinqmKZ3LgpQ21OctgljoQdvIIwZP
         cfGQ==
X-Forwarded-Encrypted: i=1; AL+hErHuAs9v4D1copQbkGyZoMd75mKsBuMeOukZbp4DeryN2JowVbBP7DxWRuyqS0snVBfuQGLxiHcrojSt5w==@vger.kernel.org
X-Gm-Message-State: AB4q+uGtQF8vK+DX6kfnqQ0CseF5DOJzPgKsKDDNRUT/7Mq6Zk/+pmdo
	SGkC3VHDWp28iQ2c7pUiSoAz9IBEY/NuDLAGjZXr+GmQgaHAOWtbmoMa
X-Gm-Gg: AZFdTZfWdRApYKYnylHpC3LRrXjFaHg4JsNb27dvIC9Ajqdfi+3gRTzr514avgS6j/N
	1vz0hCBh7Lisg798NcEdyJme2vvjAMjw5u4/SJ6prkFNgwWie1c/SpmFJ3/QlBQGluaxWtYFwIX
	9WrZeYyVMp9rWCDlRSiPR5YkMansRejOSO5S0k3RBed0bWjDFyD/oTTu4Jz2CVn2Jyav9mrpn9w
	WmHjr1yLPXUz3RtbI2AemzUZedzTAZWsEntDMkzslsVQYJVpDHq0qQ7lWQxkfMv8J107sk4Y292
	THR10U7Pzd8Q9C1sTJuoeRDnx6r6NTZr46wv0eQ9guNwRZ23DoWTiKnjehj5EJ9tA+dH13mRx9k
	/HR+8dfLiPsmTkWtj+U1eJCFJICnxvUH+slmhFNlwfeXGbRZMVROqOOkKdFPG0eWnL/6iSQnB2L
	I+w2rjJUvGx2EJjo/lTUcj0IkVdE8QHsRLDfZFFqJ6Qem5zCbWq5ZkdGWvhm0WK+PNo4qrrJeC5
	Ysr9x+6anW2fkBORNHwY3w1+9Rbcc02tRVdkAtB6lTKsBlNet+rv4C5zMPGxQcab6EYJg0gKK9g
	T81s5eEiOS0yAQXBx3L8ip+1nBOWENj72Td7ZZE7CcT/TSDuRt7o40GIU67OlY5uoF3U6dFoxPw
	UhjJpEq+adNv924C0FaZ9576RrTYBUvsyj3HAEn4LZ2Y61AvyAZRlr0xpTR7UiiLbvA==
X-Received: by 2002:a17:903:2c9:b0:2ef:e28e:8f15 with SMTP id d9443c01a7336-2f47ba0d0f0mr25727975ad.53.1796989623369;
        Fri, 11 Dec 2026 03:47:03 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d97710fsm16234885ad.20.2026.12.11.03.46.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:47:03 -0800 (PST)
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
Subject: [PATCH v4 5/5] ASoC: fsl_micfil: Hold a runtime PM reference in IRQ handlers
Date: Fri, 11 Dec 2026 18:46:02 +0700
Message-ID: <20261211114602.787526-6-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211114602.787526-1-phucduc.bui@gmail.com>
References: <20261211114602.787526-1-phucduc.bui@gmail.com>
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
Changes since v3:
 - Fix the condition used to check the return value of 
   pm_runtime_get_if_active().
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
index f70b82794b4e..ec6a6a0448fb 100644
--- a/sound/soc/fsl/fsl_micfil.c
+++ b/sound/soc/fsl/fsl_micfil.c
@@ -1364,6 +1364,11 @@ static irqreturn_t micfil_isr(int irq, void *devid)
 	u32 ctrl1_reg;
 	bool dma_enabled;
 	int i;
+	int pm_ret;
+
+	pm_ret = pm_runtime_get_if_active(&pdev->dev);
+	if (IS_ENABLED(CONFIG_PM) && pm_ret <= 0)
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
+	if (IS_ENABLED(CONFIG_PM) && pm_ret <= 0)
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
+	if (IS_ENABLED(CONFIG_PM) && pm_ret <= 0)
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
+	if (IS_ENABLED(CONFIG_PM) && pm_ret <= 0)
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

