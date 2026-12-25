Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798223876;
	b=kOEH1oDt4gM5LAdrzzUZp44ZzXzK4daLQqZTeR4jtI3JhAWEcEuHrkQujGZkd772r8td
	 4cyyE7EC3437J37OBLp8m4313AkbQIGubyWrY7UyOhLjAXoYdq6DCf5DUyRZotZzi5lHz
	 FRwfpoKtUi8gv3i0PMN0SVzwFig/Xpi0sGVjvCTe9HkbiiWA59iU58AjvE2takHZN9H4v
	 MjH3nnE/VOopW0Y3jjGxKfpK2VIXeS+tRzRovkKZv3FlxMbtz37+ND165apwiMvDhqG4c
	 zWKtY5Bhv9nnkuE3nfbQ2QsRj7RcPWtO5t5p1ia5Ypc4TIjRpU6f5Fd2ZRKpUyhUmEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798223876;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eFa2WF9i5P/4NLAq7WgBpEt9Cfa+wZ6sojvx/CQsxrQ=;
	b=v518N51yA/AO/RXslrKUQzZnpOEDP3k0bVRQxBGfiwf9casNK+7d/MWGB5ojv+VN3yfB
	 hVI9qMFI0y0Izg/q7g8qgQioeZHJtRdnb65Xe8c6NxjjtBwz/rqoHqrFKaRW/lsFAXFWk
	 puC+RQAxZotYIqBnk3OKEaggLFtIQTi7QPAd8pzV16wSVbIXzro+bB8okieptY0THwSy7
	 jODZfzDM5ZOgDrIJyZKO/aYsbYNq4YlzqaQBLr3RSvj4bxps2t11tOF0nNT8VLAXkPFu6
	 QST5Id/UFd645jMA19Tn7Op7qw7woXoKzCV+NgHDR6Y0KaKfDQbGDYS4nSrPs4dSogA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RkhWAY3B;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B119A606A329
	for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 18:37:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B119A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RkhWAY3B
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso35885445e9.1
        for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 10:37:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798223874; x=1798828674; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eFa2WF9i5P/4NLAq7WgBpEt9Cfa+wZ6sojvx/CQsxrQ=;
        b=RkhWAY3Bjis6Ix1gURl59T1OAHA9vLkiFB9RX8oN1HhN/TZ7DRPd+KZXXEbU7gtPg3
         U8EJ5CCh5LXjF6Cn1ytoI5icXd3+n6SL1D5y8zzpyXO2oYp7lakLhY9zO+NlWvMQVQ+Y
         S3hRLaRHCCXE/mR7VNa3MQH0I7bLTWqzcJnwYfR5XqxR8XrBzoepEiwolV8ieJE1usZl
         I6sXVPSFeqVunScjiu4SKmnIkubz2QtBgnJsY6vgbYDViRVy+/KF1w1BUcg2z2szAffU
         VgMDluZtWvYvJzysBJv/VpYKykHdvfbYnk0iT87iRf3LrL3B4FcidAo5odqiE7r5o8nV
         /Mhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798223874; x=1798828674;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eFa2WF9i5P/4NLAq7WgBpEt9Cfa+wZ6sojvx/CQsxrQ=;
        b=mOX4c+oo3qBnHxQPQWXkMFt9YlPp0TclBKGRqaBdiBv8qsCe3xXQqzwhcJIWA9HFhN
         pJy7CCjGenijueYYVeURrqlvQdHhntjpubMeCecTZvhzW/qQiygh33olF/w5kDe0Y93B
         QR+6+6NJDQ007Q+rKZsJChxltP17vYaKS5eevZ9GEFDZPq4FZvKN/a9M2YyQ/6z5rooH
         Y4CfU6B4lWFnuW9joIaktag1wZSZvZjz7H3cZUF8hq5ZRZLhiLwpgR8rYFUW9T7KrMb2
         darZkGz6W9gXaAfRA4/ax+G615NPBw+8sXgSG3oAOeyr6O1GBStE0kseApWtShPos+sD
         GqCA==
X-Forwarded-Encrypted: i=1; AL+hErGlotS7uZO4gXoVFa2d+O8sp+Y2xY+nV7FWGgndwbIXnMeX5cdlbTlj3+TD+ykpS70OMe9IK6XZfU2C0w==@vger.kernel.org
X-Gm-Message-State: AB4q+uFuI47c+acSa/XdhEHIpc9HyN0UIwP+bWObvWP8nA2wCChb7JWK
	TrvUW6W9hekNKAYr6Pof1BlapY4VWTDZMg8wXSgswsqqAFYxMKxX5sRw
X-Gm-Gg: AZFdTZeJxdSPE/LEb+2ukmA6QDDnR2UgCUEa59PrDxAwTVdEsUkABSxEUcNYvBWHkHi
	grVSR5bK23EVQMa7cAuTM5VIuXMMDPb2Voypiv3mwlIxQ6M7Y/HSxVVEPUphdKSK1Ln+vJmd1tA
	Q/Xs0yXzEeOK0myEM27xd7cfXu8n/F3H4aVbM6aA0ukfvT/X2USDl/7Pz01qC5dTQbIExRwTI/E
	RIy1TCVD1RJzaNJLDzWtXEBQz/AQ2cNrfwXmHZTGTPOe5m59hID2R62WXmWvE37b/DAxstPryAW
	te1+C/nPLkzcb4iXVaxNVneYpT5W6mog9MzmL9Wv+7GHhh8Z0ak7W+VhFiazx+5P1KKCrac8PdM
	JfTpGKsTqKb6SoJTPAjo3cuy50Io8947EqONSh/HYlB5lgZkA4dO6Y1No5rkBLo2IPSvM25fk2y
	tHSsOLiGCD52xLT2ebkMfT51pgS6dKiRejGsOxTzbMchAe2Sb8Pr7//aWZ6/QAvToUuR+USVpOl
	z85P44HWaW6OanUJpEPkf9KmgoHSzUHtG2l7DZ+6FLzllI8HvCTZeoATtuy21k7LzJJt/eQwCmC
	DptH7u2Pm/c1h03Sk28F3DqUpMRe7YZPQD3IoDLNRNQtQ3XOl+QvE7kd4L1hiVv4qvxuUh9YKcv
	hx+0oqHx+MZCFr7zOcZp9AAp7NQlduGNxL5E=
X-Received: by 2002:a05:6000:2c01:b0:4f1:494e:ce5d with SMTP id ffacd0b85a97d-4f1494ed5ddmr12863229f8f.23.1798223873991;
        Fri, 25 Dec 2026 10:37:53 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8012:fc8e:8753:f467:f494:bc6d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a620sm13119646f8f.2.2026.12.25.10.37.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 10:37:53 -0800 (PST)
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
	dmitry.torokhov@gmail.com,
	linusw@kernel.org,
	brgl@kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH v10 08/10] ASoC: Intel: cht_rt5677: Sequence headset keys with codec bias
Date: Fri, 25 Dec 2026 19:37:26 +0100
Message-ID: <20261225183728.805928-9-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225183728.805928-1-mauriziocasciano7@gmail.com>
References: <20261225183728.805928-1-mauriziocasciano7@gmail.com>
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

Legacy SST suspends the card in prepare and resumes in complete.
Run the machine PM wrappers only for SOF to avoid waiting on a
card already in D3hot. For SST, quiesce in a PM notifier
before device preparation so a failure aborts system sleep.

Sashiko identified PM and teardown issues. OpenAI Codex assisted
with the code, tests and message.

Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/intel/boards/cht_rt5677.c | 214 +++++++++++++++++++++++++++-
 1 file changed, 212 insertions(+), 2 deletions(-)

diff --git a/sound/soc/intel/boards/cht_rt5677.c b/sound/soc/intel/boards/cht_rt5677.c
index 48b5630468968..309784937ca05 100644
--- a/sound/soc/intel/boards/cht_rt5677.c
+++ b/sound/soc/intel/boards/cht_rt5677.c
@@ -14,8 +14,11 @@
 #include <linux/i2c.h>
 #include <linux/input.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/platform_device.h>
 #include <linux/slab.h>
+#include <linux/suspend.h>
+#include <sound/core.h>
 #include <sound/jack.h>
 #include <sound/pcm.h>
 #include <sound/pcm_params.h>
@@ -34,6 +37,13 @@
 #define CHT_CODEC_DAI	"rt5677-aif1"
 
 struct cht_rt5677_private {
+	struct mutex jack_lock; /* Serializes card PM with link exit. */
+	bool jack_active;
+	struct ts3a227e_bias bias;
+	struct notifier_block jack_nb;
+	struct notifier_block pm_nb;
+	struct snd_soc_component *headset;
+	struct snd_soc_jack *jack;
 	char codec_name[SND_ACPI_I2C_ID_LEN];
 	struct clk *mclk;
 	struct gpio_desc *gpio_spk_en1;
@@ -329,13 +339,37 @@ static struct snd_soc_jack_pin cht_rt5677_jack_pins[] = {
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
@@ -359,7 +393,65 @@ static int cht_rt5677_headset_init(struct snd_soc_component *component)
 		return ret;
 	}
 
-	return ts3a227e_enable_jack_detect(component, jack);
+	ctx->jack = jack;
+	ctx->headset = component;
+	ctx->bias.ready = rt5677_headset_bias_notifier(codec_dai->component);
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
@@ -517,6 +613,43 @@ static int cht_rt5677_clone_dai_links(struct device *dev, struct snd_soc_card *c
 	return 0;
 }
 
+/*
+ * SST starts card suspend from another device's prepare callback, before
+ * the machine suspend callback can propagate errors. Quiesce before
+ * device preparation and undo it even if another notifier aborts sleep.
+ */
+static int cht_rt5677_sst_pm(struct notifier_block *nb, unsigned long event, void *data)
+{
+	struct cht_rt5677_private *ctx = container_of(nb, struct cht_rt5677_private, pm_nb);
+	bool pause;
+
+	switch (event) {
+	case PM_SUSPEND_PREPARE:
+	case PM_HIBERNATION_PREPARE:
+	case PM_RESTORE_PREPARE:
+		pause = true;
+		break;
+	case PM_POST_SUSPEND:
+	case PM_POST_HIBERNATION:
+	case PM_POST_RESTORE:
+		pause = false;
+		break;
+	default:
+		return NOTIFY_DONE;
+	}
+
+	guard(mutex)(&ctx->jack_lock);
+	if (!ctx->jack_active)
+		return NOTIFY_DONE;
+
+	return notifier_from_errno(ts3a227e_pause_jack(ctx->headset, pause));
+}
+
+static void cht_rt5677_unregister_pm(void *data)
+{
+	unregister_pm_notifier(data);
+}
+
 static int snd_cht_rt5677_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -535,6 +668,7 @@ static int snd_cht_rt5677_probe(struct platform_device *pdev)
 	if (!ctx)
 		return -ENOMEM;
 
+	mutex_init(&ctx->jack_lock);
 	card = devm_kmemdup(dev, &cht_rt5677_card, sizeof(*card), GFP_KERNEL);
 	if (!card)
 		return -ENOMEM;
@@ -626,6 +760,13 @@ static int snd_cht_rt5677_probe(struct platform_device *pdev)
 	} else {
 		card->name = CARD_NAME;
 		card->driver_name = DRIVER_NAME;
+		ctx->pm_nb.notifier_call = cht_rt5677_sst_pm;
+		ret = register_pm_notifier(&ctx->pm_nb);
+		if (ret)
+			return ret;
+		ret = devm_add_action_or_reset(dev, cht_rt5677_unregister_pm, &ctx->pm_nb);
+		if (ret)
+			return ret;
 	}
 
 	ret = devm_snd_soc_register_card(dev, card);
@@ -639,10 +780,79 @@ static int snd_cht_rt5677_probe(struct platform_device *pdev)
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
+	int ret;
+
+	/* Legacy SST already suspends the card in its prepare callback. */
+	if (!snd_soc_acpi_sof_parent(dev))
+		return 0;
+
+	ret = cht_rt5677_quiesce(dev);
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
+	int ret;
+
+	/* Legacy SST already suspends the card in its prepare callback. */
+	if (!snd_soc_acpi_sof_parent(dev))
+		return 0;
+
+	ret = cht_rt5677_quiesce(dev);
+
+	if (ret)
+		return ret;
+
+	return snd_soc_poweroff(dev);
+}
+
+static int cht_rt5677_resume(struct device *dev)
+{
+	/* SST resumes the card from its complete callback. */
+	if (!snd_soc_acpi_sof_parent(dev))
+		return 0;
+
+	return snd_soc_resume(dev);
+}
+
+static const struct dev_pm_ops cht_rt5677_pm = {
+	.suspend = cht_rt5677_suspend,
+	.resume = cht_rt5677_resume,
+	.freeze = cht_rt5677_suspend,
+	.thaw = cht_rt5677_resume,
+	.poweroff = cht_rt5677_poweroff,
+	.restore = cht_rt5677_resume,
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
