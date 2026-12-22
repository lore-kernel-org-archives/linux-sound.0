Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942756;
	b=giVZPKSeX26BigDx1X/PItXhg9AaXKTO3icZfgnrbV2Yck+0IMKTkL21pPAbKgp0Ev7/
	 0XzYpZ9qkOLisACjemKOhrNaZinOICL5LAfnmft4u/NuNhxCIjFYX5ZnBcINhHgFwUlRF
	 I1l+anB782GqwnqKa2+Q5f4yhKrKJrGsCLVYgtZZe3gjr1KQyEbQrlA5xQKYX2dZ5jehm
	 Yikzhs5s4KONDt3MbLyXaFE80aWwMTJZPAqpnJu+eT1LHmroZ3mKu0w9ceqnn3F5VyFBJ
	 8eXuBoCUE28KtyUk4YQNzU9nKzfX0XrWDLBYBolE3ulLfldyMT60ctlKdbwB/8bX3FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942756;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=rs85A8ovJTcvjdosLlnaByaPrrbNvFGU7a3IXvv7BV0=;
	b=1SkyoJFa0yDdr1rrvdULaiZCTscj1cMO54eNMu41AecogWiR1gKpeNBdOkKkE5NTAdr2
	 Ww7Tt/rMUpIAWzMUyse2nMz/vAG30EsQmJvNPu3CItN9O81xI65PK7/OEaKZo4i2cKQAd
	 MI1RGBtlQk9WIU8ibtSJo9iYSozZwFvFdzj6DZAUqf/WPojMjl0OaWivB2XloClMIopgU
	 5IaWpWet7hsNbpIiapgMVWHYpLpYWyADQfFjXpu/njcS1vBU4yrimEldk73KbwK+hgpt/
	 LOeqWa74OOYh8UhUdGDleJdrLp6U06oxgdkPlKe0smhLyv2ubwl62mIK7ljhfuFKdkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=onNlbR5k;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E3DAD606A334;
	Tue, 22 Dec 2026 12:32:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3DAD606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=onNlbR5k
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=rs85A8ovJTcvjdosLlnaByaPrrbNvFGU7a
	3IXvv7BV0=; b=onNlbR5kjqGGwtzgzN8mkFKkSbdPCnx7EaqvXmRdmMHamfyddz
	UrTNzBHELf9g+nNruam78qbqsiafwjZKybLCZExxQiwl3NzZume59DIHY9JF4PyU
	KQVG0lqoDyKynxIy/4+b7VeqUJZVd9glN8RspUrjmq6gObbsq49/+IDJc=
Received: from xuqianhui.ustc.edu.cn (unknown [114.214.182.109])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgA3w0fNbSprd9GLAQ--.65S9;
	Tue, 22 Dec 2026 20:32:19 +0800 (CST)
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
Subject: [PATCH v3 07/11] ASoC: codecs: aw88461: use named delays and poll timeouts
Date: Tue, 22 Dec 2026 20:32:09 +0800
Message-ID: <20261222123213.1311302-8-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222123213.1311302-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261222123213.1311302-1-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgA3w0fNbSprd9GLAQ--.65S9
X-Coremail-Antispam: 1UD129KBjvJXoW3XFWfWFW7Ww4ftr1DurWktFb_yoWxXrWUpF
	yUGF98tr4vgrZxJr17XF1jq3ZYyr1kJFZ7uF9rKw4UKw1vyrWUJF45Jr45JF98uFyqq348
	Gws8GrWrJayavFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmjb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWDJVCq3wA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E
	87Iv6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64
	kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm
	72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkIwI
	1lc7CjxVAaw2AFwI0_Jw0_GFyl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_
	Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17
	CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_JFI_Gr1lIxAIcVC0
	I7IYx2IY6xkF7I0E14v26F4j6r4UJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcV
	C2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2Kfnx
	nUUI43ZEXa7IU5qJm5UUUUU==
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREJB2sptqZQbQAssd

The start/stop sequences spell out every delay and poll interval as a
number, which hides what they are for.

Give each delay, poll interval, and timeout a name that says which step it
belongs to, and name the range slack of the usleep_range() calls as well.
The values stay as they are: the output is muted for 10 ms before the
transmitter is turned off, the PLL wait is 100 ms, the ready wait 20 ms,
and both polls run every 2 ms.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
*** AI-assistance disclosure ***
This patch was prepared with the help of an LLM coding assistant.  The
author reviewed every line, checked every quoted claim against the tree,
and ran the gates quoted in the cover letter; the design decisions and
any errors are the author's.
---
 sound/soc/codecs/aw88461.c | 57 +++++++++++++++++++++++++++++---------
 1 file changed, 44 insertions(+), 13 deletions(-)

diff --git a/sound/soc/codecs/aw88461.c b/sound/soc/codecs/aw88461.c
index f993e557b310..6695098fa1b7 100644
--- a/sound/soc/codecs/aw88461.c
+++ b/sound/soc/codecs/aw88461.c
@@ -45,12 +45,33 @@
 #define AW88461_I2SSR_48KHZ	8
 #define AW88461_MUTE_VOL	1023
 #define AW88461_VOL_MIN_DB	(-9623)	/* 0.01 dB units */
+#define AW88461_FADE_STEP	64
 #define AW88461_NOISE_GATE	BIT(0)
 #define AW88461_PLL_LOCK		(BIT(4) | BIT(0))
 #define AW88461_BOOST_READY	BIT(9)
 #define AW88461_SWITCHING	BIT(8)
 #define AW88461_FAULTS		(BIT(11) | BIT(3) | BIT(1))
 
+#define AW88461_DELAY_SLACK_US		200
+#define AW88461_RESET_SETTLE_SLACK_US	500
+#define AW88461_MUTE_DELAY_SLACK_US	500
+#define AW88461_FADE_SLACK_US		10
+
+enum aw88461_delay_us {
+	AW88461_RESET_PULSE_DELAY_US	= 1000,
+	AW88461_RESET_SETTLE_DELAY_US	= 2000,
+	AW88461_SOFT_RESET_DELAY_US	= 1000,
+	AW88461_PWDN_DELAY_US		= 2000,
+	AW88461_AMPPD_DELAY_US		= 1000,
+	AW88461_TXEN_DELAY_US		= 1000,
+	AW88461_MUTE_DELAY_US		= 10000,
+	AW88461_FADE_IN_STEP_US		= 100,
+	AW88461_FADE_OUT_STEP_US	= 500,
+	AW88461_POLL_INTERVAL_US	= 2000,
+	AW88461_PLL_LOCK_TIMEOUT_US	= 100000,
+	AW88461_READY_TIMEOUT_US	= 20000,
+};
+
 struct aw88461 {
 	struct aw_device aw_dev;
 	struct gpio_desc *reset;
@@ -92,9 +113,11 @@ static void aw88461_hw_reset(struct aw88461 *amp)
 	if (!amp->reset)
 		return;
 	gpiod_set_value_cansleep(amp->reset, 1);
-	usleep_range(1000, 1200);
+	usleep_range(AW88461_RESET_PULSE_DELAY_US,
+		     AW88461_RESET_PULSE_DELAY_US + AW88461_DELAY_SLACK_US);
 	gpiod_set_value_cansleep(amp->reset, 0);
-	usleep_range(2000, 2500);
+	usleep_range(AW88461_RESET_SETTLE_DELAY_US,
+		     AW88461_RESET_SETTLE_DELAY_US + AW88461_RESET_SETTLE_SLACK_US);
 }
 
 static int aw88461_apply_seq(struct aw88461 *amp)
@@ -106,7 +129,8 @@ static int aw88461_apply_seq(struct aw88461 *amp)
 	ret = regmap_write(map, AW88461_ID, AW88461_SOFT_RESET);
 	if (ret)
 		return ret;
-	usleep_range(1000, 1200);
+	usleep_range(AW88461_SOFT_RESET_DELAY_US,
+		     AW88461_SOFT_RESET_DELAY_US + AW88461_DELAY_SLACK_US);
 	for (i = 0; i < amp->seq_len; i += 4) {
 		address = get_unaligned_le16(amp->seq + i);
 		value = get_unaligned_le16(amp->seq + i + 2);
@@ -196,14 +220,14 @@ static int aw88461_set_volume(struct aw88461 *amp, unsigned int attenuation)
 static int aw88461_fade(struct aw88461 *amp, int from, int to,
 			unsigned int delay_us)
 {
-	int step = from < to ? 64 : -64;
+	int step = from < to ? AW88461_FADE_STEP : -AW88461_FADE_STEP;
 	int ret;
 
 	while (from != to) {
 		ret = aw88461_set_volume(amp, from);
 		if (ret)
 			return ret;
-		usleep_range(delay_us, delay_us + 10);
+		usleep_range(delay_us, delay_us + AW88461_FADE_SLACK_US);
 		from = step > 0 ? min(from + step, to) : max(from + step, to);
 	}
 	return aw88461_set_volume(amp, to);
@@ -222,17 +246,19 @@ static int aw88461_stop(struct aw88461 *amp)
 	if (ret)
 		return aw88461_down(amp, ret);
 	ret = aw88461_fade(amp, AW88461_MUTE_VOL - amp->volume,
-			   AW88461_MUTE_VOL, 500);
+			   AW88461_MUTE_VOL, AW88461_FADE_OUT_STEP_US);
 	if (ret)
 		return aw88461_down(amp, ret);
 	ret = regmap_update_bits(map, AW88461_SYSCTRL, AW88461_HMUTE, AW88461_HMUTE);
 	if (ret)
 		return aw88461_down(amp, ret);
-	usleep_range(10000, 10500);
+	usleep_range(AW88461_MUTE_DELAY_US,
+		     AW88461_MUTE_DELAY_US + AW88461_MUTE_DELAY_SLACK_US);
 	ret = regmap_update_bits(map, AW88461_SYSCTRL, AW88461_TXEN, 0);
 	if (ret)
 		return aw88461_down(amp, ret);
-	usleep_range(1000, 1200);
+	usleep_range(AW88461_TXEN_DELAY_US,
+		     AW88461_TXEN_DELAY_US + AW88461_DELAY_SLACK_US);
 	ret = regmap_update_bits(map, AW88461_SYSCTRL,
 				 AW88461_AMPPD | AW88461_PWDN,
 				 AW88461_AMPPD | AW88461_PWDN);
@@ -256,12 +282,14 @@ static int aw88461_start(struct aw88461 *amp)
 	if (ret)
 		goto down;
 	amp->powered = true;
-	usleep_range(2000, 2200);
+	usleep_range(AW88461_PWDN_DELAY_US,
+		     AW88461_PWDN_DELAY_US + AW88461_DELAY_SLACK_US);
 	ret = regmap_read_poll_timeout(map, AW88461_SYSST, status,
 				       (status & AW88461_PLL_LOCK) == AW88461_PLL_LOCK ||
 				       (status & AW88461_FAULTS) ||
 				       !aw88461_active(amp),
-				       2000, 100000);
+				       AW88461_POLL_INTERVAL_US,
+				       AW88461_PLL_LOCK_TIMEOUT_US);
 	if (ret) {
 		dev_err(amp->aw_dev.dev, "PLL lock failed: %d, status %#x\n", ret, status);
 		goto down;
@@ -279,7 +307,8 @@ static int aw88461_start(struct aw88461 *amp)
 	ret = regmap_update_bits(map, AW88461_SYSCTRL, AW88461_AMPPD, 0);
 	if (ret)
 		goto down;
-	usleep_range(1000, 1200);
+	usleep_range(AW88461_AMPPD_DELAY_US,
+		     AW88461_AMPPD_DELAY_US + AW88461_DELAY_SLACK_US);
 	ret = regmap_read(map, AW88461_NGCTRL3, &noise_gate);
 	if (ret)
 		goto down;
@@ -290,7 +319,8 @@ static int aw88461_start(struct aw88461 *amp)
 				       (status & ready) == ready ||
 				       (status & AW88461_FAULTS) ||
 				       !aw88461_active(amp),
-				       2000, 20000);
+				       AW88461_POLL_INTERVAL_US,
+				       AW88461_READY_TIMEOUT_US);
 	if (ret) {
 		dev_err(amp->aw_dev.dev, "amplifier ready failed: %d, status %#x\n", ret, status);
 		goto down;
@@ -310,7 +340,8 @@ static int aw88461_start(struct aw88461 *amp)
 	if (ret)
 		goto down;
 	ret = aw88461_fade(amp, AW88461_MUTE_VOL,
-			   AW88461_MUTE_VOL - amp->volume, 100);
+			   AW88461_MUTE_VOL - amp->volume,
+			   AW88461_FADE_IN_STEP_US);
 	if (ret)
 		goto down;
 	return 0;
-- 
2.53.0

