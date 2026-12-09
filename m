Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823575;
	b=OA2FRRRym0DqYAS9RK3rHcsXBm3UasR2OgFQWt5xpcVKWlxluuCMaqwU3qVQgAqtvT/3
	 0ljb838XAU6D+q25fdY6HzUIBuRDqsAIqetuipV6jhd2EQwii9/iA9tEpcLg7HXBlx5Vw
	 HK1l5sIrv9KcDMc7o1fJg71mmdnjQu2Y5TsfZcsJ9p1MtGviHl9FHEvlGSuwoApEtCqFh
	 AcxJJFBsgJhFg7BRZjBO70WPqeq+U6KihOURQYOGtR6U94Q8y0KDESaJlJDnAbZ9aGPO5
	 nlipb/I1g/BlzouIuFy276N6f1KyKfUepZvQboxsefC0XfTBiouFkdGhdUiZTUD+c5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823575;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rwcEG6PTLa2fNcDCUhcU3CucZG7RLxFAM3ZxYsH26y4=;
	b=KrLAdj92s3WR8PL0JmXphALCLcfnfuEE9tQLSUrXhfasUkNPrwmv2UT0zaW0nU/Q94ae
	 GiyTwc4ykzCl0vsRqv7dNWMEyfJQe6/pK8IXZxLnveYpvd0WPaYLejfE0Bdx5oi2q3ZL6
	 ddka0Xp1WlhLQAGdQct4DmDcStCHh3DNp+3q7/J4NXOBzf1f6zojSjcT74s6Gi8vl7h6T
	 bCbR2gcDqc4tDvHvzyR9fuXMJK+Vv+z5V93sBkr+pFRWoG44PqFkOiZpI4tuBhOkX5djC
	 KYQMZu0Fkth7UK5gaU9/Woh6xP+Cz3mQe63Fc/VZ1m3zLUUM8r7nppOc+mK1GovWTXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HIkusb5U;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 813F1606A32D
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 13:39:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 813F1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HIkusb5U
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3874cf7625cso1232475eec.0
        for <linux-sound@vger.kernel.org>; Wed, 09 Dec 2026 05:39:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823575; x=1797428375; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rwcEG6PTLa2fNcDCUhcU3CucZG7RLxFAM3ZxYsH26y4=;
        b=HIkusb5U3xxGQeJ+7V8hTg7qlg66YwnwgmY9cpKcknRFEU05VoW5gBjc67hVoHNqeh
         xQiBOA2VC5fhWkDgHuewGDqozP+v2lreTBGXhHl4e8RI0U28Wq9BQr9zJV7HfZZaToil
         a4K8VE454ltuC8vpXaFNcBKbz5Qqd0InjKf6zpt/HSB5yiEd5+XMmBfCDyLKM/sVk/Z7
         5AqMv3IJHa4JqGlUgGpc/ZxA9pT+69f/T2m41u6Ez8cxWgKpBbaslsKkGFZb1boszMmr
         KP8h0WTkeJof/WW0TtOmgVpMJVMZQ8PYUV/UJcUN8GYVIk3NgQsyxg2hZ8rEjBumr7eo
         dSKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823575; x=1797428375;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rwcEG6PTLa2fNcDCUhcU3CucZG7RLxFAM3ZxYsH26y4=;
        b=1jdtbBNSjC8/1Cw/aZiz+KuVYi2POX7/f9g9WbP2NhS0qSQJrlFXhLsCBNDygXZA8p
         5msjO7SN5q4/DeOl83MzWRnM6OllxhHRHMDj7iSzTmAyqDxc//QFvLvI+5E7XyfMsE1e
         8QBUNcHlANUDe0RsDvnZJLgaLknFiluph7g3HLi6zg8shgdM415X273e6pROISCWFrhE
         HszbhMZ62LplTSsYOa7YIAfWAhDYTWxFTQu3H92M7fz8miI0j1ii7PpicnTQVvgERtN5
         wXOofcpw82sBJlN3Zzywr3T2z2e9UO6Y68U0tk9g/NUicjrUA/UulhDsP46i9oECdl0d
         fsyQ==
X-Forwarded-Encrypted: i=1; AL+hErGa2rfWpheY6JjA93BivAUamqMKps2SUspQRIzoAU1X+EEgsfNZ5f0hUR7PoyqvA98kBKafFIvoOVTVFw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGvDGiAQghJbz4RRS6XyCw3jTiOYtCMgHEfTSNyd9TCCvkCtAKY
	3Dj8Cp3KYiH0ArvZ8L8w9ODdYCBRPtsT1fSEd/c3tGppLiEcxsSy3qW0
X-Gm-Gg: AZFdTZcmNPrQmhIflnGGV0F9bctLEnaSMpUzJ3V3fa4IsSL7QtvbludIS5aqa0qZJkh
	t1YeGCf7Y1Yr8QV+7EZxh1TfDSaqK69iRwR+1Vi9OBrARbfLafnRincAoeUlYWhM2Qo66YxBa9W
	EE38N0+SOW2lOfFz671KfZ8TZbnfU7PPns7VPR+6mlUh8xdUIpWg7tlMA8TIlsZJyZ/hZ4vr00Q
	h9uGhANy1YmC6Dy9qTSTBIXoW7KbTpfZ3ufLC77kqhauUJyHGEovfy/dMLruBl/17NFKkYy2v4f
	OMzi40laosTIwkeaCtteX31XebV7E2pYTZYFWkyTosm4h5QE6YnOITW1WAHLfUrTin8GqF22XzZ
	4x3N2yuqMnNnTUhY5CZlUgCzndb5U9oK78xBSBIyM/z7wHh2/fQcs0j5TPh+KBTyx7E1IsR3RIZ
	yGMnXSWj7NDP/Q63uA7GWz5PYmdfMyADl6YMEwNZO7LyaN+hVK2vcEpdnzZbRdrnO7Y4IuAQ1GQ
	YsPiaQmrwh0F6iQI1zoEOL2gFaoZG0ywK63i76E1cHxOC0veuk6mhkzWfPutujxrpnAa/tej5sV
	FAg7azNJRFdPLnhRR8gbacTt0ZlnHbmFm0Bkpugd4X5Rfw1VFIZ5OIFcBrni9vrQyvQ/VGUo5bW
	/AdGwqdsrl5gkCYFSZVijuTFkIrOVin5Kb45A0AT1ZpBMO7RbH4jDkMzuo7gxX5UESBGHNOcwba
	q8
X-Received: by 2002:a05:7300:c9a:b0:389:c2f3:b1c1 with SMTP id 5a478bee46e88-389c2f3b45cmr2213439eec.7.1796823574683;
        Wed, 09 Dec 2026 05:39:34 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:ac50:3303:1047:e03c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm19051573eec.3.2026.12.09.05.39.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 05:39:34 -0800 (PST)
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
Subject: [PATCH v3 5/6] ASoC: fsl_micfil: Use devm_pm_runtime_enable()
Date: Wed,  9 Dec 2026 20:38:50 +0700
Message-Id: <20261209133851.1244-6-phucduc.bui@gmail.com>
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

