Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073812;
	b=C7Iu6KVNjen4mcWfXevjcSbHg/4Ij+IP99ueuGY3LuUMVjDNmxvH+w7QQredhf0qVUk9
	 ALrIJJ+J4UwGdsrYYxUS6Ddf25Wdz5jTMNyQDVOv2/21U7jXTyGXhIl0miVTUNFGcRb+y
	 gdkWb9oMKioWFi39kKWEjKpL9QqxySJMcVMRnDfnPZY58Vu9rAdW7mKVFVE0G3P3wO9Gw
	 xKaOo6zTA9k6CcJf98YVBXAsHMzVNOH0XIYeFUvZsUS27ZQjl3UWFHxfB2Vpk8T4igH69
	 ZbDWcudorWL+Syxvycb0QgUJfhG90UexPPgmlbsyzF5OHbYTmGIGrUHuLYkzse9lEgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073812;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HpadF0RTs5CCcRjHQOYvKgJVkHImzvEQqFZH4qJMXFk=;
	b=vzQVV/+FW4C9N2+a+IoBe/R49FSIh1DJEA8mXbPkEdzwWvO/wakYy/an2DkSzmn9r0bD
	 rPhxMdCX2s2c7et4sF9s5pOrKSutR9XXI1rm2YCO18JtSeeMYiXUqv7Uv81dPrVDEY/G2
	 h64B9Ed3251/Pkct41D3ggT8Q2VSuKmpm8xMnWn7GCZ/YV16cOsseJ/2ITB+euELwYYAa
	 EFW2/QUjGylKdM374RFFD8yyFgSx+EgQHiPuxuCVJUA6RejyS4gfls44lY/7mCdQebBUI
	 Mk2lukGja7zZgZDse29UCGJQ1/FPVG0B1xlacbSmuxSLZa8wB0AqM+SiWqSd9Yww9zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Zc9Cl4hd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g2elUVpF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 388D0606A32C
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:23:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 388D0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Zc9Cl4hd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g2elUVpF
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQDQP2032724
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:23:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=HpadF0RTs5C
	CcRjHQOYvKgJVkHImzvEQqFZH4qJMXFk=; b=Zc9Cl4hdOtHpK0WijcAHd/J1j1f
	cQbe1tZqIM/YoFvwjLSHFG4YhdT66KcgubXX0Qlhf1GhcAmeJHrMwltt9x1+xg/t
	kY68/i7cgKn8t5VIxeiYxJ6GjAG7GOTcEo45Hcl+XSEL78mBkzaql+wCA13pKePx
	PwelHXBx8HBwBRIvQzGahIl1h1rFl66yEav4Vf1MdJAwAXTlykmO2IdoPouy8IOR
	OnsiBe4moAZZf/PhRXoDH10FceTnx1Q4xVJ2kOJcZdyTGU4YIv51MlXlNTSE0LnG
	cFNhduH9xGl3sMZpCD1OGsVcre0IBhXh/B2Hg4nrgg7hRqvDDK2OaREac/A==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9enx0hk0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:23:31 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f32050e72so2363267785a.1
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 13:23:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796073810; x=1796678610; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HpadF0RTs5CCcRjHQOYvKgJVkHImzvEQqFZH4qJMXFk=;
        b=g2elUVpF4ipdjgOZ4NZkMLHOLAZyty+6YkeJI6rz6PmEE5tGZp9SojQ9iomCNNaXbn
         XseqKzsUY2WQ6e27Vvcn4f7ZsL3CRp+spqDJX9PUQ8glg6TZ9eLHEw8f6Rh7HaD2c/9i
         GgEyBwXonNCMxv7C9SempfjI4c/rzjK+A6PMieW1E4kqQiTFR6J2sCrqMPEY+whAjT4M
         TIDBHlEI+bB7TovGRkfJHCD/n6SU/G8tb4RPE5mGzyNCQfu7dVCidQjUwg2P2KfAm1Ct
         J5BEtEz0w8HGU4TakMGgeEyvwVfXoBbCBlTA0jnkD+OxEJXst9DWOjRaTQeBhrvtf4rb
         y7pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073810; x=1796678610;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HpadF0RTs5CCcRjHQOYvKgJVkHImzvEQqFZH4qJMXFk=;
        b=IPDJOjjb9aIJkAKqjWI7DsuDpqdg/ZPZzL1abjxpsz1uNj+R+jbIM7TB0HE4FeESFv
         CyVSE3gwobw8uMTW3iBKXDVE2oVQZHxGdg0Xfswp93f7KNdmMGsVNNPn00LVvHOkZ5hw
         SPfShiI+X9eXBXUjPeG92hgxblKNXhLYgw2ugvxV7FZ2fXulG75qKQJbnpTM++u8oHlV
         pY/YC6pzROcYWI75FVkKppzbaV34rRJ2/VFvBav4eYKmFgzWx/0GaLNgcpSQHLYWffTZ
         8XyUxzpHToDqMt7HLrVKQ0HQ0ol/PTuQxMJctIcCMCb0zWuIgbA3D45QA5fN0xtfzC+5
         lEjw==
X-Forwarded-Encrypted: i=1; AL+hErGnmFOMV1etQ0TfkuPRtNHJ9j5O3vqvHh0tZFytELzFs6aLqLCT3D3NiQG+2XsT+ynEBY3V6jEpif6y0g==@vger.kernel.org
X-Gm-Message-State: APuU4Z96WHgi8SkxxTcWG2Fxjb3ro7AdpAqGonPUwRKbGY/d8BZD1YyE
	b5ztgUX6Csjda3BL5vB1XJyPGFUBCFBoq26fYNHWgZfe8h+lqHrZhZDSQGYuCmfRimF3eWZiAPo
	Hy8dBPRN0LHuakzgEpVRBp2ip4mX+MqwLhxuxyabX3pbdzDCbtTz6P1MEdFVJPjKl/g==
X-Gm-Gg: AZFdTZe+jukbV7z1fQPnvmQwue+gSD4MMSSS7Cf7Jr9b16M3K4BRuglmYKdNx6fX24H
	sKo0daFmUzvkTe5HYnjgnBYhVUamijv6VGLc4DOG+Am9hRhLTlZXT0vDeyRSe6VKHMYc29dS2Cs
	1ItKx43DoFrQLDYdzOCInKM9EpyWrN5Ko0Ojko77O2cEZQvGW2E9STZHDFzj3juZAcHVEsiuLzn
	k0azZAOe+mCqat+TngcsPp4GEh5GP6TnZx93bFJEj/7NaWO9UBPaVUHtz9P/rDztmzoIVMTQSjC
	du1N+SoC/YmxbTb+LgLbRKTgmpSLnmawrnbaxKnyAcqMTtKwq0NPshLZxcDzP1mWBYicYvr5uDx
	lyai9Cpu9weyUlwjE8qk/k3YBs3P0oLCdiC+NHWJM/m3zXgDYMvifiNyb/20XT8GK
X-Received: by 2002:a05:620a:44c5:b0:949:a9b4:bd11 with SMTP id af79cd13be357-949bab4d986mr6351106985a.73.1796073810240;
        Mon, 30 Nov 2026 13:23:30 -0800 (PST)
X-Received: by 2002:a05:620a:44c5:b0:949:a9b4:bd11 with SMTP id af79cd13be357-949bab4d986mr6351097685a.73.1796073809313;
        Mon, 30 Nov 2026 13:23:29 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm792580515e9.0.2026.11.30.13.23.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:23:28 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Ravi Hothi <quic_rhothi@quicinc.com>, Jaroslav Kysela <perex@perex.cz>,
        Liam Girdwood <lgirdwood@gmail.com>, Takashi Iwai <tiwai@suse.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@linaro.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Subject: [PATCH v3 11/24] ASoC: qcom: q6apm-dai: add S32_LE format support
Date: Mon, 30 Nov 2026 21:22:45 +0000
Message-ID: <20261130212258.7376-12-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Lv0HWXdc c=1 sm=1 tr=0 ts=6b0de953 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=0GeEMZVGUYcv1euD6hYA:9 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: l17inTSbJ1yaMo-hzToZjsjj5Td3IYxw
X-Proofpoint-GUID: l17inTSbJ1yaMo-hzToZjsjj5Td3IYxw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfXwYzERLbCrmEz
 N8OMiJRYp5xyh63Dzn9BMQMRIWKGSIrm69B3KwKVyCKwZNSSgcrzq6kdHHLUYCKwADwDogm8zfm
 Qeanjkdpv1h08TxyIWZfJJNwWjBRsVs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX08SgqGYS+kLW
 eZEu6dwMkPnakqykDXPvXkbleJo3/Uc8nzVud2sbg/qJGLxnx59szL0LstvrS+BKeK+5iCGfz6f
 kb/eKuEDqg3hjghDLCEBoVa7y4oKg3suuuT1XydmIkUhxTZ/+v08FFiDOMHswdQfKT5/Uo1btaZ
 T2lGyLj/HpuWRV2UbcLPoGMxOjZWZWQ4A4QO0XvB6xR5NDfVfVIw3cZ1dI5k7G2vKyZ5mZkJcrq
 9QtGD7SSJlbU093Tx4MRm7t3nKq8WqLBfmqBq1rpUhHupbcmmCtShoechgJnK7hS5KSqVoONwzO
 lP1gxBg+FK9UyQ/mSZKgei1z503kJztLEiT4+W6N4MoYUXQ72qE2m4G3TFuSOjDDS3Xt8XsDr7Q
 Iwx3M5jEZHHYlhiAa43Z1zHXV5W8uvd2QJB/9A8yXqoFzmURkuoQKWHO069+J8rwRBQvMFbsFk6
 9SZ2IrVCunmzeEw5t7A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 bulkscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300086

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

The speaker protection VI capture carries one 32-bit V/I word per
speaker. Add S32_LE to the q6apm-dai formats so it is not converted.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/q6apm-dai.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/q6apm-dai.c b/sound/soc/qcom/qdsp6/q6apm-dai.c
index 362f30679020..09d10b005e64 100644
--- a/sound/soc/qcom/qdsp6/q6apm-dai.c
+++ b/sound/soc/qcom/qdsp6/q6apm-dai.c
@@ -204,7 +204,8 @@ static const struct snd_pcm_hardware q6apm_dai_hardware_capture = {
 				 SNDRV_PCM_INFO_PAUSE | SNDRV_PCM_INFO_RESUME |
 				 SNDRV_PCM_INFO_NO_REWINDS | SNDRV_PCM_INFO_SYNC_APPLPTR |
 				 SNDRV_PCM_INFO_BATCH),
-	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE),
+	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE |
+				 SNDRV_PCM_FMTBIT_S32_LE),
 	.rates =                SNDRV_PCM_RATE_8000_48000,
 	.rate_min =             8000,
 	.rate_max =             48000,
@@ -224,7 +225,8 @@ static const struct snd_pcm_hardware q6apm_dai_hardware_playback = {
 				 SNDRV_PCM_INFO_PAUSE | SNDRV_PCM_INFO_RESUME |
 				 SNDRV_PCM_INFO_NO_REWINDS | SNDRV_PCM_INFO_SYNC_APPLPTR |
 				 SNDRV_PCM_INFO_BATCH),
-	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE),
+	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE |
+				 SNDRV_PCM_FMTBIT_S32_LE),
 	.rates =                SNDRV_PCM_RATE_8000_192000,
 	.rate_min =             8000,
 	.rate_max =             192000,
@@ -780,6 +782,9 @@ static int q6apm_dai_hw_params(struct snd_soc_component *component,
 	case SNDRV_PCM_FORMAT_S24_LE:
 		prtd->bits_per_sample = 24;
 		break;
+	case SNDRV_PCM_FORMAT_S32_LE:
+		prtd->bits_per_sample = 32;
+		break;
 	default:
 		return -EINVAL;
 	}
-- 
2.53.0

