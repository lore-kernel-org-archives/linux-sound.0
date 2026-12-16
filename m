Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408259;
	b=QmRoSi8xGDicu7OfHb914LMg7RDLcii0ItKE+cVncq2xvQgQyTqTtW878KhdvhfuISGl
	 SGBj2FgaksP6ff546wso1X9qlQ5nd/bsU4ExUKcaOkXNa8aYRObQSyw6+OVrKnBQF3OGM
	 rwaeRHKENQ1mWNUE/Xr/89sH2nbbGlt0IdciTXIDSZ02hU3Qo1vL0c6K91QN6vCHFjZLg
	 djmyK5nVhgxzYItXeMoR+dbJYya34wuAVQgF75yyQDQbxwqP7i9VlErBBRZuWYVPvW9sK
	 BE/Fypn4XmZnMSib64gnsWrqhMVz9mPXfKYUUnTlV4MPooSwNlDnY+FrKaAAmH9FPHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408259;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=H4Et3zRFe8t0ZBqfQcp5SaGy7BpPZnY+WI6qGI2Jffw=;
	b=xsTXgt+3z7C6014lZ6wEN61zdLpJlvhNJgcVFEqzgqTBFmzJ5kRs6yfHoXKt1hpEqvM9
	 Kjq/rG0dHd1fZNm2R0PvFG9VqoQbDUtGs/DY7FyPNJnrVpZgT0aqNJgDKBsM0rqOK66p3
	 8mqnm7un4lmthm/RpBM613d21HQaQW7pjVI11kNsQdos2/4M1hwjpjqumuYpCQHYXpxqy
	 +s8bfYB0vj94eYAlsISYe7+GgHo9PNlKWq7eAXPd6MorkpYK4WW2mmOAkycjVzDpmR7/2
	 3PyogeLVA1EilDrUqUdIlEEECvP9SKjTlzzm632dvvaMI6krRGj13vnIN6zhF3UxFIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CY9VdVoU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GXp9+vib;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EB4360A6F76
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 08:04:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EB4360A6F76
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CY9VdVoU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GXp9+vib
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7toM72548889
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 08:04:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=H4Et3zRFe8t
	0ZBqfQcp5SaGy7BpPZnY+WI6qGI2Jffw=; b=CY9VdVoUnWS8hDz/CKrfMbRUI9e
	SXhKhpw0x4gvDpPJXgL71V3mkq+D3wQzf7BTouGamALWdlUFhWxTuFZyVZoGkDhz
	bGgXzNnK5VEu/1h3Zgk2Hm4L82E87pCNu34BvQMSaJdQxKrQg+XGgA5ktlf3Lw/7
	1aBXOKIOTqv12xbGJfEpKUuCxLfk8OHneenEMO5OW7ZGKf4ugsGks02HbcgyUMcH
	WdcK3GEI9HLr6YShCK1I8eWzjVnisSfEBy83Z0ELTiXR5LZcC+/tqFmQWlnW/2sH
	HYP+UK5SvrcjRmc2PZCUC4kbhFXqHh95dENqT7rEb9ifwTzOnJR1Ch/1XJw==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkgmh1get-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 08:04:18 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7dbb4655b2eso310300137.2
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 00:04:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408258; x=1798013058; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H4Et3zRFe8t0ZBqfQcp5SaGy7BpPZnY+WI6qGI2Jffw=;
        b=GXp9+vibhzHL+4eHDw+mZC9LlwmhfyWM0SMzrjTs1V6hTye8eErshi66c3M/zkCZE8
         WCzS6IZ7IYkhDGLxGXKwV7voW6Px6JtxWOt4guXCvshanQP8YAxdilAuCfZU1m/ZYjVC
         Ayz579aUD3wtp64Z8mUPawVZbmbDUzaeb2srTwtbc+tfnpspXVEhstIdfbLloCqtmqT+
         1IcAE8riJb1p3YcxnP6XkhuPhyZ5ltyzmR2XmiDrd6gv/CLBObNB1eYqDgFqcgQMcIQk
         ZCBnaEJsC8zT74lRVz3UL2LjqHtuL7zZs57I/m+JZcbqquOkWNPACiQBy38cDrNi1Yqp
         JoQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408258; x=1798013058;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H4Et3zRFe8t0ZBqfQcp5SaGy7BpPZnY+WI6qGI2Jffw=;
        b=n7FXVWwUiLaqN8OGGIMEd/exJXeoO6MgW8i155T22sa/exrVcWdwXNznbYd8HlqXJJ
         KczmndoVFPesssGII01YAvME9q45f/LhqUIW9U5UQa/+RJwF55KA51ljHQE/OV+zqEEz
         Zj4t9DqYowL1vlFovcAGY113Kznpy4NSWAm/NicMEFAkboB9oEohMe6ZYnvIYmvSRbrn
         3NupV1en40JkvMMXC+Kp++FQHIwIfqunCgNZGruCdHYelzcMozy6elUnq9wwgGgdWWHX
         yGqP9S70MBCdtpnflgbioS12m9eYVkedA4QJ2oQcDBf3L9N+79X9DU1bUTjF3JH5x3by
         c9kQ==
X-Forwarded-Encrypted: i=1; AL+hErF4tIZ38Fs5De0Oph1o9rASe7mc9E3etlQefCqIqTR4QxFh4sd4R3CXD+uV2U78Zhf4SAbHpawSzJ21Tg==@vger.kernel.org
X-Gm-Message-State: AB4q+uH/jUk4icL5p5UxEGrvljkC/TXbk+DeIWnBRfcQf3L0K7gD6JvI
	UFW7lDv3aI4Qsuln1k+2KjPshgOGdmRq9OMAjIkTaSxuSHNiTYxKQ9d9sgJBJGlun3zkCAJTEsz
	mTGMRXk/SPFKXFlpZunbv+e1ujNbSWpWn0HpLMeU8fTjw6YX4Qeqlxye0fuNUnr3kOw==
X-Gm-Gg: AZFdTZfMzO9AqMVSfWl34Qu/lyqGUOHcweS90cTl/HIWAcuMP++EmoSKDR4oxSC5h/U
	Oj034cjj08MJlbCJKzMM4YQyTaYwxzk51kDI5MqJw3TxZFtLEqAb+AswpqwyMuJ6XuZWBFoAt1s
	z1E0IWst8cH6iIwnJffXj+3Ckqw1v0e6FIzz8MspTgNk/ansCyDyS6KlCG7FqJ4DLfRCn15Dmb8
	NEc2s0guOebQm62eGx4j76hUMC/g4a+7G4WGkHy0B7ZWmDUGPdsitww2aSpBjY+MRA58CRWx0rA
	nRRv8BnlSLlByWgi4M7OOOBq7J9tZkZl8peSriUEWEWjB+qSdB5wihocMh0Oy3T/0ZYLvmsWg9e
	WV28AFt5gNmYpEp7q8fDupnhlfyuGGmOvnHsHWhu3WNlkb55jcmvCYPi3zOUMVBetj+oQ0fJb0P
	c=
X-Received: by 2002:a05:6102:f84:b0:7a7:19aa:f0d8 with SMTP id ada2fe7eead31-7dbd25b72dbmr387495137.37.1797408257331;
        Wed, 16 Dec 2026 00:04:17 -0800 (PST)
X-Received: by 2002:a05:6102:f84:b0:7a7:19aa:f0d8 with SMTP id ada2fe7eead31-7dbd25b72dbmr387480137.37.1797408256836;
        Wed, 16 Dec 2026 00:04:16 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.04.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:04:16 -0800 (PST)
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
Subject: [PATCH v6 22/25] ASoC: qcom: x1e80100: register WSA speaker thermal zones for speaker protection
Date: Wed, 16 Dec 2026 08:03:20 +0000
Message-ID: <20261216080323.19893-23-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-GUID: Lvk-SwxKfEUnVhqxtKhtr9TH_Eb5g0Qy
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b224602 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=OvuEwESikzyZ2nAUfTIA:9 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-ORIG-GUID: Lvk-SwxKfEUnVhqxtKhtr9TH_Eb5g0Qy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfXxdLNBmvHwj5A
 54ja5SD2K8CCh7CaMh2gLNwzyLhgMur8V03CHZIZOEKAsMym7Yqy/2YlgJCcQlU/bmCS2eS9LVd
 VnUtHd+e5+bCosaXqUGzBjtPRbXIvG8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX1Pf0bFGz766M
 ZwxipftHDsxwJicHxrIID0SMm7goqijeLJHS+g0DgWhCSzCj5GuQjseRgfOxeMuGYrSmcpKeZ4/
 h5OMS33a9R8SOnm2i9/GowMc7TNZ9UIvXhKdba3NaKQB6QmBCz329iKUbmsxBojHO4WKg3RIpMi
 Y5B2te41Kl7+vJQ6pf5HUTdTmb1wTF2oAU1WjuDb1Lydmj+2KW1uidoovM6eX6UM9cXetp6fVBj
 QA5mu/TibWPqaOZY1V1wKRpuZMl2wCs/o+9TmThS6NyX8ghFua9IFPXG1cPyK03/Q09dgZ7pTtV
 KX/brbJkfQpQyvMd8fLpGHAJ/VVdZJzolB9HhVj/8B1TVvKRD3g/gv4DBQ9VgfrjACL9uE4+HWe
 L81HPiAeLGW412EXfjD8N4vBzu/tSYrqR3brZ4R7OvnPmt2CGQ4411LfaQrQp60bxY9V2FIOTO0
 sFPj3mDZ4QXyI+LtJMQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0
 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031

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
index 582136b39fef..18c0265d2fc6 100644
--- a/sound/soc/qcom/x1e80100.c
+++ b/sound/soc/qcom/x1e80100.c
@@ -6,6 +6,7 @@
 #include <linux/platform_device.h>
 #include <linux/soundwire/sdw.h>
 #include <linux/spinlock.h>
+#include <linux/thermal.h>
 #include <sound/pcm.h>
 #include <sound/pcm_params.h>
 #include <sound/jack.h>
@@ -13,6 +14,7 @@
 #include <sound/soc-dapm.h>
 
 #include "common.h"
+#include "qdsp6/audioreach.h"
 #include "qdsp6/q6afe.h"
 #include "qdsp6/q6dsp-common.h"
 #include "sdw.h"
@@ -162,6 +164,49 @@ static int x1e80100_add_wsa_chmap_ctls(struct snd_soc_pcm_runtime *rtd,
 	return 0;
 }
 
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
@@ -172,6 +217,8 @@ static int x1e80100_snd_init(struct snd_soc_pcm_runtime *rtd)
 
 	switch (cpu_dai->id) {
 	case WSA_CODEC_DMA_RX_0:
+		x1e80100_register_sp_speakers(rtd);
+		fallthrough;
 	case WSA_CODEC_DMA_RX_1:
 		/*
 		 * Set limit of -3 dB on Digital Volume and 0 dB on PA Volume
@@ -220,6 +267,9 @@ static void x1e80100_snd_exit(struct snd_soc_pcm_runtime *rtd)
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

