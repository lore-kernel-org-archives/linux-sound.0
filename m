Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798244057;
	b=aH2TwlSUYiaYCH6WDbko0k0f3Z4yPOrNAYEpAxUk/GpZ1+GSexz24iov+PWQW1WioCOx
	 EvUQHzVUaCC7mSQ6MnhSeKOr3CWTNV8dqnGzLARg6jrCTRvlGqBnPXDUuhY8/5cVZKbao
	 BvSmdq0ZxDffXZfi/E+zaKrI/z7zthsWDVE/FBH6cR+w5X2Kx37csyBgT1Rheh3j0FxWH
	 tgaEE+KP6QNVPwpuyPnm5JKo4yYk+Q4P9BDVIFJoX3llN2t9UdC9Kk1IF4ArLtikZxJAC
	 B0wz+gmYjx0qJs+aVWitCSVOMOv+8+TAkzC9KkPEJhZuCJT/uuV+FrAFNCwN0Acz46g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798244057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nAGc3/qHekjys0N2CPVmDbUWwha6Nzn70wnX4ZGC6po=;
	b=zyXHIIibCBCS1muYUdjGWfTEbTMCHqJyY8iic56cU1/ouEjSDqSOESqrCft1amdR3rH3
	 mhvfz9IS+rb4GE6CFcWFGA5VGgv0ukBQooO5cmsWuo6M5W3HJprLSnD5Ga1wcCPoQvLF4
	 QtzdSlPQSO/xPZR+s19vifWYUGY6foVwpRthULyHJGxzT9OIs2bZkB61DBsVT+j9Mxt87
	 SThyaZ/JJmVadjk0vVEWUKOMxwRKBwzlqg5uwZLkbpIb9Mk+NO8apvwZEkTu5JnMggicL
	 oWmP//7lnCzauWmmaUdANSVt2xMhOoqBI4N4If1Y7TF8gem3I4XsmYY9hioddqq0upA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PhsyBGMV;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A96B6606A31F
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 00:14:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A96B6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PhsyBGMV
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f1506ad89cso707297f8f.1
        for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 16:14:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798244055; x=1798848855; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nAGc3/qHekjys0N2CPVmDbUWwha6Nzn70wnX4ZGC6po=;
        b=PhsyBGMVmYiAphSVmzMxYxCxL9YQUCLvQvDwmFWE6eH0natMGJUbG4nlnma8Pi9v/C
         j9BXOk0+21VckIrQUWDzbfffxLTT0p/3Ja+oWMxYghWSfvidXIPLC9Gt0v210JFbLhbw
         Kg35J/ucRIRDFQKvd23N/XiGt+R181/6bnz8CeAC9cfPcRfI9vwtjJPL48JSF3W8IWeG
         zvC7xxLH1rzpqjuqXrbl+DTSa9fseWPr8/ofzAciHTtCkgLbc115yLe4dulmDBjMTRy3
         lyNhf2pw6ZNJxpi/vNAL2CMeZLK1UU9espz14Ttpvq7CSaQVrD5ONlE8tnpR1YOXkNQL
         Pzbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798244055; x=1798848855;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nAGc3/qHekjys0N2CPVmDbUWwha6Nzn70wnX4ZGC6po=;
        b=xV/4ux9ir0PWaoClpPNKkFNpTnM4v9uaLa5kEEuRQkxD0pAiw7V1HjxqriomjCHolD
         sweo9LHASqZGJKcF+TNoRC6Xmh6j9qy76Y80G+gJ1+b/PYsgSypPOoNTUiR/MYq8l1fL
         0MiB9tnPob+LCIgkK55xwXRSwaCAvY7K6xBv+mcRou5H6ZbY7zfE0RJHxMRSkXtzxovv
         8TsCSFExSGeFOZNsgx9KdCcdAodfOKWsh+NOVlKeMmTQ7AVkwhcia8+WY2OgzBVlHRio
         DR6Ep8UWZJsCzC/3tvctwCk0MjsMtUuZlZEaTC6AWajxb8FGj8vn9cdxpxeMU7yG52Yv
         em7w==
X-Forwarded-Encrypted: i=1; AL+hErHPVeZG6frQtqW+HNVc8DfFIgUKp6Dn++ABGoK3r83J6AS70Hmh1pMwv373SUami6SvjTM1uQJmnp9hKw==@vger.kernel.org
X-Gm-Message-State: AB4q+uH+VY894WoibCv69hbIcI+mD2euhWSozwA4TGckU6dVLBHCrzgH
	K7vxtiNmAlbhw3w0Yh/RgMcVT3Ut0SeWHQBPinHdGTJ5/8qGr2gUn/0v
X-Gm-Gg: AZFdTZcZh73TZ4Kp7JMdUmU7WmteHpA4VZCqEsUCTH6jfMGc0dEJtg7Zgd26Ed3tBSt
	amkFkE2/UHWhqTPDWxXQmDXjM3iNV/5JuWd5eRqlgS78bKRUW+CBJYJCoNkDuUDZY+Pwuc3NL4U
	UqJMyXvKp2AchQVCDPDFSczu1thuvdatQypNTjJYCBIRH5XybzOWflHXS9xRYJSKnMXoXItxzFS
	a0OxmXN+zfbalH2fHPfnk//+UpriH4izd/4u0mnaUU1OmBgC3U5focABfdVIuJhBvtgptvtkGax
	DKcjbvaxLlPm5kPXOOP6HjC73hXwC2qFHG3cOGlLXvC4JURMUwvafHEJmnX2rP0VlpgI+ZElaxh
	AvrPucKDyGjY+nawuuYPXDDhYKdG4I+pRPU+sLhoTCA87ZlbrqTOlN5rzDM99TpKI734NX67cNk
	rd+qMdJntw5BJamxz01J2vwFICMmqhuGKblcEzHuxM/OE4e+OrWJeY1FGJJHXcCPelhqPwKYgFR
	fv13CODS/vPc4GVdMdXgNX+JIDwNQgth5SGdweu+jobGRkGDntEVhn+W/Thiz8Zl2/YQqCXxW+r
	fYdZPTOBQLobfHQfb16jzbSZscFtLTEuoHImwgej89j0yWE9xKQqnzGD/YsD/TncNgPvo0XiirV
	kq3EcDF1WH9EN8g2xxi9Qe1uLNmWuVIOYh60=
X-Received: by 2002:adf:e70b:0:b0:4ee:754d:616b with SMTP id ffacd0b85a97d-4f00dc033b5mr17981597f8f.22.1798244055060;
        Fri, 25 Dec 2026 16:14:15 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:d183:fc11:6285:4ac7:4685])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm41887584f8f.58.2026.12.25.16.14.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:14:14 -0800 (PST)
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
Subject: [PATCH v13 08/10] ASoC: Intel: cht_rt5677: Sequence headset keys with codec bias
Date: Sat, 26 Dec 2026 01:13:39 +0100
Message-ID: <20261226001341.211005-9-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226001341.211005-1-mauriziocasciano7@gmail.com>
References: <20261226001341.211005-1-mauriziocasciano7@gmail.com>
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

Keep the legacy SST pause until the matching PM post event,
including across thaw, a delayed resume or late jack attachment.

Sashiko identified PM and teardown issues. OpenAI Codex assisted
with the code, tests and message.

Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/intel/boards/cht_rt5677.c | 223 +++++++++++++++++++++++++++-
 1 file changed, 221 insertions(+), 2 deletions(-)

diff --git a/sound/soc/intel/boards/cht_rt5677.c b/sound/soc/intel/boards/cht_rt5677.c
index 48b5630468968..9746dcb49e39a 100644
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
@@ -34,6 +37,14 @@
 #define CHT_CODEC_DAI	"rt5677-aif1"
 
 struct cht_rt5677_private {
+	struct mutex jack_lock; /* Serializes card PM with link exit. */
+	bool jack_active;
+	struct ts3a227e_bias bias;
+	struct notifier_block jack_nb;
+	struct notifier_block pm_nb;
+	bool sst_preparing;
+	struct snd_soc_component *headset;
+	struct snd_soc_jack *jack;
 	char codec_name[SND_ACPI_I2C_ID_LEN];
 	struct clk *mclk;
 	struct gpio_desc *gpio_spk_en1;
@@ -329,13 +340,37 @@ static struct snd_soc_jack_pin cht_rt5677_jack_pins[] = {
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
@@ -359,7 +394,70 @@ static int cht_rt5677_headset_init(struct snd_soc_component *component)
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
+	if (!ret && ctx->sst_preparing) {
+		ret = ts3a227e_pause_jack(ctx->headset, true);
+		if (ret)
+			ts3a227e_set_bias_jack(ctx->headset, NULL, NULL);
+	}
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
+	if (ctx->jack_active && !ctx->sst_preparing)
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
@@ -416,6 +514,7 @@ static const struct snd_soc_dai_link cht_rt5677_dailink[] = {
 		.no_pcm = 1,
 		.nonatomic = true,
 		.init = cht_rt5677_codec_init,
+		.exit = cht_rt5677_codec_exit,
 		.be_hw_params_fixup = cht_rt5677_codec_fixup,
 		.ops = &cht_rt5677_be_ssp2_ops,
 		SND_SOC_DAILINK_REG(ssp2_port, ssp2_codec, platform),
@@ -426,6 +525,9 @@ static const struct snd_soc_card cht_rt5677_card = {
 	.owner = THIS_MODULE,
 	.num_links = ARRAY_SIZE(cht_rt5677_dailink),
 	.num_aux_devs = 1,
+	.late_probe = cht_rt5677_connect_jack,
+	.suspend_pre = cht_rt5677_suspend_pre,
+	.resume_post = cht_rt5677_resume_post,
 	.dapm_widgets = cht_rt5677_widgets,
 	.num_dapm_widgets = ARRAY_SIZE(cht_rt5677_widgets),
 	.dapm_routes = cht_rt5677_map,
@@ -517,6 +619,46 @@ static int cht_rt5677_clone_dai_links(struct device *dev, struct snd_soc_card *c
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
+	int ret = 0;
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
+	/* Keep the jack paused across thaw and any earlier deferred resume. */
+	if (ctx->jack_active)
+		ret = ts3a227e_pause_jack(ctx->headset, pause);
+	ctx->sst_preparing = pause && !ret;
+
+	return ret ? notifier_from_errno(ret) : NOTIFY_DONE;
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
@@ -535,6 +677,7 @@ static int snd_cht_rt5677_probe(struct platform_device *pdev)
 	if (!ctx)
 		return -ENOMEM;
 
+	mutex_init(&ctx->jack_lock);
 	card = devm_kmemdup(dev, &cht_rt5677_card, sizeof(*card), GFP_KERNEL);
 	if (!card)
 		return -ENOMEM;
@@ -626,6 +769,13 @@ static int snd_cht_rt5677_probe(struct platform_device *pdev)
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
@@ -639,10 +789,79 @@ static int snd_cht_rt5677_probe(struct platform_device *pdev)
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
