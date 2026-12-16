Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408237;
	b=aAoHnjjzVnX2fGCu91cewtPg0AxIerV7ad7acwwrppIuwmbJvSUdFWJhLUrhXH2ucOP4
	 PEyaxzLo4EEcaKPrr4XPeO/9rsbY4uEtZhTZuPrOSjrLoLFK8simDOOX0WH42gLyJUeWU
	 J3JGnJaxNJfGJRMv/9b94J8M3v1rXc06nfhIL3A/GS7Q5FVi8tVOKMviGpGQ7hN3Bmbo0
	 TntzWxi9psiYUaSd3Perp2FG2B1g5R0RiViaiQ7wXTUKorBq1kWqIBgB63KGJTtfB/1UZ
	 vZaMTtCKZYj1amqf5tfzpbq/WlbDc2hU6NKZQEvUJmQo+1uq4xGtp39c+KUamczKMGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408237;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ycRWiFXg0BAS0C/SpXRO690kem4jEEjOXNfAbVzVOlM=;
	b=PccPJj8QWN+dJHvzOB4dQ5+AQrUVsTv/Ot7MYzJOO5R9T/wPWMrfTYUmDSqli0ZEm8hX
	 yTUz1HU6PZafkGG8p/oFEoWKoMCeN0+RH4TEhZIKG2zBAFD8JpJ/LWpMKQ2797OAf1dyc
	 LBnI28AJubk2HxY6np4fJpise0z6VTOdTlzRLP8JEBC4F6EzKXOsdh0gyRoeYIHUVFpr6
	 iVYMSQxrA6SBn7PPY5ERuhVL+sxDtGgqVbZ9CXRm7akElH7g9YI69vaSnZY5eEIWgyuim
	 upumsRqhSKyC1RyeSVP9Df+d1GuqrpY6uDMSX3MSfIBeRcORFrl8/+bVMWX0tPxEoCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aMgSZjNa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OkS92YS2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26E0D606A69D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 08:03:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26E0D606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aMgSZjNa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OkS92YS2
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7hMcw2025979
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 08:03:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=ycRWiFXg0BA
	S0C/SpXRO690kem4jEEjOXNfAbVzVOlM=; b=aMgSZjNabv9g1pqIe8E6ZIhjnTs
	26nhE9WfK97RPV+Kn66nchhi305v9sOUQxGyXimx5BiWNZ5Q2Wch2wQM8E1B/h2u
	BgLLN2f3MRxuNl6EvSnr2Dq5Wz9wx0z/vPllhJnktzyr9bPCLzR8lDJODGjcbYFQ
	8ZFY7812m00hIEeL7XVb+YacVbFlNbPOP8AcSnXZQsN6/4H2cMRe3DQ+BencctL6
	QSe30wiOtbWDosbOEQR/osLtKOlLrKGQt46rs/WTOECrxdazsc0bvOwbUmoFb5Oo
	doYz8cmv5I+V5dx1XbsTHur50HvpNuIlyKXlr+1KzRhISuKT41rpKQ1+Kiw==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk8m4bb4h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 08:03:55 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7cc37ee6562so314291137.1
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 00:03:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408234; x=1798013034; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ycRWiFXg0BAS0C/SpXRO690kem4jEEjOXNfAbVzVOlM=;
        b=OkS92YS2XrHnK5tyMSL9KlhYHcBWt2JgcXWxEK5L9ObJnUxn3Ls2oXyN5IZcqmp9SK
         sWSsxJjsyzuKjT3tuIt3kmfsMCQVr9X0ZaUwHOJq5L4ixMh/xDq4zxtY/4bJbaGtxPPb
         ADLsf18QPdCT4XjtU+EMOFPbI6jGwc2GQtILL99m+tvgD9/ptYh+NOhCSbiNu8ZImbbD
         9r5sg3EJO9d8bBlmqwW5IHvw25uXSC3kiT5LoHOe5P6fdnDQqu6bjmS9BiD/Ibzc52/R
         G47L1bJTV4+yFIIywV+uSfn0DGq0XvctnWw6mLq3tNw/Hxf849/r1uX6hDZfFnyOWtPK
         CuOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408234; x=1798013034;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ycRWiFXg0BAS0C/SpXRO690kem4jEEjOXNfAbVzVOlM=;
        b=h8+oc71YcMk9zYfBR8YeEMXjcZbeelnf+zve5CRT6io3WjlHh2DrU4rDRPKVc5O1We
         eHkIhoZLtBBq+L47x88vYbjXhnOlB53NpwxxvHPYi+jlWVy23HKBOzy5Rny/wdMf9b8H
         Js2O2N0d+QlE++MNLihLdm7RnMSPeGwOiK+JgpGnCFiIMcAer6jR5TfvpcADsyjm3fnf
         Bx0BZVQLcyZfQ46J/2psfyfBg4nqB8gsRAgZVs/1kuqM/YIZEqoHyEOX957b7rYisefQ
         HyKM1vSp++24hEegjuKygPk3e9j0fUcvxNs8crkPmASn2YkFRXOwV+cIDCk02c/sDvL5
         VWBQ==
X-Forwarded-Encrypted: i=1; AL+hErF5r7aRd/TkYUsVgjGIh4QMLz6yAlvUDwMS1gMrab8sCJX7CmZx6SV/MrevSUBq0YhOZ2SMCoiFzUx1Qw==@vger.kernel.org
X-Gm-Message-State: AB4q+uElcv/M5ye7mh3R9pLzpSWwfXgZJzvONIScTsLGxru0WNhG+n7f
	cJ8//u324eLZfOWGQ9DzCE7HOBajVBCjlwa86zx2/c/DAx3/RGFGFnoNFdN3iNPCQZ9SSJh7Sq6
	4S5pYYomTrqotM/+mxkVpKj49wmtGuTY8fiH1etlWlFAZO2Oo22vtr0T7Drq2zMKcwQ==
X-Gm-Gg: AZFdTZc+jbKFIW+M80NZTtp/ssFdT9MjBbiPiPGZIGwbzWhyNGGglNRqD2EiiyDZHOw
	4C3GWemq0sA8hGGzuAreYUu8VoC9cDqYIvsdxAQOt+Y8tFpvSPj4SXgVl33sB30BR9tNlCcfoJu
	FtSKDsgCZEoa9/eYh3RIdMS+xK/HikVhF4+JJGnP2+xoxSyFwPsox5RdvZhN27aPqb/00BCDbcf
	ds8VolSKo4u4qF2F6lTT4pnuVLJXRARkCCB5I6XyspdE6dBEtU1v/jZIaKtEye1El7/WR6SmpqH
	8gMyDzlXGOSQcT+FAdzaTjfqa/WwUC+uK+S82HozWa294j6fxnbH1n/e90mZLH2hdTU/9QozfBN
	mN8qUAwzxjecWXUpbmSpvGJ1Z7yVl4YYDtt3YjNY3mgo134eavYBspZTRRVK0O9h+UnZ/yKgns/
	s=
X-Received: by 2002:a05:6102:2923:b0:7db:2f58:6641 with SMTP id ada2fe7eead31-7dbd258d247mr399355137.33.1797408234204;
        Wed, 16 Dec 2026 00:03:54 -0800 (PST)
X-Received: by 2002:a05:6102:2923:b0:7db:2f58:6641 with SMTP id ada2fe7eead31-7dbd258d247mr399347137.33.1797408233741;
        Wed, 16 Dec 2026 00:03:53 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.03.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:03:53 -0800 (PST)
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
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v6 07/25] ASoC: codecs: wsa884x: add VI sense capture DAI
Date: Wed, 16 Dec 2026 08:03:05 +0000
Message-ID: <20261216080323.19893-8-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX+NUFJ9YS1Wkh
 l4k5C8GLkm1ZoXiS7gAIiEMUIMUgCmOlOUyWvnFHBKLUWSssDe0LUDzeOoHkuqroRicrtChxtFK
 /SS5MZRa774qUNcKNwxHGzZ0NZBQ7sM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX1wEjDMv/cXBj
 yuY0NgEAyut8FcbbZ4tUyqGPDoi7NCgXx7U9eM7K+uj35yv7SRPum/mg5rK37WPiFT711L1pYIh
 6cUzgoGAddOtrW8/G8tv/PsxH6wJ6vCBrslV5AzcqyFOFzzA5HGTex/M+mdk2E3HmvqOahHZyqU
 Kj1alqNY7g9ngvTreJEEAKx+CSIDad7GwqGQlApiynpW1cVqYn3o54BgeBNEuI60SAAmrBdJ0bK
 T1xoqDqkW4RPqELy1G6hlffiM433aDALXIH7P216v2nYDlzrvnB+ogH5HlHDarDEbFox28CqQyt
 X31juzYDwF/qenkUyAUZ+0dQI6/RQJ4pTVmjEEt5jcnkOVvxloLwqM0kfjyDuKqg1WvP9D5Qknf
 FogSbPdPdu50uRCHrzKEon8WrKy7GbUu+0dHcepdMvEa5h9lyK9H/BZyLSAnwrucoL/hXWNOwr1
 tBJTLK56NVlm1w6mEbw==
X-Proofpoint-ORIG-GUID: b6G0BPvQxhovNoyDLQxQXnEnGHUNMjNa
X-Authority-Analysis: v=2.4 cv=Cukq4X4D c=1 sm=1 tr=0 ts=6b2245eb cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=mD6ITISG3cOiDhduhQgA:9 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-GUID: b6G0BPvQxhovNoyDLQxQXnEnGHUNMjNa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

The VI sense port carries the voltage and current sense data that DSP
speaker protection needs, but it is described as a sink port next to
the playback ports and has no DAI, so nothing can capture from it.

Make it a source port with its own capture DAI, ops and stream runtime,
and leave it out of the playback port list. sdw_get_slave_dpn_prop()
searches the sink port properties by count, so pack that array densely
now that VI sense is no longer in it.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/codecs/wsa884x.c | 95 ++++++++++++++++++++++++++++++++------
 1 file changed, 80 insertions(+), 15 deletions(-)

diff --git a/sound/soc/codecs/wsa884x.c b/sound/soc/codecs/wsa884x.c
index f58ce92c46d4..0409e7c5357f 100644
--- a/sound/soc/codecs/wsa884x.c
+++ b/sound/soc/codecs/wsa884x.c
@@ -732,8 +732,11 @@ struct wsa884x_priv {
 	struct regulator_bulk_data supplies[WSA884X_SUPPLIES_NUM];
 	struct sdw_slave *slave;
 	struct sdw_stream_config sconfig;
+	struct sdw_stream_config vi_sconfig;
 	struct sdw_stream_runtime *sruntime;
+	struct sdw_stream_runtime *vi_sruntime;
 	struct sdw_port_config port_config[WSA884X_MAX_SWR_PORTS];
+	struct sdw_port_config vi_port_config;
 	struct gpio_desc *sd_n;
 	struct reset_control *sd_reset;
 	bool port_prepared[WSA884X_MAX_SWR_PORTS];
@@ -822,8 +825,8 @@ enum wsa884x_mode {
 static const struct soc_enum wsa884x_dev_mode_enum =
 	SOC_ENUM_SINGLE_EXT(ARRAY_SIZE(wsa884x_dev_mode_text), wsa884x_dev_mode_text);
 
-static struct sdw_dpn_prop wsa884x_sink_dpn_prop[WSA884X_MAX_SWR_PORTS] = {
-	[WSA884X_PORT_DAC] = {
+static struct sdw_dpn_prop wsa884x_sink_dpn_prop[WSA884X_MAX_SWR_PORTS - 1] = {
+	{
 		.num = WSA884X_PORT_DAC + 1,
 		.type = SDW_DPN_SIMPLE,
 		.min_ch = 1,
@@ -831,7 +834,7 @@ static struct sdw_dpn_prop wsa884x_sink_dpn_prop[WSA884X_MAX_SWR_PORTS] = {
 		.simple_ch_prep_sm = true,
 		.read_only_wordlength = true,
 	},
-	[WSA884X_PORT_COMP] = {
+	{
 		.num = WSA884X_PORT_COMP + 1,
 		.type = SDW_DPN_SIMPLE,
 		.min_ch = 1,
@@ -839,7 +842,7 @@ static struct sdw_dpn_prop wsa884x_sink_dpn_prop[WSA884X_MAX_SWR_PORTS] = {
 		.simple_ch_prep_sm = true,
 		.read_only_wordlength = true,
 	},
-	[WSA884X_PORT_BOOST] = {
+	{
 		.num = WSA884X_PORT_BOOST + 1,
 		.type = SDW_DPN_SIMPLE,
 		.min_ch = 1,
@@ -847,7 +850,7 @@ static struct sdw_dpn_prop wsa884x_sink_dpn_prop[WSA884X_MAX_SWR_PORTS] = {
 		.simple_ch_prep_sm = true,
 		.read_only_wordlength = true,
 	},
-	[WSA884X_PORT_PBR] = {
+	{
 		.num = WSA884X_PORT_PBR + 1,
 		.type = SDW_DPN_SIMPLE,
 		.min_ch = 1,
@@ -855,22 +858,25 @@ static struct sdw_dpn_prop wsa884x_sink_dpn_prop[WSA884X_MAX_SWR_PORTS] = {
 		.simple_ch_prep_sm = true,
 		.read_only_wordlength = true,
 	},
-	[WSA884X_PORT_VISENSE] = {
-		.num = WSA884X_PORT_VISENSE + 1,
+	{
+		.num = WSA884X_PORT_CPS + 1,
 		.type = SDW_DPN_SIMPLE,
 		.min_ch = 1,
-		.max_ch = 2,
+		.max_ch = 1,
 		.simple_ch_prep_sm = true,
 		.read_only_wordlength = true,
-	},
-	[WSA884X_PORT_CPS] = {
-		.num = WSA884X_PORT_CPS + 1,
+	}
+};
+
+static struct sdw_dpn_prop wsa884x_src_dpn_prop[] = {
+	{
+		.num = WSA884X_PORT_VISENSE + 1,
 		.type = SDW_DPN_SIMPLE,
 		.min_ch = 1,
-		.max_ch = 1,
+		.max_ch = 2,
 		.simple_ch_prep_sm = true,
 		.read_only_wordlength = true,
-	}
+	},
 };
 
 static const struct sdw_port_config wsa884x_pconfig[WSA884X_MAX_SWR_PORTS] = {
@@ -892,6 +898,7 @@ static const struct sdw_port_config wsa884x_pconfig[WSA884X_MAX_SWR_PORTS] = {
 	},
 	[WSA884X_PORT_VISENSE] = {
 		.num = WSA884X_PORT_VISENSE + 1,
+		/* V and I sense pair */
 		.ch_mask = 0x3,
 	},
 	[WSA884X_PORT_CPS] = {
@@ -1767,6 +1774,27 @@ static const struct snd_soc_component_driver wsa884x_component_drv = {
 	.num_dapm_routes = ARRAY_SIZE(wsa884x_audio_map),
 };
 
+static int wsa884x_vi_hw_params(struct snd_pcm_substream *substream,
+				struct snd_pcm_hw_params *params,
+				struct snd_soc_dai *dai)
+{
+	struct wsa884x_priv *wsa884x = dev_get_drvdata(dai->dev);
+
+	if (!wsa884x->port_enable[WSA884X_PORT_VISENSE])
+		return 0;
+
+	wsa884x->vi_port_config = wsa884x_pconfig[WSA884X_PORT_VISENSE];
+	wsa884x->vi_sconfig.frame_rate = params_rate(params);
+	wsa884x->vi_sconfig.ch_count = 2;
+	wsa884x->vi_sconfig.bps = 1;
+	wsa884x->vi_sconfig.type = SDW_STREAM_PDM;
+	wsa884x->vi_sconfig.direction = SDW_DATA_DIR_TX;
+
+	return sdw_stream_add_slave(wsa884x->slave, &wsa884x->vi_sconfig,
+				    &wsa884x->vi_port_config, 1,
+				    wsa884x->vi_sruntime);
+}
+
 static int wsa884x_hw_params(struct snd_pcm_substream *substream,
 			     struct snd_pcm_hw_params *params,
 			     struct snd_soc_dai *dai)
@@ -1776,6 +1804,9 @@ static int wsa884x_hw_params(struct snd_pcm_substream *substream,
 
 	wsa884x->active_ports = 0;
 	for (i = 0; i < WSA884X_MAX_SWR_PORTS; i++) {
+		/* VISENSE is driven by the separate VI capture DAI */
+		if (i == WSA884X_PORT_VISENSE)
+			continue;
 		if (!wsa884x->port_enable[i])
 			continue;
 
@@ -1800,6 +1831,16 @@ static int wsa884x_hw_free(struct snd_pcm_substream *substream,
 	return 0;
 }
 
+static int wsa884x_vi_hw_free(struct snd_pcm_substream *substream,
+			      struct snd_soc_dai *dai)
+{
+	struct wsa884x_priv *wsa884x = dev_get_drvdata(dai->dev);
+
+	sdw_stream_remove_slave(wsa884x->slave, wsa884x->vi_sruntime);
+
+	return 0;
+}
+
 static int wsa884x_mute_stream(struct snd_soc_dai *dai, int mute, int stream)
 {
 	struct snd_soc_component *component = dai->component;
@@ -1829,11 +1870,20 @@ static int wsa884x_set_stream(struct snd_soc_dai *dai,
 {
 	struct wsa884x_priv *wsa884x = dev_get_drvdata(dai->dev);
 
-	wsa884x->sruntime = stream;
+	if (direction == SNDRV_PCM_STREAM_CAPTURE)
+		wsa884x->vi_sruntime = stream;
+	else
+		wsa884x->sruntime = stream;
 
 	return 0;
 }
 
+static const struct snd_soc_dai_ops wsa884x_vi_dai_ops = {
+	.hw_params = wsa884x_vi_hw_params,
+	.hw_free = wsa884x_vi_hw_free,
+	.set_stream = wsa884x_set_stream,
+};
+
 static const struct snd_soc_dai_ops wsa884x_dai_ops = {
 	.hw_params = wsa884x_hw_params,
 	.hw_free = wsa884x_hw_free,
@@ -1856,6 +1906,19 @@ static struct snd_soc_dai_driver wsa884x_dais[] = {
 		},
 		.ops = &wsa884x_dai_ops,
 	},
+	{
+		.name = "VI",
+		.capture = {
+			.stream_name = "VI Capture",
+			.rates = WSA884X_RATES | WSA884X_FRAC_RATES,
+			.formats = WSA884X_FORMATS,
+			.rate_min = 8000,
+			.rate_max = 384000,
+			.channels_min = 2,
+			.channels_max = 2,
+		},
+		.ops = &wsa884x_vi_dai_ops,
+	},
 };
 
 static int wsa884x_get_temp(struct wsa884x_priv *wsa884x, long *temp)
@@ -2091,9 +2154,11 @@ static int wsa884x_probe(struct sdw_slave *pdev,
 					WSA884X_MAX_SWR_PORTS))
 		dev_dbg(dev, "Static Port mapping not specified\n");
 
-	pdev->prop.sink_ports = GENMASK(WSA884X_MAX_SWR_PORTS - 1, 0);
+	pdev->prop.sink_ports = GENMASK(WSA884X_MAX_SWR_PORTS - 1, 0) & ~BIT(WSA884X_PORT_VISENSE);
+	pdev->prop.source_ports = BIT(WSA884X_PORT_VISENSE);
 	pdev->prop.simple_clk_stop_capable = true;
 	pdev->prop.sink_dpn_prop = wsa884x_sink_dpn_prop;
+	pdev->prop.src_dpn_prop = wsa884x_src_dpn_prop;
 	pdev->prop.scp_int1_mask = SDW_SCP_INT1_BUS_CLASH | SDW_SCP_INT1_PARITY;
 
 	wsa884x_reset_deassert(wsa884x);
-- 
2.53.0

