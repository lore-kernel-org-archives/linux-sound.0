Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643825;
	b=00S5ZBX1RDnqEDrgDKKeypUNDXzVs1OrJoQGBqVjeA7nYVFW0GG11T24MbJQMQr9sDCy
	 dcuqU1TfzXOiT8aQjhz7uxgG+GJMPxhH8a3ijggB/VV4D20iMEVLzthUdKiLk9ONYY7Il
	 SoHltrzJnfo2zUA3N5rupCTmxL4JeqNfUb3dqnUQURDD2NfOn/QEeipJkjh9hEGabf2N8
	 qeLp9tHdcDctoeQO60/Jj9dAM5ujOJ0ATApFBj3gs5A36jXa9sEBqT+j8U7aQUlnITbMQ
	 +oNi4PftZwh5mEOcfpbnN8ZuoD/52pIkTF9iIzQkCPt1kpSh6Y32dGEsX6INkD+uZig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jeNxZAl0eGGV4cNfZK6DRrAtirKK+oF0D942+1vYMLU=;
	b=sSKVFWerBJuXS1WyWfPfX/abWF/LgMsM/TJozf4RARdhwehDKcu7ANU0PF+S8x20ZEqT
	 ueyF1Ns7oPeJhiY9BYh1mCmjRdX37Z9cp5SY4WL+u/w5uWsjmzBPxpjOcvtdielKH+bKI
	 wiZdTBzHoBSkeRKS7j62WwqKQkIqsR7Vp24mG3TIsxNCUBd2B2mCy9e8vb58UYDOO3z3Z
	 DY2Ee3oaOPd1Xxsem6QkNOAfeVDP3k80FhB7+/4O/n4vEnLRRfroN1r6nQL3QLaqPJqdP
	 jT3yrSMRxNyM0zq7Gkg/zT+45+tywkyzxOBE4pI+tW5o08/p2vrKG8KVGKVbg4sfqFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kuCdGN4d;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E96D2606A31F
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 11:43:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E96D2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kuCdGN4d
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e0efd1bd5aso417465b3a.3
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 03:43:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796643824; x=1797248624; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jeNxZAl0eGGV4cNfZK6DRrAtirKK+oF0D942+1vYMLU=;
        b=kuCdGN4dLakmTXDi1xaZb5loIcbLI6b4abc+XRcl2rR8IuvoMqT+FbaZfHVwxlxIP0
         z56q0Jwyh/iHvAgIS+xMPsj/lA3Fm2/DCzFbLp+A+2JOTKX/LhW8J9t/zfAqaNsvGSFQ
         7Xo3qJlm14Mvrv9IL2aztC17ioN1whOYwA7lmxc9jiX5tucQ9pMcdcEWupq0skvODbG5
         VNPTQmIV2oLSFVHXvqsvqMMOPkOWRmnztCKI27vpZXT9MEDBYXuMnMFPSzL2aK/qJIv1
         3NQHkEK+7HE2nRzkVWjW1SVqUjpFtxs5oz7R/F6FxjxSgbSJDIb9ZX2W2EQZj2vxG2ZD
         YidQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643824; x=1797248624;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jeNxZAl0eGGV4cNfZK6DRrAtirKK+oF0D942+1vYMLU=;
        b=cSLOwGhLJcv5xEm6LWZ9V04BqYdekr9/Zzw14lZrWGmPHxlJHeWLtfSjBxQI35apUX
         9WBeaXI+lLMTopC4wRNikF77wvZCE2ql90U9bJynS0AeaxNGVNjRwJXW5sckL18FQdmp
         1YTMblWUOiQrXLIKpcsph8nCRlnEhIruwrQ38RB+nJQ+7qmAkh7QiQTVeTexgwedqN98
         DWGvHCSmyMoqlSu8FlKEMB9POYAbwxTxM7VEW069XJCIa0mMrQlucOvoy4RT8h9OIp0a
         POdhNGOhFGq9ZM4++DSDiGbY/DmK3fceA+K7M5vHqwtK3PecCsvywngWKpUHYPJht703
         fs5g==
X-Forwarded-Encrypted: i=1; AL+hErEZ2JaJodR1oUd/r0RIZ1qBhFPbFievsxVrKQ+M29+IhQdAgiMS/gYh6FoXU5SOAu8ax/BnoMfO8m4LTQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGs6Kq0N34Gsvn+SALAcXoKebLlmGFtaw4kJyAMVelJF0DTq4eg
	a5V7fcJzq2e8WWxPjGPg63jfsiY2ByJmkG6Jowpj6Uup5bXMzkxav0Rh
X-Gm-Gg: AZFdTZfJMgJjZrFn4GoYaeILThpZNvOLKpUrg2ikVjgxa8/NAq7r1o4zNWXusUoQPnl
	dkpvKuILQyWPkFBVitLNQYzgTxoLXMTaSytb9F2Ysco5p4Col5cedjqYv7rE4Ch3OZ1dO/nGaGk
	TG+TVAXew6QhFYhyAO/eV7lwNMzhKvkQstCdh4uaQo9CegXpP/vEAFDCJo6W3kcZNs8KCEdSQOq
	4ZQGEa73Jb7oHMiCwehNKJXsFmy4y7MY50t/mdrT9JYNsRO2XFDoyxK5kOnOh4oUNg9sT5UHP9C
	VbABrmGOebNuDxIftbvy0ENJxXXFPuUlx59TCAbg2zSWQEkuk8jDPMKwBccedR7LawMD4foZA1g
	88npxJM4sHullOF64IoLUOqSyDAA143hg3GxK9u+DsqpxjgCFf3HBod89FzZWzdDrVlKG9EHLLb
	oa0G5ML1eQB0h23w9ogmvIJrAtloWkkls+oTHEejUrW6SDuONEnjcANSMCFPjnoScguaJWFCjzc
	be0Q2C3WhoV46K3Ix+O6jGPTvJU99vDN4icj+IMUUqeuggetglpuYL5HOoeVjOjHHUwffb3n28T
	ayWKpCpHTKDlvXJIpCZyXDodbzMxzwAiIecPlRla8lgQr6SFZvAXZ+N4Sak0jo24KRR8RP9YMCt
	0jaWZJggCOmALQxIAFOwvvACOi9QcRbx/eU6aSL5aMH+r
X-Received: by 2002:a17:90b:5186:b0:3b5:35eb:5e85 with SMTP id 98e67ed59e1d1-3b5e0539971mr8842719a91.2.1796643824074;
        Mon, 07 Dec 2026 03:43:44 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6166c7c72sm7574903a91.3.2026.12.07.03.43.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:43:43 -0800 (PST)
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
Subject: [PATCH 1/2] ASoC: fsl: fsl_aud2htx: Use devm_pm_runtime_enable()
Date: Mon,  7 Dec 2026 18:43:21 +0700
Message-ID: <20261207114322.491638-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207114322.491638-1-phucduc.bui@gmail.com>
References: <20261207114322.491638-1-phucduc.bui@gmail.com>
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

Replace pm_runtime_enable() with devm_pm_runtime_enable()
and remove the redundant remove callback.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/fsl/fsl_aud2htx.c | 24 ++++++------------------
 1 file changed, 6 insertions(+), 18 deletions(-)

diff --git a/sound/soc/fsl/fsl_aud2htx.c b/sound/soc/fsl/fsl_aud2htx.c
index 06b25ced91bc..fee8da3f3582 100644
--- a/sound/soc/fsl/fsl_aud2htx.c
+++ b/sound/soc/fsl/fsl_aud2htx.c
@@ -228,7 +228,9 @@ static int fsl_aud2htx_probe(struct platform_device *pdev)
 	aud2htx->dma_params_tx.addr = res->start + AUD2HTX_WR;
 
 	platform_set_drvdata(pdev, aud2htx);
-	pm_runtime_enable(&pdev->dev);
+	ret = devm_pm_runtime_enable(&pdev->dev);
+	if (ret)
+		return ret;
 
 	regcache_cache_only(aud2htx->regmap, true);
 
@@ -239,25 +241,12 @@ static int fsl_aud2htx_probe(struct platform_device *pdev)
 	ret = devm_snd_dmaengine_pcm_register(&pdev->dev, NULL, 0);
 	if (ret) {
 		dev_err(&pdev->dev, "failed to pcm register\n");
-		pm_runtime_disable(&pdev->dev);
 		return ret;
 	}
 
-	ret = devm_snd_soc_register_component(&pdev->dev,
-					      &fsl_aud2htx_component,
-					      &fsl_aud2htx_dai, 1);
-	if (ret) {
-		dev_err(&pdev->dev, "failed to register ASoC DAI\n");
-		pm_runtime_disable(&pdev->dev);
-		return ret;
-	}
-
-	return ret;
-}
-
-static void fsl_aud2htx_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
+	return devm_snd_soc_register_component(&pdev->dev,
+					       &fsl_aud2htx_component,
+					       &fsl_aud2htx_dai, 1);
 }
 
 static int fsl_aud2htx_runtime_suspend(struct device *dev)
@@ -294,7 +283,6 @@ static const struct dev_pm_ops fsl_aud2htx_pm_ops = {
 
 static struct platform_driver fsl_aud2htx_driver = {
 	.probe = fsl_aud2htx_probe,
-	.remove = fsl_aud2htx_remove,
 	.driver = {
 		.name = "fsl-aud2htx",
 		.pm = pm_ptr(&fsl_aud2htx_pm_ops),
-- 
2.43.0

