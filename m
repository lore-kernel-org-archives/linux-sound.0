Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383897;
	b=W1T0dypc4ImKyN65PpFQWTYO3KHzpaUakyQMhFNCXXkfV5hj0uaYnHlur1B6a47E2eMN
	 tXJH6HqiTiJ8VFTGq+pYi4xYdjyhUXYvrJ9H11ms8Qvmt69UPN6A43GtafVqryN++iTfv
	 ie6bY2yhb6yZhMISyRq2rkIYdWQU208UsYTaIIbdy32K/fmV+SmXKHeRR8qIiRgwDitHI
	 x24xjlJwmVOOt4udh/92nkEhXfN7hLupBt4/7Laf4xf7waw5mRkLS9qcMWsPlUS7XC2T6
	 4+xpP93mU+ZQSgTqfeNRTRoDiV7YVgE/QWUCaTMfuUoIe7MDtAWuUCC16UDwFV2nSjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383897;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qOMPDqhbroLMB0KuZDtE6SlOmWdahicTpV18zHRYxXQ=;
	b=DO8yc3MzuCKOk+ZUulpFrMIGisIakXbBzy8cpzpjLlkIOSvYjc86dcFn4V1FwnmheWuY
	 evRCqOVluXUR2MPKlQTXLGZTImNWYxaOPxRxGI59viRfZo2B20gl5hXvgqE+pg3Th5EZi
	 ByQxWtkfW9Fbn/BiOG/kV0XK1sha2uPpThzd88EpehZPxcp/4IkCC7Ap38WX1FzhqOa3A
	 hZaLkEWHyBZtPfC+V+g0tfZ6EBX1CpU9qHfNHQauv0wvFFz0dlq+7BEyOikB9L4NKcvq2
	 2aT2SrU4CSndL/G6UyIF0TPaVrfDBXfLXtG+Oi98m2MQcBJiTnY1ujNbkLeu1BvhqmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QQC+Zfjg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eqld1q55;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BDF8606A687
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 11:31:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BDF8606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QQC+Zfjg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eqld1q55
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BJ6Om2472355
	for <linux-sound@vger.kernel.org>; Fri, 4 Dec 2026 11:31:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=qOMPDqhbroL
	MB0KuZDtE6SlOmWdahicTpV18zHRYxXQ=; b=QQC+ZfjgiICwck8iXuolUuRAlE4
	EWlX3TXLLkujSVr/jtGlMpFpVliOkQmGADsYgYBXHNj++o+VJ3NBeFnjNY1fSLRV
	IZwJQS2oxQ+63hh2fxL4U4839Q5NL4K/PaVG88UghbhSPqmhgZq2+5SHMuLWaPKK
	oAJmX1CTIxltXvzRcummemovpL0q2m6zdHZQr5IkDj+x1KsMzqgELtN8DPAzaqSQ
	jWWUuu67e3J/wz7v4Bi4dUWV6ZEF0Z4xAn20Ml7ehSMKORIPpe9iKuvXpdsXG2G+
	mBwGncGAY9U+pgZy25Rlq+IbYLm7ov+pmaN+GyOUQ1gpv2TSd9AysoUvUWQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7xs46t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 11:31:35 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f2373e9b4so90083185a.1
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 03:31:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383895; x=1796988695; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qOMPDqhbroLMB0KuZDtE6SlOmWdahicTpV18zHRYxXQ=;
        b=eqld1q55uZJ22TBEX41M4Z7s2WfrTYFjCInip7tw0L88GXNzUMlMB0Plbw4U+d8BEx
         oo/olB4/6dI1yOVG9gw6u6KvbRG0MqmNsDY/N0TtBNxxzLoDt0YnnpIjygL00TOQiD6G
         D2JBEVi/UYeMO07ccmbbty5PmQC6h2t/woULC7ff8B4MooU/b7I++bhkhej2B8XERzrf
         tQ40wSaqzTKcKZTutsa6eqno6cbYqiP8NsApQP86ppmgJi2j3/KPjS0sL6+ERk8H/9Pc
         JQp/IJhVx5kPwgfNWVZTt15Rj0zpEKzC9dq4prvMW52+/VREnKmbMR2KvYyxx6bedVfR
         VEJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383895; x=1796988695;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qOMPDqhbroLMB0KuZDtE6SlOmWdahicTpV18zHRYxXQ=;
        b=IIqZrbdsZ+mr7Pyvv7Wr7oTrpQ0XRe4QvXk6gMiOjpY4q9mWPmlHs/MmxkUikZu/5B
         AxZE5UF3m08CC9LxFvWZDySxW++dAprxzBw9PijOQC1F6zkR9Rszmrc7pw/SRzFzHKph
         H7gA3iAG8BOLmRieKVXbYFuadaKNl1fKqg9RhixdYK7BN/ciPZkHn3KYD+JrNsf0kbO1
         0DpmXeMIpMLifLhVkRM2a9/Chgg25tbg7JquwggFJbjcJScY+WAxxImlyCSb2rQzJP/b
         GtIjYpWDepRv/mmezSlse41Y392K8YOz5txz1NKS4hqF1nUBsKMfPsRYKwPmQwsTUy/2
         BfqA==
X-Forwarded-Encrypted: i=1; AL+hErHv6CF3QDlS56tRhZZkzHkqfoWR7HIL8RgSn4iuUhM0YnjkNmA3QeQKM/VRKSH4wseN7vZZ+nvo7IlS7Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z+tQH2tL3H7C/QyyyikawD9Ex90l0zffYwS/x9AvgE+iqnMnO4f
	BhkAT4BcsEo+3R34dXwqxAhptO4lgSgrj0Y9RR6OT2DDDAj4FISsBqLP5KnqFZudWVS2w6OCBih
	4VDvUP0NWqylcFQzOvKMKPxFQ+mlpDjBmFkNqwS2OqENOfItCz2nbvsWz7umi9NuQxA==
X-Gm-Gg: AZFdTZdZHkFmbR9bjx7Uiw0f8UTjs8vStuTHspLr5DpPtIsHcQYDPOTlO5tTT3gbpoR
	U/FGqgqjbataipM40B5j+qdoy6O7LgIehlcF2Y4gVdVF/QTIyKMRUFxuJLz6ibbVcWnL+HK8Vp6
	qB0xUK+ed+8t7F9XLq8HJvCX7U0/1ZAhg+SB0CEn9VL8s5r53LhjW9HfB4r4OfZgJMFNpfzDi8W
	Kp9riL3A2MomCHRpCbjvQYoyOuw4c0Iih7WprCD9oM4gCXKxfMrqM0ws4GhcxpYGY1tzU3zVXew
	LjBYPQBHl+9f1CasbjYvc7HPEfBi+BEEUgND7RYVdNMRt0z/bsusQf+fYoc6Jwi6sRLS45o0dyf
	MehDE+CVAhGHXN+T6UK8LDxEGJ1PBUqlfJSmEAFmI9wVigHG8kWQCU/V/MgaydoE5
X-Received: by 2002:a05:620a:1b8a:b0:94a:adc:835b with SMTP id af79cd13be357-94a82f1398fmr212511585a.83.1796383894793;
        Fri, 04 Dec 2026 03:31:34 -0800 (PST)
X-Received: by 2002:a05:620a:1b8a:b0:94a:adc:835b with SMTP id af79cd13be357-94a82f1398fmr212505985a.83.1796383894289;
        Fri, 04 Dec 2026 03:31:34 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:33 -0800 (PST)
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
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        kernel test robot <lkp@intel.com>
Subject: [PATCH v5 08/24] ASoC: codecs: wsa884x: register the die temperature as a thermal zone
Date: Fri,  4 Dec 2026 11:30:44 +0000
Message-ID: <20261204113101.1141644-9-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Jv1kP84C c=1 sm=1 tr=0 ts=6b12a497 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=QyXUC8HyAAAA:8 a=EUspDBNiAAAA:8 a=tVp_3sND4Aq6qzMKA7wA:9
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: REXrQ8sXf4I8acRW7t5PzXN-7M7zDE5n
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfXxaeCF0IWQWxy
 BXwLHPLZW4WajfII88ImhdGuDVEndRsUfrQhXHd8ahiZE/EoFpzcYmLtzh66XCtXrSZ94K7LEQN
 uuo8zWOMxowsIFNZrqQg0iVaPgrWRASdQc+rK1t6k73iEUkPV/RRhlpg7gZI9Z87bkyCUCTdxUV
 eFbPWnauOWuYTkwbizV7QdPaZnxDZUDwkYmVk4TgLYz2FzlQQuDBc7hU6x+t7tarU5GtTuWpe+6
 WbA/ap6/9xYJKL5KQpV56R5yFIjG93OPaoB9bIah6qzgPQifaHcY4KqKZgx4Lo6ItgjJHVFfE1T
 5oAbF7s4DBjvNps7h8XdvOTTBCfafvAIFn7JNHjrpnI3RAYSzQ4EfaaXG2jvaFk3Pu1G4ljyDhn
 +2nTKqPffDjv2OOq9HQoZPwwzbaZHW/qqZx7caUf4Wu2zeUExMc263yCyKdMy1nAmmPUhokbXbT
 pCPH4KFs09NcwAaJnrQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfXxihqfTLU7wRf
 AApBF6nPrrgoYPZgvnvkRpH60egLclqv1NdygTTD34Yf1ds/oEprwkZGdSWaoAsCXjhEEIx/cAZ
 UTngygcDq1jJi3RIfmjka4HmiRh3jPc=
X-Proofpoint-GUID: REXrQ8sXf4I8acRW7t5PzXN-7M7zDE5n
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040044

Speaker protection pairs each speaker's calibrated resistance with the
amplifier die temperature (T0) at the time, but an in-kernel user has
no way to read that temperature.

Register a tripless thermal zone over the existing temperature read,
named "wsa-<bus id>-<unique id>" so a user holding the codec's device
can find it with thermal_zone_get_zone_by_name(). Until the codec is
initialised, and while the PA is on with nothing cached yet, return
-EAGAIN to hwmon and no valid temperature to the thermal zone, instead
of a plausible looking zero. -EAGAIN would make the thermal core re-read
the zone every 250 ms and keep the codec awake.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261124071812.oiRgQnHg-lkp@intel.com/
---
 sound/soc/codecs/wsa884x.c | 82 ++++++++++++++++++++++++++++++++++----
 1 file changed, 74 insertions(+), 8 deletions(-)

diff --git a/sound/soc/codecs/wsa884x.c b/sound/soc/codecs/wsa884x.c
index abf9d88ec7a8..e5813ed139b3 100644
--- a/sound/soc/codecs/wsa884x.c
+++ b/sound/soc/codecs/wsa884x.c
@@ -23,6 +23,7 @@
 #include <linux/soundwire/sdw_type.h>
 #include <sound/pcm.h>
 #include <sound/pcm_params.h>
+#include <linux/thermal.h>
 #include <sound/soc-dapm.h>
 #include <sound/soc.h>
 #include <sound/tlv.h>
@@ -1779,21 +1780,19 @@ static int wsa884x_vi_hw_params(struct snd_pcm_substream *substream,
 				struct snd_soc_dai *dai)
 {
 	struct wsa884x_priv *wsa884x = dev_get_drvdata(dai->dev);
-	unsigned int num_ports = 0;
 
+	if (!wsa884x->port_enable[WSA884X_PORT_VISENSE])
+		return 0;
+
+	wsa884x->vi_port_config = wsa884x_pconfig[WSA884X_PORT_VISENSE];
 	wsa884x->vi_sconfig.frame_rate = params_rate(params);
 	wsa884x->vi_sconfig.ch_count = 2;
 	wsa884x->vi_sconfig.bps = 1;
 	wsa884x->vi_sconfig.type = SDW_STREAM_PDM;
 	wsa884x->vi_sconfig.direction = SDW_DATA_DIR_TX;
 
-	if (wsa884x->port_enable[WSA884X_PORT_VISENSE]) {
-		wsa884x->vi_port_config = wsa884x_pconfig[WSA884X_PORT_VISENSE];
-		num_ports = 1;
-	}
-
 	return sdw_stream_add_slave(wsa884x->slave, &wsa884x->vi_sconfig,
-				    &wsa884x->vi_port_config, num_ports,
+				    &wsa884x->vi_port_config, 1,
 				    wsa884x->vi_sruntime);
 }
 
@@ -1934,11 +1933,17 @@ static int wsa884x_get_temp(struct wsa884x_priv *wsa884x, long *temp)
 
 	guard(mutex)(&wsa884x->sp_lock);
 
+	/* OTP trims read back as zero until the codec is initialised. */
+	if (!wsa884x->hw_init)
+		return -EAGAIN;
+
 	if (wsa884x->pa_on) {
 		/*
 		 * Reading temperature is possible only when Power Amplifier is
-		 * off. Report last cached data.
+		 * off. Report last cached data if we have one, -EAGAIN otherwise.
 		 */
+		if (!wsa884x->temperature)
+			return -EAGAIN;
 		*temp = wsa884x->temperature * 1000;
 		return 0;
 	}
@@ -2060,6 +2065,38 @@ static const struct hwmon_chip_info wsa884x_hwmon_chip_info = {
 	.info	= wsa884x_hwmon_info,
 };
 
+static int wsa884x_tz_get_temp(struct thermal_zone_device *tz, int *temp_mdeg)
+{
+	struct wsa884x_priv *wsa884x = thermal_zone_device_priv(tz);
+	long mdeg;
+	int ret;
+
+	/* -EAGAIN means no reading yet; don't make the core poll the zone. */
+	ret = wsa884x_get_temp(wsa884x, &mdeg);
+	if (ret == -EAGAIN) {
+		*temp_mdeg = THERMAL_TEMP_INVALID;
+		return 0;
+	}
+	if (ret)
+		return ret;
+
+	*temp_mdeg = (int)mdeg;
+	return 0;
+}
+
+static const struct thermal_zone_params wsa884x_tzp = {
+	.no_hwmon = true,
+};
+
+static struct thermal_zone_device_ops wsa884x_tz_ops = {
+	.get_temp = wsa884x_tz_get_temp,
+};
+
+static void wsa884x_tz_unregister(void *data)
+{
+	thermal_zone_device_unregister(data);
+}
+
 static void wsa884x_reset_powerdown(void *data)
 {
 	struct wsa884x_priv *wsa884x = data;
@@ -2196,6 +2233,35 @@ static int wsa884x_probe(struct sdw_slave *pdev,
 	if (ret)
 		return ret;
 
+	if (IS_REACHABLE(CONFIG_THERMAL)) {
+		char tz_name[THERMAL_NAME_LENGTH];
+		struct thermal_zone_device *tz;
+
+		/*
+		 * Register after runtime PM is enabled, as the zone is read
+		 * right away. dev_name() is too long for a zone name.
+		 */
+		scnprintf(tz_name, sizeof(tz_name), "wsa-%d-%u",
+			  pdev->bus->id, pdev->id.unique_id);
+		tz = thermal_tripless_zone_device_register(tz_name,
+							   wsa884x,
+							   &wsa884x_tz_ops,
+							   &wsa884x_tzp);
+		if (IS_ERR(tz)) {
+			dev_warn(dev,
+				 "thermal zone '%s' registration failed (%ld); SP T0 kcontrol will read 0 for this codec\n",
+				 tz_name, PTR_ERR(tz));
+		} else {
+			ret = devm_add_action_or_reset(dev,
+						       wsa884x_tz_unregister,
+						       tz);
+			if (ret)
+				return ret;
+
+			thermal_zone_device_enable(tz);
+		}
+	}
+
 	return devm_snd_soc_register_component(dev,
 					       &wsa884x_component_drv,
 					       wsa884x_dais,
-- 
2.53.0

