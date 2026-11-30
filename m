Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074283;
	b=Ha2+JW0HFHFxZbfyyNrFOjyYUDL93xuKZaR1DeC2K5go/CAre9N34d9RANxXl8NQYavr
	 ZAJ24hn1SKolZ1Vit6xq3qNZAX0GBqZzWTlgjPMKk8Ll0zhiFA2p/aeePSca18aZ/61w0
	 GpL4lwsNxRqpIOHDTbd7AN1j0BIPC7bMN+pP1nFwWqgJOUsCDkj1S1NAPYXiPfwRmeAbg
	 wD0NscKm8uBjCPJdzCuZ+r80HfMLR12VTCiJlMwyJ7e9cvz4rUgUwL9deITcoMzNO5wq2
	 MeSg7tXEArJf/4SGC5PkdV1+20/mjP0ZwkxZjgO2mRJQkLUPGHwHgKO+bH/OqUBtOyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074283;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=velsq08VClgH5lcCcZjCwZug1FT2eReGHTEJSy0zmSw=;
	b=2PUZn/s7KBTrIkGwd1TNw4AJsr+p9/A2BpZ15G1ykaedcoj8DLOIgjGLbsgOJcYRTwLo
	 fOxR/NnnitwRzypQl9Mh3+uz8UJPjTkU78/WU5zqDLCi0dX/rpFdfQ+LGbbGzYb8DpVk1
	 JEjdnLemYHBGCl6eTOdoLv4KT1tDvHerY32VHojT29XWOVrZ2zU1V9RmOYR9tVN88E54F
	 7Wl0Ka48FMnd6Zr+dgClN4ZOJ63v3aZ1tsVF3ztpgR5dXGVbjz6Ei/7WL7YGldexFOTa4
	 PLH3G3P8n0Bzas+K8erxbygu50WPOTGKf3EpPIVf9bS6iKBzkHMRys2AQxja74cIiyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IeS9IvEe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="SVL/kkZa";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E7FA606A31A
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:31:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E7FA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IeS9IvEe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SVL/kkZa
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKwQTt3812014
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:31:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	velsq08VClgH5lcCcZjCwZug1FT2eReGHTEJSy0zmSw=; b=IeS9IvEe5vKRvCHO
	VAyYy19wf73oh+pOC28TRPNGzNuiZDmJgzdZ3hF/Tlj2ed3oNJhz/63CqwaA+jel
	PiKkFwyro78HufR7ym2tesTNPXlQoYgivq3aXy36We9w48nhMEmCEtvRi/A5u/9g
	2M1clsdu5QHynnFAEE2FwdtFQTPvGuwo6rv+JGHa0uKElIn+cOrekaRabNi9BpMg
	qZm0dL2Y++xtN9a8lxxQOIem5VPiop0CGSxD3wwTMWeBS7WkgF1IVbsVbFaoZIjH
	oxDPRMkZ/l7UUnpmqPQ1gr0gFoafGOBU0HG7qTASu2M658Y0+nLJgnuLbyC7QQp3
	RfJKKQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbg3eh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:31:22 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-33713e5e6daso16387421eec.0
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 13:31:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796074282; x=1796679082; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=velsq08VClgH5lcCcZjCwZug1FT2eReGHTEJSy0zmSw=;
        b=SVL/kkZaISKH2pz7XrXvkuE1ISQkO1tgaMElkmbtY1hTQSPTNZm9iQlXQPFEARgB/R
         eTMlXpn4Czfwb8yK91I1EPP6Zph3tvrU4/M+un/16ScarcKENZ5kaxqWeMQpiRHZqdzI
         vN2SC5vpKl/e7ItsRKsMrqcw66o0Egnfxvu83yo//MnwF/6MRpWrdp9DTmosz28jBJbi
         tP7GxG+aIvGFDX7ITqky3CYoQh8ln6tgw59hOhOqAj66VnZZrrFoGgS9N7iMEIBkVjXA
         /BKeqp8Hxzo71XbWh8bWO0p2kjYr0FE4qYNO5L+Kip8pqrq8UQ5+CLGbrUWvCcgOGxmY
         9XWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796074282; x=1796679082;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=velsq08VClgH5lcCcZjCwZug1FT2eReGHTEJSy0zmSw=;
        b=x4Cbq5PB6NKj7TIpXSAGXX/szx3pj6QRwGy+oslSwO0JLaZ+ojv5EEfEzTnL765v66
         15Bcj/L+L0zJZhqFoZ/oLFmDNwGkN3Cz8fgK+CrsXd3ixwT52R0OJoRx4mz1SyKJTO3z
         S0xXcsgFRtxHeNJOooHgyJVZtrLl8tR8a6CogruTnCpXF2uye9FZpxfBO5QxGAmYOqfH
         /gkKyjo5VpRGuG7DBqrlV5qLzRMVNclGeZ65lvh725/V4zFrZC7pe6kZ0MROBpg9TTMk
         wiKs2Fi6gCNnLRb8sKNhn6CeQBLovil6SDExz8jcfboQOE/QchGAEzYXksEQxpwxSCkQ
         RQ7A==
X-Forwarded-Encrypted: i=1; AL+hErHm3cmwL9svQxHLeEeHfONhwo3dtn0Dp3749UaGDT1Kr34pHoH/P/Qh++AIAfsrBS9plb7dWqCR/422xg==@vger.kernel.org
X-Gm-Message-State: APuU4Z85RnbdyEP/H076CtD10Nlx8PxHMpFjlNZhi8B4eO+gf83Kz5ep
	7UFPAdXtkAbtlYq+PSi/F1x1XVugyUHEggtmoqDtrTra8LHOr9gICFZbzSlZAyuU2V/OAjvsNuc
	EnVORELWW9iXpPaMCHp17nB7PlOR8JScQ/cEgM886245DnWpLz/YMVzBPvn2HaLR3pg==
X-Gm-Gg: AZFdTZc3caAgRsjucou38Hx77lEGha+atbfc8tpc/wWivD7LzSbfxBAlShHMpYByR5U
	TVLtgy30TAg+OiAHzGiZ1ItJv1G+19X+Xp9tByVpXdYYQjv3rNZnXbqk8tqwVSwOSRjDve8vB9c
	JkfXdyAQ4QRYaAGP6F4a3kMxrbW0OKUAkE3uKYh+0P97qJuJfdorfE7RAT7hKcXugrR20Qj9gUk
	W9vN9M+Br097W2ZQRJ32XaxkI3NpeON+tjN6n4UgLupDCUvuAisstlR/Zzg11nVZ5skAVQerGjK
	Lmidd1mu+dXdHdWlloF+i1txbmiTxTygU7szgWb9XuA0AN2k5fwBsT63nkXE+TlRTIMzceJVQyb
	jCI8s2Yrj9KOJiGmCkf07SatD4n+Mqk6oui4EGbcsptu04hNacYOCn/l56UDFho9SowubKaFS+2
	+o00IeKwhl
X-Received: by 2002:a05:7300:f68e:b0:36d:4560:dd38 with SMTP id 5a478bee46e88-38571807cecmr31422005eec.37.1796074281966;
        Mon, 30 Nov 2026 13:31:21 -0800 (PST)
X-Received: by 2002:a05:7300:f68e:b0:36d:4560:dd38 with SMTP id 5a478bee46e88-38571807cecmr31421968eec.37.1796074281287;
        Mon, 30 Nov 2026 13:31:21 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm128672289eec.11.2026.11.30.13.31.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:31:20 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 03:00:36 +0530
Subject: [PATCH v4 3/5] ASoC: qcom: sc8280xp: Add shikra-cqm-evk compatible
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
Message-Id: <20261201-shikra-machine-v4-3-5c7261806dae@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796074259; l=2016;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=uSR2qkDmf6vhsyeTagBIjumBgJ79tseTRDNMn6yC9ko=;
 b=6pjcKSeTL9/hLWsADU6V/tAZgang+8MBM2Pp//pvF97U1uG52YHBmNGjLnlJ8XzQqdJKkyBCR
 MnBE+X1GyPnD2coRJHyzJNB95cuYyjaawWqGPMtNksAJjbo92RcKswt
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0deb2a cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=UZlGdQy-z1Bkd79u56wA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX8wSQKZFBjS55
 4trK+L44scCi9x6gk2qJ+rKIt7VGCIWTqg3vDMRYNgUfUnE3uMtJRZb5sSzqOKWOFjGGq2MqviH
 fUm5QF3cZkFlza8oysPgVLlJ0YEs0wM=
X-Proofpoint-GUID: P0IhWhpkaPbGp5Seewo_zdDsme2e2j6w
X-Proofpoint-ORIG-GUID: P0IhWhpkaPbGp5Seewo_zdDsme2e2j6w
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX8IisJpI4cgi7
 bJOnNBLGb8fv3pBiZBu5E4RyAQP1u0O4gReFKLunFMrOLb/rmNYX8Qaz2bGY+Y87QS4P5OPOBu1
 m474YfjudLbF8HSKf0XfcI7qXIkOKHYCp9uMViNkRbvRZHRoB/6ziDZV0W3GkG/xTUqGM4zTxak
 7LNCZaY+M8OyH5v6iQjMOsaqP3+9/yIsMuIgru8PkdCZMFjdXUUIdYJdwWdRhsfLAoJBmyi8a9T
 jRniPjuMpBTCtQgMFKQHkhS0ISOTOIRTKXy1ltkkriJOluTC3411rKNqFBe6f+4WSjwsmrjIXoy
 1I/jtRgnlGUCX6/UoYcuUHikPGZ9DRSnseyQnd/lYFnFTbugavS360PIppelDhrF8HTo1kUUPlu
 gVQelAb1LU3oS8j5UIRPl2FyDGkG4Dnx/+hxtq53ZpaF7TTxUS2NLW13WruzFr9kD7p1nrbFkvA
 /1QTxtxrshYwQ+98cOw==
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

Add machine driver support for the Qualcomm Shikra CQM EVK board. The
Shikra CQM platform uses an I2S-based audio path with WSA885x
amplifiers and PM4125/Rouleur codec components.

Configure the CQM QAIF TDM speaker backend with DSP_A framing using
per-DAI board data.

Reviewed-by: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
Signed-off-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 sound/soc/qcom/sc8280xp.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/sound/soc/qcom/sc8280xp.c b/sound/soc/qcom/sc8280xp.c
index 889543daadf3..4beab1b0e6e8 100644
--- a/sound/soc/qcom/sc8280xp.c
+++ b/sound/soc/qcom/sc8280xp.c
@@ -734,6 +734,20 @@ static const struct qcom_snd_soc_common sc8280xp_priv_data = {
 	.wcd_jack = true,
 };
 
+static const struct qcom_snd_soc_common shikra_cqm_priv_data = {
+	.driver_name = "shikra",
+	.dapm_widgets = sc8280xp_dapm_widgets,
+	.num_dapm_widgets = ARRAY_SIZE(sc8280xp_dapm_widgets),
+	.wcd_jack = true,
+	SC8280XP_DAI_DATA({
+			.id = AIF_TDM_RX_2,
+			.cpu_dai_fmt = SND_SOC_DAIFMT_DSP_A | SND_SOC_DAIFMT_BP_FP,
+			.codec_sysclk_set = true,
+			.mi2s_bclk_enable = true,
+		}
+	),
+};
+
 static const struct qcom_snd_soc_common sm8450_priv_data = {
 	.driver_name = "sm8450",
 	.dapm_widgets = sc8280xp_dapm_widgets,
@@ -803,6 +817,7 @@ static const struct of_device_id snd_sc8280xp_dt_match[] = {
 	{ .compatible = "qcom,qcs9075-sndcard", .data = &qcs9100_priv_data },
 	{ .compatible = "qcom,qcs9100-sndcard", .data = &qcs9100_priv_data },
 	{ .compatible = "qcom,sc8280xp-sndcard", .data = &sc8280xp_priv_data },
+	{ .compatible = "qcom,shikra-cqm-sndcard", .data = &shikra_cqm_priv_data },
 	{ .compatible = "qcom,sm8450-sndcard", .data = &sm8450_priv_data },
 	{ .compatible = "qcom,sm8475-sndcard", .data = &sm8475_priv_data },
 	{ .compatible = "qcom,sm8550-sndcard", .data = &sm8550_priv_data },

-- 
2.34.1

