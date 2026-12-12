Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797075498;
	b=FOLvlG/vDJhlgzbHMLlvYiet9JDyDF5C7ymj+yBHyzIETCJcQ/LsGUZAxvcEiVaWQ7kh
	 8BG8zPo+dX380O80MshuGZYOoZUBiehCLnPrP8iPq1eQz1tXR9XipdbKQJfN6vxBkh+1i
	 uuBFx76zSnZ2ND8DsdaTvd7X7w6WacCr8CKCZlu8PJ9v3Kt7BBEAUCph99FNqm/YRAlrj
	 tdYKFA9zPo1sbjeByJldChD6hxfGJVFOxwyEuqWOjkDcq6524BEQxyxHtBygpBhDcVpOn
	 pZHJ3eKwibOhBhb4HoHOauOT3iK2Jlvdr7fkCaP0mdjpM8zrOW+FfMZuQNBfUMOoWEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797075498;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=GA/VxiCG1bq+CV3rKBR2JWRR5CuORAy3sxWlC5lXq3E=;
	b=M1KpPtEqrVcQV5R1cV2PvBQpab8nIpEuHhLrSqe6f8DidsGy7EpdZNgeLZ0T+wlengyf
	 gU0+dASDIcsi2XraCYtQelBzRKe4JtdVuQtM7PqByO3UOei+WBjd7XKe9lJZTFSV36dA6
	 tKN2sz/OHUqUxihNO9gQiYiYc4RsuLLNmht3/Z7q3YOcAdaKjHYAUD8RyeTu/smK3tGCz
	 hj7Aj4Pzv5DB0mdnUqOhJXGgvQMNq/TMi7tx46LGFTLTdEeD4A7GHNqcjHdW7hTrTw0Mq
	 Egi0/qYrVYqUMkojtIPakKWYZe3/PDYahMHE1SKIcyObnbX/Hu5+NAUAfxyspgeJLog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YO3U9PZX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BC78606A329;
	Sat, 12 Dec 2026 11:38:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YO3U9PZX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797075498;
	b=vlpOwpFbkhL1pVMo248ift7gELjAAejiIm6KpPcdwzex9NXNipnc+eL8JqJoHNPz97ev
	 IH7PraCZOjoZjq/Gph2RlU5wir4yamA7Wo9jT6K04zJtWMopUdVwjmFpoEYYAInBx0NYo
	 rrTbOI3r/aDqTsZ1y44BxjToqv3zQ+vj7vMXKxVSLHqDk1IDrj+4Z2qrN9w4UETjz2cia
	 +UppcGSSCYGPHX/WhOXr+XmMxR/+RxDF5P2Ko9gBs0Db0jMdBJUWjgnO3BiQOg63k5wfg
	 XSqNUB2YBewngbCZZiZ2mV89ZvtQ34Jp8xYDWSQDid5Kw8fHJbEK9iZZs0NscLwf41Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797075498;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=GA/VxiCG1bq+CV3rKBR2JWRR5CuORAy3sxWlC5lXq3E=;
	b=TZ2fXEA8bXmRuGdeZI5aieFYT5tVH0ZozCAis3xK/R/AN8Y+R0TOc3PkCv1QnCUygXlD
	 eaVKFPRKQ+nVbLJtWbaZSSzzuJ7FBBRPM8k7p2b1dMmcxgHN4xHeCkTUxskwvAJnvGHnh
	 N3bhzFAMb3m60Ls5Sd+sm/csG3guqst5+ev/kbwAhTBF26itgQqqGq3IWY+9hrx7yvm9f
	 y64hUBpR3nxCavzcp9ZK4gYt98xqYP20cho1SP5yKQBYTG/jLHVxMaUtbSmLtcNgAuPyR
	 RUhVRGbTjw9EEAbQhF2WrW3hJJ96trOiZxE10qTE55ppT4RUvMx/xdq4+GbtjXvFzCA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C00B61F01564;
	Sat, 12 Dec 2026 11:38:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797075498;
	bh=GA/VxiCG1bq+CV3rKBR2JWRR5CuORAy3sxWlC5lXq3E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YO3U9PZXgXAz9T5XX2rvVmk+c53oS4lXFkg8ueEoUiNYhlmPJyLADOSpnCrq4KgNP
	 qwGMYxeQOozgtwDW1XZLwHHChe7ADqHmEXINYJRU/j7AhnyjFlMypcubvAt6fhMKI/
	 UCYE04W/MYBsyfgg37qgLOmGHlbJA8kXXS3jFAb7vSuaZeoWinsymqMV1OkdOvuxLC
	 zJ2YVX6sUXfKhzTnwtBKiG0beUqc4SVicNqgvdWKS5VkkU0fcoBh4h0i23Zdj/FvZd
	 T0cm2I7mLIlPdLr6azxp7LSVNPVU+xCFMNF+8q9VHUN1IXUEG+S6inBjgD9qRGhMDJ
	 EDzRTnIDUtegw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 50ACB52E2E;
	Sat, 12 Dec 2026 11:38:17 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 11:38:16 +0000
Subject: [PATCH 2/2] ASoC: Intel: sof_es8336: Release the headphone GPIO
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
Message-Id: <20261212-sof-es8336-v1-2-105a0c5eb72c@gmail.com>
References: <20261212-sof-es8336-v1-0-105a0c5eb72c@gmail.com>
In-Reply-To: <20261212-sof-es8336-v1-0-105a0c5eb72c@gmail.com>
To: broonie@kernel.org, yung-chuan.liao@linux.intel.com, 
 peter.ujfalusi@linux.intel.com, cezary.rojewski@intel.com, 
 kai.vehmanen@linux.intel.com, liam.r.girdwood@linux.intel.com
Cc: linux-kernel@vger.kernel.org, perex@perex.cz, tiwai@suse.com, 
 tgaraev653@gmail.com, pierre-louis.bossart@linux.dev, 
 linux-sound@vger.kernel.org, mchehab@kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797075495; l=2402;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=bbMz150+L2PDo0A1rzKDY7eU15r3XnCUmXqVguDP6hU=;
 b=KZ+Yfq2NV2Q8eJQvkAIo0oYj87fu2ymYyPyWXnoB4CyN8rh/4zso0VFTeZdJ0O99ocUF3TZSz
 fGj9Wh7grAxC3vX66sndrtteDI51TxdoXbC7iKtYexPKG/kNll7kRJB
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
index 57728f940363..925215c12980 100644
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
 	cancel_delayed_work_sync(&priv->pcm_pop_work);
 	gpiod_put(priv->gpio_speakers);
+	gpiod_put(priv->gpio_headphone);
 	device_remove_software_node(priv->codec_dev);
 	put_device(priv->codec_dev);
 }

-- 
2.34.1


