Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074500;
	b=3UpWBmoomXVzLtmVBahS4WaZxmrgat/Ch006VVeekt+0n+fAPoxrTsUIQsgSCF8csZ5Q
	 dX/vOcPcF859AZAS5JjqpffdOsLAKc70SYR5zJ3GWIJYoOaXrXm59NCuW0GpUbR0McN4f
	 czuHXXLz5yWmWKSS+LGC5IZiWaUQV3d+fjBuMAtDXMEWhaQV7psFcFfY37m9P0DVmO5Yl
	 gzlAmg4zFhZhfHFBHYwF/Mw8/hQIh1FccIRrbo77cWRa/GfWbL/0KpJSpS8NC7lAF2ElU
	 529/qyNxNmgX0n1NINalHGKdKEmXDOorwrVCeznsH+th83idi4pUaZUgM8e0LNHlGYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074500;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=krb7fmuUodjiJSG3ATYhY+MaKfXPOyJBny5/yJ1tdG4=;
	b=Vy04IRs37NHiLrUFNO+0zKYEYT6VuD1WkdO+LfTeKBk7zhdACUyiBCWNoXE5TMl46TDo
	 hvMCv83f45bUkcxPr7rI6QzOIhHeE3dS7lmb8F5fGvVUAek9ZL2NPiBBjWYvOB9JslzLn
	 lQuqiHI4x2NKoB6toQ6dpM3/P6a3jocqrcWs2fc8t+Zb8vYuZAL4GQuBgpn3ExJIivBxF
	 ExpWkjkKPYvflLVGiT6vtOc0kt29syNwbBHllKsR0yHs3eIQK+lmbNb7sS1B5QKQhYrrw
	 14h0aO/eWZGsotcd4kWgOA2bbNtwK2fSpFp+udoK4J7tY/sHZUcvY969Gk5gI6Cq7Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RFdx952F;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IrrwCIgL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C1EF606A332
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:35:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C1EF606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RFdx952F;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IrrwCIgL
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKRS6T1194906
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:34:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	krb7fmuUodjiJSG3ATYhY+MaKfXPOyJBny5/yJ1tdG4=; b=RFdx952Fd6+rB4VG
	qBBouI1yAF2I8x1/3PJcIubCtTgNFfjuY4/xlcuuJmkhMRqGV6gnpl/XEB1sk3Aw
	OYtYH66eYKwEANwFDJp7DjPXtJTcNkz3nCUNlBRjzMvc65UXJlH4ro8zBpeEQ6bB
	FVMJJ0lByIeV/5oUWkcr4wW8wixm5JEK55HzDrFDUazlfgWCqhYzFuJYq9enT49a
	nNJ8YZLBJ+FCEcL7NPRxdVy4YMjx4IlUlX2nJxuqFYREZKxtRosN1OqXSVT1SVqe
	tb3AbaDwLs82cnzWe9d4Pa0J89euDUwOd/SGTE72BmE7gGbxcO/GYM8I8PYz9Bzx
	0XvZ9Q==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cphs6c1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:34:59 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386c3309469so8289274eec.0
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 13:34:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796074498; x=1796679298; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=krb7fmuUodjiJSG3ATYhY+MaKfXPOyJBny5/yJ1tdG4=;
        b=IrrwCIgL9gFQlcbMs7VwF2tu5tWs9gwshrC4C7LhRjMkTCr4+Vr/8U/0y8Lv5vSj5i
         pYfQ+CYcVwoBZq/En2V0Ed7MQ3+qut4pieOUdL3hkzqZgXLxp2XMtVHJZXMU2RO8HB0i
         aVjJv4B59xP8ni93zE7mEvGMvbMvxnh1lBHpr7upi22DA3fJAPKL9JUIailTSP5iF3JG
         EDAGVi5DEJZq4K9unzpMuTgnKT5kdyP9x8i8EBHCLLOFwHvISFb25JLibFhBzUbWrSNN
         NWv6leFkeNFJj7NlNtbWELZN7VXMLKhX7xbUDl6ueXNgJchfZ1DlzYPmYAaqKATJACRd
         stSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796074498; x=1796679298;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=krb7fmuUodjiJSG3ATYhY+MaKfXPOyJBny5/yJ1tdG4=;
        b=QqkrbTfMbrdFIZuNkPq9UmegxOgGDHICKV8QPb0JXHGgrhZIW8nSKd7WhGpWmuPA9k
         5/iQHKjedaqYn/iy3rXp6JfIXCml0APaLLppcXz2zYB08VVek8S12G+EGMfnwIG0RLTy
         U9O5lALc91MMSPgkvETcizF+krrY3cQwrEfxNigzJDFx12wtfWH468RpJXNDbjmInwZS
         M1SxNP+Nx7I1Y7m2NW2kKbBu3snk2T7njdqcecq/0AZkdpmc/UJcNJQ/L4cezSkrttK8
         X+EmmghdpKxlvmHH1JqojnN5iv147IdmujP1aJNukep/hw8LyHFxX2ibh1mVvgbLrLgm
         WnHw==
X-Forwarded-Encrypted: i=1; AL+hErGb4bddO5hvsCBY0Zb1d6ofjc7CvphTWiGxn/xaY5C26JYa5mBhysyJjHQ3Clm57kZCBMmikCg1RAaEYQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9IFX3fA4emP8V8JRaaAGzFAcJdKempah+Qnm+J9lrwexCaJj/y
	fLSxouWZCyp04JD3YUQxU3T8hkWgHdQ9ttmsNe+AtqN1poWazUxa3difY4wo6JbJk/MxS87+npM
	LtZWtoNfmAa2D5fzgbHU5layC4CaoiZB0fKGKqlABOjYMeVCctyutsyRx1kipFm6V/A==
X-Gm-Gg: AZFdTZcIoxyVBGV1HguPjHbIhIusSLCLfuWZ8uxNyj3dzbJNu4cNOS9C7JAg4oZ/ENZ
	PNY47CBjiYxEYbnwvWEbD2KroIbMQwIPfshbA4W6huiWp0vbbRUv+6A+6SqYNnkiOV5f3CCMobB
	5lbetNvto/Tt7wfRqNGuqgdTRs1ezslPkenx57LH6NRigK5TUXkEBmmT22lrw3zVTptDw9u2GKq
	R2qptRHNfkXTDWT2TPNJTyzVDel/X/A/jZC7pk51nozPP4Yitcn2eiUcldUB3lafqHSPcRUi7Rg
	vBjin4Ke9rqTXLcGFJO9l5VQQKLTujB+m6FVIkcBziHIbTHn51W5KmmYYRjnE66pHC/aem3KvhN
	gFpQgZJddZtu9XqTn6i++rAv/C8XPqX9irUFgmiMFqwhPWnD+Dzm+dshYuElQHX7I+rZQaAlEMg
	gD3huWLZHUVg==
X-Received: by 2002:a05:7301:4d11:b0:386:c666:ec45 with SMTP id 5a478bee46e88-386c666eeb2mr17952681eec.12.1796074497872;
        Mon, 30 Nov 2026 13:34:57 -0800 (PST)
X-Received: by 2002:a05:7301:4d11:b0:386:c666:ec45 with SMTP id 5a478bee46e88-386c666eeb2mr17952663eec.12.1796074497381;
        Mon, 30 Nov 2026 13:34:57 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f676c3ccsm26852218eec.12.2026.11.30.13.34.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:34:56 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 03:04:01 +0530
Subject: [PATCH v8 6/9] ASoC: dt-bindings: qcom: Add Hawi LPASS macro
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
Message-Id: <20261201-add_shikra_support-v8-6-5e56d0ad3810@oss.qualcomm.com>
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
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796074455; l=4456;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=Yb1guXo0ANkaEl0ZdR4vtuSrFrOJA6BMksXgtuJBYOg=;
 b=UdNfBzcj5cSAz9khilRj3fz4P9qh1e4M3EPHZbJg1KsOsM5QdHjYsjP8KiKKLwNu/rwEgBI00
 3bGp3t5B4nQDYRrmEfHynTHv22BzKa02/rAbfQC5Iz87zMJuGTRKNM9
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Authority-Analysis: v=2.4 cv=Op/aWC/t c=1 sm=1 tr=0 ts=6b0dec03 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=QKLxUzbeBypczxc0BNYA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: ZoQSB9JB-O9O000MprVxvWVv5K2RvD0E
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX51L7DhFQOJpC
 wDbrEmebAPWXZ2JkmJ0nkp4LmNUKRxYv+bjMQ4IqBnm3HFIWhMuxf5BWPtj7Gzgig3ixCn1qnHv
 5m9+dGx5cXEIjkbvgmbxHudA5axgx9E=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX+0LjLx8ZBdCc
 hKe1+yz66DlTubYFJv+HBVCvgsYocPU4R3mX64xVT2xXpLCK2jsEDjHkT0GeGfoI3aTe+2cYpqA
 PPl9JJ+iuSBpo05MLY64ux5TLj2HvC0AkY89+ulGUxuHF2e0a5f6OyzLj/xlHGKRM+nNCo+2GYM
 HL3Zucrx/IDlRvklJmqtIQpFE3K8e154uhDVG8wFi56gb/aD+aKNqpec4JopoDyP6nqAGEoHgJo
 aFx/gXbjDDP1tAyy+gU8aPKXm2caFpV5lflrswsJc5R/ATJQ/OS/G0azfGv3r48oj17iAh8Nwla
 HFhDq79FEwJIkRirq1d1c7JhE2qIgsICP6j+mVAS5uidLY17CV5KNjqXdYTSzTBO6GLW4aL7Ips
 AU2idoJ7hKtqfsSi0D1pre1F3xVjC2NYpd1IRmwz2aUokX3Ho9N0aYMHlGFosGMoBfx3CeQZ2a0
 7iWkF3YcsjsNhvHygYA==
X-Proofpoint-ORIG-GUID: ZoQSB9JB-O9O000MprVxvWVv5K2RvD0E
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 lowpriorityscore=0 adultscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300086

From: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>

Document the RX, TX and VA macro codecs on the Qualcomm Hawi SoC as
standalone compatibles rather than using the SM8550 fallback, as their
clock inputs differ.

On Hawi, all three macros use an "lpr" vote instead of SM8550's
"macro" vote. "lpr" is the consumer-side vote name for the
LPASS_HW_LPR_VOTE and is distinct from the LPASS_HW_MACRO_VOTE used
by SM8550. The LPR vote is shared by all LPASS macros on Hawi and
Maili. LPR is the vote to put the LPASS block into sleep-disable
before accessing the LPAIF registers

The VA macro takes an additional "heartbeatpulse" clock sourced
from the LPASS VA CSR rate generator.

Signed-off-by: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 .../bindings/sound/qcom,lpass-rx-macro.yaml           | 19 +++++++++++++++++++
 .../bindings/sound/qcom,lpass-tx-macro.yaml           | 19 +++++++++++++++++++
 .../bindings/sound/qcom,lpass-va-macro.yaml           | 19 +++++++++++++++++++
 3 files changed, 57 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml
index 4dd3e4be8051..3cf1ddecc7e5 100644
--- a/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml
@@ -13,6 +13,7 @@ properties:
   compatible:
     oneOf:
       - enum:
+          - qcom,hawi-lpass-rx-macro
           - qcom,sc7280-lpass-rx-macro
           - qcom,shikra-lpass-rx-macro
           - qcom,sm6115-lpass-rx-macro
@@ -159,6 +160,24 @@ allOf:
             - const: npl
             - const: fsgen
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,hawi-lpass-rx-macro
+    then:
+      properties:
+        clocks:
+          minItems: 4
+          maxItems: 4
+        clock-names:
+          items:
+            - const: mclk
+            - const: lpr
+            - const: dcodec
+            - const: fsgen
+
 unevaluatedProperties: false
 
 examples:
diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml
index 6f5648a973cd..5198d3bfe110 100644
--- a/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml
@@ -13,6 +13,7 @@ properties:
   compatible:
     oneOf:
       - enum:
+          - qcom,hawi-lpass-tx-macro
           - qcom,sc7280-lpass-tx-macro
           - qcom,sm6115-lpass-tx-macro
           - qcom,sm8250-lpass-tx-macro
@@ -147,6 +148,24 @@ allOf:
             - const: dcodec
             - const: fsgen
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,hawi-lpass-tx-macro
+    then:
+      properties:
+        clocks:
+          minItems: 4
+          maxItems: 4
+        clock-names:
+          items:
+            - const: mclk
+            - const: lpr
+            - const: dcodec
+            - const: fsgen
+
 unevaluatedProperties: false
 
 examples:
diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml
index eeefe2171c57..c8392bf7c31f 100644
--- a/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml
@@ -13,6 +13,7 @@ properties:
   compatible:
     oneOf:
       - enum:
+          - qcom,hawi-lpass-va-macro
           - qcom,sc7280-lpass-va-macro
           - qcom,shikra-lpass-va-macro
           - qcom,sm6115-lpass-va-macro
@@ -188,6 +189,24 @@ allOf:
             - const: mclk
             - const: npl
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,hawi-lpass-va-macro
+    then:
+      properties:
+        clocks:
+          minItems: 4
+          maxItems: 4
+        clock-names:
+          items:
+            - const: mclk
+            - const: lpr
+            - const: dcodec
+            - const: heartbeatpulse
+
 unevaluatedProperties: false
 
 examples:

-- 
2.34.1

