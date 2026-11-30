Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073830;
	b=sQfTRhjjwX2hpFdt0xo6KcIJuyUyuovLM04blnnK4AItqGOXYqz3lW0r383z574tktVi
	 VUK3cvKOMDxcDA5XWuZUg6CpiLFyVRqfwvYu5ZHO4fmJXy94nYcjJEgpqFxt9gf2Mum58
	 OlsQu6rHIT6o5cv00f3oDvvbzPBqCDLFHdZmCZYsub5AkAwHicZi5cLjMEQ3JqeWcTkUC
	 ejQrfWDo/Psv+EaJsIBp17XLq8YjhQ3nsHc3FE9pCRwR5C4i7aljeSXNGYZ/Q7KHIQ/k4
	 EVyI0EJMyfXG5Pc+xs0bB0JDlvaWl7DJQlpc+0fPfFfqSrUVqVAEAuMBGJp66uKiOew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073830;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wgX1SDVgjT+JuUO2+RmGmUy8lTeZXxevsdaO3KUTgRQ=;
	b=F00cNHrhkhR02aE/070MwIFIvR/NmjbvomMoTil9yEoUrLdZmTbwTcmdl69Q3l58BvNy
	 oBw8X/KzRuCjWbIZXYzRtPm/98k7GDazMHIj1U0G4vpdg0STpf2me/rA+u1Srck9/EsGa
	 zWF71Z1rsqRbpN6ILCsr8kCsfR4zjvBPkyQH/uRYOZJIJEyH4ggSUVA1Nbveo1tfliOSu
	 ceyPsKoj48MHx7T7WelIONP+31sZGkHKygqkelGc/7/NdnvRRW65NiLicSjYBASoIcSIS
	 7vvVYtPNZGgIlfmzulLGprHq8Fe8sSaSvYrmabJ0qZKiToHmgNMTDAAFE6j9dSA/aHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MeZnCiRU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f2Z6BQ4V;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACEE560A260B
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:23:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACEE560A260B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MeZnCiRU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f2Z6BQ4V
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQKpH3838646
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:23:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=wgX1SDVgjT+
	JuUO2+RmGmUy8lTeZXxevsdaO3KUTgRQ=; b=MeZnCiRUnJJD4nP+NeCgOkubiLl
	p1i3wrrP9IRBn9uyecXr7YJHNd3hLfNV5SL7ufJjud6MLYt8I+qL274c+4fObXoB
	1EWd/gf/j0M0KlHZQWZn3GjKaL3vELHJ+RQxeYpuBfzknZG/QtY6fnt7NMe3j4Nu
	21kr7nfXQGYpFFfWCZVXzcDpg4q84Kf+pvvfKzS7+1jTX9YozDCwolu1pleOf8DO
	Oeq6bEcmR2jSI9TIVBIVMPLUDCa9Zcf3IVq3DLe7wwnTr3sdSMIV89cIKtXiY9vV
	V2pEqOapqJoS8BmDNmB60I6sxwsPRlgZOeVSVjLPXpc5vntlPVlLTUoyJ/Q==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0tvqe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:23:48 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9308eafb465so2091197885a.2
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 13:23:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796073828; x=1796678628; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wgX1SDVgjT+JuUO2+RmGmUy8lTeZXxevsdaO3KUTgRQ=;
        b=f2Z6BQ4VKQF7bH0pG+X8pfWOmjipKAiuYmZMXGRgkM0f1tUsHmq3B+z4LdrZd30aCk
         rXQcdahmd1/yTxh3floWDyn3yaiqBmG7Ft6nkQVGojEfthh14Htjs4I6ySKnS0p2IYsW
         Ua+TVAbjY1Dr9YH6Bmg0+MdJ46L1VMdKYcONjhIaYz0hTYjUvteUlGZm8IVr4b2gqdaR
         bWSte4pbwpmoWuYwYDfs+fkFMO+rWd8ntlBd3gTnJ+9kI42j92NpB5BPBbQxuqZRTu1P
         KyBlyVr6Oze1wlzouXMfLhCoTa9uGuMa2gDjXFxKPifa98Z1zq0B4iFcW1rbCkH5GFRr
         5dbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073828; x=1796678628;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wgX1SDVgjT+JuUO2+RmGmUy8lTeZXxevsdaO3KUTgRQ=;
        b=ken2q+6tNthDAQSWwondmeu7XP/9LbxyaUUGyBMJ+F6M7vnyEn7AQOmrWbX5H4fuIQ
         yaBQSOKRvlD+scsS6t9KW1Es91ZVxdl4lMX9pGTDXqXaUqANyHtwO1HWcjr6CLSIlv8X
         LWVx5wTf0RzfXsfe0w6LhgKGTNY+yWCp8jJpcFcYcKGX16Eyx030mv/ftDvFrjuTL2G+
         DtHDX+k6hqsYZjLlwThFprCWVemH8umyK5XU13AYX4OCSjYViq/W18K190Bqs8Z00JEw
         9BzJWMj5XiKVZEaF0tTC8xCfGgLEebiHHFlV2lfEcKPlr5IiHIGwVR4RXB/2/raEHXfG
         517Q==
X-Forwarded-Encrypted: i=1; AL+hErEwpAWiXcyZBKcXTgoS/9EyXojGf8aS8fzFaC8UiudPVIKK+AaSq4S/ThSFBSNpwlIxoUG8+ObW0jGOVA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8fNc6tW9akp077fAn+NRlzUD2g1Pi3RGgNR5qsJmPhzdKd269u
	JOXPFMhlGKtaKWxzS+ceRBw6Oco89nOUUTMS5bQ7d6Ca41poiKOD2tbkEqm1GApmRFWWHEVpBiL
	tvckotA459kKP4zBZyhQdin5wO5sVLray9pSbnPgLboJcfu4dPqIeXdPPb6vLZxWLwg==
X-Gm-Gg: AZFdTZepPrlW7cYMb4llr/UlmuV98wzxZ3sd/aOm6DOZX8pTtLbzitgUDtfUQATEHZA
	aORzrjiHmKKd6Pf0KTup9tOufrpetvsjyL3rZPYCYH2v8uuqU5XcAteCuRq3Atpf3Xe90EIMqnV
	pvHJtZGmliRsdLDJUhGyMvsSt3XWOZN37j/9TuyrF0ltTyU2Jr/QF+hjMhiBjbslKoNNJdz6NJi
	iSRb0Mj041QvIiXHEJxkuqH8sfDapsSNZ3qC5Egsq4xq6DTyRj7tQ0+du01Vgz++5sMIKS/8+Hn
	ybY7TvTDf5cdM//ht7W6AHi4P56MxlfNCzWGAoa/BNn6kEzeD/3eknos3DOws1ig2p+/Wi3LXFZ
	w+oaizzoHgWJX4cpwvlIZLBJGHyo3Qwva+fTOpqWw5Edg8GOJU3QCnkD3lrq0iO9z
X-Received: by 2002:a05:620a:460b:b0:93e:fa30:f1da with SMTP id af79cd13be357-949ba9e95f8mr6145165785a.45.1796073828153;
        Mon, 30 Nov 2026 13:23:48 -0800 (PST)
X-Received: by 2002:a05:620a:460b:b0:93e:fa30:f1da with SMTP id af79cd13be357-949ba9e95f8mr6145161685a.45.1796073827685;
        Mon, 30 Nov 2026 13:23:47 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm792580515e9.0.2026.11.30.13.23.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:23:46 -0800 (PST)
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
Subject: [PATCH v3 21/24] ASoC: qcom: x1e80100: register WSA speaker thermal zones for speaker protection
Date: Mon, 30 Nov 2026 21:22:55 +0000
Message-ID: <20261130212258.7376-22-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-GUID: A-Et8fTAU2qtg1DGVClcagG_srAc-7mL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX8TidvJWNDXve
 /T3rC6HMGBO5ijYcd5ss5emRNGnagHb7E/bdC848fzP/DOafDmajIiAFlky1xm549hZWg5q8wH5
 VJo7KJNg1SvdFK1rzZhckqmtShCnfHc=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0de964 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=OvuEwESikzyZ2nAUfTIA:9 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX60T3h1dUsC5O
 KPHWgmvMIe1WeJwVd3ZRBS2xOIXzaI7QhHmjqVImBrTs8lPc7XzlgWw9XlESWRr/HP0GXtBWjbm
 HwQKcXWR7XNLt70EQrhflwxz4r8CrQems29WCmoKiJv5dDMVSLyjhB2hc0kD2MIJxKVZ6PlHonV
 bythZ+kLwSo71ax2C+rG3jZfPf6WZJdsOQL7x4FIjCJwRRifOfoqSyo0cAAHEMbdvcHU/6Wm2U7
 lJEzchQYF2VbpCudwioFCq42qucjVqdBMqDJQFcoSbTv3YRC4bQ4Ot0R8HVmX5hfNFFUHAC+Jm8
 yrTZ6fInXc3q8wTlelBs6c+vTUhDje8uWsgSzj+l+tS6/qv1P1OzzKlcMvxC3oaNkvtkL9IFA0v
 6thcdHGcozKHmTU5I90SjVCssuy2vyyS55aiAQ60eSqWAYX8oFhUcnx5lpkdwbOFwQB4oZ0gNi3
 MPpsPxszcWA9eD8Fl2A==
X-Proofpoint-ORIG-GUID: A-Et8fTAU2qtg1DGVClcagG_srAc-7mL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300086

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

