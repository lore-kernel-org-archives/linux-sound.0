Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666548;
	b=FLeiC6jT+S062NyL/kKhUYU7YjUkIgaWPAieCs4LOtUfaFSozOT+xu7nLVQTYbDD531I
	 75N2lcLnUvvaDCYk9LVMd4KEpGLPdyf50ogYNwxsLY23NoGBL4fUav2bQ63XXzYbjXe8P
	 I9AewmRk2kdCbcsuhIf6m5yROiW/A4yy5KmdavHtccipgL+PKL1rTz04VXV5sP1cnaEMo
	 Uu4Rd5uJaTKTyM3GUWd9XmpPtBrTvxZi8aybMf6W+PDeOOl2P9wkGNr2BWIQsc0girE/5
	 EfYOYUDt0FcwuT3ZG1D0AVhAzQMPeeBN63XBsW4UhC//Cd3i2XnYtlFg02CK6jola+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666548;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=so0kMraaEuuWfoQ4aKPy93sl0NUrkVg1hq3nfXp3WP8=;
	b=YVoK0c8+xP4Np3ccKVnHaI/8mjxN2giGYmQ5rQrKZs8d2oAzryta4TSffNpPPo+uXE0c
	 mTKjqNhE43V5cryMX4q5NvIvyrAiCHciut6LEqt3TTtL22ZdfwcMzL85Tj31etv0/ioLQ
	 unwRacbQSOOwhSDGlP0yCBOMO0cG08R8RNGcpByqLeGWiYf4SL257VzHLnTsz08ADDe6g
	 TAakkjBfZ+6S1A/mAlT3MN4h9V3J08TbttgJsLPTDAKgYQmy4hcLPAMWLT5gglaRE/gbL
	 3GI1gqNHauUBvFLX52LZbCfyiG4cJyKBI/G+qd00KpmMaCy0bSPfgebcWq7Ll7Gtc4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XBlwyasj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E+bpYNPz;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08508606A32D
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 18:02:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08508606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XBlwyasj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E+bpYNPz
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GV5Jx4165649
	for <linux-sound@vger.kernel.org>; Mon, 7 Dec 2026 18:02:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	so0kMraaEuuWfoQ4aKPy93sl0NUrkVg1hq3nfXp3WP8=; b=XBlwyasjwOO4Qs/o
	yQGz5zWjAglBM1QnFMmAeUSkp/PVfhlpBRQuKbcamm+tDYElS+GD9vkkaOtsAQft
	PUECfxhNLtg5se9QnwcbC+daah7oZukm1wXcPG0PpotihdEhMIqMRjR387DuoowI
	ZjPtFSG2zdIsV0gm1zoaxEXSBhZcsclPuNds980plcCVQiNroKbTDHxxvAcTMxXF
	0lKreV+FZ/y+3GB1J1UJEkxMCKUd2UMqsWDEgfH5E0rHm8DedYVr3lHKlFlUukvd
	sAcUCi/YwcytE4+pzo5uSZRLEcnCXhuHrusmcEzzEHY8zgjIaHcwvtWRjoBQUIxe
	zUTKvA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdw0e9eva-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 18:02:27 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b63224f15cso2693635a91.0
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 10:02:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796666547; x=1797271347; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=so0kMraaEuuWfoQ4aKPy93sl0NUrkVg1hq3nfXp3WP8=;
        b=E+bpYNPzUqre8jYMRvOVOL6+hgvfPHDRdrqUQVQTvrE1trIEUIzmC1YvyoqN76FShs
         6gJEXZ/rr3OJKNSb0ybIshV6fjdH4ms2m6l58Uo40v7lws50bwsufkZTwZGsUHKITBTy
         tNODJ/jrBSyglxmE5r1lALB/6n4MeZ9MLFJzqhjXbgLvLhurIfn82Dwap5X83C5BjFK3
         WgZU5L406L7fIjnzfL+WuJkJfHZeV5J5KZm4Bh03CfXe/Cs50bPMLcOVGD9/icipaZx9
         5GoNvLHGvpIbCvuXWaRaokrlcZdzLvJSoOLJOJTI98qxTx32xk8ko1YOAh2l6qJyMqmo
         touw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796666547; x=1797271347;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=so0kMraaEuuWfoQ4aKPy93sl0NUrkVg1hq3nfXp3WP8=;
        b=K01LCly05E1DNzCqhhTHwB2GFzQk276gZ0yIh5DMt2Z10cnHb4Rvw2KJtM3eby7huc
         zxuPy45WEMKn6JccvQAg37RkZVPyUWyhiEwrsnlMGW2tDGJZK/u0TKxvs+v99na4hDCZ
         hnIqK3Yz2yhUWniq68/wyI0NlxV6mV9SEhEGbn1lMjtXW3LDyVyVX81nCpzJwf0gxE0H
         A0LwBXxjFtADkXfhFxiyb6rCvjcShSxl1l9SJxcSJFaFP9axAuU3/aIHVeSBa5hy5uzO
         fuzMGHcNBjQVxEcr9DUubP2s0uY8fiKxG94Fqz/Y4WaRa+5to07MmXG0xADqIZxWtCwv
         m1hA==
X-Forwarded-Encrypted: i=1; AL+hErFdvjfvynm4yfLWeCgb+zdE7EY0+uBar02v60i48L0brfj92U33mw5gL/NyA/YtGuGkY8t5BmiACQji2A==@vger.kernel.org
X-Gm-Message-State: AB4q+uH7Eq9AEp2Np/db0xgD33VM50lVQV6HbsxgAdZlJ1UdmBgFrJEc
	TGQu+1Bjvzb9Pz9sYx/RD+JRou2ixWhz2PXYDh2xQr12C1fCN9ugneyQa4/MxshUFgxsy1vj9I8
	UL4a3hJRo0GTG5Ts451JKcla/0IpcG2yGbdmAGeMHG8pDLe0DiZGXBAY01RhVf172CI+0HHmmyw
	==
X-Gm-Gg: AZFdTZcU3nCYNPdZx0fQne3HMto5flbazuLGPKcY6PlrrmbBv2WKmMLJv5D9GGeUc3j
	Pw80cvq+dP4lkT6aamyUQanCM8NOCyjAPJmn8EMI0jwVDYoCvJ1Fr2t+pfLJuarWKX+SQ4OrIA+
	/edmZWiOHtvvPEVn4cbaajNrtJ+upm/Z1pye1e0qlj0mqlrgBFppPIFSCVH8OX6BxLJE6/BO7B1
	SAMd6nJ7cCvbEqfDeFkixM5Y0/0n+zeAyb0KMgdfCCBCDhbOKx9+DzUu2n+sMFPBsQ+tkosobeQ
	c4cSZATdtn+9SrINVs8vBlxbUwCmDX395vHZqaIDYCyQiZhv8SV67lOhwI4JE6XuAa7qhLYJcRD
	iwpMdJ0m7saHSrV7FPEFqqURn2hkL18q1NZwKIx9L2va2z5X5W7yKhtZG3b75pP/MHlgKPjq0VY
	KHD+IXYCCU9g==
X-Received: by 2002:a17:90b:5886:b0:3b0:d0c5:c110 with SMTP id 98e67ed59e1d1-3b5e0699913mr10433218a91.56.1796666546610;
        Mon, 07 Dec 2026 10:02:26 -0800 (PST)
X-Received: by 2002:a17:90b:5886:b0:3b0:d0c5:c110 with SMTP id 98e67ed59e1d1-3b5e0699913mr10433182a91.56.1796666546020;
        Mon, 07 Dec 2026 10:02:26 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd40701sm314690a91.11.2026.12.07.10.02.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:02:25 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 23:31:41 +0530
Subject: [PATCH v9 3/9] ASoC: qcom: lpass-rx-macro: Add shikra compatible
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
Message-Id: <20261207-add_shikra_support-v9-3-0de030b0b6d0@oss.qualcomm.com>
References: <20261207-add_shikra_support-v9-0-0de030b0b6d0@oss.qualcomm.com>
In-Reply-To: <20261207-add_shikra_support-v9-0-0de030b0b6d0@oss.qualcomm.com>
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
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796666524; l=4790;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=qER8PFNp7QbzIoC8XdCOvxO8QyscoAZVXqos5cPt8aY=;
 b=4mDCl+3JsJUOhEozipc0KHj9FrMI07pF8kBG0aSqWkQURsNOLA/CoyuB/ntCVjGt45mM7mxgI
 3jFgeijsWKTByfzUzT8hkg45PmidshH/e2XYC3G+9nBIFRY1CvEg9b8
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-ORIG-GUID: 74Er99FtrpEtyGiw6wngBZkSUvPzq7ql
X-Authority-Analysis: v=2.4 cv=GOSdgeNK c=1 sm=1 tr=0 ts=6b16f4b3 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=NMmcyecwr9U0xRdsPIcA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2MSBTYWx0ZWRfX4MbJlCwA9o/J
 KjdnlO1IEfeF/MlPsfYdIvcwfCBIdI9Cxjop6PmmE9tH6Eg+QyWXhOfHExrtiBJ42J4iUcHWZD6
 0FpR+oZkG20Izg96OQr7HIX2J+BH1NKICMdyWVRsNbS3i9wRMD6EwT5wWti02EobCIOPaAJHyVW
 e5vb7YvmS8XY5AwP4vRcE/b4WrhokIYk0/NZCQx7apGqrneJxvBw2r40KQb0umR88VKfZ5A+Jy+
 /LTYEYyb5W5ILDk66ZhyesjU70N+PaZulSxw2tUJN9nQFSLH/QrR0PhWrg9J14K4Hx1DUnr6cqg
 KMxpYpIzOS8ydSRYt3Euxasm9MAAin+iK4LSYM9yiG5r0vTN6BeiMhTTujlfDfX3RaqVDimMjt4
 57Z6U7V4bq5QRRiC5wqN0vT2rOufSIzGgkMucI94NoFiodXu8WZKaLPMRaMf9p+1fkNoa65d4uE
 27nzsDseILnXV9CnOYA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2MSBTYWx0ZWRfXx6eQdlZAtrGA
 6Z9Au1BMJNzAc16xs+rM6N80U8mASh2hi285bJyL3k9415zkTvH1lyvzhB2APPWweFajp+MvYql
 +OamXJ5gCdYUSLw//GS3vOBK3B14bSw=
X-Proofpoint-GUID: 74Er99FtrpEtyGiw6wngBZkSUvPzq7ql
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 suspectscore=0 adultscore=0 phishscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070061

Add Shikra RX macro compatible data and hook it into the LPASS
codec v4.0 flow.

The Shikra RX macro register layout matches the existing v2.5+
layout, so reuse the v2.5 register access helpers, controls and
widgets.

For shikra requires the FS counter to be bypassed before enabling
it during MCLK enable.

Reviewed-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Tested-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Reviewed-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Tested-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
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
index 9f3186743417..cdfa87eac1b5 100644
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
@@ -3702,6 +3710,7 @@ static int rx_macro_component_probe(struct snd_soc_component *component)
 	case LPASS_CODEC_VERSION_2_7:
 	case LPASS_CODEC_VERSION_2_8:
 	case LPASS_CODEC_VERSION_2_9:
+	case LPASS_CODEC_VERSION_4_0:
 		controls = rx_macro_2_5_snd_controls;
 		num_controls = ARRAY_SIZE(rx_macro_2_5_snd_controls);
 		widgets = rx_macro_2_5_dapm_widgets;
@@ -3865,6 +3874,7 @@ static int rx_macro_probe(struct platform_device *pdev)
 		return PTR_ERR(base);
 
 	rx->codec_version = lpass_macro_get_codec_version();
+	rx->fs_cnt_bypass = !!(flags & LPASS_MACRO_FLAG_BYPASS_FS_CONTROL);
 	struct reg_default *reg_defaults __free(kfree) = NULL;
 
 	switch (rx->codec_version) {
@@ -3888,6 +3898,7 @@ static int rx_macro_probe(struct platform_device *pdev)
 	case LPASS_CODEC_VERSION_2_7:
 	case LPASS_CODEC_VERSION_2_8:
 	case LPASS_CODEC_VERSION_2_9:
+	case LPASS_CODEC_VERSION_4_0:
 		rx->rxn_reg_stride = 0xc0;
 		rx->rxn_reg_stride2 = 0x0;
 		def_count = ARRAY_SIZE(rx_defaults) + ARRAY_SIZE(rx_2_5_defaults);
@@ -3992,6 +4003,10 @@ static const struct of_device_id rx_macro_dt_match[] = {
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

