Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469539;
	b=3Dv94BDIBjwzcxb8J1cNBa7vVI1L9H0ZW1giIL+fmCNRQjkMCWMz3Hm5DhI+vDuc+pzI
	 9Zl4ZBPTVzxieuzAMvNvkBisUFbCcvhEDLGMmmEmNid7X4jPGCJOsX/KdgqGerKKpy88q
	 gtSzadcOuwYURU+cuJDSiBOwDQQVdE2qK9MAZawh6udZvAUleHVebd1tgSYii59mfCSVm
	 WXU+m9qh/e8K7oOPoFu/W8UaS6VB4BpHiOZnumqpv5wFdBLVxI0h3PjQ8tN4cDJqsgF1g
	 VAS408BbqrlHb+vwM2ojknWc8F11GQJs/x4oWRmpKyCzc8iyccUY4YAMd77M2ZTKKkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=QrntrE0DkVdA3/qMXM7vgX1q/D+E3tExikBM5/x6x5E=;
	b=ruzvG4YGE7aechcXWO5aLqDYP6BD66KPpNV8yp26M+DctVHJuFNYM0lP/0ayA2hXDEkT
	 N5vkkUfMDx7KrFVc5tHlvvsI8N1xeOCb/zPKxkja++cFuH2p8LwEYySk3yzB9LX/Qrip9
	 YFeIngIHl8Jhxtep+rQoqkV/RAiw8m+ATWzx9ClbnJHBDc1XfV981qssabNXu8OR85lK+
	 hbe5rRtpeDSzigDG2DtYoZu2YU4kBl4DsSPFOOhK0EkLxgT+27+WNf7QllhEwYjVOOZZ1
	 kQMlY8UdEe5g9nyoUCJKNKAWbB4G98+HDpyunCebBmH9n7cC9JRy0FLFDYPeFZkd6FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xlFNIB3U;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69BCF606A685
	for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 14:52:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69BCF606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xlFNIB3U
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so31918505e9.3
        for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 06:52:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798469538; x=1799074338; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QrntrE0DkVdA3/qMXM7vgX1q/D+E3tExikBM5/x6x5E=;
        b=xlFNIB3UToaDfJUx0pMtQC69Vk0MjzNj6kn6PBwWMLsFghfrW398Wdv59YJrJae6aY
         82ZSkuqZLAv/J1Ng5Gsdv72AiyPBn/GTlYb78+gZ8oiyPvlwFroKfpM7oJ0FGR64y/9p
         +W5KOrVFndqUNudZ/rrzKW3Zwy9niVVqq/0MEkDPrCL3+Aja4jGHzpffRfNeesbwZXUd
         pTo/vgzXIhuXJzjOF4wK2sjxxgjV36RBqxv1XB9+qdA+x5wFxIIX/VlxadEBSZzQKjHj
         JO1DMYZ+BgQluLKuLV6sfEo5Latfj6UXQ2dxWvybjTYWNek72b6MTnsSFY92I5tlLKn4
         Z/Gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798469538; x=1799074338;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QrntrE0DkVdA3/qMXM7vgX1q/D+E3tExikBM5/x6x5E=;
        b=P029cVTfPXW+6OU2dA+IbglS8Yof5u8F4Gqeyxv5RWFeqPD87//cFgolPGLfYWv+R0
         fiZgt/GV4On0smaNv9+xsvwMR++s9ueb6JIzPFSUNlJ0cN/bm6mee9KXMeOotYF3Y+dK
         ykMOF8vQ0i/glHa6g62wxP/WVapxjdzdcWtdlG3vGYRGBtAbv76h1N/uhxgg7GKD4fOL
         iKgp7cX891E1X7NQmqAd+fyhc6XvzZAOfRfbA/nOcg7SqXZCFGy5SuNfNRY4QNAaSn3x
         xExr9yuDiznBGspqBb5RZj+RB0BjpCRXsLv868nH/73Ge2n9vME9L+fAgkglnxVOsz04
         cCOQ==
X-Forwarded-Encrypted: i=1; AL+hErHmpEEnWMFBL/2AkBCRROesi5tHX6IxfPmmQe366PtDzVJw8uT0ph+7cqr2aTTwO+7us13ESyvas2fb4w==@vger.kernel.org
X-Gm-Message-State: AB4q+uHrK8J7PTUANqs6e1Xc4nQ1Uw4YZLVLEkwm8kSaVTl7m2M6cPIO
	KdukfWXcKye0u1MHsPEK32P/U1OJx5daOVJk77kZuOwIehg+VnQ4eL4Dbf7ujEDqppU=
X-Gm-Gg: AZFdTZd4yndXASjywkOuMLVMaxKZo+yQ+M6e1O1w68oYbUR+TFQ2uLqTZRMxbWC50eF
	E9wE1fQgX+1VfGfHxHckK2MOYUMfGBqCrDGJyrxXvnxg4C9RAXZ7OzHzAylrned/89H95WDEoeu
	sBLOwQDHIvcshUzmFclyDjJMDbMudpuO23GiRVoOXkBBvlbI9MJhgY2VofpnMpft6fofLLBasKR
	CWJB5p1kX6SWpGlNS/0/oN1HLgz63pOLkEICGVffR0p+fOp8iy7LkK4KPGC/JRAfxQIUzG+0G/E
	4yvGhandeAWpWQD5T6Kk7b4KhgqIzA3R0GIGS1p2UpOoZTE0FX69YSKIhUsq+sJ9YjU3h29MX+l
	CFMQ2qjR+IM+0UU3+Dsdv+C766Go2UZQe5gvLlXKleqiXZc212IR2YMsrK4YzNGtLvjURwKFdbZ
	ZuxOdlz9UJL7TY6yS2RICvOcyriUdi9wonI6cYkl8jfsIo85SIeFcxpneOiRf9dsV6+E4iZ7BUi
	w3XU1+jj16QfiuzcJ9p3VKEOkQ5LkqVq1iN+p2huN+4pPHvKNSTUZX7hZe76h2wpbDkuD4zeXAL
	ZU0/d7Jtxjvzsq+/6sO2ufLcFg9fIImGgIaubLtNsXcmM2N/zgp20NkeOSodT3uHT8gxL4L8Zd3
	vJ0YttQ==
X-Received: by 2002:a05:600c:a08b:b0:4bc:9068:fc5a with SMTP id 5b1f17b1804b1-4bdcf8d692bmr309678525e9.19.1798469537673;
        Mon, 28 Dec 2026 06:52:17 -0800 (PST)
Received: from [127.0.0.2] ([2a02:2454:ff25:4f10:b72d:660:bf6:9ca6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3635415sm364823625e9.0.2026.12.28.06.52.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:52:17 -0800 (PST)
From: Stephan Gerhold <stephan.gerhold@linaro.org>
Date: Mon, 28 Dec 2026 15:51:55 +0100
Subject: [PATCH 7/7] ASoC: qcom: Add MDM9607 machine driver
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
Message-Id: <20261228-qdsp6-pcm-v1-7-27884c52e380@linaro.org>
References: <20261228-qdsp6-pcm-v1-0-27884c52e380@linaro.org>
In-Reply-To: <20261228-qdsp6-pcm-v1-0-27884c52e380@linaro.org>
To: Mark Brown <broonie@kernel.org>, Srinivas Kandagatla <srini@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, linux-arm-msm@vger.kernel.org, 
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2

Add a QDSP6 machine driver for MDM9607 boards, such as the Waveshare
SIM7600G-H 4G HAT. Read the slot configuration from DT and derive the
shared bit clock from the frame size.

The NAU8810 codec requires setting the system clock to 256 times the sample
rate. On the SIMCom SIM7600 reference design, the NAU8810 codec uses the
PCM bit clock (BCLK) as its master clock (MCLK). The DT configuration is
responsible to specify 16 slots to reach the required BCLK in that case.
On boards with a separate MCLK the NAU8810 codec driver can use the PLL to
generate the same system clock.

Since playback and capture share the bit clock and frame sync, use a
fixed sample rate of 48 kHz. SIMCom uses 8 or 16 kHz, but 48 kHz works
better for non-voice use cases.

The machine driver is similar to apq8016_sbc.c, but uses PCM instead of
MI2S and a single I/O mux region. apq8016_sbc.c already handles both DSP
and DSP bypass configurations, so keeping the MDM9607 setup separate is
simpler. The goal is to reuse the same machine driver for other similar
boards in the future.

Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
---
 sound/soc/qcom/Kconfig   |  13 +++
 sound/soc/qcom/Makefile  |   2 +
 sound/soc/qcom/mdm9607.c | 215 +++++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 230 insertions(+)

diff --git a/sound/soc/qcom/Kconfig b/sound/soc/qcom/Kconfig
index d9b626cd1bc9..71f22060207b 100644
--- a/sound/soc/qcom/Kconfig
+++ b/sound/soc/qcom/Kconfig
@@ -179,6 +179,19 @@ config SND_SOC_QDSP6
 	 audio drivers. This includes q6asm, q6adm,
 	 q6afe interfaces to DSP using apr.
 
+config SND_SOC_MDM9607
+	tristate "SoC Machine driver for MDM9607 boards"
+	depends on QCOM_APR
+	depends on COMMON_CLK
+	select SND_SOC_QDSP6
+	select SND_SOC_QCOM_COMMON
+	imply SND_SOC_NAU8810
+	help
+	  Support for audio on Qualcomm MDM9607 SoC-based systems,
+	  with the audio processed by the DSP, such as the SIMCom
+	  SIM7600 with NAU8810 codec.
+	  Say Y if you want to use audio devices on this SoC.
+
 config SND_SOC_MSM8996
 	tristate "SoC Machine driver for MSM8996 and APQ8096 boards"
 	depends on QCOM_APR
diff --git a/sound/soc/qcom/Makefile b/sound/soc/qcom/Makefile
index b2c5f9f387b6..902b11f26505 100644
--- a/sound/soc/qcom/Makefile
+++ b/sound/soc/qcom/Makefile
@@ -24,6 +24,7 @@ obj-$(CONFIG_SND_SOC_LPASS_SM8650) += snd-soc-lpass-sm8650.o
 snd-soc-storm-y := storm.o
 snd-soc-apq8016-sbc-y := apq8016_sbc.o
 snd-soc-apq8096-y := apq8096.o
+snd-soc-mdm9607-y := mdm9607.o
 snd-soc-sc7180-y := sc7180.o
 snd-soc-sc7280-y := sc7280.o
 snd-soc-sdm845-y := sdm845.o
@@ -36,6 +37,7 @@ snd-soc-qcom-offload-utils-objs := usb_offload_utils.o
 
 obj-$(CONFIG_SND_SOC_STORM) += snd-soc-storm.o
 obj-$(CONFIG_SND_SOC_APQ8016_SBC) += snd-soc-apq8016-sbc.o
+obj-$(CONFIG_SND_SOC_MDM9607) += snd-soc-mdm9607.o
 obj-$(CONFIG_SND_SOC_MSM8996) += snd-soc-apq8096.o
 obj-$(CONFIG_SND_SOC_SC7180) += snd-soc-sc7180.o
 obj-$(CONFIG_SND_SOC_SC7280) += snd-soc-sc7280.o
diff --git a/sound/soc/qcom/mdm9607.c b/sound/soc/qcom/mdm9607.c
new file mode 100644
index 000000000000..a73ebe8be372
--- /dev/null
+++ b/sound/soc/qcom/mdm9607.c
@@ -0,0 +1,215 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) 2026 Linaro Limited
+ */
+
+#include <dt-bindings/sound/qcom,q6dsp-lpass-ports.h>
+#include <linux/bitops.h>
+#include <linux/err.h>
+#include <linux/io.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+#include <linux/property.h>
+#include <sound/pcm.h>
+#include <sound/pcm_params.h>
+#include <sound/soc.h>
+#include "common.h"
+#include "qdsp6/q6afe.h"
+#include "../codecs/nau8810.h"
+
+/* Offsets in the "iomux" region */
+#define LPAIF_SPKR_CTL			0x04
+#define LPAIF_PRI_MODE_MUXSEL		0x08
+
+#define SPKR_CTL_TLMM_SCLK_EN		BIT(2)
+#define MODE_MUXSEL_PCM			BIT(0)
+
+#define MDM9607_PCM_RATE		48000
+
+struct mdm9607_data {
+	struct snd_soc_card card;
+	void __iomem *iomux;
+	unsigned int bclk;
+	unsigned int stream_count;
+};
+
+static unsigned int mdm9607_dai_tdm_num_slots(struct snd_soc_dai *cpu_dai,
+					      int stream)
+{
+	return hweight32(snd_soc_dai_stream_tdm_mask_get(cpu_dai, stream));
+}
+
+static int mdm9607_be_hw_params_fixup(struct snd_soc_pcm_runtime *rtd,
+				      struct snd_pcm_hw_params *params)
+{
+	struct snd_interval *channels = hw_param_interval(params, SNDRV_PCM_HW_PARAM_CHANNELS);
+	struct snd_interval *rate = hw_param_interval(params, SNDRV_PCM_HW_PARAM_RATE);
+	struct snd_mask *fmt = hw_param_mask(params, SNDRV_PCM_HW_PARAM_FORMAT);
+	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
+	unsigned int num_channels;
+
+	switch (cpu_dai->id) {
+	case PRIMARY_PCM_RX:
+		num_channels = mdm9607_dai_tdm_num_slots(cpu_dai, SNDRV_PCM_STREAM_PLAYBACK);
+		break;
+	case PRIMARY_PCM_TX:
+		num_channels = mdm9607_dai_tdm_num_slots(cpu_dai, SNDRV_PCM_STREAM_CAPTURE);
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	rate->min = rate->max = MDM9607_PCM_RATE;
+	channels->min = channels->max = num_channels;
+
+	snd_mask_none(fmt);
+	snd_mask_set_format(fmt, SNDRV_PCM_FORMAT_S16_LE);
+
+	return 0;
+}
+
+static int mdm9607_pcm_init(struct snd_soc_pcm_runtime *rtd)
+{
+	struct mdm9607_data *data = snd_soc_card_get_drvdata(rtd->card);
+	struct qcom_snd_tdm_slot_cfg cpu_cfg, codec_cfg;
+	struct snd_soc_dai *codec_dai;
+	unsigned int bclk;
+	int i, ret;
+
+	ret = qcom_snd_get_dai_tdm_slots(rtd, &cpu_cfg, &codec_cfg);
+	if (ret)
+		return ret;
+
+	if (!cpu_cfg.slots)
+		return -EINVAL;
+
+	ret = qcom_snd_apply_dai_tdm_slots_cfg(rtd, &cpu_cfg, &codec_cfg);
+	if (ret)
+		return ret;
+
+	bclk = MDM9607_PCM_RATE * cpu_cfg.slots * cpu_cfg.slot_width;
+	if (!data->bclk) {
+		data->bclk = bclk;
+		/* Route the primary interface to PCM and the TLMM pins */
+		writel(MODE_MUXSEL_PCM, data->iomux + LPAIF_PRI_MODE_MUXSEL);
+		writel(SPKR_CTL_TLMM_SCLK_EN, data->iomux + LPAIF_SPKR_CTL);
+	} else if (bclk != data->bclk) {
+		return dev_err_probe(rtd->dev, -EINVAL, "Inconsistent PCM bit clock rates\n");
+	}
+
+	for_each_rtd_codec_dais(rtd, i, codec_dai) {
+		if (!device_is_compatible(codec_dai->dev, "nuvoton,nau8810"))
+			continue;
+
+		/* NAU8810 requires an internal MCLK of 256 times the sample rate */
+		ret = snd_soc_dai_set_sysclk(codec_dai, NAU8810_SCLK_MCLK,
+					     256 * MDM9607_PCM_RATE, SND_SOC_CLOCK_IN);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
+static int mdm9607_pcm_startup(struct snd_pcm_substream *substream)
+{
+	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
+	struct mdm9607_data *data = snd_soc_card_get_drvdata(rtd->card);
+	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
+	int ret;
+
+	/* Playback and capture share the primary PCM bit clock */
+	if (!data->stream_count) {
+		ret = snd_soc_dai_set_sysclk(cpu_dai, Q6AFE_LPASS_CLK_ID_PRI_PCM_IBIT,
+					     data->bclk, SND_SOC_CLOCK_OUT);
+		if (ret)
+			return ret;
+	}
+
+	data->stream_count++;
+
+	return 0;
+}
+
+static void mdm9607_pcm_shutdown(struct snd_pcm_substream *substream)
+{
+	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
+	struct mdm9607_data *data = snd_soc_card_get_drvdata(rtd->card);
+	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
+
+	if (!--data->stream_count)
+		snd_soc_dai_set_sysclk(cpu_dai, Q6AFE_LPASS_CLK_ID_PRI_PCM_IBIT,
+				       0, SND_SOC_CLOCK_OUT);
+}
+
+static const struct snd_soc_ops mdm9607_pcm_ops = {
+	.startup = mdm9607_pcm_startup,
+	.shutdown = mdm9607_pcm_shutdown,
+};
+
+static void mdm9607_setup_dai_link(struct snd_soc_dai_link *link)
+{
+	switch (link->id) {
+	case PRIMARY_PCM_RX:
+	case PRIMARY_PCM_TX:
+		/* PCM controller provides the bit clock and frame sync */
+		link->dai_fmt = SND_SOC_DAIFMT_DSP_A | SND_SOC_DAIFMT_NB_NF |
+				SND_SOC_DAIFMT_CBC_CFC;
+
+		link->init = mdm9607_pcm_init;
+		link->ops = &mdm9607_pcm_ops;
+		link->be_hw_params_fixup = mdm9607_be_hw_params_fixup;
+		break;
+	}
+}
+
+static int mdm9607_snd_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct snd_soc_dai_link *link;
+	struct mdm9607_data *data;
+	struct snd_soc_card *card;
+	int ret, i;
+
+	data = devm_kzalloc_obj(dev, *data);
+	if (!data)
+		return -ENOMEM;
+
+	card = &data->card;
+	card->dev = dev;
+	card->owner = THIS_MODULE;
+
+	ret = qcom_snd_parse_of(card);
+	if (ret)
+		return ret;
+
+	data->iomux = devm_platform_ioremap_resource_byname(pdev, "iomux");
+	if (IS_ERR(data->iomux))
+		return PTR_ERR(data->iomux);
+
+	snd_soc_card_set_drvdata(card, data);
+
+	for_each_card_prelinks(card, i, link)
+		mdm9607_setup_dai_link(link);
+
+	return devm_snd_soc_register_card(dev, card);
+}
+
+static const struct of_device_id mdm9607_snd_device_id[] = {
+	{ .compatible = "qcom,mdm9607-sndcard" },
+	{}
+};
+MODULE_DEVICE_TABLE(of, mdm9607_snd_device_id);
+
+static struct platform_driver mdm9607_snd_driver = {
+	.driver = {
+		.name = "qcom-mdm9607",
+		.of_match_table = mdm9607_snd_device_id,
+	},
+	.probe = mdm9607_snd_probe,
+};
+module_platform_driver(mdm9607_snd_driver);
+
+MODULE_AUTHOR("Stephan Gerhold <stephan.gerhold@linaro.org>");
+MODULE_DESCRIPTION("Qualcomm MDM9607 ASoC machine driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1

