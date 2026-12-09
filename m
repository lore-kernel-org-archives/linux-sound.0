Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823451;
	b=YbSjApiMtz/3aF84URZnXDeeCWnwXe6FJWBm5lAURjoCXQZGfGBFfaZ/v0Zf6EBnJtdb
	 zDcnGoliDyWFB9jp6jYPW8eSdDkSrZiURTDFrsFMo8Do/98cdErERVEf3J9IZH7F+M2rn
	 Dz5pVk7vdzHRuspsFRxyLv4/tcYFqhF5n59FynqgdaE9brwOqbF3DizHh/qTJhEfFG4qx
	 udY+egclJKy/16Z1WdhXTZka6T50MHWGqq+K2S0jjnB16+w544wk7LDJOD92hxD4NZmSI
	 pX93iDPPImcj3DOiqDeSYV8LFtX+ggA16EtIcFD8g61buD1cZXsWudKibUXI0apUs0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823451;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/c0FrD5q1/92hlhmt8Z41xpG50giltLwKb/a6CjTH3Q=;
	b=LWWQ0hqyA0bX+xcyJ8t8NOYTLcups6qvsTPtvH5jLiHGXKtVAP8vEdfObeOJWaa9sC1P
	 WqHv/7uWOThOmkjAEM39PdcLZoF8OdxVsdBMoEECykvDDfoOeVPS1WnExodCvW4rAsYCC
	 cxroKWuNCp3br+jr7gII6Ne5ieOQaz6dFlXhDbPoekGeaix6S45EuOmx7P0uwYxOewgEU
	 qLj3E/qOA6vaSZgR/y4x9mBd4l9JpD5LMDDvX67/ApyZ3CV18Ggtsxa/JJAXd5VXoFmXF
	 Blr+J+LviLKalMyh5YAzQXODItfogc35RCM/P1QVvkzHYWaHKwLoDdDOg8dvEV6WRVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lRN9jWT2;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81175606A32F
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 13:37:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81175606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lRN9jWT2
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-389b2887035so1039774eec.1
        for <linux-sound@vger.kernel.org>; Wed, 09 Dec 2026 05:37:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823450; x=1797428250; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/c0FrD5q1/92hlhmt8Z41xpG50giltLwKb/a6CjTH3Q=;
        b=lRN9jWT2tsN73Gxr2bChcZI57oLljeDD+K9NOu/Pa79klERzjevLRUecm3BdXORr2M
         NIiG6gWJkbTQzpQS7X0AevMk8d6gO/AOAq9eT5bvil1JNl5elM52eb2FqHZr4GTfnSWl
         TYIaqagprBY5X25wxXJhQ6aRpeS15z76V0a1sIdDKl994Ke0vx2IUYjHvXg/BoRvbOaM
         gru1GPq1lgsJ0HHBTNmB41nBUYNz4/p4ISsicZf2X7v6ahxSIPZL40FPl2n/f/og5YAd
         Iv39fMqkNQQRx/9z23UBi62JFCmFvgAtt2zYfpeEg6aE+EpweV4v4QN0lhbtU5IFtqwM
         ATqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823450; x=1797428250;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/c0FrD5q1/92hlhmt8Z41xpG50giltLwKb/a6CjTH3Q=;
        b=nrIhz6TX/7caQQY/m4MgirXeY7V7a5ZWJWh3qNollOADmkzjs6gbz6/jN60nCHXrW8
         LWKq9b96y48nUSjjBPpdd8BUx+JrHyxKe12ob4MROuja6DrsitCnGHKefIv0ThW+GyxH
         ALn7tSdp9rmfgWrYr7dqvlPpabverfwqZ1OsNEnOME3ak9zuz/0L/qmu0NEM7FTfas+9
         hl3ZU95/ekOBTxjLlJRg7bkhBgg78duFG614yZUCu4v4YOjCIvpvo7L7ZdD4dZRjOLZL
         qo/09gcrUwtI+pUrWh2XZbJN4EPUrbcg3BeupzC9uEAPr7+ji0P2r36KLNHLxiWu72Jv
         kb9w==
X-Forwarded-Encrypted: i=1; AL+hErHv7k/cKZolIS3yaWlkTKso9ni/evav3ErgrXJl6wSk+KgNf+wFA4CjDM6DNAg7hsl6Ba+kyqVHKwDJdA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFOYhy+izBfhapdWLhjH0wlC3gKEUOkGvHrep7ur/1oPOT+He+S
	ikieKbtl6lngPQLs87hCRyUSPruLLksVLTk7EdiHLTqvmrXj0vfV0RYk
X-Gm-Gg: AZFdTZe/6vbgRzEZ1XxsvVEpfmcS+ZWlHZg8LOW8V65W/Pk5UpPndK7YpMi2cx+YNcI
	895yvEJHv/w0DJv871p/ILNvsYlj/OtlCoDtXylyDWcxDeUnGxkvtrrD9TqeeaD2Wpd90WOZd8L
	W2+D9GX6DyVhiEPdYzSvMUZFx4J/8JT+9JVBoqGfPFQNdn1HhtpvFAYGMvLy66+fAlBo4zhSit2
	N6Upz2OCleYwOog9rM1B9/T7icOk1xBUxXfddUftdZjLFjyD6Y09+pWzpKrqyLbY2RQUKkWKAgZ
	QXn6wC5dcRrcXkLhGU5m5nXqsbUS2YGxj69miCr18s2BKkHvT6pt4BEP3pFyuWKGItQE3zEPNh1
	OL7P92EQBTSRgLh2kqral0yWL4dPwa7DLaO5WRKrMnNJv3CjmgUdWHXNgObEovaRa1yv9OCTXMD
	uIhVO4OqPqO26gE3naFWft3RLiGo6uTJSY00/JfEajinegBzp0Qza6yakWTRJNc/QET1BHAUudo
	jFCKn5I3zPkOpetkrCqV0FfilnPoUI6gr+t0vthzX4vFeFEhFPObRm70dbU0y/SJhkK0aIjv8/a
	lihr/qHUKZqBc7ODk3gKU5KPyKXW/epzcFFsALWsT94UTewtjb+GuSU0odPmJFSCwQeHX+mDlpp
	wlfbNX9fsC72g8p1vdRVsHa5h13tha+Jx7lr2wH4AxFoCdib3vh0ebRkC+SGCt+YYOh2FWztZ8M
	XJ
X-Received: by 2002:a05:7301:6482:b0:386:c960:278 with SMTP id 5a478bee46e88-389bc579df3mr2793530eec.17.1796823449670;
        Wed, 09 Dec 2026 05:37:29 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:ac50:3303:1047:e03c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc17c7sm10727794eec.22.2026.12.09.05.37.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 05:37:29 -0800 (PST)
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
Subject: [PATCH v4 07/10] ASoC: amd: vangogh: Use devm_pm_runtime_enable()
Date: Wed,  9 Dec 2026 20:36:16 +0700
Message-Id: <20261209133619.1215-8-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
In-Reply-To: <20261209133619.1215-1-phucduc.bui@gmail.com>
References: <20261209133619.1215-1-phucduc.bui@gmail.com>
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

Move runtime PM setup before component registration and use
devm_pm_runtime_enable() to handle runtime PM cleanup
automatically, allowing the remove callback to be removed.

Disabling autosuspend during devres cleanup can runtime-suspend
the device and clear ACP_EXTERNAL_INTR_ENB. Set it again
before pm_runtime_set_active().

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes since v3:
 - Move the ACP_EXTERNAL_INTR_ENB restore before
   pm_runtime_set_active().
Changes since v2:
 - Move devm_request_irq() back after component registration.
Changes since v1:
 - Enable runtime PM before registering IRQs and components.
 - Restore ACP_EXTERNAL_INTR_ENB in probe functions.
 - Remove redundant error messages.

 sound/soc/amd/vangogh/acp5x-pcm-dma.c | 23 ++++++++++++-----------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/sound/soc/amd/vangogh/acp5x-pcm-dma.c b/sound/soc/amd/vangogh/acp5x-pcm-dma.c
index 8b09e66610b5..df708da12cd5 100644
--- a/sound/soc/amd/vangogh/acp5x-pcm-dma.c
+++ b/sound/soc/amd/vangogh/acp5x-pcm-dma.c
@@ -400,6 +400,17 @@ static int acp5x_audio_probe(struct platform_device *pdev)
 	adata->i2s_irq = status;
 
 	dev_set_drvdata(&pdev->dev, adata);
+
+	acp_writel(1, adata->acp5x_base + ACP_EXTERNAL_INTR_ENB);
+
+	pm_runtime_set_autosuspend_delay(&pdev->dev, 2000);
+	pm_runtime_use_autosuspend(&pdev->dev);
+	pm_runtime_mark_last_busy(&pdev->dev);
+	pm_runtime_set_active(&pdev->dev);
+	status = devm_pm_runtime_enable(&pdev->dev);
+	if (status)
+		return status;
+
 	status = devm_snd_soc_register_component(&pdev->dev,
 						 &acp5x_i2s_component,
 						 NULL, 0);
@@ -413,17 +424,8 @@ static int acp5x_audio_probe(struct platform_device *pdev)
 		dev_err(&pdev->dev, "ACP5x I2S IRQ request failed\n");
 		return status;
 	}
-	pm_runtime_set_autosuspend_delay(&pdev->dev, 2000);
-	pm_runtime_use_autosuspend(&pdev->dev);
-	pm_runtime_mark_last_busy(&pdev->dev);
-	pm_runtime_set_active(&pdev->dev);
-	pm_runtime_enable(&pdev->dev);
-	return 0;
-}
 
-static void acp5x_audio_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
+	return 0;
 }
 
 static int acp5x_pcm_resume(struct device *dev)
@@ -504,7 +506,6 @@ static const struct dev_pm_ops acp5x_pm_ops = {
 
 static struct platform_driver acp5x_dma_driver = {
 	.probe = acp5x_audio_probe,
-	.remove = acp5x_audio_remove,
 	.driver = {
 		.name = "acp5x_i2s_dma",
 		.pm = &acp5x_pm_ops,
-- 
2.43.0

