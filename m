Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797735966;
	b=U06POVejwZSrczbNBrlgey4ZBhmfcGGN0tTGRiLmsjfbHnPEkvQuC2iye/mcu/qo6/7R
	 k0H7InieYawxo1mMGFxD9pUAt3XJr9RKa6qYDa8sY+rW1nnlAcZlnG3yxQwmgmRYDnZOJ
	 lTkGpaKke7JEDtV/bnwXLbO63pAUCc33FpbNFWzyKEeWo8ka5rvdDjuJTughnJTEm9NJk
	 v6BKYd9uxegE5qj/wSxCLj6pQahcXxZZD+Wj0oJBtStQSPuhXh8QF9KQ5oqtwzMHv0v6s
	 qG+tZC1shwTJ/ps7z1GIkDFpiES89nNy90o8IFw6C0pfELxfQEBYDaivdQXw5bcRStg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797735966;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=UWrk/rxZxuiyn6FkwGSYWzEnPxrMzopuiGkBCY5jDU0=;
	b=AtVDt/s+QTync5ChNQ7d4kcJd5HxPvkX23wVJOKHywgqAzgX6u57e57izUZTrhY6PYVR
	 PM3w9BjtQbaFfh2eIrysDHNLSCccB9Ro9Z0iSwmnv17RHEya9PDVFH8Qu7YrzZ0bVSzda
	 CMxUv8JnacfxOXxZG3tYNTw2+6cQk1cVqCcb58Z+0RcyudK3PVRwHiDFDVK46rkkwfH6j
	 1F9Hsxfe3un9caJPxJmYB8LxGjzww1zC9br1tcNDSjlI6r/3aHaqy1Rcg15VM9WqMUTp9
	 /Dh+qg29g8/vK67gEfzTeGaJUDVESbmPPiAgcHvzue9FiINWx+959Clh27A9PK3i/Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=g+JF1jaT;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E1C8D606A32F;
	Sun, 20 Dec 2026 03:06:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1C8D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=g+JF1jaT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=UWrk/rxZxuiyn6FkwGSYWzEnPxrMzopuiG
	kBCY5jDU0=; b=g+JF1jaT2/VbmLWWyW9apYgUPBe2v6enyKLypFJmqmrjBKqwQl
	0pJp1AdBelCGyql4oQxPKN+bJZZy9zlskbWJEZr1aB9HLxjIgmo2HnAga2XL9Lap
	QdyjPRyF3H3nbliXui8rcoTpZgrW5ED0YHan1EQbQ4GVoGKyHVJ+mYEyk=
Received: from xuqianhui.ustc.edu.cn (unknown [114.214.182.109])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgC3KS4ORidrTKR_AQ--.4663S9;
	Sun, 20 Dec 2026 11:05:52 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: broonie@kernel.org
Cc: marco_giunta@outlook.it,
	lgirdwood@gmail.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 07/11] ASoC: codecs: aw88461: use named delays and poll timeouts
Date: Sun, 20 Dec 2026 11:05:46 +0800
Message-ID: <20261220030550.1032198-8-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220030550.1032198-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261220030550.1032198-1-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgC3KS4ORidrTKR_AQ--.4663S9
X-Coremail-Antispam: 1UD129KBjvJXoWxtw1DGr13Wr4Uuw48Gw48JFb_yoW7ZrykpF
	17KF98tr4vgrZ8Jr15tF4qy3WFv34xJFZ7uF17tw40yw1DA3y7tF45Ar4UtFy3uFWktw1U
	JFs8GrWftay2vw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmYb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_Cr1j6rxdM28EF7xvwVC2
	z280aVCY1x0267AKxVWxJr0_GcWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2
	IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4U
	McvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACI402YVCY1x02628vn2kIc2
	xKxwCY1x0262kKe7AKxVWUtVW8ZwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWU
	JVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67
	kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUCVW8JwCI42IY
	6xIIjxv20xvEc7CjxVAFwI0_Cr0_Gr1UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42
	IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIev
	Ja73UjIFyTuYvjxUgebkDUUUU
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREHB2snE6YQxAAJs0

The start/stop sequences spell out every delay and poll interval as a
number, which hides what they are for.

Give them names.  The values stay as they are: the output is muted for
10 ms before the transmitter is turned off, the PLL wait is 100 ms, the
ready wait 20 ms, and both polls run every 2 ms.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
*** AI-assistance disclosure ***
This patch was prepared with the help of an LLM coding assistant.  The
author reviewed every line, checked every quoted claim against the tree,
and ran the gates quoted in the cover letter; the design decisions and
any errors are the author's.
---
---
 sound/soc/codecs/aw88461.c | 39 ++++++++++++++++++++++++--------------
 1 file changed, 25 insertions(+), 14 deletions(-)

diff --git a/sound/soc/codecs/aw88461.c b/sound/soc/codecs/aw88461.c
index 2391e54d6bbe..4d07bbb15cbf 100644
--- a/sound/soc/codecs/aw88461.c
+++ b/sound/soc/codecs/aw88461.c
@@ -45,12 +45,23 @@
 #define AW88461_I2SSR_48KHZ	8
 #define AW88461_MUTE_VOL	1023
 #define AW88461_VOL_MIN_DB	(-9623)	/* 0.01 dB units */
+#define AW88461_FADE_STEP	64
 #define AW88461_NOISE_GATE	BIT(0)
 #define AW88461_PLL_LOCK		(BIT(4) | BIT(0))
 #define AW88461_BOOST_READY	BIT(9)
 #define AW88461_SWITCHING	BIT(8)
 #define AW88461_FAULTS		(BIT(11) | BIT(3) | BIT(1))
 
+enum aw88461_delay_us {
+	AW88461_100_US		= 100,
+	AW88461_500_US		= 500,
+	AW88461_1000_US		= 1000,
+	AW88461_2000_US		= 2000,
+	AW88461_10000_US	= 10000,
+	AW88461_20000_US	= 20000,
+	AW88461_100000_US	= 100000,
+};
+
 struct aw88461 {
 	struct aw_device aw_dev;
 	struct gpio_desc *reset;
@@ -92,7 +103,7 @@ static int aw88461_apply_seq(struct aw88461 *amp)
 	ret = regmap_write(map, AW88461_ID, AW88461_SOFT_RESET);
 	if (ret)
 		return ret;
-	usleep_range(1000, 1200);
+	usleep_range(AW88461_1000_US, AW88461_1000_US + 200);
 	for (i = 0; i < amp->seq_len; i += 4) {
 		address = get_unaligned_le16(amp->seq + i);
 		value = get_unaligned_le16(amp->seq + i + 2);
@@ -164,9 +175,9 @@ static int aw88461_recover(struct aw88461 *amp, unsigned int status)
 	if (!amp->reset)
 		return aw88461_down(amp, -EIO);
 	aw88461_reset(amp);
-	usleep_range(1000, 1200);
+	usleep_range(AW88461_1000_US, AW88461_1000_US + 200);
 	gpiod_set_value_cansleep(amp->reset, 0);
-	usleep_range(2000, 2500);
+	usleep_range(AW88461_2000_US, AW88461_2000_US + 500);
 	amp->powered = false;
 	if (aw88461_apply_seq(amp))
 		return -EIO;
@@ -186,7 +197,7 @@ static int aw88461_set_volume(struct aw88461 *amp, unsigned int attenuation)
 static int aw88461_fade(struct aw88461 *amp, int from, int to,
 			unsigned int delay_us)
 {
-	int step = from < to ? 64 : -64;
+	int step = from < to ? AW88461_FADE_STEP : -AW88461_FADE_STEP;
 	int ret;
 
 	while (from != to) {
@@ -212,17 +223,17 @@ static int aw88461_stop(struct aw88461 *amp)
 	if (ret)
 		return aw88461_down(amp, ret);
 	ret = aw88461_fade(amp, AW88461_MUTE_VOL - amp->volume,
-			   AW88461_MUTE_VOL, 500);
+			   AW88461_MUTE_VOL, AW88461_500_US);
 	if (ret)
 		return aw88461_down(amp, ret);
 	ret = regmap_update_bits(map, AW88461_SYSCTRL, AW88461_HMUTE, AW88461_HMUTE);
 	if (ret)
 		return aw88461_down(amp, ret);
-	usleep_range(10000, 10500);
+	usleep_range(AW88461_10000_US, AW88461_10000_US + 500);
 	ret = regmap_update_bits(map, AW88461_SYSCTRL, AW88461_TXEN, 0);
 	if (ret)
 		return aw88461_down(amp, ret);
-	usleep_range(1000, 1200);
+	usleep_range(AW88461_1000_US, AW88461_1000_US + 200);
 	ret = regmap_update_bits(map, AW88461_SYSCTRL,
 				 AW88461_AMPPD | AW88461_PWDN,
 				 AW88461_AMPPD | AW88461_PWDN);
@@ -246,12 +257,12 @@ static int aw88461_start(struct aw88461 *amp)
 	if (ret)
 		goto down;
 	amp->powered = true;
-	usleep_range(2000, 2200);
+	usleep_range(AW88461_2000_US, AW88461_2000_US + 200);
 	ret = regmap_read_poll_timeout(map, AW88461_SYSST, status,
 				       (status & AW88461_PLL_LOCK) == AW88461_PLL_LOCK ||
 				       (status & AW88461_FAULTS) ||
 				       !aw88461_active(amp),
-				       2000, 100000);
+				       AW88461_2000_US, AW88461_100000_US);
 	if (ret) {
 		dev_err(amp->aw_dev.dev, "PLL lock failed: %d, status %#x\n", ret, status);
 		goto down;
@@ -269,7 +280,7 @@ static int aw88461_start(struct aw88461 *amp)
 	ret = regmap_update_bits(map, AW88461_SYSCTRL, AW88461_AMPPD, 0);
 	if (ret)
 		goto down;
-	usleep_range(1000, 1200);
+	usleep_range(AW88461_1000_US, AW88461_1000_US + 200);
 	ret = regmap_read(map, AW88461_NGCTRL3, &noise_gate);
 	if (ret)
 		goto down;
@@ -280,7 +291,7 @@ static int aw88461_start(struct aw88461 *amp)
 				       (status & ready) == ready ||
 				       (status & AW88461_FAULTS) ||
 				       !aw88461_active(amp),
-				       2000, 20000);
+				       AW88461_2000_US, AW88461_20000_US);
 	if (ret) {
 		dev_err(amp->aw_dev.dev, "amplifier ready failed: %d, status %#x\n", ret, status);
 		goto down;
@@ -300,7 +311,7 @@ static int aw88461_start(struct aw88461 *amp)
 	if (ret)
 		goto down;
 	ret = aw88461_fade(amp, AW88461_MUTE_VOL,
-			   AW88461_MUTE_VOL - amp->volume, 100);
+			   AW88461_MUTE_VOL - amp->volume, AW88461_100_US);
 	if (ret)
 		goto down;
 	return 0;
@@ -633,9 +644,9 @@ static int aw88461_probe(struct i2c_client *client)
 	ret = devm_add_action_or_reset(&client->dev, aw88461_reset, amp);
 	if (ret)
 		return ret;
-	usleep_range(1000, 1200);
+	usleep_range(AW88461_1000_US, AW88461_1000_US + 200);
 	gpiod_set_value_cansleep(amp->reset, 0);
-	usleep_range(2000, 2500);
+	usleep_range(AW88461_2000_US, AW88461_2000_US + 500);
 	ret = regmap_read(amp->aw_dev.regmap, AW88461_ID, &id);
 	if (ret)
 		return ret;
-- 
2.53.0

