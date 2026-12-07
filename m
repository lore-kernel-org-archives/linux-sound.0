Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643855;
	b=roxYj6qLe2+BPOUQ/IYoJjQoCwYBE+VniSeNcUH0Vwgb3u6m5vEN9PEuimEw5uFi8lzr
	 qqX6I8zX6cgjcPmLxlQJSNeUEfnb5Yz2SOuI0lx0EjlKxThD6JhXeLhRXjljChyJrxfHg
	 PnGLw94zQJdvWml1JiizLzhNO5KQDjL05o9e782q9N3WHBPQSfI9gB+LaE6S4dUDuT4/3
	 ko3QySnC/K/oDT8h/Q/+aRQnBJGauz8skpFhuWA1aFAFeaFr2rnfOQK+8+9Wf1b8f6WCD
	 zsNaRQFvz/sWDFesidDV59/aoAn6FlgYWPgl/McMgXC4AV5DSLKQNo5A4ca2OrUMMiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aC/nK1kJq61GELNhZcs4yk+BliqND4UXGYkuuJ4R0iU=;
	b=REWJjp6fEdHyZfgkpGydmgLFe8yvgNyWQE4S+qytKdbfhE8/xGvMyiLib/zc0H9pYJYj
	 AAg0gX3lVDH/VB+PTzk3K5y/9KicS95QrUX7NiN9VQ5s4aUKgW1Od/ocZMMX7WRuIC+/m
	 tQ4f5nu2Dqtm13pK7rfNyxPAHI8STPbwkZwj7PMYHD1mpZUtGHh0FBH4d7VY7cZQ0TSXV
	 fbRwArXWRtO0lVdek2qFn7XQ9mkoAfaDWEc+F7BQdS15xYlo+4bXp0ijpgzFgxa5u5/tz
	 O+ETGTBeeEVKNWwdccQ0rJO8fhJqXmU3FjOx32qtafi2uwPWPqGGzXQBSXbhJEKBmPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EiHLVSHT;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62614606A31F
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 11:44:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62614606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EiHLVSHT
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f04fab527eso29104785ad.0
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 03:44:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796643855; x=1797248655; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aC/nK1kJq61GELNhZcs4yk+BliqND4UXGYkuuJ4R0iU=;
        b=EiHLVSHTRmp1HQUdRdhGwMCC/HisNNSY3oANo7l/PuZw0Jg94CllDS57Cle9lpFPZ8
         Fj1Vbcs6pheAgVRE7rxb/+KKVIaxm3BXj5GFyd62f0eYMZ/5ZL+zM8oTFgQxwk7re9Iw
         ST7rqfToeTs2BeKraR320AcVAx970NJrADswkZyUostjESWu++bYXcMnEBeijhaPFM26
         3A5lWXyWyhwwjMdn5tEHIpj2al6QtZZbGtJ/FRJbXHAiNNCIVOEPF33JO57R9di7gKfD
         bDIQpNN4PeLs87yGBSzZpUcDhr3zi1Yiyd4VaPwrsP/7SRlF9L5Liln4ago9kl4JRXLC
         +3rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643855; x=1797248655;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aC/nK1kJq61GELNhZcs4yk+BliqND4UXGYkuuJ4R0iU=;
        b=E17R2MECz+PbNl6kk2stfXjxcgQRZhEuJpElmEYq0cI6ux6Zv64HVUCYNVrJKiBzh5
         PRmwe2xWaSFEtgFoDM8jABGoJHTRRmxq9SQtKjOvIldsMT5GeBTEK/EqmXmlynDEQ4rn
         B0Z+U+JeliHor0zHXxUL/kWVvhxLewc0zuWRJWI8YCkOOrtotM+sXa/m3EM7Tsy7IjAb
         eIFUchVzqbI26IknIYCJ20HVnH1t0zIRx7g65wnLPtK1DoY85vUGYp1bVkBKt+/CwHnd
         rfRAao7HkRM8FpSvzAD8eX5J7Da9Om4aF96cZQfwPa0b3VDn1vEqHWR3hOX7Nowdjxtn
         AHmQ==
X-Forwarded-Encrypted: i=1; AL+hErHvCuLqRu+rrcmY+h5oR/VunCk6v7CxJOzw1LodZ601vKqst24GkfM2PKW1Pcgv79kfyV/T/ylkSsKCag==@vger.kernel.org
X-Gm-Message-State: AB4q+uFa+R3pU0EFCnzCctF9r5hEvKagGphFC1IAh2q5OEKFK/ipGSZH
	fXX839ewGX1wUwEArhdS2PqwLOSSpNnN6P26DX8szFUlvVz5fCoe4xBF
X-Gm-Gg: AZFdTZcopaKZyTWPhBt+bDnlWUhytgfhST3KO1Rtmm6vtvbI01/O8NhNMZrQXF62EIe
	d+sWTJ5GJ1Uo50CrcmDdK9ALRlaqBQZUpMdkVEhM61+6OyNdaA1d8K+tuTL91XQJ9fuNNuBAisl
	fazgrv8XGLRS6JzT4ludgQ7PXsUBsdp5CuMJ/QqdLowCRIClJT4WIcBPqgZ9eVqGqmyEfZWU0X/
	dji51iOFLMCz1M5gQHSJOKRRMI3ba6mBV6UzL90jH7vJskv1vWjohyeb4h/tBwZFEG2WKF8DrZc
	jvj17T1+chi/ItYnhYFLHHK7NxKseBDenKrzxFsbMLrQfbo4XRZpDR7xhvr8nuhLBqacPzzmWq0
	c832UdcbD7cmcK6HhvSIj2TQi9ARdAFPeC8TsvatXRtxRoLkGBphSt+uuYv343zLeSP98lBq/Yz
	ZKmaqUeqiO7Np+Jw2P4EK0MEv4eZeMp0OvmjFSAZcxzSNw+wiHfAan0qwlm/oFFq86F5vnlYmQA
	Ju7kvveQgW+XPG4mQQmoBM6VR0pkYOqfoGIDwOVhs85owR8+CLnZZh7BivKTr2iuqrkpg3MJ4jA
	jWhwxdyC5lqV0hz9NV94xGlwGB8WNi3cmZzf/8unYIEYkPeIm7SdNi4GbUPTi7z8/itKL3jfiuw
	wiOiUpzbZKWBg3VU0FRY21IpagWy13/yrRHAN5qrA4/9N
X-Received: by 2002:a17:90b:4a48:b0:3ac:4291:f569 with SMTP id 98e67ed59e1d1-3b5e053b0bcmr9499845a91.8.1796643854699;
        Mon, 07 Dec 2026 03:44:14 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784da61sm48522865ad.1.2026.12.07.03.44.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:44:14 -0800 (PST)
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
	linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 2/2] ASoC: fsl_mqs: Use devm_pm_runtime_enable()
Date: Mon,  7 Dec 2026 18:43:53 +0700
Message-ID: <20261207114353.491662-3-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207114353.491662-1-phucduc.bui@gmail.com>
References: <20261207114353.491662-1-phucduc.bui@gmail.com>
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

Use devm_pm_runtime_enable() to handle runtime PM cleanup
automatically and remove the redundant remove callback.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/fsl/fsl_mqs.c | 21 ++++-----------------
 1 file changed, 4 insertions(+), 17 deletions(-)

diff --git a/sound/soc/fsl/fsl_mqs.c b/sound/soc/fsl/fsl_mqs.c
index d916abfa246a..688146cad2dd 100644
--- a/sound/soc/fsl/fsl_mqs.c
+++ b/sound/soc/fsl/fsl_mqs.c
@@ -303,24 +303,12 @@ static int fsl_mqs_probe(struct platform_device *pdev)
 				     "failed to get the mclk clock\n");
 
 	dev_set_drvdata(&pdev->dev, mqs_priv);
-	pm_runtime_enable(&pdev->dev);
-
-	ret = devm_snd_soc_register_component(&pdev->dev, &soc_codec_fsl_mqs,
-			&fsl_mqs_dai, 1);
+	ret = devm_pm_runtime_enable(&pdev->dev);
 	if (ret)
-		goto err_pm_disable;
+		return ret;
 
-	return 0;
-
-err_pm_disable:
-	pm_runtime_disable(&pdev->dev);
-
-	return ret;
-}
-
-static void fsl_mqs_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
+	return devm_snd_soc_register_component(&pdev->dev, &soc_codec_fsl_mqs,
+					       &fsl_mqs_dai, 1);
 }
 
 static int fsl_mqs_runtime_resume(struct device *dev)
@@ -470,7 +458,6 @@ MODULE_DEVICE_TABLE(of, fsl_mqs_dt_ids);
 
 static struct platform_driver fsl_mqs_driver = {
 	.probe		= fsl_mqs_probe,
-	.remove		= fsl_mqs_remove,
 	.driver		= {
 		.name	= "fsl-mqs",
 		.of_match_table = fsl_mqs_dt_ids,
-- 
2.43.0

