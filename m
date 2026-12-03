Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291199;
	b=M19igehgSZMiiEUNvcBoZHClodXagRTIBNQexMGQAuTU62DJ2eQ6FkBhGwbuiziEo6n9
	 jGfoZYT3a9twagsl92dYmZz92X6KW+iEYGXWwT5uDa3bMC1s8qHW22w62cDgVMOzmrDQW
	 +QLsyL3QwyfTHjs5gf5o3Y6WzlmOeXo58kg1beey/gfm+L3usxULIcj4eyls6EMxjLH9x
	 V/BKOuXiMtv+zZXku/XhrkFVSb5E8IaWiGau79LOnxcyxj0LpNTdeMo8NvKvtZwikSjhu
	 YQ9rkXkBc2WfdewSQLYCAveE/RAO+sjfsxAiSzmAe9UXKeylcHPCHDeXreyRhE1lUug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291199;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=C8zaI34PhKrse68oJYaobasmtJuvJufHb8XCB79UkwM=;
	b=FD+IBBZ2w/FxrU6Nkrmf9cuaXIOFDJRyBxT/yji0R4NngTcw5hO26k2CgQl/oFVOj9tQ
	 za+Px0PmfppkNmDlKxllkkTq879YJhdnGyaEPYhsPdP6h5crvwuJr1BwqQGhHi0MLxPeB
	 AT6G0JoClEnwdTGy/Ak6gWiScJeUsZUS1svzB9OxqS7HdHockOVbOgaZu/GEALrt7WD6F
	 a5IaVrTLfsQH6h3CRdCfHf0UmMg8++ezmJ5R0U+o0q9WHp7zxpwtR+TqZVzYxdAvr7qot
	 xEqYaBl8Xv6WZjR6ywFnqg3jpweTO8AYfikGfO3ckcCXSbTAs0CGfip/OizpBtLpt/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hu8cWau9;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18BD6606A337
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 09:46:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18BD6606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hu8cWau9
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8b6b22be970so5400448b3a.1
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 01:46:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796291198; x=1796895998; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C8zaI34PhKrse68oJYaobasmtJuvJufHb8XCB79UkwM=;
        b=Hu8cWau99kEfdmyRYGC7byIox0nMGfdcdwHejeks9J2+afI5W2IY6/GaYJXiKeCqyk
         XggYIawwHAv1gur62P6lyKDACWtqpfe/t6IgUMyKTuITjcHoOPfyN0FkfpbqAyh5ro11
         MP1L6ntTr71r8QfHe0SFgeAT0ljNzWIdFIpLJlzMKn324quMTOl0/kxukREQ4aIRg9C9
         2crofOMFx6krSI4sV4Om80dJpXVXik8YJzzra96hleQIW9cirOYJ0BQpFcmyH0HjdFvl
         nZTGzi7M51v+wCd4z7yTjKSS2eviRt1B7HqQF6E35qEsiNhHqhstrtOVTRAQvhu40aD1
         2+XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796291198; x=1796895998;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C8zaI34PhKrse68oJYaobasmtJuvJufHb8XCB79UkwM=;
        b=XXOlusFbPxNbO66w3UEe42rV8qj2KhrCFnqa92Q9t4tbPjWfcNysYL4Rvt0UH15XOo
         WJe23pYN7kU8pJdif3cl6wQMYg4MJcGqivGCN8q5D3aYsMttSbAJIvf8iZAKHHXmedMn
         bLlKTKxSiuQ7O+GniDMH7DK4Bu4jZDqK29Y+C17pNr28uWj1Guc0O5ihHN2xfxNgW9DG
         AgultjysZYJ2Lm1bescZ/CWfiOxbso0v508/ImIuWmdeJGTqa5pcXhmyq4AVhxRwtSUx
         RNNCwDU8k92accepuGxIKvqqDI2Q5AmNt7bmKXkVbI4i+1Skl2WE/C6X/zL43n2IjoNW
         MaDQ==
X-Forwarded-Encrypted: i=1; AL+hErEKvcAdvUO5uwn0PUwPhgMlF3iwDoL5cYaM9xdTXxCAN6wv7WOwRaFHoWcxoX/vmhEivdznC+1DoFaxgg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/dSPuyQ/Ygtm9NOCB42MGGzl5LcMvoIwbsmv20eGRC4G5m31ut
	0VWjpxVwNItOHSl+yF3+sO91BNGSE46yaqaBeHFCLxVNDJVTtKQkXdsW
X-Gm-Gg: AZFdTZfO50ezi5ydos9W3DrAJKyEgkq7ifiyHtJasOJz4WDn92L6BhjgsHOTsmGGaKI
	OHQODHHzta20/9SU9aMJYdReNaBfS/cNo8Zu6nguZ7DU7ZKJPhYVC0hAYJW0lOWPqu3qzVkP/Xd
	t0AnpFn6RWeDC3426ZKcZrDBfY36vWRBN3X5DZCROU0GIlJ7ilNS4JMFbT4zl4oszUOgZidVdVp
	XroJFfmA7I6UJ6TalaCY5BkakAJaHnMxrwPQNmQ1dgp2eeE8QPR/jDUayVuvDJZqSGzPSWItep3
	rr7u5O7RnO7idmG0ijQiTeHuJ9FteOEDRufBUOMNtMs8Oj2eL9aWWwwIKM55pi3i9yucfBBjS6P
	pCSugLB9yIJKd0PmV9f2umiCsa7g299ni23P/OXRHVZcK2ExEMMQIuktoyYAuzl9gUIH+m7BRtk
	/QSyuLr7kByr3SNh2CBnv12Z+VLCbbsMrWj+qRRq9D0ImFfMsgxgrIScXtuBSL3CTQrT1IMaCuL
	ofVS7lcXRBT+i9FgJftB0AdDWFlPxoSSZwezJFMrJaoUw+AktLP1yxQxHyhxerH3Q3KmbUkZSpJ
	oFoxVlSMV993ColQmcD5RrCPU2fEEKSgTgF94FN3yJewZC4qIAvylvJmWYaAw+pYkiKqasHyA+Y
	M6E4BqlG6Wg0lfAdfIbw7b35nYTIFvmrsuadEyDPdl2uWbjb9a9URKoY75RPgxpxkCA==
X-Received: by 2002:a05:6a21:898b:b0:3fa:cfec:2270 with SMTP id adf61e73a8af0-4014cb3ee4fmr39275339637.14.1796291198150;
        Thu, 03 Dec 2026 01:46:38 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cdebb45c972sm14875158a12.20.2026.12.03.01.46.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:46:37 -0800 (PST)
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
Subject: [PATCH 5/5] ASoC: amd: yc: Use devm_pm_runtime_enable()
Date: Thu,  3 Dec 2026 16:45:58 +0700
Message-ID: <20261203094558.26423-6-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203094558.26423-1-phucduc.bui@gmail.com>
References: <20261203094558.26423-1-phucduc.bui@gmail.com>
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
 sound/soc/amd/yc/acp6x-pdm-dma.c | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/sound/soc/amd/yc/acp6x-pdm-dma.c b/sound/soc/amd/yc/acp6x-pdm-dma.c
index 3f8c73a1f182..5a6a4c8b8af2 100644
--- a/sound/soc/amd/yc/acp6x-pdm-dma.c
+++ b/sound/soc/amd/yc/acp6x-pdm-dma.c
@@ -393,13 +393,8 @@ static int acp6x_pdm_audio_probe(struct platform_device *pdev)
 	pm_runtime_use_autosuspend(&pdev->dev);
 	pm_runtime_mark_last_busy(&pdev->dev);
 	pm_runtime_set_active(&pdev->dev);
-	pm_runtime_enable(&pdev->dev);
-	return 0;
-}
 
-static void acp6x_pdm_audio_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
+	return devm_pm_runtime_enable(&pdev->dev);
 }
 
 static int acp6x_pdm_resume(struct device *dev)
@@ -448,7 +443,6 @@ static const struct dev_pm_ops acp6x_pdm_pm_ops = {
 
 static struct platform_driver acp6x_pdm_dma_driver = {
 	.probe = acp6x_pdm_audio_probe,
-	.remove = acp6x_pdm_audio_remove,
 	.driver = {
 		.name = "acp_yc_pdm_dma",
 		.pm = pm_ptr(&acp6x_pdm_pm_ops),
-- 
2.43.0

