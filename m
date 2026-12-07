Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643748;
	b=aIOd5AgEWBHb2IUQ5OngPjUw69nwHr92d8jk9oc93zDE9Ze/Rzx5EjJCM7iYhSx6y8Jj
	 /fTU4EkIZFSDAv4HGuydFEiT7jTZ0Uaqok2Hbg4t7RWNk5+FC54M4+cgF7jW0JwOPPr8i
	 c/BTr7MLjggjT3uffg1m6QHNbBc4g065sniaNmmbdr4hWtjzVbQUQI8uAK2ic5SR4bkIr
	 O+aOpexfMSOzB/aVZUHoYNOIXTXAY2OJU0X+LNH7c6IikMt4cYXxIA0Hx2abDcRubtZh6
	 PnDOB7EjAN+r7PZduNLLICAcSlm7KBLCZ5pFO+zAtPeYFLki67VjVsXVeDVE8Q5FSlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rwcEG6PTLa2fNcDCUhcU3CucZG7RLxFAM3ZxYsH26y4=;
	b=xlR8Bj1EfBEJrLV53ivZfcGxnoovhx4WYfqBubEL3nB93Deuf3O2fedaOe7Lwri/pG4H
	 Ru3uhTGysjqVk1vsQttj6r9ZlAMnwOHfxsZqMKeinSWqz3A208N0XD8QSc3XQxjeX5pVp
	 6Zi9JT0+jbaWl7347bfKWeJHPL/+p5wBmTV3tFCmkUbZOQID6bf7Xa2n0KIt+28ssxwrr
	 YprhuMiUdpIUs4l3oqkEZSFQarf+O6NWxVzC0xmKh6fMNirOmLYVoalU73fdeEr5T21Gv
	 ST2ctXYl9h23X8mhVj59y7o+PCrVWq+xr11HXmSsvnut+iZBWUfm0M4wNwN7C/sWURg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t1YXJqlw;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8DF2606A31D
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 11:42:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8DF2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t1YXJqlw
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f0464dd6b6so19387315ad.1
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 03:42:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796643747; x=1797248547; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rwcEG6PTLa2fNcDCUhcU3CucZG7RLxFAM3ZxYsH26y4=;
        b=t1YXJqlwThwQl23zGuKryxcmFeeAhJfsXpvFiJPJlZSg+KA64Y+dJY0jZITgICIt63
         voKLzY94YxeT5tk+jT/2KnHxRS6DfzzjizSJ0hL+V91vy6JlHGj0aXxckAwDA3sE2GoT
         ZG4w6M7+5PFgmNR8gT28xXVH569GLzjBweG9hDlNXIgYK6JtLIZgqYgJAtE3fua+Iofw
         a7cKTa7dv4T+toodyyUVq3iHDAgIjEvB/vGuMjYaRHPj8DEoNiDu3JfHGoyKV4Iu0ooD
         WwIdYhBNSWmDLowIxZwD1qTWQi5iSUlNhjmVeGwIJ6MD6tyEbsllWxaY9By5Vnyr43+0
         yLhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643747; x=1797248547;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rwcEG6PTLa2fNcDCUhcU3CucZG7RLxFAM3ZxYsH26y4=;
        b=RRjHtSMQvENVH+RJwXqGUd2MYe3f6lx6tjOGy6hx2AaoLTuGDbT+wzjeVovowZeW88
         esc7VTaH1voSzYZbxxZAnRgLa5zDF3yID4FD6HdGBQMN+5pHd9lGE43tHudB19BZqHMu
         CYBPF86DlL2LsRZU9J7sNx08IaHeLYWG5OP9zGH3YdAEwDyz+Ktv4uZH1Mw9seYt+zhU
         ed++LNl8ql5kNECLhJuDJzSCys5ullFeDLTQhXkpz9n6JGX1zhFHjqLo7vPNHv3P7tpr
         wy8S4Yn2b8bBVgGm0JWIGS3xYpqT+Fscn+fSgNJMteU6UGtj9oQfYg0O/urrm+lU30nj
         9z4w==
X-Forwarded-Encrypted: i=1; AL+hErFMk7ZCOrZlZxf4kkqq4172RPA9Te/UyrmfYnX4N71oj1K+B5N7hkYOOk7MvZTsqKT6+xDmptYg2eNbcQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGO2x5oUI/u39t98o/PQOoNWQ0kU673R8aAgh82/U0REbleLDYV
	Is2d3QSOBkGvUmb5rRN3XmcDFjGcRu++jaSvxwe2T7Wjjl1ccMO5rKWW
X-Gm-Gg: AZFdTZfkySBIy45n4j2P8KiFClhuSu3B9hkCnYHyA3lOqO80/l2ozJA0Ur5kjICbVYJ
	njio9UClX285ov03LOuN/YzlMrkadAIJ5dJBGcJLHGYvqoFuQBj548XtaXDawXFs/oJ4NqHTeDH
	Ly/bnv90Kt/XdGOcQtstRcQ/KFW8+8QvnRI12n1nKRem+P6o9UzTbe74VnaWlPHNope43VOSXv0
	ysNzVaqin5CFZeXrUBC5TDv5+yTBZry9vvCybGoNGcyass4RRSaKlqYRa9woQ/r1n5hpk8f24yX
	uixkErtmHfDKKlFtUtBT49etEIM3C0ptIFmxthUkEOvHwbFDd9vl/I0k9yVeplmN7m3cGNTiM16
	XVhrjJqJVQPrO1SxOA+SwrwL7+q+vctSFv4nSFPJUYu/80z0OjFpZV6WFV6zDVuNBwvG30k7oTg
	gHpDS7EVp6FvftnTLVH7OWyBl5700qAlc3+lLi4pO8zfzat0n8FLUfijRORmrTix3OAnqIfaPkR
	ZXJ/7lIR2v81r/nsfLUIipetRbSsiMAuSuSmbtvSnGNUDQAlmRQlEWoWYnSj2sTiSKR4AhYwFbr
	B/JxDY38pFwLWdpAUbV54v9qsnKcQeu8ne5GqiR+XtFvmmZzUhP1BORFvfD8Hjhh3hBB1AcNII4
	T4H15T7k2jtlpmIqbDjDsuLgfATLtoYDa0Y7YdnKA/6qT
X-Received: by 2002:a17:903:2304:b0:2e9:3f41:4212 with SMTP id d9443c01a7336-2f1ba12cf1emr100594535ad.13.1796643747095;
        Mon, 07 Dec 2026 03:42:27 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784da61sm48491605ad.1.2026.12.07.03.42.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:42:26 -0800 (PST)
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
Subject: [PATCH 5/6] ASoC: fsl_micfil: Use devm_pm_runtime_enable()
Date: Mon,  7 Dec 2026 18:41:42 +0700
Message-ID: <20261207114143.491580-6-phucduc.bui@gmail.com>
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

