Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129320;
	b=QsXDCwKsRkghqtN35VvRL9UsbJj6CKJjQRPKziQsYESEVWWZ3TF3cShtxv8uOCFNqs4o
	 cKkqi4JHwLgKF2ZEu+gIvAC6I+njw6reb54QRYqN/VPw38xW4WCyAHas9XtXUYL6whMXv
	 R4aHjI3T5XnfaeFh6X3dtsOu6c8Mao+XP4KdQb2J5vwgWWWaxIgK9BYxsqcC7MoQk+tCD
	 +zWwtisH25ZFOyHvpHKfCdoOG60PaxfEhELkMEGFC9lrPrhJBtfBwIp/bV16cn6OdCZth
	 uKndmks11kUwDsVUrcheM6m79uBARVdlpOdwfbxSBzEZy9FZpmIPekV4eo3UfDrwmbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129320;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wgX1SDVgjT+JuUO2+RmGmUy8lTeZXxevsdaO3KUTgRQ=;
	b=JEOEBZ0CFt7AqXNIhEbOp6PhroSixqdZFLUN+NSBp4XgE4tHJcNwAQ+YyxsPR6KHT2Ub
	 v+3pQ2GoFO2OtbIDvYnMNfjTQzbzr8bBgoQB7aced6vyjdzfBlwESvh4ZoNdHKBomjISr
	 0xZbouH75ekUABEuVi2vPGuwtnTqRZHFoYnkflnLc+rDfyC8PM/cy2vrv85jQRLxJsfAY
	 4JiI/IBzUPjH0q0GfRIXiImI55BXQjfH5STo8MTwOqWokGTGsesURS1KkHUOhCpnKH808
	 jObfXSDhxKbWkVZBg0SytdCE6PW7nexFFGtUeLoo0UPRFvx0ZFVGQHbS0mtPdhMwXpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hNvIBxTC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WKR7eJK8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F4BC60A2630
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 12:48:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F4BC60A2630
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hNvIBxTC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WKR7eJK8
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQHkg827458
	for <linux-sound@vger.kernel.org>; Tue, 1 Dec 2026 12:48:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=wgX1SDVgjT+
	JuUO2+RmGmUy8lTeZXxevsdaO3KUTgRQ=; b=hNvIBxTCElJLqu0ky6U3SK2hBFZ
	6xl5FyMMtzNkoVWoeQg9+4gN4An2uF2Y/gc27sr9CjQOJ8tSMDPN5LzuAz5mQcbW
	Hqk6odZK2F0o6jbpaSzUX8zjbvQOfvmXkWk+3fWXA+0kEG6s8nbe61JYWSyhIA8N
	qyw2qWSECQ3PdSUEu3T1b5biVMGtGptCk7LlVo3vGvUiuOE4okZBvZPglzZJXbxt
	QTbbhYVuFJ1ZKKJo7YTmw+lHdWmlzMkv0kCcZlJ1Z1ni3n0dRySUFoF64VSKHTA9
	DUR2pWVxN7ehNXwu7DP2uWcAEWpiaU0F/8RJw3f+pKBn2Z/uTsp9dyvyNDw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts22aj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 12:48:38 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f5844e383so1690486685a.1
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 04:48:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129318; x=1796734118; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wgX1SDVgjT+JuUO2+RmGmUy8lTeZXxevsdaO3KUTgRQ=;
        b=WKR7eJK8VnbED3aMZ3Gv2F/gmX/I4bSYaB7gjYJGmE+7lH4Ndfohs7OHSLJAm/Cigk
         W90TWzrnf93IVrsoZmvD99Qb0/dh5GeH7fIeOrNzBK3HcTkN0Fqc0YO/SKqcafo6ofiQ
         RwdaeIylhM6lf1ST2wHI/XzHSUjFWMScr9mBCQ5b1RQrcpBV3tS0al8z5Vmy62o4u0jN
         v8Coc67oEOemM3RS8mM4WQyZEuLxPsmLLFTMscrTjwKXzJejz4Oc+JnO8MA+pxTbBd2e
         rcKw14KHgJ/Ay6lKhtM0HF9dVrsyf639s8OMhz4oZ9oPQBV5Fvda1jxo2WjBK7ZTcbz5
         2nXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129318; x=1796734118;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wgX1SDVgjT+JuUO2+RmGmUy8lTeZXxevsdaO3KUTgRQ=;
        b=dyHKYpTDS7Bb1xoNS8FUtBPeVIJunf8miYZHAGXtQNZ7fBg2ZXwWzjw9gUSkX9rb14
         t6J0mm+BCNE/6NJSFtrqIIOLBxOyjQ6N6Q6vC4B6RAQjaa19t/GAx/anoxNBQwJ9+H1K
         ODAHjHNzSlb+smhCgJ3zj3HCcGMGSX2Myi2bj0x6LUrbbDhIB9yGxokgbHtkrFYLhRuU
         pV1H2OMol6nIXgeHNhKPRh5zav97EbOiPQ39C67iqxZ2+ANbTrx/QIaFFRVrPllKsIsY
         JPRMBn+ZEY22LDhEYzDjXtqfCSjM1gmrVHnGobah7NsUrvnPzAgPwCnXrt81iwe4h5wE
         w1Ow==
X-Forwarded-Encrypted: i=1; AL+hErHwndOmrhC7yg6qqPAAYXVVzrtKZYyZGLTkfsfXwsr18ouoGAvex4W9Fcwp0chedDLiUZtraORSjOnMyw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+v4RnHiciNVnPczderO3tULhGU4VC01haC+qEjL3L6W7C1/7KI
	jmTLZK5tDIfM133q40NQZoAwwX54+5iFYPz2ebosKXHylaiAh2jUBZlJvBXCbSfpvIU5HgKXt81
	zpKeuUqNEDLtsvRA1DWeHGvlhyRGAS8LZKN0AfzFZOSOLXgjTODAa/DZAujAo5+aLQg==
X-Gm-Gg: AZFdTZfDg7k0uF2a39cgSgFMRdiLyvRYjQL17Vn/UcsYZ5mdz1eXBX3imzDy9s3m1XW
	bIldsOk+htefUa4Mdk+7fGiGcDr/uMysRtddqhnMQD/OAyqMDGJEWu21fRjt/qhy+cuVPQnArMR
	wDj5TmmpH4VexA3F2ch/u1+XmTM5P4deoj+iaTcLDR/GCa+xXxIUfrxZ7Ti12nxgohrkFAX9RXT
	45hgEgDAEHz9ZlTuNXrdSjD5Td5kZf57Z/PEG/HwqUZfkurjH6lTSnSw8bcCrw5ss2rI4Hc3aYi
	2B4g7elNyqjmaMDatjRXuSA7ZskmEt8qbLl7ZT4rTCYe7G75f59RyxW658x+RrZVDyxXj8lCZhn
	WXQkjZBk/hD0HAGMCtbdOaUnuRbjVQ+NqaxIErHJRiQi7kWYCYBDB0gLFVSfbpbf2
X-Received: by 2002:a05:620a:6910:b0:944:12d5:fd45 with SMTP id af79cd13be357-949bab2a96bmr6743518385a.70.1796129317773;
        Tue, 01 Dec 2026 04:48:37 -0800 (PST)
X-Received: by 2002:a05:620a:6910:b0:944:12d5:fd45 with SMTP id af79cd13be357-949bab2a96bmr6743514185a.70.1796129317328;
        Tue, 01 Dec 2026 04:48:37 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:36 -0800 (PST)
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
Subject: [PATCH v4 21/24] ASoC: qcom: x1e80100: register WSA speaker thermal zones for speaker protection
Date: Tue,  1 Dec 2026 12:47:50 +0000
Message-ID: <20261201124753.196748-22-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX5puAd8MuWu6f
 CoRs+yMUvvoXAxWfjcf6RU/JOlG05yyNph6hjbBV/gCJ95veJWobnAYC9f8y07HZq/VLgf+apcl
 7mF5bZ4Kidz4mO+DyjsqbCvuO1dfpTpO33ku3j3nrngsWRp15lry+c6ckkahrCrHUw4pR47Hv6o
 8SGy2Zkama6sMELiQfv+eu4ah9ixaULnokAQU5yfyKVauJYaRCslAZZsITxiy6Sscp/7ZR7N71w
 mSI/LV+XXJ4QIyrGG6GHW+2mWh/8eumc5Fj0udd1Sf45IxkB5jXKVQMpF9CW4+5Xidtt8kHC9cW
 DY9hwj92zaAVfDKzcm/B1TUok5dX9Fx9LwvmLeuB++yIaOpJKfbmO7iI2N3A0WcYM2I5CafoZ0o
 JTTruC5JuiiS9+B9O9pXhq85QU5Enh0cTRLOcZjIdR2UF4sOGN/ouurPwMbn6fZcQnFDmO/5aPl
 wg/M3Qu/IUr4xsZawhg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX6YcMNzTmMFC4
 9LPhcrfwkoIRfuFcJFzO1c8LWh9zdgo6sU0v2z7gW8+LOTtPnlDaLfPN0HB2P92K4sMEzwrBJww
 3VS5WRgTBCfrIlA0R/EbqP/Nhhht+J8=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0ec226 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=OvuEwESikzyZ2nAUfTIA:9 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: GfY6m3v9dyTCHInz1vlpUSgaH70qIlAN
X-Proofpoint-GUID: GfY6m3v9dyTCHInz1vlpUSgaH70qIlAN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050

Look up the thermal zone of each WSA884x VI DAI on the WSA Playback
link, in DT order, and register them with
audioreach_sp_register_speaker_map() for the "Speaker Protection T0"
control. A missing zone is logged and leaves its slot reading 0. The
map is cleared when the link is torn down.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/x1e80100.c | 50 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)

diff --git a/sound/soc/qcom/x1e80100.c b/sound/soc/qcom/x1e80100.c
index 3262fa39ceb9..9401d4702432 100644
--- a/sound/soc/qcom/x1e80100.c
+++ b/sound/soc/qcom/x1e80100.c
@@ -5,6 +5,7 @@
 #include <linux/module.h>
 #include <linux/platform_device.h>
 #include <linux/soundwire/sdw.h>
+#include <linux/thermal.h>
 #include <sound/pcm.h>
 #include <sound/pcm_params.h>
 #include <sound/jack.h>
@@ -12,6 +13,7 @@
 #include <sound/soc-dapm.h>
 
 #include "common.h"
+#include "qdsp6/audioreach.h"
 #include "qdsp6/q6afe.h"
 #include "qdsp6/q6dsp-common.h"
 #include "sdw.h"
@@ -24,6 +26,49 @@ struct x1e80100_snd_data {
 	bool jack_setup;
 };
 
+/*
+ * Register the thermal zones of the link's wsa884x VI DAIs, in DT order,
+ * which is the VI channel order.
+ */
+static void x1e80100_register_sp_speakers(struct snd_soc_pcm_runtime *rtd)
+{
+	struct thermal_zone_device *tzs[MAX_SP_VI_SPEAKERS];
+	struct snd_soc_dai *codec_dai;
+	unsigned int num = 0;
+	int i;
+
+	for_each_rtd_codec_dais(rtd, i, codec_dai) {
+		struct snd_soc_component *component = codec_dai->component;
+		struct thermal_zone_device *tz;
+		struct sdw_slave *slave;
+		char tz_name[THERMAL_NAME_LENGTH];
+
+		if (strcmp(codec_dai->name, "VI"))
+			continue;
+		if (!component || !component->dev)
+			continue;
+		if (num >= ARRAY_SIZE(tzs))
+			break;
+
+		/* The name wsa884x registers its thermal zone under */
+		slave = dev_to_sdw_dev(component->dev);
+		scnprintf(tz_name, sizeof(tz_name), "wsa-%d-%u",
+			  slave->bus->id, slave->id.unique_id);
+		tz = thermal_zone_get_zone_by_name(tz_name);
+		if (IS_ERR(tz)) {
+			dev_warn(rtd->dev,
+				 "no thermal zone '%s' for %s (%ld); SP T0 kcontrol will read 0 for this slot\n",
+				 tz_name, dev_name(component->dev),
+				 PTR_ERR(tz));
+			tz = NULL;
+		}
+		tzs[num++] = tz;
+	}
+
+	/* Also drops the zones of a previous bind when none are found */
+	audioreach_sp_register_speaker_map(tzs, num);
+}
+
 static int x1e80100_snd_init(struct snd_soc_pcm_runtime *rtd)
 {
 	struct x1e80100_snd_data *data = snd_soc_card_get_drvdata(rtd->card);
@@ -34,6 +79,8 @@ static int x1e80100_snd_init(struct snd_soc_pcm_runtime *rtd)
 
 	switch (cpu_dai->id) {
 	case WSA_CODEC_DMA_RX_0:
+		x1e80100_register_sp_speakers(rtd);
+		fallthrough;
 	case WSA_CODEC_DMA_RX_1:
 		/*
 		 * Set limit of -3 dB on Digital Volume and 0 dB on PA Volume
@@ -82,6 +129,9 @@ static void x1e80100_snd_exit(struct snd_soc_pcm_runtime *rtd)
 		break;
 	}
 
+	if (cpu_dai->id == WSA_CODEC_DMA_RX_0)
+		audioreach_sp_register_speaker_map(NULL, 0);
+
 	qcom_snd_headset_jack_cleanup(rtd);
 	data->jack_setup = false;
 }
-- 
2.53.0

