Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798078827;
	b=wIRojPVoPAUcY4Kp5qqC1j9lGmQC+B/7J5p6erjRCJj4mC/eHfDMOxVx3cSLbbhTxO/n
	 r0FiG0bmsJ4ZLoAPJRjUfiotwR9xuqG4Y4t8wXsYi/436nq4XWRVlbROo0mAF45nftkVM
	 dNhA/KgTY4y6piKn5NavTtNYPNBpFq5WZIKf3pesacjdHBOUB1ma9GHcJV9es/pRJE03s
	 nWYToY7nMySoWIOuXq+dLP2TknW66VGY1QlYkvGCcCJcQE9C+WrhH8NXS6PeFsiyD9hmD
	 sbNm+MNHO49rK3y3PUae1gwI+m9p14V4zIPmOlz/kBBLyqyRTbuDhkxmgolgdUckYUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798078827;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=86jmH3NojyVNdLk1rRXz3IYi3s23xgNvCyhbdf5ik0E=;
	b=5J8IyXPr8s4R7JgscaB6VKE557oFY1N/VbDNNJ93x1JK8BK3q7mZhs92sR8robe/TSEk
	 +uwjovBXXCDHJeUQMBSdo1ti2C5J5RyiVGC393/rc7MFt/C3EnHRoyPFsNcl7VxJ/Bc7K
	 nOkr87QYl6rLgAy4lvqolqHB79I24KHVYiev7Qsqpr7HzYHwbEBAlRwoMLZ1geT/B9+Yj
	 UbJcrEbLINw6nst39ouyOIm2O84r5UrMSYKD69t63wrhmIR4ydQrEeA1Xa4l8FOR8EoQ3
	 iLMch8jmW7yGPgCHjdjPA0vs8FOBD4EBpTSFEADLWRfv99oOsMBq/r4tAM5TT2WDZHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e15RRZ6w;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A4E3606A31A
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 02:20:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A4E3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e15RRZ6w
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4f1506ad89cso45652f8f.1
        for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 18:20:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798078826; x=1798683626; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=86jmH3NojyVNdLk1rRXz3IYi3s23xgNvCyhbdf5ik0E=;
        b=e15RRZ6wwFW9jMpUtGyrxv686zrP9HglGY4BNZFHOxZyxCM7ZRbq+kKAEFaKgwzBBi
         FlLuMLM4AwOLHiqUB78jgzu45EEjMY/sMZ/AhpzbjDV9fJRHqgnyOw6ZNGIR4PCTX8Zw
         f7Z/u1OOTYpZ+ol5g+8PuqeE778FX4UcwLnC8Ta3rfYs5JlwWC2OtYhyYvBF0VhpoPdd
         J+Il01NgiC26sGmZiE7+nian3rYT+slU6KOesTlHPGNSgWp/UXx8PwUe/FU12aK4xGJM
         q73Mb1oe9hsd207dT/bcFiNpSsuAFaKfVSbu6QLSbtHZUeZu17odM3Z0eR3cRcXQ2WVp
         2HUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798078826; x=1798683626;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=86jmH3NojyVNdLk1rRXz3IYi3s23xgNvCyhbdf5ik0E=;
        b=yyro/vy0Qmyy6Lb9bOk19OODsf39ojoeAN+J9jr1cYpgiS+8Sax3ZPW9VmCHQhgtnj
         ffitY+lMluSJnC2QnGstCl0cfCGODEnbPTTlDu2+JRm9egG3r0Q82BOEJDHiroHLX4Gg
         n0vATYoYaUJxBhRyS5J48OVWx85x84G80Cbbm9ucGR6FdsTVcpvZ6x0WLjMhZ7Go9EsA
         BPbxVjfq3ex1bpBT25BeQbgoSHSo+LWxt1REBRWqEB47Qo4qPwry2RGMbL8N0woMw8oA
         d0rmpBlN/Q0AtBGHEZpLayzYCXlmW8sWQxNSfETexF9jfFYwlTClf2R8P0xpXsm6+Kl6
         73gA==
X-Forwarded-Encrypted: i=1; AL+hErEmufXvRXZGPiupdS21P4HTpJX7CW49S9VT3XyoyTA6C4LwlY7kr88gOehM/HWa67JC+SQfO/LwvK/m4g==@vger.kernel.org
X-Gm-Message-State: AB4q+uFj6+rdAqhPWDCqGsOH5b2eTZvp4PM2i/F7kelrW1JzE3IP+NUF
	4iPEW8dSootHWzdjNFo6/aD5wlwajhcELDpnswnxmrTPaTR+ey2FqL5g
X-Gm-Gg: AZFdTZfv9FPCglOfYdjSk7l6TZ5oxBFD1jFv9CDVSaPE6kQjy3OaBgodZL+pYwdScbg
	sp3SL4samg0sW9eKHqRf8Gy+dW237PEvzp0hZ5pf67oVZuEKwdkZFES9pOC0na9yQyx9qBBqbD0
	pK+jwkIhlF58Xu/9sR8dJO3ogNzIs9XO9OC91tjZvio9o92tGLhgx4CMSPwY6f6a2mjkFPSP1d1
	xLlM58IEHjBbxtNTc4KkFKcawAMko2z82ZJOci5++qrLInFTq0+hp+/v9zsFphzcUnp+A15Sl1H
	kYb4y1fylj/rZUUNabBBj9nD/flUWF1VDa5Y6h3+4wX/Bv3/rP1wXdcT0tGrgX//bf6zN2KRLhK
	jyTphpAVd7AmzzwaG6/jL9ZVEbziKPxv9UHi1pLSMrT934N7IINp+1zYTR6WeJFtIv+kCFkknyX
	nD6SjYdSGtcD/RI2J+mbt0fJNGo0u4gcWVMp/QgGaMX8JfqfPaDLcqYZQtfHJJRkpFAinJhOveN
	qwJm9YA5AsvFBhsCeEoFb/C8YRUiADC0jgwQdU3AaoTz9XoILViMOulAfaxZ7MUjkIc5iK3SlyO
	PTSM9g0QE3X8OgwYy3Hc/9yGyRnavW2owptFdOnXA5XVtO+zRZsdKNyOMnDV6P3CkgV0m4FkgKS
	HbAiEFLKWlW3SbjVTW62p7qELKVc3xxESredE8QfO5hES1OO7BTL5CwmR
X-Received: by 2002:a5d:62d0:0:b0:4ec:5562:2022 with SMTP id ffacd0b85a97d-4f00e1e2ccdmr11340983f8f.52.1798078825700;
        Wed, 23 Dec 2026 18:20:25 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:25d9:b2fb:d7c2:3701:7c9e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm7720544f8f.29.2026.12.23.18.20.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 18:20:24 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: broonie@kernel.org,
	linux-sound@vger.kernel.org
Cc: lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	cezary.rojewski@intel.com,
	peter.ujfalusi@linux.intel.com,
	yung-chuan.liao@linux.intel.com,
	kai.vehmanen@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	jekhor@gmail.com,
	oder_chiou@realtek.com,
	dmitry.torokhov@gmail.com
Subject: [PATCH v4 5/6] ASoC: Intel: cht_rt5677: Sequence headset keys with codec bias
Date: Thu, 24 Dec 2026 03:20:03 +0100
Message-ID: <20261224022004.1746487-6-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224022004.1746487-1-mauriziocasciano7@gmail.com>
References: <20261224022004.1746487-1-mauriziocasciano7@gmail.com>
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

On the Yoga Book YB1-X91L the TS3A227E needs microphone bias
from the RT5677 for reliable headset button detection. Map the
button supply to microphone presence and allow 50 ms for the
bias to settle before the switch samples the button ladder.

Quiesce the switch in the machine PM wrappers before calling the
card suspend and poweroff operations. This lets the wrappers
propagate a failed quiesce to the PM core.

Resume reporting from resume_post without registering a new jack.
Serialize these calls against link exit to prevent deferred resume
from reattaching a jack during teardown. Use a notifier to switch
the bias endpoint without creating another userspace jack control.

Legacy SST calls the ASoC core directly from prepare. Keep the
suspend_pre callback for that path, where the core ignores its
return value.

Sashiko identified PM and teardown issues. OpenAI Codex assisted
with the code, tests and message.

Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/intel/boards/cht_rt5677.c | 149 +++++++++++++++++++++++++++-
 1 file changed, 147 insertions(+), 2 deletions(-)

diff --git a/sound/soc/intel/boards/cht_rt5677.c b/sound/soc/intel/boards/cht_rt5677.c
index 48b563046..46e124852 100644
--- a/sound/soc/intel/boards/cht_rt5677.c
+++ b/sound/soc/intel/boards/cht_rt5677.c
@@ -14,8 +14,10 @@
 #include <linux/i2c.h>
 #include <linux/input.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/platform_device.h>
 #include <linux/slab.h>
+#include <sound/core.h>
 #include <sound/jack.h>
 #include <sound/pcm.h>
 #include <sound/pcm_params.h>
@@ -34,6 +36,12 @@
 #define CHT_CODEC_DAI	"rt5677-aif1"
 
 struct cht_rt5677_private {
+	struct mutex jack_lock; /* Serializes card PM with link exit. */
+	bool jack_active;
+	struct ts3a227e_bias bias;
+	struct notifier_block jack_nb;
+	struct snd_soc_component *headset;
+	struct snd_soc_jack *jack;
 	char codec_name[SND_ACPI_I2C_ID_LEN];
 	struct clk *mclk;
 	struct gpio_desc *gpio_spk_en1;
@@ -329,13 +337,38 @@ static struct snd_soc_jack_pin cht_rt5677_jack_pins[] = {
 	},
 };
 
+/* The regular jack pins trigger a DAPM sync after this notifier. */
+static int cht_rt5677_jack_event(struct notifier_block *nb, unsigned long event, void *data)
+{
+	struct snd_soc_jack *jack = data;
+	struct snd_soc_dapm_context *dapm = snd_soc_card_to_dapm(jack->card);
+
+	if (event & SND_JACK_MICROPHONE)
+		snd_soc_dapm_enable_pin(dapm, RT5677_HEADSET_BUTTONS);
+	else
+		snd_soc_dapm_disable_pin(dapm, RT5677_HEADSET_BUTTONS);
+
+	return NOTIFY_OK;
+}
+
 static int cht_rt5677_headset_init(struct snd_soc_component *component)
 {
 	struct snd_soc_card *card = component->card;
+	struct cht_rt5677_private *ctx = snd_soc_card_get_drvdata(card);
+	struct snd_soc_dai *codec_dai;
+	struct rt5677_priv *rt5677;
 	struct snd_soc_jack *jack;
 	int jack_type;
 	int ret;
 
+	codec_dai = snd_soc_card_get_codec_dai(card, CHT_CODEC_DAI);
+	if (!codec_dai)
+		return -ENODEV;
+
+	ret = rt5677_add_headset_bias(codec_dai->component);
+	if (ret)
+		return ret;
+
 	jack = devm_kzalloc_obj(card->dev, *jack);
 	if (!jack)
 		return -ENOMEM;
@@ -359,7 +392,66 @@ static int cht_rt5677_headset_init(struct snd_soc_component *component)
 		return ret;
 	}
 
-	return ts3a227e_enable_jack_detect(component, jack);
+	ctx->jack = jack;
+	ctx->headset = component;
+	rt5677 = snd_soc_component_get_drvdata(codec_dai->component);
+	ctx->bias.ready = &rt5677->bias_ready;
+	ctx->bias.component = codec_dai->component;
+	ctx->bias.check = rt5677_check_headset_bias;
+	ctx->bias.settle_ms = 50;
+	return 0;
+}
+
+static int cht_rt5677_connect_jack(struct snd_soc_card *card)
+{
+	struct cht_rt5677_private *ctx = snd_soc_card_get_drvdata(card);
+	int ret;
+
+	guard(mutex)(&ctx->jack_lock);
+	ctx->jack_nb.notifier_call = cht_rt5677_jack_event;
+	snd_soc_jack_notifier_register(ctx->jack, &ctx->jack_nb);
+	/* Let MICBIAS1 settle before the switch samples MICP. */
+	ret = ts3a227e_set_bias_jack(ctx->headset, ctx->jack, &ctx->bias);
+	if (ret)
+		snd_soc_jack_notifier_unregister(ctx->jack, &ctx->jack_nb);
+	else
+		ctx->jack_active = true;
+
+	return ret;
+}
+
+static int cht_rt5677_pause_jack(struct snd_soc_card *card, bool pause)
+{
+	struct cht_rt5677_private *ctx = snd_soc_card_get_drvdata(card);
+
+	/* Link exit can run concurrently with deferred resume. */
+	guard(mutex)(&ctx->jack_lock);
+	if (ctx->jack_active)
+		return ts3a227e_pause_jack(ctx->headset, pause);
+
+	return 0;
+}
+
+static int cht_rt5677_suspend_pre(struct snd_soc_card *card)
+{
+	return cht_rt5677_pause_jack(card, true);
+}
+
+static int cht_rt5677_resume_post(struct snd_soc_card *card)
+{
+	return cht_rt5677_pause_jack(card, false);
+}
+
+static void cht_rt5677_codec_exit(struct snd_soc_pcm_runtime *rtd)
+{
+	struct cht_rt5677_private *ctx = snd_soc_card_get_drvdata(rtd->card);
+
+	guard(mutex)(&ctx->jack_lock);
+	if (ctx->jack_active) {
+		ts3a227e_set_bias_jack(ctx->headset, NULL, NULL);
+		snd_soc_jack_notifier_unregister(ctx->jack, &ctx->jack_nb);
+		ctx->jack_active = false;
+	}
 }
 
 static int cht_rt5677_aif1_startup(struct snd_pcm_substream *substream)
@@ -416,6 +508,7 @@ static const struct snd_soc_dai_link cht_rt5677_dailink[] = {
 		.no_pcm = 1,
 		.nonatomic = true,
 		.init = cht_rt5677_codec_init,
+		.exit = cht_rt5677_codec_exit,
 		.be_hw_params_fixup = cht_rt5677_codec_fixup,
 		.ops = &cht_rt5677_be_ssp2_ops,
 		SND_SOC_DAILINK_REG(ssp2_port, ssp2_codec, platform),
@@ -426,6 +519,9 @@ static const struct snd_soc_card cht_rt5677_card = {
 	.owner = THIS_MODULE,
 	.num_links = ARRAY_SIZE(cht_rt5677_dailink),
 	.num_aux_devs = 1,
+	.late_probe = cht_rt5677_connect_jack,
+	.suspend_pre = cht_rt5677_suspend_pre,
+	.resume_post = cht_rt5677_resume_post,
 	.dapm_widgets = cht_rt5677_widgets,
 	.num_dapm_widgets = ARRAY_SIZE(cht_rt5677_widgets),
 	.dapm_routes = cht_rt5677_map,
@@ -535,6 +631,7 @@ static int snd_cht_rt5677_probe(struct platform_device *pdev)
 	if (!ctx)
 		return -ENOMEM;
 
+	mutex_init(&ctx->jack_lock);
 	card = devm_kmemdup(dev, &cht_rt5677_card, sizeof(*card), GFP_KERNEL);
 	if (!card)
 		return -ENOMEM;
@@ -639,10 +736,58 @@ out_put_codec:
 	return ret;
 }
 
+/* snd_soc_suspend() does not propagate errors from suspend_pre(). */
+static int cht_rt5677_quiesce(struct device *dev)
+{
+	struct snd_soc_card *card = dev_get_drvdata(dev);
+	int ret;
+
+	if (!snd_soc_card_is_instantiated(card))
+		return 0;
+
+	ret = snd_power_wait(card->snd_card);
+	if (ret)
+		return ret;
+
+	return cht_rt5677_suspend_pre(card);
+}
+
+static int cht_rt5677_suspend(struct device *dev)
+{
+	int ret = cht_rt5677_quiesce(dev);
+
+	if (ret)
+		return ret;
+
+	ret = snd_soc_suspend(dev);
+	if (ret)
+		cht_rt5677_resume_post(dev_get_drvdata(dev));
+	return ret;
+}
+
+static int cht_rt5677_poweroff(struct device *dev)
+{
+	int ret = cht_rt5677_quiesce(dev);
+
+	if (ret)
+		return ret;
+
+	return snd_soc_poweroff(dev);
+}
+
+static const struct dev_pm_ops cht_rt5677_pm = {
+	.suspend = cht_rt5677_suspend,
+	.resume = snd_soc_resume,
+	.freeze = cht_rt5677_suspend,
+	.thaw = snd_soc_resume,
+	.poweroff = cht_rt5677_poweroff,
+	.restore = snd_soc_resume,
+};
+
 static struct platform_driver snd_cht_rt5677_driver = {
 	.driver = {
 		.name = "cht-rt5677",
-		.pm = &snd_soc_pm_ops,
+		.pm = &cht_rt5677_pm,
 	},
 	.probe = snd_cht_rt5677_probe,
 };
