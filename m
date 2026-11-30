Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074507;
	b=Qopjk/xJNLSgfaxirrQ9i/dXIsTQVKCi0knVU1LZfdhK7XtV62yuGI2KmJcTACK7m24E
	 wVFS/gBSYzU07BPipzfm7J5k3XnOOnyin3oIgri/kTZXofDJG2qqvHIDdWB2jbRQVsBNo
	 cVAtolHU0IFb2eqUjdYZHrCbAQiqJltRi+0oetES/AZb5B+wAXpAjiuNs94LISfBJomSj
	 Fb404mEOHiEgE1f5XyY+y020FjsYGkrKPQVCYHeDjp5dRZVHqwnF+qYS2V5YDNHeQOFpM
	 PnnCgiVN0wC7JamLSU8WgMzLUXVldVgO9uTGHwUjI+cXI0lMa2fZ0xLdTOMbr0Fj3xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074507;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zUBD7QEBEb1bquA+JcIWqNTuJk+jlunuTPJk1zc3j8E=;
	b=21ZLKS90mjPxl7YaKKF/U6VT5iARnQprRBrejXfI2g1sqhUAt30kVT7pasBAODzPC8Ca
	 e6QzYB2V1ma5M7usHfefc9OwvQmMmFRywzcocvXKCGsbAlVulWHRhWgV6i/auLysicBFS
	 OfYv05DIlXpl/RoVOlCBF1QT8SnfOOmoYIMc60BYANR6QSkzKdjrZf2BilOswWBsitRiW
	 Q0HXynn5vCTSBe7iWmaCuMcCk8c07H7Pj5alLfw5zgJoArR6bH5zuSlJKkDfRCP0OV9wj
	 PYaM3CuOKVUwn58i5xMokqaQmxL0IjAVC7ncs4ZIxjn0GhyWH9KYPDMZX6K245EUHqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Pnn9bae/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IjnOn+iD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CD34606A32C
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:35:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CD34606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pnn9bae/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IjnOn+iD
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQKvN3838622
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:35:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zUBD7QEBEb1bquA+JcIWqNTuJk+jlunuTPJk1zc3j8E=; b=Pnn9bae/8IeIBo+x
	Y+9ThtfByeYZXAejTOdrdaWP59mVDlp2yl+MJDqK+VZy70Ht7VfcKeS03C3DkSrO
	xLCXPUrbedudexhWMt95IOuEzRzAZiXtsqB7O+6ghd3StdFdw8SD6v7v2ehBwPPf
	5MnAr4wzexTECCwtRv2iz+BMKFlHL6NDfF1bTvTN7QYDcrUYBaMqMhPUzDc1fO2k
	6M/enHtB0v6uICxHoS8TyuUW3fWEHWIoI72C1EZNoxjiPqp14bl2Ya07Ip7y3JjU
	TR0gKoTDVpgXM25mwPY+adt6KX++xITF+vRxA2Ddbqq1qnPSyZVLMMS/2qc/E1Zl
	jfReFQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0twy6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:35:05 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-341eff9e381so15990953eec.1
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 13:35:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796074504; x=1796679304; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zUBD7QEBEb1bquA+JcIWqNTuJk+jlunuTPJk1zc3j8E=;
        b=IjnOn+iDihH/kcbyQ2vqHiuoDDiRyVKcswGDG4wiEqMrWbpzU9Ln3G00aPUGPwmXZX
         3OeflzDI8karFHJzap3v9epAxlRWZ2Xi3ADtSt4H328vlv4FjZOzNpRmk5uWEiRoJ8fn
         pYrn0Ev0Oi2NNAAWp2xKiY6Tk8Dr7k/69qXBErjYap1g2nMbaz5VAY2n2HPLalxcjJrR
         1Upy4mjxmNG1JpnA2db2L00/yhmyKTbuVq9QoJuDS7CwKV11H4y3JEvp+44YSAg6iev3
         q6LnnQ9v5G028HT90YLpM5dPUMNxYEe4zkEajfkJ+l036Vzt9KGp+4bPuUk0f53VsWKm
         j7dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796074504; x=1796679304;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zUBD7QEBEb1bquA+JcIWqNTuJk+jlunuTPJk1zc3j8E=;
        b=EyH7EOj3KbvXMTFFdjNog0M8VY6RJ6ve568qPEaEzMvdyIPBr2CMGISBtZJA3K9jwS
         0nudqomp9XTbGTotGHac0FiMzXtc880QEfTB9IYVrp+aDlRJXzgVZbfgGqId7e7Tg+WN
         1GEZyNlJCyNV5diAbXJx5bfaKwnf6GXKbi3y9J7t/eNeLii86BbxVCLTgFYSrIg7sxrg
         YwfcRd8iZz6QV85hXMOAt//aQR6sm/Kdqhb6ND5kOxkkeOPP5adIsRFFmY7guEmv64ba
         WdtylUqhY6LJojUV23jQAX7Rn5HARH7OB74vaCTycAlimrbz1BmR1aU93jDSv+MM1qEV
         D/jA==
X-Forwarded-Encrypted: i=1; AL+hErG4zfhk8q6YoLHn8gSTBtI9k8NUJQ1S0rza118bomjx5VbYV668OhYJdm7PgY1fTflEwpfez65zuAo76g==@vger.kernel.org
X-Gm-Message-State: APuU4Z8Qwqe5Nt9i3a9OeVorHihCxifKPAtaSdxbrwm0YrUeNw0VQfyt
	Xm2jrtu3CIvI5YF7kpOq/TLft3uy0MkpqwVRV0vxQ17STUIJM6v9ltA+lhn9bSn/q7xdinLiozu
	WeY8VtyeFmV06jj3gpWIHzPbuOw8zo6iwHmh9rlzxuS0PAJqdDg5ch4WvUSU7yKJbLw==
X-Gm-Gg: AZFdTZeVRsac2qgk4Pbw2/0v+7QT1/+5/9zabBrPVyPnhgDW3l/sCuDEPM01AyFbRSd
	cu8zSHsAH7zc31TehXcERUBAanK0S/+imLgwu/aam8QjE3/fLdHm0CBkMSUZ8utPku1eUQUnM6n
	59xHYM+wDdipRr/neyJODrYNpbzSr9kTuX/+zmwlvgjVwTYP6qlbbrwfOPM9CvaVGtEOGNIxzsG
	2hpHF2IOTuP+io2mNnsRGXw7+DLhBCVMuTgZ7L3u8aeR6RlFjmV85kFPX7RtzeO6LLt7T7kDUH9
	SgcWhu0eX1Tm5empMUj1wa+JnS1ETtX/tARgKquFHEbGH3EErFEUvhpSjJ7LYgdYg5c4m3cWf7u
	D5HzEpoDNQBYfHOUO6853EIEfvdYBt2J0zLKGe4PQS5rUE3juvTVLf9V/O9bwNmhI/t4fkmjrGt
	1JorCUmuRt4A==
X-Received: by 2002:a05:7301:d816:10b0:386:aa60:d560 with SMTP id 5a478bee46e88-386aa60de28mr26452019eec.8.1796074504055;
        Mon, 30 Nov 2026 13:35:04 -0800 (PST)
X-Received: by 2002:a05:7301:d816:10b0:386:aa60:d560 with SMTP id 5a478bee46e88-386aa60de28mr26451999eec.8.1796074503501;
        Mon, 30 Nov 2026 13:35:03 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f676c3ccsm26852218eec.12.2026.11.30.13.34.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:35:03 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 03:04:02 +0530
Subject: [PATCH v8 7/9] ASoC: dt-bindings: qcom: Add Maili LPASS macro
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
Message-Id: <20261201-add_shikra_support-v8-7-5e56d0ad3810@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796074455; l=2957;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=8z4jDFFMyb4I1aeAr6lrqIYKnAN7/mjtiuKq2xf6AqM=;
 b=9xTKsh8ZwFP5sOBk7yE2YEJryYuxdx3J6nh+kVx1ZcHjEEZ2A69/HS/AWkxSBEos3su9riFAl
 wiA/TMnNetfDWWM/MmcfML9k73K3n9ftwyUaRHKgW7LwqeOuQvCnUN7
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-GUID: OVe3oC4Dnjgf_WPZcFfRcjxnZ40LdwOm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX0RkFyKiN99oT
 +32izhf3lO4HLA02wcGf6AwHgEQkgVgNzwO2OJjvn2IGuAHGONrQacM8VAQdU2WRToWz+bkfgSS
 nGIt/3TpDNYmTQrPI+sj2kElicWM2yE=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0dec09 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=WGZyT7xzyh4_t1xe9HgA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX10K6VjQYy5cV
 yyaB4oRkQUU0/FYQnhNuCq4Db9Tsh7Smk3RRXSKDiTIcvLdk9i6/ajmh9G4X6dZS8LI0Jjx/a62
 zrlLxXrDrUwnGST4A/D5bg1hZpfeiq2374WJiXMtzUu6+yX1kmGkAOqmiiJNJMjrtq2vFqgdWFm
 VOTC0FKjxWbj4cipW5vQdRF7P4ORUsQnQQCsVGPlO/b4RIu5pIDfX+w0dh+gBThdreOh7YDjkpN
 NVdHzARDyIFyfFCfHMgqqjM9LXWFZWJoUEGLYOrsZd+JrJfgtZsSWf/iAvWpaMkL/P6b9P7N5OG
 dsZwmqjj8FOhow9H45LCXz5OwKP2pdB81bHKIRtSupuS0cKWNVa449u3AL5eWUXQfJ6fmfDgrIk
 Kn5mYdnrqVzpubK2eCrB+RP4nLtORpHl8zbf6+/A6ddVBlQkiHyNGNWhDDwL3HNat4LryF9xpxN
 DOCxiYFTnRbAtWA+Mfw==
X-Proofpoint-ORIG-GUID: OVe3oC4Dnjgf_WPZcFfRcjxnZ40LdwOm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300086

From: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>

Add compatibles for the RX, TX and VA macro codecs found in the Low
Power Audio SubSystem (LPASS) of the Qualcomm Maili SoC.

The Maili RX, TX and VA macros are identical to their Hawi counterparts,
so document them with the corresponding Hawi compatible as fallback.

Signed-off-by: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml | 4 ++++
 Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml | 4 ++++
 Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml | 4 ++++
 3 files changed, 12 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml
index 3cf1ddecc7e5..e851731ee76d 100644
--- a/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml
@@ -21,6 +21,10 @@ properties:
           - qcom,sm8450-lpass-rx-macro
           - qcom,sm8550-lpass-rx-macro
           - qcom,sc8280xp-lpass-rx-macro
+      - items:
+          - enum:
+              - qcom,maili-lpass-rx-macro
+          - const: qcom,hawi-lpass-rx-macro
       - items:
           - const: qcom,sm8350-lpass-rx-macro
           - const: qcom,sm8250-lpass-rx-macro
diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml
index 5198d3bfe110..5fcd351a73ca 100644
--- a/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml
@@ -20,6 +20,10 @@ properties:
           - qcom,sm8450-lpass-tx-macro
           - qcom,sm8550-lpass-tx-macro
           - qcom,sc8280xp-lpass-tx-macro
+      - items:
+          - enum:
+              - qcom,maili-lpass-tx-macro
+          - const: qcom,hawi-lpass-tx-macro
       - items:
           - const: qcom,sm8350-lpass-tx-macro
           - const: qcom,sm8450-lpass-tx-macro
diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml
index c8392bf7c31f..e77221b5e229 100644
--- a/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml
@@ -21,6 +21,10 @@ properties:
           - qcom,sm8450-lpass-va-macro
           - qcom,sm8550-lpass-va-macro
           - qcom,sc8280xp-lpass-va-macro
+      - items:
+          - enum:
+              - qcom,maili-lpass-va-macro
+          - const: qcom,hawi-lpass-va-macro
       - items:
           - const: qcom,sm8350-lpass-va-macro
           - const: qcom,sc7280-lpass-va-macro

-- 
2.34.1

