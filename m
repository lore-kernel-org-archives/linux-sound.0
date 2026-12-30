Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798613172;
	b=1BoAD/23j6bFZx+rAP/Gkv2It6VUorxbo4PFNcmdzc2D8zAkBrhr0Lq/tCiJQPEm+pq7
	 3hx6jUnz60HPYCbjOGlLCvCb035HHwOT2f1JS29f7Ll60Ke0Ts5ccTSdhJBrlopwNTNby
	 FljVPt7QsP8fc29k/z7y8Cq3dxQHpvvVFs6qmuGwrIu0DKzzspr0LoAWGike49wtjZjlQ
	 1FxIlaqcJMOvSv+FBj01gcxzwx1Ol7eGlXzeeOZZT7xeND60otqodouOpuPuUr+NNgy5p
	 lBO/3Un2bfzp2VNvOkZd6FCQ6BdosHZL/yWRv57wCyBuS+1owT3AO0/Yw9BWw3+tQ8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798613172;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Reinject:X-QCInternal:X-QCInternal:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FTP/nwZe6JAWJA7W77ycqz96LHzBZuOo3uHu59myy/c=;
	b=IJ7i1wIT/0wpRGiRd0QGexBxa4QdVQfH6xwlJbQt9adUV8WWJho+Huyem/RmrsPPucq+
	 i4FcqPbiS/7hpPYoHBiR60/n2rekrOhyqhnL5iEf/qWhTs1rTBNfuPGhwZvdOh8i5N6zW
	 Q0Nx6MYTdCJtQAIe2qOq7v3sUhHp7rp7fu05k0O68HsoidAPhAXIaNaig6wtAQLrZ9R9v
	 YAxMKxvtsxkKkNYYklOfBiyUzWKBfXCcZL15V8XbUm99+NP8EkUKay0z2GLYakHkApXPO
	 El/+wiP0VeXFssZ4Ezz+PMO9O14u2Z/J0yi0pQ22BZul+rdkFdpslfUtg/9YBnDM/zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BGmv63l5;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86F94606A685;
	Wed, 30 Dec 2026 06:46:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86F94606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BGmv63l5
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6a3mL339735;
	Wed, 30 Dec 2026 06:46:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=FTP/nwZe6JA
	WJA7W77ycqz96LHzBZuOo3uHu59myy/c=; b=BGmv63l5Wq/qTxYwrJITHtFUVsj
	1WD6NeiaQ9FoEORFpjhDwJ0ymzgFIr9b12ZGpTp5L6w481tIopbCQE0pqZ91rMbf
	KRQtro1oTQflYQU+/EkfO+nBUyKqAHvFH0Bucl0T1KVe3NKtrg7cVVFSnWfbq1GV
	W09NlFiQNaV0fkFUkZSVE8K664zBfewk4i6jC7avuPKt6iE6o0FifBlZPp+/4W2Z
	JB5CsJsWXEGl98vZ3iMcd/BQ8+WHyauled631T0fNaDf3LP8THRFn3o6UWJfsTDO
	l1RSho8V84XDstUtUGVo0SpgZrvQfQbyJZ7lUCRbkjlYqvjEXHD2u4J6YZA==
Received: from apblrppmta02.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjnp9rc6-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 06:46:00 +0000 (GMT)
Received: from pps.filterd (apblrppmta02.qualcomm.com [127.0.0.1])
	by APBLRPPMTA02.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6jvtH4183382;
	Wed, 30 Dec 2026 06:45:57 GMT
Received: from hu-devc-hyd-u22-c.qualcomm.com (hu-ks5-hyd.qualcomm.com [10.147.255.18])
	by APBLRPPMTA02.qualcomm.com (PPS) with ESMTPS id 6BU6jvMM4183368
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 06:45:57 +0000 (GMT)
Received: by hu-devc-hyd-u22-c.qualcomm.com (Postfix, from userid 4763723)
	id 0DBA6684; Wed, 30 Dec 2026 12:15:57 +0530 (+0530)
From: Karthik S <karthik.s@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>
Cc: linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org,
        devicetree@vger.kernel.org, Karthik S <karthik.s@oss.qualcomm.com>
Subject: [PATCH v1 2/2] PENDING: ASoC: qcom: sc8280xp: add support for Talos Lyra EVK sound card
Date: Wed, 30 Dec 2026 12:15:53 +0530
Message-Id: <20261230064553.2583087-3-karthik.s@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261230064553.2583087-1-karthik.s@oss.qualcomm.com>
References: <20261230064553.2583087-1-karthik.s@oss.qualcomm.com>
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
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNiBTYWx0ZWRfX3MK44fiF2aWg
 WyUqY0/IFM2vRuaoqlyluyQ4AW+/DluUD52JijzCXtNailSEzKCyN4MjgeQdAPZ+48/0YP0M3DV
 v4kT5j/0FVkrFxH/gYZCUfETWT4fhyU=
X-Proofpoint-ORIG-GUID: 7htWetJ2jioI-23Q3GYstSwojnslAYrw
X-Authority-Analysis: v=2.4 cv=a/SlZkSF c=1 sm=1 tr=0 ts=6b34a8a8 cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8 a=soUullinbZpXvEYqwl4A:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNiBTYWx0ZWRfX0BpLWaa0sK0s
 XmOUQ164TVeavjyjqSSCbBJiD76DKODs9jF8z07Fwbz/+yelCwPcj+3WXS2dlJPdL/IxIzdi30g
 1FgMFFf6jlTQkw3cVpikVZi1J6asHCFFrbEj3pBZZrhfOD0mYxCt03yLnRGyKQkhYvG3Gb91le6
 yhSwL0ki/1ux0UQ6SDcceaCxxDu+F/mdrm6FOWozxXk+k01DkG8NI8ajn9WRD05HX9/zrDaw3te
 7eJfhONokjnX7Mz+mpHVx7MRmEo3jsmdOIk51Y9cFTiDbkvqwNY6/qH2WVYvwrYAH6+XSxA8M2H
 hUxhbrQRvtBBoMF+MHAPvjLVTc0dhhAPVbYugL4I/Ag9CRrZ5XUqSVmKxt/wJ8rfa5kb7Phihhn
 F/uwoYF22BPwYicNZq001gJJrHhw9Yq/5qyAe5U4EIbB+57F3aUeuN6sXj4mDHvOMLlQfqs/t8M
 lSXvjlEcPSZnZplMgNQ==
X-Proofpoint-GUID: 7htWetJ2jioI-23Q3GYstSwojnslAYrw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 phishscore=0 spamscore=0
 priorityscore=1501 lowpriorityscore=0 malwarescore=0 clxscore=1015
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300026

Add machine driver support for the Talos Lyra EVK platform using the
max98091 codec, with HDMI playback via hdmi-bridge and audio routing
for headset mic, headphone, speaker, and receiver interfaces.

Also adds Headset Mic34 control and DAPM widget to the existing
max98090 definitions shared with qcs615.

Signed-off-by: Karthik S <karthik.s@oss.qualcomm.com>
---
 sound/soc/qcom/sc8280xp.c | 30 +++++++++++++++++++++++++++++-
 1 file changed, 29 insertions(+), 1 deletion(-)

diff --git a/sound/soc/qcom/sc8280xp.c b/sound/soc/qcom/sc8280xp.c
index 89f14d435005..595d310cfd61 100644
--- a/sound/soc/qcom/sc8280xp.c
+++ b/sound/soc/qcom/sc8280xp.c
@@ -46,9 +46,9 @@ static struct snd_soc_dapm_widget sc8280xp_dapm_widgets[] = {
 
 static const struct snd_kcontrol_new max98090_controls[] = {
 	SOC_DAPM_PIN_SWITCH("Headset Mic12"),
-	SOC_DAPM_PIN_SWITCH("Headphone"),
 	SOC_DAPM_PIN_SWITCH("Headset Mic34"),
 	SOC_DAPM_PIN_SWITCH("Headset Mic56"),
+	SOC_DAPM_PIN_SWITCH("Headphone"),
 	SOC_DAPM_PIN_SWITCH("Speaker"),
 	SOC_DAPM_PIN_SWITCH("Receiver"),
 	SOC_DAPM_PIN_SWITCH("Int Mic"),
@@ -66,6 +66,21 @@ static const struct snd_soc_dapm_widget max98090_dapm_widgets[] = {
 	SND_SOC_DAPM_SPK("Speaker", NULL),
 };
 
+static const struct snd_soc_dapm_route talos_lyra_dapm_routes[] = {
+	{"IN12", NULL, "Headset Mic12"},
+	{"Headset Mic12", NULL, "MICBIAS"},
+	{"IN34", NULL, "Headset Mic34"},
+	{"Headset Mic34", NULL, "MICBIAS"},
+	{"IN56", NULL, "Headset Mic56"},
+	{"Headset Mic56", NULL, "MICBIAS"},
+	{"Headphone", NULL, "HPL"},
+	{"Headphone", NULL, "HPR"},
+	{"Receiver", NULL, "RCVL"},
+	{"Receiver", NULL, "RCVR"},
+	{"Speaker", NULL, "SPKL"},
+	{"Speaker", NULL, "SPKR"},
+};
+
 enum sc8280xp_jack_setup {
 	SC8280XP_JACK_SETUP_NONE,
 	SC8280XP_JACK_SETUP_CODEC,
@@ -796,6 +811,18 @@ static const struct qcom_snd_soc_common qcs615_priv_data = {
 	.codec_sysclk_set = true,
 };
 
+static const struct qcom_snd_soc_common talos_lyra_priv_data = {
+	.driver_name = "qcs615",
+	.dapm_widgets = max98090_dapm_widgets,
+	.num_dapm_widgets = ARRAY_SIZE(max98090_dapm_widgets),
+	.dapm_routes = talos_lyra_dapm_routes,
+	.num_dapm_routes = ARRAY_SIZE(talos_lyra_dapm_routes),
+	.controls = max98090_controls,
+	.num_controls = ARRAY_SIZE(max98090_controls),
+	.codec_dai_fmt = SND_SOC_DAIFMT_NB_NF | SND_SOC_DAIFMT_I2S | SND_SOC_DAIFMT_BC_FC,
+	.codec_sysclk_set = true,
+};
+
 static const struct qcom_snd_soc_common qcm6490_priv_data = {
 	.driver_name = "qcm6490",
 	.dapm_widgets = sc8280xp_dapm_widgets,
@@ -970,6 +997,7 @@ static const struct of_device_id snd_sc8280xp_dt_match[] = {
 	{ .compatible = "qcom,sm8550-sndcard", .data = &sm8550_priv_data },
 	{ .compatible = "qcom,sm8650-sndcard", .data = &sm8650_priv_data },
 	{ .compatible = "qcom,sm8750-sndcard", .data = &sm8750_priv_data },
+	{ .compatible = "qcom,talos-lyra-sndcard", .data = &talos_lyra_priv_data },
 	{}
 };
 
-- 
2.34.1

