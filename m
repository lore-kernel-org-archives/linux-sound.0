Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942755;
	b=S8TJTfI7AbK+m8ICxQKPqXhUvQjPBLuJKPWSbsPiMgxIdnectR++kMOaGiDWytBtEyjt
	 VeWLnj7YgRnDc4xO7iC5gz2LzYVNckrOuQ8lUE8yt0wrY6PvQTkywq1kJCkS71xV64itX
	 82WAVY4VJQFv9qfga7lFtD8RdP/VHfl2msoRRDcASNq0SjNh4RW780KNE4O0kc/OBBLgD
	 PdQyIhbr3Nihpp6Q+8y2+S8NsNywpwfkkeDxXNYCneAohgaOBCFBL2JEguI0Jge7uEpra
	 CDB4OMi8GGaHJIDJL1KsDPB4xSeqghpkNGNJHGb5D5lzFEXtNPVtJyEkdHylHcWChDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942755;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=Jq9soo6v7VPC2W88I/VXJ0A1RgE2qLlxJpXtefoUyvY=;
	b=NUEr0Lhl+oM7E+Qe51/clBjTQLpWABHatY4kLFl0h0YLM66jYEDF8WKCYmHUu3brvrfM
	 qDX1uL2i+m/tEtuzlw9MisJHT7a06nv1MXmOaybVnSjK6oq4AD1Mh30Y7mhhCV4jWofW9
	 w7T0Tdi4pihjjlmyNQ27erlE24kXls3WSxMcJJ1IGq/2Tt06y4ud0SdZNOVeovA0Cw8Qp
	 //Nnz8xuqNhp3HLRTtYrrZyS+tA55wURyIxstvcP1Kf+wjG+VlkioOwXBPKKTCpgAmQ2s
	 Fk2jK/4bBBXbQx9j4VrJlKG02dmbpLyP3GJXA+7iLomHxvyu8cfTTZFX7SehyId+RBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=uzMaKY7E;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E3D8A606A333;
	Tue, 22 Dec 2026 12:32:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3D8A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=uzMaKY7E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=Jq9soo6v7VPC2W88I/VXJ0A1RgE2qLlxJp
	XtefoUyvY=; b=uzMaKY7ER3bLWJ5cJlj1dzMU/90QtXH/Z3CFa5I2JeQDRF1asM
	j2B+bv9IyOlGJVTKnH80GnSmLzOuDfI15H/KneumQGnsb4TLp1p5t1j6ofijug7E
	+2RNdv7yci4rLEuFvdijKqA1E/53W/WS0e+XgOAmNbRiv3DzXJtngdEAE=
Received: from xuqianhui.ustc.edu.cn (unknown [114.214.182.109])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgA3w0fNbSprd9GLAQ--.65S5;
	Tue, 22 Dec 2026 20:32:16 +0800 (CST)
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
Subject: [PATCH v3 03/11] ASoC: codecs: aw88461: support boards without an RSTN line
Date: Tue, 22 Dec 2026 20:32:05 +0800
Message-ID: <20261222123213.1311302-4-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgA3w0fNbSprd9GLAQ--.65S5
X-Coremail-Antispam: 1UD129KBjvJXoWxCryUXw4rCF4kCw1rXF4xJFb_yoWrurWkpr
	13GFn0kFyqgr45ZrW5tF4xAa4FyrWftFWruFZ7Ww1UA3Z8XrZ0yFW5KayjqrW3Cr97KFyY
	qF43W3yruF4jyr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPGb7Iv0xC_KF4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUWwA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWDJVCq3wA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv
	6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c
	02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE
	4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7
	CjxVAaw2AFwI0_Jw0_GFyl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1l
	x2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14
	v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IY
	x2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87
	Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIF
	yTuYvjxU2TKZDUUUU
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREJB2sptqZQbQAosZ

RSTN can be tied high on a board, in which case there is no reset GPIO to
request.  Take the GPIO as optional, and skip the reset pulse in the probe
path when the line is absent; without that guard the probe would sleep
through a pulse that never happens for every amplifier on such a board.
The fault bits of SYSST are sticky in the chip: with a reset line pulse
it, and without one still replay the ACF register sequence, which starts
with the chip's software reset, restoring the I2S format computed in
hw_params() because a reset drops it.  Parking the amplifier on a fault
stays as before.

The same applies at shutdown: with a reset line the amplifier is held in
reset, but without one that call is a no-op and the transmitter and the
class-D stage would be left running across a reboot.  Run the stop
sequence instead, which is the only path that disables them in order.

Fixes: e316e097ee60 ("ASoC: codecs: aw88461: add the Awinic AW88461 speaker amplifier driver")
Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
*** AI-assistance disclosure ***
This patch was prepared with the help of an LLM coding assistant.  The
author reviewed every line, checked every quoted claim against the tree,
and ran the gates quoted in the cover letter; the design decisions and
any errors are the author's.
---
 sound/soc/codecs/aw88461.c | 47 ++++++++++++++++++++++++++------------
 1 file changed, 32 insertions(+), 15 deletions(-)

diff --git a/sound/soc/codecs/aw88461.c b/sound/soc/codecs/aw88461.c
index c1a8cf14157e..92d5e13351f1 100644
--- a/sound/soc/codecs/aw88461.c
+++ b/sound/soc/codecs/aw88461.c
@@ -78,6 +78,20 @@ static void aw88461_reset(void *data)
 	gpiod_set_value_cansleep(amp->reset, 1);
 }
 
+/*
+ * RSTN is optional: a board may tie it high, in which case there is no line
+ * to pulse.
+ */
+static void aw88461_hw_reset(struct aw88461 *amp)
+{
+	if (!amp->reset)
+		return;
+	gpiod_set_value_cansleep(amp->reset, 1);
+	usleep_range(1000, 1200);
+	gpiod_set_value_cansleep(amp->reset, 0);
+	usleep_range(2000, 2500);
+}
+
 static int aw88461_apply_seq(struct aw88461 *amp)
 {
 	struct regmap *map = amp->aw_dev.regmap;
@@ -147,17 +161,16 @@ static int aw88461_down(struct aw88461 *amp, int error)
 }
 
 /*
- * The fault bits of SYSST are sticky in the chip, so a hardware fault needs a
- * reset; the ACF register sequence and the I2S format computed in hw_params()
- * are replayed afterwards because the reset also drops them.
+ * The fault bits of SYSST are sticky in the chip.  With an RSTN line, pulse
+ * it; without one, replay the profile through its software reset, which is
+ * the only reset path left.  After either reset the ACF register sequence and
+ * the I2S format computed in hw_params() are replayed because the reset
+ * drops them.
  */
 static int aw88461_recover(struct aw88461 *amp, unsigned int status)
 {
 	dev_err(amp->aw_dev.dev, "amplifier fault, status %#x\n", status);
-	aw88461_reset(amp);
-	usleep_range(1000, 1200);
-	gpiod_set_value_cansleep(amp->reset, 0);
-	usleep_range(2000, 2500);
+	aw88461_hw_reset(amp);
 	amp->powered = false;
 	if (aw88461_apply_seq(amp))
 		return -EIO;
@@ -609,15 +622,16 @@ static int aw88461_probe(struct i2c_client *client)
 	amp->aw_dev.regmap = devm_regmap_init_i2c(client, &aw88461_regmap_config);
 	if (IS_ERR(amp->aw_dev.regmap))
 		return PTR_ERR(amp->aw_dev.regmap);
-	amp->reset = devm_gpiod_get(&client->dev, "reset", GPIOD_OUT_HIGH);
+	/* RSTN can be tied high on a board, so the line is optional. */
+	amp->reset = devm_gpiod_get_optional(&client->dev, "reset", GPIOD_OUT_HIGH);
 	if (IS_ERR(amp->reset))
 		return dev_err_probe(&client->dev, PTR_ERR(amp->reset), "reset GPIO unavailable\n");
-	ret = devm_add_action_or_reset(&client->dev, aw88461_reset, amp);
-	if (ret)
-		return ret;
-	usleep_range(1000, 1200);
-	gpiod_set_value_cansleep(amp->reset, 0);
-	usleep_range(2000, 2500);
+	if (amp->reset) {
+		ret = devm_add_action_or_reset(&client->dev, aw88461_reset, amp);
+		if (ret)
+			return ret;
+	}
+	aw88461_hw_reset(amp);
 	ret = regmap_read(amp->aw_dev.regmap, AW88461_ID, &id);
 	if (ret)
 		return ret;
@@ -639,7 +653,10 @@ static void aw88461_shutdown(struct i2c_client *client)
 
 	aw88461_cancel_work(amp);
 	guard(mutex)(&amp->lock);
-	aw88461_reset(amp);
+	if (amp->reset)
+		aw88461_reset(amp);
+	else
+		aw88461_stop(amp);
 }
 
 static const struct of_device_id aw88461_of_match[] = {
-- 
2.53.0

