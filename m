Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499300;
	b=snIZGLFo++zsJIt0Go33Js/FCPnR2d1RmJiE75rcnGJeQkmIS6GU956h1Edy9CtVWooL
	 xg4q4z0MBEeJIOIYTjHF1idMEoPU0XLk0m3B6rfQ/y0voNCAscNVp3m9DdE6G/DvnQ9TK
	 DznGE5+okaLmmmFMbgMjoP4rNaC3eGRmq8WFywypR1375DrUzcr9f8ENfcOlM5lYC/lnB
	 m5XDxAQZGjmN7AYI2E0krHj6s4W8m5tVIY982M1VkKaEPCKt+bRNHGxwCXZGybKDg/i7l
	 DWBnAXlC4En89NO9AYQsVid6ye16s1ihk8GCQnqGY5LSmvZOwTSbGfWRtA8s0lPD5ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499300;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=6SAY1lVl8aIAOZb5/6XBel12I3yiSWSrmBIwFheWSP8=;
	b=dq+GTIO81m+ZFPAKtFxeTWeo4Sle5ACdoiWg+wUvCLH9BzreQGnrqkqt4aFKl/IupRIS
	 cs2UF4unSPG6oCGAAQcdeeFEbFk3C36frSScF9g4+gNfEqh2cHTpH5wBLDr5dYOEHgnP8
	 12veXEhB7U6po2/1sqo+c0LnoUOVjis21GrEOqzArOyoC8p9f3JeWqpZuHjAMnKCMyTBV
	 RsKKgueh43dHk/4xAbdzqTIxh5JYMIQRqmy8egcLaosyUjgaN280LgpLpQgGuayBTOygI
	 i6dp0ycNZnZjtdLEt65qPQsuNqal0tKTW1D4COFbS3D/I1rR4th1AZzcL5U5qyEEeRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zwyFzKZ0;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49E02606A681
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 09:21:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49E02606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zwyFzKZ0
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so4295885e9.1
        for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 01:21:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797499299; x=1798104099; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6SAY1lVl8aIAOZb5/6XBel12I3yiSWSrmBIwFheWSP8=;
        b=zwyFzKZ0EGHV4rJwelDB3vdqGSIwqnBr1nIF8WRKmYPFZDfMQJQo0E+K5V3bA0475h
         kt0yntIeL5iKno7scGXd+rVTcsn05ROULgvtyjNv1/hxfCe0Mx/KOEey48bIINNf/1Rs
         36Z9KBjySPXfIRkHLACXm+N6XgYgCYw8AkkoaMdD86RYVf+eDHX0k7dTAWtVKJrvhfo9
         vMirjRr++POx1P6cZkl9k54ZYGOomx70MflBbAewPTRqy1HOw3wdxT7YSTNlKFNCi30t
         bvXkArVJGJNUvCj6Qg+TqlhIjx7+nGyfZ82CcNPZYgPsbSfXylejXFB1SCBq/3B8mLfk
         eooQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499299; x=1798104099;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6SAY1lVl8aIAOZb5/6XBel12I3yiSWSrmBIwFheWSP8=;
        b=AoGsOfNb7bJ2dK5joVJkO+SYgA/MTLKR2tLMg10zRPYoZUCMMjfjoTc77tWcjCekLQ
         1GBB6QTC2D/o7BRYwkNaKWiJFVGystDZ0wX18shsiXbeVaDeQNaJPNCcPMxOF4RMlSto
         jypipQZQ1XC3MZ7MLhaBkOo1rNHH2Y5W6BTs+dm3iEvbwiS/m5q1wwsCBNpb00AjpuV+
         8wcw/wIEnb5xA2kjTRa8JWsV5kRQBphwkuK75yQZSjLk3a5CrYHPIQsXnsr01U9VCceH
         6tWqvbxyHEVu//XR2pfhtqc287f7+i6pP07uQjeTaTkGen4PxVHx3s/fIUaAfUA+k+vr
         t0Gw==
X-Gm-Message-State: AB4q+uFNUuqJiQTaB858VApVf706uVEp2I0p5331EiQEhCof9Wm4UoRY
	GFbUd9NObVxMxRaw1tK8hYRimVLbFykBVMTTC2F3mi6hfmtWvix+469t+60QrsRdZz4=
X-Gm-Gg: AZFdTZfxhEpoHg1fv5r5pkAU1LG2Du+GcMO/DpIXlC9FS8WrUqDwcx79UZoKQ+3ccFZ
	q/g+gQ2dIaPJqxjN8vA15Lto0RkNWI9Mcjb4Omwnf3ssuSObfFRYIJvwc9y9kceEWamqxeGEFWC
	CPWL94Zi9ZdtqiqMAZ2T1bLMMK8S09rK8+sn4YdknK7D3kPZkjmMCSGOCBF4CxNvDH9QxQqQBgD
	60pkNQEdshSPx7dbEn/kf7/hh1t1YZTYK5uOUEtb/1zbdy/Rh/O+SS7A/4ZkkgNKKLezYZQuexF
	7R+bQEjRhOYkKwo//LLEHc65pcNMM0WmMmHn8+WfRJEkxlrXSrTNkirvL9LyuCnPCc/FPW/o7+n
	U+kKd6DjaRR8yvzVy/InDSfs8Gmyx09YYVvVktepp3XNhi8FhOcz+WLh0nK7KgDJL5xa231HZP9
	n40e+CyIGiDEuumSpAh1FYAWwwV9G/yhhOBkFjTMZ3AdoLBrIayD68QVnSHMXjcsOgQsjqCltG8
	tHZyMRM5xGfZbDdMVDSlFsl+BTFJ6KbvTSAaws9xemGfz2CFJY7ggfkUfrGrDc3UYBzQCqKOoHK
	FfT7o+TZN676D7gIlo1xgm3IiWbgBtRusXHS3ctKufRC74WRBGMLzy0H4621U+9jNG+JU82mjps
	kzQ==
X-Received: by 2002:a05:600c:4193:b0:4bd:8462:77e6 with SMTP id 5b1f17b1804b1-4bd98febcedmr38947475e9.6.1797499298451;
        Thu, 17 Dec 2026 01:21:38 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c573sm11576152f8f.22.2026.12.17.01.21.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:21:38 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 17 Dec 2026 10:21:27 +0100
Subject: [PATCH v2 03/15] ASoC: qcom: sc8280xp: detach the DP jacks on exit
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
Message-Id: <20261217-topic-sm8650-lpass-cpu-fixes-v2-3-e7923adc2ccc@linaro.org>
References: <20261217-topic-sm8650-lpass-cpu-fixes-v2-0-e7923adc2ccc@linaro.org>
In-Reply-To: <20261217-topic-sm8650-lpass-cpu-fixes-v2-0-e7923adc2ccc@linaro.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Venkata Prasad Potturu <quic_potturu@quicinc.com>, 
 Srinivasa Rao Mandadapu <quic_srivasam@quicinc.com>, 
 Kenneth Westfield <quic_kwestfie@quicinc.com>, 
 Banajit Goswami <quic_bgoswami@quicinc.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Srinivasa Rao <srivasam@codeaurora.org>, 
 V Sujith Kumar Reddy <vsujithk@codeaurora.org>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2843;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=VnO12VjE+QNIof+WJ/E9+PPK3UqXFZW8gZq3spP0Uis=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrI6mZrCr6B3PwtqAqKYCNWCJ5laQ3Q2RklffU62mf
 oQWf2YOJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayOpmQAKCRB33NvayMhJ0SwUEA
 CHA2TKh95Q75fcxoQDRQRG/J8Z5GuFAoSSr+ctTQZabhc2q5ObVLgZ1oqY//BgcDEMG4OhZswKGwDg
 QIhU/7Yn5w8jUgt4SZgL6eE9aYqR/i9ihXOO2liw6E5axVFAGfnID9nhGTyT9pbN71tfNp515JwV8L
 ZsCvw5GSyHH34JShkYjIGO4CZIR6LnyFDF8qjH8adXjx9sx8nCR7tMAHmS8QZmCDJKvLWpNeLHPSqO
 uZ6q7kl6Ef6XwXFmeHw8eNKodw2IR2MFAwbQ/VTs9Mnsj+0jNRqRq6x/9Kuz61z66MyyOZNMmkCDzk
 5zPSTAmKA6SGRW3Q5dcoPQp+glxNoun5di8dm/M8Y1ubeL5T9JGrfaadV1NykPFrznrnNYqCAlICmX
 oYYnceM3C/xs6iWYF5J7kis+XF84CNjGNeviZMu39+ZdFH/AmcVWKYej6szSXJVHwxcz7uaM2Fjubb
 mLA8lNA/2J0IW4ucJ2bHUBFdRh/93PNmsVMwTGeemObPlM5qbUCzKyDD7rnB1Ti/wbcCM6Me/VaU4I
 T94vGGlXiZGr+NdkBoYyGAOocWsy7GeLYjB8Y3WRgF+FE3/nG28+APREiNwxjFfBDI3pGQbi/1Mbca
 KtEc9b6jtmCeIWQjgt83yfuHDMM5cMdaFmMOqXvdGQx6MSC05aiXH150ZVlw==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

The DP links init attaches the card DP jacks to the hdmi-codec
component, but nothing detaches them on exit. hdmi-codec keeps the
jack pointer when the card is unbound while the jack is freed with the
sound card, so a plug state change reported when the codec is probed
again on rebind, before the links init runs, dereferences the freed
jack.

Add qcom_snd_dp_jack_cleanup() to detach the jack from the codec
components and call it on the DP links exit.

Fixes: 7e815bb9abd1 ("ASoC: qcom: sc8280xp: add Display port Jack")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-261468@kernel.org
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/common.c   | 10 ++++++++++
 sound/soc/qcom/common.h   |  1 +
 sound/soc/qcom/sc8280xp.c | 10 ++++++++++
 3 files changed, 21 insertions(+)

diff --git a/sound/soc/qcom/common.c b/sound/soc/qcom/common.c
index 79f5f34e87e6..aafe12981cce 100644
--- a/sound/soc/qcom/common.c
+++ b/sound/soc/qcom/common.c
@@ -563,5 +563,15 @@ int qcom_snd_dp_jack_setup(struct snd_soc_pcm_runtime *rtd,
 }
 EXPORT_SYMBOL_GPL(qcom_snd_dp_jack_setup);
 
+void qcom_snd_dp_jack_cleanup(struct snd_soc_pcm_runtime *rtd)
+{
+	struct snd_soc_dai *codec_dai;
+	int i;
+
+	for_each_rtd_codec_dais(rtd, i, codec_dai)
+		snd_soc_component_set_jack(codec_dai->component, NULL, NULL);
+}
+EXPORT_SYMBOL_GPL(qcom_snd_dp_jack_cleanup);
+
 MODULE_DESCRIPTION("ASoC Qualcomm helper functions");
 MODULE_LICENSE("GPL");
diff --git a/sound/soc/qcom/common.h b/sound/soc/qcom/common.h
index 6ce8aeeb9ab8..927aa7c5b5e8 100644
--- a/sound/soc/qcom/common.h
+++ b/sound/soc/qcom/common.h
@@ -32,6 +32,7 @@ int qcom_snd_wcd_jack_setup(struct snd_soc_pcm_runtime *rtd,
 void qcom_snd_wcd_jack_cleanup(struct snd_soc_pcm_runtime *rtd, bool *jack_setup);
 int qcom_snd_dp_jack_setup(struct snd_soc_pcm_runtime *rtd,
 			   struct snd_soc_jack *dp_jack, int id);
+void qcom_snd_dp_jack_cleanup(struct snd_soc_pcm_runtime *rtd);
 int qcom_snd_chmap_to_q6(unsigned int pos);
 
 /*
diff --git a/sound/soc/qcom/sc8280xp.c b/sound/soc/qcom/sc8280xp.c
index e6c95ff3e829..1095312509f3 100644
--- a/sound/soc/qcom/sc8280xp.c
+++ b/sound/soc/qcom/sc8280xp.c
@@ -566,6 +566,16 @@ static void sc8280xp_snd_exit(struct snd_soc_pcm_runtime *rtd)
 	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
 	const struct sc8280xp_dai_data *dai_data;
 
+	switch (cpu_dai->id) {
+	case DISPLAY_PORT_RX_0:
+	case DISPLAY_PORT_RX_1 ... DISPLAY_PORT_RX_7:
+		/* The codec keeps the jack, which is freed with the card */
+		qcom_snd_dp_jack_cleanup(rtd);
+		return;
+	default:
+		break;
+	}
+
 	dai_data = sc8280xp_get_dai_data(data->priv, cpu_dai->id);
 	if (!dai_data) {
 		if (data->priv->wcd_jack)

-- 
2.34.1

