Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469535;
	b=LN738vRsxIlP5RFX4oQzjF8tgJBraxOIlOi78FHEzaFQgzUgh/TESbADX9KvFFPBX/n/
	 dPWHW4tc0nyrHlpAZYzjDZag5/SZ98bBeXaIZKAJ4OmEL5m2yZ/FetxG7/l7TXoLbDjFO
	 GfoJL5UeFy/k9NoZplbdm7xxCvJOS+QWVfrfhtpA6VFjjWMFWSuQabSW0RK0Ot8vQHvlb
	 HAeISqTUP7Xt6bDPbNxkpkGaUQx0bJyGXPjEmhJFook5C7CuoowxVfTfT6ybwjnTtcM+p
	 owoOaJ4BAz0WtFSp8J+agdyJiuRCFui29YQtKVDv2HS7OGwzeX7xCWssJKOw+/kxX8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469535;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=gK9M0N+M5T8eWiKC6s3WOH8d/y8v8tpBugHPEDGF1mk=;
	b=qGsQaSyjT518PoXjGgoyfMCzMCYVAhtqnnfAK1HU12ebje6W0LuX39F0WdbZwDFEu/RR
	 8CruFIEvt1aE5J4AsA8d3lum8iUUN0AJ5boPGykhpNWJVWcmwb3yjwLI4IVkbk4ErvOcq
	 w0MTFp4a3miye0a9XxuHCpBLDbXo5tfDIdgkelkDdJHT/NnKxHGbnAZikLCeTW4F05/dq
	 4A06XFMqQGwWpPvMnBiu7A0KKpOx/DH4jBtOe1oaocvldapAIKyt55PsJRZmLlsE+m0go
	 JnBtO1b+olblsqAhDfPf6UoKBjNwYteWCgpABxIJpnH7I6tx4p5NyxFi4JAeWSxq29w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cVzjdZ8H;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56EFD606A697
	for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 14:52:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56EFD606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cVzjdZ8H
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so42239325e9.1
        for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 06:52:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798469534; x=1799074334; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gK9M0N+M5T8eWiKC6s3WOH8d/y8v8tpBugHPEDGF1mk=;
        b=cVzjdZ8HDM+aOJJOoWhNVYb1e6noSHKBJtjMSfOLbcykRrYrj6bMqv0/DeBmLFOrK1
         grWOBoLLUtO2meNFMBQIplSJBp/xfsxUs8c7ZfGbtBl1w3wWhEq9Y6IH6REHjRrbIguV
         dLR/AU60wStGOvyJ/uld+yTZINjSL4cQ5tbYncpU/3Pfs81J+BFOMdfC6iFD1PsVTqFG
         t/suxbgDD8dTgIOs/bTji8QhDcKXY0rc7Omt49dBWbbo54A56yJvB7ulbR4YJDsPkear
         bF7qzLBIVejxqnPde8Rn5pCy/eOTHERufggSNt5FGuc//RVFhZ407FhLYh9ATJ0P0dl8
         soyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798469534; x=1799074334;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gK9M0N+M5T8eWiKC6s3WOH8d/y8v8tpBugHPEDGF1mk=;
        b=s2sUXkBJPo784XUDEPYyWmji9eHEXzVmI+6SBMcTJ0FPZAIqVfT1ZVtvFtTBau0Wex
         331MWjfVrocQHNMYqcz1eT/GgeoaEb27QasneciE0L344z1RoP9iu9PlADeO2k9qCJXH
         4DTLWpL8YC9l/dsOlPBS5hrAoDURw5yp8TJv/kZRXaIsFS6jj0JNE3eSGvwouYaQ4W1i
         daGsLZb20PxGfAI6ElZnPswEIz3tYpg0k10hpGjDnrpvy2+rn8KIYlLelx+SR7ViIhrX
         H0hSYQeBTH23jMUvGdCwAmgv6UJkxm11ajSQS2gx3PCLrjrI99V0ump6h4fYsepVszMD
         20eA==
X-Forwarded-Encrypted: i=1; AL+hErE1sdiSCbGWYnmXYyi2n+0NzE41Orns51LOEpfEc5HetLHSc27/w7nUpnHQSwAfql36upSC4tpUhNPPBg==@vger.kernel.org
X-Gm-Message-State: AB4q+uETzoWzaV6TV1pB1lrpf6eGkz5+w5Its8mm6tWnySasZn4WUilC
	DtP3THmnEDXPnxgQ+25P3ttM82N0hXHBfXl73Q+9SIbKHytq19KQynaWMBu7pNixjEo=
X-Gm-Gg: AZFdTZfPTMGE0WyHY5LVFFfyWPKIpEdEjETpxqc+J0ZshDfv+2sVp78qlZzjtpxbURe
	lz/KEcqb5At3dQoP9omVAELxD9esdSdgMxw14M+CY5Qs8lyXDg2o0sZnmnGD/mxpaqvY8gn5UaB
	QfHTrRPsuKVLlJndv3tB83uGyb+ut03Nd1KHq0/Us9rFXlv43woqtDxz5CjtqltPhYNVJuN0bMn
	Jy38bIttL7mlu9YfmuWNoy2Nf5VRDpfacxZir6lHvvYpev093ZXQfb+9BxxowHXMBG7qP7j4al7
	T2nKuFHcigp7O9B0Adux460oxHHIMrVgXn3qs/rHvBtqDDDqF9pnuaQVTXPOcOkt4b84LfkyfXq
	s4CQuSiZJFhdFbzUSyX6eEGPzeSfzNrD1VFLW8dryWgbekzPA2m8vNFPW2pqpRvmKjbBAC9ixSq
	IxB3L/sfblmlRqXnwVjPqXrwW5eCW05T75swOH2d7oNIYKXsOov6K8NRvSyEdJQJm57P466sg77
	P0QNTXdssWX1sD7AJK/0pL6Ir6LyCPILXUVjEvo0LfBJZNTX8UUQXyZ8m3xu0/l/hGUJF7WQdd0
	NXJ4MVJ7P1r1eg+fFYvzmzJPy/Xj3dIr4gxNap8VZWlupek9mZz3g1wPefmf/Tsvjxj3nDPi8IR
	OICJ1FQ==
X-Received: by 2002:a05:600c:46d0:b0:4bd:ceba:e606 with SMTP id 5b1f17b1804b1-4bdcf8d0975mr337534605e9.23.1798469533830;
        Mon, 28 Dec 2026 06:52:13 -0800 (PST)
Received: from [127.0.0.2] ([2a02:2454:ff25:4f10:b72d:660:bf6:9ca6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3635415sm364823625e9.0.2026.12.28.06.52.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:52:12 -0800 (PST)
From: Stephan Gerhold <stephan.gerhold@linaro.org>
Date: Mon, 28 Dec 2026 15:51:53 +0100
Subject: [PATCH 5/7] ASoC: qcom: qdsp6: q6routing: Add PCM port mixers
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
Message-Id: <20261228-qdsp6-pcm-v1-5-27884c52e380@linaro.org>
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

Add mixer controls and DAPM routes to allow playback and capture
through the PCM ports.

Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
---
 sound/soc/qcom/qdsp6/q6routing.c | 66 ++++++++++++++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)

diff --git a/sound/soc/qcom/qdsp6/q6routing.c b/sound/soc/qcom/qdsp6/q6routing.c
index 5e532b8336df..b776c9ac5b56 100644
--- a/sound/soc/qcom/qdsp6/q6routing.c
+++ b/sound/soc/qcom/qdsp6/q6routing.c
@@ -70,6 +70,12 @@
 	{ mix_name, "QUIN_MI2S_TX", "QUIN_MI2S_TX" },	\
 	{ mix_name, "SEN_MI2S_TX", "SEN_MI2S_TX" },	\
 	{ mix_name, "TERT_MI2S_TX", "TERT_MI2S_TX" },		\
+	{ mix_name, "PRI_PCM_TX", "PRI_PCM_TX" },	\
+	{ mix_name, "SEC_PCM_TX", "SEC_PCM_TX" },	\
+	{ mix_name, "TERT_PCM_TX", "TERT_PCM_TX" },	\
+	{ mix_name, "QUAT_PCM_TX", "QUAT_PCM_TX" },	\
+	{ mix_name, "QUIN_PCM_TX", "QUIN_PCM_TX" },	\
+	{ mix_name, "SEN_PCM_TX", "SEN_PCM_TX" },	\
 	{ mix_name, "SLIMBUS_0_TX", "SLIMBUS_0_TX" },		\
 	{ mix_name, "SLIMBUS_1_TX", "SLIMBUS_1_TX" },		\
 	{ mix_name, "SLIMBUS_2_TX", "SLIMBUS_2_TX" },		\
@@ -156,6 +162,24 @@
 	SOC_SINGLE_EXT("SEN_MI2S_TX", SENARY_MI2S_TX,			\
 		id, 1, 0, msm_routing_get_audio_mixer,			\
 		msm_routing_put_audio_mixer),				\
+	SOC_SINGLE_EXT("PRI_PCM_TX", PRIMARY_PCM_TX,			\
+		id, 1, 0, msm_routing_get_audio_mixer,			\
+		msm_routing_put_audio_mixer),				\
+	SOC_SINGLE_EXT("SEC_PCM_TX", SECONDARY_PCM_TX,			\
+		id, 1, 0, msm_routing_get_audio_mixer,			\
+		msm_routing_put_audio_mixer),				\
+	SOC_SINGLE_EXT("TERT_PCM_TX", TERTIARY_PCM_TX,			\
+		id, 1, 0, msm_routing_get_audio_mixer,			\
+		msm_routing_put_audio_mixer),				\
+	SOC_SINGLE_EXT("QUAT_PCM_TX", QUATERNARY_PCM_TX,		\
+		id, 1, 0, msm_routing_get_audio_mixer,			\
+		msm_routing_put_audio_mixer),				\
+	SOC_SINGLE_EXT("QUIN_PCM_TX", QUINARY_PCM_TX,			\
+		id, 1, 0, msm_routing_get_audio_mixer,			\
+		msm_routing_put_audio_mixer),				\
+	SOC_SINGLE_EXT("SEN_PCM_TX", SENARY_PCM_TX,			\
+		id, 1, 0, msm_routing_get_audio_mixer,			\
+		msm_routing_put_audio_mixer),				\
 	SOC_SINGLE_EXT("SLIMBUS_0_TX", SLIMBUS_0_TX,			\
 		id, 1, 0, msm_routing_get_audio_mixer,			\
 		msm_routing_put_audio_mixer),				\
@@ -573,6 +597,24 @@ static const struct snd_kcontrol_new senary_mi2s_rx_mixer_controls[] = {
 static const struct snd_kcontrol_new tertiary_mi2s_rx_mixer_controls[] = {
 	Q6ROUTING_RX_MIXERS(TERTIARY_MI2S_RX) };
 
+static const struct snd_kcontrol_new primary_pcm_rx_mixer_controls[] = {
+	Q6ROUTING_RX_MIXERS(PRIMARY_PCM_RX) };
+
+static const struct snd_kcontrol_new secondary_pcm_rx_mixer_controls[] = {
+	Q6ROUTING_RX_MIXERS(SECONDARY_PCM_RX) };
+
+static const struct snd_kcontrol_new tertiary_pcm_rx_mixer_controls[] = {
+	Q6ROUTING_RX_MIXERS(TERTIARY_PCM_RX) };
+
+static const struct snd_kcontrol_new quaternary_pcm_rx_mixer_controls[] = {
+	Q6ROUTING_RX_MIXERS(QUATERNARY_PCM_RX) };
+
+static const struct snd_kcontrol_new quinary_pcm_rx_mixer_controls[] = {
+	Q6ROUTING_RX_MIXERS(QUINARY_PCM_RX) };
+
+static const struct snd_kcontrol_new senary_pcm_rx_mixer_controls[] = {
+	Q6ROUTING_RX_MIXERS(SENARY_PCM_RX) };
+
 static const struct snd_kcontrol_new slimbus_rx_mixer_controls[] = {
 	Q6ROUTING_RX_MIXERS(SLIMBUS_0_RX) };
 
@@ -838,6 +880,24 @@ static const struct snd_soc_dapm_widget msm_qdsp6_widgets[] = {
 	SND_SOC_DAPM_MIXER("TERT_MI2S_RX Audio Mixer", SND_SOC_NOPM, 0, 0,
 			   tertiary_mi2s_rx_mixer_controls,
 			   ARRAY_SIZE(tertiary_mi2s_rx_mixer_controls)),
+	SND_SOC_DAPM_MIXER("PRI_PCM_RX Audio Mixer", SND_SOC_NOPM, 0, 0,
+			   primary_pcm_rx_mixer_controls,
+			   ARRAY_SIZE(primary_pcm_rx_mixer_controls)),
+	SND_SOC_DAPM_MIXER("SEC_PCM_RX Audio Mixer", SND_SOC_NOPM, 0, 0,
+			   secondary_pcm_rx_mixer_controls,
+			   ARRAY_SIZE(secondary_pcm_rx_mixer_controls)),
+	SND_SOC_DAPM_MIXER("TERT_PCM_RX Audio Mixer", SND_SOC_NOPM, 0, 0,
+			   tertiary_pcm_rx_mixer_controls,
+			   ARRAY_SIZE(tertiary_pcm_rx_mixer_controls)),
+	SND_SOC_DAPM_MIXER("QUAT_PCM_RX Audio Mixer", SND_SOC_NOPM, 0, 0,
+			   quaternary_pcm_rx_mixer_controls,
+			   ARRAY_SIZE(quaternary_pcm_rx_mixer_controls)),
+	SND_SOC_DAPM_MIXER("QUIN_PCM_RX Audio Mixer", SND_SOC_NOPM, 0, 0,
+			   quinary_pcm_rx_mixer_controls,
+			   ARRAY_SIZE(quinary_pcm_rx_mixer_controls)),
+	SND_SOC_DAPM_MIXER("SEN_PCM_RX Audio Mixer", SND_SOC_NOPM, 0, 0,
+			   senary_pcm_rx_mixer_controls,
+			   ARRAY_SIZE(senary_pcm_rx_mixer_controls)),
 	SND_SOC_DAPM_MIXER("PRIMARY_TDM_RX_0 Audio Mixer", SND_SOC_NOPM, 0, 0,
 				pri_tdm_rx_0_mixer_controls,
 				ARRAY_SIZE(pri_tdm_rx_0_mixer_controls)),
@@ -1052,6 +1112,12 @@ static const struct snd_soc_dapm_route intercon[] = {
 	Q6ROUTING_RX_DAPM_ROUTE("TERT_MI2S_RX Audio Mixer", "TERT_MI2S_RX"),
 	Q6ROUTING_RX_DAPM_ROUTE("SEC_MI2S_RX Audio Mixer", "SEC_MI2S_RX"),
 	Q6ROUTING_RX_DAPM_ROUTE("PRI_MI2S_RX Audio Mixer", "PRI_MI2S_RX"),
+	Q6ROUTING_RX_DAPM_ROUTE("PRI_PCM_RX Audio Mixer", "PRI_PCM_RX"),
+	Q6ROUTING_RX_DAPM_ROUTE("SEC_PCM_RX Audio Mixer", "SEC_PCM_RX"),
+	Q6ROUTING_RX_DAPM_ROUTE("TERT_PCM_RX Audio Mixer", "TERT_PCM_RX"),
+	Q6ROUTING_RX_DAPM_ROUTE("QUAT_PCM_RX Audio Mixer", "QUAT_PCM_RX"),
+	Q6ROUTING_RX_DAPM_ROUTE("QUIN_PCM_RX Audio Mixer", "QUIN_PCM_RX"),
+	Q6ROUTING_RX_DAPM_ROUTE("SEN_PCM_RX Audio Mixer", "SEN_PCM_RX"),
 	Q6ROUTING_RX_DAPM_ROUTE("PRIMARY_TDM_RX_0 Audio Mixer",
 				"PRIMARY_TDM_RX_0"),
 	Q6ROUTING_RX_DAPM_ROUTE("PRIMARY_TDM_RX_1 Audio Mixer",

-- 
2.56.1

