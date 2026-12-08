Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728437;
	b=zqeVyczqk88LRdNeobJ/mAVufPsMKvmpmspO9Kso3/9J8S5F0ndMFToNbTh4IGQ0n/rj
	 XrpYmOB057EyFOU6MMeFWZ1JO8SsvFspkmK7PKj0oarrXBXNVDpjs8AxqSWQALcvVd6aJ
	 AeJ80ChM8UfbzB2oKE+Yy1rd5eSwLEM5AjPCXC6/Xz0asLx2kj+wO/AGJNLblNFTrmOWE
	 SxjNvl1YIuwyRwK2wFO47MRAZxV0qmlg20E5G5cM9i5pBx2weogqcnd7EPdo6C8vx1PGs
	 K0G43dhHs0HO3iQMXJNl2Izbqx/x3xReJKoUyK8OuwOQOOkBFJhVAkSHlng/JPbCD/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728437;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TqJicjI3E4MFhiUgrWUMHjTu/kx3BNofa3Kog3YVLio=;
	b=NDRLe2UQ4fcIIOsUK6msDe7XcCtV9RxwwzMx4GPSu48mXaBHHJ79v1y327LyRGholCsh
	 azGYB50qLSbosC+6B6CKc6J223cl7ZZDqvyWb26c5ou8BirgI7C56c6VPoxG0VWzNWnVr
	 ai4+7s6OaK9yYlpcijk15kO5dalMoO35m7V45rR+7a9+5V8lf//f0HYr+8P1IWMTnNhha
	 c8OPSR3LRFG2CGuY8HtOQIR/r2Zu1fnGmxpIvkCz5un7l53qGVptnoDOhS1Cjm3JiC393
	 1nt1bE7mbHzKjdWAzmar4Pkyi4WyrPZZYR0Qds4x1UOigMs66JTxSF28Xjwr8IoILaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m17M5R2d;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 852F5606A32D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 11:13:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 852F5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m17M5R2d
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b487f44ee0so2621489a91.0
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 03:13:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728437; x=1797333237; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TqJicjI3E4MFhiUgrWUMHjTu/kx3BNofa3Kog3YVLio=;
        b=m17M5R2dLaX+fhJPz0ZINz2HiDyLulafqJvUtfojqVKtKU7yH7devq7cVzXHmHnfWM
         QillA9xdEzVRuRHf3hd0GmXetSqPov8Ug3lbV8paFRcsTp4fbKtpDjZi5p+A5BBoFdBK
         PxIzuyWX+boTiS3PIPgoRXXjRWS69uMxSKLxOMnhPpgNK1LhDz2gFU2eeskRFhHnLT67
         vgoCdq1AvsOP5CtZjKseweAce1t4Dn3R791zHZgwW5aLtvJ4FINhhCAeIydNNgivgZIA
         lxPeAqZA9veEgRrnYAP1hltXG56dVnD2poNSmXzh9qVo8b6d3P4A+ZimZwICn8m4Xcu2
         AyjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728437; x=1797333237;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TqJicjI3E4MFhiUgrWUMHjTu/kx3BNofa3Kog3YVLio=;
        b=FMb4O2QCIz68gARYQub8TZNSNrE7hmiP8u3n8tioqhrsyZ/Q0Aq5LPPQoBJexOrFPP
         A+NUN3TsvomySOeuHEBRhewHobltsFWGx4OaU0xesENQ/+xlewoUdFhPHAMSDDUOzThx
         YUQ+5FZqp7Bdz/Qh+3cclS7dxBXPFm7uAzJbtLr0Lj9dHBriClh3fZLsbgTZfAaGM8Vm
         zW94xnRgI9HtIeTyO1qkpHl3xGtyhiWX3fmjpyHRyLNYTB8I58BkVwo4voxluMQZRGE+
         kktT3uCrIuGZlkAZY/YGvsFVAuAyIxKRipVmGN9g0s7dtP+wcea2+f/tsSRqmg9DIiDd
         wJEA==
X-Forwarded-Encrypted: i=1; AL+hErHGXPlpdc+IAtnrTU2PWLjaY0R4S6rz2YWnlnhpWAy/RNnvHtakCZPPmO1zwpIv9sEeRz6RcHKCXrqcog==@vger.kernel.org
X-Gm-Message-State: AB4q+uHXWAabOlnIs0ijXf5xlLRT5yAAdrsBqaa5x+J8vKP3lJmy9Y7n
	3hzHC6whqYpvSr/mHyUvX3zdnUug5RBt6vUE7Q/9LBqF5g7paKJ9WlC1
X-Gm-Gg: AZFdTZczJQLx1YelBF1uAZxIbCXHCHaxg0CT+hSB5L/q3Wnkt71LKNVc2IhvpjC6765
	rCpOEa4d3qtXY07efdFkImP1t2z74++H/qtcFFyIa/cqEz2FQJ0vJ0OqyFEZNemG+UVE3OcQUbU
	lOKFR/is/JpCdalwLwztZEq+67MqodSdcKfpls+NcyH9XxQdWEKvbNYQea7H6jvW0e6uhJXtpwD
	U6s2nmlS92N936CJDpnXybh55lE5izgfXOJoYecRD+utzNpdSsLxdEJJzvDPlcW4ULAtKvE1W3J
	aNNUjCEhunIyaUb9TN6VbCib/ZrP9EY/EOYTRZD0LD9vLT5fdojWfvqYjTyfuLqdGGRQSP6pz77
	OHOigDF5m3X/AUNGJ5zz9Foebui/z/U6MEc5heTUz7uVeeG4aJlnCLKBhPUOmkrDII5MMAbDdOn
	BLVkLCXMgRyQXH/FFde9ocpiWFPrbU3GDhYP7gwWFL6nm70tGnmHBTLvojYlBgjSDxa8xT/OQO0
	nsrPXCVi04LPpTkcFjotCdN95aqWy9RyaaKngG6dw320qvcIMUDRknP+KehxvNzHXdz24Mob6q4
	gi3Uj2bZwE0Dk1B0S8OPQhK6xMY+p1+qrl4bGFmikVyJyng/dYXA9hFItQOCUymId1W7D7uV0rw
	j+4sDNUBn+jLGKAZBTYD76JV0RjC4zR5QOtHBWnvNHvgUSqN7Ov6aFVbVjkVWQoevDw==
X-Received: by 2002:a17:90b:3d8f:b0:3b7:e593:a19c with SMTP id 98e67ed59e1d1-3b7e593a1f8mr7120080a91.37.1796728436736;
        Tue, 08 Dec 2026 03:13:56 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de122e861dsm7614011b3a.9.2026.12.08.03.13.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:13:56 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Oder Chiou <oder_chiou@realtek.com>,
	Shengjiu Wang <shengjiu.wang@nxp.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Support Opensource <support.opensource@diasemi.com>,
	Linus Walleij <linusw@kernel.org>,
	Cezary Rojewski <cezary.rojewski@intel.com>,
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
	u.kleine-koenig@baylibre.com,
	Arnd Bergmann <arnd@arndb.de>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>,
	amade@asmblr.net,
	Hemanth Selam <hemanth.selam@gmail.com>,
	Chancel Liu <chancel.liu@nxp.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	Myeonghun Pak <mhun512@gmail.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Wentao Liang <vulab@iscas.ac.cn>,
	Tristan Madani <tristan@talencesecurity.com>,
	patches@opensource.cirrus.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v2 3/4] ASoC: codecs: da7213: Use devm_pm_runtime_enable()
Date: Tue,  8 Dec 2026 18:13:14 +0700
Message-ID: <20261208111315.58981-4-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208111315.58981-1-phucduc.bui@gmail.com>
References: <20261208111315.58981-1-phucduc.bui@gmail.com>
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
to handle runtime PM cleanup automatically and remove the
redundant remove callback.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/codecs/da7213.c | 32 +++++++++++++-------------------
 1 file changed, 13 insertions(+), 19 deletions(-)

diff --git a/sound/soc/codecs/da7213.c b/sound/soc/codecs/da7213.c
index 53ed58ca9ab2..43ce5765407e 100644
--- a/sound/soc/codecs/da7213.c
+++ b/sound/soc/codecs/da7213.c
@@ -2165,8 +2165,11 @@ static const struct regmap_config da7213_regmap_config = {
 
 static void da7213_power_off(void *data)
 {
-	struct da7213_priv *da7213 = data;
-	regulator_bulk_disable(DA7213_NUM_SUPPLIES, da7213->supplies);
+	struct device *dev = data;
+	struct da7213_priv *da7213 = dev_get_drvdata(dev);
+
+	if (!pm_runtime_status_suspended(dev))
+		regulator_bulk_disable(DA7213_NUM_SUPPLIES, da7213->supplies);
 }
 
 static const char *da7213_supply_names[DA7213_NUM_SUPPLIES] = {
@@ -2206,7 +2209,9 @@ static int da7213_i2c_probe(struct i2c_client *i2c)
 	if (ret < 0)
 		return ret;
 
-	ret = devm_add_action_or_reset(&i2c->dev, da7213_power_off, da7213);
+	pm_runtime_set_active(&i2c->dev);
+
+	ret = devm_add_action_or_reset(&i2c->dev, da7213_power_off, &i2c->dev);
 	if (ret < 0)
 		return ret;
 
@@ -2234,22 +2239,12 @@ static int da7213_i2c_probe(struct i2c_client *i2c)
 
 	pm_runtime_set_autosuspend_delay(&i2c->dev, 100);
 	pm_runtime_use_autosuspend(&i2c->dev);
-	pm_runtime_set_active(&i2c->dev);
-	pm_runtime_enable(&i2c->dev);
+	ret = devm_pm_runtime_enable(&i2c->dev);
+	if (ret)
+		return ret;
 
-	ret = devm_snd_soc_register_component(&i2c->dev,
-			&soc_component_dev_da7213, &da7213_dai, 1);
-	if (ret < 0) {
-		dev_err(&i2c->dev, "Failed to register da7213 component: %d\n",
-			ret);
-		pm_runtime_disable(&i2c->dev);
-	}
-	return ret;
-}
-
-static void da7213_i2c_remove(struct i2c_client *i2c)
-{
-	pm_runtime_disable(&i2c->dev);
+	return devm_snd_soc_register_component(&i2c->dev, &soc_component_dev_da7213,
+					       &da7213_dai, 1);
 }
 
 static const struct dev_pm_ops da7213_pm = {
@@ -2271,7 +2266,6 @@ static struct i2c_driver da7213_i2c_driver = {
 		.pm = pm_ptr(&da7213_pm),
 	},
 	.probe		= da7213_i2c_probe,
-	.remove		= da7213_i2c_remove,
 	.id_table	= da7213_i2c_id,
 };
 
-- 
2.43.0

