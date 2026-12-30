Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798613168;
	b=pez0WnQtLKX0iCPPtl6cA/QpJDD9yHOHu5n07NSnTUXKNtC1CnZ4L1ebfc7msT3r30Vl
	 6xdk6pHmWdkuGzHIsy/UTq2U0QIRoNTgD0iYgDJY25tBS29/0OYMVkQeuL/Mdghnlsnti
	 Xs1eHuUzaF2XNqcGMyRihYicm1Pw90UmxWwdjQjTyL7hyB0ec4zFZ0qpDEXhLj4vIDEyh
	 0YawRkye+MQdok4+Kaesgf4a6k1AU6Dilch2XQerxRemz33+7q9EBZ9F7KCvEG5LdAWXY
	 stzm3/mSd7mUyhBEVlCv+3is422qBhmBE6C7Ob7ppu3xy9iTtyUZQyHRoreicFV2wMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798613168;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Reinject:X-QCInternal:
	 X-QCInternal:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=sL7AH6xpvownKCTl+iUbC62bdFdvh4DWxRIxpM+9H+c=;
	b=h5EaQriqXXfYTQe2oyXKcXy1JBgT+HYcoZ9maTkign6AzBlKtkgCcvVPhEGHlXogq0KX
	 KkN6hFAeVHvA6iKwfHf6ywuqRfkuYlDa3rijHcXx+sbnSGis4WYposHGcZhwks5KrdHJo
	 RaTM/XPz8cI5FOmHrs4lTRltCKl44Qd6owitEwxKT9su+wGc71BAzEqukQfHTYdTfmNvZ
	 rjlzp3XjflemGjIvby9+pWrzzLtTPvACAW4yCdemhEvCsRCjlIEgXorqkZd2ckWanf2od
	 8/qpr5D4OdQJwRBR6Wg973P/khIbI89XLXbzQI4yZFjDk/0xbdLI5idpi6yh7o92Xgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pKnZw5op;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E57B7606A31F;
	Wed, 30 Dec 2026 06:46:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E57B7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pKnZw5op
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6aOb92294979;
	Wed, 30 Dec 2026 06:45:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=sL7AH6xpvownKCTl+iUbC62bdFdvh4DWxRI
	xpM+9H+c=; b=pKnZw5opPbv19vTril7a4VDGm+W0mFAlkEqgwr+oJIlJXhWnVXb
	T2X1YAOnQ3f+cJBkQwrdgFhUnm0xdTkf8O67ltCMD2N3Em5PmEm8wABiV2ndRvaa
	MF2NDbkPvHHrj5Ak0viyGmDibxdGmP8vBUGBdMYdCjv5BmU14FpqfHT20wCAgzY7
	NzajhOjtKyhH1MZB7sTG/REZuoquG8/pcU79J2nWEXEXf1NfsoWOAfBkRmlZ+chC
	ZNTSroSbH1ByHFMXc7BPghxRgvscbcqLNUxUnoG7Ffa30yxfhokvZDvuAYCRSoDa
	mg8X2za8kY7UFhaesoKfvfD7blGBdBrJP1A==
Received: from apblrppmta02.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvf89jct3-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 06:45:58 +0000 (GMT)
Received: from pps.filterd (apblrppmta02.qualcomm.com [127.0.0.1])
	by APBLRPPMTA02.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6ju9E4183339;
	Wed, 30 Dec 2026 06:45:56 GMT
Received: from hu-devc-hyd-u22-c.qualcomm.com (hu-ks5-hyd.qualcomm.com [10.147.255.18])
	by APBLRPPMTA02.qualcomm.com (PPS) with ESMTPS id 6BU6jtDM4183333
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 06:45:56 +0000 (GMT)
Received: by hu-devc-hyd-u22-c.qualcomm.com (Postfix, from userid 4763723)
	id D5E95684; Wed, 30 Dec 2026 12:15:55 +0530 (+0530)
From: Karthik S <karthik.s@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>
Cc: linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org,
        devicetree@vger.kernel.org, Karthik S <karthik.s@oss.qualcomm.com>
Subject: [PATCH v1 0/2] ASoC: qcom: add audio support for Talos Lyra EVK
Date: Wed, 30 Dec 2026 12:15:51 +0530
Message-Id: <20261230064553.2583087-1-karthik.s@oss.qualcomm.com>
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
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNiBTYWx0ZWRfX27ua6LyAQycS
 uBZPDjpWfX5cok0kPjoajti25VP3HBhZPSceE4eRDy4WWZajx2/AakncXmZO6zR1dtuxd+bw95R
 Y/99puylNBzVIOKXkX2VNrkXbc2NFGguO2pkQxGPjdnsJ+LnC/OSGRjsCKvxxbpOhKmkwPFDnxj
 g4ZHK6PJvRxY4h6Ha3Kkp8YUyCSTSYCpwY9KBVDjq2MLR+ebUKBth1KfzOmcxSK4cTTRZAZum5P
 KyBxroQLTMqcpofBCErIYknHCp0u5Zv2YRD8W7NFyaWXJl7mB0yIUSl8/d66amsjBV6PyIOjx8P
 lCUjYFfH49aHABuvdnlobNBjk3ggeok7gUhxECIOxPfzVIybTi9XX0b5YzdMyxmaUugUzXIEQt0
 k5Z+VkLpBCJClWF1NMLORQgk799F35Uy1cGZVWPuUndBXaSHplfvpiiExHARbHmGLz95tR6fvnK
 8OgSlep8nZZLvwRaoVQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNiBTYWx0ZWRfX9DhpmMkX/k5k
 I7ibvu7ful5TITdiQ4T9jkxV+P7iAsp74vI3BiWilDswYJjyi4COBiw1f832riOD/EUaZABiiEg
 Ck4cqxmdJsHiHWqp6UEIHIF6F5yGbu0=
X-Proofpoint-GUID: iE30wQpy-rnuf66uX4a1S9DzLRHdLKdf
X-Proofpoint-ORIG-GUID: iE30wQpy-rnuf66uX4a1S9DzLRHdLKdf
X-Authority-Analysis: v=2.4 cv=LPzz05W9 c=1 sm=1 tr=0 ts=6b34a8a6 cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8 a=cI1C4S7KPy2StodkdHAA:9
 a=zgiPjhLxNE0A:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 bulkscore=0 adultscore=0
 malwarescore=0 lowpriorityscore=0 spamscore=0 impostorscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300026

This series adds audio support for the Talos Lyra EVK platform, which
is a QCS615-based System on Module paired with a Lyra carrier board.

The Talos Lyra EVK uses a max98091 codec connected over Secondary MI2S
for headset playback/capture and an HDMI bridge connected over Quaternary
MI2S for HDMI audio output.

This series consists of:
  - dt-bindings: add compatible string for Talos Lyra EVK sound card
  - ASoC machine driver: add DAPM routes and codec configuration for
    Talos Lyra EVK sound card

Signed-off-by: Karthik S <karthik.s@oss.qualcomm.com>
---

Karthik S (2):
  PENDING: dt-bindings: sound: qcom,sm8250: add Talos Lyra EVK sound
    card
  PENDING: ASoC: qcom: sc8280xp: add support for Talos Lyra EVK sound
    card

 .../bindings/sound/qcom,sm8250.yaml           |  1 +
 sound/soc/qcom/sc8280xp.c                     | 30 ++++++++++++++++++-
 2 files changed, 30 insertions(+), 1 deletion(-)

-- 
2.34.1

