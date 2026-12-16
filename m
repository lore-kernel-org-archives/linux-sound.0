Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408248;
	b=ILJMOS/xNdsJ/dzpZDB3DY+v6QQsuN/M1N5DK4zDARrmowqKQlSQSUHrt2yEM2yEqxIM
	 hRUNqQUyirwcNj8B6G09DG8zWtQcnho8xbr82Z0cI9oYgHVbz7EBx4KlyNF/S8PZtUPer
	 5KDQF1G3XZtryIprfn/VVTPiuGmLBSDNcXtoYd/1nSa9f5syCWBrctt81xq0LiJLaPC3c
	 bPT90ppcUBdTin5+Ss0vKJkEHgV275IIqHUccr2VGvwgk5OygkGE8qiCPxtsgzeePTGMe
	 sf97tAxKdCI4uhAQpAl39HViJkZXVoy3HqShXMor+4g52PSRZSHHFCgVno3+BlyXuPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408248;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6fDpFQWLZybYvkq6/BD8DIcWgn36TlLb9xBcD6ezUKQ=;
	b=pPiCC8h8G9LnNfjfDga0AOhcKHVk0n9EMBM5CfxRMWzkLiEpQDS046atdcZZwOorqk7S
	 OsqlwIR8d9Ca1O2kslVJ99q0sJ4Ax4znilWaG+2kgZjvlCFIFVJAmFwWW6Ul22hTf70tz
	 qvtbf/Zeo/8wmJWv1UdOXM5cWt580JA1l4cpcCNqICxAr1EEW3XLw9Wclh/9oilevJpuf
	 2+RxvbpPYaS6SaDdY8I9qkqh92Pu1Cf1px2Ghr8jBznwcExu0tDYo2dlzUikJzzxuOvk6
	 c/s+RaRfMUzZWk+PgJzZCx3te7Ewex4aiA9e6c7GPGRin+mtmZRL5+HQ7qYA1JJD6GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DGed2UBH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PJj36njf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C89CD60A2616
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 08:04:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C89CD60A2616
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DGed2UBH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PJj36njf
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7U93R088314
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 08:04:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=6fDpFQWLZyb
	Yvkq6/BD8DIcWgn36TlLb9xBcD6ezUKQ=; b=DGed2UBHkZt/OOoJLS+vyJrvHO8
	p8IrmtnG9bhbc/xkaUpcXkQz/1EvWQPSHW+O4OMQ+WV76pEzTpvI/RKSQeyIFho5
	L0hMu5AI8VcjPFzf3MUhdJUC6pvM7lOYkr7LJzJPSFKDZXoBMeCDFAtCkLFfvlOz
	WtXm3HKXHdGiT78LHM6pZVNV9z0mZ2iSfEXDuTYRcmJjyouUzE/Vm6nYSQL1jvAm
	XPZS1imUGAtkhk+txBPJpLrXLB/5/jWd3WGvmYskUiUjWu3729OX+wPRcnWMY1kz
	3YXwKY1VMbZ3xwsrcAWEmtoE6ISdmpqj+FhmA8ArL2gJQAHJHlaskwebrgw==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbqvjjhc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 08:04:06 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-9905fc56b60so1037409241.1
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 00:04:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408246; x=1798013046; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6fDpFQWLZybYvkq6/BD8DIcWgn36TlLb9xBcD6ezUKQ=;
        b=PJj36njfbjXR4ZrJVjoKb9Zm6Wjj3n+r5J48JZowCKGBZ073FaRlkuXiRSroorFP6U
         dQstb93/tycWFH6cH7se4ZE6oxKLZ4ivIaXJQ+ENVWs+7jLqarMXpawmBHC5sbtyLaYE
         fSVKhOrIqc4SO/t2iaGW4WrL1yt7hOx02uhhHaMU9AiB4wXN0xX1purdmzijxM4iiUiD
         Nsv8r+uEKT0gye9L1B2wKGYyt77Zhf57DRThJOk/NRhTzexHTUDnKE9uhBqbMsjxx2YB
         jrcWX/9DmasVsR/o6cdXlpbox9/zcZsrfcUZUq9ziCOOVaFGqPuTvUim2fhDn2yHNd8u
         dl7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408246; x=1798013046;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6fDpFQWLZybYvkq6/BD8DIcWgn36TlLb9xBcD6ezUKQ=;
        b=wmgLRVB9yH/UfDtmTJRKKRwY4218Uhq5voK/IWkrZ1oFJQdzFVNg4B1w8+IFzuIAPy
         L/6ApqCcZR8FVGZi+8sBuE+/QiD/x/zXEmKCkcl9QOb+Sfjppgqg7+s8HPD3+kTfbngL
         PfNVVEbUPvrJKCyvaAU9u19f12kbdSxItu770xo6La+I6Me1BAzocCigSWslhXg18z0o
         iP6zGyy+I7szjSQD8j2jvCm9f2/TvEO4oGEQLOce6bQsMx+PKG3i6cMoLhZUhoq33RQ2
         ERjeGYWxPt0l4yU7sLqe2qZh9N81hf4gTXIv2lyS2SIlGPuNsIAl7yiVGX51evOO1U2b
         m+qA==
X-Forwarded-Encrypted: i=1; AL+hErFOFfundj/+7vdIZnhnubqcrVs7ZXBBhKAhxbfq7TSvA9x54cmrU5bxZ78YsSMcuHi/D6EK0/mgasV6lQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGS+4F2UYtGCVsDXiLmMXmVQgeN8WIPetn8o/F2jrX7erjvWF+s
	CBx4W7Pypsm2ddKdLi0ZGEO2XN4Y7SxdBSasBYs+8gchu3BndvJCA4nAnUt+LUxbHVtrqsHqCko
	S32TIqNQuHfX/L5h1Aw8xT4fK4S2Qei8OVFmJCjM94hLGBKtolxE5x1/J4dukwDnKjw==
X-Gm-Gg: AZFdTZeoE8UP6r28Z+Cxi49yFGazccVQjF3oxe7UPAng9LhZ/ENhAi1hQwduDvkGClL
	F0HVo0EBc/ddmb7GL7bNWV60QM4X/A2/ZLeMosKBAoFo/T3VPa0K4pQzIBW18jeAC6koLp2AJ9k
	oeqydJWaXwW16ZlFwKi1ijflfHGmCTWiswPDc9ApByFNmQ3Ws0CL1Rl4hfYRl8uOFr8NIszlcBt
	RmNm2rFph5dqJNmLpQJ/siig0/jiIyHSuJSstvBAfaNc6b52+0EP/DG7t7Rd9rfkcHONU+sRfVi
	NSKEijjf1ieZjWM8ectjfzl5DgzqqfL6fZynXkaJCx1f+yPFW3CvyfcIoG46ilYAX2s1YA9lwZm
	sVry6SepSPIbS3bLFAn9G+p7zDRJmFEOZj9HezgB028kSCcaR6aBE6FF1yWvreuxi81na7fE8cE
	E=
X-Received: by 2002:a05:6102:441f:b0:7cb:cfcf:3d01 with SMTP id ada2fe7eead31-7dbd2486cc8mr322899137.33.1797408246105;
        Wed, 16 Dec 2026 00:04:06 -0800 (PST)
X-Received: by 2002:a05:6102:441f:b0:7cb:cfcf:3d01 with SMTP id ada2fe7eead31-7dbd2486cc8mr322872137.33.1797408245555;
        Wed, 16 Dec 2026 00:04:05 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.04.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:04:04 -0800 (PST)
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
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v6 15/25] ASoC: qcom: audioreach: send cached R0/T0 to the VI module in normal mode
Date: Wed, 16 Dec 2026 08:03:13 +0000
Message-ID: <20261216080323.19893-16-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfXwCIblrzJTj9n
 JlkoGKjkm7XgCZagWy54F4hHKO9fTz1OVswfDekhwEjrNXOanoymqR2EZgl3H3PPbn+Bz8WlY2z
 pXzQdhxiUEE2JLu26aOg3gkGnsMdR2s=
X-Authority-Analysis: v=2.4 cv=bb3+w+PB c=1 sm=1 tr=0 ts=6b2245f6 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=DQPIJUV9FfOCZasrw2UA:9 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-ORIG-GUID: SBrkdzNxc84KY-BWAGJQ4x3st1XXr8Ig
X-Proofpoint-GUID: SBrkdzNxc84KY-BWAGJQ4x3st1XXr8Ig
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfXyyy7rzQtef2f
 KllrI/w3HLuWXa00e/xcv9kP9S/w4n3DewhPJtLYobKgtdOXkNQuKeE6Htl8dt8HuiYYMRcgAAU
 aaMC/USGocBGcGNMezPE2FGLHlPWCXhi/iCCbsESuhbesbb0g9InIfKDXj12355GBsWcauC8MCJ
 FOMlG26949lV/yCz9NVS2fYXry+PPuJg9KdsBHxhPLzSf+YCZ9dQJ1dROAMzGmSg8ZP7jCpCp7S
 cKUWssqnz/3IKqiWg+u6OoHonaTqosPC+Caf8OA6wu/aS4wku/IGZcZuKtDrL2cqZr0GkyEfxxK
 OOvqmADehgzofSHVTRZ+5WJtxVSsIEFQovNGPPLslw+kv1fNmU2ZFj+W14hifMovpx0Iho2US9K
 EfNWqOj7kLwq21NCpKdPoydAWc7IcCFpHMs0H00e1tUrVFCC4F8CWNvj4BDCxJcJvfCquGkLeLC
 Ev76Vb1LT+1qApwPJEg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 phishscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160031

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

In normal mode the VI module needs each speaker's calibrated resistance
and temperature, otherwise thermal protection has no reference.

Send the stored values with PARAM_ID_SP_TH_VI_R0T0_CFG in normal mode
and store the result of each successful calibration. Values written
from userspace are range checked, and a graph whose speaker count does
not match the stored set is refused instead of being partly configured.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/audioreach.c | 176 ++++++++++++++++++++++++++++++
 sound/soc/qcom/qdsp6/audioreach.h |  21 ++++
 2 files changed, 197 insertions(+)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index 42efa9a229e9..bce31501cb4b 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -37,6 +37,15 @@ struct sp_vi_r0_result {
 static struct sp_vi_r0_result sp_vi_r0;
 static DEFINE_MUTEX(sp_vi_r0_lock);
 
+struct sp_vi_r0t0_cfg {
+	u32 num_ch;
+	s32 r0_cali_q24[MAX_SP_VI_SPEAKERS];
+	s16 t0_cali_q6[MAX_SP_VI_SPEAKERS];
+};
+
+static struct sp_vi_r0t0_cfg sp_vi_r0t0_cfg;
+static DEFINE_MUTEX(sp_vi_r0t0_cfg_lock);
+
 /* SubGraph Config */
 struct apm_sub_graph_data {
 	struct apm_sub_graph_cfg sub_graph_cfg;
@@ -287,6 +296,15 @@ struct apm_module_sp_vi_channel_map_cfg {
 				sizeof(struct apm_module_sp_vi_channel_map_cfg) + \
 				(ch) * sizeof(uint32_t), 8)
 
+struct apm_module_sp_th_vi_r0t0_cfg {
+	struct apm_module_param_data param_data;
+	struct param_id_sp_th_vi_r0t0_cfg cfg;
+} __packed;
+
+#define APM_SP_TH_VI_R0T0_CFG_PSIZE(ch) ALIGN( \
+				sizeof(struct apm_module_sp_th_vi_r0t0_cfg) + \
+				(ch) * sizeof(struct vi_r0t0_cfg), 8)
+
 static void *__audioreach_alloc_pkt(int payload_size, uint32_t opcode, uint32_t token,
 				    uint32_t src_port, uint32_t dest_port, bool has_cmd_hdr)
 {
@@ -1607,6 +1625,86 @@ static int sp_vi_q24_to_int_frac(s32 val, int *frac)
 	return val >> 24;
 }
 
+#define SP_VI_R0_MIN_Q24	(1 << 22)		/* 0.25 ohm */
+#define SP_VI_R0_MAX_Q24	(64 << 24)		/* 64 ohms */
+
+#define SP_VI_T0_MIN_Q6		(-30 * 64)
+#define SP_VI_T0_MAX_Q6		(80 * 64)
+
+void audioreach_get_sp_vi_r0t0(long *vals, unsigned int count)
+{
+	unsigned int i;
+
+	memset(vals, 0, count * sizeof(*vals));
+
+	guard(mutex)(&sp_vi_r0t0_cfg_lock);
+	for (i = 0; i < sp_vi_r0t0_cfg.num_ch && 2 * i + 1 < count; i++) {
+		vals[2 * i] = sp_vi_r0t0_cfg.r0_cali_q24[i];
+		vals[2 * i + 1] = sp_vi_r0t0_cfg.t0_cali_q6[i];
+	}
+}
+
+int audioreach_set_sp_vi_r0t0(struct device *dev, const long *vals, unsigned int count)
+{
+	struct sp_vi_r0t0_cfg new = {};
+	unsigned int i, num_ch;
+
+	/* One R0 and one T0 per channel, so an odd count cannot be complete. */
+	if (!count || count % 2)
+		return -EINVAL;
+
+	num_ch = min(count / 2, (unsigned int)MAX_SP_VI_SPEAKERS);
+
+	/* A trailing all-zero pair is padding, as zero is not a plausible R0 */
+	while (num_ch && !vals[2 * (num_ch - 1)] && !vals[2 * (num_ch - 1) + 1])
+		num_ch--;
+
+	if (!num_ch) {
+		dev_err(dev, "SP R0T0 has no channels set\n");
+		return -EINVAL;
+	}
+
+	for (i = 0; i < num_ch; i++) {
+		long r0 = vals[2 * i];
+		long t0 = vals[2 * i + 1];
+		int r0_int, r0_frac;
+
+		if (r0 < SP_VI_R0_MIN_Q24 || r0 > SP_VI_R0_MAX_Q24) {
+			r0_int = sp_vi_q24_to_int_frac(r0, &r0_frac);
+			dev_err(dev, "Channel %u R0 %d.%03d ohms (Q24 %ld) out of range\n",
+				i, r0_int, r0_frac, r0);
+			return -ERANGE;
+		}
+
+		if (t0 < SP_VI_T0_MIN_Q6 || t0 > SP_VI_T0_MAX_Q6) {
+			dev_err(dev, "Channel %u T0 %ld.%03ld degC (Q6 %ld) out of range\n",
+				i, t0 / 64, abs((t0 % 64) * 1000 / 64), t0);
+			return -ERANGE;
+		}
+
+		new.r0_cali_q24[i] = r0;
+		new.t0_cali_q6[i] = t0;
+	}
+	new.num_ch = num_ch;
+
+	guard(mutex)(&sp_vi_r0t0_cfg_lock);
+
+	sp_vi_r0t0_cfg = new;
+
+	for (i = 0; i < num_ch; i++) {
+		int r0_int, r0_frac;
+
+		r0_int = sp_vi_q24_to_int_frac(new.r0_cali_q24[i], &r0_frac);
+		dev_info(dev, "SP channel %u: R0 %d.%03d ohms (Q24 %d), T0 %d.%03d degC (Q6 %d)\n",
+			 i, r0_int, r0_frac, new.r0_cali_q24[i],
+			 new.t0_cali_q6[i] / 64,
+			 abs((new.t0_cali_q6[i] % 64) * 1000 / 64),
+			 new.t0_cali_q6[i]);
+	}
+
+	return num_ch;
+}
+
 void audioreach_vi_calibration_event(struct device *dev,
 				     const struct event_id_vi_per_spkr_calibration *cali,
 				     u32 num_ch)
@@ -1675,6 +1773,14 @@ void audioreach_vi_calibration_event(struct device *dev,
 				 i, r0_int, r0_frac, sp_vi_r0.r0_cali_q24[i]);
 		}
 
+		/* Only a run where every speaker succeeded gives a usable R0/T0 set */
+		if (success) {
+			guard(mutex)(&sp_vi_r0t0_cfg_lock);
+			sp_vi_r0t0_cfg.num_ch = num_ch;
+			for (i = 0; i < num_ch; i++)
+				sp_vi_r0t0_cfg.r0_cali_q24[i] = cali->cali_param[i].r0_cali_q24;
+		}
+
 		dev_info(dev, "VI calibration complete: %s\n", success ? "success" : "failed");
 		finish = true;
 	}
@@ -1835,6 +1941,76 @@ static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 	if (rc)
 		goto unwind_cal;
 
+	if (mode == PARAM_ID_SP_VI_OP_MODE_NORMAL) {
+		struct apm_module_sp_th_vi_r0t0_cfg *r0t0_cfg;
+		struct sp_vi_r0t0_cfg snapshot;
+		int r0t0_sz;
+
+		/*
+		 * Snapshot under the lock so the SET_CFG build + q6apm_send_cmd_sync()
+		 * below run without it held. The response arrives on the single-
+		 * threaded qcom_apr_rx workqueue, and the VI event handler running
+		 * on that same wq takes sp_vi_r0t0_cfg_lock -- holding it across
+		 * the send would deadlock.
+		 */
+		scoped_guard(mutex, &sp_vi_r0t0_cfg_lock)
+			snapshot = sp_vi_r0t0_cfg;
+
+		if (!snapshot.num_ch)
+			return 0;
+
+		if (snapshot.num_ch != num_speakers) {
+			dev_err(graph->dev,
+				"SP R0T0 is for %u speakers, graph has %u\n",
+				snapshot.num_ch, num_speakers);
+			return -EINVAL;
+		}
+
+		r0t0_sz = APM_SP_TH_VI_R0T0_CFG_PSIZE(snapshot.num_ch);
+		pkt = audioreach_alloc_apm_cmd_pkt(r0t0_sz, APM_CMD_SET_CFG, 0);
+		if (IS_ERR(pkt))
+			return PTR_ERR(pkt);
+
+		p = (void *)pkt + GPR_HDR_SIZE + APM_CMD_HDR_SIZE;
+
+		r0t0_cfg = p;
+		param_data = &r0t0_cfg->param_data;
+		param_data->module_instance_id = module->instance_id;
+		param_data->error_code = 0;
+		param_data->param_id = PARAM_ID_SP_TH_VI_R0T0_CFG;
+		param_data->param_size = r0t0_sz - APM_MODULE_PARAM_DATA_SIZE;
+
+		r0t0_cfg->cfg.num_ch = snapshot.num_ch;
+		for (i = 0; i < snapshot.num_ch; i++) {
+			r0t0_cfg->cfg.r0t0_cfg[i].r0_cali_q24 = snapshot.r0_cali_q24[i];
+			r0t0_cfg->cfg.r0t0_cfg[i].t0_cali_q6 = snapshot.t0_cali_q6[i];
+			r0t0_cfg->cfg.r0t0_cfg[i].reserved = 0;
+		}
+
+		rc = q6apm_send_cmd_sync(graph->apm, pkt, 0);
+
+		kfree(pkt);
+
+		if (rc) {
+			dev_err(graph->dev, "SP activation failed: %d\n", rc);
+			return rc;
+		}
+
+		/* Protection is now active on the DSP */
+		dev_info(graph->dev, "SP active in Normal mode (%u channels)\n",
+			 snapshot.num_ch);
+		for (i = 0; i < snapshot.num_ch; i++) {
+			int r0_int, r0_frac;
+
+			r0_int = sp_vi_q24_to_int_frac(snapshot.r0_cali_q24[i], &r0_frac);
+			dev_info(graph->dev,
+				 "  SP ch%u: R0 %d.%03d ohms, T0 %d.%03d degC\n",
+				 i, r0_int, r0_frac,
+				 snapshot.t0_cali_q6[i] / 64,
+				 abs((snapshot.t0_cali_q6[i] % 64) * 1000 / 64));
+		}
+	}
+
 	return rc;
 
 unwind_cal:
diff --git a/sound/soc/qcom/qdsp6/audioreach.h b/sound/soc/qcom/qdsp6/audioreach.h
index 9774c6edd421..3204244e8eb3 100644
--- a/sound/soc/qcom/qdsp6/audioreach.h
+++ b/sound/soc/qcom/qdsp6/audioreach.h
@@ -723,6 +723,25 @@ struct param_id_sp_vi_channel_map_cfg {
 	uint32_t channel_mapping[];
 } __packed;
 
+#define PARAM_ID_SP_TH_VI_R0T0_CFG		0x080011f5
+
+/**
+ * struct vi_r0t0_cfg - Per-speaker calibrated R0/T0
+ * @r0_cali_q24: Calibrated DC resistance in ohms, Q24.
+ * @t0_cali_q6: Calibrated temperature in degrees C, Q6.
+ * @reserved: Padding, must be zero.
+ */
+struct vi_r0t0_cfg {
+	int32_t r0_cali_q24;
+	int16_t t0_cali_q6;
+	int16_t reserved;
+} __packed;
+
+struct param_id_sp_th_vi_r0t0_cfg {
+	uint32_t num_ch;
+	struct vi_r0t0_cfg r0t0_cfg[];
+} __packed;
+
 /* VI per-speaker calibration event, raised every frame in calibration mode */
 #define EVENT_ID_VI_PER_SPKR_CALIBRATION	0x08001511
 
@@ -1117,6 +1136,8 @@ int audioreach_send_u32_param(struct q6apm_graph *graph,
 			      uint32_t param_id, uint32_t param_val);
 u32 audioreach_get_sp_operation_mode(void);
 int audioreach_trigger_sp_calibration(void);
+void audioreach_get_sp_vi_r0t0(long *vals, unsigned int count);
+int audioreach_set_sp_vi_r0t0(struct device *dev, const long *vals, unsigned int count);
 void audioreach_vi_calibration_event(struct device *dev,
 				     const struct event_id_vi_per_spkr_calibration *cali,
 				     u32 num_ch);
-- 
2.53.0

