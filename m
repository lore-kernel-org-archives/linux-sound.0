Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383405;
	b=Ms4CsMwjazaCF5AE7tFMdgJCk9zg2XAu9B+u29SxrGGmCK6tjQcjanxRPPTAhfaXLFkl
	 24Oa03UZxSc/jnbl2MQ9mNE0d5L2wSuBstZD3gMkpKMnj9a3VnUHYh/pAL859ITMqpzud
	 R2X5IzDdYWp+k5vpaQNT3MzcXRZgKSlkrleJU8QHwDErZIQrEh6NYP4jMAMoJ6xqttvZu
	 Fao0xdCVs89SzCK4bKKe6lK2fOJcTvfOIvGSHak0Vn76LtXj9pl6Yeu3+esH+28taw89t
	 pJkxwoBBuf+CeZiQT83VgVVYdQgObWH0+LTsnbvsPHjv7rP5TUNC/F9wXzK7n61BDGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Uc/+gfN4iCafP0k/JG/IwJmPyn5IC7Z6kNaSYZCXd5I=;
	b=FMD31tk0Dg6yNvHez2GgOCuspyBKQH9R3if8zfrIN0/UTPQ6RUiEh5oAJWBRS7ikIcwN
	 AolANAJOzDKW2o5ZorG05wc0Xf7s/IX2OPpRXeD9cTvxPAUWu1cUsX95BzOpJzUxzO6ll
	 6rtpldE1e6TBdxOMAFDy2CgEw9L+zLzh1s+ELwXJiBNoReWKgKNtsFJcUDwRTf5a5838b
	 TPVOlSISMCLvriATwouqjhXQBJ6mlfmj44Vmf1D3UCbnt6m2o/lVVoKsQVG4/awA8pFrN
	 1NC/URnc+vj643i6aYeS92WfE9skg6EF7XZwjPxSWTVJrWHMBbuFNiT9tgv5xJpV1KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P4wXqT1J;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9317606A330
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 11:23:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9317606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P4wXqT1J
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b413997581so575273a91.2
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 03:23:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383404; x=1796988204; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Uc/+gfN4iCafP0k/JG/IwJmPyn5IC7Z6kNaSYZCXd5I=;
        b=P4wXqT1JrL8Ihg54IpSeFaoWAIUAipxWUF31vFu8Ezm4ScfwZLK4GS0uGM0jTtvrCi
         XgoD8gQwwYplLa9vgAbF8TYc4dVrgqCxxp91mlVbtEzZWVNfTFQuY+Ib/Xp29Nf0MIuH
         LDXY4lFjE5e7ot2uh5rTPB8Vs32mtQy32obDltOVjZw24zCJIG+dVUM+PGv2tTXbqBWx
         NldMiV2yHWk2aiOQkWulZNxQq2wIaU6q9imyOIkXnUJ/VXqjOQJlAVCvP1q8shV/I2Ci
         pCK1ydxgoTwIF+eWYIlo6UV8mZbko7nV72nVH6kCxq+jnj7l1qn250AxK6kWSpnZAN6C
         4/gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383404; x=1796988204;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Uc/+gfN4iCafP0k/JG/IwJmPyn5IC7Z6kNaSYZCXd5I=;
        b=h7D/UDjOXiwvWheCx0GNVtddjFpBzCi2bJCs4ci6IoDjTbH6ZQPpD4SftufP99tjeS
         3wc1Qt1go3O+Cgt+9bEkWFG0OjKVFaapfRV3oAC1nfM7pSRWfOhi2RLucrBIvUxWj1Vt
         iXl4ab7fStrVh9CLwWoUaIyRZbGqtEhfzeMhT4Tmx0XKJWpcehlVU0aTPz4oMEY64zsC
         WgdY/CFN3OawBjPYpxvi68VBBZLQcCWaaUe0XbexTgJC8JsFgPG246sB8amTyGf6VQSg
         PYAWZvnbqnHdycU4gtzDzUSUy+TCcVrTwpEi8DbCrj/8cClMOAJrGCTjEhQJ1M+479Cs
         aBWw==
X-Forwarded-Encrypted: i=1; AL+hErF6OyDUvzanArVCFnfe+nZpk5rZNLof39fABsQbFxN++/SCxS8jev5jF+Yq/oE/tzfjiG5iUKXWg6OSEw==@vger.kernel.org
X-Gm-Message-State: AB4q+uElFBg4HuNznuoEwcY3BD/LYehhuZ+OZeIqRWUgpleHLCoXaQGJ
	2B8ONJDeXeHiCs4OTAgofxiCphW30nZIA6PJEx+9mfKD7cRD1tU5GBAX
X-Gm-Gg: AZFdTZcVx5Cxy4JQlarXS1e9SbgnITYh+CUbar2ZrsPdUj1JYy3PWfXTb6oi5mVzdui
	un2ImIJwJS5WPMWbWidgvmsesRtUmGWQPuYiG8FISTIjv/5h6sVO7SJHczgQDZdxOC9pYEqDIHG
	3YDEZUFloVk8AZGhZY3r0eWZ89r3F+hDwlKyecvnX2evMokhyuypTbWxWEFB20t6HDDePWabLjD
	nRbt44Er9dMbKSv+zja5zUArF+bT7QSHbKh1MiQXc5H0EFVbDakEf5SW59mZSqLDZIDxFh5Aie9
	y7Wmrp4PzxgJRTdqOsyRVNoX6zMtiNw8RiSvBOE/2Cih3ljBrlxYgwDPlhy+FuKphbQrI82cwsD
	aHSybASY0/T/enp/xdfdKmwjPmf7LgRe3KyQVFiqDMNHkEElD+zXBPEP8sIpivRi8xpkJAVfbKr
	G6YKLnB9o7jOwy+ORYlPXybjc8Rc1jU7BI4OygA0QtyvmO0FdMJCyxWRECy6asC43/wFLkdvEEY
	H9PPqA5fHLzNNObEYNiqyrAhwaTT/CImK812sGsu2aU5ZGaDoArtsb4FCwlNLyFPsJBA3+VyioV
	uH9/I4usifrR7hZF7+BBrNjatlqwWuTHEAZ8sd721mjN0KjNgcvpzkT7aZEEYDx8Il6PSAAZw6w
	oD+4f16lfQX4P56dWv2/R9LLHDmiDpc5Ina8A85eDl2IOtX2B3EDsOPhk+VXS5OW8EA==
X-Received: by 2002:a17:90b:514d:b0:3ad:4a8b:c6fd with SMTP id 98e67ed59e1d1-3b5e064cab3mr1320726a91.28.1796383404063;
        Fri, 04 Dec 2026 03:23:24 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d911casm9273523a91.15.2026.12.04.03.23.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:23:23 -0800 (PST)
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
Subject: [PATCH 03/11] ASoC: tegra: tegra210_adx: Use devm_pm_runtime_enable()
Date: Fri,  4 Dec 2026 18:22:12 +0700
Message-ID: <20261204112220.63695-4-phucduc.bui@gmail.com>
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
 sound/soc/tegra/tegra210_adx.c | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/sound/soc/tegra/tegra210_adx.c b/sound/soc/tegra/tegra210_adx.c
index 9b2d9f1db511..238527382a11 100644
--- a/sound/soc/tegra/tegra210_adx.c
+++ b/sound/soc/tegra/tegra210_adx.c
@@ -710,6 +710,10 @@ static int tegra210_adx_platform_probe(struct platform_device *pdev)
 	tegra210_adx_dais[TEGRA_ADX_IN_DAI_ID].playback.channels_max =
 			adx->soc_data->max_ch;
 
+	err = devm_pm_runtime_enable(&pdev->dev);
+	if (err)
+		return err;
+
 	err = devm_snd_soc_register_component(dev, &tegra210_adx_cmpnt,
 					      tegra210_adx_dais,
 					      ARRAY_SIZE(tegra210_adx_dais));
@@ -717,16 +721,9 @@ static int tegra210_adx_platform_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, err,
 				     "can't register ADX component\n");
 
-	pm_runtime_enable(dev);
-
 	return 0;
 }
 
-static void tegra210_adx_platform_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
-}
-
 static const struct dev_pm_ops tegra210_adx_pm_ops = {
 	RUNTIME_PM_OPS(tegra210_adx_runtime_suspend,
 		       tegra210_adx_runtime_resume, NULL)
@@ -740,7 +737,6 @@ static struct platform_driver tegra210_adx_driver = {
 		.pm = pm_ptr(&tegra210_adx_pm_ops),
 	},
 	.probe = tegra210_adx_platform_probe,
-	.remove = tegra210_adx_platform_remove,
 };
 module_platform_driver(tegra210_adx_driver);
 
-- 
2.43.0

