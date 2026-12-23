Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798068058;
	b=sAxum+NuaAOcSmZT9X+R4FpW13orcUd7uG7c7LKB+rjloBMlNnrAKOy7BRMVJHPTSGF7
	 4iPFKrBwFD7Tf1+BW+GkmHNNUhZ26RueQLsZrstS5PSP3cQHmy3jd9MWhGgBJc0WvTumC
	 uRHftllQhUJDq0AKKzruYy5DQKbpipvoqziUtbV9fUHJquoV5V6DMlyXYOfqL66/KllbU
	 YZb4UksPGUWfwZR+7ji6uN7d/CKpjPvdv8SOvkk+GgxPQbCtqzkvmLMaj2suTZhnCLe6U
	 7HOuD1C2FEPOhjwxYk3U8um9tLsK1iqIP2mxcbPnQTbxDIp14LRFP7jjSnEhqDYh3YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798068058;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=08zo3SrqpyYKPAxo1n8XrNT/07AYvdqzU0AP38kfVbU=;
	b=PowbYlMa+tp0n49lCRdzL3kDw8YpzAFNCXPfjnrAooGT/2aRQUo6krg3UIiV66HPk5/k
	 oCEPtykzBQMJRSUOqmG3PUik5gDmK89hehuBWIlow7+PkLIw9+b+zqoecVi+aq31P9ZYJ
	 v9IhB84lc/yUhXbgDLp3SshPOjDF2zcLSfZ3h1x0IEo3JiI2n6F6XI7k0Bsaa6OfBHlnN
	 yQqyqQm/TVpj5IvsuykOX1PK++k8ANbRCFuipUcr8yaYjYbr3D2cjrsMXf0WaxoATtTq9
	 ZW4QJqiGqApDs20Xt4Uf0E3AvSmlsCfQ23dx4zfWk8kQM6Y363aYlyN+2QyuHJgrLFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xbm7425A;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65B6A606A31A
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 23:20:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65B6A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xbm7425A
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4f137ad46d4so879930f8f.2
        for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 15:20:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798068057; x=1798672857; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=08zo3SrqpyYKPAxo1n8XrNT/07AYvdqzU0AP38kfVbU=;
        b=Xbm7425AorVWP4u6lzkeYr/U07wSHjwOw+5bQO2wGdGT4va14KHbYGA+pCCWTIxL6W
         rhq5KoIWmSI8Cs+D2HuTHPeA3YE3gkObOun+bgvYG0zcFRI/rhBpBQATFFUm/Uycp8xo
         MZimoBBwDmR2PHkUQYfF+tcdaGxELiM6Z2y9fpmSv/LiYgcpUifsHUUZr3UTSy5VAVKe
         mAPo9fYWwNqKLIPm7a6CkMBb5Qcl8gaXV8OaAX39bxEgvgFgc6DsbkZpVaDoxnvxLxTm
         D5pwQS9eSboIFcU+xfl+ggst+VxeFX4ffOauyOdCrrTChqFUXziBmFdUotNNaStvZUkV
         rx5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798068057; x=1798672857;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=08zo3SrqpyYKPAxo1n8XrNT/07AYvdqzU0AP38kfVbU=;
        b=Je7UsCcwfz/cJ6ZIiftcq9ozhU1SZ9cws8FI2rSSao6rrVaOSqN70c2n021Mr678hQ
         7F7vJGt2uHGimZnDfnjnxKIsYF06FcMwZJ6qD4D1lJkyUd79iyOvrT0wSnqtvvgCYXWo
         nrFrmJCrrVf+3mdFFaK7MH3aYLdiNA40mJN3ZacUA7H2fGfyQXyQIDGX3VzLldMoHSBk
         Y74LJiv6cdVyHLd7TUWMvnicsOyiK89E9KiXiQA6pJRFwUj4y/oid+QVneYTV0JlCv/G
         6tZWdYqyfD9ZZ68gOcZFn4KmYXtyUgiR7XDqgS9+8DQMT7O5ZbbtaRk8sUAgX59VXCdh
         Jc/Q==
X-Forwarded-Encrypted: i=1; AL+hErG4r/8RXvWFbcu3HZlQvnF6YISRfAwidtD1tekSmkYCbbYuUI4FkY2VT7CXDCD3t7oIfSqp5gz2ZTxU3w==@vger.kernel.org
X-Gm-Message-State: AB4q+uEhVKyz60kx0IXBVbQwEJHJcTxrR8Z8A1o6FPqRK5zDPxp+erZb
	ML0TPfjXR2eBFFbm7r+0r9aeWj7iVXMwVZ5OrNL3evGZ8jgr6yu4Xo1R
X-Gm-Gg: AZFdTZer/GY6tE9hddxmX20FUb5ayw2cps/UKLyJQtThp6sYCVwmfCh221B4q7mTagV
	yOHyJd604Q9Xema+U1o/khidJdBW2/14fKFfcGF1EImtlr5tDI9ugu87jG2bpUf3XcdYeg4/sQR
	xETCkAbG16JAvUNWQlziP9zkolq084XPoD6Uz/tMZx2NqKamlSeFlr2EHtAiG2rUkExHR4M89lv
	xlt+E2lgBeIMfLgMcptOrAe3m7lCrlpUZEsz0xW3kAbMyGN9d5rr3+0sryF3qu4avBaBwqJrL8l
	2a6TL1Y8vhUktOhJUq8jPCUVOMO48awSitZzQQPFvu5xE3+CXrvsOYjW5AfjUS+NA3F6fRu59pu
	826A594tgCVn9bRFhh7/Ol+I30kvoeA35VpK6KDUavnTrVUniNdS8z69RG/SuRLTJ04jVnSEvHA
	E9LCswJfeWo5nFvLnUVuoOpkHj4FlEKiLAPAzYUiAb/eVPS3qMCuV7MlDCu3haJFoNW6Sjid2mT
	DcRGooYBVRiQYngvYW95CZ3c9sFd1lr9XU5/a5igoE/IA4x3nqtrIyVQttzcEyizQUAHTOgwJfG
	DLMmA4etVsmSTaccJleBHmfuR/Dr1Ft6UOAzFYNCK7T6tHQtXw8ZgGkec2XOj2wik2XGqyhtjmA
	3t7Tc5pTVtBb6PyMaKp2N5MYauEqC4GNf4031yvrpd/9p+9hAjfAy5r6C
X-Received: by 2002:a05:6000:220e:b0:4ef:e152:8151 with SMTP id ffacd0b85a97d-4effbcc95f2mr13999882f8f.41.1798068056814;
        Wed, 23 Dec 2026 15:20:56 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:25d9:b2fb:d7c2:3701:7c9e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm13994703f8f.15.2026.12.23.15.20.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 15:20:56 -0800 (PST)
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
	oder_chiou@realtek.com
Subject: [PATCH v3 5/5] ASoC: Intel: cht_rt5677: Sequence headset keys with codec bias
Date: Thu, 24 Dec 2026 00:20:37 +0100
Message-ID: <20261223232038.1335323-6-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223232038.1335323-1-mauriziocasciano7@gmail.com>
References: <20261223232038.1335323-1-mauriziocasciano7@gmail.com>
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

Quiesce the switch before calling the card suspend and poweroff
operations. The core ignores failures from suspend_pre, so return
a failed quiesce directly to the PM core.

Resume reporting from resume_post without registering a new jack.
Serialize these calls against link exit to prevent deferred resume
from reattaching a jack during teardown. Use a notifier to switch
the bias endpoint without creating another userspace jack control.

Sashiko identified PM and teardown issues. OpenAI Codex assisted
with the code, tests and message.

Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/intel/boards/cht_rt5677.c | 145 +++++++++++++++++++++++++++-
 1 file changed, 143 insertions(+), 2 deletions(-)

diff --git a/sound/soc/intel/boards/cht_rt5677.c b/sound/soc/intel/boards/cht_rt5677.c
index 48b563046..88775e8b0 100644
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
@@ -329,13 +337,37 @@ static struct snd_soc_jack_pin cht_rt5677_jack_pins[] = {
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
@@ -359,7 +391,64 @@ static int cht_rt5677_headset_init(struct snd_soc_component *component)
 		return ret;
 	}
 
-	return ts3a227e_enable_jack_detect(component, jack);
+	ctx->jack = jack;
+	ctx->headset = component;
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
@@ -416,6 +505,7 @@ static const struct snd_soc_dai_link cht_rt5677_dailink[] = {
 		.no_pcm = 1,
 		.nonatomic = true,
 		.init = cht_rt5677_codec_init,
+		.exit = cht_rt5677_codec_exit,
 		.be_hw_params_fixup = cht_rt5677_codec_fixup,
 		.ops = &cht_rt5677_be_ssp2_ops,
 		SND_SOC_DAILINK_REG(ssp2_port, ssp2_codec, platform),
@@ -426,6 +516,8 @@ static const struct snd_soc_card cht_rt5677_card = {
 	.owner = THIS_MODULE,
 	.num_links = ARRAY_SIZE(cht_rt5677_dailink),
 	.num_aux_devs = 1,
+	.late_probe = cht_rt5677_connect_jack,
+	.resume_post = cht_rt5677_resume_post,
 	.dapm_widgets = cht_rt5677_widgets,
 	.num_dapm_widgets = ARRAY_SIZE(cht_rt5677_widgets),
 	.dapm_routes = cht_rt5677_map,
@@ -535,6 +627,7 @@ static int snd_cht_rt5677_probe(struct platform_device *pdev)
 	if (!ctx)
 		return -ENOMEM;
 
+	mutex_init(&ctx->jack_lock);
 	card = devm_kmemdup(dev, &cht_rt5677_card, sizeof(*card), GFP_KERNEL);
 	if (!card)
 		return -ENOMEM;
@@ -639,10 +732,58 @@ out_put_codec:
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
