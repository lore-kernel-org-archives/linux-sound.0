Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797179640;
	b=EQJ0EKVVav/3AaFjdbYoBq08lW0fgC7J5Ama8TmqCo2RVyc/78md7zc/030gqHGQTUtQ
	 t3iJYsLTT1LV4PTwOY8ZtEaTEQjalfKiP2qkbl9v9KTUIz1EZ9e8pU0VqaS7DbEXNcJDP
	 eC/I3Nc3Iq+Z9qL/2XDiYxJdPewigoDMbYvfozrDig237tOpazzfTvl0K/lrLV7xIkAFc
	 /6IzpVLxuNWtSidGGNhd6znqu6xuszN1oL8gBRBzihWehWVLUW5WUG81c2dg5pYS8wtKS
	 odd1ABYBb6+rXpSlKnvVIxBP6dm09GTp3wy1KIfmdfJfp0w7R5htJwIz5UFdb/4ixow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179640;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=ffs6Be0T57Mq6uM3UY80gvO4t9WMg+ClseDKlGlJBKE=;
	b=kDAeTA+MxVV544QbhB8YlDhJT8+cvEgrpyj9JDtp36NQbVrSOUIbwgCXILsluuUGnUBF
	 PiSMp/yyXMcnb3FVcjgBGISGMJOEbOyhEGDxhYeL33el0yC8xTQ5ZSdeayR+KjMI6h7wX
	 526TLAGUp36xwoVyI99MjPWIms/OnlcH61mZE1Ss0l2crtZH+azb7siwPydxTesZ/1t68
	 0wJt//hJQ1x2fFO+rEwUtfIRV1e64ZTb5S1Q1d0c5htTP4X1itWsVgCkhrNRQVCT0gQMZ
	 tZiMmIV4YZlJe1TtWlYIdBa7qPVMYNsOB9W9ZVw3zdE4r7B1GWW0OoGrUC9tWC+ksMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LZ2Az3Dh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B212D606A329;
	Sun, 13 Dec 2026 16:34:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LZ2Az3Dh
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797179640;
	b=SPW3Ypkz5htuGD3uAdcb4H1Bl07EPJLzUcdY75rDvjYT4yB6vfr2kccMEKVW617mAXYc
	 wsZRd4NcluUajvU2ulQs0mCQ5v+dGpbrNvsLagyZsoPzN11eq2Ps+ywG+nI3KimSA879u
	 SQW6qZ5OOuITmpqMqmjAd6gaf87Axle8iunY+aHWAfX6BcfBJR1SZtg+2nZAA0WH+3k80
	 ZzfX00hAlp18rHnQ9PmmarSVwzOS8P7EfFWAY/0KBELeLScrs3mnNPx1BHg5w9lbx6pAS
	 GgoDcSAv5fg3MQfnSWu2tjT/sLPml4vjjrJ/F0j+p3T500UiWzEnjUWgZUX/i8xE79w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797179640;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=ffs6Be0T57Mq6uM3UY80gvO4t9WMg+ClseDKlGlJBKE=;
	b=W/pVYax/jExiKKHB3p1AZoPq90FHhCC04miPFuek95cyvSUXN5xtC0a/XguTWPb2vTzd
	 M15PnaeGm2Vdno/hIo9mLbPOHP8onO9tTY1ctqodR/0v+QWeDmfUYTlCPFWrP3Pb4TMdu
	 oy0oh/TwArPRMU9+I+EBjOltCofvgdehyLhL0mtIf9jHuB6mGKO4aDZ3Ab7aRzhZG+iBi
	 WhKbwxxao87Aisxtyw2j6HywuMo7vB6onTG4EgR8cfwWvlp+Sx3qg/cuQw6wSu7Ywlp80
	 HLDpJuR29mYvLwqMcrGd6ynpRxZideptlg57Gf3VJVMiBDkTtRYC7o+jf2FDcnBU5Dw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D36881F01563;
	Sun, 13 Dec 2026 16:33:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797179640;
	bh=ffs6Be0T57Mq6uM3UY80gvO4t9WMg+ClseDKlGlJBKE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LZ2Az3Dh/yfB88dBmhNt87xHKdHRfrcgzXx/BGPB4CH6+r7KWuRbQPBR0aHss34uz
	 SStSdYEWULryIpxTUVu9exW31/RNFb8XEK8GVEX2UqZVgeUKbhloE3WGAtHN70+EbE
	 +t2BTQa/tRe14JakeO40qsvj1aQ+BbpWbVevXXYiiJhkZuGr73+/d4I25TGWpwi4w+
	 EnHZVsWKYdVe3PTX5q74tvp/ktnDWB+NhNNaKh96TpJCkAdrx2THVc7ayv5ZsXD6QA
	 pCxbBvgsKClz39ToMRzzSFKvh7SNRxowh0lzlq51yKxOqUiqvVVmJBkuf5c7ppMLIw
	 BhGT+rv0z37MQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 607A553576;
	Sun, 13 Dec 2026 16:33:59 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Sun, 13 Dec 2026 16:33:58 +0000
Subject: [PATCH v2 2/2] ASoC: Intel: sof_es8336: Release the headphone GPIO
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-sof-es8336-v2-2-fb49e8b15276@gmail.com>
References: <20261213-sof-es8336-v2-0-fb49e8b15276@gmail.com>
In-Reply-To: <20261213-sof-es8336-v2-0-fb49e8b15276@gmail.com>
To: broonie@kernel.org, kai.vehmanen@linux.intel.com, 
 peter.ujfalusi@linux.intel.com, yung-chuan.liao@linux.intel.com, 
 cezary.rojewski@intel.com, liam.r.girdwood@linux.intel.com
Cc: pierre-louis.bossart@linux.dev, mchehab@kernel.org, perex@perex.cz, 
 linux-sound@vger.kernel.org, tgaraev653@gmail.com, 
 linux-kernel@vger.kernel.org, tiwai@suse.com
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797179637; l=2396;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=sKfVIoPh3GD0i7Sp+e49nVY9IDgNc3q42wireU9umeI=;
 b=tCEr9ySFjDqin+0mUri1u7vl1HjcUK1W6jWl/PGyeub53ArMb+Sl05z0yoQl5D7auChHXlszr
 VDLyOudJnsaADYbYJsD5ChCd+Wkd+bK5RvUxvdCx5DxeoZbihpex7p5
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

From: Suyuan Wang <stevewong@hust.edu.cn>

sof_es8336_probe() gets two GPIOs with gpiod_get_optional(), one for
the speakers and one for the headphone. Only the speakers GPIO is
released again:

 - if getting the headphone GPIO fails, the speakers GPIO is not put,
 - if snd_soc_register_card() fails, the headphone GPIO is not
   put,
 - sof_es8336_remove() puts the speakers GPIO but not the headphone
   GPIO.

Since the headphone GPIO stays requested after an unbind, a later probe
cannot request it again.

Put both GPIOs on the probe error paths and in remove().

Found with a static analysis tool and checked by hand.

Fixes: 6e1ff1459e00 ("ASoC: Intel: sof_es8336: support a separate gpio to control headphone")
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
 sound/soc/intel/boards/sof_es8336.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/sound/soc/intel/boards/sof_es8336.c b/sound/soc/intel/boards/sof_es8336.c
index 5b580e0eb304..26919c2dc745 100644
--- a/sound/soc/intel/boards/sof_es8336.c
+++ b/sound/soc/intel/boards/sof_es8336.c
@@ -761,7 +761,7 @@ static int sof_es8336_probe(struct platform_device *pdev)
 	if (IS_ERR(priv->gpio_headphone)) {
 		ret = dev_err_probe(dev, PTR_ERR(priv->gpio_headphone),
 				    "could not get headphone-enable GPIO\n");
-		goto err_put_codec;
+		goto err_put_speakers;
 	}
 
 	INIT_LIST_HEAD(&priv->hdmi_pcm_list);
@@ -777,13 +777,16 @@ static int sof_es8336_probe(struct platform_device *pdev)
 
 	ret = snd_soc_register_card(card);
 	if (ret) {
-		gpiod_put(priv->gpio_speakers);
 		dev_err(dev, "snd_soc_register_card failed: %d\n", ret);
-		goto err_put_codec;
+		goto err_put_headphone;
 	}
 	platform_set_drvdata(pdev, &sof_es8336_card);
 	return 0;
 
+err_put_headphone:
+	gpiod_put(priv->gpio_headphone);
+err_put_speakers:
+	gpiod_put(priv->gpio_speakers);
 err_put_codec:
 	device_remove_software_node(priv->codec_dev);
 	put_device(codec_dev);
@@ -798,6 +801,7 @@ static void sof_es8336_remove(struct platform_device *pdev)
 	snd_soc_unregister_card(card);
 	flush_delayed_work(&priv->pcm_pop_work);
 	gpiod_put(priv->gpio_speakers);
+	gpiod_put(priv->gpio_headphone);
 	device_remove_software_node(priv->codec_dev);
 	put_device(priv->codec_dev);
 }

-- 
2.34.1


