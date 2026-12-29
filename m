Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798542757;
	b=5UJWvhl2fzOzoLdz05JFpCKB6/jWQpQlp4SBOTH4Pg38OYmBcDYuI5qzBjzjprmgSGNQ
	 HuqM3EkZdiIqsa2FmVRNDYsThUHK0YdZWqwX1xnK0VnpWTQTdwFcvdJo762txUs1HqwXX
	 Hb93sOH6V3YGjlVu70uAg8z6CoJE1LDOTuqjrVLHgBGVuRsJdBqpfdWLfQtGueWLUm7Z7
	 C8Gldb03Me/us5SWx9ALbOcOPTy50VrCl7EPDcf6z2CXcIGgvtffdM+hJrOffgu+Mrw+J
	 MdKYw9iX/vyeqDy4XO7w5fZryNz8pRxf7MUTaLbtBZ+CxbNGJgGa7d/iMqmvvrYBlBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798542757;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=VefffQ9F0rQjA/etYNrGYux7VzJRlHl/ylvNbWWAAIg=;
	b=F6/k/JayjjjzbQ+5ZAJACznLKPXUBoOXS18Ww81Rfdngi2uXO6P3axL8I0XDcju73osy
	 gwJkgHbJ26jTz3KA/gKyY9ZZjruH28JqnR2NMyYr75q/dZpE5JDfh7d+vblOexJIGRIGL
	 XmAurSaZHNG1tgREcmqnKb3KVYGbCXO7Z4sOLTjjpYNNqACnbL/uJkM8PzyLC4WaeFzhc
	 myuLdhYCVldyeULE10v6jzZJ4o4L6EHAg6NVPtmDHe8bTyw2Ckv9HquZ5gR6BDNdxrKjP
	 4jpXWsCHVn/MIl+iTypkiniqvE/vnvtlQwAUnyWng6Ltmd8nWcjqotHorcJg/aH8vTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="L3O4/ZLk";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="C/iRYlr+";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F64C606A330
	for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 11:12:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F64C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L3O4/ZLk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C/iRYlr+
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT7km80308020
	for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 11:12:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=VefffQ9F0rQjA/etYNrGYux7VzJRlHl/ylv
	NbWWAAIg=; b=L3O4/ZLkfPXNVtGhFq4uzoaZV7dLF7laKP39lZ8o2YhCr0rxIs6
	7d27S7hpv+iWxjNEkL0LrVdeAPU4HMjOIXpFrZ1QpZaigyE7NOggOTruxEtdi8VP
	bbr+2eo4oDa4p35YD27CzMIEN0peVlAFotLNSFfCNw56IfNSpAizrysXYsVZliZY
	FdmLA2DC3jD/1oiR5PbtfEwrELlTIdBGm9XkkebZQ+FoX8SW9EDTXf4Irh4D9yi9
	HBc8CzrqD0UkZKQuFtdf1kQjzWt0bYTT5pVHWwaxOLtKFRLXLq9pw6LuhuP7Uv8s
	1garoNjtaQxBEdf1EBFy8TJGmYS4w4iXQWg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juuvs2q4d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 11:12:35 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bbfd324fd9so4226993a91.1
        for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 03:12:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798542755; x=1799147555; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VefffQ9F0rQjA/etYNrGYux7VzJRlHl/ylvNbWWAAIg=;
        b=C/iRYlr+3SsKusOgBkQgblfrn14x7mzBNkPPNanphONe/UE1RDHxHCrjHs1ym5O5lo
         0nlZeTqY/nwilEd4czuU+ZTxwV1hB5GKvjmrElOtYl6KPLydi3JlAnTqgD6KxiVWvcQc
         c6B0rCsrRizN3SNgaYUEKiwuC9rwKYuaDjgVs9td3hXzLRJAgHTLQfyQfyfJAh2ekbKG
         Jh4sYdV1UpDRXe6kY2KQ7EdZgUCEIHk45QOykJwWvaOd+puNGzg30DiYHyDuGZRzPDK5
         CqqOqo74taXNd0If45DEpy9PQaz2mSDFQRuni+7wHCQLBLcB0cfdpdgp8wO8kCtY9eD3
         MJzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798542755; x=1799147555;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VefffQ9F0rQjA/etYNrGYux7VzJRlHl/ylvNbWWAAIg=;
        b=Eiv4BiJZLrEKLfWQIBXaa/spV/m9QOQtAbkKNDr60Dlv076jyeFTuoiXW7w6SSjwAw
         duhLXk6UydjThbP5KGWWapzbHYfv191sIz30n/T/twM3nwnaqndhP8Qbki9Qq53HROxj
         /JCOZDOYMzUKXt/QdY5jEIQteC8e/b3/5czvDqA9jXI0e3iCPuA/aAH9O3IxQgKCa6Wb
         x6/EcTOnK0K7yKaY43nstBGAhrkc0Ksx+T5TUqslX9ikdpo9SgycTpHz2SdepSpnVRPT
         wbced+3mxXZfNDMqAQ7/UE54bj7ibzzYp6y5NH1ccbWvVpfNzDiZE9MGGeYQddO9X2Dq
         GcEg==
X-Gm-Message-State: AB4q+uGZrE5v8zk6JOoC0+bCgT4HDmoQKK94NGnbyKapyGsthuJRdw0G
	xatMLIiEpqrCwplPh+tXY8tlzG0qS+jLRPed3YR5eSbAS+5mP2PM0y3gdVyr/uNokEXDeF4lBxa
	QyIEMFusViDHvWoBVcwST/pm2U4kGAdfP3lj4U4YyMCKrRpL9K6hE9oMwWbkAo8QpQOMQMH0UdA
	==
X-Gm-Gg: AZFdTZfCH3jE/m/jZKhDGJJ1rhksvhPlvQj21EJM/68/Fuo6DFZw+4sbWTMj/o67iGm
	JKzPgVj3wyQJpuaju2b3N4qKZY33XN1WfWTGBGP90JfMfN4iFeIa72XSb1HzmXkE81eTUDyd4mz
	6aVKPI6LzNUBExNlrnUxn5Lw0Ift3AijPp4CJ6TBcIPMNhqORskWqLSjnygRQX6mDONDA2YbsWN
	TZYwafPs6/FO4qHtUs6OU/S3QkqzXFCqi9HnZZAcx8Q71SCUKQVNcGnT51AIr3njdvc24CpmJtS
	p0zRuybd/NpcFLh5hkFw6+hmk21LwlG5B6au++jCaNMjv3bR6KzbWMnO3sMO3E6ixSoE+Kic3Wm
	tYsgXZbZclfdmbQTb9eXTZ11erDAbO4/ThntChneJU8QWRFyYxiTysntHEBpfnI/YSxvrzaE972
	ne8SQDr0Xuw/TIAcA68vnq
X-Received: by 2002:a17:90b:3844:b0:3bc:ce5b:1f0c with SMTP id 98e67ed59e1d1-3bcce5b20b9mr434555a91.17.1798542754917;
        Tue, 29 Dec 2026 03:12:34 -0800 (PST)
X-Received: by 2002:a17:90b:3844:b0:3bc:ce5b:1f0c with SMTP id 98e67ed59e1d1-3bcce5b20b9mr434528a91.17.1798542754339;
        Tue, 29 Dec 2026 03:12:34 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcaa9cb2bfsm6202569a91.3.2026.12.29.03.12.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:12:33 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Neil Armstrong <neil.armstrong@linaro.org>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org
Subject: [PATCH v2] ASoC: qcom: sdw: Set up SoundWire and jack on DSP-less QAIF links
Date: Tue, 29 Dec 2026 16:42:09 +0530
Message-Id: <20261229111209.3908664-1-mohammad.rafi.shaik@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA0NCBTYWx0ZWRfX3njb/fqMTM4x
 1btQMu2wGi1zt12N8b0pZ+rTnHrbV/kh0FFE5qn870/iA2m1nJnR3JaQKlsow3nZ5VBqb4fCRcu
 8BOE1zT7w6hNVZp/Wd2hRUglyjNloyo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA0NCBTYWx0ZWRfX5EOgcE1FPwXa
 xm/vlCeMxS8NYZvZ2TI/5jA7yCnO9HR8kjm4gppESOHZOcfWH5Hj9Se4u6lUOzxcTm7qUYc0DiH
 KQX34Uz7Tv00ZZ4dftK1Cjh14lQEypwJNQjvjkN/qr5iT3OW0baWC2K6VFdhU3sxWQEJ/Ys25uX
 2RT5aUwxSfUTmIavrymuBJ44ijyQssN7/sVnzXXDc5adc6ovHjd9NoG9/2sgtkv3h7sdQ/BLFQ+
 +yk9LbA2ATNTq8e0LZhXyQZgb9TzigTbYKgWqNnvzgkMDepsFZaGb7Sh+RSlTHTkzd9GxWwmdcs
 3rfCEx4N+Gs71vqhJ43NZbL6L5f5Hr6ue0AIXfhS6kDNOXtiPMzFpHoxHUPt8lI+0EOZObhDYXF
 dNVhFfel9cKaK3JcMzdAu6x5VO6oV3JdW5ZdvmPepKTTqvWTLx0AqDq0T36wlePgAZqzvNLCKv1
 EhT2oYk3o66AQOe/+QQ==
X-Proofpoint-GUID: ftAMB68uAhq2tO5wmGPnyK0aixW_PN2S
X-Authority-Analysis: v=2.4 cv=fYM4WEQF c=1 sm=1 tr=0 ts=6b3395a3 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=Q1vLB_LmeEWwzCxXvPQA:9 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: ftAMB68uAhq2tO5wmGPnyK0aixW_PN2S
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 impostorscore=0 malwarescore=0 phishscore=0
 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290044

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

Fixes: 4bb8e8eb1f3c ("ASoC: qcom: sdw: allow LPASS_CDC_DMA_WSA_RX0 as soundwire dai")
Fixes: ae58d1de6244 ("ASoC: qcom: sc8280xp: allow using the sc8280xp card with lpass-cpu")
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
changes in v2:
- included Fixes tags.
- Link: https://lore.kernel.org/all/20261217162858.3227700-1-mohammad.rafi.shaik@oss.qualcomm.com/

 sound/soc/qcom/common.c |  1 +
 sound/soc/qcom/sdw.c    | 13 ++++++++++++-
 2 files changed, 13 insertions(+), 1 deletion(-)

diff --git a/sound/soc/qcom/common.c b/sound/soc/qcom/common.c
index f8da1bd5473b..80e81c78fce2 100644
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
index b071d2a79788..9ab55a19337b 100644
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

