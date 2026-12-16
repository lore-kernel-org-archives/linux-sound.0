Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408235;
	b=lirt6xQvHnCR+Tr9vKeACH9WGPDcMbTYOatRPEUqeOvVHyalIhGNUuwBf60RZHOKRnk/
	 PLp2mGW19ySyxKVtgKeqKZ5ICLUj89eJyW3wTY8jT3DumVjvYdL/HwJDjdNtzALbwpVMB
	 lWP3xxefbJl1SxJJa/v+u1dya2nXXkHiLHTnRxejEzW0acM6dyr/QAI1dlTcX5eNoTQc7
	 Hc0/PUjTqBWUWxYx3+MMLct8B6r+k/R/7p4ajstL1bEGVV4W26tqlWkPjzSSN6cOOv9S7
	 HBCNhxLGhe92zpgiuLDfRgawT04GCd1avpYPrmAVjVcFPcrRGw2I80pthcpTYt5DC+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408235;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mEdyDfpSnjiNi75pwVvixguKB8znmyWxwcul3WuSZHo=;
	b=LFbj7kvXPj/JQriOBxIYSx7D3vhMAT/xf+AkzVl8zc+TsmQ4rxl6Jb9+gBLAs8OI5TJr
	 phmCvdGYeacw7DR8EklL6F0TTNExEXxyM7y6HkZ/rLHh5mpMe7fjnSK+o2mt3fSOS0i2q
	 KziedswOiLCA5G9mjRLWkIaAfWjkeRKhstoCjH5jEuNYvmhWp5z9IGkT3Xy/62yx3TTdr
	 CFhWmRdUCNUi6DvKnuUEXxjOYKragTs6n3ferJWOQE9q8dSW5U2oikiaaRiFWolsWAWzw
	 DtTdYWhoGk3VWHTzt2B2x0ZTFzmw1ZuPsMXJQmYcdR9R8dQN+JBKroHP/0Xc+nRkb9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lCg+iCE3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KvvgqZ5j;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93357606A6BB
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 08:03:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93357606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lCg+iCE3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KvvgqZ5j
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7oQDM2957265
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 08:03:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=mEdyDfpSnji
	Ni75pwVvixguKB8znmyWxwcul3WuSZHo=; b=lCg+iCE3mlqHTJxxtXnIUGOhrvr
	ouJloCPzP3OAF+9YqvWNJLXGerpsVlUwfW8btcskI9QBLLRgu/eVOGT33Nxo95dK
	O9t3INDW2K0Uo+MYVPpJ0uIUvaABh9VBKIQfGM7sO5J1DdkGd+pd8ymp5L/JTbaQ
	kyqJ4SdBHZK4MRzxRP8ncSTk89+IJrXNPt1jNHztD8WwbAu55C9urzVEiVIcRd80
	0K3miDoWa2Usb2XZQs1S+DlqLwb88lVpnp9641bQAAnAcr39ks/tIH4GcVuwSqD0
	3QIAPYNqaPtPhj9kPado9Ra19XCxWlxhxp2fk8cVR77OEKxvKC1/0s/K5Qw==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs1bss-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 08:03:53 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99076c676cbso364184241.3
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 00:03:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408233; x=1798013033; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mEdyDfpSnjiNi75pwVvixguKB8znmyWxwcul3WuSZHo=;
        b=KvvgqZ5jfY9Uz/+qlNoxTVzK7mHRv3KDqPSB/x8ehn/0US3EpWdKzHibgTZlhXPPrt
         UhgJiCu8c1R4MgsnhQnH4FgDlFfwN1x9wcRQ7hFaNICTNTHtFVA81ZDSa1ZBI5xBaS7J
         VoHJBEKifQfttG6ruGWD8uebnxRQO4m3wRhnCm9fOZaUVAJIUR/bA+8mNjZNNPJJJYGW
         FSEvWegXnTvsJudJxwNmrSUtwKPJMygOiVbvxoy/9jGCo2YNRMoldprsZq0Sl+ru9rJH
         IbC66MuTDzIrjoGxMoVJ9yVdzUIHqTm0zErpr3s5H2hESy8ip4oEoy3z1W7SPkW1s3E2
         llaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408233; x=1798013033;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mEdyDfpSnjiNi75pwVvixguKB8znmyWxwcul3WuSZHo=;
        b=tedGPvJ0aUYawGLdwoImWg3+rguSepfsZ+UqyV2zPeARLhkWhzo0PyvCGPH7VUHstU
         cWMD4s+iDvzzil+G1/N9Qfw/yHB45/2/RROKKqlcdAAPcYVlTtePh5y99vmeD4RRScE4
         n7NK+6JuIl+H3K/RU+mohEw2kgBT3sTiHGACrQAxJ2NCYsQtqTY5pnYgCaN2UdkPQ80U
         w1mgiJZfqxCwPo3LnnqH7JSvdZ6hZdT5naqPlxwWNTzR8Z6PGuWmftZ5uobAyLjYkD5F
         rMOLRsLlotHi725bxkc8tzP9ymIVbwPxQtTlHdANaJoP0aBZqYlpQ/yyLrDm8YWgde5j
         EQWA==
X-Forwarded-Encrypted: i=1; AL+hErGtV4KQOmbfA898jDrXO/22ts4qngZ5Opw8B7/IjV5FBCozEyDE53ICOp/uvixU8Iru+exMWxDnpeZE/g==@vger.kernel.org
X-Gm-Message-State: AB4q+uG/f8c5rgahUkrhOo36lblSHT49pEXz4nRvRp6mZhORRFesBEMQ
	lNiRYIHOUXHsBiLIOj6Pv+ytlPUcNC4qTBZF1VxVj47kSG0I/tS5WTTVxkOtl+CviFJpx7N70IU
	MpOt7qkdIdbp702zrYYHeyKF/3ze/yW6oLFZAxCczfsieTeZ9zbKy9YqAoZdTWfab1g==
X-Gm-Gg: AZFdTZenb3GgMUJXbkT1Qe/np0hK2XbFSzNEyxtfuNrzikoBmWBimhrEq0Kz58M75uK
	zyWuvVHD/o+pgaEEymQu/UxOxCtijk3mPQGT4cgHqnlJ6rRBnujo37sBWUfBRmQJ2OncbEZOynX
	I42K9oyk/Xn965SSnq8Q5eNh9VfYQXKzSg4ej7QIozW7C4xri0KW/jkZeVBJufTVuJo89qykg6X
	yt1S0tS2zvnuivlns9P85edHg0IitDDBUXDmLPe5v9cARET0cvYlqu+UxWbXlu/bmkwXTkV7ytA
	nTX2xz042Qkf+vp1HZv62SUeUEiupqua5lGAHiK9X1JMMDnnx6Nnr58j5R2NLzh1kIy9v06/p/J
	VuLMc+4ezR/w1qUUaZGA/ZeACm9Qbqwvz8c2G8EfowEI6k/uRWFjn7Bv2Li/JJ39+6E/ZQlHSVk
	I=
X-Received: by 2002:a05:6102:dd0:b0:7db:341e:8da8 with SMTP id ada2fe7eead31-7dbd25a25f5mr440447137.21.1797408232705;
        Wed, 16 Dec 2026 00:03:52 -0800 (PST)
X-Received: by 2002:a05:6102:dd0:b0:7db:341e:8da8 with SMTP id ada2fe7eead31-7dbd25a25f5mr440426137.21.1797408232104;
        Wed, 16 Dec 2026 00:03:52 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.03.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:03:51 -0800 (PST)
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
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v6 06/25] ASoC: dt-bindings: qcom,wsa883x: allow one sound DAI cell
Date: Wed, 16 Dec 2026 08:03:04 +0000
Message-ID: <20261216080323.19893-7-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b2245e9 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=OvKpkuo21zVkkKGiR0gA:9 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-ORIG-GUID: NuSCksNir5Rl1QBDrtETnsW4nFy-Ieme
X-Proofpoint-GUID: NuSCksNir5Rl1QBDrtETnsW4nFy-Ieme
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX314icRv7fuDi
 iYhfkpsqgelXoJshPQJh27FmJxigA02vO4/xi1RoFfa18qM5Qk2mYwMARGOhLXg1+nOybFzHFrv
 4C+B96xrR2GZnsQVgpHlrX9MhHYXhlk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX1issJ1zrV2XT
 yPUQsTUPjwj3cw/szxFZu1BEsRoV4qEdhzRHaYozQ7kJkqbbyiJkibdeeZZo1bgAntSYL/74ZjO
 gtIzWZS4WhBbmm5oKU3P3KBbEuVl3AUm/Zy91oQibd3gJ6tKLcAPNnNf6jM+FV6+Htjqna1xnFX
 XZPW0Ya5citWiYCNrjr48wCk3Q6uJ9QN4nQ6d3Ygp4dIghwHcpd5C20gBwyljWfuVMiJZp0Roe1
 mlL4QUZl9o8L5Nuuk4yIQUE7iVfH4qi8ZIV70cewuctk8gzOT8cyRSA0jVDZtUjKjovu7tyxwwI
 JgkV/P5YrQur6nBzpyGBz+c++FRFSlPC5UuvA12RAmvEZyDlDa5QvokT6szi5zLZJm012c2fG/U
 5cKOSFfVj4W661oebCC3gK1bInPw4cmt91Hjf2cpeYciR15AXgbXCOah1jiV1kRiFY01vz2M5OL
 3uq5nIVLhQgbVLeamWA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031

Mirror the wsa8840 binding: boards that wire up the VI sense capture
DAI must address playback and capture separately, so permit
#sound-dai-cells = 1.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/sound/qcom,wsa883x.yaml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/sound/qcom,wsa883x.yaml b/Documentation/devicetree/bindings/sound/qcom,wsa883x.yaml
index 098f1df62c8c..c60b3fc3c023 100644
--- a/Documentation/devicetree/bindings/sound/qcom,wsa883x.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,wsa883x.yaml
@@ -48,7 +48,10 @@ properties:
     const: 0
 
   '#sound-dai-cells':
-    const: 0
+    enum: [0, 1]
+    description:
+      Must be 1 on boards which use the VI sense capture DAI, so that the
+      playback and capture DAIs can be addressed separately.
 
 required:
   - compatible
-- 
2.53.0

