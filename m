Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798521143;
	b=mohvIFajss15vq0QJssn81QdCllOjbM3wGJ6tJz7uvLNbyajYNpgYlhdGKDi5EE0pej5
	 vZFwF06QpMv8lSw8+K5rbv/upAzkwWiVNS+APfl0x1Y4+kDcfFrdNwh6x4Wi/V2CMxL8P
	 VnB6PBu2nQzCfBUZXXcPdvS4la7LkwOp5/NVbxEkULYHEaAL4pe+DbDlKJsOCvZjkZ68Y
	 yep3NsbjJX+nVe2ww4BBkKFMffmMwwvEUJ5SFUWN8ldsr6JFhpj3iD1FMYvjmKrvY0yK7
	 nEV25XOg/+stjqGcdxaSbO+alK9Od7Wxng5g69Gd99mipo70gWXFd1N/AfiuCNiklvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798521143;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+MkIGkX4B4rAfLZ+qsGLwQh4boXrE8PgqXmNh1eOE6w=;
	b=MXhvcFapleD36hioNUv1f3+XmGx9up60vY1eAM0vV54MQqhScnW/0hmLKtBRbGbIJDKy
	 M4xJRkunGMg3zY4K2MCNzF8LSJ49GSpGZQ5gCIJQKclKLC6nFRZ1dssIef/fn/Tn6pEHR
	 +bM5bhTEdbE2nRbDlesFHnoxGXO4iY1A1Gqe6WXaECkLHpAAGu6uJYvYUH6v7VaM1GU4l
	 vy13SHn8uRzGzTrvRFWBuYFzijkH09nrC15QS0lU4CMHSA5X8NdaEZt0KRgCkcq5FV01q
	 A3QjSAW9DngK0unwBAsz15HcVax//K/CXYSugavNgZBkKVbveOnMHxQQIDvRekWd1iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VWFo3iQJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FoI73vqk;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FEFC606A31F
	for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 05:12:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FEFC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VWFo3iQJ;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FoI73vqk
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT3mql42149739
	for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 05:12:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=+MkIGkX4B4rAfLZ+qsGLwQh4boXrE8PgqXm
	Nh1eOE6w=; b=VWFo3iQJyOd0vwYTOmBoay444X5hZkj5useH+g7OmdTuB/88mHu
	ztBkBI/D/Gws87s1jVutLsTfofX6CH7Mjn0LzhmCEaESZ7MxmaJBrF2hkqFqpvIQ
	ZXO9VU0t+OPlBAz0GuZ+y02VQHRSXwAnMLJxMoifAPZbo2QStm2aczTpdisYWd1o
	VAX6mVGAJiIq/m/2Ahn3XfO/rFAJ5Gnnvbh230Hu2qYEqK5Ev4t8FBO8toL53ILq
	/B0sum8cdE6Dsmz7jhR/RHB8+Ukcx6WTblK5YBD0rwrqmW3ORqVuF6nz/u8HPOjv
	XdG+EMTqqWf5EFUgdbY+0XwLvGVZrjv1Nww==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juuu7hnma-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 05:12:15 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e0d2faaa4fso4448613b3a.2
        for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 21:12:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798521134; x=1799125934; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+MkIGkX4B4rAfLZ+qsGLwQh4boXrE8PgqXmNh1eOE6w=;
        b=FoI73vqkTQT7ZPtQzP7bcdMABtPRhWLPPvaNF+Ihk833EPg+ohD5Wy0XCQkDi5U0Wl
         52lDZeo1vlJBsTkRDkYTch1l0nhlJwcnsG2+NO3aFD75x9rTfRAu7f8x5ZHp5kxNyNCN
         ynlrEPjQSlKXZsyI/W0yEqqWYx9utP1v2TjDCiPpUk+9xZj5CLqOoWp9qgwdiypGPW6q
         luMfZQzYka3OmG58xsNXpVi5QNjmM8OFZSq7Cexg+93JlkyFfAS/pOtYM3Lo1CJL8SLw
         P2aUuB9MVh2LuBw+ZGSw4+LKXo/NW8V3z/epNKl4wIznFegXw3GtXSLsLRFcMS4qUfKb
         0vkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798521134; x=1799125934;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+MkIGkX4B4rAfLZ+qsGLwQh4boXrE8PgqXmNh1eOE6w=;
        b=uF8vtYpLd5fb4NlG3kvk1fV45TeTp01En84eOMvkE8udt8d9KLHtXMRZpS/5bRnN7C
         PaCevcPpR/XwkLa467uJ7HM5prV0jsf7QUxM4DI3g6QlSWEaPLo5aqo2pAyAV0HZentj
         56ir7qVCgQdAXaWpn6Oco0EASgWTCV8FP/c7UOdMHm4+adisUagtoBAAI93vxykWxzaZ
         MOYSfecLUIGAe8an7+8iPndzQCOaaFiWRUwpDplPQx5FmR5Cihha+522Ci9yuYGD+Z8D
         IIpm+IqLM+cP1BNMgTQdDO64RPZEKNHo0BeRdTRbDOFxqLPW+mwC1b3sQETQBW/Hm8Tl
         OqXw==
X-Gm-Message-State: AB4q+uFNH/TCq+K5lnTao9auDET7gRfjfh3rQv5fDEN8HSnLpT2QKSFK
	wXSlRkF5lhkjIDUyFjn86X95NwjkaF6i9sJMYhdHK/ebuz7l+iE4p6d/cee5nXwInAyhAUdu+y9
	Eu/hJOBsmTNYeETK2Dzq2oZUtAq5Ex1aPGndcSAoEud9D3MpoFcC0aCCoubtWqe47dw==
X-Gm-Gg: AZFdTZdjnFktECccOOJ7msid8qaqu4Xp5Ym9fUyQDTyQ0IKtOxMwIVENozlNYe/TQZX
	7lq5BQnd07wBiEddWfHhjqlB7IYzM28980zmP3a8XQBGWLwjtJKwLpA3ETLcsHwdJP9nkXccYYz
	UcDkZRY9vUbtXHaTF6mlgEiHTjobLMJdsmnFNUSxVZ1rsk/dVxOW+4oyRs2bYeaEUuPa+KOD7q/
	AD9CRmBxtaeD1Gz30STh9vAME7H4Wl79YBrIzOu2rZAMCXqIbRJZ6TIIbiS7eJUPb+BlksHoby5
	HmEL5g/ZM4ofV74CaJVb6Ml8vWb/P8rLRFJXw2oevyfFDu3DWsCm/pAzYHjf2fTG05ZDGQWUv0a
	S2c1O/c4spcobLS05c10LJRt2hSP3mClMkwlQfiFqG/xjqELjtXmpIRTMPjB9C0XZUYIVA/osam
	DVF/Lf7f1yO61lvNXsiV5J
X-Received: by 2002:a17:902:ea0e:b0:2f0:3c38:9133 with SMTP id d9443c01a7336-2f77236efa2mr169761985ad.43.1798521134210;
        Mon, 28 Dec 2026 21:12:14 -0800 (PST)
X-Received: by 2002:a17:902:ea0e:b0:2f0:3c38:9133 with SMTP id d9443c01a7336-2f77236efa2mr169761815ad.43.1798521133610;
        Mon, 28 Dec 2026 21:12:13 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f69fa6a9f6sm183754695ad.39.2026.12.28.21.12.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 21:12:13 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
To: Shenghao Ding <shenghao-ding@ti.com>, Kevin Lu <kevin-lu@ti.com>,
        Baojun Xu <baojun.xu@ti.com>, Sen Wang <sen@ti.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: linux-sound@vger.kernel.org, Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Subject: [PATCH v2] ASoC: codec: pcm1681: Establish contact with the DAC from prepare
Date: Tue, 29 Dec 2026 10:41:35 +0530
Message-Id: <20261229051135.3517643-1-mohammad.rafi.shaik@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAyMCBTYWx0ZWRfX0qLi3X1hEqqS
 ddNjsPQxUsCF5eqDR0YuJnD46yrVTPXNaRhz5atRicuZmSWpVcEeky3LDjIIHRB4CP3+ys7hbXZ
 g9+5V0G9wJhirBgELlPpT6so9rlYqcE=
X-Authority-Analysis: v=2.4 cv=QqfLTlyd c=1 sm=1 tr=0 ts=6b33412f cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=n0HBPe16RbqUcIcZo8sA:9 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: 4atRFOQ1NIzRe7huVbR376fysS1O-Q1M
X-Proofpoint-GUID: 4atRFOQ1NIzRe7huVbR376fysS1O-Q1M
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAyMCBTYWx0ZWRfX1BNZ4q0sQKjT
 +Ck7IJlMOTwBm2t6ICEBANWUUIwp6gSJsGxP4t/LXEEY+BKOkXgyrdXcVhywic6iDJwInmkCasb
 h9rxbalYwVWyHbLFULE/escNqSkIYD9vlv7VXR/0/rB2YCTMf74+K7ubgvTJGFhwtNKgXTHc2zy
 xXAftlH25X4sXaq6jGa135f3uRGdd65Q0ALQ9C/46bR4JD16D4AiCVmpnEiCMsiF9xUe+j/GY/P
 e5aX00OaAWeAiUNP9aPDM1sNZaBoK40l8ZZrZcKFh+/gQT8Giojxzdy9MfEOZk+QqhdAQyiNAbL
 vfpyR1mIh1VGFHmJIdecGb8uS2LCPvRuXZ3MLE/dhRuUHQ1iNIPhsITbG3L/VYV4CvepAIrhIF9
 nWwx4eM1E3PIDhVoKXDu1BrEzg7GFmlDGEzxbDAq2mmubDTG35Z7Sk7BilphOb/Id7kUA07KSDN
 YalG6yXtKeZDS3rxlXQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 clxscore=1015 phishscore=0
 priorityscore=1501 bulkscore=0 impostorscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290020

The DAC clocks through an internal reset over the 65536 system clock
cycles that follow sck appearing, and its I2C control port does not
answer until that reset has completed. The driver waits out those cycles
right after enabling sck, in probe and in runtime resume, and replays
the register cache once the wait is over.

That assumes sck is running by the time clk_prepare_enable() returns.
But sck is an output of the host interface the DAC is attached to, and
there are hosts that only drive it while that interface is running, so
the clock can be enabled as far as the clock API is concerned and the
pin still be idle. The wait then just passes the time, the device does
not clock through its reset, and the first stream programs a device that
does not answer:

  pcm1681 0-004c: ASoC error (-6): at snd_soc_dai_hw_params()
  pcm1681 0-004c: ASoC error (-6): at snd_soc_dai_digital_mute()

A later stream works, because by then the host interface has been
brought up and the reset has long completed, which makes the DAC look
like it needs a longer settle time than it does. The -6 is an address
NACK, so the failure reads as a device that is not there rather than one
that is not ready yet.

Those failed writes also cost the register cache: regmap drops the cache
entry behind a write it could not complete, so the format and soft mute
writes of the failed stream take their registers out of the cache.

Stop trying to pick the moment at which the device has to be reachable,
and keep the regmap in cache only mode until the control port answers,
which is the only indication the device gives that its reset is over.
Poll for it from the DAI prepare callback: codec DAIs are prepared after
the host ones, so by then a host interface that only drives sck while it
is running has started it, and the device is at most one reset away from
answering. Everything the driver was told while it could not reach the
device sits in the cache and is replayed onto it once it does, so a
stream that had to wait is programmed from the same state as one that
did not.

Fixes: 8987e9a24f45 ("ASoC: codec: pcm1681: Add optional SCK clock and runtime PM support")
Link: https://lore.kernel.org/all/20261204173012.3644350-1-mohammad.rafi.shaik@oss.qualcomm.com/
Co-developed-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
Changes in v2:
- Fixed the playback issue observed after a power-cycle reboot.
- Added the DAI prepare operation to check codec readiness.
- Link to v1: https://lore.kernel.org/all/20261204173012.3644350-1-mohammad.rafi.shaik@oss.qualcomm.com/

 sound/soc/codecs/pcm1681.c | 116 +++++++++++++++++++++++++++++--------
 1 file changed, 93 insertions(+), 23 deletions(-)

diff --git a/sound/soc/codecs/pcm1681.c b/sound/soc/codecs/pcm1681.c
index 2aae372389ad..459bde924390 100644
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
@@ -41,9 +42,13 @@
 
 /*
  * The DAC requires 65536 system clock cycles after the clock is supplied to
- * complete its internal reset sequence before it is ready to be used.
+ * complete its internal reset sequence before it is ready to be used, which is
+ * 64ms at the slowest system clock the device supports. The timeout covers
+ * that, the poll interval is short enough to not add much to the far shorter
+ * reset of a typical clock.
  */
-#define PCM1681_SCK_SETTLE_CYCLES	65536
+#define PCM1681_READY_POLL_US		1000
+#define PCM1681_READY_TIMEOUT_US	(100 * USEC_PER_MSEC)
 
 static const struct reg_default pcm1681_reg_defaults[] = {
 	{ 0x01,	0xff },
@@ -90,21 +95,67 @@ struct pcm1681_private {
 	/* Current rate for deemphasis control */
 	unsigned int rate;
 	struct clk *sck;
+	/* The control port answers and the cache has been replayed onto it */
+	bool ready;
 };
 
-/* Wait for the DAC to come out of its internal reset after sck is enabled */
-static void pcm1681_sck_settle(struct pcm1681_private *priv)
+/*
+ * The DAC clocks through an internal reset over the 65536 system clock cycles
+ * that follow sck appearing, and its control port does not answer until that
+ * reset has completed. The device has no way of reporting that it is done, so
+ * the control port acknowledging its address is the only indication there is.
+ *
+ * Nor can the driver pick the moment at which the device has to be reachable:
+ * sck is an output of the host interface the DAC is attached to, and there are
+ * hosts that only drive it while that interface is running, so the clock can
+ * be enabled as far as the clock API is concerned and still not be running.
+ * Keep the regmap in cache only mode until the control port has answered, and
+ * wait for it from prepare, the first point at which the host interface is
+ * known to be set up.
+ */
+static int pcm1681_ensure_ready(struct pcm1681_private *priv, struct device *dev)
 {
-	unsigned long rate = clk_get_rate(priv->sck);
+	unsigned int val;
+	int err = 0, ret;
+
+	if (priv->ready)
+		return 0;
+
+	regcache_cache_only(priv->regmap, false);
 
 	/*
-	 * sck is optional, so there may be no clock to wait on, and its rate
-	 * is not always discoverable. Only wait when the cycle count can be
-	 * converted into a delay.
+	 * The status register is volatile, so the read is not served from the
+	 * cache and fails for as long as the device does not answer.
 	 */
-	if (rate)
-		fsleep(DIV_ROUND_UP_ULL(PCM1681_SCK_SETTLE_CYCLES *
-					(u64)USEC_PER_SEC, rate));
+	ret = read_poll_timeout(regmap_read, err, !err, PCM1681_READY_POLL_US,
+				PCM1681_READY_TIMEOUT_US, false, priv->regmap,
+				PCM1681_ZERO_DETECT_STATUS, &val);
+	if (ret) {
+		if (err)
+			ret = err;
+		goto err_cache_only;
+	}
+
+	/*
+	 * The reset the device has just come out of left its registers at
+	 * their defaults, so only the values that differ from them have to be
+	 * replayed, which is what marking the cache dirty asks for.
+	 */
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
@@ -189,6 +240,26 @@ static int pcm1681_mute(struct snd_soc_dai *dai, int mute, int direction)
 	return regmap_write(priv->regmap, PCM1681_SOFT_MUTE, val);
 }
 
+static int pcm1681_prepare(struct snd_pcm_substream *substream,
+			   struct snd_soc_dai *dai)
+{
+	struct snd_soc_component *component = dai->component;
+	struct pcm1681_private *priv = snd_soc_component_get_drvdata(component);
+	int ret;
+
+	/*
+	 * Codec DAIs are prepared after the host ones, so a host interface
+	 * that only drives sck while it is running is running by now, and the
+	 * device is at most one reset away from answering.
+	 */
+	ret = pcm1681_ensure_ready(priv, component->dev);
+	if (ret)
+		dev_err(component->dev,
+			"Control port not responding, check sck and the supplies\n");
+
+	return ret;
+}
+
 static int pcm1681_hw_params(struct snd_pcm_substream *substream,
 			     struct snd_pcm_hw_params *params,
 			     struct snd_soc_dai *dai)
@@ -242,6 +313,7 @@ static const u64 pcm1681_selectable_formats =
 static const struct snd_soc_dai_ops pcm1681_dai_ops = {
 	.set_fmt	= pcm1681_set_dai_fmt,
 	.hw_params	= pcm1681_hw_params,
+	.prepare	= pcm1681_prepare,
 	.mute_stream	= pcm1681_mute,
 	.auto_selectable_formats	= &pcm1681_selectable_formats,
 	.num_auto_selectable_formats	= 1,
@@ -371,6 +443,9 @@ static int pcm1681_i2c_probe(struct i2c_client *client)
 		return ret;
 	}
 
+	/* Nothing reaches the DAC until it is known to answer */
+	regcache_cache_only(priv->regmap, true);
+
 	/* Must be set before runtime PM is enabled, the callbacks use it */
 	i2c_set_clientdata(client, priv);
 
@@ -378,8 +453,6 @@ static int pcm1681_i2c_probe(struct i2c_client *client)
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to enable sck\n");
 
-	pcm1681_sck_settle(priv);
-
 	/* The clock is on, so hand the now-active device over to runtime PM */
 	pm_runtime_set_autosuspend_delay(dev, 100);
 	pm_runtime_use_autosuspend(dev);
@@ -430,6 +503,7 @@ static int pcm1681_runtime_suspend(struct device *dev)
 	 */
 	regcache_cache_only(priv->regmap, true);
 	regcache_mark_dirty(priv->regmap);
+	priv->ready = false;
 
 	clk_disable_unprepare(priv->sck);
 
@@ -447,16 +521,12 @@ static int pcm1681_runtime_resume(struct device *dev)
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
+	 * The cache is replayed from prepare rather than here, because the
+	 * device is not necessarily reachable yet and resuming is neither a
+	 * reason to fail nor a reason to stall for a clock that may never
+	 * start. Nothing needs the device to be reachable until a stream runs.
+	 */
 
 	return 0;
 }
-- 
2.34.1

