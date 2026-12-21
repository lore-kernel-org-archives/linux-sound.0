Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797896763;
	b=0FlCfJa9QRPP0RkxbXKkAllJKngW6sLwOi+vK+BVdyp/TBSH7UMcGOrQKEAKSQ2/wbDj
	 oErUhh/q2+47Jae02ge1SWD/wnuJ0PFucD6w1tlq2vAHP/OeY08SO31IzqCXVe9XRt23Y
	 8WUtdxq7nH15uEZYOzK8gfyFYJh3yPbRZpFJXJ1wbX9lIAyJsoQLpUwiLY01XbPQcrmyq
	 0RC+ec/0bh+5XfmCHFVXCZB7WYDRjzwoOgvL2Hf8ZNAkm171Y0QmzmaHgIA/C/ZsrdtKs
	 SfrlVAHcPFyijSA/N8CAzvVrYOjrtmio5O2UrvmRMOCu+Hy0QO9+SQKHIiIpfvbY9ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797896763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=EalGivwdmda1p8nWBn3PeV4mkIwRJ/cqt5UBt79Wrg4=;
	b=mtM7tBvfpni5uIP/SBfeBHWXsmQRJg9f49Rz5pcftd8dHjk4YXJ7VOAKnz5DYTHVIH/9
	 AdEgC3Xjs9HpJz3qr1pLktgUkFmbsbXCL3it7FNMthcFTNe538Bx7g2mfwToHAOlieAFE
	 bB4pTzG5sA9P/CYXi1zacCdJ+iVD2z2f+6WWJuXjggACIG4VQ6NHr2x3N0t41ukuSTZ9J
	 ofwqEqA7fa6cg06MN24zdn8VK4rPrQRqNKFg5ObbdLr109SB/RNtVB8wVqagEd3wuV/0K
	 BGWCf5RRSd63SjC+/NvG9kAEceKBuC2wZhmiN9jiKmDSPmJZDYv8xa+IteSBzZ9mkvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VoLgAI5O;
	arc=none smtp.remote-ip=209.85.167.179
Received: from mail-oi1-f179.google.com (mail-oi1-f179.google.com [209.85.167.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92B4E606A689
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 23:46:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92B4E606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VoLgAI5O
Received: by mail-oi1-f179.google.com with SMTP id 5614622812f47-585faccec3dso101554b6e.1
        for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 15:46:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797896759; x=1798501559; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EalGivwdmda1p8nWBn3PeV4mkIwRJ/cqt5UBt79Wrg4=;
        b=VoLgAI5OhbN4CnXmjFM2GYxeIH8aIQk7EfFNsBIp5yIFbXxl8aMoPKan4dCan5z4Bl
         FxRSWT1mzZmH/idFlPDOGItKWRQnxIlF4wxSiIvjGI7SdFTD/OFh9K9JqhvIfd+qnMGz
         uzOHpRsgZyfji1d8GmW7juNetn9YKn6U3PE8ulFCTy4QB83BxBBAplVachlv0AoJjwhm
         ZW4fLJYvcWaa25Z5U4tNyJslDg6DSQXH4Zmaj5Wqefedz49T37AOorbO252jPoKwF5vs
         3jP3F8DvPjXJztGK7JDO83lMLlwwAd/YsH+v/jVntPXlU644at+/auP26tVnawIuLirF
         dCBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797896759; x=1798501559;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EalGivwdmda1p8nWBn3PeV4mkIwRJ/cqt5UBt79Wrg4=;
        b=fWe9+7+5La6UEAOknp9/w5OW00Xdzp8ycZH7huCWzOG7eaLaUrpvwTVWMNAS1oUO0P
         kaIAfZKyrv/NXKS3edJ7hjmECr3PuhrwOStOjylS2e1eCvREUYM3JZ79JSJErn571wJA
         /QPMkjbHuTdXZLZBAdBHOtWiL4jY5jN8TO4MAnLivCcoKk+KYA4YPd104HtQAth/Has1
         5K4WXFTSq5H4vJ3nGc2AdCq9lqYYdO0mwuXYDZo6P9l0EFeUM3Tv3MJ7i7lNUDH90YOj
         Gt3ehtJ/ITWu1we6NqKi1BE/aQidPLJXyulnKUHm1Gdmca5//4oAIJXVdguXy7bJUxnB
         D9YQ==
X-Gm-Message-State: AB4q+uEkGlA+Da+xqG9YtygCPLFeHNgJGrUULMemvQPKZZYkoDTaoxgG
	BjTu3GJR3ZA9xRTJOZCbOom0dNed9FgIup0aHYVBLOrWWvCu1UdSCSOG
X-Gm-Gg: AZFdTZdguy92LG20SxniXCSrbbxfvOa6p+d0JQHmwuV02vnnex090TTbBPMDwowfFpV
	W1aasx8X8qGwAK1LjWeqdLVQ41+Zxw0AvHhhKDCKadLnkZDSyOZWYJi+91RHpnv9/KclpcNth4A
	uV3asU+61tV2Wwj9RAisTCBGnqnwsif92pK2N1W9Z7/R8wO0/GtY+T7v43/rN6J/m9cusfV1N5o
	OWICMdgQ2LhUaonG1ba4zF26ARwrgvc0jRhogmo6HWOQjajffILg8HsJ3cW1d0pyhzdUR/0TT0h
	dnAlJf1wk3yT3ynSo29yw0Gb0BHEqk+fJr9ti4zLqiJrGChqvPzlgSsXbIy87QGdO9ZBdO0cDKE
	ekLd3FDZdeIFX3mEWj1CN0ltCIeOPy009kYDRsIE5fBz1Ue0LATS1TuBCqTgKNbFAMYQoXT3zLF
	Uul/8YH7tIOTLIXVPob9CfDtMLqocPaGBJ+U+M3uVxZd7MO5OF8+FSWKmlPX8Fu4pvtmeFRG/5k
	eYFglf7YTAIUrdgoVtVzVqtfrZxoSuzRSfraarPhBXtFk4I3O5w0zLzBTO/DHnLEVVxVJkjOwAN
	6GX+mHBhfonXfTtuj+Vfnkt3tSgnAqH6c2iw4CTzbtLC2H1mAONBDsxijhOcnlIu7uKW3DqrtmM
	1RueaBAM1i4mN5PVmI0gqLMdGS3kkSlHx0wfoyUv4UwfqY3hGXeZJ4OXDJYnf
X-Received: by 2002:a05:6808:c137:b0:586:85aa:f250 with SMTP id 5614622812f47-5899cabccd6mr352997b6e.30.1797896759448;
        Mon, 21 Dec 2026 15:45:59 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58566e0f697sm5493868b6e.15.2026.12.21.15.45.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:45:59 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Mohammad Rafi Shaik <quic_mohs@quicinc.com>,
	Alexey Klimov <alexey.klimov@linaro.org>
Cc: linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	=?UTF-8?q?Alvin=20=C5=A0ipraga?= <alvin.sipraga@analog.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] ASoC: codecs: wsa883x: Disable vdd on all probe error paths
Date: Mon, 21 Dec 2026 23:45:47 +0000
Message-ID: <20261221234547.1011969-1-bailuyao1997@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wsa883x_probe() enables the vdd regulator with regulator_enable() and
undoes it only at the err label. The regulator itself comes from
devm_regulator_get(), which only puts it, and the driver has no remove
callback, so nothing else disables it.

Two error paths return directly instead of going through err: the
failure of devm_add_action_or_reset() for the reset action, and the
failure of devm_hwmon_device_register_with_info(). On either one, probe
fails with vdd still enabled and its enable count unbalanced, so the
supply can never be switched off again, and a later successful probe
adds another enable on top. vdd also stays enabled when the driver core
fails after wsa883x_probe() has returned 0, and when the driver is
unbound.

Get and enable the regulator with devm_regulator_get_enable(), as
wsa885x_probe() does, and return directly from every error path. vdd is
only used in the probe function, so the pointer in struct wsa883x_priv
goes away. devres now disables vdd on every probe failure and on unbind,
and does so after the reset line has been asserted again, the reverse
of the power-up order. The err label disabled vdd before that.

This was found with an experimental script that looks for error returns
in the middle of a function that skip the cleanup label used by earlier
failures. We wrote it for a research project that turns review feedback
on earlier kernel patches into search rules. The hit was then checked by
an AI code review agent, and I confirmed it by reading the code.

I have no WSA883x hardware, so the probe was run in a QEMU guest on
v7.4-rc7-58-gdb76e4b3b62c, on a SoundWire bus and a vdd regulator
registered by a test module, with allocation failures injected into the
probe one at a time (fail-nth). Without this patch 76 probes failed. 28
of them left vdd enabled after wsa883x_probe() had returned an error,
one with the failed allocation in devm_add_action_or_reset() and the
others in the hwmon registration. 17 more left it enabled after
wsa883x_probe() had returned 0, and so did removing a bound device.
Each time the regulator core warns when devres puts the supply:

  WARNING: drivers/regulator/core.c:2678 at _regulator_put+0x70/0x80

With this patch 73 probes failed and none of them left vdd enabled, the
use count of vdd is 0 after a bound device has been removed, and the
warning does not appear. Not tested on real hardware.

Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
warnings.

Fixes: cf6518224776 ("ASoC: codecs: wsa883x: Handle shared reset GPIO for WSA883x speakers")
Fixes: a02c42d41af7 ("ASoC: codecs: wsa883x: Implement temperature reading and hwmon")
Suggested-by: Alvin Šipraga <alvin.sipraga@analog.com>
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 sound/soc/codecs/wsa883x.c | 30 ++++++++----------------------
 1 file changed, 8 insertions(+), 22 deletions(-)

Changes in v2:
- Use devm_regulator_get_enable() and return directly, instead of
  adding two more gotos (Alvin Šipraga). The Sashiko review of v1
  raised the same point about the teardown order.
- vdd is therefore also disabled on unbind and when the driver core
  fails after the probe; commit message and test results updated.

v1: https://lore.kernel.org/r/20261220170019.3834498-1-bailuyao1997@gmail.com

This removes the vdd member of struct wsa883x_priv, which is a context
line of "ASoC: codecs: wsa883x: add VI sense capture DAI" (v6 08/25).
The two changes merge without conflict in a three-way merge (git am -3).

The allocation of the reset action is reached in only a few runs of
the test, because the number of allocations before the probe varies by
one from run to run. The numbers above are from a run that reached it;
in the other runs every leak of the first kind is in the hwmon
registration.

The fix and this changelog were drafted with an AI coding assistant and
checked by a separate AI review pass; I reviewed the analysis and the
change before sending.

The test module used for the reproduction above is not part of this
patch; I can send it if that is useful.

diff --git a/sound/soc/codecs/wsa883x.c b/sound/soc/codecs/wsa883x.c
index 64391d654a08..f9a7b7baec2b 100644
--- a/sound/soc/codecs/wsa883x.c
+++ b/sound/soc/codecs/wsa883x.c
@@ -465,7 +465,6 @@
 struct wsa883x_priv {
 	struct regmap *regmap;
 	struct device *dev;
-	struct regulator *vdd;
 	struct sdw_slave *slave;
 	struct sdw_stream_config sconfig;
 	struct sdw_stream_runtime *sruntime;
@@ -1606,18 +1605,13 @@ static int wsa883x_probe(struct sdw_slave *pdev,
 	if (!wsa883x)
 		return -ENOMEM;
 
-	wsa883x->vdd = devm_regulator_get(dev, "vdd");
-	if (IS_ERR(wsa883x->vdd))
-		return dev_err_probe(dev, PTR_ERR(wsa883x->vdd),
-				     "No vdd regulator found\n");
-
-	ret = regulator_enable(wsa883x->vdd);
+	ret = devm_regulator_get_enable(dev, "vdd");
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to enable vdd regulator\n");
 
 	ret = wsa883x_get_reset(dev, wsa883x);
 	if (ret)
-		goto err;
+		return ret;
 
 	dev_set_drvdata(dev, wsa883x);
 	wsa883x->slave = pdev;
@@ -1647,11 +1641,9 @@ static int wsa883x_probe(struct sdw_slave *pdev,
 		return ret;
 
 	wsa883x->regmap = devm_regmap_init_sdw(pdev, &wsa883x_regmap_config);
-	if (IS_ERR(wsa883x->regmap)) {
-		ret = dev_err_probe(dev, PTR_ERR(wsa883x->regmap),
-				    "regmap_init failed\n");
-		goto err;
-	}
+	if (IS_ERR(wsa883x->regmap))
+		return dev_err_probe(dev, PTR_ERR(wsa883x->regmap),
+				     "regmap_init failed\n");
 
 	if (IS_REACHABLE(CONFIG_HWMON)) {
 		struct device *hwmon;
@@ -1671,18 +1663,12 @@ static int wsa883x_probe(struct sdw_slave *pdev,
 	pm_runtime_set_active(dev);
 	ret = devm_pm_runtime_enable(dev);
 	if (ret)
-		goto err;
+		return ret;
 
-	ret = devm_snd_soc_register_component(dev,
-					      &wsa883x_component_drv,
+	return devm_snd_soc_register_component(dev,
+					       &wsa883x_component_drv,
 					       wsa883x_dais,
 					       ARRAY_SIZE(wsa883x_dais));
-err:
-	if (ret)
-		regulator_disable(wsa883x->vdd);
-
-	return ret;
-
 }
 
 static int wsa883x_runtime_suspend(struct device *dev)

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
-- 
2.43.0

