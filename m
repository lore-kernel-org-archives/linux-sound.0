Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408232;
	b=1YDuohBtBFMy2TXT8PIDCNUP8BYWoOKaNxm/PGS556MaAjQq1wDELjPaIVRmAzo+zLVB
	 gD5prI7P5bsG1Me63Wcwduqp6YFt/4r/uMo24C/qVmCKqfJqaHwzJnb4+SjxSO814sv9C
	 egdsfW7xs2oeVVibBDSwc1sU0NPQgsg2UTSUEM4TEWb+iK3ObQOw3JymXqQuBZcucEAFq
	 7GfZKyoW8duBBuyZKIyTYAmUJO7GP7TLSrhow6asP4TG7TU149bktwKfLgj9Nx0dj8FS6
	 bNsFhbi9+BMD+YPu6HYcKtBWDBx/cN2rh0WK/pKSZyUZWEPRKjkQzdWQrhyXs+bFUMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408232;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=o01sWxfbkjWYVxUxTC0JgtBYLtqOz7UssU1qdh9PkU8=;
	b=l/CLiFVvL0299UWZl1zwye0rkP/8K+/gSgOAjzKiO1vfY72rBqwtyBPsF1biewAwXd/P
	 t6c7iLpzTg2/SR4vsYa8QgzgT4xoI28Cdv6Xun/Gg8OU7ajY9qUoYb3goj+lwLo4Rlrjk
	 +qRSO3DxQn/f6Oa0FmBd9it+WoidHhYSjBnQXGmShxF0hVsSkosTaEXuy+0ShdQ/AaQg1
	 UEevyO+CheO7e1Tc+PdSdkWZEZEitM2HLXtBnWBYSRMtCf+nJ6JD6iB4pgo7xSEkOveEb
	 rL5NZM6vB78IbsqiHTWF755ZcRxBtNqX//a9c7fVRQSCVPuJr5mzxZpz1Pr3w+mkoxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FJj8Nyhb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WVFWlSCS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD4A5606A686
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 08:03:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD4A5606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FJj8Nyhb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WVFWlSCS
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7uhKJ2956229
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 08:03:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=o01sWxfbkjW
	YVxUxTC0JgtBYLtqOz7UssU1qdh9PkU8=; b=FJj8NyhbbLyCAJ3xFvyzkClb9He
	FW68fJjNQkz+MI3mNLdSbnjpbxN+1vCg9z3As2BVKfGbS/Ak64OJtRWWY8kPipkf
	cpLVfi/QiP4I5LGJ6s17l55wo5K8Kec5ZBvWek4AQ2mh+0KzR8qJiOrY/M2DPjrk
	ajAadV8ZEFxRhnnTiddGyvHQVXYm+7lT505C67L11yPLLZEXZcxK7fSIrhnwqWGD
	DyVDK467Jij9pzDJmOyWxGtkszNSAEIshLj3TSkPaFEiCcn8TocS9y87nf7C/tEs
	EnGR8mYuptIJFAHjWvcGodJQ0v7N/OcJreuLi14YW1FtluKQ3ken9fmIPTg==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs1bs4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 08:03:50 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f03d4c196aso1425682e0c.1
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 00:03:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408230; x=1798013030; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o01sWxfbkjWYVxUxTC0JgtBYLtqOz7UssU1qdh9PkU8=;
        b=WVFWlSCSe4vr+MWtu/zMlApHR9ZIy4R9LRRSwPjXB6YCm88SIuJlNrmNmqkZBL0j7g
         lqf29NXTNo2cn3FLrOckjQy0iCORAD/noBTu3n28wSnxRGb3sI/POsORsJZ9/pRHNKF5
         RSKh3t9+6B8bst69W9kNBEURMkJUzo5doN8mRvpWdjs/2VkZfE3rwBdps1vNjh6ctwL2
         rIZzPxnuEDLoe7NKwpZRoLXEB92DWwyAbaVHqLYzbY/PMrvj8MLGMB4s5X6lykpS4yFl
         doJGv8OtowVsYrh/ocsdqpEiREmo6Qmf2ew+//tkwnw22nVO1MLZUTmmoGWhemenOWJI
         fixA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408230; x=1798013030;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o01sWxfbkjWYVxUxTC0JgtBYLtqOz7UssU1qdh9PkU8=;
        b=kMxsghGpL908Bx3uTaBhG/UinUrypqsUTEX3BEfosoykjv+d//PARlBmp371fpFWeH
         5KeLJLKDw/Ai0MXcIrMLeKsb0NZSVNSU2Ll1WFfhJMyBZA3QIWS39U8j7QwBMb/gNpPA
         PWGW7wn12uPGTakyqWgDszfu4X3eUN7BEQFR7mTWgblo3riaE1w4VgrTIMFQjY4T3a0/
         RKDIPv8OK8hXuJfZczSqIO82q6IpixDxRUmtEijkGC8Ji306k0OzWQ1oMccEaFEuKnbu
         DnNQt2WE4FdnzU22Mo1bqTSkZr6KgkwFMMvxdshZJxBAsPMiNBUdVU5Ay4PE390dIUTP
         HDVA==
X-Forwarded-Encrypted: i=1; AL+hErFVQoZKI65AQ5gC9J5ztYrJU2YBls2MduVCEwBMzj37GOH5l809LBrfQUnIeBkmK/uQw0eKkYsutByOrw==@vger.kernel.org
X-Gm-Message-State: AB4q+uG0VcFTqdkC2J9pBvg061Cmg3mgd1zKJQNy+rTll5epYOcETUgy
	oD1hi+13RMclMkPIV48YKJLFeMGfrHXvwA5WTz8vFYBk1WeHAMQ07tmy/PbDHxsRfQTIpjRpro0
	RLO5ixZejD7KYtpgk+v+WLIPFLEcyjcaUhg09glgZFnGhx/LJuluG1U8OlUZLBAzVew==
X-Gm-Gg: AZFdTZfgdMGR9BdZFq6mJy5E9GF8U9GcjckedwUbRaInK5E3hRMKV4HujF7Afm1atKf
	aBSEFEypC2DS0h2ow87viA6DNyBwCGbUi1VKT/JIFCIL522dAjU7pvI5+lJsl2hUuHiihpEp8YC
	Ect8245Sz5hqH1WInZGe2B2CEvWtfU23Cc8NejK1nmfDK/EyCD5YJFD7M/AXrWODDPpz3E5MmeK
	c98DxmESr01LYnhuHVoeCLUSXHNQ4L0SHKJwt6yoi+64qJUj/E4N3ZuD1REbHEwBYpDjqsDwRi5
	mflu8CJnWJd9rPqrRKXXbcjDUkLIRhJz7MHTlSxZGeV3MOVRjg0u5NWKIuPmljwzPg1+mi2kSbq
	ods6R9/iQfNvrnb8f8nSRHJRpG0PjBiNL7LsimqZtXZ5/bXNF3esT1/yzqSFseCzwG7xpY0Fi/N
	s=
X-Received: by 2002:a05:6102:a50:b0:7db:30d6:df10 with SMTP id ada2fe7eead31-7dbd24427a8mr328246137.23.1797408229710;
        Wed, 16 Dec 2026 00:03:49 -0800 (PST)
X-Received: by 2002:a05:6102:a50:b0:7db:30d6:df10 with SMTP id ada2fe7eead31-7dbd24427a8mr328235137.23.1797408229216;
        Wed, 16 Dec 2026 00:03:49 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.03.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:03:48 -0800 (PST)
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
        Shuah Khan <skhan@linuxfoundation.org>, William <william@mantly.vip>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, alsa-devel@alsa-project.org,
        linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v6 04/25] ASoC: qcom: sdw: add per-direction stream runtimes for multi_direction links
Date: Wed, 16 Dec 2026 08:03:02 +0000
Message-ID: <20261216080323.19893-5-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b2245e6 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=2TSobB62UadS9aKJQWQA:9 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-ORIG-GUID: BX6f2RQ1JPPFAwBMiAAJuC01T6PAvxAP
X-Proofpoint-GUID: BX6f2RQ1JPPFAwBMiAAJuC01T6PAvxAP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX2slw9QHJCGjy
 da8sguudALfeKYDJPlxnad0+69UY5V/CkaJMEp/U2iBL/avtxP636k8Q3iRXnUCTDLnctVBrs9t
 JMhsvtE4CbtuXe8MF+47jA/UH8lIMU4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX0OLjAlyHhQVB
 Kp/CgrUYbFg6wofspFWCwcIAsGXWFI9zpI0ZCtxYE3FEv8Dg5jUjw993yPHxavuv+wAGou3/IGI
 ResrIJ2t6M9XkDkNCgAWYgxbzkihqZvKrFxcIaDI394GyiXiLyik9p49jhY6Na+6PrPa0R9mSsi
 tf9wxpKJ4VYueXfay66bQBwJMkNdYUp9VGITQCjOCPSntNs0d3RcFpChZjqAeEY7p/PhGLcGtik
 3mToGvkwkBlC2ysg2SZ3YwQsVEHII7/fMwWAaZWC4qmwOF5RJTIXMs6IqZBonarnNWoOm/x4O5M
 bjh9p+MaE2Lj+8G4lYq7MZHFcxzbIBoLs68NL6BPjxKFToF5c2ZQZX9RG4l0/I+d+1sB8jQcidM
 is09iGvs1RzBPpXu/81I7D5ayb3UWPSMG9IfWqONGdBDTpsLZtt1tAQ9tWgMnXzksHvph431NVo
 v2+w6sy0oSrcjWFfIuA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031

A SoundWire BE link that sets multi_direction_codecs carries codec DAIs
of both directions on the same cpu DAI, and each direction needs its own
sdw_stream_runtime.

Introduce qcom_snd_sdw_setup_dir() and qcom_snd_sdw_prepare_dir() and
call them for both directions when multi_direction_codecs is set. The
first in-tree user is the x1e80100 WSA Playback BE link (added in a
later patch).

On every SDW link the stream is now named <cpu-dai>-Playback or
<cpu-dai>-Capture so debug output stays unambiguous when two runtimes
coexist; qcom_snd_sdw_alloc_stream() does the kasprintf() and
qcom_snd_sdw_release_stream() frees it alongside sdw_release_stream().

Also skip codec DAIs that are not valid for the current direction when
walking set_stream() and set_channel_map(); previously both were called
on every codec DAI regardless of direction. Codec drivers that lacked
set_stream support quietly returned -ENOTSUPP, so this is behaviour
cleanup, not a fix.

qcom_snd_sdw_get_stream() no longer has any in-tree callers and is
dropped. Lookups now go through qcom_snd_sdw_find_dir_stream(), which
filters by direction.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/sdw.c | 272 ++++++++++++++++++++++++++++++++-----------
 sound/soc/qcom/sdw.h |   1 -
 2 files changed, 203 insertions(+), 70 deletions(-)

diff --git a/sound/soc/qcom/sdw.c b/sound/soc/qcom/sdw.c
index b071d2a79788..c070e158c2ea 100644
--- a/sound/soc/qcom/sdw.c
+++ b/sound/soc/qcom/sdw.c
@@ -5,10 +5,56 @@
 #include <dt-bindings/sound/qcom,lpass.h>
 #include <dt-bindings/sound/qcom,q6afe.h>
 #include <linux/module.h>
+#include <linux/slab.h>
 #include <sound/soc.h>
 #include "common.h"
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
+qcom_snd_sdw_find_dir_stream(struct snd_soc_pcm_runtime *rtd, int dir)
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
 static bool qcom_snd_is_sdw_dai(struct snd_soc_pcm_runtime *rtd)
 {
 	int id = snd_soc_rtd_to_cpu(rtd, 0)->id;
@@ -53,102 +99,165 @@ static bool qcom_snd_is_sdw_dai(struct snd_soc_pcm_runtime *rtd)
 	}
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
+	bool used = false, any_accepted = false;
 	int ret, i, j;
 
-	if (!qcom_snd_is_sdw_dai(rtd))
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
+		any_accepted = true;
 
 		ret = snd_soc_dai_get_channel_map(codec_dai, &tx_ch_cnt, tx_ch,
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
+	/* No codec DAI stored the stream; nothing to track via get_stream(). */
+	if (!any_accepted) {
+		qcom_snd_sdw_release_stream(sruntime);
+		return 0;
+	}
+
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
+ * Allocate a sdw_stream_runtime for the substream direction and set it on
+ * each codec DAI that is valid for that direction. On a dai_link that sets
+ * multi_direction_codecs a second stream is also allocated for the opposite
+ * direction.
+ *
+ * Pair with qcom_snd_sdw_shutdown(), which releases both runtimes along with
+ * their allocated names.
+ *
+ * Return: 0 or errno
+ */
+int qcom_snd_sdw_startup(struct snd_pcm_substream *substream)
 {
 	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
-	struct sdw_stream_runtime *sruntime;
 	int ret;
 
-
 	if (!qcom_snd_is_sdw_dai(rtd))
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
+			sr = qcom_snd_sdw_find_dir_stream(rtd, substream->stream);
+			qcom_snd_sdw_release_stream(sr);
+			return ret;
+		}
+	}
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(qcom_snd_sdw_startup);
+
+static bool qcom_snd_sdw_stream_preparable(struct sdw_stream_runtime *sr)
+{
+	return sr && (sr->state == SDW_STREAM_CONFIGURED ||
+		      sr->state == SDW_STREAM_DEPREPARED ||
+		      sr->state == SDW_STREAM_DISABLED);
+}
+
+/* Prepare+enable the SDW stream for one direction. */
+static int qcom_snd_sdw_prepare_dir(struct snd_soc_pcm_runtime *rtd, int dir)
+{
+	struct sdw_stream_runtime *sruntime;
+	int ret;
+
+	sruntime = qcom_snd_sdw_find_dir_stream(rtd, dir);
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
+	int ret;
+
+	if (!qcom_snd_is_sdw_dai(rtd))
+		return 0;
+
+	if (*stream_prepared)
+		return 0;
+
 	/**
 	 * NOTE: there is a strict hw requirement about the ordering of port
 	 * enables and actual WSA881x PA enable. PA enable should only happen
@@ -156,60 +265,85 @@ int qcom_snd_sdw_prepare(struct snd_pcm_substream *substream,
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
+			qcom_snd_sdw_find_dir_stream(rtd, substream->stream ^ 1);
+
+		/*
+		 * Only prepare the opposite direction when it is in a state
+		 * that sdw_prepare_stream() accepts. ALLOCATED means no slave
+		 * ever attached (e.g. VI feedback off); RELEASED can happen
+		 * after a prior hw_free removed the last master.
+		 */
+		if (qcom_snd_sdw_stream_preparable(sr_opp)) {
+			ret = qcom_snd_sdw_prepare_dir(rtd,
+						       substream->stream ^ 1);
+			if (ret) {
+				struct sdw_stream_runtime *sr =
+					qcom_snd_sdw_find_dir_stream(rtd, substream->stream);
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
 
-struct sdw_stream_runtime *qcom_snd_sdw_get_stream(struct snd_pcm_substream *substream)
+void qcom_snd_sdw_shutdown(struct snd_pcm_substream *substream)
 {
 	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
-	struct snd_soc_dai *codec_dai;
-	struct sdw_stream_runtime *sruntime;
-	int i;
 
 	if (!qcom_snd_is_sdw_dai(rtd))
-		return NULL;
+		return;
 
-	for_each_rtd_codec_dais(rtd, i, codec_dai) {
-		sruntime = snd_soc_dai_get_stream(codec_dai, substream->stream);
-		if (sruntime != ERR_PTR(-ENOTSUPP))
-			return sruntime;
-	}
-	return NULL;
-}
-EXPORT_SYMBOL_GPL(qcom_snd_sdw_get_stream);
+	qcom_snd_sdw_release_stream(qcom_snd_sdw_find_dir_stream(rtd, substream->stream));
 
-void qcom_snd_sdw_shutdown(struct snd_pcm_substream *substream)
-{
-	struct sdw_stream_runtime *sruntime = qcom_snd_sdw_get_stream(substream);
+	if (rtd->dai_link->multi_direction_codecs) {
+		struct sdw_stream_runtime *sr;
 
-	sdw_release_stream(sruntime);
+		sr = qcom_snd_sdw_find_dir_stream(rtd, substream->stream ^ 1);
+		qcom_snd_sdw_release_stream(sr);
+	}
 }
 EXPORT_SYMBOL_GPL(qcom_snd_sdw_shutdown);
 
 int qcom_snd_sdw_hw_free(struct snd_pcm_substream *substream, bool *stream_prepared)
 {
 	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
-	struct sdw_stream_runtime *sruntime;
+	struct sdw_stream_runtime *sr;
 
 	if (!qcom_snd_is_sdw_dai(rtd))
 		return 0;
 
-	sruntime = qcom_snd_sdw_get_stream(substream);
-	if (sruntime && *stream_prepared) {
-		sdw_disable_stream(sruntime);
-		sdw_deprepare_stream(sruntime);
-		*stream_prepared = false;
+	if (!*stream_prepared)
+		return 0;
+
+	sr = qcom_snd_sdw_find_dir_stream(rtd, substream->stream);
+	if (sr) {
+		sdw_disable_stream(sr);
+		sdw_deprepare_stream(sr);
+	}
+
+	if (rtd->dai_link->multi_direction_codecs) {
+		sr = qcom_snd_sdw_find_dir_stream(rtd, substream->stream ^ 1);
+		if (sr && sr->state != SDW_STREAM_ALLOCATED &&
+		    sr->state != SDW_STREAM_RELEASED) {
+			sdw_disable_stream(sr);
+			sdw_deprepare_stream(sr);
+		}
 	}
 
+	*stream_prepared = false;
 	return 0;
 }
 EXPORT_SYMBOL_GPL(qcom_snd_sdw_hw_free);
diff --git a/sound/soc/qcom/sdw.h b/sound/soc/qcom/sdw.h
index 061a63f1ac52..4a65f32b509e 100644
--- a/sound/soc/qcom/sdw.h
+++ b/sound/soc/qcom/sdw.h
@@ -10,7 +10,6 @@ int qcom_snd_sdw_startup(struct snd_pcm_substream *substream);
 void qcom_snd_sdw_shutdown(struct snd_pcm_substream *substream);
 int qcom_snd_sdw_prepare(struct snd_pcm_substream *substream,
 			 bool *stream_prepared);
-struct sdw_stream_runtime *qcom_snd_sdw_get_stream(struct snd_pcm_substream *stream);
 int qcom_snd_sdw_hw_free(struct snd_pcm_substream *substream,
 			 bool *stream_prepared);
 #endif
-- 
2.53.0

