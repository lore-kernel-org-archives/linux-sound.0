Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408238;
	b=On3+zxp9rfXwbUPuCPiEIqJM9JkxLpzKy2HLDkJZZTs2eQEtJUNHM6GdygZ+qBPqZV2x
	 9MzIWrG3rE4rAckDfEHJcsnhH3AOuAFNZ0UbdyLgZ/r5tK/1Piv805VUNfKNAZ8d0DEH6
	 DROxv1S3QZoEv98jDqnGiVUS1eTQKE/cx+/yGEHo6tzgdCOfzI+an0sGx44a/mupn5JHf
	 +GEZrdCPHeu1Su6Q7h+xCLbMox9LLGXeo8m0mwNH2hDOgm+CM3LWjhhXjWA6/1Ej498ny
	 QcL2RYMdh5SMtS8speG4K8qzKv9ttHRNqaIyQiRYLbkvDTTB38DLON1aYBU4MzEYddA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408238;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dT4SmGJP6lQhJGh2p7IGrNWj2J5rF3BJ/MxqQWJz+1Q=;
	b=N84OeAuvMIzqI8jA68jG/TwHuvEcOrlcRsAGBYh/xYw77WuNhVEjXihbyKKygp2SBtMx
	 XHlYQzjJzEMh8ETZFtIJJNAJnwcrTMenR3uqio9LQ4jyoC4KyDUdVKsdRTBwUU+yDKJj7
	 suFrTX/grm0UPuVC4uL1Q2O8F9/gI/w0JLrCFzxQXg5b8HHpXOkg8tBwQlo1oNMkOj1uN
	 IxhcBY/wZX4pagFgvSvYUE1PVvREW3ae14I6OdAgAQRAmF0H/PhXnRFkuPznS5/xc5xZi
	 VkEkXRHTiVFwWDLSSqSPCA09lJULQO1pp1rllq2oYleZfJKPOy6+8RFvm7OHhk8Xsdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y7dRATo7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HbYNGUne;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D11DA606A6AE
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 08:03:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D11DA606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y7dRATo7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HbYNGUne
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7hjNk1573636
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 08:03:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=dT4SmGJP6lQ
	hJGh2p7IGrNWj2J5rF3BJ/MxqQWJz+1Q=; b=Y7dRATo7zSplzlLYQwM1IlMducz
	JhAO3FK7qdvF2cu6V73urz1zW8X7P2hzSpX3IXnVs+b05NdLBIc8P9wX4j0TSNLJ
	zPCQanaVdM37sXNJCMskE0VrPwCruenRaFRCsS1mCFMohSdtMgeKS/GgSOvSSkET
	cemJT3kV825/wuNOD1qGCNdzMcoZUvt6oK13f55HZvtyeHrSfVFWfsGu+wWxb4wd
	kgU/UNGSSkMdbuA0chzIQJg8ePTuENJ5KQ1CGD+QxUZBr9nsqKMGTfwQxkvuYovC
	VtZ36MTE9IoAQXKxuSlsqqrq2caULT48yCk8h20c8Jdu+5Aec+s6Q67RIcA==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk7w8up9q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 08:03:56 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-9a17c9364faso139566241.2
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 00:03:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408236; x=1798013036; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dT4SmGJP6lQhJGh2p7IGrNWj2J5rF3BJ/MxqQWJz+1Q=;
        b=HbYNGUnelRCNWqZK/5UDA5mkCu+LoW6xTcw1gYhQ1CDNrdmD8F83A89rI0of24Uxd+
         IeHbnyLN+hz/6hSS7fZWwkamhk4L11Yjwp4EWh8cqPXphrgxoB8/ebNbmFXz4tAQRjXR
         ly2awXhcElW7UicQgrn78N1Oh58d347/Vd5FxmIqSjY5Ajd3/b3ZUw4huX9LCNdj1L7F
         ln1AKm6BCj07uD5VztYtckQYvKSLapyfzKbHETr7nEFKzIX8I+oGc1XFDqLa0wZ7E0Q5
         E4V3u3rDn5BEJSd1AHIN3Rbww7zpowor6nCxpOWknAbZddwKJw0r3g/cB85xWBp/AnDF
         cNDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408236; x=1798013036;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dT4SmGJP6lQhJGh2p7IGrNWj2J5rF3BJ/MxqQWJz+1Q=;
        b=W43LPvSBgbz9HKULHjEMaUV41lylVNvHkYR7Ts4cmMzEgpdsS3qi8c5sWJn4FQD5Ey
         HNEvkxpAYGNRnYmh3M5clgj8c9Vt2wTVi/LvzXeO3KlJlsrmhgAvp32wwSUwereGMNtq
         VKGDBZYWZmK1LINu8QRQhN3R3LpygwsGGdqbGtnBFuWy/sDXN4xlG9xNDOuKt7MPujez
         1sepkprIzHu6OiY8letjFq59VxWLQSHLMbdZXo+tp2qcDnt3klMpvlVMh7COzLJpLTkT
         Iww4YVSltzZSd+5+eiMLoQPsJowoxgTTLpoU+RvbsOEC90IzWCO9uMn+6rCi6ujWR4oC
         lNeQ==
X-Forwarded-Encrypted: i=1; AL+hErHhQ0nX+55vsDHgfD+D3juar13OoX0vA7vjBGBxDW+fbpvQ+UQtO+Wb3snfjj8agkXBRGpIyMhtmueC+A==@vger.kernel.org
X-Gm-Message-State: AB4q+uGUWgxbiLpix/TMYbgbgJo4L5PdwDVGeTuSMrNOdxTVz8s+FIIQ
	thxLknYJAWjab23um3ln4/nA2IIHmMYA0vaITTGsa18LI5fk/SsdJbnTpe3glP0bZDdcICRiuHQ
	HhXUsMkzbOA0BP60A3Tjtow9GO/julaErkj02AUTgPi9VFOCihaLvLTOuPzV0vlrV4Q==
X-Gm-Gg: AZFdTZeBl4RRIyXndUnJ2ck51FiMbUBahWtQNC5EWQOM8D4SOme6gDuB5PbwG6ENNn+
	4lIwErzINrHNq1kXllYe92QTh5gQKk68v9YmBtiW/fJ0LFAbPSXFFF3BTUvzAfos3ZkcpzA8cZI
	i3uwIyjakD8pst9TnpRBD39LNP7LHrANXWWNpHqnfhWeJR6xhp05PrETMweIcd72UaCTRMmKc7i
	BxFspAfjTFXsG+7AYySIg47HxvdsfjNBug8UD9Yekg1li2X9hF/7ouwGoyeYc+j0BfxmZSEa/+M
	FgbLabQssNCMQW0OYO3Yg7bGJV6LutDpz8F4pQ45NjJLqZxufYNW7Y4AiVGFxzYLJJvV7xURlVv
	EIEDrPsSuwVbtLv1Fw/luPS/ZigmuOKeZen9bkDI31epXuYnovd13qbz8W4Q75+pR8D0idFjhPj
	0=
X-Received: by 2002:a05:6102:374f:b0:7db:2cf2:cf09 with SMTP id ada2fe7eead31-7dbd2520aa0mr604477137.6.1797408235789;
        Wed, 16 Dec 2026 00:03:55 -0800 (PST)
X-Received: by 2002:a05:6102:374f:b0:7db:2cf2:cf09 with SMTP id ada2fe7eead31-7dbd2520aa0mr604471137.6.1797408235271;
        Wed, 16 Dec 2026 00:03:55 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.03.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:03:54 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Randy Dunlap <rdunlap@infradead.org>,
        Shuah Khan <skhan@linuxfoundation.org>, William <william@mantly.vip>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, alsa-devel@alsa-project.org,
        linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v6 08/25] ASoC: codecs: wsa883x: add VI sense capture DAI
Date: Wed, 16 Dec 2026 08:03:06 +0000
Message-ID: <20261216080323.19893-9-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=DvfDa2/+ c=1 sm=1 tr=0 ts=6b2245ec cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=oWCxSNl6vTUgLWVSTv0A:9 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-GUID: Q4hdqZAEUtCghj74WG4YNA4SD2YIVQRT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX5f4TkL05KDF9
 JQE3Q+vLb2L/+3LseIqonY1Rf4I4fYijZe2qwyHowe1aDLRxRM5rtkRdWIwHsFpw7+hkX/T2Iy2
 wVmxsbjYGbxpGipjEDILX3xIRo3fuTU=
X-Proofpoint-ORIG-GUID: Q4hdqZAEUtCghj74WG4YNA4SD2YIVQRT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX1X4F49GnBTmc
 JmS225TRgy08MJ9LzBIiWfBvenLdMVDeVgppWWGG7Pgw477BTAoJY26BZWTFC1sE4CfOqVJaJYK
 Zd67EFX5swGmHAlyXFy0MUT+4eVheSBaA/7sgW2gn7+f3wmvySF221B0KGAiqp1JbTcCrH8Hpa2
 968noQ8i7+QTSg7YEbL3IS/ZgSJ2P1iCSSQPHIlX29UR3tlJQSA0RL9mF00DiGA0ZL5p8dhTKc3
 ZYuq9zN4aE+dMZYlOVy68FyUvlMQgMG5ZD2PQloHw+ng9E8NjB4v7GP06/gBZ8SOe3+BmeKB5Bp
 qiIhX2Y5Sb7vAqDYSk2h2D1V3UFhFebD+Fg52ngFD5ta9Dn+PPOfeftp9HJHYHt2jZF6tjulIvx
 c4stEjYwUWdrWLLMs98hJkINL2DQjleISGD0QBNp54wygJT85/n9wd9fnkfPgHt5rztJHmFGqQ4
 VYAcJ8IHFziAtyOIRug==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 malwarescore=0 priorityscore=1501 adultscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160031

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

The speaker's VISENSE port carries the voltage and current sense data
the ADSP speaker protection VI module needs, but it was described as
a sink port alongside the playback ports and had no DAI, so nothing
could capture from it.

Move VISENSE into the source port mask with its own dpn property,
give it a capture DAI with its own ops and stream runtime, and skip
it when wsa883x_hw_params() builds the playback port list so the two
streams are configured independently.

Each VISENSE frame word carries the voltage sense in its low half
and the current sense in its high half, so this is a two channel
port; a single channel mask would deliver only half the pair to the
DSP. Matches what Qualcomm's own driver uses for both wsa883x and
wsa884x.

Also install a bus_config handler that programs SCP_HOST_CLK_DIV2 on
the next-bank slot: wsa883x needs this to agree with the controller
on the bus clock divider once a VI stream is enabled.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/codecs/wsa883x.c | 80 +++++++++++++++++++++++++++++++++++---
 1 file changed, 74 insertions(+), 6 deletions(-)

diff --git a/sound/soc/codecs/wsa883x.c b/sound/soc/codecs/wsa883x.c
index 64391d654a08..f901ef0f26ba 100644
--- a/sound/soc/codecs/wsa883x.c
+++ b/sound/soc/codecs/wsa883x.c
@@ -437,6 +437,8 @@
 #define WSA883X_VERSION_1_0 0
 #define WSA883X_VERSION_1_1 1
 
+#define SWRS_SCP_HOST_CLK_DIV2_CTL_BANK(m)	(0xE0 + 0x10 * (m))
+
 #define WSA883X_MAX_SWR_PORTS   4
 #define WSA883X_RATES (SNDRV_PCM_RATE_8000 | SNDRV_PCM_RATE_16000 |\
 			SNDRV_PCM_RATE_32000 | SNDRV_PCM_RATE_48000 |\
@@ -468,8 +470,11 @@ struct wsa883x_priv {
 	struct regulator *vdd;
 	struct sdw_slave *slave;
 	struct sdw_stream_config sconfig;
+	struct sdw_stream_config vi_sconfig;
 	struct sdw_stream_runtime *sruntime;
+	struct sdw_stream_runtime *vi_sruntime;
 	struct sdw_port_config port_config[WSA883X_MAX_SWR_PORTS];
+	struct sdw_port_config vi_port_config;
 	struct gpio_desc *sd_n;
 	struct reset_control *sd_reset;
 	bool port_prepared[WSA883X_MAX_SWR_PORTS];
@@ -522,7 +527,7 @@ enum {
 static const struct soc_enum wsa_dev_mode_enum =
 	SOC_ENUM_SINGLE_EXT(ARRAY_SIZE(wsa_dev_mode_text), wsa_dev_mode_text);
 
-/* 4 ports */
+/* 3 sink ports, VISENSE is a source port */
 static struct sdw_dpn_prop wsa_sink_dpn_prop[WSA883X_MAX_SWR_PORTS] = {
 	[WSA883X_PORT_DAC] = {
 		.num = WSA883X_PORT_DAC + 1,
@@ -548,14 +553,17 @@ static struct sdw_dpn_prop wsa_sink_dpn_prop[WSA883X_MAX_SWR_PORTS] = {
 		.simple_ch_prep_sm = true,
 		.read_only_wordlength = true,
 	},
-	[WSA883X_PORT_VISENSE] = {
+};
+
+static struct sdw_dpn_prop wsa_src_dpn_prop[] = {
+	{
 		.num = WSA883X_PORT_VISENSE + 1,
 		.type = SDW_DPN_SIMPLE,
 		.min_ch = 1,
 		.max_ch = 2,
 		.simple_ch_prep_sm = true,
 		.read_only_wordlength = true,
-	}
+	},
 };
 
 static const struct sdw_port_config wsa883x_pconfig[WSA883X_MAX_SWR_PORTS] = {
@@ -1125,8 +1133,15 @@ static int wsa883x_port_prep(struct sdw_slave *slave,
 	return 0;
 }
 
+static int wsa883x_bus_config(struct sdw_slave *slave,
+			      struct sdw_bus_params *params)
+{
+	return sdw_write(slave, SWRS_SCP_HOST_CLK_DIV2_CTL_BANK(params->next_bank), 0x01);
+}
+
 static const struct sdw_slave_ops wsa883x_slave_ops = {
 	.update_status = wsa883x_update_status,
+	.bus_config = wsa883x_bus_config,
 	.port_prep = wsa883x_port_prep,
 };
 
@@ -1335,6 +1350,29 @@ static const struct snd_soc_component_driver wsa883x_component_drv = {
 	.num_dapm_routes = ARRAY_SIZE(wsa883x_audio_map),
 };
 
+static int wsa883x_vi_hw_params(struct snd_pcm_substream *substream,
+				struct snd_pcm_hw_params *params,
+				struct snd_soc_dai *dai)
+{
+	struct wsa883x_priv *wsa883x = dev_get_drvdata(dai->dev);
+
+	/* No slave attach if userspace has disabled the VISENSE mixer */
+	if (!wsa883x->port_enable[WSA883X_PORT_VISENSE])
+		return 0;
+
+	wsa883x->vi_port_config = wsa883x_pconfig[WSA883X_PORT_VISENSE];
+	wsa883x->vi_sconfig.frame_rate = params_rate(params);
+	/* VISENSE carries the V and I sense pair */
+	wsa883x->vi_sconfig.ch_count = 2;
+	wsa883x->vi_sconfig.bps = 1;
+	wsa883x->vi_sconfig.type = SDW_STREAM_PDM;
+	wsa883x->vi_sconfig.direction = SDW_DATA_DIR_TX;
+
+	return sdw_stream_add_slave(wsa883x->slave, &wsa883x->vi_sconfig,
+				    &wsa883x->vi_port_config, 1,
+				    wsa883x->vi_sruntime);
+}
+
 static int wsa883x_hw_params(struct snd_pcm_substream *substream,
 			     struct snd_pcm_hw_params *params,
 			     struct snd_soc_dai *dai)
@@ -1344,6 +1382,9 @@ static int wsa883x_hw_params(struct snd_pcm_substream *substream,
 
 	wsa883x->active_ports = 0;
 	for (i = 0; i < WSA883X_MAX_SWR_PORTS; i++) {
+		/* VISENSE is driven by the separate VI capture DAI */
+		if (i == WSA883X_PORT_VISENSE)
+			continue;
 		if (!wsa883x->port_enable[i])
 			continue;
 
@@ -1363,7 +1404,10 @@ static int wsa883x_hw_free(struct snd_pcm_substream *substream,
 {
 	struct wsa883x_priv *wsa883x = dev_get_drvdata(dai->dev);
 
-	sdw_stream_remove_slave(wsa883x->slave, wsa883x->sruntime);
+	if (substream->stream == SNDRV_PCM_STREAM_CAPTURE)
+		sdw_stream_remove_slave(wsa883x->slave, wsa883x->vi_sruntime);
+	else
+		sdw_stream_remove_slave(wsa883x->slave, wsa883x->sruntime);
 
 	return 0;
 }
@@ -1373,7 +1417,10 @@ static int wsa883x_set_sdw_stream(struct snd_soc_dai *dai,
 {
 	struct wsa883x_priv *wsa883x = dev_get_drvdata(dai->dev);
 
-	wsa883x->sruntime = stream;
+	if (direction == SNDRV_PCM_STREAM_CAPTURE)
+		wsa883x->vi_sruntime = stream;
+	else
+		wsa883x->sruntime = stream;
 
 	return 0;
 }
@@ -1401,6 +1448,12 @@ static int wsa883x_digital_mute(struct snd_soc_dai *dai, int mute, int stream)
 	return 0;
 }
 
+static const struct snd_soc_dai_ops wsa883x_vi_dai_ops = {
+	.hw_params = wsa883x_vi_hw_params,
+	.hw_free = wsa883x_hw_free,
+	.set_stream = wsa883x_set_sdw_stream,
+};
+
 static const struct snd_soc_dai_ops wsa883x_dai_ops = {
 	.hw_params = wsa883x_hw_params,
 	.hw_free = wsa883x_hw_free,
@@ -1423,6 +1476,19 @@ static struct snd_soc_dai_driver wsa883x_dais[] = {
 		},
 		.ops = &wsa883x_dai_ops,
 	},
+	{
+		.name = "VI",
+		.capture = {
+			.stream_name = "VI Capture",
+			.rates = WSA883X_RATES | WSA883X_FRAC_RATES,
+			.formats = WSA883X_FORMATS,
+			.rate_min = 8000,
+			.rate_max = 352800,
+			.channels_min = 2,
+			.channels_max = 2,
+		},
+		.ops = &wsa883x_vi_dai_ops,
+	},
 };
 
 static int wsa883x_get_temp(struct wsa883x_priv *wsa883x, long *temp)
@@ -1636,9 +1702,11 @@ static int wsa883x_probe(struct sdw_slave *pdev,
 					WSA883X_MAX_SWR_PORTS))
 		dev_dbg(dev, "Static Port mapping not specified\n");
 
-	pdev->prop.sink_ports = GENMASK(WSA883X_MAX_SWR_PORTS - 1, 0);
+	pdev->prop.sink_ports = GENMASK(WSA883X_PORT_BOOST, 0);
+	pdev->prop.source_ports = BIT(WSA883X_PORT_VISENSE);
 	pdev->prop.simple_clk_stop_capable = true;
 	pdev->prop.sink_dpn_prop = wsa_sink_dpn_prop;
+	pdev->prop.src_dpn_prop = wsa_src_dpn_prop;
 	pdev->prop.scp_int1_mask = SDW_SCP_INT1_BUS_CLASH | SDW_SCP_INT1_PARITY;
 
 	wsa883x_reset_deassert(wsa883x);
-- 
2.53.0

