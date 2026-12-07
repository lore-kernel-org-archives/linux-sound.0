Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666572;
	b=eGzIL0TEnSCbRRcIqwcI6Ic12bVRQ1oTwT2qd4lj28+hsW/RdYl+3skC44GOV85t9L7v
	 4uBCXM0ghFMO1yUjIs6F0troSUVNwIc4gbqCu4vDJmsAe/YSFZpRx8ILclNYPg3IZ++Yg
	 //DTTTKOVTs1CUkm/5YYMSvn/zNkoOa5NXzCauJlgu79Cl8jTpUeWNjM+OWeyHtICly9B
	 apvGUc15soERJ+zPuLhINH4t2yyLfeQwJ9faye2KXYADtwlMZe3HRUCQntaOl47lm58WS
	 Av3geT6RTvkgkFm/8sUyBipIGRuTAfVyW+P3ycriFS0quBqKH5R0lCuRCcAPAD2WsNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666572;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Kb5hpyO/BPkXwNZWQVqxug0JLhbtIW6bxBb2G8QZUXw=;
	b=Wmw57CIGQO5fpqi55QoOu3hvFppFLKx+UhlHTDZPqldM6x0AYkJy6iQs+fGKGel1erkI
	 ugQWzMtd8B4fvPimrZZQxOgN7NrXEMoEiy0YiBakk2hOd1x0MkRC+i8/KruwJ1lP6go+Z
	 6h0zknO1g9VemhkGM9t1QwbW4j++YD4SwXmVv4wFuw7rqWEeLumxjv9X07uxYDfvoTEZz
	 NEHBV1ordtulHZ1954wYr1MvDcbYfCmvtJXYpdqDmHDrhup79wG9SnytS5OuUA6KldHj6
	 DA79O1R9CufvAfKpTzm1yW+7RRXBAvFIqBs/7GLxCPFo+3TiL7bj6NqJKBRJhUnh68Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MpAA+BKy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TFe014wQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CB84606A6AD
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 18:02:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CB84606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MpAA+BKy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TFe014wQ
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GV3KG2225942
	for <linux-sound@vger.kernel.org>; Mon, 7 Dec 2026 18:02:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Kb5hpyO/BPkXwNZWQVqxug0JLhbtIW6bxBb2G8QZUXw=; b=MpAA+BKypyO20kPr
	sKHIj2zGLebfNRLFrsJHyc6LxvbUrt5Tm8c0hRkv3q5V8cdq8eJ1yzkUfFeNk+R5
	US//8DTq5r7r2AQHSqYyuj63StlBx0i7e4HHbU84uhUDTNe67GF0cGex5VPFYfKM
	yBauWtnbnWqOBiSSto5iPk8w1wAvduItWQN7/89QYNx2oiLlkSb1ktvlBmWjfh1t
	B7zuswGy2vr0dPUah2f4lNHCo8qCF2aj0Dod2V7ROg5E62HnT7PRL+TLa/NngU3A
	MaFvIyS3nPqp+Znhq8bwAIwSYUvTL03GzHprEHdU7qO2n0I7AIcDzGMGBCxMlfm5
	IVJcqA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdw9vsc7r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 18:02:50 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b42c3dba96so5403237a91.1
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 10:02:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796666569; x=1797271369; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kb5hpyO/BPkXwNZWQVqxug0JLhbtIW6bxBb2G8QZUXw=;
        b=TFe014wQx30LNouzKa7px05vrwZxHkZk4hLgv2FYlfiWzGnWR1+pRrqt6hlCVgOgjc
         KeO42ks/fkEB+X3Jwnku9eC5xBhYQu2YHvCMnuldZtorVy1PqKAp1hozrqPZOenK6MR5
         eMyY1P5x9eYf6MosycH/Zzg0bBmKaq2ZlntVDlU0+WWsCyXJCWAxexrHcSht7eGKwkVz
         o+U9j44HZVtdENcIoUd9h+6UenXLy+Av++RrSZhCrAGygUqzzwUCXUUtC/8/rb59ANoM
         Ltlt4Zqnd04XXFUUvW47v/4oe9UbS1op43dnYaaMLA7W5jUxFkTUCAt9dA62N6WO00Uw
         NpFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796666569; x=1797271369;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kb5hpyO/BPkXwNZWQVqxug0JLhbtIW6bxBb2G8QZUXw=;
        b=oYDGc1tC3FK5Gj96Yx01ALItkBFejaqxwB961r63+H/CK9gq04UrfDpBsmZC3SnwvN
         2xE22EZW1Kdc5x3iMCe5E8AHoYgpuLpaoXgmJ9qsgfO3/D2mK8D5va1CDDGDPNjUcUZx
         iJbWB9pmg5NkFfKkXpdbHy8PI8UHWGYV7DeKF1xW9pLAxuZq5b1Z79bxs5qPtXQESXAa
         FhI6kqQGb1x/6VmM3x/3aU2QiVaQIKtRRZeFuXVsbgwAKt84OHXDFFbFmEldVv4Smjf5
         DEyEuRVUxFoNBvPCk1IptAo0qKyu4aBBKUfkCghK/Lr/ObzGk9UghUrVcvXSoqo+BsVF
         L+uQ==
X-Forwarded-Encrypted: i=1; AL+hErHRVYya/hSCMkHmHmY+MHza7jRG1J0DX90O9KYcis77zlzd4Qj6lyumXdqyNzs0YaNpEURtvnrSG9xI9w==@vger.kernel.org
X-Gm-Message-State: AB4q+uEjIC3WlOJfmB0CIYJtkIj54stbBpOGIf0DquSMfPo9wERPjUdh
	L8V2DVuGfcdV/TtZzIQu4blReDDQD1CXjOIEAd+KvRxLqjOkGsyD+2sqCToboF9i0MwaFWT8qAn
	NUKZORQzfIz8+/8/zslbahaSWpXU+Uaov+xFqbRyWV9foUt+lRsObpVKujjTQN+Tjeg==
X-Gm-Gg: AZFdTZethPFbTI5j0D/SfH4Yc0mPQQOGJSgwjB6mW5H4ecNz1nWLlG/UqoPE1TeuFDi
	v1s8QG3KNy8PqlDTr6p6v2ejfsRMXnHr4EgH9oOMHfgqRlRJO3fpABmD68e5tU4paIg4DSJAb+A
	Li/+FYCx/RO51aSJevHgmtJ+GPHp1jD89QuZI72fbUOA3Yl1UJvoy0Opueg87Tz52thieir/He8
	wHQ0Iy1860BQPQqUkm+H2+xVxW53arYX6rGHqhbxG68rXv7kxM7CfDq3TdcCkyarkCmMVisqC0C
	IicQ0CL20KgRFwkj0fLjHUJ3mMNH4ER8xIhLUE1FmcLb1pwtVba8vKnRbEsf4j9NXTzOGwQeH9y
	fFNPJg+aaxX9rpSev+nUMmQ2peHDwXT4ue9FMorMmVHSgiuzvP02Nn1OaQ1rbBIV79qnJA6Zww2
	hAnNKzqcQt2Q==
X-Received: by 2002:a17:90b:580b:b0:3ac:95d7:2fa5 with SMTP id 98e67ed59e1d1-3b5e0695f7emr10682054a91.44.1796666568880;
        Mon, 07 Dec 2026 10:02:48 -0800 (PST)
X-Received: by 2002:a17:90b:580b:b0:3ac:95d7:2fa5 with SMTP id 98e67ed59e1d1-3b5e0695f7emr10682015a91.44.1796666568364;
        Mon, 07 Dec 2026 10:02:48 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd40701sm314690a91.11.2026.12.07.10.02.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:02:47 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 23:31:45 +0530
Subject: [PATCH v9 7/9] ASoC: dt-bindings: qcom: Add Maili LPASS macro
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
Message-Id: <20261207-add_shikra_support-v9-7-0de030b0b6d0@oss.qualcomm.com>
References: <20261207-add_shikra_support-v9-0-0de030b0b6d0@oss.qualcomm.com>
In-Reply-To: <20261207-add_shikra_support-v9-0-0de030b0b6d0@oss.qualcomm.com>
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
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796666524; l=3075;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=cBaR7V5ASJqHizccNRAHhu412fX3BksgkBmnut+5zdI=;
 b=zGqmWGDdrOmeS3xwVDWjJMsaVqlTm/XL88G2IE/QnyTN5g8c8Zfii02NI5gtukrLyNHnzl8s9
 Fv3OXAlCdAtDO7KphkbPgvOZqqqH+09XWXMmUwoQ5FUcYlqRxaAuIgw
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Authority-Analysis: v=2.4 cv=bd7+w+PB c=1 sm=1 tr=0 ts=6b16f4ca cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=ZHC3FEcZ_ob5qnZy4yQA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2MSBTYWx0ZWRfX5TJjROebMr3O
 toNs2tyl8Y1/VSMWNt0LnOx9Sq0Js+nA7Hh8EfcJH/JJMex/uANGg9vMlSdcD69SQqXYLDsTWr6
 7/L3SVGFFnzHJ56OA3I2oI53nS8qJ1lfqGSAq1Qy2zhKhgPvC8Aeg5SWIc+sAn6kTjYMIESepQa
 u20fXsHz1Z2mXQhDRsYt+AmieCILJC049LKZZ4S9NORdQvthCNEOYiy/f/5fRiuGS9hpg39g2V1
 vVZgWzff/NmrC5Cn4fbIvgJvZmhebI5f3pw8a6EYZVOC0paJo3UjoML90xgnDbeKeB5qYNhK4VK
 5Zr8JjgQtxS9vw2S6S2Xnl7ya8BRG+2+eUv791Ox0qh4d27o42ujNBl6TuEfpgcPvHR7SA+aCfn
 chjk+/nRWAp16Rg+shLYmstz7ShJkTRXJM4YNSnYtoxT62PiyoGj4jgu0bXzIAOpuT0bME1U2bz
 qy0RjvPlxLM/fs247Gg==
X-Proofpoint-GUID: dI6LDyNl4oNPiFdeqMAO6RToaobAg_0v
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2MSBTYWx0ZWRfX9wjJxsUnug15
 /Q9+tbekmHnqwrP4kYLIPZa9Px6Quj+rLohtf0gNvFvQyD8jLqVq9pLDIgiCRyxZA2aKah2VMzw
 8HbN7F1YykBjST+VxRG06CBlznDKUsQ=
X-Proofpoint-ORIG-GUID: dI6LDyNl4oNPiFdeqMAO6RToaobAg_0v
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 lowpriorityscore=0
 impostorscore=0 bulkscore=0 spamscore=0 clxscore=1015 malwarescore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070061

From: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>

Add compatibles for the RX, TX and VA macro codecs found in the Low
Power Audio SubSystem (LPASS) of the Qualcomm Maili SoC.

The Maili RX, TX and VA macros are identical to their Hawi counterparts,
so document them with the corresponding Hawi compatible as fallback.

Signed-off-by: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Reviewed-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml | 4 ++++
 Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml | 4 ++++
 Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml | 4 ++++
 3 files changed, 12 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml
index 17fa54799d7b..44e3cde055d8 100644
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
index 77323fc2227e..666741e5869e 100644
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
index 373b1a0c9066..40c6f16db008 100644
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

