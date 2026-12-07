Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666566;
	b=YgBaQTyv+m58ZWiZ/0gIi+OHjg6xXirkYqOERUncHyaxwefTusHnpr03GzP3qQQRtqNr
	 rqrg9u464jEiponKzSYTo3EDTtBWBGWX/dHSkKSND6ALge3ufV4aakWma5/p1u8TBfrdJ
	 NCPphwnt18Lgdls5mMKDUcH0/G8l3ZlWLuQlUiIz1trWID7mcYcsuSximxEbsqiCRj7iT
	 aXSTJGmNCcBlcoIt6NmJICtAwrZEQPfmAjfgFvV1f2MLpIytFJJqgoOOuAFrGD/1chEKe
	 etE/odILq2DU9MRgjGHRR8pXu+2OWyTi+gTgutA6k1dEfU8SdoUPMQAnTixM9sCrcWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666566;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=E63qoH/qorjQAE57fyRrTqoDBIr519Osbjad1KVzj8o=;
	b=mb5e7bP8Tl4T3ybRPr7/OBofI/gvdSjmQ3tjarmhCFgwdGFyA21br+XiuJ45tvHs73vU
	 kbt8uekZnl+nYMtVWJIvXHqZMrUuAxIm/Kd/PQQQEo0LHEBDT7cC2WijkTrC0j13qxIbn
	 IKBzGD5q+IZRx+F5nnzOiMyULrm8HGPczIe6OeIft2zF0oRaO2ClZpfit4FGy6uJiYvva
	 2TTMrQkKUhUkU3/hU4W16sHNL4t3UGWrKtHCucJjRikbl+SnTu5LZeZxLHHS/WnILXpnC
	 hb6x0nXRhaqqLBngziWw4MaoUnqYgEV4WQP5YRMlOKr5yPBAoNyE8KFfQGtEr7Lro5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y2yY5r+6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aCE2F8Nb;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6568606A6A3
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 18:02:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6568606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y2yY5r+6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aCE2F8Nb
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GV9HN3864623
	for <linux-sound@vger.kernel.org>; Mon, 7 Dec 2026 18:02:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	E63qoH/qorjQAE57fyRrTqoDBIr519Osbjad1KVzj8o=; b=Y2yY5r+6w/rj3sFt
	omEY5A6EH/nwwa6ZqMj0ycLZ9JUQaESEcl0jsu5pkKwaU6Xox6jArs+76wP61r8h
	6tADprG7Jlth89JsloubTasyaUJmJq2O2+YTtV3XSwJYCm/nI/dYJr4r6PycW9gf
	26KWWUxt3mKWYfTFVtlQz5NqkOB9pJKuNsfzceo/dguSf8wc4lAhkUVBKYQzoYpL
	pFN//G42m43bbgdRBPdwzo8QIks+dA9PrQJs58mJHKdNJTeDq2jVg/MZdyxBCFv5
	mejVTwlYm8CjqN/yRir0ypgjrDnr7aZNFzZsbkrIPAVVlG9vIOEtSILhpSwKbGEy
	urywHQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduayhx0k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 18:02:44 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4cd0f7abfso4857454a91.3
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 10:02:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796666563; x=1797271363; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E63qoH/qorjQAE57fyRrTqoDBIr519Osbjad1KVzj8o=;
        b=aCE2F8NbEzvmTlxAcz7TaSBzNkUfb1mOXzr2CWszlA1HSUmM1C0wR/0LRgvwpEuyRf
         zB/C+KOo9rnhrjRxoTYuUqV2VJmjPLJmZamnC/DL5goIfa96LS6Yletn/nxDzp5N8+lN
         TN+NTDDO7zbfvZGDvkjKZ4nOkQ9KIOE+nXkxl8HuifjxOxdGMI0o6W4HmciLssOXZjqY
         55v10tp39y30g8Yy46ehaEU0cQX0pWhcHRuKdYr/QOasfJOrv/zSRfNQ3lMvd4AM8hEr
         cvT9VN3FucXWxgKFJMTMsJoyVg6Bm8A6HyKhkXgZr8TzFWni+HDh0lODUF60K2FpqyvX
         pLig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796666563; x=1797271363;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E63qoH/qorjQAE57fyRrTqoDBIr519Osbjad1KVzj8o=;
        b=aWPZSGKCJ0wlf3gwnOuRdnWvJJsK8T0HSZbR0Ao1xq9dQ9mCEkr1pnJXgqm966qL0C
         nZhhp94RiSK+7QhtHdA8fYPHcY1u75EUXfZp+Kfv9dOrKbPTBB7K/I/gagf2gfqOCc9O
         uhG6gNJhGTTXuWDu1dwF6OCAiNrfHtccaXOlr9Pa9nZomgb4H6nJc0RWK7WtU2SclzEW
         4wqzi11WcQZt80UghC0wqvBocB9VaVYivcvOd4F/Z+C/Uag8AX0ZonsHq2oaheH69Kd5
         u/wh6H4L1qkaM71PSOGdgZSl6UxK2Q9HF3j97GHTjjEVKOVkTWlDYsQovVARS9Ma34a6
         tLpg==
X-Forwarded-Encrypted: i=1; AL+hErEI6ZMaXI8PlFp8QA8bGE6tbLCkmtkaYJUZmNmkF1iXH4iefhjbcQd5tXxciInoEYY4caZuLKzb53KJlQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHHsmGBTBDT6yfLgWT/geChUn75N+nLFzj0W1JM1UnUW1mllC6U
	iTuSUOjZmJYejz4WGlW3HQYhFv0fmZkScCoODJLEKAjsARMF5xjylQoJ1xE2flJZKdGL/1IYeJ2
	o9KUB6EnHwwxtjMD4javof6Mw6ox+hLNNSE5oGnkldLGzbZbXQXw2wRokp3BllEHd4w==
X-Gm-Gg: AZFdTZeonqt19KgO4mlMcM2bglk2VbWtkLaiyBzuJTRqF4xe44l07oIqrQAz4L3HlAG
	fWSgipmg7KF34OqmRBaiuoREe4NsagEuedA0VTmSrxr/h4Cbeka4KXQXZBDPdK7u0g35bY9rpSt
	B/ogi3ESPNCXe66Ui4zQAgi+M0cwwW+YYhYhkErqt+QFOa6CaZ9BsIe1hX8JtsERvkgz3XFxZYh
	kbPZiekOVhZQFYN7GnlDMmkjpsQuRSmpBwaTqOGmy0A5LUkdaKYXruy10BmZuaFTLfH2q7VtjO6
	TZ9FjaacS6vIc4jWRK9LPeaZInLuGea6DmtZLnTT/Zf17RwzdeOw62STcbeN2yvQAkiLfpHFCkQ
	QlW60luXKF11QJOvvvQOqDLrYaoeUmtEOE/DYFIfycbG+S/uX/QBTzMxG2qJ6/jtfAHtu3JqS1v
	CkuotCu6vi1w==
X-Received: by 2002:a17:90b:2d0b:b0:3ab:b39f:41b9 with SMTP id 98e67ed59e1d1-3b5e06aae44mr10430987a91.61.1796666563280;
        Mon, 07 Dec 2026 10:02:43 -0800 (PST)
X-Received: by 2002:a17:90b:2d0b:b0:3ab:b39f:41b9 with SMTP id 98e67ed59e1d1-3b5e06aae44mr10430967a91.61.1796666562713;
        Mon, 07 Dec 2026 10:02:42 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd40701sm314690a91.11.2026.12.07.10.02.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:02:42 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 23:31:44 +0530
Subject: [PATCH v9 6/9] ASoC: dt-bindings: qcom: Add Hawi LPASS macro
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
Message-Id: <20261207-add_shikra_support-v9-6-0de030b0b6d0@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796666524; l=4580;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=uaOWSI1mT/AKvDFjhjq5kWFoQyLzTacTmiM7+2lGetI=;
 b=hykOcgKbzXaWTfr8njb5iwjEmMW72HVoXDISnyqDoak8HndBYC+pj2vJ+lsS5MjvpqYWPT2Rr
 I33OPuBauDdDbCog7j+pE0DGCDfg5JYPiJZUcICO1Q/GASJcmHwNFPf
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2MSBTYWx0ZWRfX2ZyNI8wXAO45
 KRjj9oEYQ0WMxkF6ywPEIWnqMBtsO4Ra11qZgA8AVeqsWI3gPt25Cff16V+sWdzdao4fhzdSnYa
 +DgU/6H10fg/bM/xXC2Vvo9BRJPI5zj58tS0gPIsAwFJgy/YW6IXTqfGocEKJtCDA8vxG7Yy8PY
 qHmXBt2/weqGDY6UCiEZP7jCU3sZC7g2Wm1E8kzjlJKFH9GIPiwaICOzdKlU85qmShof3AfGHea
 XA5vLBBoIMPIcK+pLXJvqFgJx6VoQ6n23yyhOKXjr5X+LX4j49pX3Eif8fPPy4KuOHK3O0gDCiR
 MJkDqZ9zOCrYOKzq7ABqjYx0woOIV0rKWRPA6OwffWk0wa4e7ti7CCTUzyldcS+IhRY4o2OUfoB
 yhaxinUHcuJuSmDnUWQfxRLUfkVgvlVXBjm0/Cdwo96bKPXFHot6U6aXjR+KnWc/PkDswXGwITZ
 0aK6IIK4D+su/JJPbjw==
X-Proofpoint-GUID: 5Owt3Mb8v4To6zvYdaV8LpmKsKLLYDmj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2MSBTYWx0ZWRfXxuqh4q/JCh/4
 prh58lUL3R+wKYOePGWLj0+5nJ8o1p1ATSHtgWtpwlr5/ETDidXJk524h2IfC2pTFmWXdoXHmNk
 9t/WRC+RromshhZPqBexQVzr7ydxazc=
X-Proofpoint-ORIG-GUID: 5Owt3Mb8v4To6zvYdaV8LpmKsKLLYDmj
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b16f4c4 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=QKLxUzbeBypczxc0BNYA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 phishscore=0 malwarescore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070061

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
Reviewed-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Reviewed-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 .../bindings/sound/qcom,lpass-rx-macro.yaml           | 19 +++++++++++++++++++
 .../bindings/sound/qcom,lpass-tx-macro.yaml           | 19 +++++++++++++++++++
 .../bindings/sound/qcom,lpass-va-macro.yaml           | 19 +++++++++++++++++++
 3 files changed, 57 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml
index 2c4792aa337c..17fa54799d7b 100644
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
@@ -164,6 +165,24 @@ allOf:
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
index 093343f96f67..77323fc2227e 100644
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
@@ -151,6 +152,24 @@ allOf:
                 - const: mclk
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
index e11bd006557d..373b1a0c9066 100644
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
@@ -191,6 +192,24 @@ allOf:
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

