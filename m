Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074279;
	b=z6vgfd0Rlezfh3qawnCZ+uqxtj+9EKJfnRLHuI+kIry1GHVwmosxXoW+GzXGeIy2VEz9
	 KA3zSHFgI96Add2L8dS9RUljDQZtYIq3UfNQavLl5g/FqDoMvUheXo2DU4Xgw5eiX0raJ
	 kjs09RnOeL5Kd6cFZWeqbby4XwYg39zPDeG5AnHBunmWn0S9hD3pYltkg2g2xGD3n/+XP
	 XMgeY0WS9XAxMRdNTSgPn1AerRv1MEgNA+KRTzvjh7GU0yYLqssS43baTrQtaaNRVKmNA
	 I+rFs9uIqA/Z5oncxVtanb5YsHnsJe0R6seZqSzCJ7hnTsiqJ5MKaUe0fiCSvEkN/TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074279;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Sqg60Dasr9PBZFvGytmP02jpEfilpP+sX07MwhFgejw=;
	b=s1zHx/POzB2tdV78ORT2Vv+gxgIF5+O1tyCc4D4ehoUTqGyND4hsnhzqErl6U18F3ro2
	 W4WXdGPS2IFxKxBhRzPtVapwjMXXaogITIEtN4S9KyQzKVXuGq1RXwrnExikJnvCc6Y7h
	 CDu6aZEzqO0Z2K5VZTinBGF66xoX9hj4SNj5MikOgOF5fcniMaOildgge7SNO115JyiaZ
	 nVM5PbJgjRcjovrps50WMBrGMXIaz2b4LWMsyI+/aRHobHWC6Y/GqU93GkE6OA1fMcldR
	 M/TjBbeGf4es9Ue4qouAImFI4tvonKezgkRp8HINNHqroK8H5g0wbJ8EJV748zXFlJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="g3n/EBlH";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hJALtFwV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34E7A606A337
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:31:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34E7A606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g3n/EBlH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hJALtFwV
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQBw84082920
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:31:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Sqg60Dasr9PBZFvGytmP02jpEfilpP+sX07MwhFgejw=; b=g3n/EBlHlaUDgmq5
	bVMy7BmlTrPDatbhgCb/f/vLH5fnzi51DPLnG6/jKQJh6YesFEAxAKD0ygioQ4Ct
	6V2ejWlk0cxDFoEsi+YtJuaue8/HvFe7UdfkAy3Kqcu8PVY5M7JEdI3rNdHtthD7
	vR7Mh5Ll6a+VJQN6lNe0MVeyuiuJ17AosPT1+nr0oeluhZvObNGBRT0FZeYxIvj7
	IZDqpEDh497PYWjpF+3zu7C0UEXWS9ULbE+fN5VYxfjFU3+KDrxXmb09ac41+O91
	I8+yWSkKn4AIlbIvpJSWGeCnJRwG/bru69mD7j3Egt0+RAC7Sa2lJG9Y/9XR6hH8
	YCmvWg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j98uda9ca-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:31:18 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386b8624cf7so5174841eec.1
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 13:31:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796074278; x=1796679078; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sqg60Dasr9PBZFvGytmP02jpEfilpP+sX07MwhFgejw=;
        b=hJALtFwV99aaqI6YHZZebuAR2NPRJWKY0QUvxI+IAWd/sE+2GnFwiYWVSBA//Td4Kd
         KDw5GvLR2Pu9+QwqzH81zmCyrU0xElWdjFxJ+zjvBK2Xh1HJWfsl/84Im7RydpO51E0h
         wH1pQBFOP77uNWh0XwJ9RSaVsq2zgIf3i9V/VLS4GlnKSImC/8aHUbH0LmR8OCtQZwHF
         g+hOPXUA9gnSIEvc/RC6UWiVYZcgtpyeyy7zoznBAHFwSLt8U+PojFRJSdURhg3Y7DIp
         K3wy3dQLPjwe7Vc51vdDdm9sx4+qvcmgIO3LB5dHoNZy1MVqL5gDHnYMWJJ3tPdMQaQA
         N1pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796074278; x=1796679078;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Sqg60Dasr9PBZFvGytmP02jpEfilpP+sX07MwhFgejw=;
        b=QtafwKLEZYF7sCiVkg0IcxLC4t32WI8sHcM3NT+mNaJQnUvNKLhFx3lXTzIYA1WUCM
         TH8tNN93bnZVsGC05XfxFNsWaJZmctGSaIuE5SnF3FFUR6e9q36OcjgQR5Fz1N0FPE9P
         STRh/REzNJBRRaX26c7pvNYb3IXk/JyrK3J4i0YHg32EYmjPbeJcYGBNTe0qjpEK25tf
         SLiDEowM4JsGHBapsonSAGqMoYib21hpcMofBNc85e49OVpwEbOciNOUG0Kb1Mg/tfE0
         S/iCjyyQJmN9q21meFVXHB2wh2rO3nk812SmSDidyLlT+tCnRHyF2RHiRde6rvA4WsmU
         qTkw==
X-Forwarded-Encrypted: i=1; AL+hErHnWK1aAnP4EY8RsuSw5NP+EkBQU0YA8LbORGwNVMEd6meqAD7wNNaYphJWX+LY3dFjgN2QAIxWyEAHBQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+ga29nDwst+lLanYGs9vHA+yJf+Vd8xyee0rk77eG1EgK9g6C+
	NM3MpHlV0mite05MYJlLu7jmK72+CF63zqqrroeRDSFs0Xcc3IQNVh4kM/TqRe0zXBR591UIOoW
	Tu4atC8861pp168Edc8k1tRsABZME/KbTNdj6ms0T/jQjP9bnGCL2Xg+tyn1K4NQpyA==
X-Gm-Gg: AZFdTZdBvsVixAGuStW7PViVM+Eau7IRmYhXXEu6R4zKr648r3GEAFlpFJjntNJ+Kvl
	FFNlNmJgysvIFxqBPLOeso33mSRpW5gKod9OOeU4kUA6MOmklCos50teCdxfjkL4OBV6CfZIqcb
	qgJNhz1Uuguj7dY1o7OyzaKRzkM+Tbzp74TPrFf7uZlWzsu/7SeU6AYv3dCPAvsTtoMz0E/fZz3
	kdJ/ftdirVMdT6kvsCwMUogwwYxUqEI7nnBttJethsYO3IniK9oR3e79/o60r9ci51JBkUR4qtY
	7Oy+RoQi7zKpy0yfPdivz0G5togvFq7JjhgygG7NGBpd9aF64ikeFlAV58cyyOqOQ0Mb26x/YYg
	cWTHtsgurb8Pcj73FSF9uRbR39+J+CDYs8TkuHn5vz/sTtQqsOOUqfIJSl6RO8IeOx5eKLbvNys
	wXCJiujTVu
X-Received: by 2002:a05:693c:8951:10b0:386:b4a1:d92a with SMTP id 5a478bee46e88-386b4a1daa3mr24657944eec.1.1796074276486;
        Mon, 30 Nov 2026 13:31:16 -0800 (PST)
X-Received: by 2002:a05:693c:8951:10b0:386:b4a1:d92a with SMTP id 5a478bee46e88-386b4a1daa3mr24657902eec.1.1796074275913;
        Mon, 30 Nov 2026 13:31:15 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm128672289eec.11.2026.11.30.13.31.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:31:15 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 03:00:35 +0530
Subject: [PATCH v4 2/5] ASoC: qcom: sc8280xp: add backend handling for
 Shikra sound cards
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
Message-Id: <20261201-shikra-machine-v4-2-5c7261806dae@oss.qualcomm.com>
References: <20261201-shikra-machine-v4-0-5c7261806dae@oss.qualcomm.com>
In-Reply-To: <20261201-shikra-machine-v4-0-5c7261806dae@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>
Cc: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796074259; l=6269;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=vF3NZisupceIplt0YoMqOMWscED+pSkry4UVd9DutxE=;
 b=PX+rLsil7tpwBBq9u+gbTYpBjyRG4s0GXpc6l/HIxvZmeuQVZ/zBkPvBIr5zIgdoHAoxWAN0K
 CP8dw5YvqI1C6crEFBSUyuAO2BFJtuJ1Vi92wRp/a6xxrFhlZFFh0wB
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfXy1257coP/hBn
 0LoPIUG2ts1eKgxVsgACr681F+Ch9YLFsmaG/1r9sXnbDVZA8ptmIAFm7aZyLWkCmSLepMckfwY
 J3lkBLPYB0lxXHIZ3DKdxKY4bt53F2o=
X-Authority-Analysis: v=2.4 cv=edqo7LEH c=1 sm=1 tr=0 ts=6b0deb26 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=t_tmAbmC07WJz_vCYN0A:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX/CFQU2RH2NHR
 W4gadiQ5rqXojDseSaIS3ppKJVIq+d+zX27YMYfKLKYjkKet0MhQNx28Jb03AXzZuG6vUYpeoKQ
 Bs9Y/pB6YgfS4VoETxdE9UYenu7PdYoWTN4J84l+cZgriK8IKfv1uQMBWzc2mD2pt+1rECHweox
 J12JajJhAXv1+l0RcTVYw8EOA576okdDmMpbsF+YEIoxQH4aBY3vpFjFuJyi6wO41fc3I3gHbDe
 t9RVbPJ7/d15J9qN2XPgYr4nDqNLJ+6g2KYOP8Bv/FkczahzwnpMeLcWieAZEmWt0Z5BZKQ7aHw
 jzB2mb1iDyquImRODqrzLFkTH7VDx5PN9+sXYLRQvoRUxT+gvcxJEVRG2mGCsKLPIx9EbtG0eQb
 kHyf/IaB+IP5TFOOFb728ZrJfnGTyyAy7Y3ohnSqeDdgd2C9VwLyliGRbcN+zEXFEuBbp1ivQWt
 49mXIyHGLlIvPjG1V0g==
X-Proofpoint-GUID: _ToE9S1mWIuNdxfub4UllC-5plLxeOyG
X-Proofpoint-ORIG-GUID: _ToE9S1mWIuNdxfub4UllC-5plLxeOyG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 phishscore=0 spamscore=0 adultscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300086

From: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>

The Shikra sound cards reuse the sc8280xp machine driver, but their
audio links still need three pieces of backend handling that the
driver does not provide. Add them now that the generic QAIF DAI ID
support is upstream.

Shikra routes its VA macro capture path through VA_CODEC_DMA_TX_1, so
handle that DAI like the other codec DMA DAIs: treat it as a
SoundWire-style DAI, lower the backend channel minimum to one channel,
and allow a WCD jack to be registered on it.

Shikra CQM drives its QAIF TDM speaker backend with DSP_A framing,
while the other links on this driver use the default I2S framing. Add
a cpu_dai_fmt field to the per-DAI board data and, when it is set,
program it instead of the hardcoded SND_SOC_DAIFMT_BP_FP. This lets a
board override the CPU DAI format for a single DAI without changing
the default for every other DAI or board.

Boards that do not route audio through the DSP describe plain
CPU <-> codec links with no platform node. Such links are neither
dynamic nor no_pcm, so they were skipped by sc8280xp_add_be_ops() and
were left without the ops that configure the codec DAI. Attach the ops
to non-dynamic links as well. link->dynamic has to be the test here
because qcom_snd_parse_of() attaches snd_soc_dummy_dlc to DPCM
frontends, which leaves num_codecs non-zero for them too, so the codec
count cannot distinguish a frontend from a plain codec link.

Signed-off-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 sound/soc/qcom/common.c   |  1 +
 sound/soc/qcom/sc8280xp.c | 24 +++++++++++++++++++++---
 sound/soc/qcom/sdw.c      |  1 +
 3 files changed, 23 insertions(+), 3 deletions(-)

diff --git a/sound/soc/qcom/common.c b/sound/soc/qcom/common.c
index af5cacddf67d..77845d43c219 100644
--- a/sound/soc/qcom/common.c
+++ b/sound/soc/qcom/common.c
@@ -426,6 +426,7 @@ int qcom_snd_wcd_jack_setup(struct snd_soc_pcm_runtime *rtd,
 	case TX_CODEC_DMA_TX_1:
 	case TX_CODEC_DMA_TX_2:
 	case TX_CODEC_DMA_TX_3:
+	case VA_CODEC_DMA_TX_1:
 		for_each_rtd_codec_dais(rtd, i, codec_dai) {
 			rval = snd_soc_component_set_jack(codec_dai->component,
 							  jack, NULL);
diff --git a/sound/soc/qcom/sc8280xp.c b/sound/soc/qcom/sc8280xp.c
index ac4dfb2c2182..889543daadf3 100644
--- a/sound/soc/qcom/sc8280xp.c
+++ b/sound/soc/qcom/sc8280xp.c
@@ -71,6 +71,7 @@ enum sc8280xp_jack_setup {
 struct sc8280xp_dai_data {
 	unsigned int id;
 	unsigned int mclk_rate;
+	unsigned int cpu_dai_fmt;
 	bool codec_sysclk_set;
 	bool mi2s_mclk_enable;
 	bool mi2s_bclk_enable;
@@ -159,6 +160,7 @@ static int sc8280xp_tdm_hw_params(struct snd_pcm_substream *substream,
 	struct qcom_snd_tdm_slot_cfg codec_cfg;
 	bool codec_sysclk_set = data->priv->codec_sysclk_set;
 	bool mi2s_bclk_enable = data->priv->mi2s_bclk_enable;
+	unsigned int cpu_dai_fmt = SND_SOC_DAIFMT_BP_FP;
 	int bclk_freq;
 	int ret;
 	int i;
@@ -167,6 +169,8 @@ static int sc8280xp_tdm_hw_params(struct snd_pcm_substream *substream,
 	if (dai_data) {
 		codec_sysclk_set = dai_data->codec_sysclk_set;
 		mi2s_bclk_enable = dai_data->mi2s_bclk_enable;
+		if (dai_data->cpu_dai_fmt)
+			cpu_dai_fmt = dai_data->cpu_dai_fmt;
 	}
 
 	ret = qcom_snd_get_dai_tdm_slots(rtd, &cpu_cfg, &codec_cfg);
@@ -176,7 +180,7 @@ static int sc8280xp_tdm_hw_params(struct snd_pcm_substream *substream,
 	if (!cpu_cfg.slots)
 		return 0;
 
-	ret = snd_soc_dai_set_fmt(cpu_dai, SND_SOC_DAIFMT_BP_FP);
+	ret = snd_soc_dai_set_fmt(cpu_dai, cpu_dai_fmt);
 	if (ret && ret != -ENOTSUPP)
 		return ret;
 
@@ -329,6 +333,7 @@ static int sc8280xp_be_hw_params_fixup(struct snd_soc_pcm_runtime *rtd,
 	case TX_CODEC_DMA_TX_1:
 	case TX_CODEC_DMA_TX_2:
 	case TX_CODEC_DMA_TX_3:
+	case VA_CODEC_DMA_TX_1:
 		channels->min = 1;
 		break;
 	case PRIMARY_MI2S_RX ... QUATERNARY_MI2S_TX:
@@ -388,6 +393,7 @@ static int sc8280xp_snd_hw_params(struct snd_pcm_substream *substream,
 	bool codec_sysclk_set = data->priv->codec_sysclk_set;
 	bool mi2s_mclk_enable = data->priv->mi2s_mclk_enable;
 	bool mi2s_bclk_enable = data->priv->mi2s_bclk_enable;
+	unsigned int cpu_dai_fmt = SND_SOC_DAIFMT_BP_FP;
 	int mclk_freq;
 	int bclk_freq = sc8280xp_get_bclk_freq(params);
 	int ret;
@@ -398,6 +404,8 @@ static int sc8280xp_snd_hw_params(struct snd_pcm_substream *substream,
 		codec_sysclk_set = dai_data->codec_sysclk_set;
 		mi2s_mclk_enable = dai_data->mi2s_mclk_enable;
 		mi2s_bclk_enable = dai_data->mi2s_bclk_enable;
+		if (dai_data->cpu_dai_fmt)
+			cpu_dai_fmt = dai_data->cpu_dai_fmt;
 		if (dai_data->mclk_rate)
 			mclk_freq = dai_data->mclk_rate;
 	}
@@ -408,7 +416,7 @@ static int sc8280xp_snd_hw_params(struct snd_pcm_substream *substream,
 	case SENARY_MI2S_RX ... SENARY_MI2S_TX:
 	case LPI_MI2S_RX_0 ... LPI_MI2S_TX_4:
 	case AIF_MI2S_RX_0 ... AIF_MI2S_TX_12:
-		ret = snd_soc_dai_set_fmt(cpu_dai, SND_SOC_DAIFMT_BP_FP);
+		ret = snd_soc_dai_set_fmt(cpu_dai, cpu_dai_fmt);
 		if (ret && ret != -ENOTSUPP)
 			return ret;
 
@@ -544,7 +552,17 @@ static void sc8280xp_add_be_ops(struct snd_soc_card *card)
 	int i;
 
 	for_each_card_prelinks(card, i, link) {
-		if (link->no_pcm == 1) {
+		/*
+		 * Attach the ops to DPCM backends and to plain CPU <-> codec
+		 * links, which boards that do not route audio through the DSP
+		 * describe without a platform node. Both have a real codec DAI
+		 * to configure.
+		 *
+		 * DPCM frontends must be skipped: qcom_snd_parse_of() marks
+		 * them dynamic and attaches snd_soc_dummy_dlc to them, so
+		 * num_codecs is never zero and cannot tell them apart.
+		 */
+		if (link->no_pcm == 1 || !link->dynamic) {
 			link->init = sc8280xp_snd_init;
 			link->exit = sc8280xp_snd_exit;
 			link->be_hw_params_fixup = sc8280xp_be_hw_params_fixup;
diff --git a/sound/soc/qcom/sdw.c b/sound/soc/qcom/sdw.c
index 6576b47a4c8c..e19adb7c750b 100644
--- a/sound/soc/qcom/sdw.c
+++ b/sound/soc/qcom/sdw.c
@@ -30,6 +30,7 @@ static bool qcom_snd_is_sdw_dai(int id)
 	case TX_CODEC_DMA_TX_5:
 	case RX_CODEC_DMA_RX_6:
 	case RX_CODEC_DMA_RX_7:
+	case VA_CODEC_DMA_TX_1:
 	case SLIMBUS_0_RX...SLIMBUS_6_TX:
 		return true;
 	default:

-- 
2.34.1

