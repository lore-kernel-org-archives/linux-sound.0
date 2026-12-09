Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823437;
	b=wDnGrwZptoknBubTmEek5brxekGwja/WAAtcmvFXdiPgqPvckdaSUxq5nXi4YM0P0afq
	 owf9W5EcxOewZZk9H1vXdRlmVngnxy4nCb1m4a5KyW455aJ3JmEij+G8VId5X8nxK8sRC
	 Xhh99Vj8MrwaqyyXKKqXxT38d94HU0nCTty7NPoOwG9x7JqbFXDwkzqmQRgyUN34q5ueT
	 BwoVBbbM0Tj19PcB4zjY6N/kVqef0nD96YnZIrLofmguC9jwc3idUOQMZvs1pPoUh5cm9
	 S91sUi5NLCttu06P69f71yP5zotvQlWbfIgLMCRsXf5T/N6BGL1U07oDXaHUJ1bpiBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823437;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QVUejzN+qJnVNwnktdnd5Y16i3r+hUtOn2wEoexZW+4=;
	b=jMFTGbchOHfL+DpXEA47FQpahbDOMi5uFMLLHKfl3N1a81Dzz/iujl0II+ms9vHTSpsR
	 pHkU3uj3ytUG7kclsLlZhPl4zo+jgu65OE6b4Pcld2QeBZQJDG4nmRalUftSTWPtRv8C2
	 4NP9LI2ejhSTF84NowO3K6pqSiZERj1dT9iMGeuB5cUWq3ss9huWAzxdLFnakLyiBvcXS
	 I33bmpvaOgqM4Fn0hXbsNE58Qz4iwnJOlP7BUVuIwlxxzeMJhaqax0mtq4du3v34dKvoV
	 sHQvjIgNaItCOarmH7uDznpRb2KtlP3sB+ghxqDSJkE0nvFyjSWVmQyunvlOMPnS2WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WeEhy0Ss;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 321D9606A33A
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 13:37:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 321D9606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WeEhy0Ss
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-386c336eab8so2132454eec.0
        for <linux-sound@vger.kernel.org>; Wed, 09 Dec 2026 05:37:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823436; x=1797428236; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QVUejzN+qJnVNwnktdnd5Y16i3r+hUtOn2wEoexZW+4=;
        b=WeEhy0SsU0AbA2fVP84HHAeaL0/f1tLBkD9f2ejPS4xlDBXSj16rRMlvyerAwIk2+k
         scbA+ePPtwPKSw0IqBhtQJdsLZunlxdKJ2JqWdBihpy1Z4y+lNcNZ23/m+cyhCTqWL8Q
         iTlYv5vrkWzTFJqrxiIl3TcbdONAA4cOQI0IrSO/EcJwiXEzg7Z9Rj4m+y18SEPYVDBu
         vAWJiCPAT87LUsDaZPjUzfYiENYNM5YuUJxN7YNzboYFwjr8PpxNXRshrm3uaPfQoKtg
         39tZZ59wStkF9LocoIPwJyfv1rwD8YtHnzW+2sDUeOWkw4CNih98dH234zQ/z2NC+Scq
         tcgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823436; x=1797428236;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QVUejzN+qJnVNwnktdnd5Y16i3r+hUtOn2wEoexZW+4=;
        b=al7nnVF84UYuNc3081yE+sahGFq/P4K+EcKncc3/OzUL/wCdnPR9UU69lzqUfJSz3s
         hjMiE9VzcTIkYHRxEKJ3EGwyDbiWqhYbz48xN2GeeVPlIsd1z+shDhiNoVXPEEShuZnJ
         z3YE2WbV5OIH7WvgQYwJFl/b+fABnQxP8oLo4Huh1/0g/l/6MFR9e2wQ6gjS5wF+DSO0
         LrcLtgRf3sg/ehWUYkyQISzU5Lx7Ut28RkmvZFGB6vy9R5cIrYFv3xY4L8ishCAgQW11
         MfKVFKYbIqtQcAzT3xGi4iZiU6qPqvrdOwZ5LjB6w3qtezsJp0zzR3BnvFZMBBkV6gA0
         kupA==
X-Forwarded-Encrypted: i=1; AL+hErHJCBQ/jsg52TZNurb0axUxGwdUrIykvDOu7uVMTWKP7Ofe6v/dl6FTLWt4CMrCIAQO2sxOw5NtkeGzrg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEkpFcY2jZByhrTPFo6d1iY/z8ojUdjVAUMxP61Ei3AnpCnPgKN
	vLk+8xG545YbokxAguPMXH9FVIyNpPfQuWHcoR+X/zWrIA8KExBCGWsz
X-Gm-Gg: AZFdTZfHf63ptbj/1R6wLDTCx2MXZbEUoNoRbPqEr+bVUHrvZrHvO6hUmlhOggxZLNk
	WIhrgjAgupJ4Id2c2sufCiL+NxkYjjdCa98d+eRmB89mf74lXEAojk+plaOg7YWtHITFuQGHd9Q
	whSaBADQm16C2EtTvdZyvkrmZcpvNq4XwFepyb+lU6Cf+49ebo+uAI/0GthnDxuOcdf5qVyWYY2
	3hbr0t3uXkvlH0fTQYHVh7ThZkkcY7kbcNySfU0QPteaV5AJ8EQhNbi3EVJRjIsffCmw459ls9k
	+p2Or5ZIXdKTIq73Cne4Q8OVYupjI9RCanWwXz+v4ci11f3OYOg7gkhWMaxJFr4hnenC7RkklDQ
	yADCI7QQhagmV9NsokA2wMZQabmwklKcU95rjoY6szWo0TiIya5VmCG5tarvmv2nrsNWliuboBo
	QR8M3fsYz4aVmJL7kFLq3HZssGqfNHKjL6JzD8RmOvwbBHmuXEVcETIfmST9gxd0Qtu/q3neTtr
	9ff19Ouq2ffNQ7xRPkCvh9Hd1rhfJfOr3qe4RLlI3Y72c8mX1s8f10ElNSf2r0mlxSxZiZ5R0wT
	mQntP/dKyHM+7U2r/Tjkhsle9jwNuMKDwcPCOReaaJS0Yd9loNwnFwzWUhxrGHfyn7TtV8mHBLd
	u4JqEc+ApnS2pkIdppwgIwmWkUmAK2m88TJ6pNlLFs8mbMQ4qrQwSfSGiBz1Yg8ehgg+RltKD5b
	ex
X-Received: by 2002:a05:7301:1a86:b0:36a:2f6c:490e with SMTP id 5a478bee46e88-389abed3750mr5871807eec.6.1796823436138;
        Wed, 09 Dec 2026 05:37:16 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:ac50:3303:1047:e03c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc17c7sm10727794eec.22.2026.12.09.05.37.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 05:37:15 -0800 (PST)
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
Subject: [PATCH v4 05/10] ASoC: amd: renoir: Use devm_pm_runtime_enable()
Date: Wed,  9 Dec 2026 20:36:14 +0700
Message-Id: <20261209133619.1215-6-phucduc.bui@gmail.com>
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

Use devm_pm_runtime_enable() in the PDM DMA driver to automatically
disable runtime PM when the device is removed.

This allows removing the remove callback.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes since v2:
 - Move devm_request_irq() back after component registration.
Changes since v1:
 - Enable runtime PM before registering IRQs and components.

 sound/soc/amd/renoir/acp3x-pdm-dma.c | 21 ++++++++++-----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/sound/soc/amd/renoir/acp3x-pdm-dma.c b/sound/soc/amd/renoir/acp3x-pdm-dma.c
index bea1208f1702..7a3e8fa3c191 100644
--- a/sound/soc/amd/renoir/acp3x-pdm-dma.c
+++ b/sound/soc/amd/renoir/acp3x-pdm-dma.c
@@ -422,6 +422,15 @@ static int acp_pdm_audio_probe(struct platform_device *pdev)
 	adata->capture_stream = NULL;
 
 	dev_set_drvdata(&pdev->dev, adata);
+
+	pm_runtime_set_autosuspend_delay(&pdev->dev, ACP_SUSPEND_DELAY_MS);
+	pm_runtime_use_autosuspend(&pdev->dev);
+	pm_runtime_mark_last_busy(&pdev->dev);
+	pm_runtime_set_active(&pdev->dev);
+	status = devm_pm_runtime_enable(&pdev->dev);
+	if (status)
+		return status;
+
 	status = devm_snd_soc_register_component(&pdev->dev,
 						 &acp_pdm_component,
 						 &acp_pdm_dai_driver, 1);
@@ -436,17 +445,8 @@ static int acp_pdm_audio_probe(struct platform_device *pdev)
 		dev_err(&pdev->dev, "ACP PDM IRQ request failed\n");
 		return -ENODEV;
 	}
-	pm_runtime_set_autosuspend_delay(&pdev->dev, ACP_SUSPEND_DELAY_MS);
-	pm_runtime_use_autosuspend(&pdev->dev);
-	pm_runtime_mark_last_busy(&pdev->dev);
-	pm_runtime_set_active(&pdev->dev);
-	pm_runtime_enable(&pdev->dev);
-	return 0;
-}
 
-static void acp_pdm_audio_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
+	return 0;
 }
 
 static int acp_pdm_resume(struct device *dev)
@@ -497,7 +497,6 @@ static const struct dev_pm_ops acp_pdm_pm_ops = {
 
 static struct platform_driver acp_pdm_dma_driver = {
 	.probe = acp_pdm_audio_probe,
-	.remove = acp_pdm_audio_remove,
 	.driver = {
 		.name = "acp_rn_pdm_dma",
 		.pm = &acp_pdm_pm_ops,
-- 
2.43.0

