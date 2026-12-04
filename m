Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383916;
	b=rprucVDiv416FSQT3gg5Cci2fXarW7IoMZJnMx6qGGPoQPascVD9IbAEVm3z/I1DoSRd
	 p1z6Spus/ZSvDoxYhKNm3Dufdxqa8hN2XdnkvHiKGUvJgo30jzud4E+cWx1QqOTQwI82B
	 c/cxqosDymVloBoiZ/ywPS/GygwR9xLdlLjwzAi7/g5b/4t1TV/wwrBbOAStkf7jI4czQ
	 8A0qHdOmSwonyKdibCZdE5DgVPLBZ9V7uW6+T6Ubltwy7VDvWsd7XygPmgumyHLnVJsfZ
	 6y1Nb9JXGQzYvLHl/I6Pxz6sjzgbWROt9b91x45MysYeKCL1wZ8y5OSoFj669a803cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383916;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=itZTiAPfNQTkSPt/1RyR7QS/NDn9F+sEqZ3vIEoscDw=;
	b=NeDRx7rDZ86TzHmeF3DUhdO38x5iqLdTbVwvuMtOSxIknHzes/lar+0nMzGqRvQ5hmkL
	 cXTm6dKkcJC7li+/fS5f2PkjO5X1z3hx+87U8DfNTCr2VenVNCFLoyOgYbMyNejil+oje
	 gy9YMU5NBAvG6teGsvzELLdUONR31N5tREtzXrEl2F7ePX9D4xt7lfs6LeloDtlvgExbT
	 LJ7mPKxMN7/KRwed0Dc+v5eB5vZek5TmU1j0ykHuljWgo+YBYkDYbyh+gdsPnQz2GfOJZ
	 A7/aGdBjrAK/nYITZNxCT/iqIpD8yGRYGGhpIjNz/DZuOfPjMB5Hk56QxjjrcpTU6Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="hIVv/0XP";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Oz7uc2wH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E90E606C5B9
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 11:31:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E90E606C5B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hIVv/0XP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Oz7uc2wH
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BI7LZ2756587
	for <linux-sound@vger.kernel.org>; Fri, 4 Dec 2026 11:31:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=itZTiAPfNQT
	kSPt/1RyR7QS/NDn9F+sEqZ3vIEoscDw=; b=hIVv/0XP+cCculzcSqdCrtKvRrN
	DYVyPXDQZd63TG38RYVkglAupa9RLgkUxry71bg4IqiBEiX+dH+NIMnud0ONY04p
	l4mABoAKUCDUPmA+iGq5N888KRoBrrHOpPso8+9exVpqFHLY9rzwx9d9OTgI2liY
	aBZKTedQDFzHJGgN3Bb669Vm16mcFccZCUAf9Q4eMrVtp8SA2vwjC+94AgCOuLu8
	CyhXoOvl4lNdLl9TqVV0o7OZOOVeX7+jPfquJrfbdMLvLxeuJnF3RiEqlLOCg4nG
	zN7BO4fAB93WFVSwFX4vqDQox6sZ0NC6vaCs9xVeuFcUZvLohoAxf7OeBzA==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7r13dj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 11:31:55 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-990835cec5aso560596241.0
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 03:31:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383915; x=1796988715; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=itZTiAPfNQTkSPt/1RyR7QS/NDn9F+sEqZ3vIEoscDw=;
        b=Oz7uc2wHqV2R+FSryINnxON6UZZh54Kln0uWA8epjZ17hMC51Jjg5HjH91QhdXLL2W
         6wv57HE663WFXrwx4doh7tDleggtMgCzObEryjhff4jiTX7wG68pvET0tg4beG4ezsCo
         hq8vEN0v0nYnoIydpjxAiOFkP/TJt65DvFKH7YBurSIfVE6EXMSYkHAsABl6QcRL20wp
         nkaORU8syAwALS8AgMLPTzRrKmeN5aSt6v08KWbZNx88+2RJFtw6UmDdQlYBG6pzn4B8
         KCH8ycr/ncytDCKefBY1BHatwSAsTvnIVuqqcITfpO9ShnbG+SlOjOK2C00lHrO50ms2
         KjNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383915; x=1796988715;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=itZTiAPfNQTkSPt/1RyR7QS/NDn9F+sEqZ3vIEoscDw=;
        b=bQaJmBuVpZt6Vr7vUlbtr4sFBoAo4IxEyy+0DWurPXGnNHbCd9GkbzWLCnfy8vFfi2
         xCF7t7iH3Wlbr5BsxwCngOHQg1v7gh+e8wXYue7r74bDW9cJpy2aYzxwH/Qs1feTwqyg
         k+nqsuRjKglLyotrvZ9V8V4/hgh75k+HqiiMn+Cu4/5sbjzyFTdwGJlf+Z0fr/hveYdC
         1c+JThPvVEJ56oyPrrIKtpfwXR+84jD9SSAS+gZvN9+dkdvZJQ1PjYL5UUEsrw0Jxtjv
         NlQXpXZmCXAdLXSZxbGmcb0HOr3HYQfahz3dvGnOnVoToENCdm9ecCidbrJnKpnLlPTi
         aP7w==
X-Forwarded-Encrypted: i=1; AL+hErFjfI9SDn1GlVsbgClsD9VqpiraiOPsUMhQUNITSWdzErhMNWB71Kon1J6Sq1HnZu0ws6eAgLb3uNGHyQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+d50MXyCtuPxlhPDENyOZ9IwSs1lnV5MCZpQMdd9REyoyq3eaN
	bYWfDzhs/00+nOhMJgrJroC8nHyoIcUV6aUPkv7lX2gYqVunXeFq6/vZGl7DA7uK21k1DGXmuBJ
	YufAmcGoYMtnsDI6hVHZE/bkkXoNttFCsWUlbY7+r+g3l4TQYGtLi10limisYMypnhQ==
X-Gm-Gg: AZFdTZdMSDuTZjjR+EoSgDvrD/uTN6KkPjRUP/L4w7IoxJY1PJgeQzBAoa3e50UiZOX
	q7j2trAhnUkEB9RQa/+nf51VwpGWQLm6eqlI6phO45otpV2/VK0gKRtL0ci437oATsJMmFcaCao
	2LbRjp/vmCS3fR72wNGwPHlKlzDjkmTciwMVdFABGDBmy9vybkl9wGwNdLksksEdchRIelILCvq
	CogIapSVgyKNd3m5qO9FPjiVl+B4Ld3iDU430U4SN5L9YpnJausJq0aP2sDaSbFU+7Emx0N1Mtn
	wX8JQ+JOwF4qj3TEvMq2UYEqkAtFY9jtjfO7Cz37D8janQRWA/gvvSu7tRSb5VnWJ45+YKWSjwc
	Ix5WmtecVGyfZzB6RltI3n6+OryjVOQO3h/aGA0+qSbouMaLHwqDOxdgPxAtVvg+1
X-Received: by 2002:a67:e709:0:b0:7b1:3ecd:3d8d with SMTP id ada2fe7eead31-7dad698cd13mr3467717137.7.1796383914536;
        Fri, 04 Dec 2026 03:31:54 -0800 (PST)
X-Received: by 2002:a67:e709:0:b0:7b1:3ecd:3d8d with SMTP id ada2fe7eead31-7dad698cd13mr3467688137.7.1796383914050;
        Fri, 04 Dec 2026 03:31:54 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:53 -0800 (PST)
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
Subject: [PATCH v5 21/24] ASoC: qcom: x1e80100: register WSA speaker thermal zones for speaker protection
Date: Fri,  4 Dec 2026 11:30:57 +0000
Message-ID: <20261204113101.1141644-22-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX8rC9en2pdQ2K
 b7Yrtlv7moMYmezt3aaSFhOx3JT3hRpO3JlLTjBv0/caLa2xCOXhWpTnEGrwQUBIBBJilf+GA6e
 Q3o70Woauj7uqIZfW1jhguPHnpRAbSQKTkmeGZcn5ONXRhxcRBXMVERzCYSDvF3CsbxAm/9Cr2P
 glG4nfFBvp6rut3nDmk8el05T6ngxaCjVg0mbEWv5unAMM5S8GXot+vPgi7dA0mbMr+kF0kN6z/
 faBAlU2RL8Z3b81spIrL7/YPgGkoMolxvUdynGnRXxKSjOzF1yAUDS9PAaN6RoVLtLonantURpz
 t7q1eoHB2CnDFD4hPe1Df8xnqDIQBvxuzTVBKMjhUV+dwxIVMT/16po99qyh3ZteoyqCoDTOMS1
 8hf+EaU5xp6Mp8VYC6u6UXDi/lpY2427ZihcRb6YXdCtqcnvYHaJ02uecC36RR3vZN8A4hAkH1L
 eYY7C0ShXm4/Qyz+sGw==
X-Authority-Analysis: v=2.4 cv=VsC2kO2n c=1 sm=1 tr=0 ts=6b12a4ab cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=BeOsmZ0ll0ga6f6xTaIA:9 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-ORIG-GUID: J9lFr2JDpaRE2Fj9Q2EnMEd4NSAmxlRH
X-Proofpoint-GUID: J9lFr2JDpaRE2Fj9Q2EnMEd4NSAmxlRH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX9TzEq+YgWyGW
 6pSZUGEA8Egx1hEmSUEeIOyL+BUdNxiMvW8AILej9qlvTtD7b81bAI/2z+8Q62Flo3WsFxU5Z3T
 kn8KUQFe4OQ6+z7cKJ864iW5Swv0bOg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 bulkscore=0 spamscore=0 lowpriorityscore=0
 phishscore=0 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044

Look up the thermal zone of each WSA884x VI DAI on the WSA Playback
link, in DT order, and register them with
audioreach_sp_register_speaker_map() for the "Speaker Protection T0"
control. A missing zone is logged and leaves its slot reading 0. The
map is cleared when the link is torn down.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/audioreach.c | 13 +++----
 sound/soc/qcom/x1e80100.c         | 62 ++++++++++++++++++++++++++++++-
 2 files changed, 67 insertions(+), 8 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index 166ce59347f8..cf30c18fa25f 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -1731,7 +1731,6 @@ void audioreach_vi_calibration_event(struct device *dev,
 		sp_vi_r0.state = SP_VI_CALI_RUNNING;
 		sp_vi_r0.num_ch = 0;
 		memset(sp_vi_r0.r0_cali_q24, 0, sizeof(sp_vi_r0.r0_cali_q24));
-		memset(sp_vi_r0.last_state, 0, sizeof(sp_vi_r0.last_state));
 	}
 
 	for (i = 0; i < num_ch; i++) {
@@ -1806,9 +1805,6 @@ void audioreach_vi_calibration_abort(struct device *dev)
 {
 	unsigned int i;
 
-	/* Back to Normal before anything else, so a racing trigger is clean */
-	audioreach_sp_finish_calibration();
-
 	guard(mutex)(&sp_vi_r0_lock);
 
 	if (!sp_vi_r0.armed)
@@ -1838,14 +1834,17 @@ void audioreach_vi_calibration_abort(struct device *dev)
 	}
 
 	dev_info(dev, "VI calibration aborted: graph stopped before the DSP finished\n");
+
+	/* Edge-triggered: the mode auto-returns to Normal on abort too. */
+	audioreach_sp_finish_calibration();
 }
 EXPORT_SYMBOL_GPL(audioreach_vi_calibration_abort);
 
 static int audioreach_speaker_protection(struct q6apm_graph *graph,
-					 const struct audioreach_module *module,
-					 u32 mode)
+					 const struct audioreach_module *module)
 {
-	return audioreach_send_u32_param(graph, module, PARAM_ID_SP_OP_MODE, mode);
+	return audioreach_send_u32_param(graph, module, PARAM_ID_SP_OP_MODE,
+					 READ_ONCE(sp_operation_mode));
 }
 
 static int audioreach_register_events(struct q6apm_graph *graph,
diff --git a/sound/soc/qcom/x1e80100.c b/sound/soc/qcom/x1e80100.c
index 745975574658..938d444f0e4b 100644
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
@@ -162,16 +164,63 @@ static int x1e80100_add_wsa_chmap_ctls(struct snd_soc_pcm_runtime *rtd,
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
 	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
 	struct snd_soc_card *card = rtd->card;
 	struct snd_soc_jack *dp_jack = NULL;
+	bool register_sp = false;
 	int dp_pcm_id = 0;
+	int ret;
 
 	switch (cpu_dai->id) {
 	case WSA_CODEC_DMA_RX_0:
+		register_sp = true;
+		fallthrough;
 	case WSA_CODEC_DMA_RX_1:
 		/*
 		 * Set limit of -3 dB on Digital Volume and 0 dB on PA Volume
@@ -204,7 +253,15 @@ static int x1e80100_snd_init(struct snd_soc_pcm_runtime *rtd)
 	if (dp_jack)
 		return qcom_snd_dp_jack_setup(rtd, dp_jack, dp_pcm_id);
 
-	return qcom_snd_wcd_jack_setup(rtd, &data->jack, &data->jack_setup);
+	ret = qcom_snd_wcd_jack_setup(rtd, &data->jack, &data->jack_setup);
+	if (ret)
+		return ret;
+
+	/* Only register once init cannot fail further, so snd_exit runs */
+	if (register_sp)
+		x1e80100_register_sp_speakers(rtd);
+
+	return 0;
 }
 
 static void x1e80100_snd_exit(struct snd_soc_pcm_runtime *rtd)
@@ -220,6 +277,9 @@ static void x1e80100_snd_exit(struct snd_soc_pcm_runtime *rtd)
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

