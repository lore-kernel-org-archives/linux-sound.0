Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796405450;
	b=pN/CWKWwnOnz+D4HiZxo3wtNCcuSqLxscjP0epbHakR7glHJwvG2a0UyZjD2RkyhCXW4
	 1Cu22+B9Mq7EBjgs+iM00tzhr5i8/G8Q9Pp2cnphM4alBw9ZEL5wxB0zVe6B638vW133H
	 UbT57qwzOF8epsI4ZNYrGVqsvokHv1fwp7u5iPa2HRKwN80glDMePVGwTBxY1+Tu/HSi2
	 SSq9nulmGpB8A7/vlhtQnPmTQ0n1bk8sSi/D2+/hT8g4lKsj+ykamXMW/AAN6DpjKyCfw
	 Szy1URa65GyLgUhnVEZFTp7tjft3YPugGJJsV9YaF/Qy4iV0QvasNBPIABYGKThe5Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796405450;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=1TJm4+V1mWnDSr+6B3qaujfPZ6EzrJulyqEVpig1AXo=;
	b=P0Ju885fn9D+5QQ1xD3+ByJAvin1OY0rb9WM8WP61uPC3aBjPlhRlrYSbwm8RYut+8MY
	 oZrz5v2z2HUxOq7c3teCg+aIyE0aUVpyrVZEthvH/lUN3r5rMJMMAJrbPp1/zZK9AqGYS
	 I40ugf7luwrqdu43TrOHyLTVWQ0/ivNrCcaf1bE2vPL4DzYEQdDljXuuu8/p+hmWiQ5vy
	 VWv7c1qI3NagL7nQ+YXZd9J+qwafbgESY4dCHHoDoo72pgfXp1ss3nFEEhpWvdiRCOoGD
	 YuyTQEgTxM3uYadkIvhxnu2xlueJJHgZp6lK4X/5Mt/3JUpgKN9Doye5Sz4ddxwcAIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gQuuQQb2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sj5Lk+2Y;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C414A606A32C
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 17:30:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C414A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gQuuQQb2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sj5Lk+2Y
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EQodb2249151
	for <linux-sound@vger.kernel.org>; Fri, 4 Dec 2026 17:30:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=1TJm4+V1mWnDSr+6B3qaujfPZ6EzrJulyqE
	Vpig1AXo=; b=gQuuQQb2P0XvUbV8s122jfEVRsXGAgeaAMLf/C7nUrXUk2HAtMX
	Fr/CXhyz5775fGRVSFtjgy48kZ+Q1BR1OlJoT5cU7DJLDNcem1FANU3Mc3YXBnYz
	kNZur+z+kNs7pWgjlvaGRf7UjRXBfuCg2LSnyfqsUt8NLYTUGYFtMHyC0g66/RoB
	rR6qvnZUgJjCdnqP3KulEkXuUUdS7FBsCE+p1NAR3Zz1HLpUj1V/lQxnUPbfBVX1
	sxwkWH9TpU0MXnW3Li1CsAXBfnfpz9Yu4T5FXdkJYrBI1uBIGCIZOkrKxcA367cc
	H3yR6/+Xx5iPeehi2a4JchM8omR6+oEvwfw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7q28dd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 17:30:48 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f04004edf1so8126735ad.3
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 09:30:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796405448; x=1797010248; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1TJm4+V1mWnDSr+6B3qaujfPZ6EzrJulyqEVpig1AXo=;
        b=Sj5Lk+2YKJ1cENzJf4zMWwZ81n+rLV44HDvzPGqCNUZzWZqawED2flgRdlXKkC488j
         ebClYvcbZGwGk5Pi3YFYJJWsePymSrRDDWxZjv33q3Gt37CFZXgN0hFxJhkTs9JPXqhX
         Y+drxctrFBgM0L6gIykTEuCJj6nPWRtKkhnAucY7du3I1ekXvVj2sgELtCKyG78mJDx+
         lrfUFTmj62e0lKD7x7Od8n4oM7ZY77OjooRuiKzo/L8U14xCKcoTp5fRHcx7aYBdYce7
         CNgirukf0zNv1PWV9MaEj/mNn/gO5JW46NvQS7yptkNSTwJ9QFhI3xEO2CMpYcAxPWsx
         xOAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796405448; x=1797010248;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1TJm4+V1mWnDSr+6B3qaujfPZ6EzrJulyqEVpig1AXo=;
        b=Geokua01YCF6zXQ5Qflhkcct4sgOAvJb23DIvhrioiT4TCXi3BRM83Yz8cUIwqrv2H
         HSN0rybknRv7O7BHeQ4lGhSnGf8HGLw1x1uqGmC+u1cqFO9Tv0KC+I8GkWvbg5e/YvzH
         nC1877GHO4MlhWVu8g/cdTt42F0AkFoBTFQnMcvb0DITyI3YCGxwudu9QNqnMU0aspXJ
         cM66ZWf9z4vCTiOued9xhTfyKdiEvNIRq78BQ4ZZQ5ZqhprgRH6o+tDBARndXgGunz9X
         TElI8JCAQl7/v34p95yORg/4kfA+YkuJPfqlGVr5dFyv6AbR+VA+LYQeIJaMUUHEXY/A
         vxIA==
X-Gm-Message-State: AB4q+uG4MIMuANQpOrakJ8CoBbqCeS0YZwxWEfEOcNEb+36uCLL9ejfW
	yFDHur7twiouNUq2pViNeG+clKLLgcY0R7I8W7Df5cYr4Y7JXX9WhNar0HAK1fn482zRLJ215QK
	01bAlKuryfqWcBc9wD6/QYtp1oQNnEji3J1htz3LkQqTZOPY3AOqp+niQZCt3gauB5A==
X-Gm-Gg: AZFdTZddznWLEvY3zEDXBseqdXlZiv4JUey/UgH5cwxy24nemH4qHwO296jRX2edpCH
	9JAfdfQ+G4kO7knKoO0tTMeCClAXSAL2gT1MvmMQUyklb7GEKb/3b1T/9rsS9vofPP6a/8bvInf
	5FIRv5QHpTC+22jFeeuI0R/ql9J/HHZPS+bOIMOqrQyAbqpOvlFr0CqDdvpSMhUUnAwcnlcBiV7
	YSmrteS7t00PMfeG7fb/EJzzlsinpvVkRzcmSBDtZOn6CNSYYcMKzeUXGwsmUA5iZvHNPbX+0AL
	PS6kGQ7hv8fGfxXD+2K9fL4AWPV4giLqnNBtHG2AajdEDVpVdDwe5MoT9mIeh6KSqFXdPvhHjP6
	soQiX1Be/WliuJVGTl2e/f9mDYkTXl6TA3RfjYZ58KHpM/sDR/oueBqtl1GXEw3kZyVp9dRX45h
	lmvOu9d6KTyQ==
X-Received: by 2002:a17:903:178e:b0:2ef:d99d:479b with SMTP id d9443c01a7336-2f1ba232813mr22315025ad.56.1796405447983;
        Fri, 04 Dec 2026 09:30:47 -0800 (PST)
X-Received: by 2002:a17:903:178e:b0:2ef:d99d:479b with SMTP id d9443c01a7336-2f1ba232813mr22314775ad.56.1796405447345;
        Fri, 04 Dec 2026 09:30:47 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791ac5bsm16275075ad.27.2026.12.04.09.30.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:30:46 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
To: Shenghao Ding <shenghao-ding@ti.com>, Kevin Lu <kevin-lu@ti.com>,
        Baojun Xu <baojun.xu@ti.com>, Sen Wang <sen@ti.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Cc: linux-sound@vger.kernel.org
Subject: [PATCH] ASoC: pcm1681: Establish contact with the DAC lazily
Date: Fri,  4 Dec 2026 23:00:12 +0530
Message-Id: <20261204173012.3644350-1-mohammad.rafi.shaik@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA2OSBTYWx0ZWRfX01nfoZk1ajHz
 S2zHE+v4wguvgzC+4PY82bDnN9Rg2ges9nAg/8Z0ZdXiYL0jYSTtXQQVnhaCl4EqA2DJpyhxbVb
 xTHUa6TyhyTPWPVRT0ALRpw6J9nA9nrSytXBzGcF7cipbkz6TBj1ytc+i/G0+HxkyBiwI2ObG+X
 fdySHfgPqpFkcTbyxCUWVMfbAzv/ngKnJ4eVBzt71hAYxs07tFomSoM5FLGDYaWDishdEReCDoJ
 tAKJSTQKW3/JsyRHqFYUxEvqAYdzEDyjEWPXEF6mQFCybep/sFZ8R1ebyZogep9hpQPofmDFZj0
 79RHEb7FOwMgXyDKoY2TzjJOvLJfilzJMXz3bWJXT8TB49VNo0dNWp3yirc4CnXJMfJg6aYinhm
 2ahKiI7u9Eo56cENcKr38F1KdMMEFY0yncwSWXuh2Xtv0r6mHZxBXIE7i7/4Q2h2sjr0i8wnNXP
 RSFgm9gm6Vcuoncfq0g==
X-Proofpoint-ORIG-GUID: yoltIOdtoW1b7AOAY2IUnmW9Ea3YEU2z
X-Authority-Analysis: v=2.4 cv=HOtWhYtv c=1 sm=1 tr=0 ts=6b12f8c8 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=8d3WFxvXyZEp4bAYPGkA:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA2OSBTYWx0ZWRfXzMagIptD3AKh
 UGQf+ZbPi9m590sKto8GpHx4EVkqJAXqi24UaD3CGx2ax4TwxNzhs2juTl1LqR3otQ6u4EjnZAM
 xamASQsGvYSqksVsZScJurD63VBq7vI=
X-Proofpoint-GUID: yoltIOdtoW1b7AOAY2IUnmW9Ea3YEU2z
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 clxscore=1015 phishscore=0 malwarescore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040069

The DAC clocks through an internal reset over the 65536 system clock
cycles that follow sck appearing, and its I2C control port does not
answer until that reset has completed. The driver waits out those cycles
right after enabling sck, in probe and in runtime resume, and syncs the
register cache once the wait is over.

That assumes sck is running by the time clk_prepare_enable() returns,
and not every provider works that way. On Qualcomm boards sck is an
LPASS clock exported by the q6prm clock controller, which turns the
enable into an APR command to the ADSP. The command succeeds, but the
pad is only driven while the audio interface the DAC hangs off is
active, and that interface is brought up from the machine driver's
hw_params, by snd_soc_dai_set_sysclk() on the CPU DAI. The machine
driver runs first and the codec DAI straight after it, so the DAC is
microseconds into a 5.3 ms reset when the first stream programs it:

 pcm1681 0-004c: ASoC error (-6): at snd_soc_dai_hw_params()
 pcm1681 0-004c: ASoC error (-6): at snd_soc_dai_digital_mute()

The second stream works, because by then sck has been running long
enough for the reset to complete, which makes the DAC look like it needs
a longer settle time than it does. The -6 is the i2c-qcom-geni mapping
of an address NACK, so the failure reads as a device that is not there
rather than one that is not ready yet.

Those failed writes also cost the register cache: regmap drops the cache
entry behind a write it could not complete, so the format and soft mute
writes of the failed stream take their registers out of the cache, and
reads of them go to a device that still is not answering.

Stop trying to pick the moment at which the device has to be reachable.
Keep the regmap in cache-only mode until the control port has answered
once, and do the waiting in pcm1681_ensure_ready(), called from
hw_params where the host interface is up and sck is known to be running.
Probe and runtime resume call it too, so a board whose sck runs
continuously is still set up as early as it was before, but neither
fails when the device stays quiet: failing probe would take the DAC away
for good over a clock that is simply not running yet, and while no
stream is running there is nothing that needs the device to be reachable
anyway. Resume only probes the control port, it leaves the reset to
hw_params rather than stalling a resume for a clock that may never
start.

A device that does answer is soft reset before the cache is replayed
onto it, so the cache describes the device instead of assuming the
registers still hold their power-on defaults.

Fixes: 8987e9a24f45 ("ASoC: codec: pcm1681: Add optional SCK clock and runtime PM support")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 sound/soc/codecs/pcm1681.c | 167 ++++++++++++++++++++++++++++++++-----
 1 file changed, 148 insertions(+), 19 deletions(-)

diff --git a/sound/soc/codecs/pcm1681.c b/sound/soc/codecs/pcm1681.c
index 2aae372389ad..3ad0582cb6f0 100644
--- a/sound/soc/codecs/pcm1681.c
+++ b/sound/soc/codecs/pcm1681.c
@@ -10,6 +10,7 @@
 #include <linux/slab.h>
 #include <linux/delay.h>
 #include <linux/i2c.h>
+#include <linux/iopoll.h>
 #include <linux/regmap.h>
 #include <linux/of.h>
 #include <linux/clk.h>
@@ -37,13 +38,32 @@
 #define PCM1681_DAC_CONTROL	0x08	/* DAC operation control */
 #define PCM1681_FMT_CONTROL	0x09	/* Audio interface data format */
 #define PCM1681_DEEMPH_CONTROL	0x0a	/* De-emphasis control */
+#define PCM1681_SRST			0x80	/* Soft reset, self clearing */
 #define PCM1681_ZERO_DETECT_STATUS	0x0e	/* Zero detect status reg */
 
 /*
  * The DAC requires 65536 system clock cycles after the clock is supplied to
- * complete its internal reset sequence before it is ready to be used.
+ * complete its internal reset sequence before it is ready to be used, and a
+ * soft reset takes 1024 of them.
  */
 #define PCM1681_SCK_SETTLE_CYCLES	65536
+#define PCM1681_SRST_CYCLES		1024
+
+/*
+ * Worst case rate assumed when converting a cycle count into a delay and the
+ * sck rate cannot be read, which is 128fs at the lowest rate in
+ * PCM1681_PCM_RATES. Waiting too long only costs time at probe, not waiting
+ * long enough leaves the control port unresponsive.
+ */
+#define PCM1681_SCK_MIN_RATE		(8000 * 128)
+
+/*
+ * Slack on top of the reset time, for a clock that starts a little later than
+ * it is enabled. Kept short because a device that is not there costs this on
+ * every attempt to reach it.
+ */
+#define PCM1681_READY_POLL_US		1000
+#define PCM1681_READY_TIMEOUT_US	(50 * USEC_PER_MSEC)
 
 static const struct reg_default pcm1681_reg_defaults[] = {
 	{ 0x01,	0xff },
@@ -90,21 +110,117 @@ struct pcm1681_private {
 	/* Current rate for deemphasis control */
 	unsigned int rate;
 	struct clk *sck;
+	/* The control port answers and the cache describes the device */
+	bool ready;
 };
 
-/* Wait for the DAC to come out of its internal reset after sck is enabled */
-static void pcm1681_sck_settle(struct pcm1681_private *priv)
+/* Delay covering @cycles system clock cycles */
+static void pcm1681_sck_delay(struct pcm1681_private *priv, unsigned int cycles)
 {
 	unsigned long rate = clk_get_rate(priv->sck);
 
 	/*
 	 * sck is optional, so there may be no clock to wait on, and its rate
-	 * is not always discoverable. Only wait when the cycle count can be
-	 * converted into a delay.
+	 * is not always discoverable. Assume the slowest supported clock when
+	 * the rate cannot be read, the resulting delays are still short.
 	 */
-	if (rate)
-		fsleep(DIV_ROUND_UP_ULL(PCM1681_SCK_SETTLE_CYCLES *
-					(u64)USEC_PER_SEC, rate));
+	if (!rate)
+		rate = PCM1681_SCK_MIN_RATE;
+
+	fsleep(DIV_ROUND_UP_ULL(cycles * (u64)USEC_PER_SEC, rate));
+}
+
+/*
+ * Return the DAC to its reset defaults, which is the state the register cache
+ * describes. The cache is otherwise only as accurate as the assumption that
+ * nothing else has touched the device.
+ */
+static int pcm1681_soft_reset(struct pcm1681_private *priv)
+{
+	int ret;
+
+	/*
+	 * SRST is cleared by the reset it triggers, so it must not end up in
+	 * the cache, where it would be replayed on every resume.
+	 */
+	regcache_cache_bypass(priv->regmap, true);
+	ret = regmap_write(priv->regmap, PCM1681_DEEMPH_CONTROL, PCM1681_SRST);
+	regcache_cache_bypass(priv->regmap, false);
+	if (ret)
+		return ret;
+
+	pcm1681_sck_delay(priv, PCM1681_SRST_CYCLES);
+
+	return 0;
+}
+
+/*
+ * The DAC needs 65536 sck cycles after the clock appears to clock through its
+ * internal reset, and its control port does not answer before that has
+ * completed. Which means the driver cannot establish contact with the device
+ * at a time of its own choosing: sck is an output of the host interface the
+ * DAC is attached to, and there are host controllers that only drive it while
+ * that interface is active, so the clock can be enabled as far as the clock
+ * API is concerned and still not be running.
+ *
+ * So treat the reset as something to be waited out at the first access that
+ * has to reach the device, rather than once at probe, and keep the regmap in
+ * cache only mode until it has been. Writes that fail are worse than writes
+ * that are deferred: regmap drops the cache entry behind a failed write, which
+ * costs the state the cache was keeping for the device.
+ */
+static int pcm1681_ensure_ready(struct pcm1681_private *priv, struct device *dev,
+				bool wait)
+{
+	unsigned int val;
+	int err = 0, ret;
+
+	if (priv->ready)
+		return 0;
+
+	regcache_cache_only(priv->regmap, false);
+
+	/* The status register is volatile, so a read of it reaches the device */
+	if (wait) {
+		pcm1681_sck_delay(priv, PCM1681_SCK_SETTLE_CYCLES);
+
+		ret = read_poll_timeout(regmap_read, err, !err,
+					PCM1681_READY_POLL_US,
+					PCM1681_READY_TIMEOUT_US, false,
+					priv->regmap, PCM1681_ZERO_DETECT_STATUS,
+					&val);
+		if (ret && err)
+			ret = err;
+	} else {
+		ret = regmap_read(priv->regmap, PCM1681_ZERO_DETECT_STATUS, &val);
+	}
+	if (ret) {
+		dev_dbg(dev, "Control port does not answer yet (%d)\n", ret);
+		goto err_cache_only;
+	}
+
+	/* Put the device in the state the cache describes, then replay it */
+	ret = pcm1681_soft_reset(priv);
+	if (ret) {
+		dev_err(dev, "Failed to reset the DAC: %d\n", ret);
+		goto err_cache_only;
+	}
+
+	regcache_mark_dirty(priv->regmap);
+	ret = regcache_sync(priv->regmap);
+	if (ret) {
+		dev_err(dev, "Failed to sync regcache: %d\n", ret);
+		goto err_cache_only;
+	}
+
+	priv->ready = true;
+
+	return 0;
+
+err_cache_only:
+	regcache_cache_only(priv->regmap, true);
+
+	return ret;
 }
 
 static const int pcm1681_deemph[] = { 44100, 48000, 32000 };
@@ -197,6 +313,13 @@ static int pcm1681_hw_params(struct snd_pcm_substream *substream,
 	struct pcm1681_private *priv = snd_soc_component_get_drvdata(component);
 	int val = 0, ret;
 
+	ret = pcm1681_ensure_ready(priv, component->dev, true);
+	if (ret) {
+		dev_err(component->dev,
+			"Control port not responding, check sck and the supplies\n");
+		return ret;
+	}
+
 	priv->rate = params_rate(params);
 
 	switch (priv->format & SND_SOC_DAIFMT_FORMAT_MASK) {
@@ -371,6 +494,9 @@ static int pcm1681_i2c_probe(struct i2c_client *client)
 		return ret;
 	}
 
+	/* Nothing reaches the DAC until it is known to answer */
+	regcache_cache_only(priv->regmap, true);
+
 	/* Must be set before runtime PM is enabled, the callbacks use it */
 	i2c_set_clientdata(client, priv);
 
@@ -378,7 +504,12 @@ static int pcm1681_i2c_probe(struct i2c_client *client)
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to enable sck\n");
 
-	pcm1681_sck_settle(priv);
+	/*
+	 * Take the first chance to set the DAC up. Not being able to is not
+	 * fatal, it only means sck is not running yet and the first stream has
+	 * to wait out the reset instead.
+	 */
+	pcm1681_ensure_ready(priv, dev, true);
 
 	/* The clock is on, so hand the now-active device over to runtime PM */
 	pm_runtime_set_autosuspend_delay(dev, 100);
@@ -430,6 +561,7 @@ static int pcm1681_runtime_suspend(struct device *dev)
 	 */
 	regcache_cache_only(priv->regmap, true);
 	regcache_mark_dirty(priv->regmap);
+	priv->ready = false;
 
 	clk_disable_unprepare(priv->sck);
 
@@ -447,16 +579,13 @@ static int pcm1681_runtime_resume(struct device *dev)
 		return ret;
 	}
 
-	pcm1681_sck_settle(priv);
-
-	regcache_cache_only(priv->regmap, false);
-	ret = regcache_sync(priv->regmap);
-	if (ret) {
-		dev_err(dev, "Failed to sync regcache: %d\n", ret);
-		regcache_cache_only(priv->regmap, true);
-		clk_disable_unprepare(priv->sck);
-		return ret;
-	}
+	/*
+	 * Gating sck does not put the DAC back into reset, so if sck is running
+	 * the control port answers right away and the cache can be replayed
+	 * here. If it is not, hw_params is left to wait out the reset, resuming
+	 * is not a reason to fail and not a reason to stall either.
+	 */
+	pcm1681_ensure_ready(priv, dev, false);
 
 	return 0;
 }
-- 
2.34.1

