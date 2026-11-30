Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073794;
	b=rqh85YaI+D8b1oprpqwP1A4bAQDNMx1u+Ra4fIzAad90zObWvz99M/sX7SaG3Vjt/qxc
	 Rfi6z5YS+ywk/oWUj4AuMAXEVxFg/A8vmGXDVaOzNYMqj8Rdh6u33NKxvG6KdZBxBZbR/
	 DmNY2lR4WvyPOBa/tDqrro21iswKxC9hhdXx6xoHOEE6qfZ+F/p63q0StguP8h3ZHsHVU
	 wmu+0FSJinrDpAEFMdIE07XOycWWqBy4pcjyUnvU9aYGoVQNSitYu590+7ZrZAar2AUl2
	 w0ALo90FaGA9YlwLpXosNREa3g/VFHGTiivkWJe2UOkEYRYjBtyATE1A0e98rGlp+Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073794;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Nz8BjQY90ZjDAbLji0BuoKMCvbz8SQXNDy64wIluF3E=;
	b=PSKLPUGN2eNIOUkePMqB4zhHkfE2V3yNbEuVc4VnbUWzs5eUCmUN3Wd/9fIwdNMyE7YK
	 XHTshzUP3YVMKqfnbcPu8hNfJoLh64qrrGHpxpt+rTCJMr4sCu0v0qBTRYuqFnd47g7Bm
	 DpDktg1JMNajXlZV11i4PToEIlR8qcyBXzJ5nRvO2xD0SXRAyny1F3ERXAUITlo7tTi3x
	 Q0iiLnt8wKaVqtNxzshi2WQZNb9fJVZvKcxYw7VvZntk7zS5kfZMxehiaXAjfN8urT6uj
	 jeUZnpk2FY7zmLEGXa22YrzNjn6Pe2dYV4CdLECHcm8Vp7ZODxfu3reNnIMelV2+1VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UvJyZd+r;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QxTdrHSA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5E7B606A32D
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:23:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5E7B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UvJyZd+r;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QxTdrHSA
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKx0993812542
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:23:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Nz8BjQY90Zj
	DAbLji0BuoKMCvbz8SQXNDy64wIluF3E=; b=UvJyZd+rBDt/wKXtqWf7QJmoaTd
	eae08j9NuIaqR2fx+zuayk2RcflOn5NSuFo7kvdidEKm3RW7aDiR/NJSwDnIyU1E
	Ii50QZSAKrm1U1z0FvTB7FCqT07H+irsxuc3qoqkUEqNeUTG9m8EqXaojHJqcjjd
	HFo6XL/3W44w1+bXPrm9uVL1vuBQrC5kMKObrdivf11Prs0sz6AoResb6/+a3wXO
	EkerV9/Z+jwnxZy3EhpnkIwSJ9EEwC18Eynans5MSKO5BydUwtAe32Cf4XDfIp6J
	1zrL/7Jfm37ucCQu6FeytiUkvd1u7nsDGYIHX6Hb6y1PyRX5VEqEGQYfmEQ==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbg2gc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:23:12 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9210bbc04abso205858596d6.2
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 13:23:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796073792; x=1796678592; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nz8BjQY90ZjDAbLji0BuoKMCvbz8SQXNDy64wIluF3E=;
        b=QxTdrHSAF+kRyM9BFjYzkDCCj7P4quYmmeuDVJ1XGXD9ACp0Q72GxDjdu4kDlwdQuE
         +87m4UNjnz3qGyVS4pZSOPLL/cbIQl5K7+xpile6sHYYl5LY4Dy7rh3tAGT+Hy1KLbZA
         qnpmdMwp7Yu9fY9b7OaEZ97A3MPP8uCFnOADoOOeG8894YZlbxd6NqEMKbitcU8OscWS
         2VOsjof4XnFSdM4GJ0BKPaWiZ9O+nwlk/NHek/qsdePzC23/8AQ89IOngeYhWy5rr4Aa
         vH+pd+iTmHCyuWp22Y0AD7eiuhMWiU6VJODS9UgQe/2keCSyXp46NikpepQqiFYJC7+r
         Qt9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073792; x=1796678592;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nz8BjQY90ZjDAbLji0BuoKMCvbz8SQXNDy64wIluF3E=;
        b=ktvZV6a42Crx3AKMH07LzF38gkm1/NyQMVTRcJlCZGTLKHOnCgif1TLanev0EX1GaR
         RJ9hgYuIPMALNvbmoBY1h+hoM8IavaN+bfSHEqMCJBTJjTZuyTye/DzPAe6e4ZuGXR7f
         5BQ1o6Wl1pFXrZjymIDoS68Br4q+k8skE5Hx6grqBeNiE5idlzaetaK4M5d0mI7S5DKx
         +MFmtXH6Uwb0NMchzTkw0FODHKWjsw23Q6TAKZqQbpaGAe0lBCp+d4rnInbKJUDh3u4v
         WzB6n0G70Zz9/rTwIdsjzQyqe+k821fDK+rMHKojRHbxEVFcCxonc84POSUiM9RN8KY/
         ZJvA==
X-Forwarded-Encrypted: i=1; AL+hErEW+SdHR/gTh0STd5xp3Z0zwVd2tI6yigC1/OcQXSA0hNTiSIgxnNt5GZ+2wWq/OpQrgm9ji0jK2uk5GA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9Wli2AUzrQ++Y4Ccdq4xPNGEg2E0jecnNcNIN3KSiMX0ztql/F
	4IReHUXHSry3ovHUs+rBuluUrke9xmlBdJRItd9HFQHKQRIYWbBbciRAqLdMhz87ABQpAsUnfgb
	V49FcPFs9n/89PoI0B3tf+vyzzgh2y5uSWqjXJRBA7hvmsFiKGXw8tWx7BPnBc+4C3Q==
X-Gm-Gg: AZFdTZdZYVztonTt/aN7YYn+7nwR71AHNWZN2FaKsOEnXRhK+pfpXglXv8bQxzDF3Gv
	76XZZv4vSqHXFfl9kdHQ5FaiqoiWwIqSk3CDvZjXRAvwRQE7jWklHHUf4+3RGKnwFaZZvck/2GE
	H3Kr0tGOud9ITpXEWr6JITH+WHmK/YSoaEbqzJvnhtB0oHsQCOJKu3DvybcSN2Bou6MNPqM28vL
	pq9jpAFjSI8PgLJwoWRBQcX/Nya/ihdU8LoykbFKyzUkGUk/pWgfkEGsuAKdZsAw2I4s81/w+ZT
	cu9dYnRT5V6QfZ4bqUKNKKLVNLRwx/X9NcE/YJApDukyebqrf5dx3aGYOALjUGqk7L8iaZiQ4hT
	Xl3FFxRLQEBSEC0ghQnvQwfS1tUfhGOeJHznsMKO/tcGkaIfbhwfA+J8Eq1supWuE
X-Received: by 2002:a05:620a:3904:b0:93f:1ff5:8908 with SMTP id af79cd13be357-949bab13596mr6897445685a.41.1796073791952;
        Mon, 30 Nov 2026 13:23:11 -0800 (PST)
X-Received: by 2002:a05:620a:3904:b0:93f:1ff5:8908 with SMTP id af79cd13be357-949bab13596mr6897438785a.41.1796073791395;
        Mon, 30 Nov 2026 13:23:11 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm792580515e9.0.2026.11.30.13.23.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:23:10 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Ravi Hothi <quic_rhothi@quicinc.com>, Jaroslav Kysela <perex@perex.cz>,
        Liam Girdwood <lgirdwood@gmail.com>, Takashi Iwai <tiwai@suse.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@linaro.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3 01/24] ASoC: soc-core: bump MAX_DEFAULT_CH_MAP_SIZE to 18
Date: Mon, 30 Nov 2026 21:22:35 +0000
Message-ID: <20261130212258.7376-2-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0de940 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=t7f8eNB_dtoVRbBvnb4A:9 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX6UrdBW/TYBKl
 UBpB4rULxWteSGHnOHJtjfaCNrSeMT/UWc/xapPKi7j1lqLL5utqHrFdKdz4Tervhv0FalI0Z6d
 sYPK1JSGC7+XWiiqO06mhvg3avuPq+Q=
X-Proofpoint-GUID: vxUunIsqmTehZc0nTLfQITby_lVZi9G-
X-Proofpoint-ORIG-GUID: vxUunIsqmTehZc0nTLfQITby_lVZi9G-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX6+xqbTQlbChG
 TlM1K8AI7zSl9dNBBlGTH3Z6kJiE7CXnYjLacw1pfW0oWvcH6QQW9rjHvFbmbo8U7qn1l74fKMl
 nDTfYX0F+DvYqvzaWkRKnCXWxCRLlQtu9k5OW6D4EoK8rrIFXD5LiVaGUyx5vtcaQZiS06F0zDS
 +gg8XAv1d0SKLSjrJNluSuWVxtlJPVz6mDAEDqz/9vOPzER7/OpCSrTMXOYJ6lHAtqkCVebU/Ac
 vr1ats0zLiWy48tvVltmSjA/AtzP1YFN8ahCmVL0JiyQEP/4NC+A6uzJDn8cFJLcM5XJCSqPnYS
 4RMB7BtAYr/1vSnwX+oLaGWNAjvmm46bGkuJnEhCE69P6pvH3KTw3iJkQOMcHn/4mzJSpuYlNF5
 /PTT9KiVXNTY/Y0REyPJZCVNjLdXJboPDRwxHnD96rM/Y0vsVclZ30Pz5fbjLRArOgsEqGPppzx
 XRUFSwYM0qi2lnHLOAw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300086

The WSA Playback BE on glymur-crd carries 4 WSA speakers plus their V/I
sense feedback for speaker protection, which works out to 18 codec DAIs
on one link (4 speakers x 2 DAIs + 8 SoundWire ports + 2 WSA-macro
DAIs). The current 12-entry default ch_maps reject the link up front.

Grow the three default tables and the cap from 12 to 18.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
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

