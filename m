Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399621;
	b=MmCUC6uil/r+18MQF/Zo5ukJiOZv7FJrbUhlEu4rb0t0PGdxaRKoVvoQtRWtBNm12CTN
	 oDMX7z50oG1IF70o5N5P2y7Defbclp6ob5O+0av+x4RauhNXgPgN2AbDcoWZmYfpdddxj
	 qDNNwwvAnW4YqCfjxh8/fRWCQR64CcScoQqJudP4vEV+REATUEHmHm2FF7c0I1ox9NgGN
	 vtSVMd8QW0fNFgM0xAWyFBq9cM/zc9wyrIk3lI8+cyA7WrFXTjdAqeDdL92FQruxCBiPA
	 czC6+A6zbV0Y/qBFBJ6skOfXtJOimKa9KcqXh4MViYiZoFWXaQkTS06OCwawJhDWGsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=c/UiMcRhH/gJBDXdowh7NO1HAtAaU4Vy1HoRkJncgFM=;
	b=UD49g/IaNYXWeEZUS6OFBw2IEAgopX7J4V0qRKBLRpAUk3R9VepeYv6fU8KFege6KkIX
	 dVHGD/uX/uMipihHjrBuRbYCvYsYYA0ye7mW2lz8W3c+lb8Cjlq+BsCl2N08y/MMWWdnN
	 J4HxTccF2dVt0y3UHIyhHSw3ZaaAPFpAWMdFY6RgDS7J1NPYNmMY96H9Wbk170849tRFf
	 nWA7rB6K3fZw/ouYgQ+ZoVbD5uQxe4tjWUoRhAGAi4PHw35UM2eT6RD0zSB6HaVwtRsju
	 Bij2gd2txjTM6jbko+SbYJzHHyZ4PGi2O+KLHqXTl1WWS5becksziu38NnhMIV1N8Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=EcBMYJby;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0401C606D5FB
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 15:53:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0401C606D5FB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=EcBMYJby
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a357b1c649so656000f8f.3
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 07:53:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796399619; x=1797004419; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c/UiMcRhH/gJBDXdowh7NO1HAtAaU4Vy1HoRkJncgFM=;
        b=EcBMYJby835UtI2gGBfKfKHP1YEq1NIGLRT+h9U/AcsKZ4qIpvTZeDzYNWHQO0suHG
         km4/TMbafyB6eTuXQNHttJCChamGev5E9MVFVvpeoeTnJdF6x6fKNiG4zvW6L1tvsmhC
         gCrExw07YMgZlnKXa2xbOTXCNNKFHBYk5sEUlXdsnouTb3y/Mllx1uZ5GpzU78JIm/9g
         oLUhsAaOvxX26F7uH3C3VRDOoCtIfpkUNH3Wy1vGJQ+1esiHfv27rdm3g13E09I33bsX
         zim9GWWROg9OjpY0KJiQAFXHFZOE3VisH0K003i0UPeq3cPIv/j5HixtFMFTwHOPobZ1
         2pUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399619; x=1797004419;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c/UiMcRhH/gJBDXdowh7NO1HAtAaU4Vy1HoRkJncgFM=;
        b=ghoSkq0ICV1LRWdvoitWm1t0mzdN6RkvPvrtseIrgjb0fZFIM1qFJBXXmtJI6+CpM3
         ZFR952qNbbUX2t3m0OwTyXrDxSp0hPxEYhA22EP6xvMCsW5A0ESbeEKiHm9VmbHhdDvj
         37vX5YQtHFjIfoN8iQhM6rLN1SnskYzJuxt30wU3Ii0XJ6wXjYYky5GvlPKTav6P4r1Z
         Y+MvTPHr7Xi4Aa7+TfX3zn2D1RNJN1URC9J6dxJA0/p/YbQuWo4xmU/unON7AK520/7G
         Wn879OW8JOfYtzV250kkNDJGjzFvcd0fVUG26fOgA31WTT5vBfeCaoAZoJvy10+Jnigs
         /j5w==
X-Gm-Message-State: AB4q+uEhN+KIj7dHzQf+sSGiqpXs6C+9/HunleUh8o+dN6mT8MSH1fDt
	1B3MCoIn624kpi/z0MrqEyHrZ0BnCDfoJj5EYtvHAgJ+JvL+w4kkeITTwRUt1uYaQJc=
X-Gm-Gg: AZFdTZcT9oKOCk/BetYeOVwmS63bclk5RtJER8Q5nK6iHPCmxRY19yfO/m+mSmoQFhk
	e0DlivrCqSRZ2YxP5wyzTOYgbZvaB4m2ZH4A2JUkgL4mXPuFNskThOaQpt9aKpKwUmi1nxAyqeE
	Vx1jBfL2cBKhr72nArizI8BEtwl0a34d88qQKJgArU8WM7JsZszJgafR9R+fP0kw9uilySPY4LC
	SzBakTJnW59wG7EzfHMGLJxp10tGbjGNaU5LCFAI9f7xfukkZexFIm4vx6RrntPIZ4kNe6vYr8s
	bAxC9bJQRaJ7CpH9k4bWjDZuWPMWWNIbGxuGyea7MMuL82wEIveBQ7iCifpO0f4LPuOTMfyZu9J
	BUyR5sEeGusS9m2a9XX9dBCC+EqQ6TQjXMWQme7det66rLTkhlYKNZbKa8k1y3TETi5z4wbgtRY
	za6mMzP2YVDrgHpTESeXPyNSCBgVzuzMWnr7MbOrnflyPErXQ3j91he/ZQa2rNQYKUPvyxX3FCd
	7nYopEqX9trASqktdTp/ZmP8yrdYu8W5dgJGtBC3U7TZHFGyvDKPgu3gRULB/6vEdJBJrPyIDU6
	OmGMvoIdISptL9CeJQtICn5wc8nKtnomjqZGNo5RVx8oncnyVdZ6s4LrXYz+Sv7xJKpQmmM=
X-Received: by 2002:a05:6000:2907:b0:4ba:18fa:1187 with SMTP id ffacd0b85a97d-4d1eae45340mr4869794f8f.46.1796399619385;
        Fri, 04 Dec 2026 07:53:39 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb63sm6397857f8f.37.2026.12.04.07.53.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:53:38 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Fri, 04 Dec 2026 16:53:26 +0100
Subject: [PATCH v3 18/19] ASoC: qcom: sdw: allow LPASS_CDC_DMA_WSA_RX0 as
 soundwire dai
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
Message-Id: <20261204-topic-sm8650-el2-v3-18-8384ef0ac751@linaro.org>
References: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
In-Reply-To: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Srinivasa Rao Mandadapu <quic_srivasam@quicinc.com>, 
 Venkata Prasad Potturu <quic_potturu@quicinc.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Rohit kumar <quic_rohkumar@quicinc.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4251;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=zmyJxB9pAVNquGre07d3Ly6jNwhrAPpYLB3ZUjZ1Hgc=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrEuHxhwmk4s34SGAeZyrJTQ16eDEL/RVdkC10/2kx
 JgDa8eOJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxLh8QAKCRB33NvayMhJ0YF9D/
 42ld+ztqoCEg+/zP9Ot7OrFr+n6Na/qNNvMekc2es1gNVy1AxtOlRR9qwpnt3SYpJnedHPXRygzZtw
 OBPqKPnmPHDDno9i6HH2jPCCN++Bcxf258g3Xxsof6PdJ+N9RoxS4nHDNjrG2wtvkznBCgMJsB4AxN
 9Bo5sTtygBROAeg3Xpz4l7u9nWKo1yQtOWaIFNhVdzrTYnJnVwrl3ff7M+eFfSlyVkg+1bxBGI5ee9
 Kr7Am+jKHNpLXtUysGBH481aTRgS8Dga1VBh+3IcBYDc+3HUqu65gRHkQuhba4kVRavPuNf5YooKEM
 MUBH9JBmyi73H6a2UqfD6qa9VHWdr2w/Cg/SbNBdNsgCSccRkIXC7BHPHYSW4cakMSSlULJqs3SMSQ
 D2bHpuppxDcr9aMd4c+hp86Fay7sp0BfboF1TJkbn9PIGIpVZPk1J/PW9BAvc2QchWY5+YCAUWqVri
 AxILcrshzV8q+UMGagWe5UQn3Ken9rl7kfr6oqYu6sTciCr9AfOugLr54dX4b5fBXWR7ZJXRz5xDGh
 shC2qf5EKvF1ndSRP+cPyus92nImg8/IFA3tN7EldORiTPLLAEn8N/S3lKQtE7vLdouSIBhazh9I+q
 TXC/18m5cXvOPwCMwWITmZvpTwzaE93XJT38xiUmOrQzJOUPvHOYSljRD3qw==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

Like for the WCD ports, allow the WSA_RX0 port to be initialized
as a soundwire DAI.

The LPASS CPU dai ids from qcom,lpass.h overlap with the DSP dai ids
from qcom,q6dsp-lpass-ports.h, so only match the LPASS CPU dai ids on
the DSP Bypass links, which are neither DPCM frontends nor backends,
instead of matching them on all the links, adding an helper to
identify those links.

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/common.h |  9 +++++++++
 sound/soc/qcom/sdw.c    | 42 +++++++++++++++++++++---------------------
 2 files changed, 30 insertions(+), 21 deletions(-)

diff --git a/sound/soc/qcom/common.h b/sound/soc/qcom/common.h
index 37b185a4968f..1af9c32505e6 100644
--- a/sound/soc/qcom/common.h
+++ b/sound/soc/qcom/common.h
@@ -32,5 +32,14 @@ int qcom_snd_wcd_jack_setup(struct snd_soc_pcm_runtime *rtd,
 int qcom_snd_dp_jack_setup(struct snd_soc_pcm_runtime *rtd,
 			   struct snd_soc_jack *dp_jack, int id);
 
+/*
+ * DSP Bypass links (lpass-cpu) are neither DPCM frontends nor backends,
+ * their cpu dai ids overlap with the DSP dai ids.
+ */
+static inline bool qcom_snd_is_dsp_bypass_link(struct snd_soc_pcm_runtime *rtd)
+{
+	return !rtd->dai_link->no_pcm && !rtd->dai_link->dynamic;
+}
+
 
 #endif
diff --git a/sound/soc/qcom/sdw.c b/sound/soc/qcom/sdw.c
index e19adb7c750b..b071d2a79788 100644
--- a/sound/soc/qcom/sdw.c
+++ b/sound/soc/qcom/sdw.c
@@ -6,10 +6,25 @@
 #include <dt-bindings/sound/qcom,q6afe.h>
 #include <linux/module.h>
 #include <sound/soc.h>
+#include "common.h"
 #include "sdw.h"
 
-static bool qcom_snd_is_sdw_dai(int id)
+static bool qcom_snd_is_sdw_dai(struct snd_soc_pcm_runtime *rtd)
 {
+	int id = snd_soc_rtd_to_cpu(rtd, 0)->id;
+
+	/* DSP Bypass usecase, cpu dai ids overlap with DSP dai ids */
+	if (qcom_snd_is_dsp_bypass_link(rtd)) {
+		switch (id) {
+		case LPASS_CDC_DMA_TX3:
+		case LPASS_CDC_DMA_RX0:
+		case LPASS_CDC_DMA_WSA_RX0:
+			return true;
+		default:
+			return false;
+		}
+	}
+
 	switch (id) {
 	case WSA_CODEC_DMA_RX_0:
 	case WSA_CODEC_DMA_TX_0:
@@ -34,20 +49,8 @@ static bool qcom_snd_is_sdw_dai(int id)
 	case SLIMBUS_0_RX...SLIMBUS_6_TX:
 		return true;
 	default:
-		break;
-	}
-
-	/* DSP Bypass usecase, cpu dai index overlaps with DSP dai ids,
-	 * DO NOT MERGE into top switch case */
-	switch (id) {
-	case LPASS_CDC_DMA_TX3:
-	case LPASS_CDC_DMA_RX0:
-		return true;
-	default:
-		break;
+		return false;
 	}
-
-	return false;
 }
 
 /**
@@ -72,7 +75,7 @@ int qcom_snd_sdw_startup(struct snd_pcm_substream *substream)
 	u32 rx_ch_cnt = 0, tx_ch_cnt = 0;
 	int ret, i, j;
 
-	if (!qcom_snd_is_sdw_dai(cpu_dai->id))
+	if (!qcom_snd_is_sdw_dai(rtd))
 		return 0;
 
 	sruntime = sdw_alloc_stream(cpu_dai->name, SDW_STREAM_PCM);
@@ -128,12 +131,11 @@ int qcom_snd_sdw_prepare(struct snd_pcm_substream *substream,
 			 bool *stream_prepared)
 {
 	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
-	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
 	struct sdw_stream_runtime *sruntime;
 	int ret;
 
 
-	if (!qcom_snd_is_sdw_dai(cpu_dai->id))
+	if (!qcom_snd_is_sdw_dai(rtd))
 		return 0;
 
 	sruntime = qcom_snd_sdw_get_stream(substream);
@@ -170,11 +172,10 @@ struct sdw_stream_runtime *qcom_snd_sdw_get_stream(struct snd_pcm_substream *sub
 {
 	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
 	struct snd_soc_dai *codec_dai;
-	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
 	struct sdw_stream_runtime *sruntime;
 	int i;
 
-	if (!qcom_snd_is_sdw_dai(cpu_dai->id))
+	if (!qcom_snd_is_sdw_dai(rtd))
 		return NULL;
 
 	for_each_rtd_codec_dais(rtd, i, codec_dai) {
@@ -197,10 +198,9 @@ EXPORT_SYMBOL_GPL(qcom_snd_sdw_shutdown);
 int qcom_snd_sdw_hw_free(struct snd_pcm_substream *substream, bool *stream_prepared)
 {
 	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
-	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
 	struct sdw_stream_runtime *sruntime;
 
-	if (!qcom_snd_is_sdw_dai(cpu_dai->id))
+	if (!qcom_snd_is_sdw_dai(rtd))
 		return 0;
 
 	sruntime = qcom_snd_sdw_get_stream(substream);

-- 
2.34.1

