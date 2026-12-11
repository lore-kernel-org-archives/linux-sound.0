Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796961565;
	b=Tp8U3dG5ktWa8q+/G3S+zB0AqIzBu9GhoYyCF3MzemUI/lgFPvRhY3qnliUquqgA3BeU
	 r7iA5wYyoqua8aqcT1yZTElbsfSIqzX003IcbDM+pRy4xcwgv3dgs3hf+cURb9MpjcURd
	 tkbYBaTP23DyfHLBEPBq86Q3rN22nl8b+rLhc4z4AeLmOWqOAu5amTKWSGof86L1zcmCp
	 6QPacGkSwcGEFkO9cFFyJOgR2RU+IsIgQCtF9WeLEUaua7Gsc5y4B4F8efqhXfdIUcb5v
	 L+ZJMhJWHhPauhPbB99ocnVm4f50HsNc8bZWiuZzsQQkjaIYuVn8HSogGAMJjkF1ooA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961565;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=tWQNAncOrO3d0G6sICMUCIXtYhTW+2PoSTFs7YDY77Q=;
	b=FrFzjrJ8l8x89ggGTgYLLIs3qKqColCawmYpToBgCrviUH5yRYMKGt2PPaAMh/iVHdgm
	 +ojuXTUC/ZU2lHgfcbUcJB+1vHkoLgn33aOm+pawhqR9vfLJy2Gwsm5ZAJkygEDHy3NaN
	 GPlW0aBzkGuX58DkkSpu1GBuaVju+FoSKVQQ0PkEwuTECrf8VxzjTMqsnv9xldSQsZuk7
	 7Sp1V+dqzqDS5Zya5NvFQDSDdOkAa1p0CfAqU7OhfmFKPLYk+VMqYWGFcN/fRP2ScGv3j
	 /ipgpG+xfmNHiQ0TMbyEdFAHFsCpuCrip56PZhNV7AwCnJvIPqIpC8hXtE+zlgnTkaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b="Pf5W/ELV";
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E9744606A33E;
	Fri, 11 Dec 2026 03:59:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9744606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Pf5W/ELV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=tWQNAncOrO3d0G6sICMUCIXtYhTW+2PoST
	Fs7YDY77Q=; b=Pf5W/ELVi32mLigUfAFcw/XldUaCPTulOZquWsCf3Ob+hUtYPr
	EzWosePfr4dl/rahjZpKThuQoQnP765gy4xgCYBi4ewQPGMrBGmLY60QQOFZqJW6
	iKfjPpWmBa7eelfCzO9fq03K2basqv2ajw2Ic/yCzWeN2X2v7MSvdEruI=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.195.61])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgCH_jLsdBtrN51PAQ--.272S8;
	Fri, 11 Dec 2026 11:58:53 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: broonie@kernel.org
Cc: lgirdwood@gmail.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 06/10] ASoC: codecs: aw88461: use named delays and poll timeouts
Date: Fri, 11 Dec 2026 11:58:32 +0800
Message-ID: <20261211035836.2233433-7-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211035836.2233433-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261211035836.2233433-1-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgCH_jLsdBtrN51PAQ--.272S8
X-Coremail-Antispam: 1UD129KBjvJXoWxtFW5Gw4kZry5Kw4kAw4rGrg_yoW7KFW5pF
	yUJF98tr4qgrZ8JF1aqF4qq3WFy34xJFZ7WF9rtw4jyw1qy3y7tF45JrW5tFy3uFyDtw18
	Jws8G3yrGay3ZF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUm0b7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW7JVWDJwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E
	87Iv6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64
	kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm
	72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkIwI
	1lc7CjxVAaw2AFwI0_Jw0_GFyl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_
	Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17
	CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_JFI_Gr1lIxAIcVC0
	I7IYx2IY6xkF7I0E14v26F4j6r4UJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcV
	C2z280aVAFwI0_Gr0_Cr1lIxAIcVC2z280aVCY1x0267AKxVW8Jr0_Cr1UYxBIdaVFxhVj
	vjDU0xZFpf9x07b5fOcUUUUU=
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiARERB2sbNiQAUgBIs+

The start/stop sequences spelled out every delay and poll interval as a
number, which hides what they are for and where the values come from.

Give them names and take the vendor driver's values: the PLL and SYSST
polls are 10 attempts 2 ms apart and the output is muted for 5 ms before
the transmitter is turned off, so the PLL wait drops from 100 ms to 20 ms.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
*** AI-assistance disclosure ***
This patch was prepared with the help of an LLM coding assistant.  The
author reviewed every line, checked every quoted claim against the tree,
and ran the gates quoted in the cover letter; the design decisions and
any errors are the author's.

 sound/soc/codecs/aw88461.c | 40 +++++++++++++++++++++++++-------------
 1 file changed, 26 insertions(+), 14 deletions(-)

diff --git a/sound/soc/codecs/aw88461.c b/sound/soc/codecs/aw88461.c
index 6ee9568c8e5c..153ed9ba6041 100644
--- a/sound/soc/codecs/aw88461.c
+++ b/sound/soc/codecs/aw88461.c
@@ -50,6 +50,18 @@
  */
 #define AW88461_MUTE_VOL	1023
 #define AW88461_VOL_MIN_DB	(-9623)	/* 0.01 dB units */
+/* Delays and poll intervals, as in the vendor driver. */
+#define AW88461_POLL_US			2000
+#define AW88461_PLL_LOCK_TIMEOUT_US	20000
+#define AW88461_READY_TIMEOUT_US	20000
+#define AW88461_RESET_DELAY_US		1000
+#define AW88461_RESET_SETTLE_US		2000
+#define AW88461_PWDN_DELAY_US		2000
+#define AW88461_MUTE_DELAY_US		5000
+#define AW88461_TXEN_DELAY_US		1000
+#define AW88461_FADE_STEP		64
+#define AW88461_FADE_IN_STEP_US		100
+#define AW88461_FADE_OUT_STEP_US	500
 #define AW88461_NOISE_GATE	BIT(0)
 #define AW88461_PLL_LOCK		(BIT(4) | BIT(0))
 #define AW88461_BOOST_READY	BIT(9)
@@ -97,7 +109,7 @@ static int aw88461_apply_seq(struct aw88461 *amp)
 	ret = regmap_write(map, AW88461_ID, AW88461_SOFT_RESET);
 	if (ret)
 		return ret;
-	usleep_range(1000, 1200);
+	usleep_range(AW88461_RESET_DELAY_US, AW88461_RESET_DELAY_US + 200);
 	for (i = 0; i < amp->seq_len; i += 4) {
 		address = get_unaligned_le16(amp->seq + i);
 		value = get_unaligned_le16(amp->seq + i + 2);
@@ -171,9 +183,9 @@ static int aw88461_recover(struct aw88461 *amp, unsigned int status)
 	if (!amp->reset)
 		return aw88461_down(amp, -EIO);
 	aw88461_reset(amp);
-	usleep_range(1000, 1200);
+	usleep_range(AW88461_RESET_DELAY_US, AW88461_RESET_DELAY_US + 200);
 	gpiod_set_value_cansleep(amp->reset, 0);
-	usleep_range(2000, 2500);
+	usleep_range(AW88461_RESET_SETTLE_US, AW88461_RESET_SETTLE_US + 500);
 	amp->powered = false;
 	if (aw88461_apply_seq(amp))
 		return -EIO;
@@ -193,7 +205,7 @@ static int aw88461_set_volume(struct aw88461 *amp, unsigned int attenuation)
 static int aw88461_fade(struct aw88461 *amp, int from, int to,
 			unsigned int delay_us)
 {
-	int step = from < to ? 64 : -64;
+	int step = from < to ? AW88461_FADE_STEP : -AW88461_FADE_STEP;
 	int ret;
 
 	while (from != to) {
@@ -219,20 +231,20 @@ static int aw88461_stop(struct aw88461 *amp)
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
+	usleep_range(AW88461_MUTE_DELAY_US, AW88461_MUTE_DELAY_US + 500);
 	ret = regmap_update_bits(map, AW88461_SYSCTRL, AW88461_TXEN, 0);
 	if (ret)
 		return aw88461_down(amp, ret);
 	ret = regmap_update_bits(map, AW88461_SYSCTRL, AW88461_I2SEN, 0);
 	if (ret)
 		return aw88461_down(amp, ret);
-	usleep_range(1000, 1200);
+	usleep_range(AW88461_TXEN_DELAY_US, AW88461_TXEN_DELAY_US + 200);
 	ret = regmap_update_bits(map, AW88461_SYSCTRL,
 				 AW88461_AMPPD | AW88461_PWDN,
 				 AW88461_AMPPD | AW88461_PWDN);
@@ -256,12 +268,12 @@ static int aw88461_start(struct aw88461 *amp)
 	if (ret)
 		goto down;
 	amp->powered = true;
-	usleep_range(2000, 2200);
+	usleep_range(AW88461_PWDN_DELAY_US, AW88461_PWDN_DELAY_US + 200);
 	ret = regmap_read_poll_timeout(map, AW88461_SYSST, status,
 				       (status & AW88461_PLL_LOCK) == AW88461_PLL_LOCK ||
 				       (status & AW88461_FAULTS) ||
 				       !aw88461_active(amp),
-				       2000, 100000);
+				       AW88461_POLL_US, AW88461_PLL_LOCK_TIMEOUT_US);
 	if (ret) {
 		dev_err(amp->aw_dev.dev, "PLL lock failed: %d, status %#x\n", ret, status);
 		goto down;
@@ -279,7 +291,7 @@ static int aw88461_start(struct aw88461 *amp)
 	ret = regmap_update_bits(map, AW88461_SYSCTRL, AW88461_AMPPD, 0);
 	if (ret)
 		goto down;
-	usleep_range(1000, 1200);
+	usleep_range(AW88461_TXEN_DELAY_US, AW88461_TXEN_DELAY_US + 200);
 	ret = regmap_read(map, AW88461_NGCTRL3, &noise_gate);
 	if (ret)
 		goto down;
@@ -290,7 +302,7 @@ static int aw88461_start(struct aw88461 *amp)
 				       (status & ready) == ready ||
 				       (status & AW88461_FAULTS) ||
 				       !aw88461_active(amp),
-				       2000, 20000);
+				       AW88461_POLL_US, AW88461_READY_TIMEOUT_US);
 	if (ret) {
 		dev_err(amp->aw_dev.dev, "amplifier ready failed: %d, status %#x\n", ret, status);
 		goto down;
@@ -314,7 +326,7 @@ static int aw88461_start(struct aw88461 *amp)
 	if (ret)
 		goto down;
 	ret = aw88461_fade(amp, AW88461_MUTE_VOL,
-			   AW88461_MUTE_VOL - amp->volume, 100);
+			   AW88461_MUTE_VOL - amp->volume, AW88461_FADE_IN_STEP_US);
 	if (ret)
 		goto down;
 	return 0;
@@ -647,9 +659,9 @@ static int aw88461_probe(struct i2c_client *client)
 	ret = devm_add_action_or_reset(&client->dev, aw88461_reset, amp);
 	if (ret)
 		return ret;
-	usleep_range(1000, 1200);
+	usleep_range(AW88461_RESET_DELAY_US, AW88461_RESET_DELAY_US + 200);
 	gpiod_set_value_cansleep(amp->reset, 0);
-	usleep_range(2000, 2500);
+	usleep_range(AW88461_RESET_SETTLE_US, AW88461_RESET_SETTLE_US + 500);
 	ret = regmap_read(amp->aw_dev.regmap, AW88461_ID, &id);
 	if (ret)
 		return ret;
-- 
2.53.0

