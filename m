Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383891;
	b=hIA5n8B/wBHzMIgh/DdXxKt8efGoJlQpNE1cgFI9J56pgEii25Ldi+38AMDDoicIjRQY
	 qjAqSkjkykueyIoLjRSjbuSJ/qlzk+NEP13aTFAGXEsFmCMD9jzu456PkEVjwU3GrZfLU
	 iDaL1iJDR+9KMZu+rseWcu1AB8D4O+ZTykYT0zRgc2woxcB+TLTqiGm2/5ubiN7JzLSJU
	 1xTZ2Qf2XbsOEZwNJicTgEmR13o8PFIpY/NXH23darKD0j2s1alsGbBWZylMwmjsWPBC3
	 9vMy3EVL2DOk+OmOYKDEpP98iFUzbn/wdbLO4VkuL+c4ThtgVl8izBgt4AVMgYM/Mwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383891;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RG0zJbh+9j+mXN95zty21jJCtT41O4/dmXyEUtcbmsE=;
	b=dRAN3M+1Ofr6VF+23AbVqj6N0YGUWZgZGwJ2ePQyew/vjXlKQRJdSH+S6oVP70b+igf3
	 Gq8jZKn/KFyRie/MJAmvS0wr/vwI/PMx/CQmt1fBGCtRUWBwGrELhw8Q+Ab5GQo1CSCTi
	 DgZrqHYUsOfnJkwXSPEzgn9bKrJ5gKcbetv0m1jQSAFB4oI4NJe4d8vX90MKQ94ij1l2D
	 m36kTAz6/oTsQtzGJjgf0mkyim3MBVNUXrjYl24OwTyLuzvwUJe5yNOjDeX1Szvc6eKTP
	 rYaCWaAU3ogiDHib3F0iRZeF2z1C6gLgTBCbYK1F1Vdlq8lrqKA/g08Rons+DHxpjrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JrFQY8Fr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kEg6MAoL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F922606A33F
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 11:31:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F922606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JrFQY8Fr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kEg6MAoL
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BIcLH2471555
	for <linux-sound@vger.kernel.org>; Fri, 4 Dec 2026 11:31:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=RG0zJbh+9j+
	mXN95zty21jJCtT41O4/dmXyEUtcbmsE=; b=JrFQY8FrTIkxSVqmNMyj06a3VLr
	EZCyVlnBHDaCX+ql23+9/tLAxcpZHY4LGcKx+XRM+yrbQXk20gKyzHotgPNL64Qq
	5BQtETikBybNkNeW4kcUDPyHjl93gIKeea6Ke+K1NA6U1EGBYgI5ETYNR8cBW1N7
	OJVt7teMgRNpJT5+1lzQ6ZwL8cw4n1sBPP3d1pCZSIkHLI/fvd5i1Hy3hqHtYPjB
	iDgjJcx4VeLN+fYBPKoTeMn5y58q9ne5D6z+SNiXPX5W3IuEfsHmfhqzE/LJNrmS
	Y6tKpNXFAj3Swkct7esMfw1gTA+Da7gZ2oEG8KRyNf+9hMc5Z2vRFzn7QCg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7xs467-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 11:31:29 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-944138ed63fso102666585a.3
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 03:31:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383889; x=1796988689; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RG0zJbh+9j+mXN95zty21jJCtT41O4/dmXyEUtcbmsE=;
        b=kEg6MAoLdVy9DLQpxjiAeFH8St+yVibP4gL4u7sW28gXCSTmgqgZKgzK5TuQrjmh8y
         UA1VdQIOdWByBSHykh8+5OfsakzXewZIZ57iLWDv+aLC9ITp9gsa/AxeLT73tB2DraPp
         5m+5TD1EahqiRt+q+U1zYCCEs/rFCrrhMx4tiw4HVgYTRlfq6hoa/silt0ZlxHDhKapZ
         VJ8hblk0u7RJxF/64G9QfbxLZsHC5KgQ9cx0oIwtdmDI1XtkjaCrptTTi1toGak8vjTu
         VO074ZswC3hcY0v9q8JQBpFcCip5fRNEgeMTglMMdfFpn7jsYIQZ1GWbi81T8HNbSmbz
         aQOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383889; x=1796988689;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RG0zJbh+9j+mXN95zty21jJCtT41O4/dmXyEUtcbmsE=;
        b=dpOfVJ/tmmoGoYZWLq4C4juBsx0TplzLmqUR1rJ84XhaAhXzGqlNy/8Awg3Uc2Bo6B
         WdaOCgAQBB2ok+6WgwTplMIrRF88vUL2fzOjem9CbfL9OPC1bkyfsR54YF/NYRnEc1l5
         a0pKus4K9dmpcOvl5LyhFlH01ebT9uHW6co3bPckRkFPAYE3GM+h1PPKVYOdN9Fp9mmA
         iPM+Ch7jvNnqQJtHfmnVlQFrX90/oo0aFEYlwmpKHyhZ8QrZEKP1I5zjiPl7krJ6qkS6
         yy++aTO/r3vH9gV6Kl4/TLSvubY1zri+y2XIpxf5GhR72bDTltFiGCjjBBIOJnvBEJ9Q
         dT6g==
X-Forwarded-Encrypted: i=1; AL+hErF7zbq4zt8DE9xpaRT36Fazu7frUVh8uiwURBNFyEHzkzLotOYCYg0AznzO9TbEQCl34A0xOQbuRRye2w==@vger.kernel.org
X-Gm-Message-State: APuU4Z9/zSLGPQCR4+NgfDoepdcp40vytv8tc5uz4HWSs5QJxLIyNav0
	WXzUAFo8rXKSXc1TReiXGi9+L26L5wFf5d5sd7YJlLvMiPKl1TRonI1Sz6OwCTovEZK4CZYJUEE
	iJV3VSVfjtiUjqhfVp8d/UzRgy78SLtg43z3rzJNvJvm9QRpAtEl2l1Md1g8UNPtxFA==
X-Gm-Gg: AZFdTZdbbj59jxwYYp94qsvLl/BxJyfngo+6I3z3MNcI10WJR/RiHa1pzzVo7kkDCq3
	v0QCiHTiNwoJoGo7kOkwsjlVc7msscnYvjPhbtBc8ivn8aJVihhzS8LcEogNKF7Z3UKrnKmEeCi
	6OL/Cu66IneHng9VKEP9tLPG6NVBOw8YoYKF0d3HP5KttQ31PNA/r/k4R0P93MiHxf0hERCiM1w
	XYz57Z1zpkoknv1yEKp80G1RsuND9ag3aq4flCxKqxtrx5139FBoJwt++UJXA1uSIlFGTcDmzCy
	Ui1YAp8BvKKq7OWNHmLrW1LaS6+93glPkKuEmQ8ttibjDKCipulF8Td+X77oNeyqrVdEGNozki6
	hXIes3SHyvFGRnjkihuyR8Qu8WOFp91J0uG56S8R5zxw/kvWJtzge4RznzXYfNyl6
X-Received: by 2002:a05:620a:404d:b0:949:3066:556a with SMTP id af79cd13be357-94a82f3bc02mr239484885a.69.1796383888627;
        Fri, 04 Dec 2026 03:31:28 -0800 (PST)
X-Received: by 2002:a05:620a:404d:b0:949:3066:556a with SMTP id af79cd13be357-94a82f3bc02mr239480085a.69.1796383888120;
        Fri, 04 Dec 2026 03:31:28 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:27 -0800 (PST)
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
Subject: [PATCH v5 04/24] ASoC: qcom: sdw: add per-direction stream runtimes for multi_direction links
Date: Fri,  4 Dec 2026 11:30:40 +0000
Message-ID: <20261204113101.1141644-5-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Jv1kP84C c=1 sm=1 tr=0 ts=6b12a491 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=Npvw59_4gY62FyUIyv0A:9 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: PHWuzsh2gRsV6VBuCvqKv19hq_ROn9x1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX3K2a8HKvPxuT
 UraS7PQLJ8E1ySRR6Nnsmo9uI0tAhZ4lBItWvC8AEzM9sG0S0tnLtRIh9yGR5oc6MmuKOlyWalA
 HFBnGWgkdfOBXAvZyiIQim9LJz2O1dQ2fj1G45pQVW6dK7rdn1xUUKTfHwDgkMBaSzuVILAxWAd
 Nq98vovF2CirjEW5hl/EZrZ9CtZYxMpqYnNshxOiTjrxoHcB49NmlZwf+5CZ5pRH9aFcMIhCgwh
 jgu9MU/pRkKVYvt/oBa8cdjhKSSC7rLrsijHdz/cOyvlJ97DQYEmhXrjcYQDA1AUitUAn4/thRe
 ohBJNhPN5ZGYGmsYqGWrIv+TQbYGZ7UZR64WsnGL4zUJNxHAX1SVumbniB3KQgoMtXhShH5dxXP
 nbqRvY/CXB8HxJmyfA0tslPiu5AucsvYi7jYEMNUaoBI0SYKGPjC+u/TrYqD8oAgZGYMEv37QOk
 WuBQ992QZTiu/vz/YTg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX+QQRp9Edh2Fn
 g93hYH8fhGH3AeyXWxT0Zxpcm9CL9y7OcUADK4q8QrRV13mT4lI7/a2GvKm3lwuPkuQv0Z910/4
 iay3gMJJx7dPu5xiBzLVWPUH7wljc34=
X-Proofpoint-GUID: PHWuzsh2gRsV6VBuCvqKv19hq_ROn9x1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040044

A SoundWire BE link with multi_direction_codecs carries codec DAIs of
both directions, and each direction needs its own sdw_stream_runtime.

Split startup, prepare, hw_free and shutdown into per-direction helpers
and run them for both directions on such links. Stream runtime names
are suffixed with "-Playback" / "-Capture" to keep debug output
unambiguous. A small sdw_find_dir_stream() helper centralises the
"find the stream for this direction" lookup that was previously
open-coded in each callback.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/sdw.c | 237 +++++++++++++++++++++++++++++++++----------
 1 file changed, 183 insertions(+), 54 deletions(-)

diff --git a/sound/soc/qcom/sdw.c b/sound/soc/qcom/sdw.c
index e19adb7c750b..35b35f43d6fe 100644
--- a/sound/soc/qcom/sdw.c
+++ b/sound/soc/qcom/sdw.c
@@ -5,9 +5,55 @@
 #include <dt-bindings/sound/qcom,lpass.h>
 #include <dt-bindings/sound/qcom,q6afe.h>
 #include <linux/module.h>
+#include <linux/slab.h>
 #include <sound/soc.h>
 #include "sdw.h"
 
+static struct sdw_stream_runtime *
+qcom_snd_sdw_alloc_stream(const char *cpu_name, int dir)
+{
+	const char *suffix = (dir == SNDRV_PCM_STREAM_PLAYBACK) ?
+			     "Playback" : "Capture";
+	struct sdw_stream_runtime *sr;
+	char *name;
+
+	name = kasprintf(GFP_KERNEL, "%s-%s", cpu_name, suffix);
+	if (!name)
+		return NULL;
+
+	sr = sdw_alloc_stream(name, SDW_STREAM_PCM);
+	if (!sr) {
+		kfree(name);
+		return NULL;
+	}
+	return sr;
+}
+
+static void qcom_snd_sdw_release_stream(struct sdw_stream_runtime *sr)
+{
+	if (!sr)
+		return;
+	kfree(sr->name);
+	sdw_release_stream(sr);
+}
+
+static struct sdw_stream_runtime *
+sdw_find_dir_stream(struct snd_soc_pcm_runtime *rtd, int dir)
+{
+	struct snd_soc_dai *codec_dai;
+	struct sdw_stream_runtime *sr;
+	int i;
+
+	for_each_rtd_codec_dais(rtd, i, codec_dai) {
+		if (!snd_soc_dai_stream_valid(codec_dai, dir))
+			continue;
+		sr = snd_soc_dai_get_stream(codec_dai, dir);
+		if (!IS_ERR(sr) && sr)
+			return sr;
+	}
+	return NULL;
+}
+
 static bool qcom_snd_is_sdw_dai(int id)
 {
 	switch (id) {
@@ -50,43 +96,42 @@ static bool qcom_snd_is_sdw_dai(int id)
 	return false;
 }
 
-/**
- * qcom_snd_sdw_startup() - Helper to start Soundwire stream for SoC audio card
- * @substream: The PCM substream from audio, as passed to snd_soc_ops->startup()
- *
- * Helper for the SoC audio card (snd_soc_ops->startup()) to allocate and set
- * Soundwire stream runtime to each codec DAI.
- *
- * The shutdown() callback should call sdw_release_stream() on the same
- * sdw_stream_runtime.
- *
- * Return: 0 or errno
+/*
+ * Allocate a stream runtime for one direction and set it on the codec DAIs
+ * of that direction.
  */
-int qcom_snd_sdw_startup(struct snd_pcm_substream *substream)
+static int qcom_snd_sdw_setup_dir(struct snd_soc_pcm_runtime *rtd, int dir)
 {
-	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
-	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
-	u32 rx_ch[SDW_MAX_PORTS], tx_ch[SDW_MAX_PORTS];
+	const char *cpu_name = snd_soc_rtd_to_cpu(rtd, 0)->name;
 	struct sdw_stream_runtime *sruntime;
 	struct snd_soc_dai *codec_dai;
+	u32 rx_ch[SDW_MAX_PORTS], tx_ch[SDW_MAX_PORTS];
 	u32 rx_ch_cnt = 0, tx_ch_cnt = 0;
 	int ret, i, j;
+	bool used = false;
 
-	if (!qcom_snd_is_sdw_dai(cpu_dai->id))
+	for_each_rtd_codec_dais(rtd, i, codec_dai) {
+		if (snd_soc_dai_stream_valid(codec_dai, dir)) {
+			used = true;
+			break;
+		}
+	}
+	if (!used)
 		return 0;
 
-	sruntime = sdw_alloc_stream(cpu_dai->name, SDW_STREAM_PCM);
+	sruntime = qcom_snd_sdw_alloc_stream(cpu_name, dir);
 	if (!sruntime)
 		return -ENOMEM;
 
 	for_each_rtd_codec_dais(rtd, i, codec_dai) {
-		ret = snd_soc_dai_set_stream(codec_dai, sruntime,
-					     substream->stream);
+		if (!snd_soc_dai_stream_valid(codec_dai, dir))
+			continue;
+
+		ret = snd_soc_dai_set_stream(codec_dai, sruntime, dir);
 		if (ret < 0 && ret != -ENOTSUPP) {
 			dev_err(rtd->dev, "Failed to set sdw stream on %s\n", codec_dai->name);
-			goto err_set_stream;
+			goto err;
 		} else if (ret == -ENOTSUPP) {
-			/* Ignore unsupported */
 			continue;
 		}
 
@@ -94,59 +139,108 @@ int qcom_snd_sdw_startup(struct snd_pcm_substream *substream)
 						  &rx_ch_cnt, rx_ch);
 		if (ret != 0 && ret != -ENOTSUPP) {
 			dev_err(rtd->dev, "Failed to get codec chan map %s\n", codec_dai->name);
-			goto err_set_stream;
-		} else if (ret == -ENOTSUPP) {
-			/* Ignore unsupported */
-			continue;
+			goto err;
 		}
 	}
 
-	switch (cpu_dai->id) {
+	switch (snd_soc_rtd_to_cpu(rtd, 0)->id) {
 	case RX_CODEC_DMA_RX_0:
 	case TX_CODEC_DMA_TX_3:
 		if (tx_ch_cnt || rx_ch_cnt) {
 			for_each_rtd_codec_dais(rtd, j, codec_dai) {
+				if (!snd_soc_dai_stream_valid(codec_dai, dir))
+					continue;
 				ret = snd_soc_dai_set_channel_map(codec_dai,
 								  tx_ch_cnt, tx_ch,
 								  rx_ch_cnt, rx_ch);
 				if (ret != 0 && ret != -ENOTSUPP)
-					goto err_set_stream;
+					goto err;
 			}
 		}
 	}
 
 	return 0;
-
-err_set_stream:
-	sdw_release_stream(sruntime);
-
+err:
+	qcom_snd_sdw_release_stream(sruntime);
 	return ret;
 }
-EXPORT_SYMBOL_GPL(qcom_snd_sdw_startup);
 
-int qcom_snd_sdw_prepare(struct snd_pcm_substream *substream,
-			 bool *stream_prepared)
+/**
+ * qcom_snd_sdw_startup() - Helper to start Soundwire stream for SoC audio card
+ * @substream: The PCM substream from audio, as passed to snd_soc_ops->startup()
+ *
+ * Helper for the SoC audio card (snd_soc_ops->startup()) to allocate and set
+ * Soundwire stream runtime to each codec DAI.
+ *
+ * The shutdown() callback should call sdw_release_stream() on the same
+ * sdw_stream_runtime.
+ *
+ * Return: 0 or errno
+ */
+int qcom_snd_sdw_startup(struct snd_pcm_substream *substream)
 {
 	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
 	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
-	struct sdw_stream_runtime *sruntime;
 	int ret;
 
-
 	if (!qcom_snd_is_sdw_dai(cpu_dai->id))
 		return 0;
 
-	sruntime = qcom_snd_sdw_get_stream(substream);
-	if (!sruntime)
-		return 0;
+	ret = qcom_snd_sdw_setup_dir(rtd, substream->stream);
+	if (ret)
+		return ret;
 
-	if (*stream_prepared)
+	/* Also set up the stream of the other direction on such links */
+	if (rtd->dai_link->multi_direction_codecs) {
+		ret = qcom_snd_sdw_setup_dir(rtd, substream->stream ^ 1);
+		if (ret) {
+			struct sdw_stream_runtime *sr;
+
+			sr = sdw_find_dir_stream(rtd, substream->stream);
+			qcom_snd_sdw_release_stream(sr);
+			return ret;
+		}
+	}
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(qcom_snd_sdw_startup);
+
+/* Prepare+enable the SDW stream for one direction. */
+static int qcom_snd_sdw_prepare_dir(struct snd_soc_pcm_runtime *rtd, int dir)
+{
+	struct sdw_stream_runtime *sruntime;
+	int ret;
+
+	sruntime = sdw_find_dir_stream(rtd, dir);
+	if (!sruntime)
 		return 0;
 
 	ret = sdw_prepare_stream(sruntime);
 	if (ret)
 		return ret;
 
+	ret = sdw_enable_stream(sruntime);
+	if (ret) {
+		sdw_deprepare_stream(sruntime);
+		return ret;
+	}
+	return 0;
+}
+
+int qcom_snd_sdw_prepare(struct snd_pcm_substream *substream,
+			 bool *stream_prepared)
+{
+	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
+	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
+	int ret;
+
+	if (!qcom_snd_is_sdw_dai(cpu_dai->id))
+		return 0;
+
+	if (*stream_prepared)
+		return 0;
+
 	/**
 	 * NOTE: there is a strict hw requirement about the ordering of port
 	 * enables and actual WSA881x PA enable. PA enable should only happen
@@ -154,15 +248,32 @@ int qcom_snd_sdw_prepare(struct snd_pcm_substream *substream,
 	 * accumulated resulting in Click/Pop Noise
 	 * PA enable/mute are handled as part of codec DAPM and digital mute.
 	 */
-
-	ret = sdw_enable_stream(sruntime);
-	if (ret) {
-		sdw_deprepare_stream(sruntime);
+	ret = qcom_snd_sdw_prepare_dir(rtd, substream->stream);
+	if (ret)
 		return ret;
+
+	if (rtd->dai_link->multi_direction_codecs) {
+		struct sdw_stream_runtime *sr_opp =
+			sdw_find_dir_stream(rtd, substream->stream ^ 1);
+
+		/* Skip if no slave registered at hw_params (e.g. VI off) */
+		if (sr_opp && sr_opp->state != SDW_STREAM_ALLOCATED) {
+			ret = qcom_snd_sdw_prepare_dir(rtd,
+						       substream->stream ^ 1);
+			if (ret) {
+				struct sdw_stream_runtime *sr =
+					sdw_find_dir_stream(rtd, substream->stream);
+				if (sr) {
+					sdw_disable_stream(sr);
+					sdw_deprepare_stream(sr);
+				}
+				return ret;
+			}
+		}
 	}
-	*stream_prepared  = true;
 
-	return ret;
+	*stream_prepared = true;
+	return 0;
 }
 EXPORT_SYMBOL_GPL(qcom_snd_sdw_prepare);
 
@@ -188,9 +299,16 @@ EXPORT_SYMBOL_GPL(qcom_snd_sdw_get_stream);
 
 void qcom_snd_sdw_shutdown(struct snd_pcm_substream *substream)
 {
-	struct sdw_stream_runtime *sruntime = qcom_snd_sdw_get_stream(substream);
+	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
+
+	qcom_snd_sdw_release_stream(sdw_find_dir_stream(rtd, substream->stream));
 
-	sdw_release_stream(sruntime);
+	if (rtd->dai_link->multi_direction_codecs) {
+		struct sdw_stream_runtime *sr;
+
+		sr = sdw_find_dir_stream(rtd, substream->stream ^ 1);
+		qcom_snd_sdw_release_stream(sr);
+	}
 }
 EXPORT_SYMBOL_GPL(qcom_snd_sdw_shutdown);
 
@@ -198,18 +316,29 @@ int qcom_snd_sdw_hw_free(struct snd_pcm_substream *substream, bool *stream_prepa
 {
 	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
 	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
-	struct sdw_stream_runtime *sruntime;
+	struct sdw_stream_runtime *sr;
 
 	if (!qcom_snd_is_sdw_dai(cpu_dai->id))
 		return 0;
 
-	sruntime = qcom_snd_sdw_get_stream(substream);
-	if (sruntime && *stream_prepared) {
-		sdw_disable_stream(sruntime);
-		sdw_deprepare_stream(sruntime);
-		*stream_prepared = false;
+	if (!*stream_prepared)
+		return 0;
+
+	sr = sdw_find_dir_stream(rtd, substream->stream);
+	if (sr) {
+		sdw_disable_stream(sr);
+		sdw_deprepare_stream(sr);
+	}
+
+	if (rtd->dai_link->multi_direction_codecs) {
+		sr = sdw_find_dir_stream(rtd, substream->stream ^ 1);
+		if (sr && sr->state != SDW_STREAM_ALLOCATED) {
+			sdw_disable_stream(sr);
+			sdw_deprepare_stream(sr);
+		}
 	}
 
+	*stream_prepared = false;
 	return 0;
 }
 EXPORT_SYMBOL_GPL(qcom_snd_sdw_hw_free);
-- 
2.53.0

