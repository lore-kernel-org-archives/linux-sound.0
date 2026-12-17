Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524979;
	b=Px5BGfEdADmnXY+ndaCcg/QSsU/oozpXPsfCCuy+oZ3o1vXvkQTOgDj8KTuabF5Sj6GF
	 YihqRFRUiEqZbNKbVcbcX3GbgChcZ0y/yPVEA4RG7uQqqF06ytAdIy5Vo3UUdIT0rPbgK
	 rwYONYai95vgiH2GGl29PZs24U4pXSkGBsjrLGc8So9zSWgFM18z/kIGJteI3A/XX6pLY
	 ilF+40F7drS2wnLVIhTRVbL0A2ELUmozOfKkyEDDEEGIohYpbBbXbyXxzDWXwc/JzMGAX
	 tRJHnKty8foMHaG/HMropv3HZunsbvJCReujl/szEBx4InYHG3Z74XS+X3wkQnO1n2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524979;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/FLeeVsz/3Q4kCnpZ+Gxw32XTqizd1GBZmjOF7AeEiU=;
	b=g+dPgLYfejVQ7/dwRwJ91rz3POD2lvw2vrwYKbqpvOsO5QSW9/jit8/fmWGHaEpf2Kgy
	 iRqOSNM+hkbo3DOO/DuFrjuwXkzxtJi9HBs5VERaZEKMdpT0gnFn+a6o9jIefp/+8/gdd
	 8DA9euK4bVQnTgKZLBqWBrE/hD8c7nY5+DZKI0EBaIZMcKQCWUNGA2pXBg0WPjAs1uwH6
	 BZGU+GoLV3+lMaRVJ+/m1lOMR54MpE7YVWVqvEGBhtTFP58RMUvTpt2KGOepEJXAPFhnv
	 jKX2YWiTFPTjfm9kd+KxsY1RCAMvYNLs2XN+FSMTAHGqpWDGryDzmEvWFi0vcMuhijg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Nfl8UnJW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BKKCEo5a;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A9F6606A329
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 16:29:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A9F6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Nfl8UnJW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BKKCEo5a
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHFcibg463743
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 16:29:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=/FLeeVsz/3Q4kCnpZ+Gxw32XTqizd1GBZmj
	OF7AeEiU=; b=Nfl8UnJWNult/oqUZmVErxIFF+8CMT3mffn2m0+XY2Jwhr9kABF
	6TPHGt/CIAaG6LGf+QcWLd4ZpAudkYDOsBgAAtPTirroNztsQnwq4Aw6OSpyIgUr
	ojn05ytparaVNoi7yjWZMFyt/6Kcko8alTT4Bh8ySq4V6rb3howtrd5XxPvpdRIv
	yeqlr4vJr1/cc4beBxj5ZexSpvwwDRNqUt8PLW69YSboZ/Y+5CXE7mGuYyrtpRRi
	Bj/HxwBv9nBpbDnDkSQnClQp8jP+8BLQpdjzCMO+2bp/hJgmCGtDERat6XTgfCPc
	LrifrJORkoCr2NZFDVefr85TEhVw8N6U8tA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdce9k8j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 16:29:37 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b41b099809so755838a91.1
        for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 08:29:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797524976; x=1798129776; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/FLeeVsz/3Q4kCnpZ+Gxw32XTqizd1GBZmjOF7AeEiU=;
        b=BKKCEo5aO21Wkc54krRILkoOMSgBvBM/0h5hJkIbYqvsdhYOeGtNUx1eUjXP6aj6Y7
         48Qqq/IHZch88NHwUx8fsBvSAFMRs5/w93Ip8oZMdDyvsIsCzQWXtBXX5W/jRDUE8u4k
         E+3wXtJ+q2hVFMNtWJmxblzONDcVEN/YZPDbq+RrlO+2F/5HCSj1ZEqp7GkRSONAfUnG
         73p2MEn3ppkXwvooR6bC/f5QbsfzjU7D0wZJY7tXz5ONUpzLBcJovkoV+lz+7h7pCyx+
         i1XBUNwHwshfsgsPCPfm+jQEG7TPNAgOEA+oUNIJQ6K8mxqw6AEGs3jkBa/Q2K0dju9a
         y1HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797524976; x=1798129776;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/FLeeVsz/3Q4kCnpZ+Gxw32XTqizd1GBZmjOF7AeEiU=;
        b=OSJtNi5W6pqZaOw081s9iOPf4pPPNBTlum6lJ+JVRI1oEQeMw8GlNxOHcSdEU16mys
         ER2Bm/0N0rR9n/LBxPEoGkRc88efDk+Mw5/yBXRyK6n3rDJsi954FkCvPyC4Fi4d/fxM
         ZZt9396SAShzN1Ht0MaCzD79tRrM2pRo+poGed8ZsexfxYaygoagOe2Rme6NUHAqTr5t
         u0Iq/LerG/G0LZvP0z4ShgtlnnwC4ZKHi5Ww3shcLMVCm1hEtZGmmXmwStT7tHS/W9OY
         3Wd+533fVqs5k7inFYKmql+L3k1VFQynTFgpSvs+hjbatVp56DL+jZy4DsVThQd/aHSq
         FLJA==
X-Gm-Message-State: AB4q+uFGrG7gV0Eev2Bw3D5s0hEnlHMehQyj0YEnf2W4Aus3VjfZ3wiA
	Duk098O0oe7KlL0iDMdpfS3fQj1YNJyij1RhUjMAhd+/onUwwF+Mun4tnx4K4dumiEzRawGwiJn
	XJUBfbLHObMet/QHr5Hef4weTJe8c83GZZGGUsGYKdb3510MokPGil0A944ErBLxwmg==
X-Gm-Gg: AZFdTZc8DCJNh1pttgBauekbOrMQ2b52cHu/k13KPVg8YNa3tK8IcxbYjVCDa8Hxu94
	D5I/0T0/3+kvCcfZxcpSCbg+ispe8iHZOPCMG1hIDFY0SGzKc2JBQeCy/uBU8nDB/SDKjtTQbc0
	4K2PI+CROUtVG3fvjr3karmrQicpBqpM7u+eSmKDN+SA8+B+aNffj29pGbn7G4uQS7/hUUDlKsX
	I3Tu6sX9VTv3xwIvat9t5YTZjHIMzFLcgSVKlwlTJtMiJCyrySuXDiQet+Z3By6Dr/uSP14/y//
	F+TZFXXaG/vcClNDbm3WtfbZ6E4TE9i1Uu2TSyaaoJmyswm4tyxmZYSQ+bKSLrenhW7297II3nN
	Z6oGrA7h8AEj1zCfSSYN6lVOQHktliCFIzAinlXo6pW4N2RwVmeLJUHCg7cMDLsXK9f6+BRvloB
	alSbqIQ5RgSRuHn9HQq4vA
X-Received: by 2002:a17:90b:51c3:b0:3b9:5b16:8e00 with SMTP id 98e67ed59e1d1-3b96f59a88emr1958204a91.3.1797524975969;
        Thu, 17 Dec 2026 08:29:35 -0800 (PST)
X-Received: by 2002:a17:90b:51c3:b0:3b9:5b16:8e00 with SMTP id 98e67ed59e1d1-3b96f59a88emr1958171a91.3.1797524975294;
        Thu, 17 Dec 2026 08:29:35 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cf900esm79300705ad.69.2026.12.17.08.29.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:29:34 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org
Subject: [PATCH] ASoC: qcom: Set up SoundWire and jack on DSP-less QAIF links
Date: Thu, 17 Dec 2026 21:58:58 +0530
Message-Id: <20261217162858.3227700-1-mohammad.rafi.shaik@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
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
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b240df1 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=UxeZmKxoyaqJkLHwKdMA:9 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: AqW-GUbnQ6kDXRrySOwNsuH2Zl_tRKzv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfX/1bGybbIPuS4
 YaOYaPLHHIZLw/p+yb+mqL1d0VEGaZiFO0fa6UGHQ/FCy2w41hKIPkJHy6DXQ+pq2DbzLEFPnu1
 TBt/foc5+7t55KIUO/FSZ/lk9CbY0q8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfX/Gy9NyWs7Nzn
 nVxFXCqTPS41Bf5pYrpqY1s9jH+TrSrJX+iMJwvqyXc9caMuvM7Kf+tNrhmTeFI/ARujScyASKt
 V2+L9SNGjhoMgHuuwRfbQWIq4yC3xhWnZgZTBFbOdgK3FMBi8toOrOlNy/vp3G7KK3Phxhj7uEU
 ShKsPt44H/nvC/sL+S4Gl99racsnI7XNWHXRvacMAr6Gyoa9wLpE9FizfqEzNjC371Nq50Ql9I/
 72OVYCIgfDV7pc10XZUNkva3HfHgkO4d0EYPZDiCy5vKusqzVc3cRpHfg9utUU7N7KVyGbcAKUU
 Lr73Rj5D24NBHwfJjo6ed7UEge0H6M7ju0oBDB44KZUBrq/q6DL5F8kwFAh5+ybEotHhSMB4Khl
 zBwvijZqhbHI1E8sQE7zMht/nWI6BsbZpaGROjKhe0eLlCG3SS4JzmlMhsbm0dMjzeCTnWU+yzb
 M8QRghJrsgIGDlatcGA==
X-Proofpoint-GUID: AqW-GUbnQ6kDXRrySOwNsuH2Zl_tRKzv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1015 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170065

Boards that do not route audio through the DSP describe their DAI links
as plain CPU <-> codec links, without a platform node. For those links
qcom_snd_setup_dai_link() leaves both no_pcm and dynamic at 0, so
qcom_snd_is_dsp_bypass_link() reports them as DSP bypass links.

That predicate only tells whether a link is a DPCM frontend or backend,
it says nothing about which CPU driver backs the link. The id switches
guarded by it, however, assume the lpass-cpu port numbering from
dt-bindings/sound/qcom,lpass.h. The Shikra CQM EVK has no ADSP audio
path and is driven directly by the QAIF controller, whose CPU DAIs are
numbered from dt-bindings/sound/qcom,q6dsp-lpass-ports.h instead, so
its ids never match:

  qcom_snd_is_sdw_dai() takes the bypass branch and rejects
  VA_CODEC_DMA_TX_1 (111) and RX_CODEC_DMA_RX_1 (115), which only lists
  LPASS_CDC_DMA_TX3 (19), LPASS_CDC_DMA_RX0 (6) and
  LPASS_CDC_DMA_WSA_RX0 (36). qcom_snd_sdw_startup() then returns early
  without calling sdw_alloc_stream(), leaving the stream runtime NULL.
  A subsequent hw_params on either headset PCM walks
  pm4125_codec_hw_params() -> pm4125_sdw_hw_params() ->
  sdw_stream_add_slave() -> sdw_master_rt_find() and dereferences it.

  qcom_snd_wcd_jack_setup() takes the same branch and returns before
  snd_soc_component_set_jack(), so the jack control is created but never
  attached to the codec and headset detection never reports an event.

Match the QAIF port ids in both bypass branches. The two id spaces do
not collide: every QAIF codec DMA port is numbered well above the
highest lpass-cpu port, so adding them cannot change the result for an
lpass-cpu link. Only the SoundWire backed ports are added;
VA_CODEC_DMA_TX_0 feeds the VA DMIC link, which has no SoundWire codec,
matching its absence from the DPCM backend list.

DPCM boards are unaffected: Shikra CQS and IQS reach the same codecs
through q6apm with a platform node, so their links are backends and
already take the non-bypass path.

Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 sound/soc/qcom/common.c |  1 +
 sound/soc/qcom/sdw.c    | 13 ++++++++++++-
 2 files changed, 13 insertions(+), 1 deletion(-)

diff --git a/sound/soc/qcom/common.c b/sound/soc/qcom/common.c
index f8da1bd54..80e81c78f 100644
--- a/sound/soc/qcom/common.c
+++ b/sound/soc/qcom/common.c
@@ -490,6 +490,7 @@ int qcom_snd_wcd_jack_setup(struct snd_soc_pcm_runtime *rtd,
 	if (qcom_snd_is_dsp_bypass_link(rtd)) {
 		switch (cpu_dai->id) {
 		case LPASS_CDC_DMA_TX0 ... LPASS_CDC_DMA_TX3:
+		case VA_CODEC_DMA_TX_1:
 			break;
 		default:
 			return 0;
diff --git a/sound/soc/qcom/sdw.c b/sound/soc/qcom/sdw.c
index b071d2a79..9ab55a193 100644
--- a/sound/soc/qcom/sdw.c
+++ b/sound/soc/qcom/sdw.c
@@ -13,12 +13,23 @@ static bool qcom_snd_is_sdw_dai(struct snd_soc_pcm_runtime *rtd)
 {
 	int id = snd_soc_rtd_to_cpu(rtd, 0)->id;
 
-	/* DSP Bypass usecase, cpu dai ids overlap with DSP dai ids */
+	/*
+	 * Links that do not run through the DSP are neither DPCM frontends
+	 * nor backends. lpass-cpu numbers its ports from qcom,lpass.h, which
+	 * overlaps the q6dsp port numbering used by the QAIF CPU DAIs, so
+	 * both id spaces have to be matched here. They do not collide: the
+	 * QAIF codec DMA ports are all well above the highest lpass-cpu id.
+	 */
 	if (qcom_snd_is_dsp_bypass_link(rtd)) {
 		switch (id) {
+		/* lpass-cpu ports, dt-bindings/sound/qcom,lpass.h */
 		case LPASS_CDC_DMA_TX3:
 		case LPASS_CDC_DMA_RX0:
 		case LPASS_CDC_DMA_WSA_RX0:
+		/* QAIF ports, dt-bindings/sound/qcom,q6dsp-lpass-ports.h */
+		case RX_CODEC_DMA_RX_0:
+		case RX_CODEC_DMA_RX_1:
+		case VA_CODEC_DMA_TX_1:
 			return true;
 		default:
 			return false;
-- 
2.34.1

