Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074471;
	b=qtLUk4mZYY1qv5fcnt6wt1izEPgZXvZRl6Mpsqqjkj9cQEiIYCTcSNmHijO4HFCbQKD/
	 zcHa8uueqVP7jkrRz+MDZDCXvqAuZlLLsYBKu1QElAbsJblLxx3HKKP8vxp7o/fXipWKW
	 iKS44D1hGXiPIYbA6JaCLiYhHWzRXjN4z3YhPH+ywV6N/pemE1PJIBDjZPiHhaSwJ6MI8
	 fIoDlJIJ7E1L9EEHOJ0bQtd1TOXFj/LtIjicGG3jSO4wm41z7eNprMx/MxJJQttPxtDdI
	 IPAlXQO+L6X7VjmImRi7OeUDmv6koXFeq7FIi/UyijRHMgwRuwn7iHgOhaNIVA/xoTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074471;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pgpswKcER676zpYiXLDHf4xTd0Aobg0yZWrjIxR3kQU=;
	b=K+8uXc4e6QFYS87pxH5t2L+YmR7PZAzeC1kgc3Hn31Iriz6YIVRNTNu5a8POW5cuS6hf
	 MS9JZPf8GLFB1ywK5cNbZjOcpFcxDKGydufeDPN35304mIU40tz8GtJcZedhHVu2it+Qd
	 bDHE0MYB43xdgKuJP3fffux2z2vBP/tvTbFe5Ee6q4r4/fy3Cwk5J8b6YTfJ2/asnsOFi
	 I87lsbadbTwJOVHDbPMcNrFISvkYbrt+RBuMkVlsxoM+0iJhJrbBxaniiMgbbHtzePaTO
	 1Ib49K75f8bzerIX2P6U+zMbuY2o6Av14b4IIw1JFkOpi2JdKtKAJIk7igOB33hoIxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YXELndv7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WDGakyAH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5652606A32F
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:34:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5652606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YXELndv7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WDGakyAH
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQKvH3838622
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:34:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pgpswKcER676zpYiXLDHf4xTd0Aobg0yZWrjIxR3kQU=; b=YXELndv7aUTG7vPt
	l5W3B7RFwogrD+pWWmwoD9CdJipZmUraszN6nYNhcwHtA7n6Nqor5B+41XCPcu8s
	Et/K/AWboClDqoZjvepDVr+Ig2y2Z1TkcKMMIuE7IV6+bI+R+yegrP8EGCEYt1uD
	pAG/9fedX1rS9uJkfTe/sDkOnTpPxTOXmE3O0Zc4sQTeYRHjEbYQBPdt1+C6nN8o
	YOqNfuSR0bVMP7SYAYaC4ZcTaROa1fFY90efmSXXhZ5Z8m0LwwNSRv9bpj3bfiqd
	NaUpxSE5/9h6SuPT2tVlm8SzhwQovjJaQRE9u0YbR/l1SyobdxhGbHE8hHwVbmnz
	YXcn1w==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0twuc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:34:29 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3425098ae4bso10859151eec.0
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 13:34:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796074469; x=1796679269; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pgpswKcER676zpYiXLDHf4xTd0Aobg0yZWrjIxR3kQU=;
        b=WDGakyAH/x/4JyZIzOieuOuXlw7KfbmQPHQ/FGuFtHNMos17N+WrAVYnnF9zrPBLz8
         RgtT9Lq2sPlqldKz7zM79GbFenVYjmBN7vpI2dj05sZVf4uNo/HowbrwWdYbstQKPkmj
         GNV3rkUc5Q3VrsqEZJ4ZkdEV6G2/+fNUiySn8UdVcJxCheGGX7wyujx7479p+g4c+F/y
         XqgntXzH25XymP/2/WjK7pH2uPDfy3YbhYUxSPAX1HO/Grt42t4cWUAbgLSeiYYTGWD2
         S1ANl99PQoearEGkT2imdAvJPW86en9TRlkGbZWoUs3Al9qJAzc2OrT5GoBx3ZkBK2d9
         GnJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796074469; x=1796679269;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pgpswKcER676zpYiXLDHf4xTd0Aobg0yZWrjIxR3kQU=;
        b=rfy2RCLIb/X1iFPLNcGAPpWKJc0ftNrxCe4cZ+8OMlUz0acaq78d874NsX+VCeYHsY
         AXvX4gBTkbM1uE3wzyYcomR7kscYYbdaeMRtJ3r/+ixaGgZ/dZFpRgpH8KwA04kVkv6a
         SLW5OQz8kFTuKJnOJpaJ0xLZ8NOLBdbqRlv/PbCdZGtwXiUmJ1L15RQ7vhcNcjcRF59j
         0vLPxN0N9ljRafAm9IWNktuOyzUrFH5iXhaSGwM6ETcf2v1WUK3wIdlheRJmFQBTALA3
         bYd0kqghkvjBQiFbrFKCdldXU3f59Db/EiHBqTBeHB4vH794hj7vx81SDHkaIZWtFVAK
         nYlw==
X-Forwarded-Encrypted: i=1; AL+hErEu01J906WQxUFyXXMiEZzZme9+VOkFH6pFSiq9uzL1Bo/QSIShbhcB/gk8Es06dJI3Fn+P1u/3ClsYew==@vger.kernel.org
X-Gm-Message-State: APuU4Z8S9mUd0+/zNwBb2PZ6y7DjMH5gjYf2mXZGAyFOp6BfCuwj/LTY
	/FTdfRCw1pJAXKOajvShQScEA3Rpee4f1HjxoVSwJJ1Twc6j/FSG1d8NHz43ZYOcY7DESPc5f7Q
	T3ME174t0t43NDCDFK9GR+TXKbqtPqi6m2aEaBoJ02mzQNnLcqzUy1dENV62nRJiNUA==
X-Gm-Gg: AZFdTZeu7JKYQ/okucdM8smrX4uiIdPvAwrYBCFzB/ReAU1wV+/HEn4FnQSLekwCoat
	kpGjOo3hEwa0gOnB6wFyFXOhuqQL3MT/kzoeFDuHdMRCovovbOpQn1eCWDjRrIrb6HTUEibkTDV
	OsYbDTzFHK6XX9h/Rt/GhiIEQuP3Om2dO/RCezGanGfUnmSkcFqWoF4bdl5cH49PV9g4hlMWe7M
	arW9Gr/bMdyR8acM1csFTB7KF7xljbk/6d1z+3e8lY4nlVMFwIeD9vOMzAGhkP3iwNKepGmjQ7l
	dDCl1Jj2UY83Zv/jgtjRptSsB7PZvB+IlduS9vWzcX7ADPuHGbf4S7Fz693a6CxMIqNrS8khhfF
	sDCRZTMIOs1ZBU++/iaZm7ReVuKXM3FOgGVUETwYVLrjskNc3pBvic6GALVf641hGb/TqvnhNDE
	OCvHjgdL5Mcg==
X-Received: by 2002:a05:7301:fd07:b0:36d:be15:2dd6 with SMTP id 5a478bee46e88-38570844f7cmr33255822eec.11.1796074468624;
        Mon, 30 Nov 2026 13:34:28 -0800 (PST)
X-Received: by 2002:a05:7301:fd07:b0:36d:be15:2dd6 with SMTP id 5a478bee46e88-38570844f7cmr33255798eec.11.1796074468070;
        Mon, 30 Nov 2026 13:34:28 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f676c3ccsm26852218eec.12.2026.11.30.13.34.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:34:27 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 03:03:56 +0530
Subject: [PATCH v8 1/9] ASoC: dt-bindings: qcom: Add Shikra RX and VA macro
 codecs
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
Message-Id: <20261201-add_shikra_support-v8-1-5e56d0ad3810@oss.qualcomm.com>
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
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796074455; l=2759;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=1wWU/fHvgrdslnFoPP/V15JOViW3cYARtHoBh8ReS+E=;
 b=Hs21QreZ1Ik8v41Byju3ba+eYdh95PTI0tpqhxip1ehUN2q1og+zhe6VZWXslvVzJghARex7s
 9XzvTRFPMOiBSh0TBZ/6Dy3qLdPA2bhj8d0LwsHUG5Ygq2IxKYTaBrt
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-GUID: 7aUmdNrq03K-OUiIO1nN4j7g2CuKWU3c
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX6ufHR50gjhs1
 NV4i3lHp6cZq5gNOA1r3Ipf7trZnowvuFWwu5QRgMrH1ki16EWUa5A5/qzTlKUMaVIFHCW0CoFN
 DuWmphlAP8qoyvzHh5emJOegovOhQUk=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0debe5 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=enWoqSm7ZukIuFDY9bkA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX9O8Txl1DRT9Z
 jdqnnCDII9GzB1bTDzrjiALP85RSRdGPBMyZoQEj2ZN9oThjsZv6mHBoQQbb4+gO5MJuufQBnU4
 vH/ryEnoPrZ764PTw2NF2Y47P77+75niLHpGtCjdO6/cc5DkW6sBxlq0lWhe36RQ93saeap7TIt
 MbE/o2Pu1D0Gh/XxAEVoqFNOD7D/oAJG+kHb+eOjwU0drE8C7hdmK1/zgCNU0ZJTawYrK9QDesD
 r+jioC80QIczWIk+WOD8Rn/6PoWrgKHiAzsIo46X+tY8TTvQwInnTqlK09ru/s5GsuM47nvMopo
 rwjhQKbHA2UAT+8M0rJzTA7/ljlQHJOZMlxFSdkuyP4F6CO5dhimDwZbfZe0VuQJKRRWK5xBboZ
 dT/+1EjbLJ3h1UV82zVq+FTDoZyarlpX+ZFGyhYq4ZfDLE38if6FoUUU55sksXBy7ixC4xe4myP
 fy+saxBqbcZiCczG7Ag==
X-Proofpoint-ORIG-GUID: 7aUmdNrq03K-OUiIO1nN4j7g2CuKWU3c
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300086

Document compatibles for Qualcomm shikra rx and va macro codecs.
This SoC does not provide macro and dcodec clock so reflect that in
the bindings.

Shikra integrates LPASS codec version 4.0, which is not backwards
compatible with the already described compatibles.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 .../devicetree/bindings/sound/qcom,lpass-rx-macro.yaml  | 16 ++++++++++++++++
 .../devicetree/bindings/sound/qcom,lpass-va-macro.yaml  | 17 +++++++++++++++++
 2 files changed, 33 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml
index 5e1940fc3e9f..4dd3e4be8051 100644
--- a/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml
@@ -14,6 +14,7 @@ properties:
     oneOf:
       - enum:
           - qcom,sc7280-lpass-rx-macro
+          - qcom,shikra-lpass-rx-macro
           - qcom,sm6115-lpass-rx-macro
           - qcom,sm8250-lpass-rx-macro
           - qcom,sm8450-lpass-rx-macro
@@ -143,6 +144,21 @@ allOf:
             - const: dcodec
             - const: fsgen
 
+  - if:
+      properties:
+        compatible:
+          enum:
+            - qcom,shikra-lpass-rx-macro
+    then:
+      properties:
+        clocks:
+          maxItems: 3
+        clock-names:
+          items:
+            - const: mclk
+            - const: npl
+            - const: fsgen
+
 unevaluatedProperties: false
 
 examples:
diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml
index a5466e61b0b1..eeefe2171c57 100644
--- a/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml
@@ -14,6 +14,7 @@ properties:
     oneOf:
       - enum:
           - qcom,sc7280-lpass-va-macro
+          - qcom,shikra-lpass-va-macro
           - qcom,sm6115-lpass-va-macro
           - qcom,sm8250-lpass-va-macro
           - qcom,sm8450-lpass-va-macro
@@ -171,6 +172,22 @@ allOf:
             - const: macro
             - const: dcodec
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,shikra-lpass-va-macro
+    then:
+      properties:
+        clocks:
+          minItems: 2
+          maxItems: 2
+        clock-names:
+          items:
+            - const: mclk
+            - const: npl
+
 unevaluatedProperties: false
 
 examples:

-- 
2.34.1

