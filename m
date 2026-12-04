Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383429;
	b=4UABQO56QVrseP+u/PnFTMycJtQOxoykj0SjQbVNS5mUS8Mj+nokKgvqEkc65icZdKWi
	 Bf7l1z5iJFqdU83yqvuw9qjc+kRz0c5xgu2uQwYdT/gJ/77jity7P3XJnZbgnbLVw/ang
	 V6zJ+pOq1kpcOQQ7xXL1KoQlgOq/AAA39wNF2Twbp81aZ1edPiVUbskJ4+pyk6JUELPKQ
	 4TUoxkXw58w6h/TKEuOJm9bri4+S/MxezeCDEh4q2jTGue5meqKSWVRAchu1zI3hsTkEM
	 P0sJaHY/4SGq813abmuwUp/8EHRqNiZDvaPaxatvFodZecfrhfZTVCtIwaAIbpIUHxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HGA0zHRqsNvcg4slrIBRoIAmsmgVd2P/DLV+plZ+Au8=;
	b=yNzyaDWNkd5mfGFmMxXtOpJXwjxefm1zZuoDO1KGsz30rceG6DTxvDxnzoLUCEJ5csDp
	 a5r7cjjmarCR1B2uSCDUrHXlObOALIQECrYEtrpHMG1oM9GIHRYS8s5QFvgKqE9xTTArt
	 vROMEedCRRAUuHhVlULoygKvjSCHYTgF34x3vgsmn0tvvPQBoA3mXi/b4SZTVrsFCWgFo
	 eABbnHEY9Z0i7VtwkdvqXdyH2+GPw1JIh2Lt9sDNnRsllpvJ/Nx95GXg6tLMQS84FmC01
	 FgSPlZoPQqLBMb68hzoyS9diFR9CnRnmwT2uvmEi4K4LUhSMw4jGRsdhe3fBHbYag7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=azPjM6Nf;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00D5D60A260C
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 11:23:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00D5D60A260C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=azPjM6Nf
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso445659a91.2
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 03:23:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383428; x=1796988228; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HGA0zHRqsNvcg4slrIBRoIAmsmgVd2P/DLV+plZ+Au8=;
        b=azPjM6NfR1UuPJLdRkQo6eJn/V+gYY1da5rJIuZ8Xq/fTwlFbWcvaSkH0E2PzPpCMT
         VVlg0A04j1DZYACNDzftv2Iye8s6UJ6M+eiNF4M3afZ29J0oZoM66z1v2R09lb9Bw8RI
         uV9EqqXCSwyUDsCkrfW39JTk8mXzqi8FFiumnMKrY9I7luJI4eqmLUjNPFfnGCvvbxV/
         paGJcao77oEaKks8eNcGfjchp9a8lUG9mKDuYq+56fi3x9NM5ccYU4ENn3DxejoItBX7
         6gIhgOyM3uYitleAkiYP5Sa6BeYtM6z0FyO74rXmPupQwDbQ2SCb24FBesTkLlsuCq/Y
         qyiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383428; x=1796988228;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HGA0zHRqsNvcg4slrIBRoIAmsmgVd2P/DLV+plZ+Au8=;
        b=wksAqHNsAbVBTthDhTQUvMyRHrrq8Y55NH9ttPeCboT69cHBUxL0pVyxQs33GcUBU4
         dwej9A1XJehbtN/Pl8MjVCbRvoTHyWTR54uWiHLXRJeWRpyMQEvKJQQEswaDN52Mv9g0
         zR74gztUSqjURw4iEU70BqVMwkjKKteV8sqNbhFWYJ1f0PF3Ktq4FT7x4OAEg9HI4Bfz
         TnaDMlvFx1zw1e7Fh2Xmtdv22CCPjsw435LfLaYsGlhGd/PKfayjvzn8C2rpue6O/OHJ
         7m0ufphij1KfpCjb62bnLG150I/X/FEu1KKTsAhwLlRIZ8xALm2C+CyO+Ri/nRxXPLg/
         zieg==
X-Forwarded-Encrypted: i=1; AL+hErFoCP2DYpP/ewg7p0Sngc55OpzLtdvkpgAbuRhP4Std7tA6xCH8ACWOsBF+axMloh6NhPgXaebU2VgP6Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uEimNBcuIXTB09N6Aj2z6u3WtbjvHd84dBEckwLFBxAhT7WX3mu
	RcV/Q8GuLA3zBGgStE9GbWOOjr/XmCoDvEpzgwINLeyufrqC794PpsKt
X-Gm-Gg: AZFdTZfmd6XeDfr7VfDcqqM273oojCgwrvPXz89M2hnQhi4UV5lZ550tZjczI+ox5Nf
	UFTdsOfXt/ZUa1LOcF8ZPagbhaVwGtJSGp7DdJ0Y3eu/OK/wlMvX3h0vVsFL43Rc8wJv73+Q4Xh
	XKDTROP1lBtyr1Jyeui0nMowNfNByggqkUgWaDEDHo7XTLcKJtHIgr9bR2iwrfnWp/Sc51gzcL6
	Gab+OVs9IC9kVu5KcFVdM/6zrm6uqN9PeAEPx2gZwRsKuZIV421jNJqOoTQS3qY3HiAKP9FeZfp
	nGOPLX9rwSo+38x+qt/BCxlPmXOE0IfACx9zfoyGTKoCEnFM4vPNcQTz5YR9wQaNO5LcXC03/zv
	vycMz6pluN9S+0WdNankIxCAVd2w4LeAC8YhKPwdN9MjQZ1Td2ZYM7SCzgiBufpZ27VzWoaf8Ar
	93vFZTiLXr9c98e2kpVZDw4+DZ5n7+VZirYMVh7bAiHoleQI0wfPlYO5E6pBOlvF+bLV+GfloSo
	psCGaC7+gDmwKhFzusiMFmFd3a59Irm+85oth5x2Z4kW4wju/cggMYpzrP/xltMVaMw/wCM1b07
	6Vl9jcY81vW4xUrKX13FjUOCLYnn19v6Rlb+o/23VA5vI0Nlxh/8uFbcJkxF2tmALjC5EBytVWs
	pNTwPvOUSFLqTfvgmxYwKhjWTTbEluCQGY5tDh/ztCSep
X-Received: by 2002:a17:90b:5483:b0:3b3:c2bf:de33 with SMTP id 98e67ed59e1d1-3b5e06bb84amr1326152a91.40.1796383428124;
        Fri, 04 Dec 2026 03:23:48 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d911casm9273523a91.15.2026.12.04.03.23.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:23:47 -0800 (PST)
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
Subject: [PATCH 07/11] ASoC: tegra: tegra210_i2s: Use devm_pm_runtime_enable()
Date: Fri,  4 Dec 2026 18:22:16 +0700
Message-ID: <20261204112220.63695-8-phucduc.bui@gmail.com>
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
 sound/soc/tegra/tegra210_i2s.c | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/sound/soc/tegra/tegra210_i2s.c b/sound/soc/tegra/tegra210_i2s.c
index 72e3cb0ab3c0..d585d6474a36 100644
--- a/sound/soc/tegra/tegra210_i2s.c
+++ b/sound/soc/tegra/tegra210_i2s.c
@@ -1131,6 +1131,10 @@ static int tegra210_i2s_probe(struct platform_device *pdev)
 		tegra210_i2s_dais[id].capture.channels_max = i2s->soc_data->max_ch;
 	}
 
+	err = devm_pm_runtime_enable(dev);
+	if (err)
+		return err;
+
 	err = devm_snd_soc_register_component(dev, i2s->soc_data->i2s_cmpnt,
 					      tegra210_i2s_dais,
 					      ARRAY_SIZE(tegra210_i2s_dais));
@@ -1138,16 +1142,9 @@ static int tegra210_i2s_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, err,
 				     "can't register I2S component\n");
 
-	pm_runtime_enable(dev);
-
 	return 0;
 }
 
-static void tegra210_i2s_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
-}
-
 static const struct dev_pm_ops tegra210_i2s_pm_ops = {
 	RUNTIME_PM_OPS(tegra210_i2s_runtime_suspend,
 		       tegra210_i2s_runtime_resume, NULL)
@@ -1192,7 +1189,6 @@ static struct platform_driver tegra210_i2s_driver = {
 		.pm = pm_ptr(&tegra210_i2s_pm_ops),
 	},
 	.probe = tegra210_i2s_probe,
-	.remove = tegra210_i2s_remove,
 };
 module_platform_driver(tegra210_i2s_driver)
 
-- 
2.43.0

