Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942196;
	b=M7+NZr5NZEReRuVYf9yk32gT1zE/jttZ/zzZISqQyIfH8/eAIsODNhjkCciE6BW3s1FX
	 6CanqAKZJXkJAHCfyPH0RhwmaRsMzkRjIwfgEdK1fXDffk8DYQ3Fx1KbHemH8/N7H5HXK
	 5XKM+FGS/ulY1qLGSvdW8qbxQAMKUUiEJ2nNi/qGCcgjKhuRcPk48fHsfvGPlp3R9B7SO
	 JpuLRWz6iuc8JMNPxULfpHs/y6ILbz14aO5E4cAZA8XDQgUm6+Z2IUOhnCLTuGTrr3lru
	 b5f/KsNp5wOkLs8eBM/ZIhOjKDmxl2yKb+YuYH3x5T/AEsWy9HrKdagXg5CYY5zG6Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942196;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Reinject:X-QCInternal:X-QCInternal:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=L4JSFqHNDdCXOvMjuwIyVFOsLfQNFTkomh/D0+XmNoI=;
	b=0CwcqI72tBW8mfKYt2o2mQCdMzaxZFiH7GoTMVs4vO3jsFSR41RbgVF5Mk9Y6QZBFE1P
	 lAd7Wk5eaWPIjN66/6hRTPu+8/KPI0pbIgiwlm+ZfZELZIjl1+4Gj7rW4eeWpD8B+2piP
	 xUOFC6/2gHxpvDAvfRe1TN/aHdLR2Gy0u41nK5LW0LNEFpyMWBjAoOgt0A7MVr49xaF/j
	 nRbP289tMX1wmIEaiWPkgGsFwcF9n78k5FW8HznM7A17srH/uKG4kzdi6JXlvGF/K34uG
	 qkZEygyZWV7Rpbeckt9Pcoage/2fjITB0TDtdBX8I9nUhSi2wd0/PTV6BmwMyNWGFOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Eby7ZKPw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26E43606A687;
	Tue, 22 Dec 2026 12:23:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26E43606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Eby7ZKPw
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMB3TcR264884;
	Tue, 22 Dec 2026 12:23:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=L4JSFqHNDdC
	XOvMjuwIyVFOsLfQNFTkomh/D0+XmNoI=; b=Eby7ZKPwbtihli5dZhTmr597UVp
	+zE7awQzkD8Lm+6o5CVEUKJXQ3FRefzYbkfl4lP2NXX3Z3kDvpu2szKgfdw1dXch
	PAw1lYihrrRIxK/4uhhvP94D/CKi3jKXXXFCgvWaRuDtgHEhnqQMco7oJ14YzINK
	du7zCdoTIxKy5HzeZhtTgRzLenH5MSoHom2e7OagzCM/ek0TAFoW808tRGasRWys
	Z8tHhQQ3o3vQ7NfXyl76xTfo3qUd398YApLeUcKM3OUL6RfMhh8CFsZWyrYRnIHK
	5lnIWDRnYGCVPrMAebd7tJCTXmnltOtd2uqAQZG+8+Vn1BIlZj2qVv3TxZA==
Received: from apblrppmta02.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqr0dr7tp-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 12:23:04 +0000 (GMT)
Received: from pps.filterd (apblrppmta02.qualcomm.com [127.0.0.1])
	by APBLRPPMTA02.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMCN23H3114640;
	Tue, 22 Dec 2026 12:23:02 GMT
Received: from hu-devc-hyd-u22-c.qualcomm.com (hu-ks5-hyd.qualcomm.com [10.147.255.18])
	by APBLRPPMTA02.qualcomm.com (PPS) with ESMTPS id 6BMCN20V3114635
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 12:23:02 +0000 (GMT)
Received: by hu-devc-hyd-u22-c.qualcomm.com (Postfix, from userid 4763723)
	id 581B2680; Tue, 22 Dec 2026 17:53:02 +0530 (+0530)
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
Subject: [PATCH v2 3/5] ASoC: qcom: q6apm-dai: Add 32-bit sample format support
Date: Tue, 22 Dec 2026 17:52:54 +0530
Message-Id: <20261222122256.2708126-4-karthik.s@oss.qualcomm.com>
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
X-Proofpoint-GUID: ZGhI7QjuzARDgSqSnxnShorHCG5cESXO
X-Authority-Analysis: v=2.4 cv=Lq0HWXdc c=1 sm=1 tr=0 ts=6b2a6ba9 cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8 a=0GeEMZVGUYcv1euD6hYA:9
X-Proofpoint-ORIG-GUID: ZGhI7QjuzARDgSqSnxnShorHCG5cESXO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzMyBTYWx0ZWRfXzlJRlKCqY8O/
 +578qc1rCoC4sOYiBv9FnD6Lg76x5mYhir+Nt0kRAs75Uoxc+fHvYx9pFJHphsWNP3wHdzx6E6m
 adnn5dPg3DYO3YeuMhtTDfNSQLHM/OU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzMyBTYWx0ZWRfX3tbuo8kMZ8CK
 2s+ioLqLeaDmRPhOxJPZ8ySu042mMxqZ4NTkdKiWw2bus3fJwa5JfWZ6k22kJokofQE3u+IKG4v
 BsmX8EaUrQYuvaDcZE4qyrhHQa5rdUjPnD/qPRP8CuT5XeKestHFmz28xCBjViFTI4HOgXek2RE
 iBinpFu0k2T8MciSYNMbFYkHVI+t47CKmRKM/ymojof+fRHXC1jb2D0J9Je/UQa38ejsvxmYMZ8
 OeVCkL+aPqg1EUAsz7vs9sNr4OT9xJKZmQki8o1QjEuRnKpTmrphhgrKrByUsiS6q8nUPvYaYuK
 nv1T4+3pBQ+lJXR2hueYH6PPZ4hXBXSDu+PRDMO8I+COk1u+peMoxvHdR6eF9Ree5GGJ47ELF7H
 UM7fm3GoKX/B40Q9eoyGbvh2jzQdh+Cnw23xnc80d06z8Evilj1ABikVEoBZ8zi/zOARsFPFnND
 nOdVXTz2ip+NrRdpjWA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 malwarescore=0 phishscore=0 impostorscore=0
 lowpriorityscore=0 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220033

Add SNDRV_PCM_FMTBIT_S32_LE to the supported formats for both capture
and playback hardware descriptors, and handle SNDRV_PCM_FORMAT_S32_LE
in q6apm_dai_hw_params() to set bits_per_sample to 32.

Signed-off-by: Karthik S <karthik.s@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/q6apm-dai.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/q6apm-dai.c b/sound/soc/qcom/qdsp6/q6apm-dai.c
index 3dcbaa64f2c0..9a5d6f5c79f7 100644
--- a/sound/soc/qcom/qdsp6/q6apm-dai.c
+++ b/sound/soc/qcom/qdsp6/q6apm-dai.c
@@ -202,7 +202,8 @@ static const struct snd_pcm_hardware q6apm_dai_hardware_capture = {
 				 SNDRV_PCM_INFO_PAUSE | SNDRV_PCM_INFO_RESUME |
 				 SNDRV_PCM_INFO_NO_REWINDS | SNDRV_PCM_INFO_SYNC_APPLPTR |
 				 SNDRV_PCM_INFO_BATCH),
-	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE),
+	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE |
+				 SNDRV_PCM_FMTBIT_S32_LE),
 	.rates =                SNDRV_PCM_RATE_8000_48000,
 	.rate_min =             8000,
 	.rate_max =             48000,
@@ -222,7 +223,8 @@ static const struct snd_pcm_hardware q6apm_dai_hardware_playback = {
 				 SNDRV_PCM_INFO_PAUSE | SNDRV_PCM_INFO_RESUME |
 				 SNDRV_PCM_INFO_NO_REWINDS | SNDRV_PCM_INFO_SYNC_APPLPTR |
 				 SNDRV_PCM_INFO_BATCH),
-	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE),
+	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE |
+				 SNDRV_PCM_FMTBIT_S32_LE),
 	.rates =                SNDRV_PCM_RATE_8000_192000,
 	.rate_min =             8000,
 	.rate_max =             192000,
@@ -641,6 +643,9 @@ static int q6apm_dai_hw_params(struct snd_soc_component *component,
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
2.34.1

