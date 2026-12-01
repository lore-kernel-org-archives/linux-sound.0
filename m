Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129304;
	b=i0uFrRSQThZkju3O3sSLq7ncg8/wQp9vaTzsA+TwAUOq929MR5R1B1EJfIX2BdyJGTwv
	 JoRA3jKwiqFn8oKU71pGPaV9jfCTX1rFoaYeQDRzSrqAJab320fnw/GMmKaD2yfBE+cLK
	 oeZ25MHqE+WqYE8WeKVuhxgukDTsX0wRIKKwtp6I6kq430vCS6xCxS0a1vj9nHNEV4orl
	 Y1dsrw2e0tsdiypidDGKg/G/2VQM8zCIKSHGPDAVZd0DxN+0FBppsDZJ70y5y2iTjXry5
	 fHOG/X4+95HC+xH3tWUFs2Gl3bqMbSu9xR/MDs7lcemlnqLiE+FSS8kChfsDpfqSjVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129304;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1jczA2gdxIlRxOZA64AsqdOa6OkN4wEosPPHptQyeyg=;
	b=45SWYfiNsePePK33s2P8CS8GyxnZVQzvUpnT0aQe4SfACW9yqgrBID5NET5dZSFHwgGv
	 YA8EPLDtgB0yiVdItTKxeKao1XsBsniZXRHQ6WYnVnd+ZsYPwCdAVo8mm/DTodLnKaAIB
	 ge/tmzuTEG3QM5BrRjjiMobX8QquAEUrQywIwJ+7a03Y/R5+Q+Vk9aREYFEeCsnjJyJpd
	 tObfv6/+rgR59l5StU0sL/5rn/mieLysMzzJXiTAgOPCIt35qnKwwgFu/qGRZTxUGW57Q
	 RV719ggL6VVr6/KbDjBR+3DD8SYEYjBqtagOt5rpEbvvDmPURE+28S5F2ZqklY8mmMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f48Gyphl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hzP07qmE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E8EB60A383C
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 12:48:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E8EB60A383C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f48Gyphl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hzP07qmE
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQfZd1379257
	for <linux-sound@vger.kernel.org>; Tue, 1 Dec 2026 12:48:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=1jczA2gdxIl
	RxOZA64AsqdOa6OkN4wEosPPHptQyeyg=; b=f48GyphlVleb4YDhUgijwaWYIiG
	fHzEZAcFoqzaARIwoNyVW/vOKl1K74LYrdAeQQyPW4ajXoSx1F1I2B5PCV5rfdrJ
	7RWFxq50wD0yzmX4kxo8KhKRXz8vKbszmRvgn7CMC0DHU49Nt9LbjzJ7igWkEWth
	tniLdiIYKJYpz+pwkULR4233nmImH2rj0+D2eYDSwM1rZlPjSVq5DiMmNxPotjpC
	tYktYkZQnWT9Dq1xZZrwSvYrp3JCOtAhTEUJELLnxvP7rolMS93R9ZII9g9wdy1y
	aNY9mPwC0GBmrIauEmIenwIFTc+d/pqswnEedbrbX4e2iQlpOdurHvrx3uw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbkbk4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 12:48:23 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93909014c85so334850785a.0
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 04:48:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129303; x=1796734103; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1jczA2gdxIlRxOZA64AsqdOa6OkN4wEosPPHptQyeyg=;
        b=hzP07qmEA4hSJ5cKBmHYdanvyBYzjU+7qlGO/Zn8QJtB2JZ/2idumaSfiS7NTUUqQ0
         k2GPCaNPCYHu7yHtl2D3RE8JBjetrJ493LYYuV6ysNsSLcfmjH7k9NcMbvQisPh6CDre
         mqU4/KnBoB42N8MgcNOV5rHJr8nJgI5o9SO7SODgSoDm4jnWA26U7TopxvTeZCfGBA9m
         IEMgAxv+nSpgfWgIsCmQVW/TzQ335qlXFXHsn7MjEpToND29QcP4Uvk/Nh9qkh+/JveM
         m/BWZr+HoWNUXhIDcdRpQGgqDsGCcTjoIzvFOPDNkKoKOAmV2DeM32/0qBkrvWY/PMeW
         jZLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129303; x=1796734103;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1jczA2gdxIlRxOZA64AsqdOa6OkN4wEosPPHptQyeyg=;
        b=rtEUnt5EZ8TucOeo5YK1sZoq8C7rIPVjN0Riq5JSePI/ipMJURPNLdQWWK/y0h6yhR
         uMbfb8wcHr6SAZJhWDhBfNyjrm0DCwYG5m/QwDEDDhfA+8ze4fiEneO5c4koGA+2/cM4
         IiQvKBsAzQ3wWZ5xqUaSif7o9B8JbiB5pa3VIXstfTCM2x8ociVEyuTWueWwmjdn3B5w
         +RBxZWxfjNlGvFo/doig2nEXZ4oSTGMcBc4MD9q3WljFQajv8TT08OpFNWYGbZXWa1Pp
         JPGi2bbgQBPwXMHT4GgFJ1+dUHHdLFRO9WbeWiXH8z0q5bwwh7hh0EQmW74Pm/AKUJMe
         b9mg==
X-Forwarded-Encrypted: i=1; AL+hErE6wK+lQqXJp7YDb4vB+cA9d8UUOu8/PoXc3yrFLMZWchJY1osEKrYoHrbL/EFTKvzCSVm1zyWShTsKhA==@vger.kernel.org
X-Gm-Message-State: APuU4Z875YVWG1e2ADpI4hBgQCgS3X84x0WsQx8zMDo2mdUD7zAAZAY0
	ku66CC5b1Ymm8iAmyPwIbwRLLp8FfHOiOT+BRPjJo269RKpu8b7NQpHwGCfm29J3jXYzEGVFIuh
	1Lk43RCxerZlI52I+wrpI3mG6WtZg1h4Cek8abLpeTvRHfKj3yCZE6VHhqv/XGfwRpw==
X-Gm-Gg: AZFdTZdEunVwOVciheHd/99o+F88n97DVGdTzJ5nEZ/7Gx45Zr3d0e4hG8GOcEFQpn1
	f8gC7LXStBt929UKRGY85tOkk2+R9STiw1xK9Ryvu4MpegZO1h3fDDwyjLJx3yZRGMzsH++Ht60
	fCGgy06TyqQ3Cd5LHxuJG5qSH2e7h5SmsE0uV/zX2KQYtEt+s0khBL5Km4cFJLb/nTpO6+/XXJ6
	TfelpV3JVk3bg7a6DOawhLvZ4722xG3cUQ8lmTi5twTdhnmWkj2iZN/QCeB50lnc/NcfXdl9TuP
	yCy4LOOHEsjMYWXPg8L0F3VtQZq8zkH6/zTGFGZeDaoW2hSkpZKC/fUvvV9JHIo5Ql5SdQSWP1W
	Ri+2ELbdR7sazXoUNerHCjSHIrUGDW61uhmGmtnwgkfC4xv3voaCoSFbgOQmwYwYI
X-Received: by 2002:a05:620a:1713:b0:948:e2fc:177a with SMTP id af79cd13be357-949baa0d7a2mr6674978285a.60.1796129302739;
        Tue, 01 Dec 2026 04:48:22 -0800 (PST)
X-Received: by 2002:a05:620a:1713:b0:948:e2fc:177a with SMTP id af79cd13be357-949baa0d7a2mr6674974285a.60.1796129302318;
        Tue, 01 Dec 2026 04:48:22 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:21 -0800 (PST)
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
        Shuah Khan <skhan@linuxfoundation.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v4 11/24] ASoC: qcom: q6apm-dai: add S32_LE format support
Date: Tue,  1 Dec 2026 12:47:40 +0000
Message-ID: <20261201124753.196748-12-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0ec217 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=0GeEMZVGUYcv1euD6hYA:9 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX9VwEHvOeKYLA
 dqBtQtgUBkdEAzdtR7yFZZajaO2aRhdIaSNdco9hdwAjDh8Ao66wI8tG4j56e9ymxXzRzUKEGif
 wI4v2W7oSkZvgg//4O7SiueLOUSJ1Q8=
X-Proofpoint-GUID: EZLScxrCzNl-Fux0jHUl9R4ivi6UfCDB
X-Proofpoint-ORIG-GUID: EZLScxrCzNl-Fux0jHUl9R4ivi6UfCDB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX6rcA3U3OqUJ+
 WNOeb8R6GvYu/l7TEYpdttaiJ2z3q7y3f46NOIBdtNoWQfovlpyq4K8rvgAp5/Wj955w/NVc34I
 /3MrP4YZlzGyQnCsMLLPF2Ug2zikyvX2zJGdCl6x5PjKhyblpvn9niVZV4TOmD0tpv4GpFPyG3f
 s9ECAIs04Dmnb/930WXRQJSaHM8PWIH0ZCXTLhbu6SP/+JyPSCATBKpqJW0zmxZCg7oB79elJlI
 xKO8UTSQGcpMI7ixlAj9nlCfCeo4oTyEzWu/HW695fbxXM2Ue9KLJX+XnKA+2fx47MxNEPku3bq
 p6HSLCpW9DrLdf9LxuPUA37T+ywqRl0PfDuDmRE2myuydBvtB+xNbMANZdkO2kLlPA+n5A5E9O/
 c+SQfUuYR2DCqMPnywTGwCI+VgxjcwYqd8DIFnQshkIPtiVBUYhsd8oX56j7eD9nBpOkpuXRU49
 PeYMrYIvnWbSmA2D7vQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010050

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

The speaker protection VI capture carries one 32-bit V/I word per
speaker. Add S32_LE to the q6apm-dai formats so it is not converted.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/q6apm-dai.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/q6apm-dai.c b/sound/soc/qcom/qdsp6/q6apm-dai.c
index 3d667d7c612e..f7ac0b455b2d 100644
--- a/sound/soc/qcom/qdsp6/q6apm-dai.c
+++ b/sound/soc/qcom/qdsp6/q6apm-dai.c
@@ -205,7 +205,8 @@ static const struct snd_pcm_hardware q6apm_dai_hardware_capture = {
 				 SNDRV_PCM_INFO_PAUSE | SNDRV_PCM_INFO_RESUME |
 				 SNDRV_PCM_INFO_NO_REWINDS | SNDRV_PCM_INFO_SYNC_APPLPTR |
 				 SNDRV_PCM_INFO_BATCH),
-	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE),
+	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE |
+				 SNDRV_PCM_FMTBIT_S32_LE),
 	.rates =                SNDRV_PCM_RATE_8000_48000,
 	.rate_min =             8000,
 	.rate_max =             48000,
@@ -225,7 +226,8 @@ static const struct snd_pcm_hardware q6apm_dai_hardware_playback = {
 				 SNDRV_PCM_INFO_PAUSE | SNDRV_PCM_INFO_RESUME |
 				 SNDRV_PCM_INFO_NO_REWINDS | SNDRV_PCM_INFO_SYNC_APPLPTR |
 				 SNDRV_PCM_INFO_BATCH),
-	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE),
+	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE |
+				 SNDRV_PCM_FMTBIT_S32_LE),
 	.rates =                SNDRV_PCM_RATE_8000_192000,
 	.rate_min =             8000,
 	.rate_max =             192000,
@@ -784,6 +786,9 @@ static int q6apm_dai_hw_params(struct snd_soc_component *component,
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

