Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348685;
	b=PiIILDu6+Q3UresC4lnHKKDkTpK6R9uyfZQgvHuxhpa+lJIvaMgU+JU8iyF4zcUymtJE
	 +nAsJ+QdSgGLeVJmxezQny2+T+4sdQhYnEKr23nYe9c5uNWkTah1QDbf61sUHF6cel3wj
	 y5hOuuTTFGp6j+rmSSglRNVHbtRneSiqzArXRIbXsRRmNu02qorJd1r6DnEH7cgW8s5aF
	 aHGLisxybE/k7vbI9eEtyyiM/PTghthA/E+2pJRMiDUR9ZNPpdDPOdyp1yL4QXLOhWQ9f
	 N1wWAxeTSntk3dughqSoCnex2zFPXsieMPj3oFBfYXC5Nww6ZGLb8Q4PFGwbv8Yc/xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348685;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AbMaHmy61Qf5px9l4YqpRLzvGHp3PQGYu35juMMATlk=;
	b=l/kgHx0BZvzAVVEQr1dB+j8aDTh2pZVoXCAjj0m7iq0hhHG7Exf5nvtWUh+hWzltkb/y
	 1OrlPpS/ovcvW6KEp/UxgXt38+6OmmaWFYIjWiAzw4ofsSGG32vOO95jL9tl1GC9Vpby6
	 KqIBjfzPqGUearc2f1PiDwHnrhgEJUgSFwutqdG/ObAomNRMLTMFvsUqj44/UbqC1ur2k
	 xJ2mcznP0TEQ0BOP64988fKdOGvMNIVBofMxBjZlmFYpzf9Oxtvv4ikI7quDdc3BgI3n0
	 +OI88rmYlxNqGHFwMrp11EfB9moZwfW22erE4gIQtUwZXGQ7szI9byA79pt7Esfh0DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UNKQBSZk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WoDf872O;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5362A606A31D
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 15:31:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5362A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UNKQBSZk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WoDf872O
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFE3han2187553
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 15:31:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=AbMaHmy61Qf5px9l4YqpRL
	zvGHp3PQGYu35juMMATlk=; b=UNKQBSZkjCFxpXeLQuMapR3In8T1J7GHmOFVtC
	VbzUjhmCfetK4GqCQrIxAmO8ZaMZa5e8rVoDYQAAGjCHoQbzpFvmWb9Cf/uTdY46
	GltCPp9mVVc/W+/gboz78GdYv0dmUlB9yjuUwQWBbRXFwylH9k0gbCv9eqnhjAzg
	tZ3rqF+GTMCgLODhKVmwEjkVQUTFWoRvv2uKhHTkUumgY7oDlTdpoE9NnPNWDA/G
	bNYJxIcbcAIU3A7W4Ehi0LZ8RdzvyrT+oz/PTEiQEuMUq7U/wCWE8+HlIiuGiOmo
	jYuppqWZK3ZaBfaNmbdT/WQAnJ0WHVLMHYwWFY720d8wkIfg==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk6yy8chj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 15:31:23 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7cc36b97a77so148820137.0
        for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 07:31:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797348682; x=1797953482; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AbMaHmy61Qf5px9l4YqpRLzvGHp3PQGYu35juMMATlk=;
        b=WoDf872Oxv6osff/ccHaI4cBQxda5Z2bLFDFSWDoyC8hy+N8P0EAQqM6I+Sh9vemz7
         +BKpzX3OnPkrC29MYpMUCF1gK/Qd07DA0rA5jr8+OtboyOgtCbBHQfZ7p5CTQjtJnFnf
         ql4cbXSU/VdXPiHDo+TBXtFTK252+OvP1rO2+8AaC3byg8v6gbLgSGdv1vLrC7U7xEYa
         06Yb7cjJPL67833r+RV7HMXqc9edZBv0L7TwAJ1L2vCPFnlZhHVuGR+D8o6YqxIL3TU5
         nE2w9Q5TV2jP8N3iFd/fG17hU0fZze4e2u055NGSKDJoP8uX9b0ogIXLo3yEKxcSPwfx
         SAMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797348682; x=1797953482;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=AbMaHmy61Qf5px9l4YqpRLzvGHp3PQGYu35juMMATlk=;
        b=SnUAoBSIQKkd3OpyWTf6DP4n4OPAD7FxfidNZqIPnhSp/Tn52xXIL3WXAG0ViJPBCR
         6YOujYMTQYFIoQo7lOZDTSuxRcvJK09DV3B7DlmvBGbhS4ZcqsIZ+gnapUpmYfG2yXPu
         Gdp/lttSn8OWUsDjFr1Ok7Lh4Yz669bwK6P1gCnmHo+68hwN1ba6j3o7ZsLRnXSRzXB9
         WTLrAm8fOKvrLotyrXlqkCcCHCS1XkA9qEXSqw3/qnGlPb7hrKak51pXlsBaflcfV2gw
         AYoL74xd4Wp/XUblHBUJiiS2I1V8+fWtBQt09yxfOlgO1v14Jsi9sGPoWtSECgtz5Nab
         8ogw==
X-Forwarded-Encrypted: i=1; AL+hErHIUA/R8c4/7XQG9IH7y2zkpj28tyIkuwP6cL8BJ/oL8ocsf3IIXpjiZUepKkwRTUap4p0DRTXQqEzEMw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFzld0yPKDvnJrQxkd/QCCGUzUJqd/Bf/UWQcpgIcdjjxlVM+jM
	j67cycY4uUymnbj2+m5BMSXQ0Y67UEnBC7tngkXOggEj4A5Dlzy1beC66S1QI+BHv1Ben9JL9mI
	Vl8kd27U8KJcCL6+bQyT8t0S1Ep3dTbUACQKb4OvTP1QAZWBMfetFXp3R+YcVFOoESQ==
X-Gm-Gg: AZFdTZfnmcFlgADRqtaFpYr7JWG1PewexhElcSDYRDKPbQzWaL0goBY8gwAGR86sMWB
	pbWiNUTcOM76Eji/tAe1E27f3Ju8L7IMq//S4sebNK0H89YMGpgWY6Itukg75vr3DkIWJhH5wuF
	O1CtnRyuNPEC+t+QmRNWHekBmwKIr9WbJ9jmFzyHzz5GE3KO0GSBCb/AakHv8CBCbtl9sdlI6Ji
	U1Ebg+mm7yh4oT2j61CuVAIC1BEYVpbflIoHEyYdawq2qROsN0RAdFuiQWQXGIsqlXpiyA5plWa
	SBwBlNEKKDDPHdF6OdgQpLFjfsr/t6YztK3oi9P5C0Bf8Nf+qjtrseHjcH5tc4HhqMfppzxw/Ei
	Uuiw1eNV+p4SMVlvw5q1U5Su2NvFDSoltWrrFPqsxv3gx01aUXPC5AnaXD04uxtpkFrhTrQV4TE
	aKTPkPFKF9g+7ElYUBYDXREgDO1l3jCz+eI28BhShaCq9RZcjtSizs5aAxgY31T0jRqNol2al7
X-Received: by 2002:a05:6102:6b09:b0:7a7:198a:c2c6 with SMTP id ada2fe7eead31-7db8e1960afmr4556118137.36.1797348682446;
        Tue, 15 Dec 2026 07:31:22 -0800 (PST)
X-Received: by 2002:a05:6102:6b09:b0:7a7:198a:c2c6 with SMTP id ada2fe7eead31-7db8e1960afmr4556068137.36.1797348681967;
        Tue, 15 Dec 2026 07:31:21 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f22eesm543588e87.27.2026.12.15.07.31.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:31:19 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 17:31:16 +0200
Subject: [PATCH v2] ASoC: hdmi-codec: use the parameters of the backend in
 prepare()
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
Message-Id: <20261215-hdmi-codec-rate-v2-1-6c007e728bbb@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAENdIWsC/3WNzQ6CMBCEX4Xs2SW0hj9Pvofh0JZV1gjVLhAN4
 d0tePYyyZfMfLOAUGASOCULBJpZ2A8R9CEB15nhRshtZNCZLpRWOXZtz+h8Sw6DGQktVaWmmsy
 RLMTVM9CV37vx0vxYJnsnN26ardGxjD589stZbb3/9lmhQmOLurJEeZmpsxdJX5N5ON/3aQxo1
 nX9AsphOj3HAAAA
X-Change-ID: 20261215-hdmi-codec-rate-be872e9ea3eb
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Maxime Ripard <mripard@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-sound@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3434;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=k80182Pc8V3e20KJRQtzhMcEy6QxtAMeJSI7uPsRSyQ=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIV1GG432rzOqg8y5zLZs+Ate4MxpgQ6yeBEM+
 izc8g7EageJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayFdRgAKCRCLPIo+Aiko
 1ZrkCACTDu584LVhAjhFkXaDrCZc+OeHZeFPJChEOkfvT99tnWn5+vyW68ikfBXOrfrZXyV7Tc5
 26ebqpbdHoOeMy3nAxW9I6GSLDOnZ32Mxqb3GdlN0+f4OmCH0D+MJzXP87ym/HPZNszjkWrdRVv
 ygHbveSdBbowbDOkOZlX5fj4fB/j5k9+KV1fjoW4/D5XE/virfvYNnv2ZcX+azhPzBZK8nYDaSp
 8lQ8gZxoal5qhARJA5y72WDIBv5p+npw0FGDxl2wFU2qmMtpYoArm6Z17v5qgJI1LoE7gFYJmeU
 0lMhdlAmHOwVnzYQpGkSJksXvsru0ykltan/brPPSjBG22Di
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=JJWuIMKb c=1 sm=1 tr=0 ts=6b215d4b cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=E7T0QfJnlWfsoeVSnwIA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: 31mryagjOaMQFLRvDb5RAa73vlhtCvav
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MSBTYWx0ZWRfX0ZvCivt24DRe
 6K0iCoHpVCdN6IRSYRRK6bUJhR5q7ZnvDkI7XBJvIh8P4PtM2wLNBANxHzYLCjk7oKxduTeOQDb
 jobBRam97CJ/F0HxSgpO4RNFqdR7eXh6pNKQ+oKDAKxW8/Vwix1JGm6HaakSg65txSoMiChD/vQ
 aTszgehVZKgWaLd+k+35LsVKHCbtgAPgT+VLSBSDMk2LMv4suZwNd2E6j9k2qgOCvgcY12ha3Qu
 J4O6HZl10jP+Ju4ZdgBQRnZ3Y+z6bC+Nn4J9Z9vMfLb1FTVZZZXwNAWBr7jwBbaeK4IMGOFoMMU
 GrebA8MDIOVYmye8V5FmNsansOhe9wtbLdf1QMJB+qEl4xDPexc0rr3TPJsvFd730wKJeY9FzrB
 pFtRAqJstSLL4NX1DdO670VeZyUL22UbyVNmrc/aQo+EWvxFEgK6qQCZB0ING/9llRzC4MTRKuM
 alXUh8cVT6jk3jyOm9g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MSBTYWx0ZWRfX8ArrS1mvr1wM
 RW1eh2bhxO++IJq4Hpgvy/oq1xn9wRVt49UV0RsgpnybN3u0pxyhekv2RGRSl16yCfeTS1fyDbr
 b8GrGroZ6UbBbc9Vp0sYF+rVxDIlq6Y=
X-Proofpoint-GUID: 31mryagjOaMQFLRvDb5RAa73vlhtCvav
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 bulkscore=0 clxscore=1011 impostorscore=0
 suspectscore=0 phishscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150061

Qualcomm DB820c plays everything but 48 kHz at a wrong speed over HDMI:
32 kHz streams at 21.3 kHz, and 96 kHz streams at 192 kHz. The ADSP
converts all streams to the 48 kHz of the backend, but the HDMI
controller gets set up for the rate of the frontend.

With DPCM, the parameters of the frontend and the backend can differ by
design, here the ADSP converts between them. But the substream of the
backend shares the runtime of the frontend, and hdmi_codec_prepare()
takes the rate, format and channels from there. The fixed up parameters
of the backend are only passed to hw_params().

For a backend, take them from the DPCM state of its runtime instead,
which is updated on each hw_params() call of the frontend, also when the
backend's own hw_params() is skipped.

Fixes: 2fef64eec23a ("ASoC: hdmi-codec: Add a prepare hook")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v2:
- Take the backend parameters from the DPCM state instead of a copy
  saved in hw_params(), which a stopped backend skips (Sashiko)
- Link to v1: https://patch.msgid.link/20261215-hdmi-codec-rate-v1-1-ab698bee5701@oss.qualcomm.com
---
 sound/soc/codecs/hdmi-codec.c | 24 ++++++++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/sound/soc/codecs/hdmi-codec.c b/sound/soc/codecs/hdmi-codec.c
index d3bbca231729..7531dfc08d57 100644
--- a/sound/soc/codecs/hdmi-codec.c
+++ b/sound/soc/codecs/hdmi-codec.c
@@ -616,13 +616,25 @@ static int hdmi_codec_prepare(struct snd_pcm_substream *substream,
 {
 	struct hdmi_codec_priv *hcp = snd_soc_dai_get_drvdata(dai);
 	struct hdmi_codec_daifmt *cf = snd_soc_dai_dma_data_get_playback(dai);
+	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
 	struct snd_pcm_runtime *runtime = substream->runtime;
+	struct snd_pcm_hw_params *params = NULL;
 	unsigned int channels = runtime->channels;
-	unsigned int width = snd_pcm_format_width(runtime->format);
+	snd_pcm_format_t format = runtime->format;
 	unsigned int rate = runtime->rate;
+	unsigned int width;
 	struct hdmi_codec_params hp;
 	int ret;
 
+	/* A DPCM backend shares the runtime of its frontend */
+	if (rtd->dai_link->no_pcm) {
+		params = &rtd->dpcm[substream->stream].hw_params;
+		channels = params_channels(params);
+		format = params_format(params);
+		rate = params_rate(params);
+	}
+	width = snd_pcm_format_width(format);
+
 	if (!hcp->hcd.ops->prepare)
 		return 0;
 
@@ -634,15 +646,19 @@ static int hdmi_codec_prepare(struct snd_pcm_substream *substream,
 		return ret;
 
 	memcpy(hp.iec.status, hcp->iec_status, sizeof(hp.iec.status));
-	ret = snd_pcm_fill_iec958_consumer(runtime, hp.iec.status,
-					   sizeof(hp.iec.status));
+	if (params)
+		ret = snd_pcm_fill_iec958_consumer_hw_params(params, hp.iec.status,
+							     sizeof(hp.iec.status));
+	else
+		ret = snd_pcm_fill_iec958_consumer(runtime, hp.iec.status,
+						   sizeof(hp.iec.status));
 	if (ret < 0) {
 		dev_err(dai->dev, "Creating IEC958 channel status failed %d\n",
 			ret);
 		return ret;
 	}
 
-	cf->bit_fmt = runtime->format;
+	cf->bit_fmt = format;
 	return hcp->hcd.ops->prepare(dai->dev->parent, hcp->hcd.data,
 				     cf, &hp);
 }

---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261215-hdmi-codec-rate-be872e9ea3eb

Best regards,
--  
With best wishes
Dmitry

