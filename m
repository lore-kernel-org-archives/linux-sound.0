Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942196;
	b=D3++gUtMP2T/oYj4FIa0fSX9JDxRyyMlXZ0MZn50MtHZi4KO5iCUfcpizlAD3gcV0k3s
	 X0hgZBAVYmjyxOC1wbfsoJq1PxGxCA0XAVk6lfw+nBb8RpGDVaq+bnhSTprt09wRZ0eAN
	 VG3szmA2R3vjH43AY6X2pYaG5KSjENBBtPU0JBwNe6Oo7sOfdsifbAHxlD8D7Yqax+xih
	 AgTOyCgUaleDOAAcrfbzuC0iFhCFs6GFJbE4XIA35Y9w3yP0/lGLVUJal/vStDR5I9bfe
	 dC+Gwpp1UNPCMJiCysJJwMpVYh6UeU7v+A+FRm/1m8pJKr0c3w+CCQvs6Q/Q8xGdthA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942196;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Reinject:X-QCInternal:X-QCInternal:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Y/uXowFimbj+BuEV9k0mf/fzqMr1Osc9gTiZYCh32M0=;
	b=4u+FwmyrNBROg2sPM/cRcTJwl8yXlDM+h6aOjygheo6skcMUyoCpsVpwA7BuRoMf6Dj/
	 yMZIVdmXOMXjWF92x/u22zHWBU/EwbTUJXE0sJzC7+BYatE21BuAMxKFtP4/c0+xE2f5O
	 /FxKA2Xy36eVEGGsDr1btj1cV0eXleLGBIHsJS52cnpKaBnkSvelBVbqYi69X0Lk2n7ue
	 RNH3X5+aAigf5dBG9L/4COW9dZufmHh885t/JNTAW82GaqhjSTCF0sOqTFy+tbvuIv3+0
	 dnJP1rV3o7LuJeX7n7v4qA+dg9o2sOYnANt5MlP0v+h2dX1RzMow0DR52r31a7sCvVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WGwQo9i7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BCD6606A680;
	Tue, 22 Dec 2026 12:23:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BCD6606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WGwQo9i7
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMB3Rtq264851;
	Tue, 22 Dec 2026 12:23:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Y/uXowFimbj
	+BuEV9k0mf/fzqMr1Osc9gTiZYCh32M0=; b=WGwQo9i7g0FERnSuzYWwcGcu7Of
	xW+uiMcl75lUwCfaKiHOwZCmlefMZlfAUIEQnIAy+WCuEzavi3fjOGo1DVHSZ7VC
	ZfS9Iz9+eenYIfsR+ckiboL6xWNDY2bC+F+twzxtruAn5uqAmDOGWIczSXEQYMEm
	bVq4rHvHpTG9E511OkyI51+7wXRcOU1CGd9s9dbQgJmG3dm9M4yzNJXyEdTdnWlf
	a4VaNvoNnCYt5i6STmMJy6cFzp9Iw7JxNv7NEk+frxhJXMuf18gq8LPh5/c8+Dzq
	t+GcbhiVj5C04qhAojpQW5L2xxcBMrQG5bpFEoPxRYil2h/ZfrLoHvAl3qw==
Received: from apblrppmta01.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqr0dr7th-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 12:23:03 +0000 (GMT)
Received: from pps.filterd (apblrppmta01.qualcomm.com [127.0.0.1])
	by APBLRPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMCN1Ok907508;
	Tue, 22 Dec 2026 12:23:01 GMT
Received: from hu-devc-hyd-u22-c.qualcomm.com (hu-ks5-hyd.qualcomm.com [10.147.255.18])
	by APBLRPPMTA01.qualcomm.com (PPS) with ESMTPS id 6BMCN0ri907403
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 12:23:00 +0000 (GMT)
Received: by hu-devc-hyd-u22-c.qualcomm.com (Postfix, from userid 4763723)
	id A1805680; Tue, 22 Dec 2026 17:53:00 +0530 (+0530)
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
Subject: [PATCH v2 1/5] ASoC: dt-bindings: qcom,sm8250: Add shikra-iqs-lt9611uxd-evk sound card
Date: Tue, 22 Dec 2026 17:52:52 +0530
Message-Id: <20261222122256.2708126-2-karthik.s@oss.qualcomm.com>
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
X-Proofpoint-GUID: o9BsRLqBlAwoHZ551Csbgz8zO7CMx3va
X-Authority-Analysis: v=2.4 cv=Lq0HWXdc c=1 sm=1 tr=0 ts=6b2a6ba7 cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8 a=Kr7UilKEb8mNUCK2-PIA:9
X-Proofpoint-ORIG-GUID: o9BsRLqBlAwoHZ551Csbgz8zO7CMx3va
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzMyBTYWx0ZWRfXz/t7Kvi/Ul6D
 +jLt/6intK/pZTHdhgVQNfMqcfT1Mc92/tRDN+uIWxEsohd7orEhgxv6DElgYxdhlWE+38A+fRX
 9qAcUjKW3rDr166CQOmoAnjy/fysQEs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzMyBTYWx0ZWRfXxYBNDk5boYVR
 sMHU4NSq0ZczsWL6YvNTTdUZNAluAGiecsIuwbDHMdHSB9u+AK5pWtI9kuPkrDdvz3PWedZTbDY
 RQRxo62aND9HszTpR72VqCoqGrRNQ924xZt1CTw13IujCkVM9cSoDKdhH1e2A4acwwM/4qD09vH
 JWN/Yi2Z5zXVZJ79ve34deEdJFlB9WuIpGZ3JIanpZ3VDsvL84nCt7248gmkiUbf893Djdxqnsu
 qB3zj10Te7X1VLXaktqPxLRs6grmIC3AYZ92Pu4QMvrb/4MvvZASlvvLl042kboDEgCs6o5v44N
 wvOKY7hNgKcuKtyI4GwoFRwMDeP/aTqhTXtBLqx+4Yyiby4Tpj8joqR0+gQRff2Hczjb9lJMySu
 uZKdLrQjO1bUJJt9jJT/JhNAqVV8moqnonsHqJNUTvuPIpJHTOIcVC1YyT8dy46sUlYm8Cm1zlP
 RAeh+KIU6iOaoqLJbjg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 malwarescore=0 phishscore=0 impostorscore=0
 lowpriorityscore=0 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220033

Add the shikra-iqs-lt9611uxd-evk sound card compatible so DT can
describe board-specific audio topology. This Shikra EVK variant does
not use the MAX98091 codec as the base shikra-iqs does; instead it uses
the LT9611UXD HDMI bridge as an I2S audio codec. Describing these
variants explicitly in DT allows the machine driver to select the
correct DAPM routes, controls, and clocking behavior for each board.

Signed-off-by: Karthik S <karthik.s@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/sound/qcom,sm8250.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml b/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml
index 26a7292c87fb..7a6f3a1a75f4 100644
--- a/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml
@@ -58,6 +58,7 @@ properties:
           - qcom,sdm845-sndcard
           - qcom,shikra-cqm-sndcard
           - qcom,shikra-cqs-sndcard
+          - qcom,shikra-iqs-lt9611uxd-sndcard
           - qcom,shikra-iqs-sndcard
           - qcom,sm8250-sndcard
           - qcom,sm8450-sndcard
-- 
2.34.1

