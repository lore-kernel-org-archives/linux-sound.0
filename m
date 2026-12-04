Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383044;
	b=WSraywcGrgU1c5zXXx/kc54LAsk/1qh8/W1XDSKnnBcJvuk/AVEn0NE08wUhrjfTQ0Sr
	 WIL3jyxfxVqgSn8/qMUj64+CUB/oeSICWypAzc2VY20TZYuwuXGQIgGafIz6BpyjTC0QL
	 Y2U4HAQgnI6xJU0zqQY2/63il53T+O3vRYlKpledd2uGTQ34cSP+0EfOOL7RpLKUZNZY7
	 OYRJv2Svnk++DE8ggmUzJtl7jJjG4yDcGBmHUAx29qhRdgSXrmCIO6KIdaz2tXc+HOyrk
	 NWn0XRL0MikZSBd3NrBzDZqC5zVPuClTdpptdA8t/QKgbsBAMVyljOU04YW4tksm8gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383044;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TeB/zh7GidxTBI7VzsKTnurxDpEznghm4i9BT/yGfVo=;
	b=DrZVaG93TVlxCMKrHh31wmFIpcR25gSrUuVVJHUoZMpHCT3A2R7wvKjXJTAar5hYUD2+
	 LIzqC36w5QL1Br2SD+al4Y4LW3mUOupNN3L5a3/MPaBvZ2Cs4zbD+CP2OU1tOlRzW4vrh
	 eXubgmvMOiAH+HjfM3pKAPwtWfaTV46MBmAm3sr1EDWopeWL5+yAJF09rgH3CoOWmx7vy
	 8wNPcVH1FV0Rmqa8csaSjKGC8QKUrDqt/38cyu8Qhm7KQ5/Zlg3Cthq3BHcYr1aDopTZs
	 usV1xQKu1bN9yAusmHj9dFtu+y14iDjLCiZaXeKACO7I3q1XV1qHp7o2/gQH9o+l+2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hax+Q1Bm;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39419606A33F
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 11:17:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39419606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hax+Q1Bm
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b51a9606e8so493934a91.3
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 03:17:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383043; x=1796987843; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TeB/zh7GidxTBI7VzsKTnurxDpEznghm4i9BT/yGfVo=;
        b=hax+Q1BmbLmj29ktatIEH+6jUqmifqnFO8NuOUswEEnv+O2fCNRNmKb1LgXF7uySo2
         N/MH5sCtqo7S9DBZmBOqAikN/J2MDCef8srWizlyhfc3kC2S31WujBSC/d8Ygt8pnZeo
         S/FzEmSPBoZUQsTmq/1v6wfzYXWeTf7geEGLpVSCb7ABcMf7gf/LqdWug+3d+9L94gAY
         mTzvL53Pdg3bRylRK9Ca+gw+xjDK+0m85KD35/kw3zDDgWzyD3nzb/FaswDEAnVtgveO
         lxCgHFlYzWYiHx5G+NMiig0oBAN4Pgr0EEXkv7vCrAtZSbOWjqkabF5Y4jvDCbNovNMi
         zSeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383043; x=1796987843;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TeB/zh7GidxTBI7VzsKTnurxDpEznghm4i9BT/yGfVo=;
        b=A7WJGomfxxp/Lx5FMJTISBYKfZVoeEwsBHCQFVmFqPNVFMEYi0GVL6et2vKSRF2k1q
         B/oduKpN2IAXWNIQRaFXG7ihQ1wUqGOz4xCSADkVU/24yC+hr2mnXwd7BEKuJKF9tKYD
         P3Q2bieHA6dhMpH5DKHwRsgN+1MoA9wvdnlR5GRkvT2bx1uHpDgXzowNgI/qy6KAwiHl
         NcjDkoGuOcKhk7s1wjz7cyK8xz5Ua/3MVMl5V5EZmHR5bz+QykDVj/iiH9hXEvOsYl8z
         28d88XtBQu1X9T+4VvPep0K3fBfNL7A20xSb0ZFcRsFGcMi+0VdCmOpktbU1N5ewOZJd
         2yJw==
X-Forwarded-Encrypted: i=1; AL+hErGtTrfiQQgLLDsa1akKzfB0sjHR+9CUHx27wx8lbMi19etrVtjNj4LIHLFrDDSMfG23+Exekcdjmr1D4Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uEjRnd+rE39yLDlki2E8DayaS5Vy32eyTh/XgShT/hCgiwUC7Q1
	WpEZgIHuRwg7VH8vzZxok5S7bVm/kDBV8DK6wKtreOpFpZB1srO1BtzGK0i2Lw==
X-Gm-Gg: AZFdTZexqbdaVtrdgXpr3vKbmFq6KTB+56a6zZHNXMcL/0/BRczsxO1lJdrGsfYgEN5
	WansowbXCsYDaW6g2x1py43BvGdHnukCB8Vmodhvgwqziwl2dY5R3ziuR3LqjVHU5tKULEwsPfC
	a7jAIed08HfOz97rG2I1vJIxOtzuAy9RYdZnShveJu9QJrzliEyWGso60bWhPN9i0yRaayE45KN
	lKfRvn1H1Df6E3AzQ80yPMJGzr6N+TDRfdmBWBqB9gFRYfVz7f6AQ0sinksiqLrRxmBKPWMyDtp
	wE+g/KsTdyVRDQ8EL9uisqgoEbWrRRWKsJECWUV4Pg+HY4K3Uf26HL806egB34YKfym4oOfVL/U
	g5G9oK78Grf7ME6+Z5919qzG8KKt5c9+bEAGTXT41to/dfCPs7DXbBehXhikqqeCTP6fL37s1G+
	vj5rBvAlpgbcJp5ck05EXEAV3PI6ZiRGjMAXmwtTZ9bu0pbtovGWAL0cRBUZyhxwy+vrHcO0lww
	R+hDi7nbTEMVdk4RH8QFoZNoCP6X/Bb+zmvgiG42SDM7rkOhbPlOd2VWu87MzE1D5uWn6Sq4Yx5
	d4ZxmvYLoLUIYuj5tpImlSIqGDz965rZ47WDwEY2DDJgp4vKXP6lT2jyaWtooeiTUYBGt3ptH4k
	Ba0cw67NDnveyNS5ONbQ5cSILg2Qjz6OR9+fZc1rtQtpsHEc+K1iCMMx+ky5yjcfFKg==
X-Received: by 2002:a17:90b:4f8b:b0:3b3:bd07:665b with SMTP id 98e67ed59e1d1-3b5e06844c7mr1511554a91.40.1796383043637;
        Fri, 04 Dec 2026 03:17:23 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de127ca8e6sm1317298b3a.21.2026.12.04.03.17.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:17:23 -0800 (PST)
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
Subject: [PATCH v2 5/9] ASoC: amd: renoir: Use devm_pm_runtime_enable()
Date: Fri,  4 Dec 2026 18:16:40 +0700
Message-ID: <20261204111644.63432-6-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204111644.63432-1-phucduc.bui@gmail.com>
References: <20261204111644.63432-1-phucduc.bui@gmail.com>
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

Use devm_pm_runtime_enable() in the PDM DMA driver to automatically
disable runtime PM when the device is removed.

This allows removing the remove callback.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes in v2:
 - Enable runtime PM before registering IRQs and components.

 sound/soc/amd/renoir/acp3x-pdm-dma.c | 40 ++++++++++++++--------------
 1 file changed, 20 insertions(+), 20 deletions(-)

diff --git a/sound/soc/amd/renoir/acp3x-pdm-dma.c b/sound/soc/amd/renoir/acp3x-pdm-dma.c
index bea1208f1702..84ee9b931858 100644
--- a/sound/soc/amd/renoir/acp3x-pdm-dma.c
+++ b/sound/soc/amd/renoir/acp3x-pdm-dma.c
@@ -422,33 +422,34 @@ static int acp_pdm_audio_probe(struct platform_device *pdev)
 	adata->capture_stream = NULL;
 
 	dev_set_drvdata(&pdev->dev, adata);
-	status = devm_snd_soc_register_component(&pdev->dev,
-						 &acp_pdm_component,
-						 &acp_pdm_dai_driver, 1);
-	if (status) {
-		dev_err(&pdev->dev, "Fail to register acp pdm dai\n");
 
-		return -ENODEV;
-	}
-	status = devm_request_irq(&pdev->dev, adata->pdm_irq, pdm_irq_handler,
-				  irqflags, "ACP_PDM_IRQ", adata);
-	if (status) {
-		dev_err(&pdev->dev, "ACP PDM IRQ request failed\n");
-		return -ENODEV;
-	}
 	pm_runtime_set_autosuspend_delay(&pdev->dev, ACP_SUSPEND_DELAY_MS);
 	pm_runtime_use_autosuspend(&pdev->dev);
 	pm_runtime_mark_last_busy(&pdev->dev);
 	pm_runtime_set_active(&pdev->dev);
-	pm_runtime_enable(&pdev->dev);
+	status = devm_pm_runtime_enable(&pdev->dev);
+	if (status)
+		return status;
+
+	status = devm_request_irq(&pdev->dev, adata->pdm_irq, pdm_irq_handler,
+				  irqflags, "ACP_PDM_IRQ", adata);
+	if (status) {
+		dev_err(&pdev->dev, "ACP PDM IRQ request failed\n");
+		return -ENODEV;
+	}
+
+	status = devm_snd_soc_register_component(&pdev->dev,
+						 &acp_pdm_component,
+						 &acp_pdm_dai_driver, 1);
+	if (status) {
+		dev_err(&pdev->dev, "Fail to register acp pdm dai\n");
+
+		return -ENODEV;
+	}
+
 	return 0;
 }
 
-static void acp_pdm_audio_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
-}
-
 static int acp_pdm_resume(struct device *dev)
 {
 	struct pdm_dev_data *adata;
@@ -497,7 +498,6 @@ static const struct dev_pm_ops acp_pdm_pm_ops = {
 
 static struct platform_driver acp_pdm_dma_driver = {
 	.probe = acp_pdm_audio_probe,
-	.remove = acp_pdm_audio_remove,
 	.driver = {
 		.name = "acp_rn_pdm_dma",
 		.pm = &acp_pdm_pm_ops,
-- 
2.43.0

