Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942197;
	b=fEDia/Oz0CXs/i12gUY2RHV6jJmPPOu6Q922brtcIiGsrjT7j1H/dWp1Ieuy9xgX/07B
	 p68yLyq1/0M1j97CJnCQ8MWc1DTjx4VvFnjHdWWTgohTFpem2o9V5yhXKnzt+mJe+eZTP
	 s1tOB9t4wtYdVH3+2EFforjqtJrObmjIH4ZYop5kORApsjB8Z97zXK7Xs0cLwdZ+COP0X
	 JNI0mTBHrFO3gk/jsHc4dnv9IK6qlw7f4oVX/sy2XOWDaMh6WTP2FypqLvxJisU9NW10U
	 3NV0HyzTRRXqAwjN4fNw1wP68Jq5olX7ACI1p6akh/NjH+CzUDBMaiNfci73SNR23uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942197;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Reinject:X-QCInternal:X-QCInternal:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qrvlaCgbVQQ1jok2OcHg0xhbe9LIrXW03MuT9+fkARU=;
	b=Ey7M9VSq/3Tkd7bcQM2vcSWplMWAric1ixyNiT5qpM5HC2yGsRCDHDcDHGbrgiVSuvqK
	 xcPo9SxxhnOZUsRe5wPMFtpfS8O0JzQR1ieICE2LuD5cjM8gT+zu+R/ovWdVQS3FPf3tj
	 yQRsUavjKt3q+/1MewLktLkGZnmxyUsRj8yjSK4Bin7DFjQahQE8ckZf59BhzBWuum7s2
	 mZBdkkNJa+LO1JHRXaFe/m6JvuQVRtAzBFPLyiZmiGSSiishygu1b9BrkLENv/v0jGvb5
	 tRCEF1AvTOAH86GEwGAxNBp65Bm0htU2w+I2wClerYsIeG6Mtg5vZtmFjCZbqk3HBxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rskxvx04;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22708606A683;
	Tue, 22 Dec 2026 12:23:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22708606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rskxvx04
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BKFj3260018;
	Tue, 22 Dec 2026 12:23:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=qrvlaCgbVQQ
	1jok2OcHg0xhbe9LIrXW03MuT9+fkARU=; b=Rskxvx04N4P7p5Q3tMWQn1pFQgh
	lw0oD0DKRLjCAezORkbYOsv0ehHoPojCVkS7V/DHc4W1+xhc0tKC9iMPCMCpoxSD
	q6PdCpexVYPKj1/opwEDvv8sX75b+Ct9n4a4w62UIGP6WemoEEzFVsBKQFmPuo24
	/szJ83wbmoWiyvJ4CsHfoNfd5EuQrsQEQ8PSkthUCstpqdBdWtVXvALjrkAkKM0Q
	jqz87ku58KoEhzzwnCsXKqAVUMeiDhC4u1TFJcQRkFL9cYt01I3yW02A4az/IfYf
	v08bgKE2FmfBqnzs16Q6Lp5xDf9Wf5ys4lsqw9f1MOnGt3zBL+W6SKpg5Lw==
Received: from apblrppmta01.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbugaqpr-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 12:23:06 +0000 (GMT)
Received: from pps.filterd (apblrppmta01.qualcomm.com [127.0.0.1])
	by APBLRPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMCN31j907806;
	Tue, 22 Dec 2026 12:23:03 GMT
Received: from hu-devc-hyd-u22-c.qualcomm.com (hu-ks5-hyd.qualcomm.com [10.147.255.18])
	by APBLRPPMTA01.qualcomm.com (PPS) with ESMTPS id 6BMCN3ce907794
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 12:23:03 +0000 (GMT)
Received: by hu-devc-hyd-u22-c.qualcomm.com (Postfix, from userid 4763723)
	id 2FDB3680; Tue, 22 Dec 2026 17:53:03 +0530 (+0530)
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
Subject: [PATCH v2 4/5] ASoC: qcom: sc8280xp: Conditionally set S16_LE format in hw_params fixup
Date: Tue, 22 Dec 2026 17:52:55 +0530
Message-Id: <20261222122256.2708126-5-karthik.s@oss.qualcomm.com>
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
X-Proofpoint-GUID: nsu2S0wIaIr_pp0zPl7ftJS0a3Pc6Ud-
X-Proofpoint-ORIG-GUID: nsu2S0wIaIr_pp0zPl7ftJS0a3Pc6Ud-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzMyBTYWx0ZWRfX5+MbRyTXmpCL
 Xb9PTXR3DvBH0+0ClVZIZ0e62FuRGJXJs+6aIjuxZYqBiAFWjurrqyzA2iIowZGGabMzVgFmCU2
 HcSGjz7n2qhbeUKvSWlP5IpVGeH6yMI=
X-Authority-Analysis: v=2.4 cv=R4KWitRX c=1 sm=1 tr=0 ts=6b2a6baa cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8 a=zyXLMBzzrrctIIaRqgEA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzMyBTYWx0ZWRfX/8+xs2Blbdwl
 VBLoCsmG8ne2QJJMnY8JgsI5uOt3uhfXFQm0Ro+huxBwsrLrsf2noACc18b9eyFD+LmpXuyBkKS
 kZz28hoPcJe1Z2o3a2dgNCXjHt18eOmJ7USuPbxH68VksTEjjtu5gnW30S3lh/O+rowoqwFRbqI
 QFYRF0DomQnskUIwafGwjIoEkkVV5F/bWuq03pQvbMJYSh7OX1uCPakjtc5QTKpL/Btr838drrp
 /m5YzgoKRsQgAzr1gRAj1ommG6BUzfi9+7VvWw9VhymtPGpEmBH4amIHD7hejvJh7rxuXm/kE9m
 brOmQwCi4Yiimcpt9oidmNz2EggBITuq9ON8GG8bNVHnkNMBmdefA14i2c+Oc+yLPMsN6r6zTP5
 42Ka7Fzau5eoEu0tNUojrHzC/lFdxoUvDsfjq4irZtWOpzWCxXtpI7NEa90KNPI7dKCAZWAnaNX
 t2pab6OzmOMheNUo5Fg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 phishscore=0
 adultscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220033

The be_hw_params_fixup callback unconditionally forced S16_LE format for
all backend DAIs. MI2S and DisplayPort DAIs need to negotiate format
freely to support higher bit depths, so skip the format mask for those
DAI IDs and only apply the S16_LE default for the remaining backends.

Signed-off-by: Karthik S <karthik.s@oss.qualcomm.com>
---
 sound/soc/qcom/sc8280xp.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/sound/soc/qcom/sc8280xp.c b/sound/soc/qcom/sc8280xp.c
index 80566f6b46d8..e995592ed2ce 100644
--- a/sound/soc/qcom/sc8280xp.c
+++ b/sound/soc/qcom/sc8280xp.c
@@ -326,7 +326,17 @@ static int sc8280xp_be_hw_params_fixup(struct snd_soc_pcm_runtime *rtd,
 	struct snd_mask *fmt = hw_param_mask(params, SNDRV_PCM_HW_PARAM_FORMAT);
 
 	rate->min = rate->max = 48000;
-	snd_mask_set_format(fmt, SNDRV_PCM_FORMAT_S16_LE);
+	switch (cpu_dai->id) {
+	case PRIMARY_MI2S_RX ... QUATERNARY_MI2S_TX:
+	case QUINARY_MI2S_RX ... QUINARY_MI2S_TX:
+	case DISPLAY_PORT_RX_0:
+	case DISPLAY_PORT_RX_1 ... DISPLAY_PORT_RX_7:
+	case AIF_MI2S_RX_0 ... AIF_MI2S_TX_12:
+		break;
+	default:
+		snd_mask_set_format(fmt, SNDRV_PCM_FORMAT_S16_LE);
+		break;
+	}
 	channels->min = 2;
 	channels->max = 2;
 	switch (cpu_dai->id) {
-- 
2.34.1

