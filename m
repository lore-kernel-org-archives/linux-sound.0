Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383895;
	b=dWg7stzq3Dsuwl2ylujd7THQO8YoRW/gcJ5jkI0igSFZSCJ5JqLJMpxk2mnt8sI6lWcN
	 +J+ADJGdVdWWxdgNvNQp/a1huOT71YAa9VthciQdhnps/35Mc27kT4yCnZdHtHju5yWu7
	 BA9qQSN1i+sFH4lBCDU30qQKAgU/b7/ni//fQl28X3axAwM6HZyDwFWOMeuV4OfeIhc8E
	 eCfEQ76cHLo0x3ThHgYnANIqxZ33D4en9w5vKtgs321+SnZpm8vglIkrjU9EKZ7vNnQA3
	 +CuY3kjE2/VyPkzKLl14duGet9FyPqZUyy62sAd0dHbX/gFnO+8C6suOrQQfTn5uEpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383895;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VGMpmYFw4UfnxcucMFcKMjnTRYxX2/t+/qg0TbI8UdM=;
	b=V03uyOkVRRJqMBKDZrXMiOgO3mMDWjFbayjnjhkWFpB56OB84mDV+7F/UTtyIsGggXMo
	 WlKcgo5HX51xX1u9BuJDu27Lk7RF3nm+upb8X4JWu+SFO8CrA0rkCu6lR2hpPnvol/Czq
	 QZhBbHBDyYWHGmqKD8jjhaBZjQNdgnYMCnqHhYOQVag1gp/MM5xEiuuf2YR4O3xt4v6Ak
	 LLmyIJmJ3q/gAwFwF8IyZrxrMmI9jolv2THTKCGGLnXt+AmZ2iBM+T49iW0PwgERHAgDr
	 FmbfAguVDPHm9pZRV97HRo5c1yxoHtw8s8RCLOydxj2fJz3L2hifmGQ6XYefCIjQxiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HkIecbhU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DSiSHkPJ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CB5F606A32D
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 11:31:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CB5F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HkIecbhU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DSiSHkPJ
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BIcLJ2471555
	for <linux-sound@vger.kernel.org>; Fri, 4 Dec 2026 11:31:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=VGMpmYFw4Uf
	nxcucMFcKMjnTRYxX2/t+/qg0TbI8UdM=; b=HkIecbhU9PkdZO8fqHq/elOcAqS
	pcViDkfu10QdRkRhyEKtZVPYqUuCq4s9UH/Hsv0VzO8V/uPmqE9lo6uEiNyVLOd6
	XHniRxuv/j3m63pr6Y3OnigRgzO3vdYla4lOPkW/Ch2tdeR24+BqDhLmVCJqaDcr
	s8ZHiwUybKJb/DV9HhJVYDdWSNHWR3dapWrG2z4rolkJosPbGKFwm2H5zMKDocQ+
	e0e5vOJ6q8dfCntwT+7t1V6fieCvVXCx3JHefHdrhiskhADOsOaj11ATC2vCoc9D
	TKOIXiT+KPU1L5Nnn5m1IBpM3Bh29IiueKSmbJ3fhUNy36YAio+npXZXQhg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7xs46p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 11:31:34 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94a7d3639e1so92442085a.2
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 03:31:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383893; x=1796988693; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VGMpmYFw4UfnxcucMFcKMjnTRYxX2/t+/qg0TbI8UdM=;
        b=DSiSHkPJVNXWOsug3LqDmvxDFj+Eeb1Be5bLYZxYPaIKLOvDECQFUgVlPVnEjpc8qx
         ItXqjnG7PGx8BJqSh70qtsa8hFbbqW7xYW1DW37V+k2vcSrJf6ayzTSI3dXaZiqpMdDh
         M4bhBQfhx9H532tnfuJ6Yq9qn7PmYDdoPl6p+smE6vektlZiqKEny8dSPUmTuYtLzeAt
         lCK3SCGIC4v9RLa1RP1iW5jPMcmWHPBfO5gC0b0a0cP4YULhrFamgtM5hyRg0F134gYg
         +5oW6m6/K95N4wFqNXf47zNku1qqES5Wc4OTZvI4osoPiVI3y444eKgQEF6C/AqY3e4W
         qQeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383893; x=1796988693;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VGMpmYFw4UfnxcucMFcKMjnTRYxX2/t+/qg0TbI8UdM=;
        b=AWEnWxR49iODYMdC7hEgKi3/uv0S+7SFhk7VdhHqWTWEBtTjWGZZyYQ4OKZx7f5yFp
         fMp1eFa+yzbb0smnLMDP9N4UD5ihUn7ivZaD87lazx19Akp/Ea+OH02FOKAHqq3AwgiA
         hLj25Q8uR6QaDU9GpSJEKoaNB5tRRecU2WLeFMNsNwmUK/Cp9iEJ4QhhrBwjOhH9nK37
         EakfRXXJiX4+1cr2svvfB9XuKqBf3s0LA3vOuX0EI9W4srjx4I3wNIdAJ8KqSO1SJ3AS
         Q7tpIG2D1vaFOslnZJJPLdUfGPUTLBkg2qTCgZE/+Wh9K3TU9Qwmh5QdoO96FM6qihll
         gGDw==
X-Forwarded-Encrypted: i=1; AL+hErHfwBWbaZRmD8bBIKnMVGMlYdxC4ZiHNU+Qmn/7XCkoIpHNO+E4WPKnVWgPqhTQL3JWj1ciC2p80o3B+w==@vger.kernel.org
X-Gm-Message-State: APuU4Z9WnhS0d22IzbUZxOzTvjow6oeI6eEFWonIAaT3ZmJ6KlgLiLlW
	L2hwpkqKzgIuFJWhi2XNQhqBOLP6s0kG74d5glxsQG9vWb08ftz/sQLfumFKF3MKD33f5WIQz5P
	fub3AKfstC9tRG/Y2vZ6QmSh4UUCGkw2wtLZNqKnI2mdZWvdxrcUhtHpbgqHBRMp4MQ==
X-Gm-Gg: AZFdTZfLLGNE8aYs5kZPQp1iedDHQYn57Qiy6kwALhMFvXjBO4JQRV/+nrW8xZLxACv
	k3CCuOPmnjNL/7tl2U1FcPzNE7KQm2BwetJDVdFfWPnWRvb6xFZ4Ct1YtjZVjw/GNl1kJcncKtN
	3oWRdkQLfd6VS3L4RtsxFwgaYMO6kp/nLCpvs/E7NU6oIKQkETege1XErSxziLhUp8M3tm9cFkl
	+Fhy9xnZ5GdcWlid2r48khtO0LhITXmTHbL9HAOA2MPRG3+2LHyGaQYX68Vp8+6I1HTerrOi9GQ
	03vgVPYMO3cU6RV0Jr/GMY9z1z9Y1gn0HUyCmU0kL6O0F44QlysVM3ESwQhtvdShxmYgntS1Unz
	EbUvICvqLCo2bYpkQhEoRGP4vADDXwKzch3/yJlpjVKCZ3j0tTxdwp6a+CRlZMkjK
X-Received: by 2002:a05:620a:4606:b0:949:a254:706a with SMTP id af79cd13be357-94a827d7337mr269379685a.14.1796383893245;
        Fri, 04 Dec 2026 03:31:33 -0800 (PST)
X-Received: by 2002:a05:620a:4606:b0:949:a254:706a with SMTP id af79cd13be357-94a827d7337mr269372985a.14.1796383892623;
        Fri, 04 Dec 2026 03:31:32 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:31 -0800 (PST)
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
        Srinivas Kandagatla <srinivas.kandagatla@linaro.org>
Subject: [PATCH v5 07/24] ASoC: codecs: wsa883x: add VI sense capture DAI
Date: Fri,  4 Dec 2026 11:30:43 +0000
Message-ID: <20261204113101.1141644-8-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Jv1kP84C c=1 sm=1 tr=0 ts=6b12a496 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=KKAkSRfTAAAA:8 a=oWCxSNl6vTUgLWVSTv0A:9 a=NFOGd7dJGGMPyQGDc5-O:22
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: _lRNG_Cw8kMQWBnU4bowDflLeJd-E3cZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX+bCuGAGOebz/
 76YJlpI7XNJTfn5O2N18XidZVUqC2KxQWtK8XQqIULMKR7PaMTp/LyuDAfiQhs0a4w8JUYAUaEv
 mrEVMyegt/opZg55XzFxed8gfmg62ICd/dnryAUSE39ZUmE+9+dtecjkQ6Z/bpW9sACy2WhPrBh
 ERtLxbnHityqi5SEkGeooRQo5zohoCJhXKV1ir2AC3YkRExv5ePdGv1BJITVyPxqTISE9UyxulA
 vNUEHBmXDTVQlvnNZmmHf4r52ZtD/jpZ28lAaCLKAShDYQ+4G4mcz8lqCjY0f7plxnQrLLcc32h
 P6ueS1hOUg+hmdF/BOELfOcDZFCnO5YT/cCVHDMJHjvewyLd7o3HlektGgxTfWjqRiYT2m1Z+bx
 q8v2P94EaMEx6IyvNSjxPslfeeIfcaT1gO/vvjNCw4aH7Wv6B6XvRgHVSS4hC/hSC6u3TERXAyy
 bDQFjw7YmRC5R6QvAeg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX5F8f4gy4WqnM
 KHun6sXYag0MfWPT+SOPXX4YCbt6UIiLFIlqJaEGvXxzTQaF70NPBmyhor/8M+9d2itXzXKnHNN
 LiFbgc8mglvy6A4Yp/733refGDwgC4Y=
X-Proofpoint-GUID: _lRNG_Cw8kMQWBnU4bowDflLeJd-E3cZ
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

The speaker's VISENSE port carries the voltage and current sense data
the ADSP speaker protection VI module needs, but it was described as
a sink port alongside the playback ports and had no DAI, so nothing
could capture from it.

Move VISENSE into the source port mask with its own dpn property,
give it a capture DAI with its own ops and stream runtime, and skip
it when wsa883x_hw_params() builds the playback port list so the two
streams are configured independently.

Each VISENSE frame word carries the voltage sense in its low half
and the current sense in its high half, so this is a two channel
port; a single channel mask would deliver only half the pair to the
DSP. Matches what Qualcomm's own driver uses for both wsa883x and
wsa884x.

Also install a bus_config handler that programs SCP_HOST_CLK_DIV2 on
the next-bank slot: wsa883x needs this to agree with the controller
on the bus clock divider once a VI stream is enabled.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@linaro.org>
---
 sound/soc/codecs/wsa883x.c | 77 +++++++++++++++++++++++++++++++++++---
 1 file changed, 71 insertions(+), 6 deletions(-)

diff --git a/sound/soc/codecs/wsa883x.c b/sound/soc/codecs/wsa883x.c
index 64391d654a08..6de669288d6a 100644
--- a/sound/soc/codecs/wsa883x.c
+++ b/sound/soc/codecs/wsa883x.c
@@ -437,6 +437,8 @@
 #define WSA883X_VERSION_1_0 0
 #define WSA883X_VERSION_1_1 1
 
+#define SWRS_SCP_HOST_CLK_DIV2_CTL_BANK(m)	(0xE0 + 0x10 * (m))
+
 #define WSA883X_MAX_SWR_PORTS   4
 #define WSA883X_RATES (SNDRV_PCM_RATE_8000 | SNDRV_PCM_RATE_16000 |\
 			SNDRV_PCM_RATE_32000 | SNDRV_PCM_RATE_48000 |\
@@ -468,8 +470,11 @@ struct wsa883x_priv {
 	struct regulator *vdd;
 	struct sdw_slave *slave;
 	struct sdw_stream_config sconfig;
+	struct sdw_stream_config vi_sconfig;
 	struct sdw_stream_runtime *sruntime;
+	struct sdw_stream_runtime *vi_sruntime;
 	struct sdw_port_config port_config[WSA883X_MAX_SWR_PORTS];
+	struct sdw_port_config vi_port_config;
 	struct gpio_desc *sd_n;
 	struct reset_control *sd_reset;
 	bool port_prepared[WSA883X_MAX_SWR_PORTS];
@@ -522,7 +527,7 @@ enum {
 static const struct soc_enum wsa_dev_mode_enum =
 	SOC_ENUM_SINGLE_EXT(ARRAY_SIZE(wsa_dev_mode_text), wsa_dev_mode_text);
 
-/* 4 ports */
+/* 3 sink ports, VISENSE is a source port */
 static struct sdw_dpn_prop wsa_sink_dpn_prop[WSA883X_MAX_SWR_PORTS] = {
 	[WSA883X_PORT_DAC] = {
 		.num = WSA883X_PORT_DAC + 1,
@@ -548,14 +553,17 @@ static struct sdw_dpn_prop wsa_sink_dpn_prop[WSA883X_MAX_SWR_PORTS] = {
 		.simple_ch_prep_sm = true,
 		.read_only_wordlength = true,
 	},
-	[WSA883X_PORT_VISENSE] = {
+};
+
+static struct sdw_dpn_prop wsa_src_dpn_prop[] = {
+	{
 		.num = WSA883X_PORT_VISENSE + 1,
 		.type = SDW_DPN_SIMPLE,
 		.min_ch = 1,
 		.max_ch = 2,
 		.simple_ch_prep_sm = true,
 		.read_only_wordlength = true,
-	}
+	},
 };
 
 static const struct sdw_port_config wsa883x_pconfig[WSA883X_MAX_SWR_PORTS] = {
@@ -1125,8 +1133,16 @@ static int wsa883x_port_prep(struct sdw_slave *slave,
 	return 0;
 }
 
+static int wsa883x_bus_config(struct sdw_slave *slave,
+			      struct sdw_bus_params *params)
+{
+	sdw_write(slave, SWRS_SCP_HOST_CLK_DIV2_CTL_BANK(params->next_bank), 0x01);
+	return 0;
+}
+
 static const struct sdw_slave_ops wsa883x_slave_ops = {
 	.update_status = wsa883x_update_status,
+	.bus_config = wsa883x_bus_config,
 	.port_prep = wsa883x_port_prep,
 };
 
@@ -1335,6 +1351,25 @@ static const struct snd_soc_component_driver wsa883x_component_drv = {
 	.num_dapm_routes = ARRAY_SIZE(wsa883x_audio_map),
 };
 
+static int wsa883x_vi_hw_params(struct snd_pcm_substream *substream,
+				struct snd_pcm_hw_params *params,
+				struct snd_soc_dai *dai)
+{
+	struct wsa883x_priv *wsa883x = dev_get_drvdata(dai->dev);
+
+	wsa883x->vi_port_config = wsa883x_pconfig[WSA883X_PORT_VISENSE];
+	wsa883x->vi_sconfig.frame_rate = params_rate(params);
+	/* VISENSE carries the V and I sense pair */
+	wsa883x->vi_sconfig.ch_count = 2;
+	wsa883x->vi_sconfig.bps = 1;
+	wsa883x->vi_sconfig.type = SDW_STREAM_PDM;
+	wsa883x->vi_sconfig.direction = SDW_DATA_DIR_TX;
+
+	return sdw_stream_add_slave(wsa883x->slave, &wsa883x->vi_sconfig,
+				    &wsa883x->vi_port_config, 1,
+				    wsa883x->vi_sruntime);
+}
+
 static int wsa883x_hw_params(struct snd_pcm_substream *substream,
 			     struct snd_pcm_hw_params *params,
 			     struct snd_soc_dai *dai)
@@ -1344,6 +1379,9 @@ static int wsa883x_hw_params(struct snd_pcm_substream *substream,
 
 	wsa883x->active_ports = 0;
 	for (i = 0; i < WSA883X_MAX_SWR_PORTS; i++) {
+		/* VISENSE is driven by the separate VI capture DAI */
+		if (i == WSA883X_PORT_VISENSE)
+			continue;
 		if (!wsa883x->port_enable[i])
 			continue;
 
@@ -1363,7 +1401,10 @@ static int wsa883x_hw_free(struct snd_pcm_substream *substream,
 {
 	struct wsa883x_priv *wsa883x = dev_get_drvdata(dai->dev);
 
-	sdw_stream_remove_slave(wsa883x->slave, wsa883x->sruntime);
+	if (substream->stream == SNDRV_PCM_STREAM_CAPTURE)
+		sdw_stream_remove_slave(wsa883x->slave, wsa883x->vi_sruntime);
+	else
+		sdw_stream_remove_slave(wsa883x->slave, wsa883x->sruntime);
 
 	return 0;
 }
@@ -1373,7 +1414,10 @@ static int wsa883x_set_sdw_stream(struct snd_soc_dai *dai,
 {
 	struct wsa883x_priv *wsa883x = dev_get_drvdata(dai->dev);
 
-	wsa883x->sruntime = stream;
+	if (direction == SNDRV_PCM_STREAM_CAPTURE)
+		wsa883x->vi_sruntime = stream;
+	else
+		wsa883x->sruntime = stream;
 
 	return 0;
 }
@@ -1401,6 +1445,12 @@ static int wsa883x_digital_mute(struct snd_soc_dai *dai, int mute, int stream)
 	return 0;
 }
 
+static const struct snd_soc_dai_ops wsa883x_vi_dai_ops = {
+	.hw_params = wsa883x_vi_hw_params,
+	.hw_free = wsa883x_hw_free,
+	.set_stream = wsa883x_set_sdw_stream,
+};
+
 static const struct snd_soc_dai_ops wsa883x_dai_ops = {
 	.hw_params = wsa883x_hw_params,
 	.hw_free = wsa883x_hw_free,
@@ -1423,6 +1473,19 @@ static struct snd_soc_dai_driver wsa883x_dais[] = {
 		},
 		.ops = &wsa883x_dai_ops,
 	},
+	{
+		.name = "VI",
+		.capture = {
+			.stream_name = "VI Capture",
+			.rates = WSA883X_RATES | WSA883X_FRAC_RATES,
+			.formats = WSA883X_FORMATS,
+			.rate_min = 8000,
+			.rate_max = 352800,
+			.channels_min = 1,
+			.channels_max = 2,
+		},
+		.ops = &wsa883x_vi_dai_ops,
+	},
 };
 
 static int wsa883x_get_temp(struct wsa883x_priv *wsa883x, long *temp)
@@ -1636,9 +1699,11 @@ static int wsa883x_probe(struct sdw_slave *pdev,
 					WSA883X_MAX_SWR_PORTS))
 		dev_dbg(dev, "Static Port mapping not specified\n");
 
-	pdev->prop.sink_ports = GENMASK(WSA883X_MAX_SWR_PORTS - 1, 0);
+	pdev->prop.sink_ports = GENMASK(WSA883X_PORT_BOOST, 0);
+	pdev->prop.source_ports = BIT(WSA883X_PORT_VISENSE);
 	pdev->prop.simple_clk_stop_capable = true;
 	pdev->prop.sink_dpn_prop = wsa_sink_dpn_prop;
+	pdev->prop.src_dpn_prop = wsa_src_dpn_prop;
 	pdev->prop.scp_int1_mask = SDW_SCP_INT1_BUS_CLASH | SDW_SCP_INT1_PARITY;
 
 	wsa883x_reset_deassert(wsa883x);
-- 
2.53.0

