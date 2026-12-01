Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129301;
	b=iu/09rP80xh8jS1+sRLaVgqzT0BAZ5Gds+yW02bTN/nNgaFX8rVLVwud7XwdqTDV/tBk
	 +ohnqFaeTdxqk9sx2dGKtTljJwE268u+wWinmC5cCShmbQocHWjeHqY0bjWRz8uI6Gxu/
	 VuiibCx2jZILrygGvqv5xAv4ZyZCYQPCaVuOCm/JgifEvNq4cpQ0epigW93+ftn6M1fQr
	 jf7eXnjzwM5PGBlzNI5FX5bOZ3KojjEkBbejp/E3Mka34APlqLct3PWuTDEoGCc2TJLuJ
	 9p0U7DsvdE77jhBaIqne7yIYlqF7EfVVng12lFISZljBG7aD5kJOWLtGxBzIfyJSaVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129301;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sHkeIm4RalRpZ4n87opkytrHR25vWnrE4cHamlKiGxU=;
	b=qg1GOeCqNGyGvRSEmDeFqBbR//iFRyDLym+M34hxZmVpGbpk9AxJeVbbBLfEFQ6kqPfa
	 +ynnLRgzNzpCyLkvKKY3YBMPcFNMmLLYH8VKzyrDY82NM341cE+GNyCF0k3J9M8+d6wAs
	 frsKHHDxHqCU3/0Cz9Kp3L/hC0qvo0h34XpjVZvKQSPjQ2NIwLTkKTnIKRRlyphfmSf1P
	 oHKhN+ryqyNOg40IBAc71WZCxFr7ITwpcbyUVCoWgNCvLeoykI0TBCuiMI2RU8y+Wr2/w
	 l7h2tOcGni41jYrOBU8aFDRuaYy4hEaYRGCqwAflGY430/+qHBShyc+eqC3QnlZ2JaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AIQb9XkD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=djwr8Tos;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BF8160A3807
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 12:48:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BF8160A3807
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AIQb9XkD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=djwr8Tos
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQfZc1379257
	for <linux-sound@vger.kernel.org>; Tue, 1 Dec 2026 12:48:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=sHkeIm4RalR
	pZ4n87opkytrHR25vWnrE4cHamlKiGxU=; b=AIQb9XkDL3zsxR41GwT5YNvP7fz
	7osopUy4+Qb8x/YVHPoPyvVLHPwFyeTgWxT/mCQzHhrGoKvJAAvEZxm5S3IcP+Sm
	7EU2fGj0Aif9Tflu2GIYMtACWOuB4mPekzc/HymVliEUkzuGeA5OZxHPGzH+Yv8t
	jUGqQ5gWnXmFlhcRaBV0SNu2km0rh8HU3UNhBJI1DubWHel4i0laut2m+ptMUPrK
	0Jr4s9hlF+zXdY8e4h/qoieG7wl6cKKja4MdBwTTcd5ViOguEvDc1/M/5wttzH83
	jGTHhJ+i18QUlEThGWFBYWqo554zpmbi5srG8kcbwTh3DUE0cxtekSi2H1Q==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbkbjj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 12:48:19 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-9210bbc04abso221385236d6.2
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 04:48:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129298; x=1796734098; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sHkeIm4RalRpZ4n87opkytrHR25vWnrE4cHamlKiGxU=;
        b=djwr8TossqnI9ltMXfxhBNTuRBliy0OPmpdAYw7viGhYSX5AkBOh26jPrmzMFiwoZr
         gm3lrp5HpE82FtpECQwqEFksOMnyE3Gq1sdn9Tk4bx4h3MBKHjMXEinex45Yt9dzmPPT
         xn08BIUI7hL7FbnMx9bFMKDLMT3OsXWfXQs6LjzpgtW5bzsAFo+dCV97Vb4eDMWBjYS6
         04QjbAtKkr17gFQ+D17IqfZ7+6AehIqmJcv7mfGekBp/MpSEnCBJbrcLqjm6PMo7YHmr
         DwI85zm0IEqxofIP047/+QenF2Ipak7FKPNxk6IU0NBBaF/AMFtORU+y5UtbRF11W8Js
         bExg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129298; x=1796734098;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sHkeIm4RalRpZ4n87opkytrHR25vWnrE4cHamlKiGxU=;
        b=Pf+Q/XL0I95t1JQGrhvP1sNKk3NZ/3agyiOm42tnjMjUwIg9MWQ7mo1wFqAvWp8tV7
         Zm1I2CnkQDdsKCDebG7YPaNuSa0x27ue4pW8Axo7ofslPfV8fIBIWhNrCuIKLppXFBcR
         GaBoDv7GqMrKB2ZIvDuNG4vzuHajCRYO5YJXsbW9ZIJVBOD0tNb98vNx0et5UDW04NvC
         RkgG6okHuBWuduP+dFAkRAooxkZer1BJtarldY0Of9x+T35eqaw9+9s94+edYFI46jVI
         sPf6/toQ74cvDUAC3oRWr7EPBp2a/orl5G1Lx6iEakN8CB347rIr2lblSxcxOAzD5pfd
         YzcA==
X-Forwarded-Encrypted: i=1; AL+hErG29iRcI/5ypOIgK2ygSWvfpfaEegaTZPhp3wMbjeagkY9BM32WjKc6sV5Y6P3qprCu5DjGloRzpxzKbw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8Wpk/WRteVn4DIitIKdQQDBbgKgNAJifunnWlofjoTGkpYQ2mG
	qKTIt50n1MKPI4vEvBey6qvlh2sru3kso8C9P4MyRwNl15qk9IoiSkhiYYVP5Nw3OyaxfVObzbX
	mFVtIoQ9aURDlsAtZXievAMcrmp+t+3vJ064gqizbFCZ3F9lMN7KgsJ81Tjd4ejNJZA==
X-Gm-Gg: AZFdTZfPiwrQEsgRjXLbRDcNuREraLkE60Kre49pqwSFKw5A1qMXkunXuYw5PUJTvNd
	vs7pgHE5p/nbevAUEJivALYgjuJS7FlIcaXBR+IGvSn6Oj4EH7wpBxISTZpGcZ8ax2otf801m7n
	mpK9TE8l9m3xewcbamHiCUSOYiNwbKvGurBPjZvNN/q/UDkxeT7Be7LLKB9TLpSTiWFrbJ+8NPP
	dtNHsFngSiB5ThDjLEYwjh5nQqaUAw2JaBytnLpQ/gxhEcuxWcIZj4lVl3zQuXzC8VUwSsHgP6y
	cyOg8ZJkBdyLQh09hDb3ce7BB8+vUWARhrZhzJBIsKIera5inHw80703jV1lsIhhn5Vv0cW1yhE
	dKSzHVmhIyDVcHke38bMvBogKVe1Ofr4oeeOKPxSprC6JTtBV6wvf9CXYzYfiZt20
X-Received: by 2002:a05:620a:700e:b0:949:b8b0:1b11 with SMTP id af79cd13be357-949bab1df30mr7453601985a.44.1796129298145;
        Tue, 01 Dec 2026 04:48:18 -0800 (PST)
X-Received: by 2002:a05:620a:700e:b0:949:b8b0:1b11 with SMTP id af79cd13be357-949bab1df30mr7453596285a.44.1796129297597;
        Tue, 01 Dec 2026 04:48:17 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:16 -0800 (PST)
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
Subject: [PATCH v4 08/24] ASoC: codecs: wsa884x: register the die temperature as a thermal zone
Date: Tue,  1 Dec 2026 12:47:37 +0000
Message-ID: <20261201124753.196748-9-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0ec213 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=QyXUC8HyAAAA:8 a=EUspDBNiAAAA:8 a=51jdShTR6rvD-JhUMxgA:9
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfXwZSF3O2IhYZA
 2w+5JZxiXrp7RuH4sXiD5vq2sF0wlrgivKuNyZiobZNsjhIxGwK7huLInbGK2wTcKv4qBEUzwMZ
 YN6KHWkF1CnIOux3nxkTgQyQ+fDthyI=
X-Proofpoint-GUID: rsvQxaAg4SQKPWSSDYGE1C0-fDhNyIA5
X-Proofpoint-ORIG-GUID: rsvQxaAg4SQKPWSSDYGE1C0-fDhNyIA5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX39aAlqh9TNfR
 PFcsNnwQu9sYMjdv+58coBBEmR7h8m26hIBJIk1JbB0KA/CB69t7946izaQ2YhsSVV9ym3fCw+L
 dRO1aOI1uMJjuMxb/qIp7jePi+nzqFFy+HunB7Jd/P3YVgiZfQvZnQ8q88naatLPZd7BqAMQfe7
 D9wtyL6JVSbXqBVGQ8Ep/kSm0uMiteUQOn4bjXSXoKlLvrCuLcn0PosZJQQV0zF6ZcQkmPIwvlv
 MPp+BJlr9iJw9ZWNcIitzGJGUH3U5kFOE+UQU16swb6F8Fcog9my1HuA0/Soxhwa0n4UCDJ0qRm
 evRdbgLusnwo0vP+rdJNVEaVjS3cvRAal6EzToS33Fu6V43X0LEC5BUeocOVc6Q+9f6xjvyYPhR
 Zpx5F1ABinqR7mTvoiRV7BWPPheKRhBm1tj2jbolLcSzDYhqIrEP5cco6nBSHsCTAoK+G87X3Eb
 yy9XwoMAga8rdhZ45Hw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010050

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
 sound/soc/codecs/wsa884x.c | 70 +++++++++++++++++++++++++++++++++++++-
 1 file changed, 69 insertions(+), 1 deletion(-)

diff --git a/sound/soc/codecs/wsa884x.c b/sound/soc/codecs/wsa884x.c
index 91aa004d7137..d0a00aced220 100644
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
@@ -1935,8 +1936,10 @@ static int wsa884x_get_temp(struct wsa884x_priv *wsa884x, long *temp)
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
@@ -2058,6 +2061,42 @@ static const struct hwmon_chip_info wsa884x_hwmon_chip_info = {
 	.info	= wsa884x_hwmon_info,
 };
 
+static int wsa884x_tz_get_temp(struct thermal_zone_device *tz, int *temp_mdeg)
+{
+	struct wsa884x_priv *wsa884x = thermal_zone_device_priv(tz);
+	long mdeg;
+	int ret;
+
+	/*
+	 * OTP trims read back as zero until the codec is initialised. Report
+	 * no reading rather than -EAGAIN, which makes the core poll the zone.
+	 */
+	if (!wsa884x->hw_init) {
+		*temp_mdeg = THERMAL_TEMP_INVALID;
+		return 0;
+	}
+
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
@@ -2194,6 +2233,35 @@ static int wsa884x_probe(struct sdw_slave *pdev,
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
+							   NULL);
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

