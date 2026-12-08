Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728310;
	b=uQytZUKw+H1iWgrQbtCf83HxyhRp8oo+MqvDy+y71vNcTVLkMd79pqWOruXQy+002Wdt
	 3ZTVw6IFuorsyIzlMRBWbIsX+8s0xbhQy1V5QsMTcHGT9CFTnTWQ9kxzdNolQf8LLEaAG
	 OJ34KgAaLwFWB77YwakulQBp/wKSwzM/zUT0fSnIsccuvYBThIcYUwNl6xhf44CriSBaH
	 ovRuhQRl3aKpgNHaWxkc2vkjZCUhTv6UPoxF+EhV7EtjeLWGKTASdlnjgIpb8VzVGCfzW
	 KKl72fHMbOr0wvtZqIoWjn/HWu/Kg3ksH8z8HLgne+FKSrJpmmgfuWosBmQuSTuso+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LjKJ95bqd7k+sKEhHaz+DFshyPpkY7liQKWEOpkPy4g=;
	b=uSXxaMASSuhvVJOcS6TSOuJk1y8FoKXy0QvGaC8FnBnoz6JI6Y9W+C6erAqXNHbB8/RX
	 s+Dgm/wSQo+iyp2UYIuXW/Sjf6HOszr3EAcq8CZfArUxxB0Z3CwbJpz654smfPWZ/JhxG
	 dXQCwCOHHwdgMQjN3+SduIgqKeO6b2HVqAR/OgnTTB7Rv/peDtiQ92urP4+1gb03AZd6N
	 3U+FifP9/R+rjVQqpPKrGrG3okZJgbRkHhoadsNOxQqAXzshWnLR4dCtWwAD4cn5lawMQ
	 74UXTWmX5WkG8QrSl3Ntn4EK1lHNJ87MnLwBlRZGTdvtM8a7ucClpR5HAI1r1EdoaKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mWQumPy8;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69AAB606A32D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 11:11:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69AAB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mWQumPy8
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so1257537b3a.2
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 03:11:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728310; x=1797333110; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LjKJ95bqd7k+sKEhHaz+DFshyPpkY7liQKWEOpkPy4g=;
        b=mWQumPy8QF+SjKiTPsuU0K9Xe9AuDKHn3kb2jcmxxvU+7zcxmbTppKdqGyFhv3OFcT
         JfdqQopBZvkTIQKhmFpt0o9NKUur1CbYYkSe4gJIUZXWut0CieddyKo9qCTjzQPBPxzu
         AkM8jML+MicFKeEK++YyNxWp0twRzHOclg1YLIOFWZk4f2vk9JL6mU7zBSZQKbPTjV4f
         ToKvopGv3Knnd0XVqiZUwHMvQo1wgYW1egC0irtQaM2hswS7UWVneO9aKWyHoSxRMJhA
         /3CyghnPcNy7nKlGw+9/KRIwopUX4L9+tQitVSaqWG4eooGkT1DspEQSG3YoqYkqIAV1
         s1Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728310; x=1797333110;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LjKJ95bqd7k+sKEhHaz+DFshyPpkY7liQKWEOpkPy4g=;
        b=PQj78hTYkRD9XrHauASeVT4v48ERw8+hteEcertQVyBQANcEJw69VFcWoy1+yk30jP
         QVygHRzJLF+e49JcRyd7n52vmE6KKz/NvO44c8uP7W3nKwfNTV9akT9w6lOxW0bi+v04
         5ByLY1Dig15wqaMbNQiJj8KYivGX/OpFYdU5m0GhdEUKM4R6bTr89iBRblvH0TaxQ0VA
         2peClJjOk968gcif9acp9HVYHUq+1QwcP8NsDzCNWVj0ETsrjFVChoHSYQvpZYp+UrO5
         0BIqpDxTj8RjEkcr6gA3ax5dhKl4/iR6nqTwyMKmoqzjrq1VjXrDo6mCdnnZDvFD22DJ
         3URg==
X-Forwarded-Encrypted: i=1; AL+hErHNxcQFBVpqw7X00YhgGq8h2ncm0G831HthIvnARBmrBoXmv581YtGIJLWV4PiOZSfttf4cMH3RcT7g1w==@vger.kernel.org
X-Gm-Message-State: AB4q+uELpikUYQnr8ou3u2wNkUuCq9/hXhe/zxlxjcbBptM3y/Eb2cxO
	7YNarkC9NpI45XUEh1IVXP/yTg64YKo+pL8oNfMvipNMk6j2tggtZ+QL
X-Gm-Gg: AZFdTZd2oeZuUv1VAoulIzXZYHzNGWR5qvVNMz/lMlsFBfo551knUgatb6rnDncbDeU
	iCSUVI3X5LwHSZ2pTYK2XpvSnnUdWx2bmAzpdjVSZWtg2tIKqCdY4nmXYhJX+Cnw48rsr0hKOPi
	fNzgxvGFw4I4+/ex5LzB2/nySR3kRVirKrY/pylqeQsdq0TvDWtrArIupcIKWUR5yJlDUDCXcOB
	QbkaRWLezxutgIM9ieyqGKxbmdQLNG7Kzl1Ksyt9aJhoBD+z8Mk739psLli8fW3WDSo3t23IvI1
	rABPVjtGCUoxxh5+2G/5GCPbQBk8wXTAF6nxyWKX4VfK/floK8TxqGzCwheRjktDqVuI7EyryZy
	0Ehwfqv921mTLNa8b8Ttlr6LDB2OBhciffQpUaDdQX3SDL2nFKc9+Yhe+WEQ3c0vUpgVolNVTUp
	2ZaE+uAL55cu/LQYUbX2sAsUFXb5Js+L7FuRegUrf3VCIS/+GhCJLxT4KXt6Yjhl8AKrTcHzyXl
	iYvWqNF+IVM5DpI8mRduK2inOwdaYR/9Sp7n+Nzqyr+vNbaaNPRLzoU0tyiK8nvR6AXMlkniIqy
	FSqRuEBaKTuTiXH7aIMO3jarFECEw66A/ZEEtG1krdF3mUvX0idfhkPn/He/s6W/ndrfkZauPXU
	tIxkOTJ2m2EdirHViSdKYXbPm2WJtiKpCl7/OAtBx9LFnpvopDvJDJgK3NGZS8xExGw==
X-Received: by 2002:a17:90b:2812:b0:3b4:e3e:647 with SMTP id 98e67ed59e1d1-3b5e047e6d0mr12313317a91.0.1796728309636;
        Tue, 08 Dec 2026 03:11:49 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e0daf71c7asm4237726b3a.47.2026.12.08.03.11.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:11:49 -0800 (PST)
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
	Chancel Liu <chancel.liu@gmail.com>,
	linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v2 2/2] ASoC: fsl_mqs: Use devm_pm_runtime_enable()
Date: Tue,  8 Dec 2026 18:11:21 +0700
Message-ID: <20261208111121.58855-3-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208111121.58855-1-phucduc.bui@gmail.com>
References: <20261208111121.58855-1-phucduc.bui@gmail.com>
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

Reviewed-by: Chancel Liu <chancel.liu@gmail.com>
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/fsl/fsl_mqs.c | 21 ++++-----------------
 1 file changed, 4 insertions(+), 17 deletions(-)

diff --git a/sound/soc/fsl/fsl_mqs.c b/sound/soc/fsl/fsl_mqs.c
index d1a91b6f217a..cae27ad7405f 100644
--- a/sound/soc/fsl/fsl_mqs.c
+++ b/sound/soc/fsl/fsl_mqs.c
@@ -300,24 +300,12 @@ static int fsl_mqs_probe(struct platform_device *pdev)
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
@@ -467,7 +455,6 @@ MODULE_DEVICE_TABLE(of, fsl_mqs_dt_ids);
 
 static struct platform_driver fsl_mqs_driver = {
 	.probe		= fsl_mqs_probe,
-	.remove		= fsl_mqs_remove,
 	.driver		= {
 		.name	= "fsl-mqs",
 		.of_match_table = fsl_mqs_dt_ids,
-- 
2.43.0

