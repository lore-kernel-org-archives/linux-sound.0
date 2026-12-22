Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942198;
	b=1C+ujmV9n9TcaBhpkGS9qZi06MGhnoknFe04oN+k8sg7+fYsLL0w4z/uC7AnSAldrQQQ
	 WkRXQ+yI9I4K1I7V5Zkth0C+zGs3cWh/GpPZ3+YRHVruXm4hOgQ4G5Y4NoJJKeHQ/Kw2K
	 05qqbid6x4wgsk8jxRnE+4hYV5EBTcgJS/0RxOVevDavdbuCKJ99lPDk7zaTXw50TyG0z
	 fbkIdphGtATUlChAmA86Gt3H3a6Vg12t3Q/moT3MnKzeFthpc80xMAmCopD80nvW/7ruD
	 jwg8rclLISu0eBjIgSgNDc0ofobOTzcTCZyHtgj/TPo7x6GAHFlMSYZYbwXdVyvPcwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942198;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Reinject:X-QCInternal:X-QCInternal:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=rs478t3tlYzoWEqoEFBJKynkKPSeibYdc/MOF9xfse8=;
	b=zdooP1IvX+wO6jgQVWHKUdS3msw3bbHTtrOL5mxBOtjptd3YBklNVZhks3wS1xrBkRSn
	 u4Pap0HjuExDkrkBAdVOt60UJrej62Zf8R/BYuj0EVU41OKb7v7UpjK5AGdMgKIqCsiOk
	 MA5klL/ZfBlI60Q+GuNsNaqj23X4nH/zCS+OL+uDqF0ajp7LFPWsg18167RInaHHhsguT
	 rBOix7c347coBykesOKXMyPswL5xHAtTIAc4/rqLxkiN8y/ONpqFlOIvv73C0qDd1ydWE
	 8ZRm9gqk6moh54yHRX3a+oKtfs+0Xm67WJ1JM8F0jmMn/pljIU1tafiGT5j3vOwRNFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BqA3DZSE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8484606A68E;
	Tue, 22 Dec 2026 12:23:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8484606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BqA3DZSE
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BBlP1651551;
	Tue, 22 Dec 2026 12:23:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=rs478t3tlYz
	oWEqoEFBJKynkKPSeibYdc/MOF9xfse8=; b=BqA3DZSEBgs/oNU0v5WiT4BNBB9
	WW5w2XR0l8AyntD3QYDVpCKSpl08vBS2fehlk8vSYCFD5Nxlm4MyYgZOYZmEslAM
	L1H/b6HG5QxuXmlKxFg4ug0ib2NvJhHEgqWq8unNzvvFNF8lIQiVq5nqznbF+tcR
	VwUzW5V3NacntYQltLBfIvYPnpqUtSjaf7on628v8cia5sHAyB/yb/zdjB53y4YC
	Tv93aQcuR7E/8LCjqQMPMVQJwfi8GsMT2C0HSRKYSKFRRXF34/5+zR2GCvd7b1Ty
	kCMG9IlY2JvMcoxKvE+5r0Rbf0qOPHieMnDagsYvUdaIazwg17BHdGVB+Wg==
Received: from apblrppmta01.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbtnjrp0-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 12:23:07 +0000 (GMT)
Received: from pps.filterd (apblrppmta01.qualcomm.com [127.0.0.1])
	by APBLRPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMCN4ok907822;
	Tue, 22 Dec 2026 12:23:04 GMT
Received: from hu-devc-hyd-u22-c.qualcomm.com (hu-ks5-hyd.qualcomm.com [10.147.255.18])
	by APBLRPPMTA01.qualcomm.com (PPS) with ESMTPS id 6BMCN4Ri907812
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 12:23:04 +0000 (GMT)
Received: by hu-devc-hyd-u22-c.qualcomm.com (Postfix, from userid 4763723)
	id 11670680; Tue, 22 Dec 2026 17:53:04 +0530 (+0530)
From: Karthik S <karthik.s@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Karthik S <karthik.s@oss.qualcomm.com>
Subject: [PATCH v2 5/5] ASoC: qcom: sc8280xp: Add shikra-iqs-lt9611uxd-evk compatible support
Date: Tue, 22 Dec 2026 17:52:56 +0530
Message-Id: <20261222122256.2708126-6-karthik.s@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222122256.2708126-1-karthik.s@oss.qualcomm.com>
References: <20261222122256.2708126-1-karthik.s@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: ikfKFnvxnBSLl_iITJAfezarbdL1dgDM
X-Authority-Analysis: v=2.4 cv=UNxIjyfy c=1 sm=1 tr=0 ts=6b2a6bab cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8 a=J8V9vG3e9rXIWQFow8gA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzMyBTYWx0ZWRfXw2eUAkcJz7rq
 HdnUjGXG8+neLvvRh4it8LXwl+HDuJiYihSZ2nsfDR88F56x0i6a1Sa+gysGtPM8/9ZdDLm+YqR
 cvg13nGdLpLk7jFFcGGZsMJ3PlMtDfk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzMyBTYWx0ZWRfXyA28LNJzsfcM
 /uwTRJWADaj1v+0+DPb+QZGOvg3gIpPyFnW1di2oKXQTDK0jf+mckcWpoZsEn+GsHlmagQbRAVN
 OJ2sUSdWlflYCaldESKt+3k1/aqfPojZQRc4XinbGQE97NPYCfgEcLnUWdERX6Ut6nHDdjrgUJC
 +VVijWWZbH5HeFZ198LfgHUhGgHiOtEfg2AgISNGxNr7Tuu0dviDq4GXqVzg4xR8g47T6pggKVf
 xZluPpAg259z+hRrIz7PUTO0eWL0OGyWowtteEOKUvtDV/gfgJ025qUCKiNwZtUdaKy7GDTh6z1
 owrg/z2MTE1KNQEmzTVKISblJXSwf6PPL1IEziz+8TkcTfgYRkA7zQQqpCjO0sJTLutO5UYeTBJ
 YjDxGJe62CL0bK9zeDBQTroMgt100yXinUQKi8PWqMFma/Zhdd0Tj60Lal6t6Y7Uk0S2+m2zWUr
 7JNwYPS9SAWTYBxXaCw==
X-Proofpoint-GUID: ikfKFnvxnBSLl_iITJAfezarbdL1dgDM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 bulkscore=0 spamscore=0 malwarescore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220033

Add machine driver support for the Shikra IQS EVK variant that uses the
LT9611UXD HDMI bridge as an I2S audio codec instead of the MAX98091.
The new compatible reuses the generic sc8280xp DAPM widgets and configures
the codec DAI format for I2S with bit/frame clock driven by the codec.

Signed-off-by: Karthik S <karthik.s@oss.qualcomm.com>
---
 sound/soc/qcom/sc8280xp.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/sound/soc/qcom/sc8280xp.c b/sound/soc/qcom/sc8280xp.c
index e995592ed2ce..698b85cde769 100644
--- a/sound/soc/qcom/sc8280xp.c
+++ b/sound/soc/qcom/sc8280xp.c
@@ -771,6 +771,12 @@ static const struct qcom_snd_soc_common shikra_iqs_priv_data = {
 	.mi2s_bclk_enable = true,
 };
 
+static const struct qcom_snd_soc_common shikra_iqs_lt9611uxd_priv_data = {
+	.driver_name = "shikra",
+	.dapm_widgets = sc8280xp_dapm_widgets,
+	.num_dapm_widgets = ARRAY_SIZE(sc8280xp_dapm_widgets),
+};
+
 static const struct qcom_snd_soc_common sm8450_priv_data = {
 	.driver_name = "sm8450",
 	.dapm_widgets = sc8280xp_dapm_widgets,
@@ -842,6 +848,7 @@ static const struct of_device_id snd_sc8280xp_dt_match[] = {
 	{ .compatible = "qcom,sc8280xp-sndcard", .data = &sc8280xp_priv_data },
 	{ .compatible = "qcom,shikra-cqm-sndcard", .data = &shikra_cqm_priv_data },
 	{ .compatible = "qcom,shikra-cqs-sndcard", .data = &shikra_cqs_priv_data },
+	{ .compatible = "qcom,shikra-iqs-lt9611uxd-sndcard", .data = &shikra_iqs_lt9611uxd_priv_data },
 	{ .compatible = "qcom,shikra-iqs-sndcard", .data = &shikra_iqs_priv_data },
 	{ .compatible = "qcom,sm8450-sndcard", .data = &sm8450_priv_data },
 	{ .compatible = "qcom,sm8475-sndcard", .data = &sm8475_priv_data },
-- 
2.34.1

