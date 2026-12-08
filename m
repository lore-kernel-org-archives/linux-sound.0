Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728504;
	b=A48u3+hZ9tXKj5NpYpG3Zfy77DpnXgcGVYA7mo197Gis0CHDSD0Br0RA7iH2/qhMJrUH
	 oEeDb3vxvAwHV3U7Zd80i/mKVigE4t0mJMlOs2bHGPYZTPF5bIML/i6k8Je/+qeDCvWWh
	 ioXOcp6LUKmHpKkXdK8s5rSMpkKGueRyTm9nK2gp+gq3BOlfH9z5S0WoY+pUWwhj4HrFW
	 VEHjwzxO1APRcyStPWbxqAl6BjoENrCT5fiKsV+QvCueFv42qVZHnOmWhbQq9E7DhzNLl
	 2r8ZBQ1MUXddNrMF+oDOaFIAkVTWPzHu3wZa8ZxpnJLJjrgEikwZ8o7kZEjlY836BAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728504;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EX3Zc3qjbeMEsmQXlQvuc8Q/DCsnm2XWuirn/2aeLc0=;
	b=K8bYBz4Oyfa8Xr/IrNYYK+k9G0sorTej/m1LW5wo1GPCquMR4E7hBGKsUSLDb4irRMYw
	 PhVTVNyn3MhoHOsmUiVc7OOO4Ig4lQb46n1vntScDGP2GAbiu3vdwiZ7K3/YKTErgJh+h
	 ZUXhc19gQUS+SpzFYMcy9oz+fwhJidyO7h6WFtfRf3QOzdvyWt431VCjFpI2h4u0xUeib
	 8Pkv1Wji7dsaJWFwmzpAmbFfPIlAvyCpddJt2sGQqip0MtVj3BgsAXWji6P7p0hqqt6Q1
	 GtzccqrOcjqXIcCZl68ePYIhBBkzm8L2qHVdYKrYQlYwFMf3rWhlZbQ7cgxny+4RaaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0tqi2nyu;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EEDD606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 11:15:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EEDD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0tqi2nyu
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f1a4443407so24390765ad.3
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 03:15:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728504; x=1797333304; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EX3Zc3qjbeMEsmQXlQvuc8Q/DCsnm2XWuirn/2aeLc0=;
        b=0tqi2nyuWqFAGLS8oVdYsSHzBR3A3xhDRZTwwykw2GWK6P5t8khXssxQ+J/8kHNR0X
         p4Hdri0E+jmk5GLSvx68BgXL49tuK+REn/DXu58QT0I1o2qHrDm5hWFujLE7SPQyLwQr
         T+FwvIVlNURtHEs6isOetxfFHac1FvQU64QjlXTsXvOEe0RNnTjz+8fiVV3YJ92NAthY
         mxpB+zEMaJNQdKFfVRGZSFiEKzkT3CID2YBOhaD7KkzvCj4Immq5DhpX7X6fQIEaFIOM
         +i21aIDBwZ7f3ogsXhZ8SGKKyVlKjoi+qP7QDCckLMqmDJRgBXx8tx2HDcEB9yzQkC+k
         nn1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728504; x=1797333304;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EX3Zc3qjbeMEsmQXlQvuc8Q/DCsnm2XWuirn/2aeLc0=;
        b=lhyE0NLvJCsX6W9tLLZsqOCDb/MNBqdD1aejOP9fejbvIvoQ72k8qAuhnLXwuKweE1
         tNSzbRZG0uRD5D5ZyxRiIx0mb6CqYtHdI+CcG/6a/06Bs5xG4riOHSa+wDszA8ux33wW
         OpUiRipF8wYYy05yt+t+G45BgPq5HX94j4DrQq/8oloLUHbjaxDVi68gumOJGVfbDTb9
         vv8dV+FLo2Ed2Q/C8kAv+o+dEA4aI2xTtQmdHt7VY7lJzmAZpqNqFx0AiO0qKAdZwUDQ
         cMXkaFKE7vNNAjItlzataz8axKMUXDp/wjwQmiJq6a0OXJ7t+R2BC1B2gVmGVV82VtZ1
         leiQ==
X-Forwarded-Encrypted: i=1; AL+hErGymnS8pq1ymZvrct3t+FcHcUdxOlNQEPh4EZ7vvtzUT8fr1M2c9yDalliDPqAezOO5nkjWcF2L+VxH+A==@vger.kernel.org
X-Gm-Message-State: AB4q+uFouYTNtr2QRMmXuGUaEoMVe3fiE0hXnuhtyY2CcxHwLFocVV3O
	S5AgjopjAVoaaI1U2uOLQs2ZJZz3/WMnY22trvDRNuFZjv/28I2B73sN
X-Gm-Gg: AZFdTZcyXk8ld8HUpsuVgZaCVarOzxI2zqwSeBY+oPoPHtyJEuUT54ukNn9PkP0UZh9
	NsBow2GPMDfAApsvlb6K95i0N3BwKaZP7YYCl5T5HoJs1JeWBjtUXJZaz7BH8H3r2wfos3keKjq
	JvJbxqdnJn5EXNTAAItrpd71LYKaMei7veovlDMs+39N7A7r00JPHY2vUdTxp1n8x3EMSLI/osQ
	c8GdmfwKK3CJm19gSwo6ZFJgDAZkRaI19DvW/Wxd+7Y3mCvqy28aNv6Cq8z6iRjfW95QXjurM5p
	9vFEzNxL50Y1sVq6BIN3xwqDoV8/9UvwkXO5o321xF7vw3ErvoqtMnYC1KovbCM8bsDCahwaPs5
	CS7H0/0VRh4D9ztRiMsMS/pcOwTwp5JfRF021UfIbbQGEGHzf180Vdi8gVmg5T0vuFFb5Nrrtwl
	awCd86GouT11Rkd2EZPRYF+nog8b3fcNW57eSCH9vVW4sPqvhO+t0n1p9XdXrUnUfq97qvSDgTH
	duOxLi+subTJIFZQPTTgyKVarDHpDJp6/8OdaDsa5XOQgxTyinTQlDExXbRbxw5uXN+GC9a7kuK
	ZgvtY4o8M+qzpGgm/pxzByNUIL11nSp46qYrlNCM6zEXsLv02LsF4o6DeFLHHpYZVAZrNTJo7UE
	HwpUWiqIGddXd6rgEU1aN/EsmCmFFsXVI1iIg3F2Dfcha
X-Received: by 2002:a17:903:1990:b0:2f0:943:118c with SMTP id d9443c01a7336-2f1ba170322mr123558495ad.25.1796728503700;
        Tue, 08 Dec 2026 03:15:03 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f3d10f2770sm28326125ad.59.2026.12.08.03.15.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:15:03 -0800 (PST)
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
Subject: [PATCH v3 09/10] ASoC: amd: yc: Use devm_pm_runtime_enable()
Date: Tue,  8 Dec 2026 18:14:08 +0700
Message-ID: <20261208111409.59054-10-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208111409.59054-1-phucduc.bui@gmail.com>
References: <20261208111409.59054-1-phucduc.bui@gmail.com>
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

