Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737557;
	b=X4rgha0BdNWWo++A5OJb+GEGpRFqJWHmbBEb55XWJKmV/+1c8MdQ+svpUOYEx+XOEcnn
	 YXB18NW/hVNi0rQ4rPaXuwVrHU6jGIKwW0TNyzEDaDz0GL2bxY5v5BavWqhuFSQlSQpW5
	 M/Q6VVo6NkTR3BGZ982DXqgSBja8pv06K4pDj+rvvh+ocILFJ+TNlXFlZgl/Ax/Fn+L3l
	 SQaxvMM9cypwM5lMhNrxHAVAoJHttvf5iTFcBS2pmzTzg9fy6w1qA58TNX2c5PZKgL3dB
	 liYk4Xh4Jbyrc8lx52avEFtAIFdUiXr6opE2hajaBZok0+HzsTXLrFsYjR6T6huEbUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737557;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=12GevGeO+uzFxj4ySEyZqq9SXoPOxThF408poVwifvs=;
	b=f5mwu5SKTWgqJ/QcJ8HFlofgz2sBRO9r6un+aS5rqh8JHg+HxYQarUi4MRu+lJagOXEj
	 Q+TD2lqz0TqCQ9KFCg3XdP6qaqsRequdUHQyiJf76cwhSbfsQTVgjxQgdZsbxAmKDTfbk
	 FKB3D263Yng2JhycYJpeKxoLoFWk8Tg7mJ+buqyUyqzu27G5d8+1cpQir1YFfvGxY5SkT
	 AkPv0DIEUajrz9zdOUsEPr6N5ymaKv57vv666twmqdBBWAGs7nNTEjilE9kfoiMkuVeyE
	 YOiR2gpQtDGJBZlgz0BVXeWtOWObDjBvvKOTO5rzqO/BxIVNHKYRP8pWIwTA6lY1N5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jxNKEIeV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JTV+ZuC3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3133B606A330
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 13:45:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3133B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jxNKEIeV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JTV+ZuC3
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8DAsP63649990
	for <linux-sound@vger.kernel.org>; Tue, 8 Dec 2026 13:45:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=12GevGeO+uz
	Fxj4ySEyZqq9SXoPOxThF408poVwifvs=; b=jxNKEIeVLZawGUcMh1l7PfsdsSL
	Z93oa7FvnMncB/KtNArR2O3SeTDyJj9o9x+3RCmcMPuIsHYmaL8gIDqRZZXLWJmu
	n+zd6ihF3sB9mJk33MOxHwggwFR3ZDeur+VYOPKADxCZ+WiwVS0tsPcOJeDzXuAx
	tGx3xnygDvlaCg5w7wNQbCJblCU4Rfo8l+5PexwUDtNYAH53aMBwwM0ko97JiDS6
	7YNbRYotlmBid+qMHAXk/PaZwdZ+FJ3LHIIk/PPY75YjXdeEUt6YxPHx+Gd4dlBI
	2xasQHBUJYMhxUfF/n4wljJf5IFDdWDEWO9KQI9jFbruMeC/PIKP9JvdIzA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jej2j07aa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 13:45:56 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f2005ce21so798629785a.3
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 05:45:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796737555; x=1797342355; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=12GevGeO+uzFxj4ySEyZqq9SXoPOxThF408poVwifvs=;
        b=JTV+ZuC3IEQOinBgRwYf8Uuyp+9Sh1uvSeC2en69c6AdSZECURqBqjQTBjdQpTJW+Y
         1Avjgayr+D3r36mJvHqjWs4H2EzIfdRHGdvA9ENm2vQasuFp/fsG0b+Fs9JsJ5gySB3L
         +LG9X2xT43FRaVekafspsZS7nW6luMP43AkG611Pt/ArsZ+3Q7RI/YF3Lp9j4g0S3Z7e
         U3KMIRKgybauaABiZkgSSHc9IizoD9FACgX5m8Yg2n/5MQki940nITZtEurFmOqrR/aI
         mNpfYg3DFtRFs0NDFSxjQoO8rdxtL+wTGNpk32MXhXui9RY8GYCYuCh7qqs7oa7DSxL3
         8mUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737555; x=1797342355;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=12GevGeO+uzFxj4ySEyZqq9SXoPOxThF408poVwifvs=;
        b=nO51HMxpq60wQn6CeVB7DKcg+OVtJ9EXAdeIGWkhEg4J4jBFBdGGinAI1y38gp/Xi4
         G4zHQbre0+4zEwj3/gj2eI60k7Gs585qd+ydyNwOvOJBmKvG9cRCyiDCnO9Auwcloe2d
         PuwtfWXBBjnTsrjg4f3mo7IECHyZnVU8coTl9BqSav6nHAzUDPzr8oXMCxnjUafEOUpc
         NF/KrVIS/lAgsmrDJvGRt8wDTQNTE76LcvxkOHE6gDFLuemeMEhZB4QsR94IlsrjtpOG
         OpBiBb1bLcSQwOdMUPQIkPqVzkgVaN6+mY8LEgT4OHZEYjSfcfXNa6fhrlz2I1uZ/WgR
         sSSQ==
X-Forwarded-Encrypted: i=1; AL+hErGCcUMcw28ZJw730zUvxU6mID5bhnrvjie2rf2OMdJ13eDftpQeluL77xFZtCARYViPTHBGruqZmicqrg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8rQksksBWXr7XJqQ3DtzIxlBdsOX68UiZe0HP6g1s43WXIcj+3
	K0Q2U2nstMj0EnlymkxbkuUI1KWzkv0bcFUTpdjbDeteAiLOkE7dWdgmRZeoHKysk9SF//qAfra
	ZcO/C7LhX2Nt0XrrPX20TosIzU5K1VQbX5ALDaPZ4cp338nHa9hfDOWLPdwBc3pfO9g==
X-Gm-Gg: AZFdTZegSfh60rmuCC3wQj5dvVbUK7YJvzRWp87iCNrccmvJOx/SiYRCUcdGSfNGD95
	KdJ5twAHQdq8HoaFO1pjMedGXyezYRdwRVK/R8ODHbsV3zgXLwwFHFbuGxOmFqfOUZKkMwmy4R7
	5hesA3P/HQoCMI9uIOA1zukbIL+iG1mXko+GzJl3SHXdtw27J89sCO45e0/tYC7kF/xXPB/Dqtz
	EkChFuXUjjLc5uFocvGnUfft7o6QV9MpTpfD3nrR1hgAUvpJas9BmQ0YvoTTAvsJgTPfSGk8YZp
	y6YAYhc3QUmDJ5p51GmiKUZx63UJmqe5vb0IEpOr5hx8uLcUXRAremGjNbkDOt3alMyEeZwcFdw
	31S2j0loZDym9+zOaENwVtPYscm4RwAVG1AoJ//xAWWdYgxPIb1gylBRjz4wBqF5Z
X-Received: by 2002:a05:620a:4386:b0:93e:5dcb:eb9b with SMTP id af79cd13be357-94a827e31dcmr1903977485a.42.1796737555257;
        Tue, 08 Dec 2026 05:45:55 -0800 (PST)
X-Received: by 2002:a05:620a:4386:b0:93e:5dcb:eb9b with SMTP id af79cd13be357-94a827e31dcmr1903972985a.42.1796737554733;
        Tue, 08 Dec 2026 05:45:54 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06bff5cesm75134285e9.14.2026.12.08.05.45.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:45:54 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>,
        Charles Keepax <ckeepax@opensource.cirrus.com>,
        Vinod Koul <vkoul@kernel.org>
Cc: Bard Liao <yung-chuan.liao@linux.intel.com>,
        Jaroslav Kysela <perex@perex.cz>, Liam Girdwood <lgirdwood@gmail.com>,
        Maciej Strozek <mstrozek@opensource.cirrus.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Sanyog Kale <sanyog.r.kale@intel.com>, Takashi Iwai <tiwai@suse.com>,
        patches@opensource.cirrus.com, linux-sound@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v2 1/2] ASoC: SDCA: add sdca_asoc_dai_is_pdm() helper
Date: Tue,  8 Dec 2026 13:45:42 +0000
Message-ID: <20261208134543.76920-2-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208134543.76920-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261208134543.76920-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: rTJXr2sZyASl_CjrrakuJaDyyKbpPaCa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NyBTYWx0ZWRfXzzQP62xm9DFW
 a0IWG9MQVhpnvdBpPNmAVut2kR7XG9oaN0QCenTtiI5nNKO4CEMP2L8DYRuaIfnPQwYNjR5NClS
 hoL6qmkd5Aawi/yVMKYb2DN42Q5HCI5pQR71pLqer/SrKLS/wjeZVn33fVHVjJoHZ8Tx4Zu/cC2
 kzfAwD5sCuSXhpwyZDuVNbng7OLI+f4ZOMqVSs84t4bXsKdZ3BHoKsUH1kNIhDpcmK6hsR/ghBU
 NGMDSUX6gMJ4I+lS9g2n5/CKwKzicrr3pHsXSeyOO4XrsyfYYrJBQajakcU27gVdVyu5kXEXze6
 nAV0K+ow91cBk98YbG4fZxUikVedIHmrOa+470vToujoV1PT8I0sP1l1K+8hcsBEbT1s8mx69qa
 of27tbrG4Hkmwbh9IFEiYvZ/TI+fAV9B5cvjb5NJYlGeE+05gdgnkbjezOQ/A3VhVm+l0xbnXgg
 aaQvrV0Ip2hg4ntZ+Hw==
X-Authority-Analysis: v=2.4 cv=XI+l2ghE c=1 sm=1 tr=0 ts=6b180a14 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=w1d2syhTAAAA:8
 a=EUspDBNiAAAA:8 a=U8yacqSfgN2bcAnmjRgA:9 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: rTJXr2sZyASl_CjrrakuJaDyyKbpPaCa
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NyBTYWx0ZWRfX3+8Vmd213k6A
 tp+3NO/AWgKIG6ajkxKojv92qOb5QC386R0NOiEBRjq/qpJYkuPFH3qFslBF2WEwCGTPKUtlBaL
 FlmCp7KQJRFQbXsF73Qqn7rZlCiQsQ0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080047

Resolve the SDCA terminal type for a DAI and return true for the
spec-defined PDM terminals (SDCA_TERM_TYPE_RAW_PDM_MIC and
SDCA_TERM_TYPE_PDM_RENDER_STREAM).

Used by sdca_class_function to tag PDM streams; expose it so other
SDCA codec drivers can share the check.

Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 include/sound/sdca_asoc.h  |  2 ++
 sound/soc/sdca/sdca_asoc.c | 23 +++++++++++++++++++++++
 2 files changed, 25 insertions(+)

diff --git a/include/sound/sdca_asoc.h b/include/sound/sdca_asoc.h
index 26740f69f2be..76f713e29426 100644
--- a/include/sound/sdca_asoc.h
+++ b/include/sound/sdca_asoc.h
@@ -115,4 +115,6 @@ int sdca_asoc_pde_poll_actual_ps(struct regmap *regmap,
 				 int from_ps, int to_ps,
 				 const struct sdca_pde_delay *pde_delays,
 				 int num_delays);
+bool sdca_asoc_dai_is_pdm(struct sdca_function_data *function,
+			  struct snd_soc_dai *dai);
 #endif // __SDCA_ASOC_H__
diff --git a/sound/soc/sdca/sdca_asoc.c b/sound/soc/sdca/sdca_asoc.c
index bf447d0f34a1..1e69156ed13e 100644
--- a/sound/soc/sdca/sdca_asoc.c
+++ b/sound/soc/sdca/sdca_asoc.c
@@ -1917,3 +1917,26 @@ int sdca_asoc_hw_params(struct device *dev, struct regmap *regmap,
 	return 0;
 }
 EXPORT_SYMBOL_NS(sdca_asoc_hw_params, "SND_SOC_SDCA");
+
+/**
+ * sdca_asoc_dai_is_pdm - True if the DAI is routed to a PDM data-port terminal
+ * @function: Pointer to the Function information.
+ * @dai: Pointer to the ASoC DAI.
+ *
+ * Return: true for SDCA_TERM_TYPE_RAW_PDM_MIC and
+ * SDCA_TERM_TYPE_PDM_RENDER_STREAM, false otherwise.
+ */
+bool sdca_asoc_dai_is_pdm(struct sdca_function_data *function,
+			  struct snd_soc_dai *dai)
+{
+	struct sdca_entity *entity = &function->entities[dai->id];
+
+	switch (entity->iot.type) {
+	case SDCA_TERM_TYPE_RAW_PDM_MIC:
+	case SDCA_TERM_TYPE_PDM_RENDER_STREAM:
+		return true;
+	default:
+		return false;
+	}
+}
+EXPORT_SYMBOL_NS(sdca_asoc_dai_is_pdm, "SND_SOC_SDCA");
-- 
2.53.0

