Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383901;
	b=j6/0ZgjqGAZNNwYTd7q9Z95ZwY4UJJq93seSWQX311g7u36To7sBROnPEJEQKwLSb5EL
	 W5FrJG5GEvehJLuuvkUHazAv9IEJ0txOnpasVXcR84fhtkly1eIQ5YP0QYgesw7xZkACX
	 H6CLjbMGyoVY1sy1rqKm6/SGwmqdnPl43ooAJoq1EzLCeRz092ZX3u+4abSM4nPyjjP20
	 GbxKW4OtcsNFQKbdDPKHP+umEey9mqOy4VGUScSoIpzlS6G7QWok1TuCDFRcp9mrpaZVE
	 FmJowze0d8JxeJT8mQC55FAul7kdv0vxOMTRkF7AUvGH7h88JPIgw+QWaxdVKH5aIMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383901;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1jczA2gdxIlRxOZA64AsqdOa6OkN4wEosPPHptQyeyg=;
	b=X1cGT76+FU3YCYiyGJgeljxtd9G0I+qn0Ibp7Gvko3gGuAYLz+HK20Mf8zL0a21PJn8+
	 7arCVTWA3wRbiTJ4tzQciPVScKKCHJyu7hh0GyMSwquBCsokaBOYL6IJ7zCMzyOV7XEeN
	 JlV96Z+FS5jCBTAajeVfdGc2tEqR3YEkQlAZww0qGG3Nj1zkHrDaYeYy9RvG995FGMzt/
	 E0NR7TaDB8nfol9atJOuAOJJg+P3kkEoPca4hFV1FZ71JI/bW7CxaEj8hatYbCsHbixXa
	 4a8ypFlP22A+5mGP4kdyp0MQbpb//gMALjL8lb5HLFaYuMnVHZFhw89TNB3hm02PNBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Nu0GKkrG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xi7JZSlV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CB9860A381A
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 11:31:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CB9860A381A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Nu0GKkrG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xi7JZSlV
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BId1x2471559
	for <linux-sound@vger.kernel.org>; Fri, 4 Dec 2026 11:31:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=1jczA2gdxIl
	RxOZA64AsqdOa6OkN4wEosPPHptQyeyg=; b=Nu0GKkrGg1l7NzbI2RjRJ1HPhUn
	E875yHzOzkBuwyb9smTKUZ4P75yJkAxoH7kMpPWdgnQuIMyYeOsyaifzKE383bG2
	Jhq9E/4OdQRrewwbg4tBf+EXxr0595IVFMN9eZiVupBj/ZFMhFagldDAMctdDjTn
	s3xjBLjxf+J+0SsV/2w6PRwhY1jVnRyYD2D23b4rhT47ESphlm82Lt8LSo++zKts
	LszysNVCBwrCgHteD64gcb5FEwfiyN/erP/OoQXu221Kkz/hytG8Jy9/9GSg5aun
	onelrMx6qMj+/bUxdfKqwPnpasLDSdvpDDZre5wvmVfqEweLuahfJ33mI3g==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7xs47e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 11:31:40 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f5844e383so129111085a.1
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 03:31:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383899; x=1796988699; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1jczA2gdxIlRxOZA64AsqdOa6OkN4wEosPPHptQyeyg=;
        b=Xi7JZSlVHsVp2cZvTlqKD11+J0hliePxYT9BHBWyHNLvKUvbAl0fs6MOIUN2R/AETW
         M2vHbhaToA+3dQt0RLnwxy5KADbzZxhCLfEnLaq2ODsoKBgKbSaSJmaKgX4YPgLZCt/A
         8VDm8zPZo7W4pmzk5/8sv7emit2sRCfgDsNZMmAeCh8oUIS3atKRwQEv6M5D4bMbKBq8
         P9H31QSQ2H/daP6MXHS5kI0ZgGnlvjxjOO1EBg0OLFhg6NKXB2DEPK5M2k6Q/c0B0rQC
         xo3/eWuPAaiXmgObdeW1dfS7o8WDehCy/fqJdQZeT5cvDAszVIRlpuWH4j2acI/s26eA
         Zjiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383899; x=1796988699;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1jczA2gdxIlRxOZA64AsqdOa6OkN4wEosPPHptQyeyg=;
        b=ZRR2pG3biS7h7kv0uE1v0o7/zM3jcVpf2gBVIqu7B2N16QdsN8segxcsAbrCijLnBS
         MHvQrFNNWYIzDdmo3So+dAarPeukDyD+2MLofnxLzR0AY80smaJqwQZPakFOv2Zish/l
         SJKVSa8nxCRH/JOW0aBVKDDaeSVLIlVpKUWmIO2jrf6x5WLSRd54AWoGqbQ8pWDQvtOR
         Q1oJxRhkFTwj6THhvnqGt1a+eIka7tGjXhiQr3/f4USvUIdR4UI0oLFr2ZQS5YcEwjsh
         DXb3aQKmtd9oM/L1dgEcllwvh9YgsH1YFJFlYn09+TXgq+Gy3nvCPrsTiHeSF/Je89E3
         EnOA==
X-Forwarded-Encrypted: i=1; AL+hErE9z+zyOjlrC9r7O+VyCiwE1zu4RhMfDmSc2mUfUoF+Nf0g+5LAdxaroVFBg+PuIScTxanZDh9K3GfXeQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/L6jDppVXyFR/XhbvYa8hu7GAeEIThJTZmZrFEWzhss5/WeMiE
	HIGFetZQYzbiET0cgOswEUnW1fiSy5hZ28w6naXQm8ZJDxU3gdVhyqbiQVk1xmre/4firjBWEZ1
	UByCbrrTSD1LJWn1TwYF+faJFbIAaMixO92rH/nj1OC1x1Fb070kkKDOPoJQodR187g==
X-Gm-Gg: AZFdTZed3RXsICXzfn5Mw7sl2o8nOEZAvZJUKcnMywKP45hpLNjSFzE1f5/+dlvIaCZ
	FPacsHDkGeYaA4//Xz9NU7ofpSMwnOIKhdjgcXCRMZrJAKHWf6L1tHj8ao2mAhZDzlvNMVcDa9I
	1bTxUJ+STbOs1Zlqe6kUGAcF4e/2xiAEyBeI8KTjZ0Kus8eTXlgCux043BvG0xBiLRRJXi7BHBz
	8PrnVdvRdyxCHjQp4xBhBhgbFez4xMk/oSMn/ysCI1gRUAlSLSj254LFJTo+Nz6suRUfVcX52S9
	54NHLTAPDEPY4KZpghwHbbnB3/SpE0K9SugNBdvXeqkbl8IuaVTzxb6HozDg0ElyWby0901UTZ7
	TNDP1I6Zy7H+xMmalYuHHtV0AFZqojUK8C4wLRnVUF6obtW7KP1bnMak2cd0RrcL4
X-Received: by 2002:a05:620a:454a:b0:949:710e:2cdb with SMTP id af79cd13be357-94a82e05a38mr224974885a.69.1796383899487;
        Fri, 04 Dec 2026 03:31:39 -0800 (PST)
X-Received: by 2002:a05:620a:454a:b0:949:710e:2cdb with SMTP id af79cd13be357-94a82e05a38mr224969385a.69.1796383898986;
        Fri, 04 Dec 2026 03:31:38 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:38 -0800 (PST)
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
        linux-kernel@vger.kernel.org, Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v5 11/24] ASoC: qcom: q6apm-dai: add S32_LE format support
Date: Fri,  4 Dec 2026 11:30:47 +0000
Message-ID: <20261204113101.1141644-12-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Jv1kP84C c=1 sm=1 tr=0 ts=6b12a49c cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=0GeEMZVGUYcv1euD6hYA:9 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: Hf2Q_nQ-7EtHAEp9lb6PbpOjDDcfuVlR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfXy15zrMsH6fKk
 vAwPACwb/+dF73mA04luH5I864I/D1fclixwFkykRjrkk0+QN7CPbr9w7cUwADZM9vGrtpYFAxE
 RYYZsEZdRo+CakIVOngyOQKpwKWMZ5xe2iK0dmEjiKjN02jayy2wlgCilIqpQtTlSELewsgK3oJ
 +NgiNym9fSinvkDVjs0xKXpHbdXddBj4CQcwd5/ARLhwqFmkGsNTTLsc4/hwFz+6QrivVmyzchR
 bjwE3eEAY4hcFi1jekXO48lHBm85UkLvZIadyVs4vGGXCQD6vqgyM+EaXFFJ7Xeve/O9cmrOnzT
 QDXZm3d5hl6e8tB0vMAFRBaw4QuWWnQu55Yiy8ZdoUbLoI7LvXhQ7aNOsL9VX99aM8yDkL0SyMk
 phpuGIKHBVa1fpwhmiYihwF/yQ2H8onxEkc+btmrYGir1zEumcqiyV1n6D5TznrMV2n3uuKEfFx
 7SIf/awXMnHVtvcdwkA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfXxHkdW0nr9UbZ
 De8Vrk6pWu4qge+cYvZ7y5dHn1sgnRbcbvtuDlalQ8pord0i2Vu0BT2CVY7xJEnE5ghbV1EV1Ks
 RDZFPRzZoboGszekjRdLruhpVidWxj4=
X-Proofpoint-GUID: Hf2Q_nQ-7EtHAEp9lb6PbpOjDDcfuVlR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040044

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

The speaker protection VI capture carries one 32-bit V/I word per
speaker. Add S32_LE to the q6apm-dai formats so it is not converted.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/q6apm-dai.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/q6apm-dai.c b/sound/soc/qcom/qdsp6/q6apm-dai.c
index 3d667d7c612e..f7ac0b455b2d 100644
--- a/sound/soc/qcom/qdsp6/q6apm-dai.c
+++ b/sound/soc/qcom/qdsp6/q6apm-dai.c
@@ -205,7 +205,8 @@ static const struct snd_pcm_hardware q6apm_dai_hardware_capture = {
 				 SNDRV_PCM_INFO_PAUSE | SNDRV_PCM_INFO_RESUME |
 				 SNDRV_PCM_INFO_NO_REWINDS | SNDRV_PCM_INFO_SYNC_APPLPTR |
 				 SNDRV_PCM_INFO_BATCH),
-	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE),
+	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE |
+				 SNDRV_PCM_FMTBIT_S32_LE),
 	.rates =                SNDRV_PCM_RATE_8000_48000,
 	.rate_min =             8000,
 	.rate_max =             48000,
@@ -225,7 +226,8 @@ static const struct snd_pcm_hardware q6apm_dai_hardware_playback = {
 				 SNDRV_PCM_INFO_PAUSE | SNDRV_PCM_INFO_RESUME |
 				 SNDRV_PCM_INFO_NO_REWINDS | SNDRV_PCM_INFO_SYNC_APPLPTR |
 				 SNDRV_PCM_INFO_BATCH),
-	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE),
+	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE |
+				 SNDRV_PCM_FMTBIT_S32_LE),
 	.rates =                SNDRV_PCM_RATE_8000_192000,
 	.rate_min =             8000,
 	.rate_max =             192000,
@@ -784,6 +786,9 @@ static int q6apm_dai_hw_params(struct snd_soc_component *component,
 	case SNDRV_PCM_FORMAT_S24_LE:
 		prtd->bits_per_sample = 24;
 		break;
+	case SNDRV_PCM_FORMAT_S32_LE:
+		prtd->bits_per_sample = 32;
+		break;
 	default:
 		return -EINVAL;
 	}
-- 
2.53.0

