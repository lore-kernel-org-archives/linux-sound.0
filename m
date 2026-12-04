Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383411;
	b=MU4FXzEdFXLzaFiXk9/tBWTprrBx0g5XFPrQmYvtwZkkBcQ2dWCACBMZ20UmbY7Obo3N
	 Cy2m1e4eNCZi2EJLACNjWUKIDgq7DtvAruqgcXYTVHlrOrmWbmO+j1qnQW5+c5WoQb0o7
	 JvW+xgJXqjLpONjRRmCb5v+oClyyxHTmAal0rzdmerc1uifxAsE/4TLHzaQjcPoEXSWG7
	 JmKQfESPfI3dQc17QvEsGAwZiP1t5EWskFxLTZSjnH16njDINAOgWTcbkiHEnrT93OjrT
	 QskHDuNkeLzKvuJxXOo0hUezqry3jlX/Jr4OwL28eKD1Td9G/LWFDaYsmJxJo/87rAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wfMv2hs2kHbwnKnSacT9FxCKtK0HVzAqpIu5OuOYZpw=;
	b=Qu7vgJhYk9YjxwrVnfEgDEl/xsCTNpKnm9pcBmus+W6dSbIvzR2qeIOYgRhbWe9fkhPW
	 IcmSJOYTEt0Yo0YPid8+4y8OlZgOOQ8CNmZ151q0JmpgevcWbqMGRqdiBONBLtJVuCxnv
	 7vZSsT6AUcecqPiSgvWV44e73+gke0f1XiEzbisE1Rqcm2Nt9s/1tPKxCcZGGg6t3w3yt
	 TMGziYLqKwldxbFQHekMdoHOkm9P9NGKvogiCCP4VdbotdrW5jHueW5uHCE4f+VDtKZs2
	 NpxnAGX8TXwIf0cNXP6s5ijOx6c7av3EqAiMvhoEBaryWhyGaVJvQQVYu+WiLT+55kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cjLCMci3;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4181606A322
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 11:23:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4181606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cjLCMci3
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cdba1bbde0bso371435a12.2
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 03:23:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383410; x=1796988210; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wfMv2hs2kHbwnKnSacT9FxCKtK0HVzAqpIu5OuOYZpw=;
        b=cjLCMci33o41zC+fzi/nKGDs2XPl+i0bAma46z5J3GwsKtGb6Wa33kFjzcC1Z25Z20
         rCm6Lx+dCS5cB6Gatw0P93uqgtavzzu2o3tRYMl+sR32tdTGJF1hq9HDm+3J4xpAVvF3
         v+yab2vQcYlDMFlcOEw8E9YiKuv+74mSw/LEC1KNzs4VQYIwY/gV8tRzLpMc5zMqXzC5
         9WTMBV50lo64d/qNzmCekmYC9ANtiD7xIsHlKnfLus0b/VGSNF57MfP9mrkwzLOHVIih
         /O0xvX9SzIU81rm44XD4VO3Iux1FQvJzwPK3qNzvOJNCOKntyXBSWob7ORrUCSEc+q3M
         mfeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383410; x=1796988210;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wfMv2hs2kHbwnKnSacT9FxCKtK0HVzAqpIu5OuOYZpw=;
        b=FlYF59vrxRVTVe/mCHjx9UzKR3m/8otRzXeDbyBz6Nid0rxAugBbBq8OAegG5ekjPZ
         us6EQi3noZZw76GQYKBAjB4NKBLbhyLGxXw6OXKuEQFu8BTfqonaUWzE1mumb8fk8v0+
         DiFLW72CUi+BL+sOEN0eEkg0Qxeyah2tpso6GhN2IBsSGEz/sWsttftjM0l23vja7LCc
         ILixYmPT8sukZyOAHWzw8MxTWq1gGYdJ3o6HQOISX3Up1+b5AOgAY1CKSKJJAVMN3CXf
         LwDsIMA2LMwSL2Ep/zcbSb19oLZzc8jQ38WXUdnZemTC9ICwJfb58/0A8zWuoqeyF2cQ
         /57g==
X-Forwarded-Encrypted: i=1; AL+hErHNMYtc7Ihj4ZcHoWk4nkn8mbVyIr1Nvi3fp3nV24JrBebeW+oIHNsMXFlpNx+RXMgV3eUds15kNt6wgw==@vger.kernel.org
X-Gm-Message-State: AB4q+uH5WiAiVGO4vd+GkPTQNVv3zZoWm53612nZF52H8idEo4ZKYfTC
	ZLcDN0vgqZrHOt4ZY/NFFQElL78pCV5jA+57nkh9E7jwjclZN3zMgQmd
X-Gm-Gg: AZFdTZe3VVe0tnrI3MCM3ehW0SxRHLPDqG8auJuTG+0a8K4+M8fW2cF/sx3umK1jv7W
	JX7oRwxwcKy4ybRG4hsR3beKYFOtz86xhWPH8gHdbO5bclWx89pTSY67H9dRJNw1Vf0eLH1Q9KC
	ghLgefxILcL2oKNJnBA9HfH4K1i5RYrtg1N0sp0MppHu6KIPHJu1T2by6yGP14pd1DC1fstqjwg
	w39w6dFWotEDuSs11E3NiGOWmhPkhJHeF2mF8H0fGtxhDMsLmrAMhw3FOKwZXuu4y+++QfJYzOG
	ouwGka+oOMlVXZC0X6rsfzKKPyQ5jhPcp6Ufqi+DPHV9zeTJ1aEAvRIsGv75V42kXU3d1O2GWaD
	PaRuoQB6djnIbSU+rU85CvJlrKYYegT3u6jUe6uoK1er5uvvS8Si8JOWUJAWqdVeBWvig+BUsqA
	m9x8/XXUY8h/tImYjFpeL9lHskB8bZmw1tFPJ3k7lc5LhehhcCL+o32B+n5x6ndcxZrJA6PXnSe
	hztEwOhPUvBdfuUMmFWBa667u6+6XjtxnriCV65KuiVIk6zcTI+xNIlIC6nyCO1a+uErquKjkXT
	OyeC6xgG+hvdkAL16s+wSa6ecqu/cLYo1JZt4ACzgwiu6nXh/eseQAbjQF7iEkC0eWNcF8GZ+sv
	eJqh8YMvZwQ7CNxg67mhi4AYLT0Xg8gBkMiIIu17HOmk0
X-Received: by 2002:a17:90b:274d:b0:3ae:898e:a123 with SMTP id 98e67ed59e1d1-3b5e0658b82mr1274010a91.14.1796383409991;
        Fri, 04 Dec 2026 03:23:29 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d911casm9273523a91.15.2026.12.04.03.23.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:23:29 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Sheetal <sheetal@nvidia.com>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Kees Cook <kees+treewide@kernel.org>,
	u.kleine-koenig@baylibre.com,
	Danilo Krummrich <dakr@kernel.org>,
	Rosen Penev <rosenp@gmail.com>,
	Piyush Patle <piyushpatle228@gmail.com>,
	Chen Ni <nichen@iscas.ac.cn>,
	HyeongJun An <sammiee5311@gmail.com>,
	Anupama Kunkulagunta <akunkulagunt@nvidia.com>,
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	linux-tegra@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 04/11] ASoC: tegra: tegra210_ahub: Use devm_pm_runtime_enable()
Date: Fri,  4 Dec 2026 18:22:13 +0700
Message-ID: <20261204112220.63695-5-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204112220.63695-1-phucduc.bui@gmail.com>
References: <20261204112220.63695-1-phucduc.bui@gmail.com>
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
 sound/soc/tegra/tegra210_ahub.c | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/sound/soc/tegra/tegra210_ahub.c b/sound/soc/tegra/tegra210_ahub.c
index 3deaa599f53a..943bd335eadc 100644
--- a/sound/soc/tegra/tegra210_ahub.c
+++ b/sound/soc/tegra/tegra210_ahub.c
@@ -2632,6 +2632,10 @@ static int tegra_ahub_probe(struct platform_device *pdev)
 
 	regcache_cache_only(ahub->regmap, true);
 
+	err = devm_pm_runtime_enable(&pdev->dev);
+	if (err)
+		return err;
+
 	err = devm_snd_soc_register_component(&pdev->dev,
 					      ahub->soc_data->cmpnt_drv,
 					      ahub->soc_data->dai_drv,
@@ -2640,23 +2644,14 @@ static int tegra_ahub_probe(struct platform_device *pdev)
 		return dev_err_probe(&pdev->dev, err,
 				     "can't register AHUB component\n");
 
-	pm_runtime_enable(&pdev->dev);
-
 	err = of_platform_populate(pdev->dev.of_node, NULL, NULL, &pdev->dev);
-	if (err) {
-		pm_runtime_disable(&pdev->dev);
+	if (err)
 		return dev_err_probe(&pdev->dev, err,
 				     "failed to populate child nodes\n");
-	}
 
 	return 0;
 }
 
-static void tegra_ahub_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
-}
-
 static const struct dev_pm_ops tegra_ahub_pm_ops = {
 	RUNTIME_PM_OPS(tegra_ahub_runtime_suspend,
 		       tegra_ahub_runtime_resume, NULL)
@@ -2665,7 +2660,6 @@ static const struct dev_pm_ops tegra_ahub_pm_ops = {
 
 static struct platform_driver tegra_ahub_driver = {
 	.probe = tegra_ahub_probe,
-	.remove = tegra_ahub_remove,
 	.driver = {
 		.name = "tegra210-ahub",
 		.of_match_table = tegra_ahub_of_match,
-- 
2.43.0

