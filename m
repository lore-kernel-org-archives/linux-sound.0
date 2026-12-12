Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797075498;
	b=Zu0n/48QtDboFD8EgA7b3eIvFzcKE5So1CXe4BYQ8ZuNUdHy4pDuoHUtrBd+RrGUPMrn
	 eX2rlbkO+T4LKRK4pKH7QSNKzuZCIXPapM7HR7Fd3LbwZlgTfGKt38LnHE9Jmy+MEsmbh
	 tsPJON5zwYYYDNMvbWExzCbTxXsZ9lSmLnqGf6o3DOsdR7Lu6n07Ksog+7NRsUURrCJgP
	 vefD7POY1VDeXPGGALgO1IC/x19ICyRREMVV6rRAT+R0YIKBTHYs9PpBywKl7GW/eBvwI
	 nO8MrG3/UzMZ+5Pcn0uxnH5mLujX++1ezMiWqDkkJEq9B4jMEtwkD1dX8veVdXsPlJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797075498;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=83OlBlZTwVIPbe+QbYcIsldEvi2N7GUta6LJqqRFX1c=;
	b=5fsPwR1F1M35LboT77XMiJJpxNHHFXOOJUyYr5b8R/e6b2FOOOKcRNQ7YvJyaN0B9FtE
	 OleOVzmSBtm8yZim6ZyTWpMyiwpDS48rJb/ixee2ER42YQMjTX+x5C5vnftmFYfqkijWt
	 JGF6dcLC+HLERNFzEWsqsCdnCEfNQnLP1wOJHL7xNKnIncsnSkv0HsCODkGQlD8oRSgGK
	 06z2OkTYFVBRLG0pX8Lk8niMRY+RbAMkBveQDz+xaS5EOrTHYDXTS1FAIJUOMu5kXKR2f
	 U0o6ijeSSlToI4cuV9J2bAWZ3/3fTp0pXsNAbGRdEkDP1ChHhwjYG6x74kjQS37M0bg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="l/hKi5dj";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF8E3606A32C;
	Sat, 12 Dec 2026 11:38:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l/hKi5dj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797075498;
	b=OEX7/V3Kb4LpXzCK23iwBhxRFamyv6VVHNaiuHdWFfQMGOMxVLXKmOjPI+Ug7ExQKEUD
	 e/A0y6B8+8UCngmxQUaNo/ewJ0oCXsXMTJY7/fybgAw14lPV/csyi8EsixenELtgiM3tO
	 n8iFWPS8dSYdurK15MLRTue0wWMXh6kgMITghheVoRA0PslCzLquSouSDcniL0z7PVdvQ
	 0KI3areZ/01ttsFex7xlT87Z4eQzV0asNRpGMoyUkJ0BHld4Qs2Ah2EZlkFoE2EWTDWS5
	 qqJzRMJ6bGo7EJ6sdxIuf309JTOlO/UHE/gIvAGpdxlRdn2ZFB1dpfwDv+YgT6N0ysQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797075498;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=83OlBlZTwVIPbe+QbYcIsldEvi2N7GUta6LJqqRFX1c=;
	b=PlXBk0kAbF/2mLH2gIjrv9dZT1dyDEJA7q5jrbimh20ZB6dq7ob1wd0iLT0jvXsxRtvp
	 9qsAOPH7qScDfj+cz/M5OjR3wnze31+QhdrB8HXTYRcQhgDtV4r6uMWqweTZZm0iTYOxb
	 L+fB0oOjvRekA3LtgX+PX55BPj7snwGnurSACyqGcYhIPZw0d5j92P1Cek1GNVqEb7We9
	 TO36PJXX1MEFCTwU5JGbMmbDje8Cvq7srxwOBgGr43+0uVvPG+ZfmXY24cYQwKAcaJhXA
	 OgEuZJ5gikhV00fY/+PPk0/QZ+oR3CvVn9xR5BDLOQEBZLroTp476AhgUxFfjIrkXIw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8945B1F01562;
	Sat, 12 Dec 2026 11:38:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797075498;
	bh=83OlBlZTwVIPbe+QbYcIsldEvi2N7GUta6LJqqRFX1c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=l/hKi5dj/f4t8wzvI3rE5UhQYpudyJOO5YJUn7UNZCbuCeYJ+6TFhGUWIiVLRHD1i
	 e7FdhXcJq6o068yBQrklRBEKzDmAjfGZDK1tFfnxWCAElSPBuyNHLkBgIIEM3QJFeG
	 X40wkkdpPtHEOioBcTW7y09jgXmyfm8kYN2P4qeiJ53+2Nnr39+m3Cf9RuBomTE0eV
	 Z7ppQ622GlNkzaOC8PWecSBarsaPhuskEN2rzEGG7WEldtOAN5a1TcctfxsGWXhf3k
	 nrsrm5HA6QBg7YubCtA0CpsrB/jQpiUNePuLoG9OtHN8DAJ01BobUOk+tb1izDNXL8
	 McMsal1Lw+5hQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1AB5852E2B;
	Sat, 12 Dec 2026 11:38:17 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 11:38:15 +0000
Subject: [PATCH 1/2] ASoC: Intel: sof_es8336: Unregister the card before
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
Message-Id: <20261212-sof-es8336-v1-1-105a0c5eb72c@gmail.com>
References: <20261212-sof-es8336-v1-0-105a0c5eb72c@gmail.com>
In-Reply-To: <20261212-sof-es8336-v1-0-105a0c5eb72c@gmail.com>
To: broonie@kernel.org, yung-chuan.liao@linux.intel.com, 
 peter.ujfalusi@linux.intel.com, cezary.rojewski@intel.com, 
 kai.vehmanen@linux.intel.com, liam.r.girdwood@linux.intel.com
Cc: linux-kernel@vger.kernel.org, perex@perex.cz, tiwai@suse.com, 
 tgaraev653@gmail.com, pierre-louis.bossart@linux.dev, 
 linux-sound@vger.kernel.org, mchehab@kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797075495; l=2066;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=ySvWro2My/7MDYgK4+M+jgfWAJu5XeuvF5IGmLt65UA=;
 b=OhKGyXWDl1l22M03nxqfN588OrO0mgeFiflJM/Qc+/I3lh3Dv0ZJzOxH5ly257+Et/HbOr/xn
 k2Vzu+OmrctCrSvYIqrnMbQ2M6zRQDw5Ib8imDiG7mVc7DFA+o4WnvE
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

From: Suyuan Wang <stevewong@hust.edu.cn>

The card is registered with devm_snd_soc_register_card(), so on unbind
it is only unregistered after sof_es8336_remove() has returned.
remove() cancels pcm_pop_work and puts the speakers GPIO first.

Unregistering the card runs snd_soc_dapm_shutdown(). If the speakers
were on, the PRE_PMD event of the "Speaker Power" widget calls
sof_es8316_speaker_power_event(), which queues pcm_pop_work again.
The work runs 70 ms later and sets the GPIOs that were already put.
By then devres may also have freed priv, which the work uses.

Register the card with snd_soc_register_card() and unregister it at
the start of remove(), so that the work is cancelled and the GPIOs are
put only after the card is gone.

Found with a static analysis tool and checked by hand.

Fixes: a164137ce91a ("ASoC: Intel: add machine driver for SOF+ES8336")
Cc: stable@vger.kernel.org
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
 sound/soc/intel/boards/sof_es8336.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/sound/soc/intel/boards/sof_es8336.c b/sound/soc/intel/boards/sof_es8336.c
index d86e4aa940ec..57728f940363 100644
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
@@ -795,6 +795,7 @@ static void sof_es8336_remove(struct platform_device *pdev)
 	struct snd_soc_card *card = platform_get_drvdata(pdev);
 	struct sof_es8336_private *priv = snd_soc_card_get_drvdata(card);
 
+	snd_soc_unregister_card(card);
 	cancel_delayed_work_sync(&priv->pcm_pop_work);
 	gpiod_put(priv->gpio_speakers);
 	device_remove_software_node(priv->codec_dev);

-- 
2.34.1


