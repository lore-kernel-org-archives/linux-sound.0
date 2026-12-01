Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129290;
	b=cS9Qrax3zrcrtb5ywnKHTLeLrndMSPmvq8GC6S96AxF8oew0ISIEG2VAIZJVsuAKv/dh
	 l2uZ97UKVMZ6Q62l+AT9Z8rtajkkhRrPvypnV8Wxz8fzltNvMSCdVKKl2jhhTv6qvK+m8
	 3mZQjXv0iNkPfwtINLUC44FM0UXJFsw6H6M44DI8FnJhuxVl9gjAIbcdX0XuoFxP1i3Go
	 5EDg0+YuM03byUqXQ5VYCpg4YKIhyHbuc2ls6S4589jd8bQSRPlhsuPEjCNFZkuaoDAMB
	 TjSPkAFENihZdRZI78iRsq9Q/Mcv4rNVAJMb2f+n9wdZvy1Mf/UJw22fmaCMmR+IkhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129290;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dq0MT/nhP9kyrpQOEAtSEFac9QlsD7LbiwWw+vwZE+w=;
	b=k6k7Z5WNFW+p2q8f7RDHSip7BpnZGXq9VduihmquFDt33m4DUKxmYH+CiDG9GOAqCQ7a
	 pAoRpWz30r6RVdH0sTptkIZ1mgjcQgQhOflUuSmbmrG++nfIN8yUihPXkIcRXlNqxYnXU
	 SkX6Omk3/pUc4Sllq7ZjYcgsxS4/OsX+sSEb+WLeg8PEab8KITFHfQ5Xx7+bhTM/+bVYK
	 jZHhns93TSOJF4MYSkc5bLKO84YzUqqj81SKV8MewxmbjxzwMJN3vVbOmdwk7HpgIjexs
	 ElW9b7Jxg4mnaQYPWidjWqUuUwdgt6Ab9DXOgAZq1YcC3QEOKgMEWaIoVu7eChHKJpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GOLgXQRU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OF56KjWt;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59FA7606A333
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 12:48:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59FA7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GOLgXQRU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OF56KjWt
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQ7o71722618
	for <linux-sound@vger.kernel.org>; Tue, 1 Dec 2026 12:48:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=dq0MT/nhP9k
	yrpQOEAtSEFac9QlsD7LbiwWw+vwZE+w=; b=GOLgXQRU3jZYEFjC9cei1dkPzFy
	JMlSg4o1GU3/DsJYpjIWcrPxiIEsOEwvcpYkcwGyAADpcylbiJgb0h9Ljx7mCclG
	DV50vbEnOj8IBQUoF1L0jVf7BAD+qhJpCTsxA3YmDYQV+Ij3fsTIF+2EQrpCJcKt
	63lKeChGdW4OnF6mXOqGer+hFH7RqTrUZY2NaBkvSuqD71aEnJpXGid15CawAMBJ
	aH1D9Yxhqjf8Eif2xOYHmZYON2Jpx4vmtbnFsY6DkvTSUFOI0nX6Nm+5+aQmjdv+
	0St8qr1gR2p8mGHFttA88Ej4AwO10/+kBbXrwvA7h1gOz4HyuNBJfGWChjQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadhfku-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 12:48:08 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f32050e72so2546717885a.1
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 04:48:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129288; x=1796734088; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dq0MT/nhP9kyrpQOEAtSEFac9QlsD7LbiwWw+vwZE+w=;
        b=OF56KjWtpYabHCzHUM6ewc/0RLtABlVvohGSXyRmImUFX5MsHXx0JII9e9hWKffjkX
         8yLUzLW39U3fYocuBoyALhwtmRxbFbKVJzNjtKr9DZrfqQUIP4LYv4Zc0mwX9oH1h5/O
         aL/mtTIoFd2D8yZW46Qcgj3q9amAnO+C6bFfdxySy3gfOLvOFtxL9iQJ9oUSV8HWIxKz
         H4SrD1oAn5QibUh9WUAiEZ+A7ANcoZnFkGlEov0WIV/a8YAdc9jWphIPW3ABz4I04++R
         rzPCWn+xUOyAqHs5hmTYOSsEzy10fZLVdRRR3ts/xzSi5xvR2UMO0eYwKYGqHfCeeSN4
         IkZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129288; x=1796734088;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dq0MT/nhP9kyrpQOEAtSEFac9QlsD7LbiwWw+vwZE+w=;
        b=KjBS0zqb7iiex3Q+KNJgGec8fT1rY3vzj9gxwkhF0+LVljgWYYqSjPLcRfjgg7f0V1
         wdMmSwepAKWJ//lFAEn+kjg4goYo/HGlqXp7PCQyC948HeFH4O6JoSukk0V69R/ymi6P
         i1379DapwaIW4kSTadUZt0JkfJvul3Sm6mpMEKgMIPnNWGN6CMCYp6B135QFlvbqhdvE
         2yCYVx/aJ254jJUxOK6d8oGo9nssX1yqazLEceMv15D26X6BNtR/LWr+KQ9WF8QYcF39
         TzD5SWvbQl2o1Ir3FEhFY9CEMDAmgx5ylYTKTDORcHIvfYQrQIQlomJ3BsaP1hKpUT6B
         Hj1A==
X-Forwarded-Encrypted: i=1; AL+hErGBJPcxxS6TODL4wTfuIoYhvVO9NJSA60hFVK2Br5cjdkQkvr0TyzcYmw4Ibpf6H1LF7C7hTf3IRkwrMg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+jaDrGO5fYpjmAOIZqET0r24wOBhqwQM7xt+mr+qUMbyZQbg3Z
	vh2pyZfqgqjogrjQxYn2NOvB7HQhQ1/zuyl1ldWvEeFAS3IDEIkHkqtfBNGJByfcdYjNDZTWcBj
	lA0LMSEVfFe0qd3Q+scvNa5N6vSUzOJbOylQ6UTaRQc+IE5QlxX1iUyUiPB80ZyqtQw==
X-Gm-Gg: AZFdTZfn7ok0SUqPn1gCqu5CrX7tjJOOPBwZ1t0G6FA8UpYAsVFVpM3iZRka3f5VDWD
	ml3472fAC/dDKYJc8KK6opCIIA6x7Fqzb1+Mk2WjC9wEGWUAcw4uGtpshkS4YZJFZeAA3fXxaRV
	opYcXtbTvIjg9luoeA+eTamllnyDinVL7Hm6t81f/7Z9MKmzkSpr4E+mS2Z9WiblByVb5UirlBB
	IC+lkEU4sobbzihdPNKHPihz1UBGrfcuigePtZlb0+LT0F/zZ9dce8e+lUVB1x56fwIE6MMgETo
	/Izdhd5kwUvrtmaZYfaORoHKV7abIPu/PakjunirQX/iIYpGuR5lOHwAtbD29+B2cvmMwBgUynm
	ndnK1ZEx81v5tT7HUpvCvwY3i+AjEdt0+p6JsjGY5d1Pm0TzXLfvaSP0v+nZpeLrI
X-Received: by 2002:a05:620a:2907:b0:943:f3d6:8e89 with SMTP id af79cd13be357-949ba99cb1dmr6737494685a.28.1796129287706;
        Tue, 01 Dec 2026 04:48:07 -0800 (PST)
X-Received: by 2002:a05:620a:2907:b0:943:f3d6:8e89 with SMTP id af79cd13be357-949ba99cb1dmr6737489485a.28.1796129287214;
        Tue, 01 Dec 2026 04:48:07 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:06 -0800 (PST)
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
Subject: [PATCH v4 01/24] ASoC: soc-core: bump MAX_DEFAULT_CH_MAP_SIZE to 18
Date: Tue,  1 Dec 2026 12:47:30 +0000
Message-ID: <20261201124753.196748-2-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-GUID: rdbVrgvClF86Wtkh8-gYoRqeI-6bgnY-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfXx1RQ2mLxrI97
 Upsjdbn69LfBZgxlJrYsfWkou0YurUJUSvQPAzb0o5xEnY9T3q1QZroyN8+Ax3fQ75DklFa45tB
 0MpQa8HKn6Hqa1Am7a3x7Pv+OE0thEABMmsQULS1/suxEw91giy6RQx6XNtQViU7NyLe+W11GjU
 OECswgVM5ZiMxbPMb/g9Rw90macPShdVsALG7Ost47+qlUTNtPGMIcagKpOygAAZCI5x/4qDBBD
 CnS/sDqkgVVT4wqnAGmLIWhNYZKmsB4qyEDrRzy3CBjMDpxBMw6eIw9XPCaUUew0kSO3ZV5ozS+
 1HZZWNxtdyFzN95anHosIPZl0azt+fCjq173r4PMke1HKNYvbYk/0Yt3xt02EBGWBloXPkhwQnK
 Td5dWJBQor8eij0HXy1XBgN0gFfEl75ADLQkxxFe9kc5c0lP29UnYaPtWZXDJ2lCOS5gyG1coKo
 I1+axcMoIIBj02aDxFg==
X-Proofpoint-ORIG-GUID: rdbVrgvClF86Wtkh8-gYoRqeI-6bgnY-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX0mAdVeyyiBuD
 7zYgfmbrUQIPDJNfkm0+vWl2v2FKB/ubmuDHi9WBpx19ILFGiA36xwWxugPiNCYgc1GXY3RxhHE
 aPcTDxonNfrr/rv0Impkw21RyvcCpDc=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0ec208 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=yC-0_ovQAAAA:8 a=t7f8eNB_dtoVRbBvnb4A:9 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050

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

