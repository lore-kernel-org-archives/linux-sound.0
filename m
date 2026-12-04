Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383886;
	b=IFOmGQBzFja3UVPhrGLSuaiBleIEfOHRNlK79Gj7HXQ2uGql01hVQ+rJfqQN1WpoiMgA
	 QZjfBR2uu2SKdDa5OnNZHsrVvs5TwL5qXHXv6o4l8k6qBYBHNGZuTbU2ePRtZqqsTxGi/
	 blYdu41DTcZ9YG667/S9sbctHHVdjSrGfrv/lNXu62+Gab9ptIEilVmjMZxR8q5Y18O6u
	 uWU3L3cy0C7RYEpPIMEfh2XYmz7TmrKo2J9tP9q08by8mtuuP8NNjbg5psbQAAIzlCQfo
	 wPy0bkbsbuICWLOybB5I5uo4VN9H4TVOD3vqBikw9eSHj+T9It/EVeiUM8CwL2Lw+cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383886;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dq0MT/nhP9kyrpQOEAtSEFac9QlsD7LbiwWw+vwZE+w=;
	b=kEVpxE+XOA4ehCiLX7QreJi7BwIWBlYUR41fAO/qKSjvAVnbus0tLeS89026zc2RB9w6
	 dnROFTocFuX/wxT1/quplpAAKoCyIURIA82NuKWgS/yTIHt0zLvD/tAlFFm+cB9z+gt5j
	 JojCsIrlcHEKlcQlFXuD1vafrzkfrVALlEfdyYzvWjB1aw9YWr1XeHcD7Y5nV7jw5bQ/5
	 tUzhCnxyJLW/knKMEfQahMl1ovxyhJ7kNkkSpNJrnJQ6A9hRDOx/owALLaayu23mC1lwz
	 xi4GwEpl1z2gI4wwuif3HORuG4YCp5nwoi7ixXjoE3GVEqFomJb3QUe0wIYpmbboB7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BwFv4fjf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eg1wKWbg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAA8E606A681
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 11:31:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAA8E606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BwFv4fjf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eg1wKWbg
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BI2u43556072
	for <linux-sound@vger.kernel.org>; Fri, 4 Dec 2026 11:31:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=dq0MT/nhP9k
	yrpQOEAtSEFac9QlsD7LbiwWw+vwZE+w=; b=BwFv4fjfVzlW+b8mmcEz5LCR0T6
	rxXzBPdeHk2AVOx/lvWj40iATTLIjAKnGBdR9Z4qXZnajG5P4CXCoAoRjs0E9WOz
	dEGREpBjGaN+pJFgnbJV+o/k5NxUGNJLzHQbZYlLEWcqL9Cnfnj2vN/DxJoyXVS5
	2k01s2cQBD4S2/J7qIbuxZFHjrRBT8cUYZXRjpL2kvHIkPhPMtt2PZRQXoBa1cjZ
	GujUo5KGJ/+BzBB2CVBey4Npr01N6ea3pnMjD0nbRbZmn/aSSYU43Zuj0JuYW42Z
	955RmagcSAlLDoXWxFWsZGogpNlWBqSmD+sdtVChDvB7orv/vDQPB750fcQ==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7s14ax-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 11:31:24 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d57f6ea49bso142072137.2
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 03:31:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383884; x=1796988684; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dq0MT/nhP9kyrpQOEAtSEFac9QlsD7LbiwWw+vwZE+w=;
        b=eg1wKWbgSC0xsK3auwbddGnszTnW2p1Y7wWtJt6i82NwQ7r9bsDjqPhC4pHUnx36ai
         NU0C6L/loVJU7DzCuP8wKp5T56/L4LyFjageSQUk17PFvdBTYnoWBUq0lPqjxvt/0edK
         rXNo5KfPz6sx0ty6+JBnLHzLzbwI/9sW/lc4/ArMxCua/Yi/dMGWq/RPDTeKp31mL9y/
         Il4JmC5zdzBtwa4U1RV3NBqHTXvx7A+nXd6a70OR01Cg+0Nt6k2KLrr1GAYYW4+TAMSE
         GGrzyDwEQEVlxwcCE+jlCpUUDKlWTAHIo3g4VFnsPsemJS7JDni42yd11sFqvTlLwcXc
         NASg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383884; x=1796988684;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dq0MT/nhP9kyrpQOEAtSEFac9QlsD7LbiwWw+vwZE+w=;
        b=H8Xf03YN5Q06swg4l8YIdyWV0X9sGD1guSMMBrn3ZlaVNfSkIwL06hW6J1Y7OmQD7K
         AHZVcop1jYCkHWtVe3nv8ESRsgw9xvDmZAwTh6HpvsOgGBKqyEWHWKKWbwdD8lo29+HB
         HTC88sUYqxwtZzGxZafCdopKO4UkZCVn4gHER0G1kSm/lcOOctywGTeOJVpdGwDa1VBg
         PWz4AwXwBsGYUV5kZihSYPB4wcjCQAGAyoL+mZCrKLILCLCl4CkD7+YkzBHdQwr7jReG
         DVjpV8aL1c87NAOaNdQmLJo3VQ+KxQVTNQ32XpXdyijzAAeeLs0fQgKsslMh5MJxtgds
         10Xw==
X-Forwarded-Encrypted: i=1; AL+hErFOS7KhyZ61NSnuQNbUXEoeBkAPjOintWfV/1x8RMUvhusrsirOI3pRhUXZrQVb40pQTu0JkV97aNRi/A==@vger.kernel.org
X-Gm-Message-State: APuU4Z8seOBvJwThRlKvhW20KKzRzYgIIyxqnQqjeoBV3ixb77z1LMXT
	45a39fL6cTnAq9pQ0bpPmyLj0wTXEGu/0cpgCXOCFqATF8XP5KgrkkcjfW+DCfyps4/RuN/PG4s
	ZLnkBGMgmJMMGl5op15ZuA4RDW1JuarC23B8O29K2q/OVCyU4Nglrs6wwwg6qQ0vAKA==
X-Gm-Gg: AZFdTZeX2SBN1N6i+4uXrGMITAERokner6u9l6bB9qctMdVSUnF2w3pjZsi+jQFhSEw
	C+7O7R8iislGFqV6LLF3gU8prsXKlEqhphoahBxO8flyJKi7hHw16nqky7Xrs3YNNH9iyFo8981
	00cBBdZ+7LVIBgQwilS/1NGs3OxrfePqGhkqiP/0I8oqVDHi9qjH/30wWNzjZYjphmyEvhK97/n
	Pf7Hzti/d4DkWjGVSU2lS66huPg6msa2AoAR/H5sruBPj6C9qmte8ZJ4JqeQ34EwUgFwiUznJaN
	xx+Q3Y3PUubNjOJdVbIheo6J+B1AnlUqC/YMV27m4vnScPjzUhA0klAt6hVGI6K3PjSNekaxZOv
	C0Rxaj2J73k0i+ESLULLN40i/D2NhVKA9cwep7HrzNJ2v8aJgmWSRmGSHvCPPcwHi
X-Received: by 2002:a05:6102:644c:b0:7cc:1a41:20e7 with SMTP id ada2fe7eead31-7daec740ad5mr1087839137.7.1796383884148;
        Fri, 04 Dec 2026 03:31:24 -0800 (PST)
X-Received: by 2002:a05:6102:644c:b0:7cc:1a41:20e7 with SMTP id ada2fe7eead31-7daec740ad5mr1087824137.7.1796383883680;
        Fri, 04 Dec 2026 03:31:23 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:23 -0800 (PST)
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
Subject: [PATCH v5 01/24] ASoC: soc-core: bump MAX_DEFAULT_CH_MAP_SIZE to 18
Date: Fri,  4 Dec 2026 11:30:37 +0000
Message-ID: <20261204113101.1141644-2-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX6n5PoeQN0mm3
 XsiqIs2Meb9UrcSbgr9KwKpc9/TuQd7HAftOGpQql4EsanLzzl81eWyQ2DgBUjlxDuHT/4xmutM
 llOL9TbkgOV+ek1ZJtUc3wQRW/B4yBZzdgU5+vzDrL30sf4q4J99AtT1uYvS5pXPC/jL8IBvoSz
 tUqcK7CnIyF83vQ3TTB65LifdpCePsuSCv6TMjVDBun7N+vMX8+6ibKo77kXowVoAJT+m/3boGa
 dMxv4DIMZC0R3I2OGr4DMdeaY7Ibu64fPIOE91Nm1ZwErdVxYj2sDs8shQiJVBqbWgJiizgCPFX
 mDUT4r04W1GxWm72azKUnI0eDgLLhhMbssopSakuNK4pHIVHunQr1vJtwBwcUZBRgaPPSv+FUot
 uD9Un72QqjoC+xzwN1xr9snKArtoVxeWGJVzd7kxZrFVdz6MieGpu0o4enyMcUK00Gjtr/wqu9L
 FbgcfnhMzG12Zci/a+Q==
X-Proofpoint-ORIG-GUID: 6HZoGpSZvQzxEw7YSsk6bfBfsqw2JkXQ
X-Proofpoint-GUID: 6HZoGpSZvQzxEw7YSsk6bfBfsqw2JkXQ
X-Authority-Analysis: v=2.4 cv=AOKPfg2Y c=1 sm=1 tr=0 ts=6b12a48c cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=yC-0_ovQAAAA:8 a=t7f8eNB_dtoVRbBvnb4A:9 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX/JPWJP/+ybMb
 rDhz112uIxMZHYbHmR0CyYXAoHkmwI0lTqaV0RYJEy5VPz5rMyO08tY8/dlmbPrvmHmpL8uZDOK
 mJPL9/IFUsNTrwRhGtMV3zcL+jDzTBw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 malwarescore=0 phishscore=0 bulkscore=0
 suspectscore=0 priorityscore=1501 spamscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044

The WSA Playback BE on glymur-crd carries 4 WSA speakers plus their V/I
sense feedback for speaker protection, which works out to 18 codec DAIs
on one link (4 speakers x 2 DAIs + 8 SoundWire ports + 2 WSA-macro
DAIs). The current 12-entry default ch_maps reject the link up front.

Grow the three default tables and the cap from 12 to 18.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Acked-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 sound/soc/soc-core.c | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/sound/soc/soc-core.c b/sound/soc/soc-core.c
index 894a81b2d983..29b1e7254f90 100644
--- a/sound/soc/soc-core.c
+++ b/sound/soc/soc-core.c
@@ -766,7 +766,7 @@ static int soc_dai_link_sanity_check(struct snd_soc_card *card,
 	return -EINVAL;
 }
 
-#define MAX_DEFAULT_CH_MAP_SIZE 12
+#define MAX_DEFAULT_CH_MAP_SIZE 18
 static struct snd_soc_dai_link_ch_map default_ch_map_sync[MAX_DEFAULT_CH_MAP_SIZE] = {
 	{ .cpu = 0, .codec = 0 },
 	{ .cpu = 1, .codec = 1 },
@@ -780,6 +780,12 @@ static struct snd_soc_dai_link_ch_map default_ch_map_sync[MAX_DEFAULT_CH_MAP_SIZ
 	{ .cpu = 9, .codec = 9 },
 	{ .cpu = 10, .codec = 10 },
 	{ .cpu = 11, .codec = 11 },
+	{ .cpu = 12, .codec = 12 },
+	{ .cpu = 13, .codec = 13 },
+	{ .cpu = 14, .codec = 14 },
+	{ .cpu = 15, .codec = 15 },
+	{ .cpu = 16, .codec = 16 },
+	{ .cpu = 17, .codec = 17 },
 };
 static struct snd_soc_dai_link_ch_map default_ch_map_1cpu[MAX_DEFAULT_CH_MAP_SIZE] = {
 	{ .cpu = 0, .codec = 0 },
@@ -794,6 +800,12 @@ static struct snd_soc_dai_link_ch_map default_ch_map_1cpu[MAX_DEFAULT_CH_MAP_SIZ
 	{ .cpu = 0, .codec = 9 },
 	{ .cpu = 0, .codec = 10 },
 	{ .cpu = 0, .codec = 11 },
+	{ .cpu = 0, .codec = 12 },
+	{ .cpu = 0, .codec = 13 },
+	{ .cpu = 0, .codec = 14 },
+	{ .cpu = 0, .codec = 15 },
+	{ .cpu = 0, .codec = 16 },
+	{ .cpu = 0, .codec = 17 },
 };
 static struct snd_soc_dai_link_ch_map default_ch_map_1codec[MAX_DEFAULT_CH_MAP_SIZE] = {
 	{ .cpu = 0, .codec = 0 },
@@ -808,6 +820,12 @@ static struct snd_soc_dai_link_ch_map default_ch_map_1codec[MAX_DEFAULT_CH_MAP_S
 	{ .cpu = 9, .codec = 0 },
 	{ .cpu = 10, .codec = 0 },
 	{ .cpu = 11, .codec = 0 },
+	{ .cpu = 12, .codec = 0 },
+	{ .cpu = 13, .codec = 0 },
+	{ .cpu = 14, .codec = 0 },
+	{ .cpu = 15, .codec = 0 },
+	{ .cpu = 16, .codec = 0 },
+	{ .cpu = 17, .codec = 0 },
 };
 static int snd_soc_compensate_channel_connection_map(struct snd_soc_card *card,
 						     struct snd_soc_dai_link *dai_link)
-- 
2.53.0

