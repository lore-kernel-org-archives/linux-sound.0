Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074289;
	b=fRwLOukLfVVZF1PxNstGFELlVGeRYejG18HYRnSvFS2P2Sp6yz95ls5kBkGpeRpraDW2
	 pIlilh7ltNWSp8bLjmOr7OaI75RQ9fcP9nAeDKXqYdbPfjo0svpJzx8o0sKAog36oeeJG
	 C+dg55tUmmU5ZQInNuk4JYx6101RpQEdxZU6ZwHc8x2nbraD8PqGapQRV7Jdb3V2BLqHg
	 l38kFqmj4ehYxNZv5X10bggyYF/TynResb1k+5urQOBICVTFM3mz0cCpMj1qwxTw4I6o3
	 7+ROvsBz/w2rjgDb4gjJLpL0nfbJzgc7h182pKhCEh1brotxt54+ZF6l2aHRPBr2GmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074289;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+HjMQH9uVzxiOphgUEHYzhZi5ZbXsIBga80+EwiBPX8=;
	b=NZ0s/gezS3aM90IzOR/K4z4OyWYPXBoLLbKcbgyHLDLGXrmDGe7o9eS68XGqj3z+lLDi
	 VFY/jun3dF20S9zhhjvxB/C8ePJ/RjjCL98Iii+L5gg+111RHoBJCyrq1TTEBMaMEy4hA
	 VKSS9ieNlOeG0gxp8PQn2p91L/P1fcma9mbOjR+lw618WGdSBiOa9unTsRg1QFBLiECId
	 Lrv1hYBL0x+iYuxMdEuGCt7zbf96LIW3H9kjrF58v8XYkv8qorrG5KREmalZgbnnZFnp4
	 iRUZmwEwRxDk7hcrZALOKv0mHGpmHe7ExDxGzbsrEcfQntw3ewBzt0WGDurlUuAzolQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AMOHC3KE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X4ayvJs3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3409606A329
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:31:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3409606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AMOHC3KE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X4ayvJs3
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKwo143812396
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:31:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+HjMQH9uVzxiOphgUEHYzhZi5ZbXsIBga80+EwiBPX8=; b=AMOHC3KEAPs+9Th2
	4uFWTr4BHsp0z0gVcnwMOx3JEv+Llg67afN7nNX5YaIMjrpOPJvQfr1Aey9pXGX+
	cH40uVe3U5PyRjsQV5SDcCCxB4KXcQDfgfbXj/Ck/cujeAy3VYTCEkPAbjdEU512
	QT/0uE2W0B+FjZLVTyVvW1p352vqkyfckfWARQh4OUbdcSb2kTKcTKshDh79DQwx
	iWHUe/7hlBURyEzKPa7VrJ5lzuZJEuw8WFk0kf9AEjIvFMeAi/R3bDNp9Mufn9a/
	Ow0/EtrqWTJW86UjkiAfbZB9N5Lor43GOABoOFYeJq+fraaQThV+FtCmRs+ie6JU
	WcM1YA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbg3f1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:31:28 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386ad819860so5475964eec.0
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 13:31:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796074287; x=1796679087; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+HjMQH9uVzxiOphgUEHYzhZi5ZbXsIBga80+EwiBPX8=;
        b=X4ayvJs3Yjq4IIHNuz2lt775h/rG2BU9aHlAj1W2a8zbHk6izM03X9XKesZhIHxlF9
         19hjDomg9Yrw+ReGw+icB+IhtM4M38zmQfSOAtLVyAgJg7KyWFOo8OfGybkMcddgqJ3L
         ThUOXZt+5erI7OSIsO04LuyVLbjRhtM5pitgn+zhyeO/wUToRsJBn5kNiS8SXst6CERQ
         5eyWOlF3TcrZ4fE28LPxMGfpYpBwcYVmDCfNnIOf7jvhFBdlhB+QsUdgIXbR4rKSyBxQ
         9BlhPOEOtOVGgkF+kuslMfXcEojYp+QQlm2Y2KmnRp+fTDDxNi7hp5v2e8n/oK71ndTu
         mr/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796074287; x=1796679087;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+HjMQH9uVzxiOphgUEHYzhZi5ZbXsIBga80+EwiBPX8=;
        b=yN52CHAvJTpLgT5GpCkWwJQW0MKqeR5pM7WDu9LVmKHW6xl9xaTCUmfTWteBS8JjkB
         Y2A+9DB1EUsxunYTHdsdMAyv56oDyw6CWl29Z7FWG6BhosAqAnqgkLockp2bMagpjFy6
         k2qFLDt6sl11mB3K1Y9rZMDY+fdtBP3vcR6q/bJ2ZODD5ix7MbZl+IADqE8+mvOuhmKx
         TofYkdJCyOyDYCVvyP4R/TW7lXx4VgLWWf3yXbxSi36eHpcD9ZsGBMx/esS8p4SfTnIx
         Lfg4hGvSAuMcmQpsyBsNwAg/akrnOgwLT+KTpbHIaXr0OytwdJ1xqqfNzj2A15ey7AWm
         x6mw==
X-Forwarded-Encrypted: i=1; AL+hErF+jyNGJwhahS5R1FDbnt7Qt9pRUspUtEf1H9JU66GRYjW+APuoAnBwnb+OFi63eYWVaWAo4mESqtyeuQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8ExDrFG25OmYtKiT/mfaL7P8rmPfJq/YaBv8EnA+oRCIoaPGv0
	I50qadxV5pw75j3x+YDGv7T15NkCtxzIujXR9MBW9xeEjQPmG8bsHVlhwONXX/yX0Pm5fxfbAed
	QA0+Wh/tGoVKqMsQ/1PUZoe9Bqj27W92X7u54OFsQyqPq4LcubAfQCLtsRSQuMPUPAA==
X-Gm-Gg: AZFdTZcv+dya/duBRUIWqCzmdMm6SM+o60yygVXUsN6/upb8fUdDSLYTS+u3wj561g8
	Il7xScnkmvX/C8A8/oIgIJqoUuMaMhlPK0VuAMLD6by0zT6deeUlLINTnCrOJwf2XSC2ob45tdZ
	z0pKHaanxGqc/SHiSHjjPDhUx5EjdtM8piz9VkcEHsbEIBcRPWCoYyRC0+mpwwp0mgY2HfVhA6b
	V1hnY1fF6Vvk4dqLQd4rL7aNdDOi1+/1XUwRDEWEbe26PHi2GkiectEfjB0U0OwLLwGI9BtsO0v
	i53V8F56lDfQXUNWoeEuMEuyNj8ltV+Hqt6BMIPjfVJLHmF+3vS5IxwXPzZvpSiMuXSc01aqsmq
	6dHFSUH/8k52AND8454ZoAmRE7c8NWGu83Q6w8conMxiFnkhbYy4lS4jQQ2E1TmQwkpIprDG4s6
	JJDoM5Gxc2
X-Received: by 2002:a05:693c:87d2:10b0:386:effe:512 with SMTP id 5a478bee46e88-386effe0580mr11093800eec.32.1796074287294;
        Mon, 30 Nov 2026 13:31:27 -0800 (PST)
X-Received: by 2002:a05:693c:87d2:10b0:386:effe:512 with SMTP id 5a478bee46e88-386effe0580mr11093762eec.32.1796074286722;
        Mon, 30 Nov 2026 13:31:26 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm128672289eec.11.2026.11.30.13.31.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:31:26 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 03:00:37 +0530
Subject: [PATCH v4 4/5] ASoC: qcom: sc8280xp: Add shikra-cqs-evk compatible
 support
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
Message-Id: <20261201-shikra-machine-v4-4-5c7261806dae@oss.qualcomm.com>
References: <20261201-shikra-machine-v4-0-5c7261806dae@oss.qualcomm.com>
In-Reply-To: <20261201-shikra-machine-v4-0-5c7261806dae@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>
Cc: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796074259; l=1890;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=QFil+xfDG7tXow7Ns/4Fv/Lt1yFl+NnW0vp+k/uN1To=;
 b=R8dkB/TRFiUu5MfTpfroHGkAZ5XL3BAM7VYhgtQP1DOSo+KZ1JhoyYignGz+fg3J0pD6R7qsb
 4wDLks2DrGjCv7gNLgpXyzvQKqxTUSBMDom9nLnGR+KLrdKWMLQ4qPZ
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0deb30 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=wXg-2A6JSwDC41Kdh40A:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfXxdjcytlZhAm5
 gmYBsjaUiMpeZxrQhvkvHz2/2eZAwFIgux/VxWHqDiIk+nVZPJyed0zzXJOlRibMkwOIe883yJJ
 rD/xsjPv6EtuTg/aZP0wjiVXo445yhs=
X-Proofpoint-GUID: 9vtVelQN7ALGb3pKop4-CUx7XXBrdbAh
X-Proofpoint-ORIG-GUID: 9vtVelQN7ALGb3pKop4-CUx7XXBrdbAh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX9u/5zLHfghAq
 1ISKHAKKPd55KZo33Ugf5rtcEIbHu0WuPoxbwe1rBSN43t4NAaEooJS4efWTfUrBwSaLLWkRSHF
 o5y3RdALWoGzmx+tiOmc+XKkHIpeQlQXsRjjxHBUHkw0yirKH9LiiqwV6J4B4H9psgj7fUsUAMG
 I/ADwCwrnejVAF1/21UTw+5e9Xauc+C+A4bCOZ8jmaL12N6WWdWTgO6sUZGvEW2fm8IhL4+u4kq
 TTEQpDkXOxafanZA3FwEfoiStTDzEbAIBfl/wH9s6bN/tbx+nTBFXDyuCjh/QZvNPKzWE+zKSVB
 iyOZuZxEq0OzjtHy7xCDtfnDn4HgyO3MBNkDZj1mFD7tRCTUf18K5c1OA/K4nxegzJjEG1fL+CK
 ZkjZV0TETP8WDKTQw6+hibXUSFii3DrvUM2eUkS2YCLuIIw0L1QnRQNOiMAK2crrPGLbRCpFsuz
 hjiNfR6i0P+6QSs1QtQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300086

From: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>

Add machine driver support for the Qualcomm Shikra CQS EVK board. The
Shikra CQS platform uses an I2S-based audio path with WSA885x
amplifiers and PM4125/Rouleur codec components with modem-DSP based
audio processing.

Reviewed-by: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
Signed-off-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 sound/soc/qcom/sc8280xp.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/sound/soc/qcom/sc8280xp.c b/sound/soc/qcom/sc8280xp.c
index 4beab1b0e6e8..43e6c3e882aa 100644
--- a/sound/soc/qcom/sc8280xp.c
+++ b/sound/soc/qcom/sc8280xp.c
@@ -748,6 +748,19 @@ static const struct qcom_snd_soc_common shikra_cqm_priv_data = {
 	),
 };
 
+static const struct qcom_snd_soc_common shikra_cqs_priv_data = {
+	.driver_name = "shikra",
+	.dapm_widgets = sc8280xp_dapm_widgets,
+	.num_dapm_widgets = ARRAY_SIZE(sc8280xp_dapm_widgets),
+	.wcd_jack = true,
+	SC8280XP_DAI_DATA({
+			.id = AIF_TDM_RX_2,
+			.codec_sysclk_set = true,
+			.mi2s_bclk_enable = true,
+		}
+	),
+};
+
 static const struct qcom_snd_soc_common sm8450_priv_data = {
 	.driver_name = "sm8450",
 	.dapm_widgets = sc8280xp_dapm_widgets,
@@ -818,6 +831,7 @@ static const struct of_device_id snd_sc8280xp_dt_match[] = {
 	{ .compatible = "qcom,qcs9100-sndcard", .data = &qcs9100_priv_data },
 	{ .compatible = "qcom,sc8280xp-sndcard", .data = &sc8280xp_priv_data },
 	{ .compatible = "qcom,shikra-cqm-sndcard", .data = &shikra_cqm_priv_data },
+	{ .compatible = "qcom,shikra-cqs-sndcard", .data = &shikra_cqs_priv_data },
 	{ .compatible = "qcom,sm8450-sndcard", .data = &sm8450_priv_data },
 	{ .compatible = "qcom,sm8475-sndcard", .data = &sm8475_priv_data },
 	{ .compatible = "qcom,sm8550-sndcard", .data = &sm8550_priv_data },

-- 
2.34.1

