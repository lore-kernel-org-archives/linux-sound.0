Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796819795;
	b=pd152hNzEy221XVnq/y0E31IxRr0jcFP5H3slWpLW8qQD6EZfI6HDlXX8ov0aBFGPsc5
	 vTThnKTormUKOAD4ABHU+YdVCRRzrFkY8XRaPYeY7GpIAYshlclQ7vYLkfR1WSjxnH8xf
	 x6hbQI1Bo1t26O2Zi/K4iJ5mVIe1ARnaknTiGH03v7vGIURbnVQxUkUXYhMP3EF+swwsz
	 qcN7lQxDijAtJGQ1PrMbBH9grCDWlitHkPHdFp0J9R+BQMUr0FaJVgsL6ZGNIe/o6aQfT
	 YN3YBTQiANve4z8u2cuRFTaP5JlvlB7+DxYEg7NJFSEIm2jxa8p4HTwGRteUaeodTaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819795;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=wGkHC1Ib4Roo4sH+VzNCMP33ggLii79I2pD1NJqJ5iE=;
	b=iIVL77KIcwGkioqG+EZyA9G1VwfqgXb3voz4bds+5uWIX0xenmAfF/34GxnP1C58Veuw
	 HcIOVdj4d+LHTvmc4tG2qKEblKWeGOa8oN0H8XtbI1KYGhYxM3fSNyq+OcxquIBIMkxXE
	 0RGTBsWQt+NF2kTctdkqyg31PZqohtTjtdaACtIhqqpwkYQvDN/b1SZV2r1UZSfMFMjWL
	 l8O4k9ffBDX3pGbTSCmBnkawEptxomzJGnRhWRUG4g2snbAazCGDri646iuLTACZZt772
	 iJpa9NAmCvOpa6WI/6xSFhXf2qmSnBKYkM/cGGqiqpfD3J2jtPOvE9LfjTACCitD8gA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mDjv10jN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6BE6606A339;
	Wed,  9 Dec 2026 12:36:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mDjv10jN
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796819795;
	b=YtFhV8wXmVis4lmRQFkVYVlEKpCuvGhecdPmU7O0DG2k4uiX7jqPgHQ5FcMrRn96EQMu
	 zEAb62shvq+HrGgjle8ApXRVE3W0LVZDDpeCNypI415s/kQw7aowzXOJSmVQDS7zBpiUk
	 LlVmQZMjcBKnPqpDSYATPoKWOAqfNNX4uGybgVrH+qJ69ilNjChwL7gGYpfVLjgyachlR
	 WtSRx+fsFanGxYllpaOS3Tqmal4KIUCn5764OHfaaEA+fhKgTtrSQxoqk6NYm6LaLhd5C
	 jlkTnlKmqyOcIR8m9GAW40Jc07CC2Xdctton7az30wkaszguRSrPcUWLbYfmSa2UX3w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796819795;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=wGkHC1Ib4Roo4sH+VzNCMP33ggLii79I2pD1NJqJ5iE=;
	b=Bw7Wg2NT+aXfwAkr1jMOhlrBFBvjruNaq7C5nA7vws1817ADBOqXS/NipfC764v2AfWS
	 exYCX6bJ1gJSljOXhBpv3tpzTqdhOitdQrR1Ce2ZuXxY1R2qPWusQGlDcDLl3AZcKHJ5j
	 YjRrUUI603EdODpnG6M18YTBjw9F6I+i7lyfTmM4mpipEfEuaPPmjcPypf8Yn0alDOhJf
	 bIJgux6jvTT7iRf06h3L6GGVcDQvMqEE1wxIfO7DJaNeUDmbrkpW5+GJmVJciAYPLBasl
	 4xuyiDNyALs0rqI0gxaoklVWVNjeOLthB2s6oJjNRy9c2NTtk3SfIHDvnd71e2crLZA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9ECFA1F0092B;
	Wed,  9 Dec 2026 12:36:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796819795;
	bh=wGkHC1Ib4Roo4sH+VzNCMP33ggLii79I2pD1NJqJ5iE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mDjv10jNX8NOjuN40+DZ584uVWD7S4MYdWKBERB+5w+HKIcpmbsso/zBF+5pfXxmV
	 zXtK/z7tkJxv4y72l/DsaLaXasE4pJXN44gRtBRP0b6mFFsXG3W69Z0KEZpfvV/Ene
	 rBv1s4cJ4kAvQjViSrd4rpYQFCSciIrV0BsuXviQMrjgmxyVJASNeogfRguHwDh8eZ
	 mYmNsED7qMG1k16RYcd0Pu9s0IQpKxkE2AlCu8eVvhk4AyKjZ7iCLLt20Nq9AmkLVg
	 9SZaee0JimKgH9Na6aFMo6TwCWmU8/to826NimlQEdZP75gkAFRKURJ588yoJ34ycI
	 phIt4gYa5K5rA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2946351917;
	Wed,  9 Dec 2026 12:36:34 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Wed, 09 Dec 2026 12:36:34 +0000
Subject: [PATCH v4 4/5] ASoC: arizona-jack: Put the micd-pol GPIO only
 after the component is gone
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
Message-Id: <20261209-arizona-jack-remove-v4-4-a4873503303d@gmail.com>
References: <20261209-arizona-jack-remove-v4-0-a4873503303d@gmail.com>
In-Reply-To: <20261209-arizona-jack-remove-v4-0-a4873503303d@gmail.com>
To: broonie@kernel.org, hansg@kernel.org, lgirdwood@gmail.com
Cc: linux-kernel@vger.kernel.org, perex@perex.cz, 
 patches@opensource.cirrus.com, linux-sound@vger.kernel.org, 
 peter.ujfalusi@linux.intel.com, tiwai@suse.com, 
 kai.vehmanen@linux.intel.com, yung-chuan.liao@linux.intel.com, 
 pierre-louis.bossart@linux.dev, ckeepax@opensource.cirrus.com, 
 cezary.rojewski@intel.com
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796819791; l=7022;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=20Xo9YF9/iP8BxvJpihSFbOlhidiqrNbGhvaoHslHfM=;
 b=CzQoQ9uQDdHlooervk/KqFGDoOa69XpwSnyhezkV28ypH76zwEmaFG5hKWJelK0Kw59FOm0pv
 Oivo/U2q/CaDkoi+pmXc/jxhp64ZNxvWUgv00lruhqfUNDKqKInieoX
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

From: Suyuan Wang <stevewong@hust.edu.cn>

The wm5102, wm5110, wm8997 and wm8998 codec drivers register their
component with devm, but put the micd-pol GPIO in their platform remove
callback through arizona_jack_codec_dev_remove(). On codec unbind the
remove callback runs first, and the component is only unregistered
afterwards by devres. Unregistering the component unbinds the card,
which is where the machine driver disables jack detection again. Until
then the jack interrupts and works are still active, and
arizona_extcon_set_mode() can use the GPIO that was already put.

Put the GPIO through a devres action on the codec device instead,
registered in arizona_jack_codec_dev_probe(). That runs before the
component is registered, so devres puts the GPIO after the component is
gone. arizona_jack_codec_dev_remove() has nothing left to do, so remove
it.

Sashiko pointed this out while reviewing v1.

Fixes: ffcc84b9e814 ("ASoC: arizona-jack: convert into a helper library for codec drivers")
Cc: stable@vger.kernel.org
Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
 sound/soc/codecs/arizona-jack.c | 26 ++++++++++++++------------
 sound/soc/codecs/arizona.h      |  1 -
 sound/soc/codecs/wm5102.c       |  3 ---
 sound/soc/codecs/wm5110.c       |  3 ---
 sound/soc/codecs/wm8997.c       |  3 ---
 sound/soc/codecs/wm8998.c       |  3 ---
 6 files changed, 14 insertions(+), 25 deletions(-)

diff --git a/sound/soc/codecs/arizona-jack.c b/sound/soc/codecs/arizona-jack.c
index ef235edc4d20..166be4f12f54 100644
--- a/sound/soc/codecs/arizona-jack.c
+++ b/sound/soc/codecs/arizona-jack.c
@@ -1077,6 +1077,11 @@ static int arizona_extcon_device_get_pdata(struct device *dev,
 	return 0;
 }
 
+static void arizona_jack_put_gpio(void *data)
+{
+	gpiod_put(data);
+}
+
 int arizona_jack_codec_dev_probe(struct arizona_priv *info, struct device *dev)
 {
 	struct arizona *arizona = info->arizona;
@@ -1149,10 +1154,13 @@ int arizona_jack_codec_dev_probe(struct arizona_priv *info, struct device *dev)
 	else
 		mode = GPIOD_OUT_LOW;
 
-	/* We can't use devm here because we need to do the get
-	 * against the MFD device, as that is where the of_node
-	 * will reside, but if we devm against that the GPIO
-	 * will not be freed if the extcon driver is unloaded.
+	/*
+	 * The GPIO has to be looked up on the MFD device, as that is where
+	 * the of_node resides, so devm_gpiod_get_optional() can't be used.
+	 * Put it through devres of the codec device instead. The codec
+	 * registers its component with devm after this, so on unbind the
+	 * component is unregistered, and jack detection is stopped, before
+	 * the GPIO is put.
 	 */
 	info->micd_pol_gpio = gpiod_get_optional(arizona->dev, "wlf,micd-pol", mode);
 	if (IS_ERR(info->micd_pol_gpio)) {
@@ -1161,17 +1169,11 @@ int arizona_jack_codec_dev_probe(struct arizona_priv *info, struct device *dev)
 		return ret;
 	}
 
-	return 0;
+	return devm_add_action_or_reset(dev, arizona_jack_put_gpio,
+					info->micd_pol_gpio);
 }
 EXPORT_SYMBOL_GPL(arizona_jack_codec_dev_probe);
 
-int arizona_jack_codec_dev_remove(struct arizona_priv *info)
-{
-	gpiod_put(info->micd_pol_gpio);
-	return 0;
-}
-EXPORT_SYMBOL_GPL(arizona_jack_codec_dev_remove);
-
 static int arizona_jack_enable_jack_detect(struct arizona_priv *info,
 					   struct snd_soc_jack *jack)
 {
diff --git a/sound/soc/codecs/arizona.h b/sound/soc/codecs/arizona.h
index 766a29a23893..2e283748a1e0 100644
--- a/sound/soc/codecs/arizona.h
+++ b/sound/soc/codecs/arizona.h
@@ -385,7 +385,6 @@ static inline int arizona_unregister_notifier(struct snd_soc_component *componen
 void arizona_get_audio_pdata(struct arizona *arizona);
 
 int arizona_jack_codec_dev_probe(struct arizona_priv *info, struct device *dev);
-int arizona_jack_codec_dev_remove(struct arizona_priv *info);
 
 int arizona_jack_set_jack(struct snd_soc_component *component,
 			  struct snd_soc_jack *jack, void *data);
diff --git a/sound/soc/codecs/wm5102.c b/sound/soc/codecs/wm5102.c
index b52f1d30c3c0..e19d1c219d93 100644
--- a/sound/soc/codecs/wm5102.c
+++ b/sound/soc/codecs/wm5102.c
@@ -2135,7 +2135,6 @@ static int wm5102_probe(struct platform_device *pdev)
 	arizona_free_irq(arizona, ARIZONA_IRQ_DSP_IRQ1, wm5102);
 err_jack_codec_dev:
 	pm_runtime_disable(&pdev->dev);
-	arizona_jack_codec_dev_remove(&wm5102->core);
 
 	return ret;
 }
@@ -2153,8 +2152,6 @@ static void wm5102_remove(struct platform_device *pdev)
 
 	arizona_set_irq_wake(arizona, ARIZONA_IRQ_DSP_IRQ1, 0);
 	arizona_free_irq(arizona, ARIZONA_IRQ_DSP_IRQ1, wm5102);
-
-	arizona_jack_codec_dev_remove(&wm5102->core);
 }
 
 static struct platform_driver wm5102_codec_driver = {
diff --git a/sound/soc/codecs/wm5110.c b/sound/soc/codecs/wm5110.c
index 34a6ef555530..0767411f7e86 100644
--- a/sound/soc/codecs/wm5110.c
+++ b/sound/soc/codecs/wm5110.c
@@ -2498,7 +2498,6 @@ static int wm5110_probe(struct platform_device *pdev)
 	arizona_free_irq(arizona, ARIZONA_IRQ_DSP_IRQ1, wm5110);
 err_jack_codec_dev:
 	pm_runtime_disable(&pdev->dev);
-	arizona_jack_codec_dev_remove(&wm5110->core);
 
 	return ret;
 }
@@ -2518,8 +2517,6 @@ static void wm5110_remove(struct platform_device *pdev)
 
 	arizona_set_irq_wake(arizona, ARIZONA_IRQ_DSP_IRQ1, 0);
 	arizona_free_irq(arizona, ARIZONA_IRQ_DSP_IRQ1, wm5110);
-
-	arizona_jack_codec_dev_remove(&wm5110->core);
 }
 
 static struct platform_driver wm5110_codec_driver = {
diff --git a/sound/soc/codecs/wm8997.c b/sound/soc/codecs/wm8997.c
index f4608c1f16bb..0bfd167c61d3 100644
--- a/sound/soc/codecs/wm8997.c
+++ b/sound/soc/codecs/wm8997.c
@@ -1181,7 +1181,6 @@ static int wm8997_probe(struct platform_device *pdev)
 	arizona_free_spk_irqs(arizona);
 err_jack_codec_dev:
 	pm_runtime_disable(&pdev->dev);
-	arizona_jack_codec_dev_remove(&wm8997->core);
 
 	return ret;
 }
@@ -1194,8 +1193,6 @@ static void wm8997_remove(struct platform_device *pdev)
 	pm_runtime_disable(&pdev->dev);
 
 	arizona_free_spk_irqs(arizona);
-
-	arizona_jack_codec_dev_remove(&wm8997->core);
 }
 
 static struct platform_driver wm8997_codec_driver = {
diff --git a/sound/soc/codecs/wm8998.c b/sound/soc/codecs/wm8998.c
index 9eb82d46346c..68c49e465fd5 100644
--- a/sound/soc/codecs/wm8998.c
+++ b/sound/soc/codecs/wm8998.c
@@ -1397,7 +1397,6 @@ static int wm8998_probe(struct platform_device *pdev)
 	arizona_free_spk_irqs(arizona);
 err_pm_disable:
 	pm_runtime_disable(&pdev->dev);
-	arizona_jack_codec_dev_remove(&wm8998->core);
 
 	return ret;
 }
@@ -1410,8 +1409,6 @@ static void wm8998_remove(struct platform_device *pdev)
 	pm_runtime_disable(&pdev->dev);
 
 	arizona_free_spk_irqs(arizona);
-
-	arizona_jack_codec_dev_remove(&wm8998->core);
 }
 
 static struct platform_driver wm8998_codec_driver = {

-- 
2.34.1


