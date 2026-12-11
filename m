Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796961564;
	b=Q0mcBTLkbTyRnQW+51lH1tMitM3UjsVOhtgqzJDCmHMbgEGU7/W2R6pEmnVi0aLb+YgJ
	 2wkRDbNVR9rn8tV8dwcnSapgVXpMJNO0tgdPAkq7V99T+aUbIRmL6MX12j3PXsA/TaisO
	 w4WBiFBcE05A13/sHVGb0IvukynCW+3i2D4OV2OLubQLhUhFbMiytyeTzY8cITsdBjY0z
	 XtKV2782xZNKwPaywLfAoqx3K2DIy9FeIbidioeUzBuQKjsiiqXhCqHShaiE+IsBEVFQO
	 h0BINpTYVLOYn9SuHuAbVrOmVlRmOBGjt5JYaJq4bGNz7kxlPO1oeK8eZrhYXs1c6Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961564;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=Tfx+7OFRvlbTzm42PrZKjJ5ySw0b+8Zz8qfjIgzI008=;
	b=TEV1jFZ90cBxCz+Q8TVI5l4WJ1kkfghwUWP4RXe3mKJ5wq415QP3C4z1b6Pvza5HH09R
	 oBEC8InP87Q6NF/9Ok14RnUhSuYy8ajlFzeunRyKxP88T5weg94ynj2pqzQhYjkjOnbsi
	 P7mm/2bQPVFQfbR2nhPUPIgzAEo/W3a8IvKdqwJ2c2K4RRL/bGw6umY9CML6Dlw+6J6a0
	 WGAOhuS+31TeCP3PgSsDFHnuvfcRE7XuhFgHts35aAYTlPY+9gRyfld4HHbI+ottCaNjR
	 SICqcg701sDSRU0VjayySddU+0M5EzyWpIhRHxlc5TI/IC2G1EaKougjvIc4pCfYi3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=k9jXmj2E;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E976D606A682;
	Fri, 11 Dec 2026 03:59:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E976D606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=k9jXmj2E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=Tfx+7OFRvlbTzm42PrZKjJ5ySw0b+8Zz8q
	fjIgzI008=; b=k9jXmj2E0sJ/1IqaH5oI6lLzZHCHmN30f+jcqb4+hW6R0dJ9Jc
	rCUFo3tUBeLYByphrquwc7EGSfhijpT98fwlqjwMMEFY9FFydQJpk57BMH4IQPnA
	h71C1wa9Lg7GBev338ecxVVy5VNhfLafv/jq/ciFa5rJZ/7m0cObhp0JU=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.195.61])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgCH_jLsdBtrN51PAQ--.272S11;
	Fri, 11 Dec 2026 11:58:55 +0800 (CST)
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
Subject: [PATCH 09/10] ASoC: codecs: aw88461: keep the stop error paths uniform
Date: Fri, 11 Dec 2026 11:58:35 +0800
Message-ID: <20261211035836.2233433-10-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgCH_jLsdBtrN51PAQ--.272S11
X-Coremail-Antispam: 1UD129KBjvJXoWxXF4DArW5Gr4fXr4UJw43ZFb_yoW5CF4kpF
	y5JF98JrZIgrs8Jr1YqF1UX3ZY9rWxtFs7uFZrKw1vyw1vyrWSvF47Jr4UXFW3GFWkKr1U
	CFs8GrWrGay5ZFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUm0b7Iv0xC_Zr1lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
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
	vjDU0xZFpf9x07j5cTPUUUUU=
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiARERB2sbNiQAUgBLs9

aw88461_stop() mixed returns with the goto used by the rest of the power
sequences and ended with a ternary that only saved two lines.  Use the same
'down' label everywhere and give the fade arguments names that say what
they are.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
*** AI-assistance disclosure ***
This patch was prepared with the help of an LLM coding assistant.  The
author reviewed every line, checked every quoted claim against the tree,
and ran the gates quoted in the cover letter; the design decisions and
any errors are the author's.

 sound/soc/codecs/aw88461.c | 29 +++++++++++++++++------------
 1 file changed, 17 insertions(+), 12 deletions(-)

diff --git a/sound/soc/codecs/aw88461.c b/sound/soc/codecs/aw88461.c
index 7dabe5e8242f..8b8b1b3e35ad 100644
--- a/sound/soc/codecs/aw88461.c
+++ b/sound/soc/codecs/aw88461.c
@@ -202,20 +202,21 @@ static int aw88461_set_volume(struct aw88461 *amp, unsigned int attenuation)
 				  min(attenuation, (unsigned int)AW88461_MUTE_VOL));
 }
 
-static int aw88461_fade(struct aw88461 *amp, int from, int to,
+static int aw88461_fade(struct aw88461 *amp, int start, int target,
 			unsigned int delay_us)
 {
-	int step = from < to ? AW88461_FADE_STEP : -AW88461_FADE_STEP;
+	int increment = start < target ? AW88461_FADE_STEP : -AW88461_FADE_STEP;
 	int ret;
 
-	while (from != to) {
-		ret = aw88461_set_volume(amp, from);
+	while (start != target) {
+		ret = aw88461_set_volume(amp, start);
 		if (ret)
 			return ret;
 		usleep_range(delay_us, delay_us + 10);
-		from = step > 0 ? min(from + step, to) : max(from + step, to);
+		start = increment > 0 ? min(start + increment, target)
+				      : max(start + increment, target);
 	}
-	return aw88461_set_volume(amp, to);
+	return aw88461_set_volume(amp, target);
 }
 
 static int aw88461_stop(struct aw88461 *amp)
@@ -229,26 +230,30 @@ static int aw88461_stop(struct aw88461 *amp)
 	ret = regmap_update_bits(map, AW88461_SYSCTRL,
 				 AW88461_ULS_HMUTE, AW88461_ULS_HMUTE);
 	if (ret)
-		return aw88461_down(amp, ret);
+		goto down;
 	ret = aw88461_fade(amp, AW88461_MUTE_VOL - amp->volume,
 			   AW88461_MUTE_VOL, AW88461_FADE_OUT_STEP_US);
 	if (ret)
-		return aw88461_down(amp, ret);
+		goto down;
 	ret = regmap_update_bits(map, AW88461_SYSCTRL, AW88461_HMUTE, AW88461_HMUTE);
 	if (ret)
-		return aw88461_down(amp, ret);
+		goto down;
 	usleep_range(AW88461_MUTE_DELAY_US, AW88461_MUTE_DELAY_US + 500);
 	ret = regmap_update_bits(map, AW88461_SYSCTRL, AW88461_TXEN, 0);
 	if (ret)
-		return aw88461_down(amp, ret);
+		goto down;
 	ret = regmap_update_bits(map, AW88461_SYSCTRL, AW88461_I2SEN, 0);
 	if (ret)
-		return aw88461_down(amp, ret);
+		goto down;
 	usleep_range(AW88461_TXEN_DELAY_US, AW88461_TXEN_DELAY_US + 200);
 	ret = regmap_update_bits(map, AW88461_SYSCTRL,
 				 AW88461_AMPPD | AW88461_PWDN,
 				 AW88461_AMPPD | AW88461_PWDN);
-	return ret ? aw88461_down(amp, ret) : 0;
+	if (ret)
+		goto down;
+	return 0;
+down:
+	return aw88461_down(amp, ret);
 }
 
 static bool aw88461_active(struct aw88461 *amp)
-- 
2.53.0

