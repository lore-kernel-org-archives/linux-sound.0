Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383889;
	b=XZNjHzYqeKX5iVFnBf9zfBmxgKoz6nlmtqN1Dlgb667lsVmUPaAQNHB7ZEg0iNyuuvZa
	 hnMy3U1kW8KoIG7z2MEoPqfpKyoI823E5Ke7DASnaaak45/oD0iQsKr+RasyzNnxdovPR
	 FLC5pCbXi1sdZ/3cb+6W0Zm7Wamf/me/M+BW14dViub7auSRPPO2H3kaG0DdTWSxEYfpy
	 uPO8hWHgRbxUx2JMcPDA+h4r+g6+J0SzzU1ETQPJebafm0quY3JIToAcLZXUowvBjW+uN
	 JUKVixiRHuGzeeHt79Hjilc/iHh6Zm+TusdLmXFLMmmVUXQm7XCndv5xt4ItVYoL36A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383889;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HIb9xlJIhjI9YDLc2oWI7XAJanJkt4/BYklOAqG9eKU=;
	b=vlNXKZGPFdGCcEWN7/hHn7omUUGxi3Fmtg033OE1sNvDE84+hiGtSQvDanlEhIdEaRfe
	 tWqs4CBEzFlpfIZsba2Qh0aJDfhYuoGj0087BZ/UG5U4/RL9dsRCw+Wg5ZLhpgCaoCZ8g
	 CwrRbX+7EcOYf1sZA4kcD56x2C7V9+uDDaHwjrChG6ojRcKGRS9NujvqOqssldWjG0CyX
	 OVKt5Nd6sTZ7R+KGvds4H3DOKD0DTHsoI3Hzm4FXwf3SHP70X4pRFT9yJi02cnjQ+9f3O
	 AFD8rD5vdt8Fw2RfavViHmQgXq2ABpgl27E7VbL1BuQ4Ppa7jz41DJvL/6xkASefV0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WmKtAPCV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kO1gL3yl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9E85606A68A
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 11:31:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9E85606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WmKtAPCV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kO1gL3yl
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BIkG6840460
	for <linux-sound@vger.kernel.org>; Fri, 4 Dec 2026 11:31:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=HIb9xlJIhjI
	9YDLc2oWI7XAJanJkt4/BYklOAqG9eKU=; b=WmKtAPCV6psb4u9Ekm0AdSVgz2+
	I0uwODxmiF/7NAnFqgdlZVMfuA053IEqJyxgxljRXkjoSMK+acZmooomUscl5uo9
	desWVVvT2dtKzy3fW6ez+6vBRrEZbUtF0DQsYeypVou0SdXCLunoHIXsH/H5E0e3
	kNxJnYcSoiE/eLNTfIwxfU/2mzI+CymsJz6w4LJSVFvNHK9LmXFHy6plputIIuEp
	5jpz6SBclQmaXjTB2pQVDte5ClBcOMBEZj/fcQAZ8HX6Xqk2LXcVGIdrB3ETbM6F
	buBwWdHAD6SoImeV84tqasozA9TvalTOXqI+qTNreY6NXpmjGodfRhbQ7tg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7ps494-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 11:31:27 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94975041698so463420185a.0
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 03:31:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383887; x=1796988687; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HIb9xlJIhjI9YDLc2oWI7XAJanJkt4/BYklOAqG9eKU=;
        b=kO1gL3yltybdvZbFACGnPt6pCN57j+jpKFxneM7GRxZOIA+WqKPErie/atV+t9G5Yo
         a131mLcuszyiv3ObgaOJIKMVfbSnJ0atvCypJ9cWMUtBBda35xR53/nifgx/XRWm9eE9
         L7H5T5DTGX9DRck3Gxjww9aq6E8jrzZX4C9udOXpmprjl9+93AMop+k1s095mSQS7r3o
         ZZp+q3dKkBJyaMH9f8MkWuj/xw9QC5KzcAm9QkL5RmLHue1nrhMYGBy5Y9G0Bxih6w+N
         m2DGFCKOx2sRtRnqGdWIMKTnv39HP3iNy3LcLGs63AyxuzqX7hWAeqAgCsSteieW52DS
         vmng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383887; x=1796988687;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HIb9xlJIhjI9YDLc2oWI7XAJanJkt4/BYklOAqG9eKU=;
        b=RNRzXtX7QE1cppOPBec4ZpCF5sgQMSRssNMBwapKhxvzLEC5GCN6VLRhsnlUphzdAq
         V85TGAaaUbLxQJiVm9APMbAM2X7u/xiDeW8ANouNkLgiS/+nTDbi6Z5cvMT57dPQZflG
         fEIxHpjpdKbipbBwacr6Kc36yU9jL03Pcii5X+Ihdn0AsB5xWSoFK8jtPh7s0+apMUf9
         YlYoNZIZOZGJwugct2W7bM+M3x3ETMpX2mXs3beb0kmZ/N/NZHOjyrgGd1gpTQql9H+w
         HHrYNi2r5CdagERk8rWJVty7eSrDpRWiTZdob5sVHxoia5kvZZrJ+ir83YAK4GIp4I1I
         rtlw==
X-Forwarded-Encrypted: i=1; AL+hErER7ZPq2+DHyoI5iaX6f130Lprirojns8J58yVDT8uh5zgOeX+pqz/yfOwKHaHsBxxu2EXogo3i75G6wQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/JNDwPyXWQQmgDv30H3TghbixoSc6/km9N5xl8VHvQrmH/PQIS
	PG36yur4Rr9mcv/Lcxua9SxcxKan/pMzvHpoDFUHSZ6JNCEV7sp8J9iAxMvyOFq1xyT9RT8NEgy
	vcmBJeXclDtdiVcfHzOiVv/vJkFnxyL7z3drzhOw5ZluN8IXj4+RnBVXm5tuPcchcKA==
X-Gm-Gg: AZFdTZfHLifegrlFk6qQv/3DtyTIMfT8b2996qHfUuXQwCxvDjyHFymqQxDAkCpfNDA
	tNoCjpfe1ZLjsE4sSiPb705yvBE6IuKS3+rLH2Tjna2ObDesj0I8WndzdmpD6nqRE76tfl3m3pN
	Jcy40ljf1rrTntlL7xFDKLpKodUZe2YpQKZJlUr5Cxfkzn2kETsmqcLz0lENlgVmOf54ZUcCeWb
	gpDkXQiKeNN3okvKTRQhW5eFkXJWNZrgK4eVA7n36qIds/exVUuDJULuZxCqmVtmz1Uj5POeccy
	V/BgXR8FVwmAc9C2riIb6nZaCUq7ZKLMCHw/fqeXTbCG3aZPj/VLkm+iUzua4cc71Q1c59baVtp
	DhCpdrDny02WGJTyJqCgGuYjeTI7z2iNuF2xCdbIJe16dIu8DXKN4zNM4E/CO/Fzp
X-Received: by 2002:a05:620a:6191:b0:949:70c5:c0ce with SMTP id af79cd13be357-94a722d2df8mr827720385a.19.1796383887297;
        Fri, 04 Dec 2026 03:31:27 -0800 (PST)
X-Received: by 2002:a05:620a:6191:b0:949:70c5:c0ce with SMTP id af79cd13be357-94a722d2df8mr827713185a.19.1796383886681;
        Fri, 04 Dec 2026 03:31:26 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:25 -0800 (PST)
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
Subject: [PATCH v5 03/24] ASoC: soc-dai: export snd_soc_dai_stream_valid
Date: Fri,  4 Dec 2026 11:30:39 +0000
Message-ID: <20261204113101.1141644-4-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX2NDnvPcrBCXy
 rbd3ujGG68DMxQOI16yfkZeG596pybu2s/wiaPsxWULEr5FgecXyitqpsB5ORscz6Ug7rIiuuRq
 iSQBkkMUl4y6NaFYhNtlwagnE3nBcCL6DETuFp7H9yQMeJ7uLF876f3ZR7Dpz6glIG0LT4viqw1
 FdmF3/G3QEOHigPtnOkuLFK2/LHMJdRJvTlp+GG0ZB6jjvAXNgPohHUSciFqOPRninagjJfk3wB
 GFT5E3uXtgBneJnfNMhPROJvTr7gToqLX9wmlXEr+2zN6vfZ8IU+j5R1Xyw/pHyza7zn/oR1Cwy
 ehUAfDa5j40JYps5hDUf24OpV/KQmsv38ORNxuJroMbwagxhEADRgavSermPeXWxG8cVn9GfBR1
 REV+OiloteqSVs2xlvu5m83hmGDFCGEfS3SEpvQKss8OHweCHEIxTPemJKGCO5CcApyVDyqUf4d
 37Bi8ui4XdwYb/tMpbQ==
X-Authority-Analysis: v=2.4 cv=DMUacCNb c=1 sm=1 tr=0 ts=6b12a48f cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=cE0UM4t--Vybx2cbpv4A:9 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX+Ut4AegV/Kbe
 WWMNhUnMzrssyeUYIAnm4SBSLhV+EGsbMcA2FriqZi3c0hQmzrds6r+1SUw4iTMex/XMFa8Um88
 rwSbbnI2Hy4TVK3Azi0AzBp8DrCeBK8=
X-Proofpoint-ORIG-GUID: HRlUspEmZmiX7xJeV5MO5FlGieonku7u
X-Proofpoint-GUID: HRlUspEmZmiX7xJeV5MO5FlGieonku7u
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 suspectscore=0 phishscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040044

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

