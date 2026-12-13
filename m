Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797179640;
	b=pUwNxHc/iiizMxSNBjr6f4Yn33QJTVQXGf9gaDg7DhyACqNKDVFtgUn/2NjdApz0F7tZ
	 z5YXpDRdllr6IiTpx9vbwfAtiZ4V2B4Y7l0EBhtkLdRRH2DmAuJIBrUAJt4N38o3Dwn06
	 rD3VU6SAxn7i0v8QCVUn5g5s6/7Y9UL2mGKbE1UgLuPMPvezMkej7sTSrg4Yos0+2ZvDF
	 g3FLZU84sRV2nPRl/zw24018CYV7ryEgD0cS0lTe/WTkfFc5+v0iv6hs08cEkKyN19mEQ
	 g5JIP6nEqzzXe1CUHsvu8/hoifqjiv7U7WF5oTlwZPOs+ABqR34sJpiZT7ByqQaMChQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179640;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=E8FM47/QaVBbmSXTfvEO1JWBRB81TYDIhOWfd1ipmj4=;
	b=dKL+IpyGR0P3p6U3BP/D4EkqldmEzeg4oUYVZK47DdFNdgHYXtIuJKXOtO0Q1E/Q+GEi
	 DaMdT3wilJkyOB0Wh5dEYIdbRVuHP56fypJ9GozyX5SXJXWTjLGguHiEHZR4lWZx4cOZm
	 625LFrL1ep44+C0LT7HBOCxxPsIViGy4dAZAJyWX/V7XZdYEoeZKbWoGrXt4G80yyg3aL
	 db1CE6btA/6mcPuO0ZsdhlpbvQULaqpgJw/MIvaEY5TD+5FkumFEGYX1bRyiz/TK1w8+V
	 7VC4Hzqu3QjAL6t7rUv136QuwkPDgqVYlt9D+iA1YDrphpO2n2DtE8heb6SEWckMXzg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="m/dD2450";
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB18F606A327;
	Sun, 13 Dec 2026 16:34:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m/dD2450
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797179640;
	b=iGNRz8xF0NVjRDq+R88ht5/eW0XHb/AksWSaOqMlnWUuwXtpsbe21smf6ilKDr6AlzRI
	 lLOxtjeJXsp6KTG6+a+C34Ok8qQBHbaYblcUeor0S2VGf5XX/fA9bK7MGfrHev3WV1Z0A
	 1emXjjzyCEnPfPyIbcK/xY0cKMFPG1izelQCAT1ShzG0odisH/U4erifSEaXSdIJHVQ6j
	 4VKmIL94xHKJsMDhBcCfzLBQJuTdR9RTaQ9KoYxLOgx/5w/LMc4vn+i+FQABu6nh+JsME
	 2XqpiGDWg4qmzDvtywFU5/mCRipPDaHRt99XcXeCSkQA9383Zg1IOvsGS10SXK2WYww==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797179640;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=E8FM47/QaVBbmSXTfvEO1JWBRB81TYDIhOWfd1ipmj4=;
	b=0vzL6lL1OU3HW3Ohtfks8JSR6MLzgyKERLbsob3eKZbASLibDL8F5vEFP590PO6Z0fkv
	 ISq87nUsAtBMQwvqS5pfcdYFB/T150HuUmZvTSRMOOPyDJCiweiSdIZrmSOTkuPoDj0yZ
	 fTQuR4sPeaORinovdRkVbik9At7a0fBuTKWOzb/71Yfm0oko6FvuEIDzw+wAaqrgktQS5
	 q8KY7OqKS3itT0oxFv8wnWIOAqPIb+Ypng8KK+BadMRqPTQMFJaXuaOpeiBipQrhi7Q/2
	 UwQubm6rWJk2vjWYMRWVdJDra4MoDmLQVlL5HjKBtMmrh3jiltGmYsNefd2XqcEWMRw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9DF061F01562;
	Sun, 13 Dec 2026 16:33:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797179640;
	bh=E8FM47/QaVBbmSXTfvEO1JWBRB81TYDIhOWfd1ipmj4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=m/dD2450sH6UguFrQiXigIV2Dr+mF6wwT1t3ULj95gS3ewT4dvkf/cYYmlXK38Tvt
	 FA5B5Q2gSFzIDDHtWcU7XgKT7jNczhXUCH9i0JEYuZRroSZG3kJWJwQ3kGMUlBt3zP
	 hozgN+vVlHMGpKg0uUS/pynAT3l5Qxy8HOcYl8FjlMoho8K017+SmaQ5HbsrMKMNrf
	 CVQSHhhwyj9xquPhxrbXBupJkK28olFV3cAWG8WNgbvbe6vqF5oSh+kkWyC/BsnImS
	 tvapeJ7qHFHeUoF5vvo7j8lbeP1+Op3IhEmP97Xo+SLH78B1IYSYYtBN6w0Mr7HjfK
	 TJMkWL0ZcNKWg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2C8F95356E;
	Sun, 13 Dec 2026 16:33:59 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Sun, 13 Dec 2026 16:33:57 +0000
Subject: [PATCH v2 1/2] ASoC: Intel: sof_es8336: Unregister the card before
 putting the GPIOs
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
Message-Id: <20261213-sof-es8336-v2-1-fb49e8b15276@gmail.com>
References: <20261213-sof-es8336-v2-0-fb49e8b15276@gmail.com>
In-Reply-To: <20261213-sof-es8336-v2-0-fb49e8b15276@gmail.com>
To: broonie@kernel.org, kai.vehmanen@linux.intel.com, 
 peter.ujfalusi@linux.intel.com, yung-chuan.liao@linux.intel.com, 
 cezary.rojewski@intel.com, liam.r.girdwood@linux.intel.com
Cc: pierre-louis.bossart@linux.dev, mchehab@kernel.org, perex@perex.cz, 
 linux-sound@vger.kernel.org, tgaraev653@gmail.com, 
 linux-kernel@vger.kernel.org, tiwai@suse.com
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797179637; l=2229;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=hFD/wfS963anRfdjrZkNMoHuttzaPcI1CCnrhk6GoqM=;
 b=7aBoeVdndLyAsIlo4FInHjr3WxhZ9BNXp60uifA+J9tG27301LYDpy0zNiUUypbkvSi7UNmHN
 5GfuOHX9IxLCP+iUeErrsWa0MyMSF+LFQRmsfn+vn2m6GkE3J20oarm
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

From: Suyuan Wang <stevewong@hust.edu.cn>

The card is registered with devm_snd_soc_register_card(), so on unbind
it is only unregistered after sof_es8336_remove() has returned.
remove() cancels pcm_pop_work and puts the speakers GPIO before that.

Unregistering the card runs snd_soc_dapm_shutdown(). If the speakers
were on, the PRE_PMD event of the "Speaker Power" widget calls
sof_es8316_speaker_power_event(), which queues pcm_pop_work again.
The work runs 70 ms later and sets the GPIOs that were already put.
By then devres may also have freed priv, which the work uses.

Register the card with snd_soc_register_card() and unregister it at
the start of remove(). Then flush pcm_pop_work instead of cancelling
it, so that the work queued by the DAPM shutdown still switches the
speakers off, and put the GPIOs after that.

Found with a static analysis tool and checked by hand.

Fixes: a164137ce91a ("ASoC: Intel: add machine driver for SOF+ES8336")
Cc: stable@vger.kernel.org
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
 sound/soc/intel/boards/sof_es8336.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/sound/soc/intel/boards/sof_es8336.c b/sound/soc/intel/boards/sof_es8336.c
index d86e4aa940ec..5b580e0eb304 100644
--- a/sound/soc/intel/boards/sof_es8336.c
+++ b/sound/soc/intel/boards/sof_es8336.c
@@ -775,7 +775,7 @@ static int sof_es8336_probe(struct platform_device *pdev)
 		card->components = soc_components;
 	}
 
-	ret = devm_snd_soc_register_card(dev, card);
+	ret = snd_soc_register_card(card);
 	if (ret) {
 		gpiod_put(priv->gpio_speakers);
 		dev_err(dev, "snd_soc_register_card failed: %d\n", ret);
@@ -795,7 +795,8 @@ static void sof_es8336_remove(struct platform_device *pdev)
 	struct snd_soc_card *card = platform_get_drvdata(pdev);
 	struct sof_es8336_private *priv = snd_soc_card_get_drvdata(card);
 
-	cancel_delayed_work_sync(&priv->pcm_pop_work);
+	snd_soc_unregister_card(card);
+	flush_delayed_work(&priv->pcm_pop_work);
 	gpiod_put(priv->gpio_speakers);
 	device_remove_software_node(priv->codec_dev);
 	put_device(priv->codec_dev);

-- 
2.34.1


