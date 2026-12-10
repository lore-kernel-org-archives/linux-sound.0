Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796920333;
	b=lhgPmDel9WBKmsz10aWV0YNZvDHIh1m29H5y4z5Mwjm3v64TSYgw0+57Q1Op44HjIhLR
	 aMTNLJlUI5BS1xVgdzVyNcgeB927ECYvJlpdA3J1fAGFa8qV2GzVyNBWUVMcTwZDK2wsa
	 C7TVI+346KmZjET8LJ0RfY6Ow7lfT6D4lSzgZCo4M7BRWtwGkbk40isUvEyQjrMAtutcV
	 Aq/U/Z6zxwaJswNZRJxAAuyHS5qNEyhKpw9O5gswoAF38u6WY/8AeXy7x+G37B30LhG/N
	 DgYtCOCK103AFFDl8lwXq1mUh+0fUJtbZwvEnTMqX/bciBFNKYwtxmwMBoQmu+m8A+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920333;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=aJ/+Lf0iGE7AJI86umsDXfUYJ66QIF0nuN/zrA1UnNE=;
	b=uXFgDF2MS1b/H67CCf71FLAw2N/LQZQ212Ukigt3WQaVJ9YRnoGeSX5V4nReqHfTaX1g
	 75lXR6XIC1/mA0wOKf53c4OIzSAjsAChl8jivS27Nl8YiZULP9DXj86AnivBuvzFJVBKz
	 pkc45HCq6XZZkGrrJwTm+m0O1BFhOZtZicbfTzFCKHfmeoBxH8GUGasaSPY6YyYjFSxs+
	 N74qZV+4EuAnGPqLvNFpsdRFDUVuu9FaM9DIlDwlWzx9bBNaDgGiFQn0Uu6S6HEygb/yt
	 POwDb6Np/mP1828CBFmXpfVGv4CapP/j2NG+YtfFiJQC/Nu4t7cSmLX4yiPvS9cQWRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WK99fOPf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF654606A697;
	Thu, 10 Dec 2026 16:32:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WK99fOPf
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796920333;
	b=fduHKACVjkbqseUkR65hirlqPA2uirGJgfvfhqfyBplEacCzig0vWNHMFC3o6F7Brdsq
	 XDhK/8ZkCcqY1DdGefombPe7haKDGzHsZobUC/wnTrQkXhEx8grQM+HInnqvcXk38HZkd
	 6KT9kgIZzbVQIUNFLLQvAfsEWjiDbJDVTJ2YUbPa22pITZztJ/Q51tR/C9Azon5Qw/Qol
	 8Heox68ICr+YljIxXltmTI5sV//hg9I7I4VrX/lbsgfiso1blkWaO6NSQZZp+3IYNCOeV
	 ma9DSGxJ2j+eIIYEeu+u2c71uEbTSPOBXEHcQWzQzMluVdaukSNrsLa4W3Cp+5i6JsQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796920333;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=aJ/+Lf0iGE7AJI86umsDXfUYJ66QIF0nuN/zrA1UnNE=;
	b=qbNaqHhacMgga5DdkxcVfIjRFg0x2lHEMTyGhDe310jxzjlgnagIypc3JbYUSsPbFcCE
	 VEgCupuhB8U0tigO9zRN9EBiiWbRRS7abMRW+TOadCZsQDgvw7++FAJz34+rzkVPF4Wju
	 9x7MM6sBo6a49+FQZkAO7OWuOvWL+LziZAx5LjYZ1P1gn9s9FX+RcFF3EqLOk9d/Sw291
	 73fiHJHecK5FwDLwIt9qYnSIw1786BtihIN4+g37Zr3z5+f82EcGAaBW+EuhL+r1/hAa/
	 wAqcKbw5wDnQHzx/WpTfk6CmEITUr4Ka1Q3wvlUOa+hEj4EJ032l/0Sj1YGTEgQ4AAQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8C87B1F00A1B;
	Thu, 10 Dec 2026 16:32:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796920333;
	bh=aJ/+Lf0iGE7AJI86umsDXfUYJ66QIF0nuN/zrA1UnNE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WK99fOPf9mfQ9X1SkohMwwScQvNnlTPUcuIrv62cXJPRfE8rJagDYfxc3xhV6iNCh
	 sJO/1JL3ftmosuWwIylw0lKaw4fAp+cWe3+2xIqqdgcyUWlQZ4jbk2mnrLCtJ1V19W
	 HK9qkeQk3nkbCTLhFWfuAl2XGfg9iAz/oU2M0+sxZ/KSz2TgBMxCf5+nLMWCVYdXYO
	 Zqi9zZLqhQ/XW2//fBGk6Dvup7Wo49waUtDM7UIczjQQycNO7zHM+HobMoHUnHBztR
	 vHQwyhqyi7W7XxOfrPB7s+g1zrbRbxNdHU/JS6+00FjDB0ZO6myBCKfB7v9/1Zv3lk
	 KGLPk30q84y5Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0D364521D8;
	Thu, 10 Dec 2026 16:32:12 +0000 (UTC)
From: Fabricio Akio via B4 Relay <devnull+fabricioakio.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 13:32:14 -0300
Subject: [PATCH v2 7/7] ASoC: qcom: sm8250: Clock a CS47L35 on SLIMbus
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
Message-Id: <20261210-madera-slimbus-v2-7-dab7c9fbcab1@gmail.com>
References: <20261210-madera-slimbus-v2-0-dab7c9fbcab1@gmail.com>
In-Reply-To: <20261210-madera-slimbus-v2-0-dab7c9fbcab1@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Charles Keepax <ckeepax@opensource.cirrus.com>, 
 Richard Fitzgerald <rf@opensource.cirrus.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, patches@opensource.cirrus.com, 
 Lee Jones <lee@kernel.org>, David Rhodes <david.rhodes@cirrus.com>, 
 Srinivas Kandagatla <srini@kernel.org>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, 
 linux-arm-msm@vger.kernel.org, Fabricio Akio <fabricioakio@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796920329; l=5439;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=gnNd3TNw05folewsjGWzBv4NKjX+r/NA23IYSCGutSM=;
 b=sa/CcNjaIyfZdXB5GqfjJOmX5z9iYIqMLM2L9AVPCvIeG9tiC7j9JjbsdTnk+3frqGNcKh3lD
 INXSxMnvgGEDJeCEwt7UUMSNgjQllGx/5jDVIWL/ysc2vVNZjeV84Ny
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=
X-Endpoint-Received: by B4 Relay for fabricioakio@gmail.com/20260928 with
 auth_id=1076
X-Original-From: Fabricio Akio <fabricioakio@gmail.com>
Reply-To: fabricioakio@gmail.com
Content-Transfer-Encoding: 7bit

From: Fabricio Akio <fabricioakio@gmail.com>

Run SYSCLK of a CS47L35 whose audio is on SLIMbus at 98.304 MHz from
FLL1, as the vendor kernel does. Start FLL1 from the 32.768 kHz clock on
MCLK2 when the codec's bias level leaves standby and stop it when it
returns, as bells does for an Arizona codec, so that the codec runtime
suspends while idle. The codec's driver gives the FLL the SLIMbus clock
while a stream is enabled.

Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
v2: FLL1 is started and stopped with the codec's bias level, where v1
started it at the card's setup and left it running, so the codec could
not runtime suspend. The reference's switch to the SLIMbus clock and the
framer gear moved to patch 4. The link's exit stops the clocks.
---
 sound/soc/qcom/sm8250.c | 90 ++++++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 89 insertions(+), 1 deletion(-)

diff --git a/sound/soc/qcom/sm8250.c b/sound/soc/qcom/sm8250.c
index 5dc7d180ef21..c1634668d3f4 100644
--- a/sound/soc/qcom/sm8250.c
+++ b/sound/soc/qcom/sm8250.c
@@ -12,17 +12,22 @@
 #include <linux/soundwire/sdw.h>
 #include <sound/jack.h>
 #include <linux/input-event-codes.h>
+#include <linux/mfd/madera/core.h>
 #include "qdsp6/q6afe.h"
 #include "common.h"
 #include "usb_offload_utils.h"
 #include "sdw.h"
+#include "../codecs/madera.h"
 
 #define SLIM_MAX_TX_PORTS	16
 #define SLIM_MAX_RX_PORTS	16
+#define MADERA_MCLK2_RATE	32768
+#define MADERA_SYSCLK_RATE	98304000
 
 struct sm8250_snd_data {
 	bool stream_prepared[AFE_PORT_MAX];
 	struct snd_soc_card *card;
+	struct snd_soc_component *madera;
 	struct snd_soc_jack jack;
 	struct snd_soc_jack usb_offload_jack;
 	bool usb_offload_jack_setup;
@@ -57,6 +62,64 @@ static int sm8250_madera_set_channel_map(struct snd_soc_dai *codec_dai)
 	return ret == -ENOTSUPP ? 0 : ret;
 }
 
+/*
+ * The codec's FLL runs from the 32 kHz clock on MCLK2 while the codec is in
+ * use. The codec's driver gives it the SLIMbus clock while a stream runs.
+ */
+static int sm8250_madera_set_bias_level(struct snd_soc_card *card,
+					struct snd_soc_dapm_context *dapm,
+					enum snd_soc_bias_level level)
+{
+	struct sm8250_snd_data *data = snd_soc_card_get_drvdata(card);
+
+	if (!data->madera || snd_soc_dapm_to_dev(dapm) != data->madera->dev)
+		return 0;
+
+	if (level != SND_SOC_BIAS_PREPARE ||
+	    snd_soc_dapm_get_bias_level(dapm) != SND_SOC_BIAS_STANDBY)
+		return 0;
+
+	return snd_soc_component_set_pll(data->madera, MADERA_FLL1_REFCLK,
+					 MADERA_FLL_SRC_MCLK2,
+					 MADERA_MCLK2_RATE, MADERA_SYSCLK_RATE);
+}
+
+static int sm8250_madera_set_bias_level_post(struct snd_soc_card *card,
+					     struct snd_soc_dapm_context *dapm,
+					     enum snd_soc_bias_level level)
+{
+	struct sm8250_snd_data *data = snd_soc_card_get_drvdata(card);
+
+	if (!data->madera || snd_soc_dapm_to_dev(dapm) != data->madera->dev)
+		return 0;
+
+	if (level != SND_SOC_BIAS_STANDBY)
+		return 0;
+
+	return snd_soc_component_set_pll(data->madera, MADERA_FLL1_REFCLK,
+					 MADERA_FLL_SRC_MCLK2,
+					 MADERA_MCLK2_RATE, 0);
+}
+
+static void sm8250_madera_stop_clocks(struct snd_soc_card *card)
+{
+	struct sm8250_snd_data *data = snd_soc_card_get_drvdata(card);
+
+	/* The bias level callbacks read data->madera under this lock */
+	snd_soc_dapm_mutex_lock(card);
+
+	if (data->madera) {
+		snd_soc_component_set_sysclk(data->madera, MADERA_CLK_SYSCLK_1,
+					     MADERA_CLK_SRC_FLL1, 0,
+					     SND_SOC_CLOCK_IN);
+		snd_soc_component_set_pll(data->madera, MADERA_FLL1_REFCLK,
+					  MADERA_FLL_SRC_NONE, 0, 0);
+		data->madera = NULL;
+	}
+
+	snd_soc_dapm_mutex_unlock(card);
+}
+
 static struct snd_soc_dai *sm8250_madera_dai(struct snd_soc_pcm_runtime *rtd)
 {
 	struct snd_soc_dai *codec_dai;
@@ -72,7 +135,27 @@ static struct snd_soc_dai *sm8250_madera_dai(struct snd_soc_pcm_runtime *rtd)
 static int sm8250_madera_init(struct snd_soc_pcm_runtime *rtd,
 			      struct snd_soc_dai *codec_dai)
 {
-	return sm8250_madera_set_channel_map(codec_dai);
+	struct sm8250_snd_data *data = snd_soc_card_get_drvdata(rtd->card);
+	int ret;
+
+	ret = sm8250_madera_set_channel_map(codec_dai);
+	if (ret)
+		return ret;
+
+	/* Once for the codec, whichever of its links comes first */
+	if (data->madera)
+		return 0;
+
+	ret = snd_soc_component_set_sysclk(codec_dai->component,
+					   MADERA_CLK_SYSCLK_1,
+					   MADERA_CLK_SRC_FLL1,
+					   MADERA_SYSCLK_RATE, SND_SOC_CLOCK_IN);
+	if (ret)
+		return ret;
+
+	data->madera = codec_dai->component;
+
+	return 0;
 }
 
 static int sm8250_snd_init(struct snd_soc_pcm_runtime *rtd)
@@ -110,6 +193,9 @@ static void sm8250_snd_exit(struct snd_soc_pcm_runtime *rtd)
 	struct sm8250_snd_data *data = snd_soc_card_get_drvdata(rtd->card);
 	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
 
+	if (sm8250_madera_dai(rtd))
+		sm8250_madera_stop_clocks(rtd->card);
+
 	if (cpu_dai->id == USB_RX)
 		qcom_snd_usb_offload_jack_remove(rtd,
 						 &data->usb_offload_jack_setup);
@@ -317,6 +403,8 @@ static int sm8250_platform_probe(struct platform_device *pdev)
 
 	card->driver_name = of_device_get_match_data(dev);
 	sm8250_add_be_ops(card);
+	card->set_bias_level = sm8250_madera_set_bias_level;
+	card->set_bias_level_post = sm8250_madera_set_bias_level_post;
 	return devm_snd_soc_register_card(dev, card);
 }
 

-- 
2.56.1


