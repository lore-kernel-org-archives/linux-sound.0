Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728534;
	b=D/zVDQCSxSsWO3zIfj0oUW1kZ5FncN5ZXKDkXtBZDuzgcq/wn/2QoZRrB2uGwjMQHYq6
	 AL95fpVtbVlGK2zwb9SqKgKr7aCeYsuntlQf0mpEQQQJKYRtr0SyjOxW57W8gZpzcvsTh
	 A10N7ITjl9VStYT9BvPMuhUp3c+nub4+wSnTZTqYh2ZFQnjqfD2UY79vuwLbZlUTm333i
	 PZA660fVfdkH69S0kED+KgWtz94LGk01INGqxG7ZnlWEJBV77a2w4CmMmuJN4mMTcmqML
	 IIEdRJHxuEjz2iOoyHNAQI+FwBRQ38iwMJ7OODq2b54l/IZF0YC6R9e2nVoBX1141jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kpZo6H/+JjmDKQK5UcVD38Kp1k4AQYXkkQn96/wHooc=;
	b=Y4rrvH8+pp+8FQ4cqyZeJW6TdhEchnHygh4G/yYZRO3tjDSD7cSuqmdUSReArT20JAZj
	 v4LWsjSuAHnnOaVAhwSj/1fMXrENjS4eBrvJzgpbNrnFCbZEEQLFYZqqLigIw59T0DlDg
	 Wz9COvj1Mf7DKUdeY1x8m63XUpsUKd9CxBBroPpF2pP7QBho0t8ZXP6UHr7pZXsKVDCoP
	 ihP9duqJh2AXSuhoaL2aMogJi1e6bCIquagTiv7DBgDVfFD7a4XydcsWzsipADa1FckJN
	 WWkKtVLp8qv0nwh1aR4JukvDAD86AV9A7fSGz7PcIALnyFIBi+cU61DyyQu0UOfLcNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="atN/pn/6";
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76EE2606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 11:15:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76EE2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=atN/pn/6
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8c20d68c83fso433606b3a.0
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 03:15:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728534; x=1797333334; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kpZo6H/+JjmDKQK5UcVD38Kp1k4AQYXkkQn96/wHooc=;
        b=atN/pn/67647HwSVSkwdu8zoP3yyThk0SA3geInRO4are6VRtrNB0IplTZ6WmezRnp
         V3LukzeP9shP4n3pJdQPGybxKtmHmmrhKffu64avlquUQSST0EL40Ln4C09kIYdEs/UB
         fqtCWSKfn0ZVh37lyM7CLAap0WSaCcGIu59Y9FyL6lgbAZd6znWLUcXhdLQO84DwB6V4
         Su/ffcALhjmhr/zg9FGzlE6/cctaKvkZNLRTNb10Gf/lDxzpYedmpSyDciihJrxbH/Yf
         bjS/wgK4iOIApuCRXQ7XaJVMMAHMq5kryUhdB7lzYFJTGdPblTQK94NU/1QQUct02pnD
         wsbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728534; x=1797333334;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kpZo6H/+JjmDKQK5UcVD38Kp1k4AQYXkkQn96/wHooc=;
        b=Rr5BzACN2R0eTd4bxMIvTfuStX7yEX9R9X9YzN7+K72NtDW9WAHwLeQXeGIfbaXIRG
         RZBBwzMVdFXLueVoBcOSQnEAqQ/9EjXCPfrd1veL8hCSvE3RYFEBl/sRBVbMMKL0bv07
         +kIg4ccXy3Z1iIT+6hjZHW0Hfq2UzwcaeQW3JB3CucoOVsoT37E8QDuOZ3zHDv03dgwx
         g4r2uCTyKwylCKaPlabh9wnnzwZsoDpk5harmcd0lvNtbtb3+1yV8h8MLxZJyXdfV5HT
         afdtl4jHkwspotJLmylwQHoDkC0vLpYHu7zYtiZNEpxDNxJJVX8TKGERxMRZZgGpO+DQ
         Wsvw==
X-Forwarded-Encrypted: i=1; AL+hErF3eiLVclDnuLvf+FeJC9tKyi8q7hsNB78c3IP3FXtYqqvQxYJV6Z3S4RLlm3x6HBIE10iPIKRjAPHzJg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/zM3jOzqW2MI2ESNJaGyAdpvqWXeJbjkUuV/BtPsVdHf81M5G7
	N6KPBK9VmWI4rnjpmHxsSNX3Cz9qQWd0A2KO3AUaHdNTjvMyeLBZbyBu
X-Gm-Gg: AZFdTZfh+mmilGb8uNUsmIwWf2crRuFv8WXa0G39mI8YPq1cixOkSQDm+rHlAya4SS3
	LdOnyLWaa1Rj1WULT3NdAe24S2iBM9Y7nxFKHeRykyz5h/I90HpHBO1Mka4lcrNGMNjQvHI+fEV
	hRyLBPYMSELmVbx6XbRCLtJehzqNdkxTu24kTEilWrTkwt5YAys2H/NvXAkPvtMtz/Zv+S4S4Np
	qo8BGGEaDPLAle67L0zYE64eQTsdR85GZPqjKYcN06bnh10H93MfGY0qyN55hK6MDvHNk8Wo/6I
	tkMIn1sjX818JovxZ1xfZuZb7eNNpBGI25gE/GuF9gf2w63r+euv1RqotfPaRqCLmxQDvy9nPss
	4H5aPbI2ki3bODf6oPwqYZ1hzKPj1PVauV82PBWcXBuUjovlxlPMrAWcyDAmlW2K8A4Sf3Igg22
	HEzE+RCXJCmmigSA05U6YofiV8XAQzgOJgPK7Kr9OQwc+Mg+g+SQACklWMuoFsEwaoIOVxVbbwv
	n2P28JA2pZxmO0yNVxvvIxqxruQPFDWeaR1bOYdmpE7nf5aj3NoVRsH2vGsJvCLjG2t1H14zSHM
	xJwKIZ2G4VCVXAvH5sg1zHF9GVr0wWKoFPPMHjm/S+7vkelENBbLmTUe0k0PCx2ZK9GfbePk4ND
	5sQGyTLTdXmFutEZy+ax1d6UfbZcnsJR3HIOLgl2fLNLU
X-Received: by 2002:a05:6a00:a263:b0:8b6:5d60:8059 with SMTP id d2e1a72fcca58-8e39b1f8aa8mr1414661b3a.6.1796728533888;
        Tue, 08 Dec 2026 03:15:33 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de0f00f0d3sm7877203b3a.4.2026.12.08.03.15.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:15:33 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Srinivas Kandagatla <srini@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 1/2] ASoC: codecs: inno_rk3036: Use devm_clk_get_enabled()
Date: Tue,  8 Dec 2026 18:15:13 +0700
Message-ID: <20261208111514.59108-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208111514.59108-1-phucduc.bui@gmail.com>
References: <20261208111514.59108-1-phucduc.bui@gmail.com>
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

The clock is only enabled once during probe and remains
enabled until the device is removed. Use devm_clk_get_enabled()
to simplify clock management and remove the remove callback.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/codecs/inno_rk3036.c | 31 ++++++-------------------------
 1 file changed, 6 insertions(+), 25 deletions(-)

diff --git a/sound/soc/codecs/inno_rk3036.c b/sound/soc/codecs/inno_rk3036.c
index 3e5383862ed1..e8ef2da409cc 100644
--- a/sound/soc/codecs/inno_rk3036.c
+++ b/sound/soc/codecs/inno_rk3036.c
@@ -445,35 +445,17 @@ static int rk3036_codec_platform_probe(struct platform_device *pdev)
 		return ret;
 	}
 
-	priv->pclk = devm_clk_get(&pdev->dev, "acodec_pclk");
+	priv->pclk = devm_clk_get_enabled(&pdev->dev, "acodec_pclk");
 	if (IS_ERR(priv->pclk))
-		return PTR_ERR(priv->pclk);
-
-	ret = clk_prepare_enable(priv->pclk);
-	if (ret < 0) {
-		dev_err(&pdev->dev, "failed to enable clk\n");
-		return ret;
-	}
+		return dev_err_probe(&pdev->dev, PTR_ERR(priv->pclk),
+				     "failed to get/enable clk\n");
 
 	priv->dev = &pdev->dev;
 	dev_set_drvdata(&pdev->dev, priv);
 
-	ret = devm_snd_soc_register_component(&pdev->dev, &rk3036_codec_driver,
-				     rk3036_codec_dai_driver,
-				     ARRAY_SIZE(rk3036_codec_dai_driver));
-	if (ret) {
-		clk_disable_unprepare(priv->pclk);
-		dev_set_drvdata(&pdev->dev, NULL);
-	}
-
-	return ret;
-}
-
-static void rk3036_codec_platform_remove(struct platform_device *pdev)
-{
-	struct rk3036_codec_priv *priv = dev_get_drvdata(&pdev->dev);
-
-	clk_disable_unprepare(priv->pclk);
+	return devm_snd_soc_register_component(&pdev->dev, &rk3036_codec_driver,
+					       rk3036_codec_dai_driver,
+					       ARRAY_SIZE(rk3036_codec_dai_driver));
 }
 
 static const struct of_device_id rk3036_codec_of_match[] __maybe_unused = {
@@ -488,7 +470,6 @@ static struct platform_driver rk3036_codec_platform_driver = {
 		.of_match_table = of_match_ptr(rk3036_codec_of_match),
 	},
 	.probe = rk3036_codec_platform_probe,
-	.remove = rk3036_codec_platform_remove,
 };
 
 module_platform_driver(rk3036_codec_platform_driver);
-- 
2.43.0

