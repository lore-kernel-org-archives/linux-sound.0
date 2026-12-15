Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322116;
	b=X9KEiss0WiYtHZY3BhxvFX1S/EmvUm/Pi6T54d+G+0FIWTRWleVuz4Pk3xbcVhCfOsr4
	 VPwcPWI87jtQdrGV736/xZpX+znaioOWQaci+D9W9FXRjVpKHjZ3ox8BUm/VvJrts98M6
	 Uk2a65hwWLcQgBSUd88c8yjnCRWdGzZN7ofVRcMdVDF0Hn19+5sJJ6AsJpYpICKmGJmlt
	 99fMNJuDD5OOmQR4w7g/29bGyvDSzHOvi9ZsEVYV+cU4XkxDGawpD87xvQOvsM5J0rShP
	 FY1/71pBUSrvMIN1Jjpih0/ID9w5DkFZtN2rin3ZC3iTe4J0wZnRtbcnOSrkhvmYxfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322116;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KAU/uYYL4AfFsvK51x4YZgB5MLqW/QEKnxZj42YvDRo=;
	b=kxFBiKMaSqTz2l5TqyHbXzLlgY6aol3nuQLfFN1k+ZylBulABPXibH9LY610mJ7LbKw5
	 kJyLxMMIQKigDRTDUBavlfRyF753ZHaPzm9ugv8oFYbQr1m2wDO4Q9Av7YVPacTF0C8ok
	 Klra6lTDFZ53Xjk+gVKEb/0qPuRzeHdyyzK1ERdiZ5sY1mPZAQb/4meoZT/R5cpyoTl0S
	 bhd5cT7ch4Qx8qRl6RsS8EYuNqiBDsFXWZYOwGd16Lw7g9oV9QsNjrhpuW81nH7HgIDom
	 bjOm9Hf4ECiT9wcnglXbUqQeJgAwk9f6SpOKapLA1bsbZ1eGk1SlW0Mj+TItag3rb0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="J/j2Gok6";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ejd7+8Pl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F504606A31D
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 08:08:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F504606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J/j2Gok6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ejd7+8Pl
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF53GoX144735
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 08:08:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=KAU/uYYL4AfFsvK51x4YZg
	B5MLqW/QEKnxZj42YvDRo=; b=J/j2Gok6Suv0y/UpFyV+EHfihbXAWvSnM/lx7p
	yTOealh+rAyvbPQmGd5683oSfSfhd02/D5lxWIyXHF9KGONtkTEYnl2RSrvIc2i+
	luOkb2FNeHwZH5a3X7nok68s9IV0p2HRT676lChAsCWZvLJwb3+q9T//r18rxoVI
	e9ABQlb1r0xgSrl/uSWJijAd1PEGMG/5dhCb1SmNYK6bM0biK/Y1qinsgA/7sa8M
	EyiHNTxwbAlo5FRblRt454NUAFs+lILsVep8hZBLHNodZ8lnDPDnsQYjypdtBMTH
	o2OQRBFh5DkrR6qZNhXdY2L4kdXOT91GzmnpBWqR4Vx/pgsg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mgn4t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 08:08:34 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5602d358163so4667411cf.1
        for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 00:08:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797322113; x=1797926913; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KAU/uYYL4AfFsvK51x4YZgB5MLqW/QEKnxZj42YvDRo=;
        b=ejd7+8Pl5BXiWeghzngEBPhVJlsAKcre08FAQbCneueckGVl9Bq3p1Xr7VPHi4Vf8S
         pGZjn71hV0c0c7dEaKfTnuAM9Ig27PTnqtP+No3vKIjxdIHZbrwzQJVRvS9gr9Np6w3h
         kCD16QLC0UOMzOEQAkXl72MRnZZkZ2MIHH7LaRJ0+o+p63SWcNDR4mOYM5cnfkeZaKWd
         7LWmYcnPAvjLY1ZBRde+libJhpVTaYyYW4qMWufIyUd6lgUTqpXQJSBNuaiAhG5kr+Fr
         JBq0x9toWVw1maRzpz9NgRXpeBEYOUQtUmVuIY42O8Ag/ZWnahTZOcpwo1PeMC+90TkI
         03/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322113; x=1797926913;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=KAU/uYYL4AfFsvK51x4YZgB5MLqW/QEKnxZj42YvDRo=;
        b=YCVyZKEiU06KByvyspzErEXyC6zFozHZFhTongzX0EhI78BAlH16zXvcOd0H5VeDPb
         FRnjb0cCop8L9Cyt4FssPUszMWrdh4EZz6GJuRvAmJfUb5MSwT/jXOrIWscx8FpsOgd/
         Kf7FA5hrSTbo4t9vwRf0dEa1OqgbLhMMYyicDucj381We+kw2KWV1YHIwZYSjhjSH3ab
         w2b1mfgxN+7CZSdUrs9rgAdyrohbZgbyHopQhEp+jxT/emIjRqF/miyX4vClENp/MRcG
         vhfcC/NRaJQWD5pQ1NjQzaY7NtEo4Xw22idkSiuet/0aQnbylAXSunODz548iRkpUVNC
         swpQ==
X-Forwarded-Encrypted: i=1; AL+hErHyrJTbvVWz8FhkvQk+z40Z503iwRr1ByNIjcF+pKIkzFTTE98vocruUkhXfmTDuYVD5zjOsoFuvSZzjw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8gwwgTmrKep9xr7U3FevLjFJwYuNaRYBAHJm3jmPw9hqv4tfwr
	NfbD14fmjfS6iuqaZgc1tzw33DoZTnt40z+wMbFSSxPdheotwlX2E7yRToNZP4Oq4a7vMR29PsO
	/zcjCtElUPeJjUh3gOMI+HNRBRCA53xIPCAqGI9vWiwnSxqxIywyDS4DJtuP9XwuyLw==
X-Gm-Gg: AZFdTZc8Ie60v3ZGXkjxmsLVUrjE7W4Y4NU5Gc69JhfHZQ9Xi4r7LraKvZq+ufij0Bt
	KVCIluu0lrOwDdwbrVDfy91w+tdslAAI91q4Y/8iMIWSB/8/swxSBl3tgJ0u6UU15Ygno7fiOmX
	0LQnkldgxkTlbBEYBRGhmWw3iUvU41ocq3xdFqckJwQlnDVmr4s1SDdOC4aBbhUsLBqLCtAsLBK
	yxv5+dO3ngL7ZtJWSZw4wPSMJPqRaWjyXW3OvVwkaA9Q1hk87RGracLxln84bWZHOs/rSjA/+ZN
	krc3pOC/9WZxknsEtcwIDTl85yXEIh+cYD3e+ORSK0aUu+3xRjhmC2yVvJ4ac1mKPdT5TqWTQlM
	D3MaYwU82WxsO7UVnVaOJoGKO7OpbY8Wk9d/Ciy4c0i6xT8q9544oPOgJ+EOa0Xrw/i/RXom02u
	MM7y4hk3QuIXP4EzXGwia1nesx+OjuMTFOppbCFc14LBWq+xHEGkdCLRMNdef3CqTNPIz64BbW
X-Received: by 2002:ac8:6101:0:b0:560:2272:5937 with SMTP id d75a77b69052e-56022725d42mr103118261cf.31.1797322113228;
        Tue, 15 Dec 2026 00:08:33 -0800 (PST)
X-Received: by 2002:ac8:6101:0:b0:560:2272:5937 with SMTP id d75a77b69052e-56022725d42mr103117861cf.31.1797322112507;
        Tue, 15 Dec 2026 00:08:32 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b8da83e851sm1980981fa.25.2026.12.15.00.08.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:08:31 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:08:27 +0200
Subject: [PATCH] ASoC: hdmi-codec: use the parameters of the backend in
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
Message-Id: <20261215-hdmi-codec-rate-v1-1-ab698bee5701@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAHr1IGsC/yXMSwqDMBRG4a3IHfeCidTXVoqDPH71FqqSqAji3
 pva4Tc456SIIIjUZicF7BJlnhLUIyM3mmkAi08mnetSafXk0X+E3ezhOJgVbFFXGg1MAUupWgJ
 6Oe7jq/s7bvYNt/42dF1fMs4eenMAAAA=
X-Change-ID: 20261215-hdmi-codec-rate-be872e9ea3eb
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Maxime Ripard <mripard@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-sound@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3101;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=h6Df6fWJ48R88oBE9X0S5S/SiZH7rHBJNwCIer2g3xg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIPV71+iPVSOzPNGGhpWr2H7F2xvfiRbayps/I
 OFH7bRP0pmJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayD1ewAKCRCLPIo+Aiko
 1QKECACBXtGqhAtKXu1ZBt2hThs3i5b2rYZ0uICWMxRIiu9scGS/fKoxV3DVYMkWKNySzfwMuCh
 73P3KfqetEDee13XM4RsR28WXhmnY/uZ34owkIZyPcFDElBH/d9ryHV+nliUKxU5wSEmnEMzEbD
 c38KeE9+i64H7mdUeyltai4mE9BDArPrTS9yyANZG8/IQTJpUE5l06/zjFJ0d7RStWw1FQ244r/
 sPqrALAeVQQcOIkhP32Fm5cXIdr4eaq4WJVjjEN4woGhklHyh5I+YWQ9aBBakOOOtrf8TMQjc2C
 JJB5i/fXRbk0yNeWe+VpQi0q7Evp4m+IaQq+7QwM3DPXYXDs
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: 5Ipkvl7dg5YeNNp_WKZZskTxYMwjUOpq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMiBTYWx0ZWRfX3lz0PL3A0rsh
 8LbwIst7KIDaOOJK+6IVAHpsnEY38dmQzL07fBObgGUgOC2HrtZkZoQvOwbzHrXACNi0eJrQbqJ
 qE51V/vAW6GtsLgHFjm5opWPOVGoPmV6yCXzRP15CKfPjuLgCiqCSByIspjWGe4jGWzzaQI0elR
 lTKpxJVyN7oSTTsCVTHZo8mRQXmOsmQt5eGEfq7m2Y143lm5/OJite+qkS+YTFur4j6vGo3E6PL
 PcPRHVpByERfqZO23PpCwEQaU4fbGk1CTmM7dOyHH5KG7LJyOy5kpqaBWZZjkkh/qlmVt6ZBoy1
 MmwhIFmXM+Bir+hMsaO16ZS/mwlip0Lgvm9IUmcjdbPnom4SsIX/eHmTZfliY3m9dSIQczK5An0
 YNgen0y8xwt9hcrLtZOxvjx3S2kIXXsy7qrlRuh9SHXjpxFFufXTompooD5FPRmJ67VFVBjztID
 PeUprwoyIPA20vl6IaQ==
X-Proofpoint-ORIG-GUID: 5Ipkvl7dg5YeNNp_WKZZskTxYMwjUOpq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMiBTYWx0ZWRfX3Sg0yXWcqRz1
 Y2a8tCJHRaCAbTBJ7nWY3Khp+lDWz64OtY3YG+Dy3iVzg1t1yba73hwduNFFgvqDNSFpULXBEqM
 F3+rbC9zxhwpn69w3g4EJauoau1greM=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b20f582 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=bPoOXIvB3aJkCv9A6GEA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150032

Qualcomm DB820c plays everything but 48 kHz at a wrong speed over HDMI:
32 kHz streams at 21.3 kHz, and 96 kHz streams at 192 kHz. The ADSP
converts all streams to the 48 kHz of the backend, but the HDMI
controller gets set up for the rate of the frontend.

With DPCM, the parameters of the frontend and the backend can differ by
design, here the ADSP converts between them. But the substream of the
backend shares the runtime of the frontend, and hdmi_codec_prepare()
takes the rate, format and channels from there. The fixed up parameters
of the backend are only passed to hw_params().

Save a copy of them in hw_params(), as the parameters passed there don't
outlive the call, and use it in prepare().

Fixes: 2fef64eec23a ("ASoC: hdmi-codec: Add a prepare hook")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 sound/soc/codecs/hdmi-codec.c | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/sound/soc/codecs/hdmi-codec.c b/sound/soc/codecs/hdmi-codec.c
index d3bbca231729..d130aab72070 100644
--- a/sound/soc/codecs/hdmi-codec.c
+++ b/sound/soc/codecs/hdmi-codec.c
@@ -287,6 +287,7 @@ struct hdmi_codec_priv {
 	unsigned int chmap_idx;
 	struct mutex lock;
 	bool busy;
+	struct snd_pcm_hw_params hw_params;
 	struct snd_soc_jack *jack;
 	unsigned int jack_status;
 	u8 iec_status[AES_IEC958_STATUS_SIZE];
@@ -582,6 +583,8 @@ static int hdmi_codec_hw_params(struct snd_pcm_substream *substream,
 	};
 	int ret;
 
+	hcp->hw_params = *params;
+
 	if (!hcp->hcd.ops->hw_params)
 		return 0;
 
@@ -616,10 +619,10 @@ static int hdmi_codec_prepare(struct snd_pcm_substream *substream,
 {
 	struct hdmi_codec_priv *hcp = snd_soc_dai_get_drvdata(dai);
 	struct hdmi_codec_daifmt *cf = snd_soc_dai_dma_data_get_playback(dai);
-	struct snd_pcm_runtime *runtime = substream->runtime;
-	unsigned int channels = runtime->channels;
-	unsigned int width = snd_pcm_format_width(runtime->format);
-	unsigned int rate = runtime->rate;
+	struct snd_pcm_hw_params *params = &hcp->hw_params;
+	unsigned int channels = params_channels(params);
+	unsigned int width = params_width(params);
+	unsigned int rate = params_rate(params);
 	struct hdmi_codec_params hp;
 	int ret;
 
@@ -634,15 +637,15 @@ static int hdmi_codec_prepare(struct snd_pcm_substream *substream,
 		return ret;
 
 	memcpy(hp.iec.status, hcp->iec_status, sizeof(hp.iec.status));
-	ret = snd_pcm_fill_iec958_consumer(runtime, hp.iec.status,
-					   sizeof(hp.iec.status));
+	ret = snd_pcm_fill_iec958_consumer_hw_params(params, hp.iec.status,
+						     sizeof(hp.iec.status));
 	if (ret < 0) {
 		dev_err(dai->dev, "Creating IEC958 channel status failed %d\n",
 			ret);
 		return ret;
 	}
 
-	cf->bit_fmt = runtime->format;
+	cf->bit_fmt = params_format(params);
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

