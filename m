Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728367;
	b=s6vN6v+BqG2HgC/8d25Q5kLNQGSEYkNIEcfOOa43Hva70PoUGSacF7B831JTnBEmIcsc
	 NQxX9zbk463VhV2CI031UIRyKOB1yd3uaORYSI8CmElP5LPfXERAPnFt+0iUs+1SDOZxp
	 FT/Jxz1l2FwYgu0ur8p93KKYNyLPwd6elG4jfDBPOTV6ODoIrHUxKIhS0yYr/4oVIcj50
	 pcMlokLy8oBoCbsWucVR7RHPZe8veXJDttAxJenp/Tbu2gD+3qJ64Kzg2OcTA8aoadnVh
	 ToWn+PWwdOp+LnoqTO6gqvMbjfcCc4PWcrpbk/Mf+I4CVDiPS7CytPunHOO+OIseeYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728367;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rwcEG6PTLa2fNcDCUhcU3CucZG7RLxFAM3ZxYsH26y4=;
	b=YXr+Re+t2Ad4Wfx6H32Lh/z8uPOUw92GVnJLArvPUxApN1GehyN2UqEvFUp4/xg+TFWz
	 mEat6ET39jFj+YQzFEjDdl6zPRqbNWRaU1nkNN2B4utUfPsQGAffNYNf/ZjmHpT64EvBq
	 UCxXIIPveJEUSf8LzubtsXxiMVoX01IMbf3bcJJzYOxDuhjFKiZ/i+8bnAwPGq9h3Sqdi
	 EcTeQ5mQavLSer3ilIlIHf6P9m9SW1fwIaCKBxKsmX+AcmM3H+tpwArrnhy3BKNNFvg9W
	 Z/sME23w3e6dW/0INiBxf9DUKp31gTcmwOZK732trkv49u9+G/o1CIwumx/vM08zFVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="hl/qMtKa";
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE825606A336
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 11:12:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE825606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hl/qMtKa
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e0aee413c2so296283b3a.2
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 03:12:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728365; x=1797333165; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rwcEG6PTLa2fNcDCUhcU3CucZG7RLxFAM3ZxYsH26y4=;
        b=hl/qMtKazQD7ehpONdm2t/Lv+v47cBFxaLBRZdLiiWPGNILxPZvQK6HgxlP56tqYys
         apFffS4YAbg/LBHrRtAAdowVO5OXwkTpv+I614kVw0bfDlKIyRyi/N5AZJUqYnBYd7WZ
         NODb4TvIUx20xzFPrpnB4fEDgOkU6Vd7DELJ4SGcE4SQyvdSXUXKYa74H0fWk3+BUMsu
         yqjKnqWNzmqiFxDeZ1eO0D4+ZTLR1kb5DrB5i31NX4zMhxjeyk32AJj0uekr3BExPiBU
         SDv7ydynEZrH/7zYB/1kGR5kbxMLsUn1ThlhzoOof7qIdRuaDNq8o2l/cZ2jkgGdKSQq
         xbnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728365; x=1797333165;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rwcEG6PTLa2fNcDCUhcU3CucZG7RLxFAM3ZxYsH26y4=;
        b=1MKT99lSHN+o/7SB+bKe9ClmLR2JRLIr1nA8GITB7ujYkn88jMVBh7CSAnsR611Cm7
         f13snjGblWrQzaZhFAhb3KocNj61gKE48pXS1iSwOMyFr8hrIZSDbmN1JKKcAXHpeRD/
         YGNPmxCI5jo1sF33VwZpQb4Egy+SNa+FcbWZM2cbJiN3KsP91LCSdNy58MVPlz0xmGh3
         el0gy2YIosny/Uu2uSdrANw5I/hPuPKlLwZo06kudyCJFLAhHFjzBPMLWB+s9qeRlbma
         PkxZb81o0LilJec0PgjuvBgKenrGmpU0wT+141mIXuWC44ZAKJQ4eFW3MgRk5WFkcTVv
         pYxg==
X-Forwarded-Encrypted: i=1; AL+hErF9EACcs1SXtypm7B7tam7fPkG3xuREgzZe4PHh5w5SRJspHbxBy+m/VZsmxbIVqzyyKO5K+TZgB6FVzg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGK1A8lTakr4FzUXHO2TmtCmxEwPnYOwkHykREC8P6VWqJcNs4R
	0Gz9VyHCZEj3VUm15ycw5Mg0g3slvIKE+CeESPH/8ErMQIOI/6x3U3Au
X-Gm-Gg: AZFdTZebL5RHOWdd9dWrDHoMqxrvVvBYUvIwo9lcYoQWfLHRm7R4kvWmRR3uBrb82f6
	oA5lHEtndI2GwTLUsragPRfMOggFCAXOvWcieqCt6uSVYyPEe/muvhM6Z5wAAbh12iM3iwKH9UU
	EFzXPdIWfnqnXfCDBYBeypN5fkzduBAn0eTHmjf1x7X1TnAU2BdG2d7QsnZWh/P3tTcytlaf1hp
	ZBY2+7k9VgVJiJcUwTO6Tkst+/e9OCnR5DbKxysQJYSoxWhLzjjt+QH/pJoyPWiMYypvxB7sSmd
	6H79FZGVq3zcRid5LcwfOPjF9M8HI0xMB5TSS+maCfSQbBMAvwGp1fXLoIVmahWbtF3Ov/DBskI
	h+qxHTIEQRIOJKA1tyIrtZq3NI4stp6hrxDDV7un/vjwjooA8sDTstDpkGlRX8R4gzYX/JCsCCu
	nDy/fUngaDM8SD3RZeOAov988cwaN5iAjNfQm/nhx0BkaLd7HwiYSHAVEB4bhaXkLdjYu2zskOL
	1UhBigmadC8fXJ2GIQk9u6yYBgu4fYW7KpLHqkwXqXFqlrLbPyCLKYNbWCSi21ecfsVAcRjPIEW
	MIKIt3rRURLpuHR/8F9MPzhnZQIVhReWA4lQFVkpQZ+9oxsWuAkxpoM8Ct+1yUMBsA4ZN1T+4ox
	q2iQSY4Y7Ym8ZCQsnz/7qGQyKHLHpoqF61kVVt+2+rNym
X-Received: by 2002:a17:90b:5242:b0:3b5:728d:2d1f with SMTP id 98e67ed59e1d1-3b5e06a64c3mr12527357a91.35.1796728365219;
        Tue, 08 Dec 2026 03:12:45 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd8c7c8sm3845968a91.6.2026.12.08.03.12.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:12:44 -0800 (PST)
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
Subject: [PATCH v2 5/6] ASoC: fsl_micfil: Use devm_pm_runtime_enable()
Date: Tue,  8 Dec 2026 18:12:07 +0700
Message-ID: <20261208111208.58926-6-phucduc.bui@gmail.com>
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

Replace pm_runtime_enable() with devm_pm_runtime_enable(), register a
devm action to runtime-suspend the device on teardown when not already
suspended, and drop the redundant fsl_micfil_remove() callback.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/fsl/fsl_micfil.c | 51 ++++++++++++++++++++------------------
 1 file changed, 27 insertions(+), 24 deletions(-)

diff --git a/sound/soc/fsl/fsl_micfil.c b/sound/soc/fsl/fsl_micfil.c
index 206a587a0df3..972ddf3a81a6 100644
--- a/sound/soc/fsl/fsl_micfil.c
+++ b/sound/soc/fsl/fsl_micfil.c
@@ -1502,6 +1502,14 @@ static irqreturn_t hwvad_err_isr(int irq, void *devid)
 static int fsl_micfil_runtime_suspend(struct device *dev);
 static int fsl_micfil_runtime_resume(struct device *dev);
 
+static void fsl_micfil_runtime_suspend_action(void *data)
+{
+	struct device *dev = data;
+
+	if (!pm_runtime_status_suspended(dev))
+		fsl_micfil_runtime_suspend(dev);
+}
+
 static int fsl_micfil_probe(struct platform_device *pdev)
 {
 	struct device_node *np = pdev->dev.of_node;
@@ -1622,16 +1630,27 @@ static int fsl_micfil_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, micfil);
 
-	pm_runtime_enable(&pdev->dev);
+	ret = devm_add_action(&pdev->dev, fsl_micfil_runtime_suspend_action,
+			      &pdev->dev);
+	if (ret)
+		return ret;
+
+	ret = devm_pm_runtime_enable(&pdev->dev);
+	if (ret)
+		return ret;
 	if (!pm_runtime_enabled(&pdev->dev)) {
 		ret = fsl_micfil_runtime_resume(&pdev->dev);
-		if (ret)
-			goto err_pm_disable;
+		if (ret) {
+			devm_remove_action(&pdev->dev,
+					   fsl_micfil_runtime_suspend_action,
+					   &pdev->dev);
+			return ret;
+		}
 	}
 
 	ret = pm_runtime_resume_and_get(&pdev->dev);
 	if (ret < 0)
-		goto err_pm_get_sync;
+		return ret;
 
 	/* Get micfil version */
 	ret = fsl_micfil_use_verid(&pdev->dev);
@@ -1640,7 +1659,7 @@ static int fsl_micfil_probe(struct platform_device *pdev)
 
 	ret = pm_runtime_put_sync(&pdev->dev);
 	if (ret < 0 && ret != -ENOSYS)
-		goto err_pm_get_sync;
+		return ret;
 
 	/*
 	 * Register platform component before registering cpu dai for there
@@ -1649,7 +1668,7 @@ static int fsl_micfil_probe(struct platform_device *pdev)
 	ret = devm_snd_dmaengine_pcm_register(&pdev->dev, NULL, 0);
 	if (ret) {
 		dev_err(&pdev->dev, "failed to pcm register\n");
-		goto err_pm_get_sync;
+		return ret;
 	}
 
 	fsl_micfil_dai.capture.formats = micfil->soc->formats;
@@ -1659,25 +1678,10 @@ static int fsl_micfil_probe(struct platform_device *pdev)
 	if (ret) {
 		dev_err(&pdev->dev, "failed to register component %s\n",
 			fsl_micfil_component.name);
-		goto err_pm_get_sync;
+		return ret;
 	}
 
-	return ret;
-
-err_pm_get_sync:
-	if (!pm_runtime_status_suspended(&pdev->dev))
-		fsl_micfil_runtime_suspend(&pdev->dev);
-err_pm_disable:
-	pm_runtime_disable(&pdev->dev);
-
-	return ret;
-}
-
-static void fsl_micfil_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
-	if (!pm_runtime_status_suspended(&pdev->dev))
-		fsl_micfil_runtime_suspend(&pdev->dev);
+	return 0;
 }
 
 static int fsl_micfil_runtime_suspend(struct device *dev)
@@ -1724,7 +1728,6 @@ static const struct dev_pm_ops fsl_micfil_pm_ops = {
 
 static struct platform_driver fsl_micfil_driver = {
 	.probe = fsl_micfil_probe,
-	.remove = fsl_micfil_remove,
 	.driver = {
 		.name = "fsl-micfil-dai",
 		.pm = pm_ptr(&fsl_micfil_pm_ops),
-- 
2.43.0

