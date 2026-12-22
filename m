Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942197;
	b=Ax6sFjw3pko/8mGv7r4/NfmSHty5Jp52xferQVeVPxS++v+bxSP2WgEo+h+Kt71y/a4k
	 GahQQ6Kit2DInRlDy3GGTVtg5TtcdwNOMocEMsiXkVEkRSg+Lm4cd4Drg/l5/ugtLARja
	 5xqHaagHqV/0YP238R0BnL8j/p7ZO7x8UHCPvOoIlVwnZIyJeR/7VqODMKxKZsSkByZfh
	 zuayzPIFcTfr65LLO/QIRLKX79Lwn//S0k6j/KVHXe6Kablt6AXeDOHj/G091hDznX1wt
	 JFsQegfeH/G4r5DPmgg4R9O5p9dNd0fXNIn/mf1moSOixOVTG2sKFXrrrRd2a+0/KDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942197;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Reinject:X-QCInternal:
	 X-QCInternal:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Xv2V54PEGD26KmmkpLbPe+Q0n0cU8VxM8LpBs7xNRUE=;
	b=5bf8Xx6ViLQUYiy+MImk2fS+g5ugu4HK4yOssfsdiYTm6chcDVsAlRoYIdfrOHDJosdM
	 DnrdaJUzeBq/1VsD+fPbJuD8tyuDUhV/nQxhYh8qRSMq/N/GfWhf8eoHBU42gQalmdaBd
	 982EI3XoppG2ico6s0N8fYQ6yuMDI2GHzOkKXcryk4VAgWunBhei4f7HG7rBxO8WwaR2C
	 PhJnCQmlGgNukTqZVdVojl96EMr6CQAPtJLnvE+8twPMY7447tMXnLWm6IyZJRqTQFtpb
	 M5wf3eJrBnCbW2omMBUkCSxAhtArJpdR2o5BJJe8AouzOlB/nPzT59Tfc9O9VscR8Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mjld4bXL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BCBE606A339;
	Tue, 22 Dec 2026 12:23:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BCBE606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mjld4bXL
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BAbM1651548;
	Tue, 22 Dec 2026 12:23:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=Xv2V54PEGD26KmmkpLbPe+Q0n0cU8VxM8Lp
	Bs7xNRUE=; b=mjld4bXLMx9ziLnT0qX+q3R0Ua2BXC8Su0NgHoCAeVeqEZgGJcg
	92v6beq/XrDAqvN5kZCuv9Ikyp6Vr038MjRn92krrG5D4z6w8FJTDfyUqB50Dp+m
	iTF8AECdlaxNf/6IrxY4v4XQOjpVrbeK+OOO4+1IT7L06LYJt1DRtjeFheCBU3J9
	9nrNHETBk8OB46I1t6U88JXhbBoA42fBpvw+8sLEiEK6JszP4qseGQGCDVU7KS32
	vDCrineZCFP4g+3zq6iQb2iA5CUtdwwjbsGT2RM04x28Irob/DdfhqRmVpSLoz7G
	KksHO1OaKoPFHvdy3mcRioQtqP3zSxD5IbQ==
Received: from apblrppmta02.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbtnjrnm-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 12:23:02 +0000 (GMT)
Received: from pps.filterd (apblrppmta02.qualcomm.com [127.0.0.1])
	by APBLRPPMTA02.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMCMxeu3114617;
	Tue, 22 Dec 2026 12:22:59 GMT
Received: from hu-devc-hyd-u22-c.qualcomm.com (hu-ks5-hyd.qualcomm.com [10.147.255.18])
	by APBLRPPMTA02.qualcomm.com (PPS) with ESMTPS id 6BMCMx6L3114611
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 12:22:59 +0000 (GMT)
Received: by hu-devc-hyd-u22-c.qualcomm.com (Postfix, from userid 4763723)
	id 6AEA0680; Tue, 22 Dec 2026 17:52:59 +0530 (+0530)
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
Subject: [PATCH v2 0/5] ASoC: qcom: Add Shikra IQS LT9611UXD EVK audio support
Date: Tue, 22 Dec 2026 17:52:51 +0530
Message-Id: <20261222122256.2708126-1-karthik.s@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: 5UZb3-Uty_DNotd1a-Dyqh-Ezp6IuP7p
X-Authority-Analysis: v=2.4 cv=UNxIjyfy c=1 sm=1 tr=0 ts=6b2a6ba6 cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=c9WM6ccRSLLKApHiMFcA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzMyBTYWx0ZWRfXyK1/6VBwzC1T
 frOT6GtqVfkIgXoBHVG+BDsH16AA5L7oMb42S5m+zp02qO6vOX+OVNgZlnXNB5kQ++1D8fvwubE
 qHlpvSWjB5eh3yztS4hdTCFm6VNBzjo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzMyBTYWx0ZWRfX3V+5v6s54WXW
 U9ZyN3/swfsc6dMSr7bdA6dzZRvXnzm1+YZWyRr1srKU4oCpkYE72/AP0WPmuBwGPAaCwgsVI8w
 41kqpURITZ02NFhtb81B437+qTj/im30ZMV8zKy6RW3DMAyXQ0s8xCk7MAMoH4getKDtMqFsANf
 OddIzsbqwtMytWe9t7QYnfz8j6QNQ11czV36NiTCei0zw152rC4atNb/DZhu4FEI1BsJ8MYS2+m
 Pu/G1mo1Ykoy9opysFfJhv6xK8A+Ww9QHYbWQ0WaR+6zq6MPkpjB6U+YnVa8OCXNFOJC0vQmBOs
 bvdOK/4hvEeZZhrW7HgR4CvrqN/4jJ5tDpGlyjJPP4B0FIt93WBQ0Tr8E1GkT/er0A9J26WTQbm
 rh0bHmyE9ZfpguCZZjaViftFZKVZX44N9xt5y9y4Rqr8wwrjLiPFdQ1YbCBzq/WyjMzK2+HmyS2
 A2Z4UuEdKYvehOc2fuA==
X-Proofpoint-GUID: 5UZb3-Uty_DNotd1a-Dyqh-Ezp6IuP7p
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 bulkscore=0 spamscore=0 malwarescore=0 clxscore=1011
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220033

This series adds audio support for the Shikra IQS EVK board variant
that uses the LT9611UXD HDMI bridge as an I2S audio codec instead of
the MAX98091 codec used on the base Shikra IQS EVK.

The Shikra IQS platform uses modem-DSP based audio processing. The
base IQS variant uses a third-party MAX98091 codec. This series adds
support for a board subtype where the LT9611UXD HDMI bridge takes the
place of the MAX98091 on the primary I2S bus, allowing HDMI audio
output without the on-board codec.

Changes included in this series:
- Patch 1/5: Add the shikra-iqs-lt9611uxd-sndcard compatible to the
  DT binding
- Patch 2/5: Add the DT overlay for the LT9611UXD EVK variant, with a
  label fix to shikra-iqs-evk.dts and Makefile entry
- Patch 3/5: Extend q6apm frontend DAI to support 32-bit sample format
- Patch 4/5: Conditionally skip S16_LE fixup for MI2S, AIF, and
  DisplayPort DAIs so they can negotiate format freely
- Patch 5/5: Add shikra-iqs-lt9611uxd-evk compatible to the sc8280xp
  machine driver

Dependencies:
- https://lore.kernel.org/all/20260910-shikra-machine-v2-v2-0-9bf6bad589d8@oss.qualcomm.com/
  Shikra IQS base machine driver support (precon)
- https://lore.kernel.org/all/20260910231642.1794948-9-mohammad.rafi.shaik@oss.qualcomm.com/
  LT9611UXD DAI/codec driver support

Changes since v1 (https://lore.kernel.org/all/20261022094313.1074873-1-karthik.s@oss.qualcomm.com/):
- Drop redundant example from dt-binding (patch 1)
- Move &lt9611uxd #sound-dai-cells to base DT; sort nodes in overlay
  (patch 2)
- Extend S16_LE format fixup exemption to AIF MI2S interfaces (patch 4)
- Sort compatible entry alphabetically; drop codec_dai_fmt from
  shikra_iqs_lt9611uxd_priv_data (patch 5)

Karthik S (5):
  ASoC: dt-bindings: qcom,sm8250: Add shikra-iqs-lt9611uxd-evk sound
    card
  arm64: dts: qcom: shikra-iqs: Add LT9611UXD HDMI audio overlay
  ASoC: qcom: q6apm-dai: Add 32-bit sample format support
  ASoC: qcom: sc8280xp: Conditionally set S16_LE format in hw_params
    fixup
  ASoC: qcom: sc8280xp: Add shikra-iqs-lt9611uxd-evk compatible support

 .../bindings/sound/qcom,sm8250.yaml           |  1 +
 arch/arm64/boot/dts/qcom/Makefile             |  4 +++
 arch/arm64/boot/dts/qcom/shikra-iqs-evk.dts   |  6 +++-
 .../dts/qcom/shikra-iqs-lt9611uxd-evk.dtso    | 30 +++++++++++++++++++
 sound/soc/qcom/qdsp6/q6apm-dai.c              |  9 ++++--
 sound/soc/qcom/sc8280xp.c                     | 19 +++++++++++-
 6 files changed, 65 insertions(+), 4 deletions(-)
 create mode 100644 arch/arm64/boot/dts/qcom/shikra-iqs-lt9611uxd-evk.dtso

-- 
2.34.1

