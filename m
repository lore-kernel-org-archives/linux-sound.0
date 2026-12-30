Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798613172;
	b=1ZlVvbGc26YyDszeGZAei9yPo0gdlxoruhAFX18cziz+ve2nzKACJ62ESit+HzeHnCVA
	 pRn4DbkY6Xlhid4yFyFVMZkJv+Klp+vGyWiadXtey35nPPGMQr6Xvj0189638ZHQWiqdT
	 6XtDtUTXKmYg/ek8M8/L2puEhrYXQ8Or0Jn4VbaDLfS8+9EWSSX7XcV+YOfKyiYsTpgvK
	 Zsezf+GMA11u9BFwTotkkUgC5PfDV3+evEKK4m5CfjM6BocqfMIhqiD2hiuSMpIWcJJXp
	 T4GrA/nSNtCKNWPSUfKHcfNrPrmrWbVnERedwyKa2aEHXZe6X7UqjbzfBwuFwg93bLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798613172;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Reinject:X-QCInternal:X-QCInternal:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+95+yTYfQPLgpFkQvLZtqmCRHqh3M71KxpiHl4UJOxs=;
	b=hI6UdtfvRINHfNfPYKQ9KKS2zQlep2THf0JbDhZiT4JZ4XA1loTXuBO/aRjigkogQTsW
	 YT7O5rpLEsJKzWb0bJUlrs4lsqzexi1MGTONhbFq+9LPJLohYyXR9QsNHf5S/lp1bN7uM
	 lAg3CWSfT8U2QRIyGlyjtqWEF4jDaeyHjcMJWwEz75Ggd9Q3m3jF2ayVRYnnjP9WipfyS
	 DtskK8tFCq/ovTooF0Mkl19TjG/3YANw5lemrkJox05sEvBODeGY/8J3cmqHOkj7uxQXr
	 3Qlp+l9TV9LLGhfcdZFWJCsm4PBpVJPjzfzrzBRPZJAq6CII6GnK4v7ziHr7byJrzXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FTrMfU2I;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8702C606A686;
	Wed, 30 Dec 2026 06:46:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8702C606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FTrMfU2I
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6a86x1201302;
	Wed, 30 Dec 2026 06:45:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=+95+yTYfQPL
	gpFkQvLZtqmCRHqh3M71KxpiHl4UJOxs=; b=FTrMfU2IxFvkKsfz7C/bmCVT5vX
	lpWnNNeV2kqpSyHnj7q6USDcyp9OT5SISkRylA6/iBCCQkeiqUPIW0HP/AhXadxc
	I65WqsASK/tfBvEOgFILA6EWkTUwAgjwaF7uIBoWk5tLtTSi6vTkkpHw2DL326J5
	Ym3cmPAcfCNCA+Z7XmyK0yP1WUUxFLioMk+IXe8X8DlkaoI2DC8IOdczsNjAw5G7
	SES2JL6uwSj7jxbJgnFvIT0oe3FFSBWbt0zT/W1Q15xxRlWkpXhlZ+LJ6r0lV4fT
	MwlD32y77SkLWPXBwvPRodJijugcB404RRKDQQTxWa7Ltlc7mveZJLn0ovw==
Received: from apblrppmta02.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjn89r7d-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 06:45:59 +0000 (GMT)
Received: from pps.filterd (apblrppmta02.qualcomm.com [127.0.0.1])
	by APBLRPPMTA02.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6juOf4183359;
	Wed, 30 Dec 2026 06:45:56 GMT
Received: from hu-devc-hyd-u22-c.qualcomm.com (hu-ks5-hyd.qualcomm.com [10.147.255.18])
	by APBLRPPMTA02.qualcomm.com (PPS) with ESMTPS id 6BU6juQS4183352
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 06:45:56 +0000 (GMT)
Received: by hu-devc-hyd-u22-c.qualcomm.com (Postfix, from userid 4763723)
	id 71576684; Wed, 30 Dec 2026 12:15:56 +0530 (+0530)
From: Karthik S <karthik.s@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>
Cc: linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org,
        devicetree@vger.kernel.org, Karthik S <karthik.s@oss.qualcomm.com>
Subject: [PATCH v1 1/2] PENDING: dt-bindings: sound: qcom,sm8250: add Talos Lyra EVK sound card
Date: Wed, 30 Dec 2026 12:15:52 +0530
Message-Id: <20261230064553.2583087-2-karthik.s@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261230064553.2583087-1-karthik.s@oss.qualcomm.com>
References: <20261230064553.2583087-1-karthik.s@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNiBTYWx0ZWRfX3S9uxF+rm43q
 QJkykxaehGfLfSVA5//ogOihqCilIsVTCPnQBYKaBOcwt+fKY7xS/J00dFZTZHsvwSyKwAsGAAC
 0MzvNbLNhOLRR5J34TvfRb6Yu8PcTOF3phMBq35GgsaaR1AT9UsH3Hu24GKlcA1IsanDk+tIl+E
 U2Ou7Ky9LmEh+jwE09dFqgQCRf170hc0f3Z+6q3RULzWJLHNaWTZ3v5deqsoVRd1X8ZPFNt7C+z
 maIRgTuBEmLFHEZlsiKRFGissyQvajvNIDHAypuZNesdp5bOTKfd3DUDcM7jiro68ebHaDebHSW
 inTbBw8UZ75cPNhw+pV2PUqjjNHhv2C2ftX0G16OYKauovYKDOj1ketPAEQ/qjAAihXeDjfPO5M
 fy4yKO9Ig3apwvUORb0KWutcY4lN/AMWCnW36dJmgs97LZxCgRgW3UQpuBjxh/azm103Vd5UoDs
 jzl1oDNnASfV2EtrRhA==
X-Proofpoint-ORIG-GUID: V04ZFsDge_x7y66WruUNNVKi4cD5aD1w
X-Authority-Analysis: v=2.4 cv=Vru2kO2n c=1 sm=1 tr=0 ts=6b34a8a7 cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8 a=mITDVRH8rqty5lmV4ZcA:9
 a=zgiPjhLxNE0A:10
X-Proofpoint-GUID: V04ZFsDge_x7y66WruUNNVKi4cD5aD1w
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNiBTYWx0ZWRfXxC0kVGY4jp8x
 wHfgoUlFd6+5VJGbEBd2JzK/u4FC4L6h5XgV4QSWtmMNwG27YC1Cr75G9p/oSp/p3osTcSqdx83
 EWscylZK0gps93BO7PPvk5gBef9beRk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300026

Add compatible string for the Talos Lyra EVK sound card to the
qcom,sm8250 sound card bindings.

Signed-off-by: Karthik S <karthik.s@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/sound/qcom,sm8250.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml b/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml
index 2b8ee6220d23..4906d5a309d3 100644
--- a/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml
@@ -65,6 +65,7 @@ properties:
           - qcom,shikra-iqs-sndcard
           - qcom,sm8250-sndcard
           - qcom,sm8450-sndcard
+          - qcom,talos-lyra-sndcard
           - qcom,x1e80100-sndcard
           - thundercomm,qcs6490-rubikpi3-sndcard
 
-- 
2.34.1

