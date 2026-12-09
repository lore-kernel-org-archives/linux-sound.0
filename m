Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823466;
	b=RTwIG4GQoYD3wOJuhlz0KU92ahp/BzI3tStuN7xgNTpEXfsGlOyjza4sSZ0IuKLUG2EK
	 SfdDg8O0rW8yML30piRUz7USbE9o/Qin2covTTmlz6FDXjFFmNd1IgoECkdN2kKXFibD/
	 hS8mG+KO14CCRqL0K/n/GJbqEiRyEsNfBmvFz1JE0ZRZ8wREqxF0KH4xM52Jq8xgX1JKj
	 WQhiUnOteA99WL5vwgYngz5CqHd1mOJxMoV5fQ9Desp4EMDyT2ltnQsVQSLLvzgYMRjkb
	 +iNrS9rymaX7p2aEF/on75lwdiqYNelD/RdO+skJN//vvZ00GZ3JMZgscT60BNIWCtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EX3Zc3qjbeMEsmQXlQvuc8Q/DCsnm2XWuirn/2aeLc0=;
	b=083EYAx/BWAM3fXMQVwD3DPgTjp5UKxxKuC8Ax5nZwXfYu/9LY06yOerBNNVQVlYAQM9
	 4VCDRrxQI5heqWcvl/k9Pm9BgSynLin5p6drTe5YUX1K1nFX6R3PY4JXw6ka00yoTgNbC
	 iCrPWNr7zbWOdYJC5kk+NtqLFP6YCvNx/HIaD6fXeTHJSRHapdc1LIFeXUIK21EZ6Fp6r
	 aj/gYimHwqy6n2DuYngGezMTHeyqAh4w0Cr7dFQ1iLZSUS0qNSKUmTE/z4xp5O5EzzxpP
	 nE13oI4aj1KhTp2/kzl+tW5JdSlMTAEnWbhoBQlk3EDEmQkTzyLeKOZEL+3lJhOy1PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MYL2NjaF;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8ED7606A32F
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 13:37:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8ED7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MYL2NjaF
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3282db206d3so2065719eec.0
        for <linux-sound@vger.kernel.org>; Wed, 09 Dec 2026 05:37:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823465; x=1797428265; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EX3Zc3qjbeMEsmQXlQvuc8Q/DCsnm2XWuirn/2aeLc0=;
        b=MYL2NjaFw7c/cKCIZT0RBhUVqVRq/BNcOT4HnFaKC7vHi1Ddcrvy282afdkw2H9AoS
         LRT0H4UpykQ8cwJgg5zdkjXLjU0EhMAZbJ4xZSlcUv1yOzjStJnTLJTrC8OJNRvyXD6Z
         DNQFKwgvKA1s2tfqDXc+67EcEeO+sfftmqilgkoc6qE85f8uIQdIX7jklz87MIn3d7G6
         S8XnuveYmKgVaq6Tq0pQtsSDKyUtjOM5BYki421XhVzzVkv/lhJAiDuzx09LDzGuMqBf
         fIgIFpGuN+sDifZ+ROBdv9Pi8D+PJAOVuuzOjdsujxpyNevf0lyl/dj7MWDS9p/zC0uS
         V19w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823465; x=1797428265;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EX3Zc3qjbeMEsmQXlQvuc8Q/DCsnm2XWuirn/2aeLc0=;
        b=SfhzQUIBcNECNPctVrw0HesjPzeeedUkAYahC0zKzQCtkmKsDyZVullyttseWV/yxO
         8MCqjcTAl6TwJfcsoMYNU39IPJEUINqto/NvCGBppK3u0qhf4M2wEAnPcWU9uQbnBYnf
         j0Ov5a/QSBjti/3BUK9zUX01fiI0NQp/+5eBJHfUBwl52TQvstF4D0ZKYtN3j7c+W3CH
         x3xmf/U/qtYZrGLXaSYsZChXLCQYbvyU60LuOP9QkVxP3pjNEGf8Leb/YAiCZrq04rWR
         HvFpCqNXqGCiPhJ6nY8lMLYAqIVckGp0GsreylpSUsx2KkmQhxt9bvDV+q3POcKXcuGW
         Qj3A==
X-Forwarded-Encrypted: i=1; AL+hErGL0WPzEpe3fdE2Px4us/q2DF4LXCYSmNmV+qendrYEHDwxsVc7KBxZMsuDjrmKgjo3KQVjiBjW2t/KIw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFZBnTmmKXTGAfydRDh/W0zsIxAbIcE9n56jQnx0GXub3IXNbi1
	xBtQrUHTVNobyrn/VPTjIJFAv9f0dYIWt1H66N5vgCNH7koQonUXqBx3
X-Gm-Gg: AZFdTZdPo1pN6NmOVpT2WBHcGrJr10yVZ4VF3+cuVdLQPkJW0MByE14K2JUWkyQWm5v
	wFNaCnBXctBP66f8SIsDJ4D98+wb47a99385bKrOkITdRR8eGbp7AbJ3xHKyTalZLgfPjST+iOv
	lBvs1qLmxMvu9avvtIxEThQwKkvfFDjt1+UHORwmg6ESkFQxQdCLDWer+MYaiIS14TK48zCWwpS
	UKnwCOvSVF3bXitheSQiB+nAv6XF+67WbBUdxYLykqQ/i4MBbBxbS0/JQtatJndHCr+7+GrE3bB
	0zWnwhw6LZyIgbzX6ss+pkQge9upGhNJqAEIKiTvXykLqqWzB03L9oVG2WP/BipZ4njqMH8f6IL
	NkrfcYiHthGm/MK+mFD91e0pao2iecBKr+bzY8npfcthHolq66TtGLKl7zgWbSuoUv7ytds9b0Y
	Ais2Y8pjRgYJ6D+QAn8BY+tRteYiG7ovdfExTQ1PhFvQDCrbLxojUFUssQ5z4gk9FHY9QB98cuh
	p1e3AImwSO8zc+KLvjYAbv812FZghaGd3N86b2xqOhGVf0ezYSuTbAWRcMMQ8ziYsI4bz2lwTta
	G/xGs5ypin2+eZ1puHxvVvGgUiF9FQ8wdrCEbChc7PZlczPJAxshyrc/FAd8TeRajRarrvYdfyu
	NabUECqtq5GIVSGPWFpNVbS7yBVXgaAWjxjOfulHgruoL+Q7ZlQVvWILqKTeV6WahUzq7OiJdR/
	BiHB1pkVCwfK/PEhMa9B9rJw==
X-Received: by 2002:a05:7301:1c15:b0:382:8358:9e03 with SMTP id 5a478bee46e88-389bc344b58mr2927041eec.17.1796823464902;
        Wed, 09 Dec 2026 05:37:44 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:ac50:3303:1047:e03c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc17c7sm10727794eec.22.2026.12.09.05.37.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 05:37:44 -0800 (PST)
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
Subject: [PATCH v4 09/10] ASoC: amd: yc: Use devm_pm_runtime_enable()
Date: Wed,  9 Dec 2026 20:36:18 +0700
Message-Id: <20261209133619.1215-10-phucduc.bui@gmail.com>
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

Use devm_pm_runtime_enable() in the ACP6x PDM DMA driver to
automatically disable runtime PM when the device is removed.

This allows removing the remove callback.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes since v1:
 - Enable runtime PM before registering components.

 sound/soc/amd/yc/acp6x-pdm-dma.c | 21 ++++++++++-----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/sound/soc/amd/yc/acp6x-pdm-dma.c b/sound/soc/amd/yc/acp6x-pdm-dma.c
index 3f8c73a1f182..99977b44bc9e 100644
--- a/sound/soc/amd/yc/acp6x-pdm-dma.c
+++ b/sound/soc/amd/yc/acp6x-pdm-dma.c
@@ -381,6 +381,15 @@ static int acp6x_pdm_audio_probe(struct platform_device *pdev)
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
 						 &acp6x_pdm_component,
 						 &acp6x_pdm_dai_driver, 1);
@@ -389,17 +398,8 @@ static int acp6x_pdm_audio_probe(struct platform_device *pdev)
 
 		return -ENODEV;
 	}
-	pm_runtime_set_autosuspend_delay(&pdev->dev, ACP_SUSPEND_DELAY_MS);
-	pm_runtime_use_autosuspend(&pdev->dev);
-	pm_runtime_mark_last_busy(&pdev->dev);
-	pm_runtime_set_active(&pdev->dev);
-	pm_runtime_enable(&pdev->dev);
-	return 0;
-}
 
-static void acp6x_pdm_audio_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
+	return 0;
 }
 
 static int acp6x_pdm_resume(struct device *dev)
@@ -448,7 +448,6 @@ static const struct dev_pm_ops acp6x_pdm_pm_ops = {
 
 static struct platform_driver acp6x_pdm_dma_driver = {
 	.probe = acp6x_pdm_audio_probe,
-	.remove = acp6x_pdm_audio_remove,
 	.driver = {
 		.name = "acp_yc_pdm_dma",
 		.pm = pm_ptr(&acp6x_pdm_pm_ops),
-- 
2.43.0

