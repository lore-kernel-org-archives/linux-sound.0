Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383441;
	b=MbPxG7TRRzrXSksVAf64m8g9o+28YfIRJj0ZqgoVEbaMMr4vpe++DJw6m359METWNOvn
	 Xz9HLwfNa/8XvzPzw5Zxcg7Gccqrr36L7j+tQ7wwV8S1sUJO2trBB2Dqdb1AL8OGjm3zU
	 K341rAh9JjLliZ1hOlDkFmPrkzxll3GN9qsddmbVqhI1901G9JaRvAfAPwXKYs9FLQW/n
	 VPuDJ/5WlhMRn+I+XzB7lRfaMu2RxeupU1qWRcmXOPDwE9qYpI7cHXdIH/Ji3GKcjUkTm
	 fFOjQD6ol1FfZqjL9KDvS7AYDdBqs6MyjBhhv2/vaR8GDMWm80WFl3eAfz1rzWBgflw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3sULT1BGDKawuR3p2tP00dsGna0XYxqBfQTn9VewC90=;
	b=LiJpP9jVvQtg9hTrC1YOvjm2uHH1be/NbU+cbqUBg+JEvM1F+mkxjgvfFciRWrK+XkZ7
	 N2ilO3VUFd97294AD3fuSQ5SvtV3mVKV0rrCmX0XrucMnD+2bTkogGkInHyr0zOfwWvuF
	 QwnJ65qYnbXg7Q/zDULLOJpb2u84/eWwWFcHczXaKpVarB/Yum+1Oc/2W9L0fKOi6UWRd
	 OB4lJtFELyh5qeDBaXJrYwHPyax/m/ytgFxLxWKLwpzYIEGbF1N8loUjnOJ7SJqgOejPl
	 XJ+Ek3/QOlFMISz6IAjSfVQySBB8ei5O978iys3+4Kj/vlDFsEfU9hRnpWhodTCDJ7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FZg3kqLq;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D102D606A687
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 11:24:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D102D606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FZg3kqLq
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f02ee04378so8451845ad.1
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 03:24:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383440; x=1796988240; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3sULT1BGDKawuR3p2tP00dsGna0XYxqBfQTn9VewC90=;
        b=FZg3kqLqUn5Lc7ApPfPbLUK8LXN0INGXTjA6TqHpZMJ6PZJk8exOvw1MNkWMxCcSqC
         TTjC8+fMZMkcc/bQlLF8/UlOTTstv3YQ5Co62NO209GK8tgJM1G49zJpSR7a49q2+LgX
         Ba+eoPnExl0FroQPTmGr9XdH6dCkKe4wks5DrULzeLLPFm6hvS/C7fUN4tGvEryvkQUd
         y5Fw1hETqPu8mq39S1PXDcwJqaZxSW4g7jHoFprKftkvR0x1AOOkhf1mUZTrZNnGQ3VU
         YlgBQY2EzN2FY5uyqEEOgj7hCMOAdb977Z5UsRsY0WPU1EZUbrpWlTjGTsv5o+2W+L60
         MnfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383440; x=1796988240;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3sULT1BGDKawuR3p2tP00dsGna0XYxqBfQTn9VewC90=;
        b=BRTp0l7wex7/YlrYnQfK3PTT2YMoNDxZFj6Uj8fBuBf01UsQI/ZoojTQGeGfw39VVU
         wQP6Z7q3pY1xeG/vUBCf8GRVLlX02MGf0ywo4bSdfZ54T/POj2cnTCxB2OfGoOkT7hLi
         ICuUuSSPY5wLx1vv/i/RBpIqK0//+eIng0TjTvIBxQ2HlGGX2JbMqZMwLG5E5DYnK3gK
         d85d4z4BHytiuJsAnevrBINVSoY3aybI2XNEOmDpEyUu23lhJXU2T6BsK42tW1LXed4M
         E+7BAZ9igc+qr8D2OUnDGGZFijqW8e7QIJbwU3sfHyT84phc/qfTOkO3Gd3Tc9QkzjRL
         kM2g==
X-Forwarded-Encrypted: i=1; AL+hErF5Tz9NpyOPZzCy12eKtMFhl8hqKQXwtewRc8mvzlVeS0de4nOaq5vdhbtDYUkT6tg0L4ocME2ZjvgDeg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEeU0h3a4T6Le7PPpXERSSv345Z3uBfSQ1FXR2O5TNiinS/TGhh
	ZTbS5xLF0nsoKa5WNcS8nCk/Co3Q9KiRpsKBaCUjH5qeaQe0aOlCozua
X-Gm-Gg: AZFdTZdTHkfMnFPVt7UL/y65eBLGueE4nz7TbMGQ+GB+S1PzrRsDvdEShtXnGkdnBLK
	RzWrWp8VZdNzaGmiD2cBlbLSXelcZhIM/26dEXs2/2wAfimObdVyAogt9iR4Ec6WGKay4lIQOyN
	8Zi45RAawZX92u4jcVsz1Tn3ZsWm3RnYM0WL5FCSKwKK7HB2RgORtwmRAf4tleSKLOEu+yd/smi
	Kg1t26VmmLW2foQjXPf9CtUBhvIum/fqxJAxzVm9iXMAdvLlW5ATcJSDCIOs+pV3KYvWLRC9ejj
	R+XrZWftJmw4ZA3VHjNQRjwsNOQlX/dWU7eD3GnUHTbzcs/qjmnXnmhAJhgSAy5PFH9yWVgoQUd
	/u5X0ykTZuV++e4fn5h84guYz880rg6jWdP2Gwsj4pRX8AyWsvYxQH7zH4EYmmv3x2QHQnbzWrq
	cz+9OBRuS+p2vejGxh/azMQNcow80HL6k2u0tjwftQGbYOrPgaDeXB5O34tjfXM3ymLu0WihBrD
	G0QIg4p7DfZzj+HgN6iUZZSPv8IZy5wZNh8zG62hm0XKPThDjURRvK5kd3wZWCLXxED90JzPJB+
	55QnNJBbuqQq8Y1WmDH2TIpNiLGEA1FFy3Nfn5cED+GxfChOZmtTxr4D1QW8cKCikrdn7hsPg7S
	s7SbPCUd3IfXzZJ1c2AZsyEKoCtCeDCndqZrfYCn06+Ze
X-Received: by 2002:a17:90b:2b4d:b0:3b4:9d6:5be3 with SMTP id 98e67ed59e1d1-3b5e063ebb9mr1543583a91.11.1796383440216;
        Fri, 04 Dec 2026 03:24:00 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d911casm9273523a91.15.2026.12.04.03.23.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:23:59 -0800 (PST)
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
Subject: [PATCH 09/11] ASoC: tegra: tegra210_mvc: Use devm_pm_runtime_enable()
Date: Fri,  4 Dec 2026 18:22:18 +0700
Message-ID: <20261204112220.63695-10-phucduc.bui@gmail.com>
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
 sound/soc/tegra/tegra210_mvc.c | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/sound/soc/tegra/tegra210_mvc.c b/sound/soc/tegra/tegra210_mvc.c
index a3f8aeb94cef..c39d29566209 100644
--- a/sound/soc/tegra/tegra210_mvc.c
+++ b/sound/soc/tegra/tegra210_mvc.c
@@ -739,6 +739,10 @@ static int tegra210_mvc_platform_probe(struct platform_device *pdev)
 
 	regcache_cache_only(mvc->regmap, true);
 
+	err = devm_pm_runtime_enable(dev);
+	if (err)
+		return err;
+
 	err = devm_snd_soc_register_component(dev, &tegra210_mvc_cmpnt,
 					      tegra210_mvc_dais,
 					      ARRAY_SIZE(tegra210_mvc_dais));
@@ -746,18 +750,11 @@ static int tegra210_mvc_platform_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, err,
 				     "can't register MVC component\n");
 
-	pm_runtime_enable(dev);
-
 	tegra210_mvc_reset_vol_settings(mvc, &pdev->dev);
 
 	return 0;
 }
 
-static void tegra210_mvc_platform_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
-}
-
 static const struct dev_pm_ops tegra210_mvc_pm_ops = {
 	RUNTIME_PM_OPS(tegra210_mvc_runtime_suspend,
 		       tegra210_mvc_runtime_resume, NULL)
@@ -771,7 +768,6 @@ static struct platform_driver tegra210_mvc_driver = {
 		.pm = pm_ptr(&tegra210_mvc_pm_ops),
 	},
 	.probe = tegra210_mvc_platform_probe,
-	.remove = tegra210_mvc_platform_remove,
 };
 module_platform_driver(tegra210_mvc_driver)
 
-- 
2.43.0

