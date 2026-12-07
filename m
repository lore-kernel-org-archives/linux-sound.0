Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666538;
	b=DL6m2JVYZ3DENhl+GQ2k6XPfJAGYysjv1R+49/QY+zDiUziropd8dQikysqEMudj5Dzt
	 lT/PG4wN87DstycOygAu/hQO4NJ0NiBGLY1y/mscPHqxEO7euBXxz2OaEuGgZiogsTijJ
	 N/p5A/QjuHzXYc+R/yGSthuEVoJddOSCXDSOdfaVShy4blL7govwUeNKXyWzPl2Cz/mQU
	 lqSi+BUXXw+3qitABDJqmCAbozh8TKsODsopDDNQL4psTQL2apFJP3vPhvp5ZqUN9VWnH
	 QiKuCmiSHoZ2pXPpnMy9e3tis2mwjYfCEdzIU3DNc7/vRXV/32DMDjPBDfHnWeCBWFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666538;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZSRy8e9K16aKWG1O52js63rmYXdAw814vrcbkdd4ld4=;
	b=WLx67UbqwFxHULMpfFiXGXUzvL0qfQEplQB7WR2gTqIUjYhAYJvAe6P7QZuXSJAPqvhk
	 2LyCx616SnU+EfrYnT0/JP4slEbRwKwnJcVkxKodqsLQuPzKwRVKze+G3c6DMNV/izJAU
	 92pjgPXMpbRVKtTmEMff7bUppW4vYPOcix0TaoZF7KcqOhB3iHmZlZCroWvyVkROpmBnR
	 ZrTivpO2BJkWHUBQkG7mY8i/Zrn9k5G61hIW3VLKJu8fz1UJ5xdcqveFsszbEz5pXkfKR
	 USeuTLK/eGFfU6InIlErCQz03igd6/7FhyKQZO/O/HLO11V4eurBDXqxsX14X4MSfzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j3Bxw1LZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BclQLD5d;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6AA6606A339
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 18:02:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6AA6606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j3Bxw1LZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BclQLD5d
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GV8hd2338010
	for <linux-sound@vger.kernel.org>; Mon, 7 Dec 2026 18:02:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZSRy8e9K16aKWG1O52js63rmYXdAw814vrcbkdd4ld4=; b=j3Bxw1LZUHCKpDl1
	2iXFwCiGgWNM9to71BDqLCkKMcOkVlmh5lX0b5L64RF0Rit7E+nJTOHUyhKxlGbL
	lm7jyHOSxfSG2Rv9lRe25j9TV9UJyIZ0GPKe+e9zqxCbEmTqJG9Z4Ad04yXX0Pz+
	rklxIcVvPpRj7MTXWfXFLunIJPHNpGubrt9oFJm7xH5a0n365cbl9lMq6IwhQ8G+
	sWaRKdZ4TTA/692HXaM0NLZRXgp9uAMgk2TJ+Um20wKQlaJ4QN3simCyuntxRn8u
	UI7B9yT9JjFKFJvtZB0N8o4dcXIUjt+UHhDkQPjDv7CDAFGFcgX7UW5lJCg80CjQ
	unBqFA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqsj0nf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 18:02:17 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b5c5797c3eso3485940a91.1
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 10:02:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796666536; x=1797271336; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZSRy8e9K16aKWG1O52js63rmYXdAw814vrcbkdd4ld4=;
        b=BclQLD5d8SRALMJfFmsYT45U5DW0Sh1arvmcQHVHzD4EvApFehLua277H8T8h0MiOX
         yXSwEWCAlGXWf5l2uRDZv/iw7XrOOj3AHOx5GmTMl7mMz7YRme4J9ZSW5z0yIT4rL0oD
         k7TR5SWEXJsxYnOHKR+WRJ4nUg6Uzq+Jf5NoWgTA1KK1hL8RxUcdOffM9Pu4TrHsiQNz
         6Rydhkz7s3aY4qTBXrNtGHNgPycoaI6dSu9PuYbRmzTeTpKRsKkS9QINSiLqPI73l/ta
         fiA4T7ETyKVslA2B0fFs9JX8YvKCqUyvr+nteZgWJ6oirypsGrVauBp0/HRz5LLot3Im
         TIiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796666536; x=1797271336;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZSRy8e9K16aKWG1O52js63rmYXdAw814vrcbkdd4ld4=;
        b=RNDxRpAfBXIgdZ8WbXS10M0v76KyOTb0HT/KrtDtDQ+cMIBiTByfO4IOWplIujRuNj
         4Sa8BZ4pq/cO2ShxYFnj/eeuvl0rcJyhs21k/JSVMx9aBxkSjNNtvxyTYgnFgcyKbB2k
         GylcblBRiILRLcTe8LzzleSSyztBES/IOOFNWx8DP/TxbqWpGeqTd70wSf+YpkoyKLyE
         LgkLuwH5odVfb4EzXLOZ/p1IanBt+T7kcH4BUC8ZTJosx/X/4/9KXpWEtUPU6aszMvFH
         w0iv0hERx9xgsS2s7+apbYL/Rp5/XFofr7ooFaXonQdLxPMv7prV61jPHN5HU2PTs709
         nbfw==
X-Forwarded-Encrypted: i=1; AL+hErHEGwiS54P66gYHRlWSHA3zcUZVJvC7UQn+gKlsIPt4A/y18fztuURtV0ZpV6OMPILxmQkCp7zNtOT7YA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFCHPlkRlE/ivDJox5Jog3AZzrN+xaA/1zduwMzfpEeEpvjQzYd
	MUc6SNq6b7FQ/0Z/oo6hqS3IXMIzK5jRTJKYPavaTKBnFbRbHfaF7b/PxBsvYe/mG6qigmBaraZ
	I2jNqu12tKPr++NK76DrmqM/U49Xg/4H+50qqD4n1INBSnHiZOwOgE4ErQEmADzSsgQ==
X-Gm-Gg: AZFdTZd8Jylo3NRiPhh+yrUNiRmrY8uJbojEgWWU3NQqV9xE73/WmlTLPlnCQLzwAdl
	AyD4crrKV2JkZVk6oJ3zaYEKeUoLYTBMRxeRdeQ5/a6voWI+/YJy8E3N3nIPmyUjrYeCQKN0TGx
	XdihUbGSYBQ9XWHaAWPp29TPoLrWJMPCIfCrsA1W5dkJmXhp0EzUnOgyOvx57bqjZvABcftsYnh
	bnKc5UTAYjLQg00gO4eQExwdShvAQmk2PkU+3dfFBz9VkPIvwVUkGj5s6zXdRzDwobI5SB/uUJy
	m3xMlEP59U1n2Uq0SBr8Imp8hFjaGtdYroBklVsDGdn9nKDAWuixkdiQ9Q+x5vcvTXo0+NJlyxd
	MlZ5LRwJTIlYP5X4XyeyTmL1Sud9RU/8l/AiJ4ymNpl8wJ+FGevC/kx1B9h2swoDp/yhL1ReM3/
	01IfXAc0Cwvg==
X-Received: by 2002:a17:90b:280e:b0:3b7:e57f:da78 with SMTP id 98e67ed59e1d1-3b7e57fe582mr5106802a91.25.1796666536307;
        Mon, 07 Dec 2026 10:02:16 -0800 (PST)
X-Received: by 2002:a17:90b:280e:b0:3b7:e57f:da78 with SMTP id 98e67ed59e1d1-3b7e57fe582mr5106743a91.25.1796666535721;
        Mon, 07 Dec 2026 10:02:15 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd40701sm314690a91.11.2026.12.07.10.02.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:02:15 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 23:31:39 +0530
Subject: [PATCH v9 1/9] ASoC: dt-bindings: qcom: Add Shikra RX and VA macro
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
Message-Id: <20261207-add_shikra_support-v9-1-0de030b0b6d0@oss.qualcomm.com>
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
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796666524; l=2916;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=5utJkE2BiInX6PC06lJ4ZNS8ZlY2+uuBIKMGo/UOymY=;
 b=kQdS9yTwHfFkEzB/lwBK2Mq/Cxm5QoWqiBfgZH3uyg2kY32gJreZ9A8mPrIglfWorxQgXsN+X
 6ZiePJLauc/Ct/Q2XlDkKczpu/dYEOc6r2xgnRC67XR+cZIPQdzGdsX
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2MSBTYWx0ZWRfX+C7thCIBDldP
 dlJ4kn6oGNW+W0k5nmikBDRA/RHUhZJNJJJUC0IkYdP2j5F/ylanBLlL+SwTU13ThijnDe8BMNY
 dD/8yA8hDrpajR4n75iBd68RTQg/7YY=
X-Authority-Analysis: v=2.4 cv=SJfXx+vH c=1 sm=1 tr=0 ts=6b16f4a9 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=enWoqSm7ZukIuFDY9bkA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: etxJTS_W-mqui3HqlBVNRgMbZg2MA8Tj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2MSBTYWx0ZWRfX9WEopfQi/8qX
 s0cUPNpgqBXCbVsCDvInWeuS2p+qPNolgsN8TUQWoeLJnKKl4zQV/Kw5EWmv0J7/J3UE/uZFzxr
 +H04H4xiaUv0Xk0EWD287MHglSSwGW3CeNE7YwyfK5FsFK4wBCFJHOikLpt4Bpj/ogr3VlaBMFR
 a3OovNreH9F68Dk8uURyNgDvTPWOfmEcWwWfJCRUCQwHJRaqgKAbhnVZpcOA/Lg4Dv2d9s7ctca
 SNTGqNS7oweTWUwlhH5LBzflj0TOXeAxvuyjocP8Q6lSEbcBcBccx7xXwspvu5G+u6GAcZKeDRQ
 MBZE81zDdfakqtY92wa9/LHr2jwKooKfEuzienB1PkU50yD+Kwcu8/gn/2nES96ssvIeWIJHi3u
 IfYtMOVkvhHe+VSiiL38M7yS5YoTPYI2iqn9ra5RYyITV8cPwVGyeD3vqLn4KzDx+4Mxo7QGyZ2
 3zwjlkTlfma2MHj++VA==
X-Proofpoint-GUID: etxJTS_W-mqui3HqlBVNRgMbZg2MA8Tj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070061

Document compatibles for Qualcomm shikra rx and va macro codecs.
This SoC does not provide macro and dcodec clock so reflect that in
the bindings.

Shikra integrates LPASS codec version 4.0, which is not backwards
compatible with the already described compatibles.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Reviewed-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 .../devicetree/bindings/sound/qcom,lpass-rx-macro.yaml  | 16 ++++++++++++++++
 .../devicetree/bindings/sound/qcom,lpass-va-macro.yaml  | 17 +++++++++++++++++
 2 files changed, 33 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml
index fc00ce1e739f..2c4792aa337c 100644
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
@@ -148,6 +149,21 @@ allOf:
                 - const: macro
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
index 3f8d0b4cbde2..e11bd006557d 100644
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
@@ -174,6 +175,22 @@ allOf:
             - items:   # for ADSP bypass based platforms
                 - const: mclk
 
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

