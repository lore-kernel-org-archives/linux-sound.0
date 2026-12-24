Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798095756;
	b=BfUv1ee/wR88/uS+jPduj8vWUjcVPtUoox9W82eDPrOjDLeXN3svws6z3yLrIian8ZAl
	 alH2wWnpmCFAPlrjr26QU7bm20vGw9Lgla4n4pHR9Ux0jAyXLWW5N2VguqKI8JVfYqlF2
	 q50t65pxW3PfUF+rJLAtGkgR5IHLRwbojOiks5wJHLj2oI/VQNE9hcKSwphklcvhTr4/q
	 HljxLb7AsUzwXJehOAydr/QYsXFT+/btNsXv51LZExwc8Pg1fO4wxgSBIOHluw9DceAVl
	 kb0jKO7maQVCvt/GSQU3Kjcw7MjxUDU1A9u/5DjMaXUeTFHrcHDOzGgAQFmCPJob4eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798095756;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=A6mBRyGsHqqfDpEjp28Iktw6yZ9gJuADFm8Iy4RmQfI=;
	b=ROsnazCf8u2/lRRNLpSgplLyGAHTY7zx1vjnLJmk8L1Jthj5a/g8kUcrqzqF6sbrysCH
	 c+JaBW4O2cwsz8Yg2L+PLgCTHsC3C4VK7nDXktVz0hFcSf8nbgobFsJrvKHBLUhhlQhKf
	 bqZDvT+M20UrUOzPlERUyLsCbVCGnCkEeRcc7s9UgEnW5+gfZ4w8n8hQ9eKyyM49GBpVj
	 2bdXEqK5Af8FSO8nD73TWiaAJXAdPOc2WcrYrxTaObOcstDS7HR71XIUjPAGzIqTVBWl5
	 /sqtiCF/c49O7gwjNItGIKrYMPbDbCGfVrtvyDLzGmZEkPzjBpyLm7MLFSJb+950OTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M+9RV+rl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OhSpBfhy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D959606A320
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 07:02:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D959606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M+9RV+rl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OhSpBfhy
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SJwQ518950
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 07:02:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	A6mBRyGsHqqfDpEjp28Iktw6yZ9gJuADFm8Iy4RmQfI=; b=M+9RV+rluHYOB4gc
	8JpEEwi6GYX1fOMq3BT+w5A3RmUHVds1GiYsPsYdZG92RlA5i+nWxHkEHxcRBnSG
	8yDEBxOGyDg2d3WJtgz2ZPWlD6+Mo2+BnTunhCCA3g+FrLqX/C7g5XLa5uFHMYOg
	h9zHSDAfr+Al4afyINSA/ichdx40gY9K2Nk4FZKQYpTtv/JsabAJBMHYt8OPT5Xr
	+RdjYmW8ypkzpzSmigj0i0NYpYxC1eMS/UKTmRtv7eWr0t44QbeyGodT0VjIqWPx
	aomaXk2llWL/bZ6+zB0ASAx/zm+xg06uf1rJmnAaZ+vRkN6l0g7nwz+xaaHB/zHs
	PQH8SA==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrmamsq6j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 07:02:34 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce1b324c797so1621225a12.2
        for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 23:02:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798095753; x=1798700553; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A6mBRyGsHqqfDpEjp28Iktw6yZ9gJuADFm8Iy4RmQfI=;
        b=OhSpBfhyW/U/cppvSA+Q23fw2nZgAEJveGY2zokN09Vr26ApeZ9rJcHqUldzcfW6Jn
         VE8cO7A4JVo9xsCYpYsWefWasMTE7O5j0kGnim+kBBjqSFLpLnDFkV/i7dTczRs9Td9g
         3l68ziSr6D/N4GmQF7RWPcfp/zdDbNEtZGJWKq4eucUCxW1ZuzZvvR/pjpthKNah/JIT
         Zh4SLH7hR+a/oFB+YBXujrzJ3c2BeC6ZIuu0Mz9RRRR8fPjbILFeoi1qDhXUy9Gfkvty
         qjQCIOnsttyCy27SyQrLhEvpRpXNR4s8DFvHmRgUIZ0UeG6HOo3aDVIy4FUmSGPZpupH
         f5Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798095753; x=1798700553;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A6mBRyGsHqqfDpEjp28Iktw6yZ9gJuADFm8Iy4RmQfI=;
        b=dvcf9G82w+KWDHUwq99Lvbj44ys+xDNbFIDVdB4kdZ4Lx7J/9dxk9aofr+o4PHEiEd
         JyJwacWeXQf74D/oFv7uMQWpyaqg7syCMq9ExS4Q5Ntqcw5kFV59ODY2onEcVfY+R1AQ
         lUNniS67I0kfCS9tQWa4B7DqMqy5QzYpB66u5HwdOylmeFD5gKrLaUQrdEF+MP5KwQ52
         tIkq0LsZyhQ1DCfeXVHDGAeZLJMmm+uvhJTNA9/rAAFEVhqTtzlBb9Z6hFV40y4xGKFH
         A/6L8ZkZfVUF22ZzAI5Fou9dmd2rAc2duDUVn+t9plxDUCGsChynJiQ5CL8NM6G8kq2S
         C2ag==
X-Forwarded-Encrypted: i=1; AL+hErEa6K46jEVhh/y5ZKJV6ZV2eDmdUEjhJIQZw2fn+VljLwqp8thxwStLokNs71DD+nrks5/EVKj/98QYWg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGlMKCrVHadSFLBinHekYG2tzaQHXqKuI7xG3vNAZHGTmpCU2Kc
	bFFacilbSkdKOPh+uBG8rTGcp/pVwpt2RwJYT+F3c4iRHuImsUybE7KOomafZbJ6JV053s9D/CW
	vp65DHpsPIvIKQ4facBcpJsBICjCAxz4hJDG/82stOO2SG4tbhdGd/VO5wfjyLlJivg==
X-Gm-Gg: AZFdTZcQETtxTvUmSvsSWAWUuJ4RoUFlSmmy3xQ1lqvqg8b4cObpEqSp6MwlyVPyY2T
	EF/ruOzc/0UI0e7wdrmlzFuR/PiijcL4cXxpc7Qi8UNRpxoJ4x1syRntXojAhzc1+39vNeFquRO
	ntjVtninPaUIypwZbDMhimtQCbXOm6wrepZ3BdJnd5CxzX3DRuezrSee95OzssKxUwckOaQPgu9
	yv+diPKpzIVW00Qv4czgEYHzMX8HXhOBMJ7D4oOC7F1ITwODD3F34sYfHsj628nxerIyNiQvNkh
	9Vm9Hv275c6t+wKX8yp+VrRZ4BbzLyiTjcHLPSvLiGbEONO1fbrUEluHqHSEbfQ/Lqt1dNXRXPA
	Tr3pVFvC1Wzv4w89Zq+gxVfZKeS4Uu5L88Lk6uTKiXqz+qTlWiAFtU/tttdJrApDXJpy8/5qAIQ
	ILO76ng34PvXabNA==
X-Received: by 2002:a05:6372:4584:b0:425:4e22:8b14 with SMTP id adf61e73a8af0-430dd61392dmr8422052637.36.1798095753336;
        Wed, 23 Dec 2026 23:02:33 -0800 (PST)
X-Received: by 2002:a05:6372:4584:b0:425:4e22:8b14 with SMTP id adf61e73a8af0-430dd61392dmr8422013637.36.1798095752855;
        Wed, 23 Dec 2026 23:02:32 -0800 (PST)
Received: from hu-raviravi-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d08f7c0sm13001120a12.1.2026.12.23.23.02.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:02:32 -0800 (PST)
From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 12:32:06 +0530
Subject: [PATCH 2/2] ASoC: qcom: sc8280xp: Add Seca sound card support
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
Message-Id: <20261224-seca-sndcard-v1-2-5591d3c2f757@oss.qualcomm.com>
References: <20261224-seca-sndcard-v1-0-5591d3c2f757@oss.qualcomm.com>
In-Reply-To: <20261224-seca-sndcard-v1-0-5591d3c2f757@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>
Cc: linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org,
        devicetree@vger.kernel.org, Ravi Hothi <ravi.hothi@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyNyBTYWx0ZWRfX+MUJDmKEoyU4
 TixQ/lj090kc+t25xsitgeyfKR2/j1c6Nhrf4+I4x/ypL8Us3ZC3hHSbV2dJnwThps69a6yTkyP
 yUWue++t5isuJs80X4MDbKfleLZ1ZQU=
X-Authority-Analysis: v=2.4 cv=ULBIjyfy c=1 sm=1 tr=0 ts=6b2cc38a cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=Kfxja0Zpdc2GUCkUS18A:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-GUID: 4EavKYqfkAKEy2DyHwKvCj-5rMPmos7N
X-Proofpoint-ORIG-GUID: 4EavKYqfkAKEy2DyHwKvCj-5rMPmos7N
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyNyBTYWx0ZWRfXzbsji7v5C0Ee
 VLbQdZXAg7yAIs8a7UDr2wDnZCYty8RE8egGryRS1U75rCzqGHaj2SgFrm+pCaU1AIwi2RHPfw5
 tc1aEuudHWm2poWWOu7JOW99LF38gGg3Pnl/CgNuJELXQP3XhEkPf/jbOEmyXqhAPWhpaahVK0/
 VqiTMcWn00hMjGxfUpGCI8rHP0YcW2dUZUkzpkJpJL68cs4gh/Y4jx2FaRc1MMmu8q7Yw44VLCv
 eQcOnY1yh/9qtRMU13LW4PqUjhxdQR4n/aIkyVkQyH8uj+nO2Hz54VQwFHWpJhw/p/5HRNmd+/s
 aU7Gbf4rLVbQROOBtdfOUmTY9UtJ4o44TeDiKKwyw9u9cQlwQApxgMi3GiHpfEGsAbBxHybwF1Z
 xPAqMTZNe5Z/ArYKfShjCwXL+hACcSnTH8gPqgrQsIEEuildWJF9H6HAzcJiPZCnLu+3jL9pkUw
 k5p/WY0ABwl3rHMPtsg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240027

Add support for the Seca sound card by introducing the qcom,seca-sndcard
compatible and associated platform-specific data.

Seca is a derivative of Nord and carries the same audio configuration,
so reuse the Nord initialization callback.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
---
 sound/soc/qcom/sc8280xp.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/sound/soc/qcom/sc8280xp.c b/sound/soc/qcom/sc8280xp.c
index 89f14d435005..afc8d8f2c8c5 100644
--- a/sound/soc/qcom/sc8280xp.c
+++ b/sound/soc/qcom/sc8280xp.c
@@ -845,6 +845,15 @@ static const struct qcom_snd_soc_common sc8280xp_priv_data = {
 	.wcd_jack = true,
 };
 
+static const struct qcom_snd_soc_common seca_priv_data = {
+	.driver_name = "seca",
+	.mi2s_bclk_enable = true,
+	.codec_dai_fmt = SND_SOC_DAIFMT_CBC_CFC |
+			 SND_SOC_DAIFMT_NB_NF |
+			 SND_SOC_DAIFMT_DSP_A,
+	.snd_init = nord_snd_init,
+};
+
 static const struct qcom_snd_soc_common shikra_cqm_priv_data = {
 	.driver_name = "shikra",
 	.dapm_widgets = sc8280xp_dapm_widgets,
@@ -962,6 +971,7 @@ static const struct of_device_id snd_sc8280xp_dt_match[] = {
 	{ .compatible = "qcom,qcs9075-sndcard", .data = &qcs9100_priv_data },
 	{ .compatible = "qcom,qcs9100-sndcard", .data = &qcs9100_priv_data },
 	{ .compatible = "qcom,sc8280xp-sndcard", .data = &sc8280xp_priv_data },
+	{ .compatible = "qcom,seca-sndcard", .data = &seca_priv_data },
 	{ .compatible = "qcom,shikra-cqm-sndcard", .data = &shikra_cqm_priv_data },
 	{ .compatible = "qcom,shikra-cqs-sndcard", .data = &shikra_cqs_priv_data },
 	{ .compatible = "qcom,shikra-iqs-sndcard", .data = &shikra_iqs_priv_data },

-- 
2.34.1

