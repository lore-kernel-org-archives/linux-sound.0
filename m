Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074482;
	b=f7n4TWnJ6SMe9IdvlpYN10O1VxWYM4teydNpaarFY//nhRNeCMK+rcQkHNcP9R2PEdVB
	 kYCKaHZoYBwojaNN8UJrI82N6e6e9mb7C9jADMFWtF7FqkIdMaEHE/g79QRGR/wn/7rjv
	 O1fu48ByzaWKtSJjZDUzkrIg4MyYwM8nyc5NEE4ePDCqZwekpxO4FRUCA3kL0mgXEZwlw
	 YIX+mK/WT/bmALgA7mWTHMUjev36/B4gt9xEUSoWo67qE/KyjdHlwN8SkDw6dAyye5k0b
	 M9zgHvFZcBXtZcpFdagpG2ajxUDj+lkDzmmzHVaqE2YFco+P8t5jnFcI2bJS8Z1jGVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074482;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AYNoqGnjV1+hzLw5lDI9aB4BP4UM0ATjdrn5Yyoc7z8=;
	b=S41nHosOF3f6cJmjDSPJFl4aJIKKbIbEvEweizLUOX/MPSYYvKaRQjxsoeoDY/caeizg
	 H7x6x892HwTLgnVi1vMh9yYHZ0PkIcuBPx2tTgYl/3LFO3M7ZhskiTajKD3QaLZND7R7u
	 WSp+qn9GmJ8YdSkZ4xeVALnG8E2+9mr0By6bFkvH2B00gknExo6B+DA0A+Sy4BW0pqxkW
	 nnC3vHqFIxC1uK7iPqv1qVqkXUwfmXUCuD726jim7iKMIH6ThsMTIAbLWPewiiapjvUp6
	 QcV0Sbmi2D8MzTdc3Zqt1wpC4FrxIryGthLr9Y3gKVw76cPDR1UNSwDMkPPHK0I6JqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YQPaBSrh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EzQOYmgk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 073CD606A327
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:34:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 073CD606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YQPaBSrh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EzQOYmgk
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQAj04082901
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:34:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AYNoqGnjV1+hzLw5lDI9aB4BP4UM0ATjdrn5Yyoc7z8=; b=YQPaBSrhkelVm906
	5W9zom0P5kvMOIIZVag+CS0ueNFc9wghUd0LfAxOpiPvzUd49nLvI9/MydvYoG2H
	yr6Kiqgw8qsdY42o8/TXWsT9Wrhrr5EgP3NtU5M6z/Q5coAfvblRT7/FzF41gXmx
	A10twDRgtTWfxyl9875p82qClu0s+7z030msaZrcW9javu943RYS33pWWhNbbIa2
	gJ+cwaLSN0An4BVWLj7U3G4QdP3Eeb9W22wGTFmTOzDxjHEtP3WkTFV0/E9tZXmp
	K1LAB5O0v7UVEhbNQDPCduOyVTF+d0bxooc+Dt5lx4txk1Yc7oTIQwanlXlQgPn6
	6ccxgA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j98uda9px-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:34:41 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386ad819860so5483062eec.0
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 13:34:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796074480; x=1796679280; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AYNoqGnjV1+hzLw5lDI9aB4BP4UM0ATjdrn5Yyoc7z8=;
        b=EzQOYmgkiL+dCa+Ab+o9o1rBhvqp2sS88gmkpRMSoti5KtE12+yg3OH0P4QaOLKqS/
         5mL88HpoobK9ogmrQgBOMdu0rluBoqgCSfUQCxhccLj746TGWybZUgUdcVPzKVyl7fSE
         SwT//9Slj/EnP8HF4J1T32v/4UpdG1O6oCBt+dIQ68tITK9krqrE2dMX/8fo1M4A/X/f
         l6dKsn+6tBKKAVRF2KtEFfbsWiQAIK7+BYBef8/k9DCt/gSWfdRD9sBt/vC8mmDcvs6J
         j4AKqAgvy558MGMO6bjGk9NDeoubasJJPtc2OQkwVV1qMforeU9mjkC8Gj2vSn6xJkK7
         Y84Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796074480; x=1796679280;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AYNoqGnjV1+hzLw5lDI9aB4BP4UM0ATjdrn5Yyoc7z8=;
        b=t+4FbyN+lws5skr7vWdT23/EssuqZwjcxHPic0QswCqrXig5H/TVZEblTW5mN2g8rZ
         NDiQJ5SCj5grswJxBlwVADtscomKGy9HJVNBG10WWNH0E+N2HXl7UbDWtoxrsERB/42Q
         /IKZ3cdPQJ7cgnouD+7EwTkzII8QaG07ghLB4eWQTbGXUUSyJGum3bb71/BvX+WnH8Ls
         wlR0lyK6Wpm+SLBSweAyCoOTLIomTnqbyBdOAxQVsi8Sks8G+PsvFbVyB9z8Zaqi4rbF
         OpY0jA8gZVrdcQ/LGcBFiwaUGp/Eg+GzhhDUeBCbiw+nZv2YduAI1oGoZmqZwR94enVu
         dzYw==
X-Forwarded-Encrypted: i=1; AL+hErEUT1xdV1yI10LvgnYLOLrawcX7CTJP7yj9OexWuNr98nwiiL++7wKYQ9heJQJL4ffi8WXj6u9vwpBpPw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/A+gRDMmmKS+IHaS2vRsJTrq4ozBh26FMcNAgu/TeVZxOd0pBA
	OjOPFl481lnV3WBAkqd/isg+58wu3cmDAAlspiniD19AtwF0HvKS0JT+JJghfnNgU/4ju0VkUnh
	/ZmMBtW62kLSZEoiJLPCwLag/RWOebLi+Lp3WiXe7udsXgh9XtzlQpd2MBOIKQxKrtg==
X-Gm-Gg: AZFdTZdq50zxdGzxR4C8I3yviGLOlz9bPdx7Gfgk632uAK7toAFN08lF+TYfdOqT7ar
	S0hYdX3Z8AwGG/t5kI+8lrId2WoXX1nXa7YZnBT0DMAIZOf1Ur7Lx07BrDbLbwwLTuvAQ1vKcLE
	SMgmXbC34YKrIl/LYa1r6/6atplCD7Hi0quuRGw0T/9K9HWZVp2IXBSGmqU9c6gNUJHkt3WXbfz
	r6wMx5HVu3C9/BqcJi911uvzXBriLOBuvVAbdy1xZX8PPvSzJgGX4wbPYeV+F4CcJi+gwKF/zbI
	Dtpb1iY1YE3g0w0i0D6ZB3KYxwgbwPTWSVDO90UT2B/8lz/6ADiHpNM9OYEPoPoCb3x9HNDCVRI
	uJKOSjbrmjqgejMjv1U0fas+QpH0+dvoCwf90HzkW4cWAQAy1eS8sUtch0A3DWQ9yryI4gZ6Q5C
	GOUL+6PRTkvg==
X-Received: by 2002:a05:7300:d108:b0:386:c6dd:2616 with SMTP id 5a478bee46e88-386c6dd29ffmr19880242eec.41.1796074480405;
        Mon, 30 Nov 2026 13:34:40 -0800 (PST)
X-Received: by 2002:a05:7300:d108:b0:386:c6dd:2616 with SMTP id 5a478bee46e88-386c6dd29ffmr19880214eec.41.1796074479821;
        Mon, 30 Nov 2026 13:34:39 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f676c3ccsm26852218eec.12.2026.11.30.13.34.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:34:39 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 03:03:58 +0530
Subject: [PATCH v8 3/9] ASoC: qcom: lpass-rx-macro: Add shikra compatible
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
Message-Id: <20261201-add_shikra_support-v8-3-5e56d0ad3810@oss.qualcomm.com>
References: <20261201-add_shikra_support-v8-0-5e56d0ad3810@oss.qualcomm.com>
In-Reply-To: <20261201-add_shikra_support-v8-0-5e56d0ad3810@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>, Krzysztof Kozlowski <krzk@kernel.org>
Cc: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796074455; l=4621;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=8/MSRJyQg7sr3UOnFXfHmVZ4mBH0hPfKGgfpXQPW67w=;
 b=612deYuWrLhiWYQb1ecEDIJdi8DI4xKf+Uc8ZT0vacJR7tcU/1MAycfCrXBF3L6Ke+7N5dfup
 a1xGtic+kHEB51GwZTBJMkrx+XElRfSap/rZ1dp6aeIHt4GTJQXZ43z
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX6ED2hkW9lDgW
 fXf260kgABEidCb7n3vqVSjCnY7eUPkJ3cg6FdC6+priNV9U7DJXOVHDS5KITjr0IuVLMMZ+kXP
 QUPWqutpSUDomxaNigdWgMhiwVgAhHE=
X-Authority-Analysis: v=2.4 cv=edqo7LEH c=1 sm=1 tr=0 ts=6b0debf1 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=NMmcyecwr9U0xRdsPIcA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX+2RAb8fj9IHr
 c/dYU1xMxK4qymnrZl30WjgHL64hSvvpJ7Iio2r7HJ/DviDS+lVWOLomxYZSzZbChgWgTGZo8Pq
 G3RAUM9ZbJYHEdFhz4Esh+k3G9FhJOaJT3gppexYgvmSgI19JfP8bTrEbqAsKRh4VPmHAOPIa5O
 K8Wf4uVOzhh3P1sUpXeYuZIVA/8etLkL2TSOqQ0j2APXqdf/qNLrirF4zXZwLmhIeBrgRq4c4tU
 837g6sstntrxVGHrgxi/RsSMbvNxPCeXEfoZ3DJ0RDrLeTe9ZlbvjH7OX+JZhw66Fv3dA8Sn6F7
 LLkwsJx08pSE+zWVzCVbDuP8FZbnYI9B/MlRWFqdx68eXq1+1wDLr5eo29PoZBo890/a/OSxIFi
 DzhpzMw+9VMCVo/MxCT2KT/d0AwBx8ZuGGRR8xH0RdqBA709Cba1K3+yvpLLq8jSt+hqVBdViOT
 2w1K/sGCWqTYcgXxsFA==
X-Proofpoint-GUID: 5cTvo2QL8PnDSuIFnH3EWEN7B4NMQuTK
X-Proofpoint-ORIG-GUID: 5cTvo2QL8PnDSuIFnH3EWEN7B4NMQuTK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 phishscore=0 spamscore=0 adultscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300086

Add Shikra RX macro compatible data and hook it into the LPASS
codec v4.0 flow.

The Shikra RX macro register layout matches the existing v2.5+
layout, so reuse the v2.5 register access helpers, controls and
widgets.

For shikra requires the FS counter to be bypassed before enabling
it during MCLK enable.

Reviewed-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 sound/soc/codecs/lpass-macro-common.h |  5 +++++
 sound/soc/codecs/lpass-rx-macro.c     | 15 +++++++++++++++
 2 files changed, 20 insertions(+)

diff --git a/sound/soc/codecs/lpass-macro-common.h b/sound/soc/codecs/lpass-macro-common.h
index 573b2145e1c4..77933eb8c4d5 100644
--- a/sound/soc/codecs/lpass-macro-common.h
+++ b/sound/soc/codecs/lpass-macro-common.h
@@ -10,6 +10,8 @@
 #define LPASS_MACRO_FLAG_HAS_NPL_CLOCK		BIT(0)
 /* The soundwire block should be internally reset at probe */
 #define LPASS_MACRO_FLAG_RESET_SWR		BIT(1)
+/* FS counter control bit[7] must be toggled*/
+#define LPASS_MACRO_FLAG_BYPASS_FS_CONTROL	BIT(2)
 
 enum lpass_version {
 	LPASS_VER_9_0_0,
@@ -30,6 +32,7 @@ enum lpass_codec_version {
 	LPASS_CODEC_VERSION_2_7,
 	LPASS_CODEC_VERSION_2_8,
 	LPASS_CODEC_VERSION_2_9,
+	LPASS_CODEC_VERSION_4_0,
 };
 
 struct lpass_macro {
@@ -70,6 +73,8 @@ static inline const char *lpass_macro_get_codec_version_string(int version)
 		return "v2.8";
 	case LPASS_CODEC_VERSION_2_9:
 		return "v2.9";
+	case LPASS_CODEC_VERSION_4_0:
+		return "v4.0";
 	default:
 		break;
 	}
diff --git a/sound/soc/codecs/lpass-rx-macro.c b/sound/soc/codecs/lpass-rx-macro.c
index 94a272916ece..ada88e5f3b1a 100644
--- a/sound/soc/codecs/lpass-rx-macro.c
+++ b/sound/soc/codecs/lpass-rx-macro.c
@@ -59,6 +59,7 @@
 #define CDC_RX_FS_MCLK_CNT_ENABLE	BIT(0)
 #define CDC_RX_FS_MCLK_CNT_CLR_MASK	BIT(1)
 #define CDC_RX_FS_MCLK_CNT_CLR		BIT(1)
+#define CDC_RX_FS_CNT_BYPASS		BIT(7)
 #define CDC_RX_CLK_RST_CTRL_SWR_CONTROL	(0x0108)
 #define CDC_RX_SWR_CLK_EN_MASK		BIT(0)
 #define CDC_RX_SWR_RESET_MASK		BIT(1)
@@ -651,6 +652,7 @@ struct rx_macro {
 	bool is_ear_mode_on;
 	bool hph_pwr_mode;
 	bool hph_hd2_mode;
+	bool fs_cnt_bypass;
 	struct snd_soc_component *component;
 	unsigned long active_ch_mask[RX_MACRO_MAX_DAIS];
 	unsigned long active_ch_cnt[RX_MACRO_MAX_DAIS];
@@ -1660,6 +1662,7 @@ static bool rx_is_rw_register(struct device *dev, unsigned int reg)
 	case LPASS_CODEC_VERSION_2_7:
 	case LPASS_CODEC_VERSION_2_8:
 	case LPASS_CODEC_VERSION_2_9:
+	case LPASS_CODEC_VERSION_4_0:
 		return rx_2_5_is_rw_register(dev, reg);
 	default:
 		break;
@@ -2092,6 +2095,11 @@ static int rx_macro_mclk_enable(struct rx_macro *rx, bool mclk_enable)
 					   CDC_RX_CLK_MCLK2_ENABLE);
 			regmap_update_bits(regmap, CDC_RX_CLK_RST_CTRL_FS_CNT_CONTROL,
 					   CDC_RX_FS_MCLK_CNT_CLR_MASK, 0x00);
+
+			if (rx->fs_cnt_bypass)
+				regmap_set_bits(regmap, CDC_RX_CLK_RST_CTRL_FS_CNT_CONTROL,
+						CDC_RX_FS_CNT_BYPASS);
+
 			regmap_update_bits(regmap, CDC_RX_CLK_RST_CTRL_FS_CNT_CONTROL,
 					   CDC_RX_FS_MCLK_CNT_EN_MASK,
 					   CDC_RX_FS_MCLK_CNT_ENABLE);
@@ -3700,6 +3708,7 @@ static int rx_macro_component_probe(struct snd_soc_component *component)
 	case LPASS_CODEC_VERSION_2_7:
 	case LPASS_CODEC_VERSION_2_8:
 	case LPASS_CODEC_VERSION_2_9:
+	case LPASS_CODEC_VERSION_4_0:
 		controls = rx_macro_2_5_snd_controls;
 		num_controls = ARRAY_SIZE(rx_macro_2_5_snd_controls);
 		widgets = rx_macro_2_5_dapm_widgets;
@@ -3863,6 +3872,7 @@ static int rx_macro_probe(struct platform_device *pdev)
 		return PTR_ERR(base);
 
 	rx->codec_version = lpass_macro_get_codec_version();
+	rx->fs_cnt_bypass = !!(flags & LPASS_MACRO_FLAG_BYPASS_FS_CONTROL);
 	struct reg_default *reg_defaults __free(kfree) = NULL;
 
 	switch (rx->codec_version) {
@@ -3886,6 +3896,7 @@ static int rx_macro_probe(struct platform_device *pdev)
 	case LPASS_CODEC_VERSION_2_7:
 	case LPASS_CODEC_VERSION_2_8:
 	case LPASS_CODEC_VERSION_2_9:
+	case LPASS_CODEC_VERSION_4_0:
 		rx->rxn_reg_stride = 0xc0;
 		rx->rxn_reg_stride2 = 0x0;
 		def_count = ARRAY_SIZE(rx_defaults) + ARRAY_SIZE(rx_2_5_defaults);
@@ -3990,6 +4001,10 @@ static const struct of_device_id rx_macro_dt_match[] = {
 	}, {
 		.compatible = "qcom,sc8280xp-lpass-rx-macro",
 		.data = (void *)LPASS_MACRO_FLAG_HAS_NPL_CLOCK,
+	}, {
+		.compatible = "qcom,shikra-lpass-rx-macro",
+		.data = (void *)(LPASS_MACRO_FLAG_HAS_NPL_CLOCK |
+				 LPASS_MACRO_FLAG_BYPASS_FS_CONTROL),
 	},
 	{ }
 };

-- 
2.34.1

