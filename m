Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408258;
	b=WiQQTWSP9Qdbi5tmvwWzDtD/joqrARZbCVNov3/CbhQ3flOnfTieWS0uOJXT2FGu8Ain
	 qmUsxv2hDMiestUthMEI9XHi99ktNodrtRB5tQ3RnWaxGieeV4hfDT9g+TaTFh0q5j6ca
	 xw6/dSAdEs55ZPt5savylCstpbiDm1BuVMyYlSRKUn9lrBB0+ox1SZDj15ZqZUnFLB+hm
	 8BYyyKzduoPNlckCfKLwAlYrNcIyhT9AbUDql7c7u+409u6o7y6LxgqjpzceCBDgDFMvD
	 VZ4UNvd/GG3cO/PvnYzjoqREMDEN4GZBgRaTqXFb3Hiol6G6VGkS38wIRE40x22OuuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408258;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kK98elWqHh3MiK689DXfrecs/oeOKrhwvn+cl+/wcRQ=;
	b=QTsK+HjbD94hY0iIhGOu3EOodPxa42QT4yKVzw3p7iHn8FM/iKOhCsCfSgZfnfLj9OhH
	 wj3dQMlGhhXZuiic2e8vm0F6csgzOiMaZ1vAdYOzdg/FHJ/Zkyed7GxWLOKmRDJ+prqUK
	 IPY2yF6fyEHeI2K/zkk34e3vVFpaRyYb8ZgrwEsIfmDgy7i+/jj88r3PQtRozysoBP3Cs
	 5y2idg8hjxhKga4GvGWBsvJSoMeN1PACu5OO+mdzBaybv43LixuFwv1GfeAREJaWuOfuC
	 rVoHaYFClYlccepomo2iPTVFU8x6q7stIvubbxxaijFXSUtfKqx2dn7gINKB77l4Yiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Or4k00Xm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d+de1uSp;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7B7F60A263D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 08:04:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7B7F60A263D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Or4k00Xm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d+de1uSp
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7bD8M2939488
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 08:04:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=kK98elWqHh3
	MiK689DXfrecs/oeOKrhwvn+cl+/wcRQ=; b=Or4k00XmNE7eAIBTKi8cFOMWQo9
	o+jKhef+SBHP4NRupuzOawPFJDowEdv/QgaEEcZNyDZxThOMH7gCiBSKcbhyoVx1
	Wfbi04Nwq9NMVcz7Jjp2kZBs6mb8KwH8IfawwXxKy1tt3aQ7Ikmsqy/GhrP7dqi6
	d+STyWzlvsydAO8yxRAHMvjsbTuV04U5GhPQ05QsuiRo9zJtnJRll/gnH8bMOORQ
	/g+YB6KAybZRVGVGQSP1pkVOGfsTGiwe8eJDLsheRdtxTd5u1y3GJ7gR/qD5ydzo
	2tMSig1HNeEgjUgUfIlD3CilJ/PZS2vsG2fgtXbddN72NVUZ1xAVXXNYcwA==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f2r0n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 08:04:16 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7db3623d63cso278742137.1
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 00:04:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408256; x=1798013056; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kK98elWqHh3MiK689DXfrecs/oeOKrhwvn+cl+/wcRQ=;
        b=d+de1uSpszWgI2EHk75muYheL8dkylTuqbUldq94cBq4WfZ6wB+nnG3PMhBCwjoxJ8
         9IRMs/2+MGe9zD5+0x8LW8cXdlD0ccCj7qNbNYmZmMwyWOa86+UzuTZrnt03vFT5p1tu
         o/TZE58ubGoEs8b5ZHjHyJ8+MlBTD32Nhu9TOSuLz3p4NQ9Emq4fTcQI/8QGNIplfRjP
         zqtpNEz+xvSp7go48rGH7IUbfB2kUdSpQHDsjQTthZBUXqFjrwnIWG143y7evCOTXeUu
         1PCbKen/oCLyKOwaWBaTBjtKyyd5MHrWoVyyzuHWc8hZ/acMaW/GvglatMBLGA9SUo5W
         juqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408256; x=1798013056;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kK98elWqHh3MiK689DXfrecs/oeOKrhwvn+cl+/wcRQ=;
        b=GdvWtbfReFasEg9D/mwVobAAqdCpmzwjcGWOiU8LZ0vvvh6qgS3+cqScHxxHZitCUR
         pQcb+QD4hV6vyyR4IcWQoa4H1QqvFCYEH/DUrFmVC6yGx815eORj5u1agfOhhWYCMvJz
         /882mdlkn9tGrwdfOUgdSKgaDh+Si7U0N/lB8RQQgGIghHLxKxKydNaSoJPHI/jwWwzZ
         Nk4BHGr1QG6xE5Y2uCRZPN5BTKrxkQ7FLNO1ilvMyAv95BPOMzyRUS4KR0fiTq/LPiIm
         dXfjteRfZZWRjKxlG2CuYsbH3qdeOEJxmJ99uK9VpjzviDw4xTJHY8b6C6mZwi9nzH7V
         0T4g==
X-Forwarded-Encrypted: i=1; AL+hErH9xhIo3swh5Pe3VOr7pKFDVKWFpUzU/C9ehmfp+BKf4H+e4Maucd/ANANGw5h4QaKdByfwWkkW9Yrlbg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGU7HL4XS5+NOnjyJtD7/EdNoIK8MHXeqOyKUKD07MhDyWz7f61
	5kEoDsGeZxfw8NgWt5xruGE4QMV82xHGOhPXOolIe4Thzx58kBrYjB0gqPyTAH26ZVX1eoomNIW
	vqq90C4Xx7FCf5U09wNg36dm8QD8IubCLrZYp8CAzI+I1YXKv6ayeg8mVS+7Ve+oy1g==
X-Gm-Gg: AZFdTZcVH+mBbM1hB5w7cXTB72hd6iC+OLZvZDHRubxPGUYmoNcASLbyIix3B5DwpKD
	Ps3IXqTqU6immSl4CCpnMB4Q8DyKZ6RB43+wyUC8VK+GCtitHRAgMRBRT/UNse+er3ce2l3ie8r
	CR4hwaJcFTW0flbrR9VALPiYbPBvLnXkK7wxq5SJoqAuphXK6x2d8UOX2k4K11fNH33hUftCNL2
	cGOViZtemaT+3KeLHKOJWPV55i3wDOiVNIJVGgU92Y6QjKn98UFw1jQojtyEDmze15quhTf/4UJ
	OFKHjCRW8pLAJjGinrGSvXOf8eG/zad0t+3lqo9m5zkhzUkrIlQ/WKF46qsQpXVZuHH173GR+aC
	4Nu12+8GWPwthSsHKiH7kLKDVmSRuP+XsLiL9dqXF+241IRviNfynxWMKLIwEj+Z5VVW89jNWVy
	s=
X-Received: by 2002:a05:6102:510b:b0:7c3:472d:be6b with SMTP id ada2fe7eead31-7dbd04da1dbmr846952137.33.1797408255841;
        Wed, 16 Dec 2026 00:04:15 -0800 (PST)
X-Received: by 2002:a05:6102:510b:b0:7c3:472d:be6b with SMTP id ada2fe7eead31-7dbd04da1dbmr846942137.33.1797408255356;
        Wed, 16 Dec 2026 00:04:15 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.04.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:04:14 -0800 (PST)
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
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v6 21/25] ASoC: qcom: x1e80100: carry WSA VI feedback on the WSA Playback BE link
Date: Wed, 16 Dec 2026 08:03:19 +0000
Message-ID: <20261216080323.19893-22-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: O72MFu9IlKcMIi_Vji5Z10sCl-n3zMJV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX/yPIKSg982T/
 6D7L8J1bxIuPmur4++A7Vp/155+48K8kXXI+0XG6o/f3CHCxU2XyYRgaw0pJwwCrN9hmO4FgsJr
 I382PJK+dp4l63xrbplyFWaECiTat5wMroi26Vf41ug8H1glubD5THlZrEl+qAT8+clRphNu3OC
 MqBKnAlmbVKalMt3B9W7I/4cC0l7FZ7PQ7cMp5+3hfkWgm2cTFPXI/vnF+N6F4rjfo/CY36ntoR
 pvTlC4z8Jbygd6WebBUAlWsDXK2/zaeDb30V7lpprFcV3HSsfCj9BwllxnuFNCgrX2dws/rpkyl
 pp5UrBWhpCiV0qcJgpxKxJv9y5NviTCTAVcjt5Wc8ISngvOQ6/+fIkHPipbu7z45FBFp0+8XN+2
 7ClaZSzMdn3QxmZauujzhK0xpptve4V+xCU5RgUF4zXVox4mrgmd5JP9YeftHYfQZKtL4kVVVRy
 8ERLxIqgt9wQLVNDCLQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX9mK4cAAZtoh9
 SPrmCGJG6wZtmWoCEetosm4PwXSegTxrqMs6s7wpIKJua/9A76ORC7JyYaVgZndpk0ppQ4z6m5p
 DZJ1rc9z9siVEaSZma0W3o1K7kNk04c=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b224600 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=XkUP1P5AsvUOVAuvPJUA:9 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-GUID: O72MFu9IlKcMIi_Vji5Z10sCl-n3zMJV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031

Speaker protection needs the WSA V/I sense capture running whenever the
speakers play.

Set multi_direction_codecs on the WSA Playback link so it can carry the
VI codec DAIs, with a params fixup for their 8 kHz, 32-bit format. The
core's capture stream events for such links power the VI widgets.
Nothing changes until the DT adds the VI DAIs to the link.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/x1e80100.c | 50 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)

diff --git a/sound/soc/qcom/x1e80100.c b/sound/soc/qcom/x1e80100.c
index 4fe86ec062c4..582136b39fef 100644
--- a/sound/soc/qcom/x1e80100.c
+++ b/sound/soc/qcom/x1e80100.c
@@ -7,6 +7,7 @@
 #include <linux/soundwire/sdw.h>
 #include <linux/spinlock.h>
 #include <sound/pcm.h>
+#include <sound/pcm_params.h>
 #include <sound/jack.h>
 #include <sound/soc.h>
 #include <sound/soc-dapm.h>
@@ -223,6 +224,28 @@ static void x1e80100_snd_exit(struct snd_soc_pcm_runtime *rtd)
 	data->jack_setup = false;
 }
 
+/* VI codec DAIs on the WSA playback link run at 8 kHz, 2 ch, S32_LE */
+static int x1e80100_wsa_vi_params_fixup(struct snd_soc_pcm_runtime *rtd,
+					struct snd_pcm_hw_params *params,
+					int stream)
+{
+	struct snd_interval *rate =
+		hw_param_interval(params, SNDRV_PCM_HW_PARAM_RATE);
+	struct snd_interval *channels =
+		hw_param_interval(params, SNDRV_PCM_HW_PARAM_CHANNELS);
+	struct snd_mask *fmt =
+		hw_param_mask(params, SNDRV_PCM_HW_PARAM_FORMAT);
+
+	if (stream != SNDRV_PCM_STREAM_CAPTURE)
+		return 0;
+
+	rate->min = rate->max = 8000;
+	channels->min = channels->max = 2;
+	snd_mask_none(fmt);
+	snd_mask_set_format(fmt, SNDRV_PCM_FORMAT_S32_LE);
+	return 0;
+}
+
 static int x1e80100_be_hw_params_fixup(struct snd_soc_pcm_runtime *rtd,
 				     struct snd_pcm_hw_params *params)
 {
@@ -374,6 +397,20 @@ static int x1e80100_late_probe(struct snd_soc_card *card)
 	return 0;
 }
 
+/* True if any codec DAI on this link has a capture stream (i.e. VI feedback). */
+static bool x1e80100_link_has_vi_codec(struct snd_soc_dai_link *link)
+{
+	int i;
+
+	for (i = 0; i < link->num_codecs; i++) {
+		const char *name = link->codecs[i].dai_name;
+
+		if (name && !strcmp(name, "VI"))
+			return true;
+	}
+	return false;
+}
+
 static void x1e80100_add_be_ops(struct snd_soc_card *card)
 {
 	struct snd_soc_dai_link *link;
@@ -386,6 +423,19 @@ static void x1e80100_add_be_ops(struct snd_soc_card *card)
 			link->be_hw_params_fixup = x1e80100_be_hw_params_fixup;
 			link->ops = &x1e80100_be_ops;
 		}
+
+		/*
+		 * WSA and WSA2 playback links also carry the VI codec DAIs
+		 * when DT wires them in. Only advertise multi_direction_codecs
+		 * then, so stock setups without VI feedback do not pay the
+		 * extra TX startup/prepare path.
+		 */
+		if ((link->id == WSA_CODEC_DMA_RX_0 || link->id == WSA_CODEC_DMA_RX_1) &&
+		    x1e80100_link_has_vi_codec(link)) {
+			link->multi_direction_codecs = 1;
+			link->multi_direction_params_fixup =
+				x1e80100_wsa_vi_params_fixup;
+		}
 	}
 }
 
-- 
2.53.0

