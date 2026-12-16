Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408233;
	b=j5JxHK/CCg5WoBMWphlsjiGhANJ1SBiijRFX6Syr09f3tagPSwjQ6vnuiz3Hi7spp+VQ
	 kCg5QXLz/v7Ur8OrxqqwWnmKeayrwJD8H0FbXGJXD+5qDQPz289Eq0OnyUWIqW+XJdHHt
	 W0D341PiSD8YRaipPLwlgi3Pgcm1xlb9f/Ot7XyBWEbaW3c4Ccobz6LuGIZSLBYCnIMjq
	 f9eNUWUatjlctcom+zJ6bqgx1j5gDqybyfXk1HAF6T3S+M4L8+mxXM90gT86o6149Fp4a
	 M8tcTYTp6MTZYd5Phrk93cEF3v5ik4//Mmj1dV8kGLwfnb/LMbon6Fn0INxmHsUmqHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408233;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rgfxun2Qp3iuRz13yFVgrN+8700CX63E0+H3JIhASQM=;
	b=dg4Ro7ZMd7rkjRX212TQF1ToPacQK4JtSooK6d3HE88h0qfsA+/fPzu7/gAH3MkzInM6
	 34A3wk9uTyowfbPyJ6J/I4hNhE0kJ71mhWtMI7PH/h/+dF17gVhh5TTVCR0bLY18F5rym
	 M6HQEOFo/Hgg/J5mYIbrUYn69mQvF5vPlEI1f0BVOMxVMh9regCOqtifoFS38FrixisQY
	 TcHQmspJztKReWRPlmOM1rQECaAFSoNUhWsk8TnJ67svUHN7E70fcobpAFQVHW0xs+z1W
	 TY+TY0YZd33ElVHXso6vvz879OwfRhgRuCJKsw/2SjkuieySGpNhLj9tQyv7bEzparA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n2rj0KVD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="QZT/2W1b";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA2F8606A686
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 08:03:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA2F8606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n2rj0KVD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QZT/2W1b
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7c9VF2148620
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 08:03:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=rgfxun2Qp3i
	uRz13yFVgrN+8700CX63E0+H3JIhASQM=; b=n2rj0KVDacTYuBmIKVv+xHFzxI3
	CSx8cVhBkLC2RD/+Mf0LG8W0TO1ssz+Kud/uwOBL3JXDqU5OlhqJ6ueB5FhR2PzJ
	djoLngZC7pBEbjYGadO/VhQxYkaZ2UuYpUejP7YQ1SZiQXessvZjcFwl8376Fvt8
	NJjKDExaSx8bH+G5U3nwau6YA1bCLKVHN4EGecVWmgAVzu4EDj/7Xc/MnHFxA/Tp
	W4ZyI5S0CNXRov+i2k/1UvByUDSxLJrBVtK6WStjNSQljayJGmyx5nEyVkvWCAlF
	s50mnnN1pL6Q/VFenO5pwk3qnVCM/KLG0z9hb32nYaFkK0VaRqnchKS8NLw==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7sp1y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 08:03:51 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f01759ea54so1388210e0c.0
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 00:03:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408231; x=1798013031; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rgfxun2Qp3iuRz13yFVgrN+8700CX63E0+H3JIhASQM=;
        b=QZT/2W1bX5eyHYiJEQ7SOLQv+zwCTPS6AJCLz3S4qAK2Rj7KfzwajRnHWCakDKhKgE
         XtMwmAzl/Vo3UvaL2700Ba8VaH5plTb+fSB45Wo7aggg0mF899FM+tLf/kPyg8tK/yUi
         qDh/P0Amrs2+m7H52k03w5u+pzK4+3/m+daKqiM+lf84VluGIk4dWIKCNG3PQcYL5vwS
         TC3kG7UNiOo0vgOkqYeEB+aJpYA2oWc0kCCnGnhAnYqPgZEFq8A88oeMz6Ccwe8K4VPC
         WrTLJkWXYTWhJ9ZCZZjwqyZwQz1rIX/1Gzo3DW+wB75zf0UN+fb81EUuYQSkLDT4bgeN
         ggnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408231; x=1798013031;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rgfxun2Qp3iuRz13yFVgrN+8700CX63E0+H3JIhASQM=;
        b=wt8THYqS8VBQWgLwsrUbTlj17zmcIdm4zxRUkBgVbvjmod7DwNGAJC1mUiXXGBsC7H
         ir0eSTaaygwaP7Kij04vNbcYwLGk8Fdse5uPZixYV82pv54vsiTzS44T3glb3Zbyg51v
         pniWX4/20xO1ydUkVpHTyGz7b7H8/5125QeOHlO1PaEkjcmk4adP5rfDWlGkzgT0w8Xn
         rkODRNasGSgQ3n9i85pZ/CFs/S+x/f5x/RMXX3IdYOzFciC2vnZeofgFAOgxm4G0B/Px
         svcz+mpuejQ61lcOZ7aRriOQsnv/MtutDsRvbTPIiB8ZHpEwFg2WnWFqnA0klBz+TtJb
         LDhQ==
X-Forwarded-Encrypted: i=1; AL+hErFk+IrQZFo1KtJNcacz9ruAVL0be11kyOSIv2ZBwxAe08hhkWWCKarOMizNFExQUFXaswfSZFjUaqMmxg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHyJ2qmUr1HriRdNztWALTw4rND2TBdb/1v49w1MHFSCsrrAO4x
	R9P+EyNwM6wZBkH30z7UrRF79/3m/oCxZw0rxWZ1ey0D0s8ePxicG6mWLxXRgtt6T7YMk52xnQS
	kTiB4heIXxW/+LqWLPd7LojFXj7o+ac4woUGdcsjwkUdXczRCGomcSkhg0moUmgK99w==
X-Gm-Gg: AZFdTZdB8cQcoeo5guxGJvR5pUVrHuLckfuKG+aKepXwAQPvjAZg74JNOaQyAKuDddx
	WXM/UO0u6g6xmrXEld2ROXXUn5dgVmZTMj0U57MH7x1Fo0pnVvRfW/7SSs73QFBe0j2vYrPZpJ4
	pcEikiEmKplKvE/VJq71vyhQnlqgnG6cP9iEv/mHdp/SKb4AYKXY35Jc9bUMaQ9C1d1Ct1KuEgN
	Jvaz2ySp2Pzj/bNg2Ko4CnLaSbaGPBjAtk1m7u2twXkBtKAlGAD+OF/pbU7OtSQdUL7xVnCeNmQ
	vNVq1qzXcdklmucvO+e8OZsekMQn+TSd93WoLB48Cv7JDUpAuj2yc/V3gKitgNR+r4Z87UEkOWj
	hoYxj/A2C5LKm9Ix1ILW1/U8KWPJnVdwINoo8KixxeVnpbSGeig0ib1IczATJAuqRas9EaQLk8A
	8=
X-Received: by 2002:a05:6102:8098:b0:7db:28b7:b059 with SMTP id ada2fe7eead31-7dbd22f27ddmr284104137.10.1797408231146;
        Wed, 16 Dec 2026 00:03:51 -0800 (PST)
X-Received: by 2002:a05:6102:8098:b0:7db:28b7:b059 with SMTP id ada2fe7eead31-7dbd22f27ddmr284077137.10.1797408230663;
        Wed, 16 Dec 2026 00:03:50 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.03.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:03:49 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Randy Dunlap <rdunlap@infradead.org>,
        Shuah Khan <skhan@linuxfoundation.org>, William <william@mantly.vip>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, alsa-devel@alsa-project.org,
        linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v6 05/25] ASoC: dt-bindings: qcom,wsa8840: allow one sound DAI cell
Date: Wed, 16 Dec 2026 08:03:03 +0000
Message-ID: <20261216080323.19893-6-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX30jjvwOO3Zpy
 0PKNcKPgqpnLoNBe3nukVg3KJ7a1DAyQXYtzwy/s1N0XLFRfaAj6/5kjtPvQIP9oGPN/Pdio0M5
 d8pl0vj7rI3DmIeegmbTFVSkzjqtfLfyCPoS0TSHcxVDpggvLLYL9JG0Mbdjj/M9YWFXo89AkOy
 /KNhtkGuU1L+1f2L/TkaNHTOtp+ViHpP7WuCtc1siuAifF+mGrdIEQ+yLMucVG8DP4EeZr3kxGl
 9A/9Cskr8vTAngsT2pfXjWMEs+mkLN+IE/mPWDi3bMyO/kZ2rdJ7kL+2HK+1eNkDU3f4IwobaF2
 pvQVe600cgTnUMJmzMjdueJ+PAB99Fo6gW9Dp2cjUXKUSL8GGU4K3GLW1GZlSpdZTRy6teYYnkA
 74dhZ81/EYfyA23Z65Sdk0KaWGJ5qcZnGNSn1Fkf3wKK7hBN+mIaohvrpzD2MHrlWmdhmGfufjm
 YgwGRTrbJb0GqlPyjpQ==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b2245e7 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=kSI3p4Jxhxt2vPjtXf4A:9 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX2bfkgONVzcWo
 B2hysIZbdq4KcAKDMUJfmsL6hKa8L35iooKGb5Fu18S6ClctF6GOA49r0sp0M0V2vmWOjBKww1m
 JTt/Cx/jsnZvmp2XjG++xjemCN0eap0=
X-Proofpoint-ORIG-GUID: 1j5MIs7bFzTqJhZ4MlGI0MRBos61wwE9
X-Proofpoint-GUID: 1j5MIs7bFzTqJhZ4MlGI0MRBos61wwE9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

The codec now has a VI sense capture DAI next to the playback DAI, so
boards which wire up speaker protection need to address them separately.
Allow '#sound-dai-cells' to be 1 for those, keeping 0 valid for the
boards which only use playback.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml b/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml
index 866c5e780fb0..42ae6d60a874 100644
--- a/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml
@@ -41,7 +41,10 @@ properties:
     maxItems: 6
 
   '#sound-dai-cells':
-    const: 0
+    enum: [0, 1]
+    description:
+      Must be 1 on boards which use the VI sense capture DAI, so that the
+      playback and capture DAIs can be addressed separately.
 
   vdd-1p8-supply: true
   vdd-io-supply: true
-- 
2.53.0

