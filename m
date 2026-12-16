Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422292;
	b=B7T9y+LG4pBJMDsrGhWoDaMY2o4naKrZl6sof4pjMipSWfyXy5TE3cfk6tkwzlA7JTxw
	 HCADwme2GlywBZ65cFK25mR9ISj1nLTfbzIbMTsEmQSNz3pxaJjuS8wOc7FWvFSvuKi2Y
	 uD752cyYmchPV+sZtvb+MPXxB8lwJlbPrpXJdkNHCbWzBBXGWgpz1t8BozrA6vbZf/wt9
	 5yT5D3/EojvBJB1iMyguLLhmOA/YI0umgBa4qctmtf4NnP7RxjEKDw+0/T59QfihJfoQ5
	 Xz4AW97O+ro4+FvQdux4YcZV2AFWvCLCDDdsX9W7nqXe8VB1bRO9KAC1XmItwaexz/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422292;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=AwyhrVDQEXIr1NUxwhycKKOksKNm3ZeJaw7M3GI4NmA=;
	b=lGPutfKYCLxA8lvkCr/8i7BahhorV/xbC79FlPozBWVJkYcWw/3H6fkOEiuHl4WiDez3
	 0XNT7Es9SiSNXUVPyCu41TLI6fwUT5BI6wyLq0QKE/qPybG20agcl5N481/lnzOxOo17v
	 XTibFIU720qORRzvoeNQN1qZanBJnM0BNBDTVHtD4eyUKbR4aKZIiAWqv4xvd65E/gmZ5
	 t2k3UQMGFdexz2jfzPQhVZz1apng9556264ghuLJbKX0O6mkDRC75FI05vaO3LY+QutFa
	 9nATh21RTuHYd5kGB/Ot/8sX0tzuBjEkaJbxi+khypWrPYdrASdawLZOHtS7DcSp0lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XKT4g4Pa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CovOl2PP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 328EB606A32F
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 11:58:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 328EB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XKT4g4Pa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CovOl2PP
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBavfm102036
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 11:58:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AwyhrVDQEXIr1NUxwhycKKOksKNm3ZeJaw7M3GI4NmA=; b=XKT4g4PasRpnK3ra
	FNA6HFTL0KMtAh/tH3OgcwRRZV78sIzfAhVrHgZdC9Qxm2gW3+vERgoOIumAzcfR
	Eq8M51h+Bi0QFEVDQnJYqw3rLKYaDuU6gGRkHDAcbKqMEFkfIvlbXEvZySQvezfX
	qH25/AHkdJhFxQInTKlm+xbzNobr5f5K7XTiqE27uCSP+Auzns7AUDWoFEdrGS6l
	ub6x462sJCRqSh3jIZvBer866WwyYQ3uWjWVxvOOPUZOFsLU5qpEyaPcFyQjTnHi
	2k5JeYFhRpQKJiWCNkZnGjKCpqQkvm1ai1oSWoo+THb2q3A80icBQmw3NzL1AgEc
	EPYjyg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscsr7jd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 11:58:11 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d53d0bd3dso25694831cf.1
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 03:58:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797422290; x=1798027090; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AwyhrVDQEXIr1NUxwhycKKOksKNm3ZeJaw7M3GI4NmA=;
        b=CovOl2PPrUtNLxPxTngxfYoVxcEcY6J3jz+m4iNO4uv4rYBt1p0OtZXfoLSi0uEKCy
         EFRdXjEHI1wDbf6m9a+bUsiUhdBVc7qztV0xiuw+W61WqpSI1el9Lv+JiARB/NKrPU9+
         Djznk+zXyFKUEu3niCRy3UMl5IXClCcuGddXJAIdsH8uHxIViyeM6YUxaBYQpbVgBfkF
         7orCWkK/1YRMmtpcWdWgaSCR/5BdlBlozZP2s6XsxCAOFj8Xc4ReKUnxc3aaAT0ncaFi
         IeIW9MYM94+CgQqZ+ntJk/LQaYBDKFXoBQj8dMQ7+XJD8hAfuUrgJZUbM21qXAfrw6+D
         S7lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797422290; x=1798027090;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AwyhrVDQEXIr1NUxwhycKKOksKNm3ZeJaw7M3GI4NmA=;
        b=Hh+Paf+oV8dPIeR9fbLO3gr3FKKnKKA7WIg/URVWUHV3sUdxR2OiNETFAzk2pEOUmc
         4nVZkMsNGtCXiYztbR5ZI85yZY4Lxu6EIlwnzGP7LPk31qBXrnIeoum2Yzj2VHKQxGB7
         xSwdu3ul3Q0xw0dHvETEy1EC47JExXTvk3IJ4edG4op5RHdL48jjPzJ5DvR51+huVY+x
         juw6XUiJQobbQVRngAB5PMpfdXzQgIjOTU/Mekc0DinFwe0vZUMBd9EKKkCzn5VG8uW7
         SR5MYUBMI4aYBVBGINRNwflt5kl/2YOpAjvfZbypVCphmvtaZivUXO62speObFm8dE9S
         /QIQ==
X-Gm-Message-State: AB4q+uFLMelGaOhewDS9LgXQiLVnL+JweFRifSb+h+/VLW2DT3w/AjJr
	JppScSiBCnwcbW/1Ke1yeW8wS8Mphh1y8fe7EdJ+SrHiixR1A9v9zBFdqk6sCHyDyY6FsksTMXH
	RO0gK7LVArLU7bYK31vQAI4Re2ts9qN0QEFUpzqKhhoNkoILdJBU1UAtv9z/e5/RYU4TJKjlI3A
	==
X-Gm-Gg: AZFdTZf7jmg/MvTPWwkW59W8P9zPXfoJaGRqmFBcH+hVTR7lALbNMiP7l+C9J09PXUS
	4x+1WbKwLoDKtEPdeevtyJJV58Ga6BK7PRNReO8VBqiUnRcMfTumJtAveTndX17TO8+8apL1AXO
	xKyBA8yfWHMX3PB4la/e+MmHcNbrtBpb3ZtE+NKpy8WWkpWc72KJ20BKQYvogdIk7W8DHTV3eW3
	8gSQ5KYOvbOhGfgJAT4r03pbErTI5z3VCkq2xQ5I9zEXjm994AXcQcxAbMoYq1L4eFlofEbz7Xj
	2KuBGDMqyBTUxpsKnLprSM3/fjjJsSUNPgynQdoG1cLXl6K/LHtmF/bwRQhr33Jy0XFe7+TAc8Q
	IVxdEERuCuR0Jm7YVPPu/jI697xsDaO8GHuIOlXNEYN7Y/qt3QxkOsHlq4XqnFEzdVNxoZSfGlC
	sJLX92k7aAEp0CAeYSs2X4MTvbNNIWhOEoe20oiOuq8bYCcz+oFGxBEs29qS99C49sxjpJKTPJ
X-Received: by 2002:a05:622a:590b:b0:560:495:1dda with SMTP id d75a77b69052e-5603fdde414mr26559841cf.21.1797422290084;
        Wed, 16 Dec 2026 03:58:10 -0800 (PST)
X-Received: by 2002:a05:622a:590b:b0:560:495:1dda with SMTP id d75a77b69052e-5603fdde414mr26559661cf.21.1797422289678;
        Wed, 16 Dec 2026 03:58:09 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040cbb2sm1150222e87.60.2026.12.16.03.58.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:58:08 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:58:02 +0200
Subject: [PATCH 2/2] ASoC: codecs: wsa881x: keep the PA gain across speaker
 power-up
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-wsa881x-pa-gain-v1-2-4508f1e8322b@oss.qualcomm.com>
References: <20261216-wsa881x-pa-gain-v1-0-4508f1e8322b@oss.qualcomm.com>
In-Reply-To: <20261216-wsa881x-pa-gain-v1-0-4508f1e8322b@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3361;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=G0ixGnohVrxSeVW4rtLEFsZIASlbFpL1XAUTRIqhAIM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrInzM0sfcCbqVKBm+3ITHeuWFle4EktSV3KCNZ
 fayp8SoQoeJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayJ8zAAKCRCLPIo+Aiko
 1VZfCACWaVOTxw4fHkEDn6+zbF2+Tq0fCNcVxwbHjC7DD2emysQCzvVInm7ZSNQBejCRZj1EHoB
 LCruZ74CgaMjRPqGvok51sVsqxR8xXlXc229nDdO5B6eT5eDzhTFXNk0Abl+AS0MKyx8mS1TIrX
 qJnWzq9XZQh4tVKG4mm1/lPnorrKb15dLlDr3yHXuYnehA3uCfzLOyCIb/Caeqc1p2xCoxh5Wgc
 tnJsh7QIu3vhOEIZ6BmkAPZoID1Odt4dCUpbSAdWf0wY6juHSp7HlMeCkE9qTgX5LjmNjyNcYKT
 XhK133dgRhmKMPfzchBMfOVUKGQMdD+fys27KAlGuHRZ4s6v
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b227cd3 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=Ngq--OICQLjwbbbXlwMA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: oD_1rVtDIPtsXoTI2eHYcFk657oXG2Ra
X-Proofpoint-ORIG-GUID: oD_1rVtDIPtsXoTI2eHYcFk657oXG2Ra
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX64ciY8zFolpP
 RYfeD2aXh8EJEVJPCDdLToV2a4pkowSW+L3VaD9DrtXHxb7dA4O9kjRI1ftT8z9vf+WKuSQjMW0
 3ZHaWij9TsrnfMZXfSy9ZVTw6DdQpqwFXcXnZSUWfqgvIlM21QnvFX9rgFOSsP3yU/vT0aUKGOt
 z+7KDR8OZXXHcMlAmMZNwHXy9guAOWvhGyXLI9Qkytq9SuwAsOJzloOJOc6zJjT1v2lyLweag0i
 bb2oVqaMvFNEfmk0DHI55rA7YDNUD5j+8m201g4Olo9DU8Y0NuIZ2dire5LvivNPweKJnfNy74W
 CXX0xMIfRRsrovuLaB6gpYVzTRAmod6kZeqc0xjc/Rt/JqTKbLNP6va8/4qu8YLHuMNMroTvR96
 m7Iuq3IWIV7s7v7l67kDhRsKFAuqY5wDAAe6g6BAovIMUcN53UnJi684M/E872ZPwx6XnLIp2Q0
 HeuxX6VS1teZwMzs+RA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfXw7r+suBpUbQs
 Hc3GXFlNMVHleFdYtY9CPpUUujmyPPAltX5m7dX8s7RWI/+toVUJRn/HQQ5XIKrFOgH6xxzgphm
 3dHeMW/IOW4qnTLuc9lD/OKymKkkGHM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160047

The power-up sequence of the speaker PA writes 0x41 to SPKR_DRV_GAIN,
which sets the PA gain to 12 dB. Each playback then runs at 12 dB, and
"PA Volume" reads back 12 dB, whatever was set before.

Save the gain before the sequence and ramp back to it once the PA is
powered up, the same way a change of "PA Volume" ramps the gain.

Fixes: a0aab9e1404a ("ASoC: codecs: add wsa881x amplifier support")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 sound/soc/codecs/wsa881x.c | 38 +++++++++++++++++++++++++-------------
 1 file changed, 25 insertions(+), 13 deletions(-)

diff --git a/sound/soc/codecs/wsa881x.c b/sound/soc/codecs/wsa881x.c
index d88adf2d0c6f..dff53953ccd3 100644
--- a/sound/soc/codecs/wsa881x.c
+++ b/sound/soc/codecs/wsa881x.c
@@ -673,6 +673,7 @@ struct wsa881x_priv {
 	int active_ports;
 	bool hw_init;
 	bool drv_gain_init;
+	unsigned int pa_gain;
 	bool port_prepared[WSA881X_MAX_SWR_PORTS];
 	bool port_enable[WSA881X_MAX_SWR_PORTS];
 };
@@ -740,21 +741,10 @@ static int wsa881x_component_probe(struct snd_soc_component *comp)
 	return 0;
 }
 
-static int wsa881x_put_pa_gain(struct snd_kcontrol *kc,
-			       struct snd_ctl_elem_value *ucontrol)
+static void wsa881x_ramp_pa_gain(struct snd_soc_component *comp, int max_gain)
 {
-	struct snd_soc_component *comp = snd_kcontrol_chip(kc);
-	struct soc_mixer_control *mc =
-			(struct soc_mixer_control *)kc->private_value;
-	int max = mc->max;
-	unsigned int mask = (1 << fls(max)) - 1;
-	int val, ret, min_gain, max_gain;
+	int val, ret, min_gain;
 
-	ret = pm_runtime_resume_and_get(comp->dev);
-	if (ret < 0 && ret != -EACCES)
-		return ret;
-
-	max_gain = (max - ucontrol->value.integer.value[0]) & mask;
 	/*
 	 * Gain has to set incrementally in 4 steps
 	 * as per HW sequence
@@ -779,6 +769,23 @@ static int wsa881x_put_pa_gain(struct snd_kcontrol *kc,
 
 		usleep_range(1000, 1010);
 	}
+}
+
+static int wsa881x_put_pa_gain(struct snd_kcontrol *kc,
+			       struct snd_ctl_elem_value *ucontrol)
+{
+	struct snd_soc_component *comp = snd_kcontrol_chip(kc);
+	struct soc_mixer_control *mc =
+			(struct soc_mixer_control *)kc->private_value;
+	int max = mc->max;
+	unsigned int mask = (1 << fls(max)) - 1;
+	int ret;
+
+	ret = pm_runtime_resume_and_get(comp->dev);
+	if (ret < 0 && ret != -EACCES)
+		return ret;
+
+	wsa881x_ramp_pa_gain(comp, (max - ucontrol->value.integer.value[0]) & mask);
 
 	pm_runtime_put_autosuspend(comp->dev);
 
@@ -925,6 +932,9 @@ static int wsa881x_spkr_pa_event(struct snd_soc_dapm_widget *w,
 		snd_soc_component_update_bits(comp, WSA881X_SPKR_OCP_CTL,
 					      WSA881X_SPKR_OCP_MASK,
 					      WSA881X_SPKR_OCP_EN);
+		wsa881x->pa_gain = snd_soc_component_read_field(comp,
+						WSA881X_SPKR_DRV_GAIN,
+						WSA881X_SPKR_PAG_GAIN_MASK);
 		regmap_multi_reg_write(wsa881x->regmap, wsa881x_pre_pmu_pa_2_0,
 				       ARRAY_SIZE(wsa881x_pre_pmu_pa_2_0));
 
@@ -933,6 +943,8 @@ static int wsa881x_spkr_pa_event(struct snd_soc_dapm_widget *w,
 					      WSA881X_PA_GAIN_SEL_REG);
 		break;
 	case SND_SOC_DAPM_POST_PMU:
+		wsa881x_ramp_pa_gain(comp, wsa881x->pa_gain);
+
 		if (wsa881x->port_prepared[WSA881X_PORT_VISENSE]) {
 			wsa881x_visense_txfe_ctrl(comp, true);
 			snd_soc_component_update_bits(comp,

-- 
2.47.3

