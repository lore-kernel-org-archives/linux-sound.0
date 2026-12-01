Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129294;
	b=rgNrURAM2GS+ywIdxHJioteOb3lL/JxU/ZBxLQ0sa5SXnm0mPU5h+o26A8rmkcMZ0VSd
	 WIC13x3eYyGHipaebbeGDFqWcqJ2Qno/P+mTqQswK0YKuLEy1nba1K/XI8/MbLhqSH9Nu
	 Zl1wNccIdBEpwoyjBI1OtfiPuo2CMd2R8x6uArcsJmSRTYC1Jsd/4J+U+uNykoH39zqsF
	 Po1FnYylq8d++8DTc8DQ3BoADvp56G77L4G3ibJ9mhGaEMQt4cSLKR/c/I4+vfqIDggWO
	 tLHeUXObty5gZZnn0Efkd83/doBov42VmNEqYZUUvOIQpbSbdkYh/BZlMqzHe17JIcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129294;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HIb9xlJIhjI9YDLc2oWI7XAJanJkt4/BYklOAqG9eKU=;
	b=BNosxtTrzv/hI4CFKIoXVyqHDyDhQ72ItxUe8+tu/mR+404VsbI133axfym3zYjHAM7R
	 mTMQVHNIx5s78VfktmaiUu4k4cJpDi6xrk8DqfGpt4mGL1qXf8dOgP6xrJzfmM/sHQ0uS
	 pzusjUHcum1YAuZPyIW1RWmsdnk71JdJHwGOuuugfncko5t76uyBpMM594zPrLS/7FK13
	 64HDrWdCPKgbmYMw65EQvuhKBFX0zFqgQuK8UL6uytltB2r4RC5NyyzsCycqUUkd4yq17
	 6j27kqCpULLZe23n6226s1Yy95jHN1pFRc1ihBXOBunL7B/IaOZX1TnDvVwhR757S7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="VZ1/pRQJ";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hLsPiF3p;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D287606A6AF
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 12:48:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D287606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VZ1/pRQJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hLsPiF3p
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQHHJ827536
	for <linux-sound@vger.kernel.org>; Tue, 1 Dec 2026 12:48:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=HIb9xlJIhjI
	9YDLc2oWI7XAJanJkt4/BYklOAqG9eKU=; b=VZ1/pRQJjyApxuir+vzsaAoVRBh
	dTqgUDEL855WeWwUjkT1UjP5ANWFOO0odHD+wE+u7rCJiqKBqgUBLa/Lwima7Itr
	JYryY/LSDdTh6PWF14uyTywOg/IL6doJRqE1zyGIVX53LdKEsRxpKA6wtFKxt+5i
	nzuXl/FN3+gx2hTcn3OnvudL2Ry23/M+ixC1sO6fr9ShSWTfeM380l0MTfQE3XK+
	2cqUPNdRppRy6sVzSItxoNSZbMbT9Ay8F3CqA0gsUdMzW88t5GHMADKtcbpKrC9D
	VHqVJbleSOHWMqTIaOFeoXhJbj53845jBBeGSOoFBzLOEkKHiS/q9Zm2ASw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts225n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 12:48:11 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-949b0d3232fso1561441485a.1
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 04:48:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129291; x=1796734091; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HIb9xlJIhjI9YDLc2oWI7XAJanJkt4/BYklOAqG9eKU=;
        b=hLsPiF3py3wL9cqoiP1H+SRL81IHpYA0Qr42nh9B2eMRA/Dcg2PlaVA6lQ55AO1w7G
         tc/GyCjGyv72QYFTfeAYmsVHIoKTwxwrmQWapnmPJDXJueZ93GI4rWzGJggveTA9jLOL
         Qls5YbzqdeUvZY8O6wgz0mFsgeLbB+tNqFGVs2PcKWOg7sCfvumnh2yu9Y0Enf0WCzmU
         8XgS+vGmx7GuLt4C1VW5zTfu/Jujv2PrVWjnOQDgo9NRdLFGISjDt+mpusuWq/A0/HO2
         aNpWF55s4nXgtWW3y1g7aokLM8pgg7FmAOBweVo1ScIfJB9MzFIB9QnJ7cqYfkle0xaN
         BfNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129291; x=1796734091;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HIb9xlJIhjI9YDLc2oWI7XAJanJkt4/BYklOAqG9eKU=;
        b=vs6GN2UgwN0xwNzQP7rFGt6oryUyF8FltRSsuiPS7bR04EvUijHjZxYOCiUBUzXNPI
         d4rYZOgkvjv6/qIXC31B5kGKDW7o8diQwlOeo1/xIrI2TVqy3RJj7xafIftnjRsIpy9+
         k4u7VWgUGmmHt8QqdhOQiS1yFspf11ldBOqhxjMa7sbCr7OQljqSclBGc+BpSoRGuHku
         yq/lv3kUv0oqVBw6R7k0pEUKvC/9NcRwnFzHTSra4TZpFRzx2uAntgKIWDKIZrCeQQ6U
         fj228blFXZ7XoMhnjbUguxEgQeTwucz8gXIREuLQDKUPubo347AC0EL1NxnzsKg845KM
         x63w==
X-Forwarded-Encrypted: i=1; AL+hErHEZx0v/b7tlgzG8eKLymzH9lXav22j9Q5GsZqN5MVIYfXYxC3sD0UQaSw2K+xN/E9iHBitKxX3rXkpIQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+JvFwR6Gc1pgU0ydn7ez0RqGow75Sj12asnmb3pykTVJrfV6sm
	SnVDUTupe23Qlnkglxzy+IK5PVPz4UP+pgGXQB3Uh6IduJSgXHQyq/YH3NeXrA+CP6SeJDB3KpY
	rFOAQUnECI99M3Ay3NoLkP3aH0LKeiAvQvmUXFMPLE1OfFxSUR5ovHHI2USNNwfHQWQ==
X-Gm-Gg: AZFdTZeTC9yEz4D692zvm2qoKIYmHtQKf6f83kZtXacwERbLUfM4nNNTDPtt+fEUKSR
	zR7gKDIgmZLbv9sRhslSRE+9r2qVT0akdsi/b8hkIYFt9zuJt2RdM47MIL0+zn/5UbK1EQMrkfF
	0PnWpxdTAILFmHC3iFUd9dAEbuqJYKuxioJr+NUPCDdVtmboSoSuC7nd5j2zkP+mcmkGjAy01wZ
	iAiE14ntpSY7pmrNPjnFz8vSnmk+KX7o2sLxjo5LHK1YmE262G8ryBdcdtVQjIrJYKURNCIGWcj
	pg9jMBxxv9L35QqNLren3hgVYIiL2sBD2dLpt1NwKTiU9UB9iNW6W4n0qZFA1d2RkfOrT3sR9TR
	dgtlQki8FK6Vzxva2XhtaXDYjkyuDUMeAROnU5BOxy+H3xExXt6+FXD9ii0l4rhsx
X-Received: by 2002:a05:620a:7118:b0:93e:c12c:43ff with SMTP id af79cd13be357-949bac8120fmr6578146385a.76.1796129290628;
        Tue, 01 Dec 2026 04:48:10 -0800 (PST)
X-Received: by 2002:a05:620a:7118:b0:93e:c12c:43ff with SMTP id af79cd13be357-949bac8120fmr6578141385a.76.1796129290153;
        Tue, 01 Dec 2026 04:48:10 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:09 -0800 (PST)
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
        Shuah Khan <skhan@linuxfoundation.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v4 03/24] ASoC: soc-dai: export snd_soc_dai_stream_valid
Date: Tue,  1 Dec 2026 12:47:32 +0000
Message-ID: <20261201124753.196748-4-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfXw7K3qmmyVG6m
 6o2Azr+1V7xivjU2aPcE1+QiQa7Jhr6Iw6ti/OD+NWLOwZNYd7/Dd9/7UtXs9hcJe2m52MNILuq
 Iqc1Zvm07nO3ZNkHQ50wIX1UtKgJpopiQPSkiXPYybc46f7k7eMY6ituRrwqt665LlrVXReleDI
 OJ/LEbUQgLKeMCvvgFtfJECLBi/bGrJo78r1bK4JLv07jYEtevn2SjdffhwjoDEmJfhaGEW+reA
 MninNVhoEowko2XRFQpospbfAEFE1Cc7/7U9aBLy/fU7pEc6nsqZE3C0x4laWPX74lANlYYwItM
 W1Sa8FCWPYu1AugpJBzFWQ79V2Tsc4+Xib6CvQw3tdLvKmlfV3yvcJ2Rg7ZyA42r7Q2eYOoySKF
 4E9Z/pk5LhImQN/R21QYLFZAX3tcTz4i/oW9KiZlnZ4S6VMNLnbrRXhPL7bwQgYetDONL4M9qGJ
 I0E34KLAr2+GPdiMF7w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX5py1cCc58Fu2
 vQ1ibv6y6H20PkNv5PaMrxgb2VbnlHVbgSx0+80tQP4U0vQTy3DgLRIwdCrZmm6kFyPeu7iKRzW
 GbEAVPrY70hNeAS2H6xsxhU1e7Ey7wo=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0ec20b cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=cE0UM4t--Vybx2cbpv4A:9 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: uv1yjPWUBDj2_Zvip7ko3fd2YbuGpA6T
X-Proofpoint-GUID: uv1yjPWUBDj2_Zvip7ko3fd2YbuGpA6T
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050

Modular users outside soc-core need this helper to filter DAIs by
direction (e.g. the qcom SoundWire machine driver, which iterates
codec DAIs on a multi_direction_codecs BE link to handle each
direction's stream runtime). Export it.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/soc-dai.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/soc/soc-dai.c b/sound/soc/soc-dai.c
index 73aea7291fa7..8224f12d0fb1 100644
--- a/sound/soc/soc-dai.c
+++ b/sound/soc/soc-dai.c
@@ -706,6 +706,7 @@ bool snd_soc_dai_stream_valid(const struct snd_soc_dai *dai, int dir)
 	/* If the codec specifies any channels at all, it supports the stream */
 	return stream->channels_min;
 }
+EXPORT_SYMBOL_GPL(snd_soc_dai_stream_valid);
 
 void snd_soc_dai_active_update(struct snd_soc_dai *dai, int stream, int action)
 {
-- 
2.53.0

