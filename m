Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796961565;
	b=1fytqwIqehbsM9iWvD7IO/pHI9IM1TW1uDHC+MB7nl73btSh/HxQnCU4XmtRHx1lcVnJ
	 Pqsq4oJL89TpD+2m9qGJFG5u5r10eBGVt5OHD8MwL3QcUg18TDiRMb/CyAtFNjDCyilbC
	 eiVMh1ZvOTa1S0pu1QtlbDoDt1nEPY5VVn35VR1aKYYGWmLqfmZJbS2n0leUF+F+l75ou
	 CvkP9nwkOMNUMWqj5SabsQES5l8N/apd5gQCKllXj10nZKRif612mwVJrYQQHaVJt2iEv
	 uJotstqfSsf8PVfkePWx9k2tcc9oriIYPjWXQCwrovTlTU6AtG4itMG9h3e2JsWTqrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961565;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=ePFB3a2IBdhbNVttKXGkha0qcXgqs6tq4ZH8G7PaWEQ=;
	b=F3nau1ah8azLBPsOnV0ytX2EQIk2IsWjtP2NqpKNo3pdf0R4Mw1wKY34BH6YmAMXSuHR
	 ZiYzRjpvCBLz4KUDRcs3L5cXDd+T0hsYc1Oj5z3rtL9tWzEm1MfLDrQj4t9RWtV9GreaK
	 972zxIEdBROFUPUiuCYx+vRIJbf80xyfp8wcqhCRiprOecAXaYgzm24GrNoo8Xafz0b9a
	 9VEg5h4URIFAYVNppRhlxpbjxab7ObDW2/t8Ph55lxFNUM4ThgFD5SWCCL6DPuYB/s3v/
	 XvgKMb7vQ/CEWTIADoXn4e0913gnBvbDxwX2XIP25Nee3Dinhl/aaRKJV9BmZYjpwwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=TicmbSyD;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 21705606A33B;
	Fri, 11 Dec 2026 03:59:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21705606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=TicmbSyD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=ePFB3a2IBdhbNVttKXGkha0qcXgqs6tq4Z
	H8G7PaWEQ=; b=TicmbSyD1TmFNdgWvR9VG/ZfOaUX2NhYJz9VFkHJ6C50VZAoLg
	d2ZK2YyY0/rYQSREvN1zSRVf15pvD1Dw49LYGos4QYPLXJFJa5tCHgds60J/QA+w
	7qhybdWST35YrbBWiGPUWoWsuO6NJJ9GsJ4HDbmEWYUuCxrNACg03xHR0=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.195.61])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgCH_jLsdBtrN51PAQ--.272S5;
	Fri, 11 Dec 2026 11:58:48 +0800 (CST)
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
Subject: [PATCH 03/10] ASoC: codecs: aw88461: support boards without RSTN and a default image
Date: Fri, 11 Dec 2026 11:58:29 +0800
Message-ID: <20261211035836.2233433-4-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgCH_jLsdBtrN51PAQ--.272S5
X-Coremail-Antispam: 1UD129KBjvJXoWxJF17tFykJw17uF1rJFWDArb_yoW5CF4rpF
	4qkFs0kFWDKr18C3yUXF4UA3Za9wsxtFsrua4jgw1qy3WDtr92qF4jkw15tFs3uF92gF15
	trW7KrWruFW5Zw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPlb7Iv0xC_Zr1lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUWwA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW7JVWDJwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIE
	c7CjxVAFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I
	8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCF
	s4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACI402YVCY1x02628vn2kIc2xKxwCY1x
	0262kKe7AKxVWUtVW8ZwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC2
	0s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI
	0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv2
	0xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2js
	IE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZF
	pf9x07je6wZUUUUU=
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiARERB2sbNiQAUgBFsz

RSTN may be tied high on a board and the ACF image has a well known name,
so request both the GPIO and the firmware with a fallback like the other
Awinic drivers do.  A fault cannot be recovered without the reset line
since the fault bits of SYSST are sticky, so park the amplifier instead.

The part has a DVDD pin; enable the supply when the board describes it.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
*** AI-assistance disclosure ***
This patch was prepared with the help of an LLM coding assistant.  The
author reviewed every line, checked every quoted claim against the tree,
and ran the gates quoted in the cover letter; the design decisions and
any errors are the author's.

 sound/soc/codecs/aw88461.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/sound/soc/codecs/aw88461.c b/sound/soc/codecs/aw88461.c
index 45e0e6f83655..e921069203e3 100644
--- a/sound/soc/codecs/aw88461.c
+++ b/sound/soc/codecs/aw88461.c
@@ -12,6 +12,7 @@
 #include <linux/mutex.h>
 #include <linux/property.h>
 #include <linux/regmap.h>
+#include <linux/regulator/consumer.h>
 #include <linux/string.h>
 #include <linux/unaligned.h>
 #include <linux/workqueue.h>
@@ -28,6 +29,7 @@
 #define AW88461_I2SCTRL1		0x06
 #define AW88461_NGCTRL3		0x5e
 #define AW88461_CHIP_ID		0x2308
+#define AW88461_ACF_FILE	"aw88461_acf.bin"
 #define AW88461_SOFT_RESET	0x55aa
 #define AW88461_PWDN		BIT(0)
 #define AW88461_AMPPD		BIT(1)
@@ -157,6 +159,9 @@ static int aw88461_down(struct aw88461 *amp, int error)
 static int aw88461_recover(struct aw88461 *amp, unsigned int status)
 {
 	dev_err(amp->aw_dev.dev, "amplifier fault, status %#x\n", status);
+	/* The fault bits are sticky: without RSTN there is no way to clear them. */
+	if (!amp->reset)
+		return aw88461_down(amp, -EIO);
 	aw88461_reset(amp);
 	usleep_range(1000, 1200);
 	gpiod_set_value_cansleep(amp->reset, 0);
@@ -350,7 +355,7 @@ static int aw88461_load_profile(struct aw88461 *amp)
 
 	ret = device_property_read_string(aw_dev->dev, "firmware-name", &name);
 	if (ret)
-		return ret;
+		name = AW88461_ACF_FILE;
 	ret = request_firmware(&fw, name, aw_dev->dev);
 	if (ret)
 		return ret;
@@ -619,7 +624,11 @@ static int aw88461_probe(struct i2c_client *client)
 	amp->aw_dev.regmap = devm_regmap_init_i2c(client, &aw88461_regmap_config);
 	if (IS_ERR(amp->aw_dev.regmap))
 		return PTR_ERR(amp->aw_dev.regmap);
-	amp->reset = devm_gpiod_get(&client->dev, "reset", GPIOD_OUT_HIGH);
+	ret = devm_regulator_get_enable_optional(&client->dev, "dvdd");
+	if (ret)
+		return dev_err_probe(&client->dev, ret, "failed to enable the DVDD supply\n");
+	/* RSTN can be tied high on a board, so the line is optional. */
+	amp->reset = devm_gpiod_get_optional(&client->dev, "reset", GPIOD_OUT_HIGH);
 	if (IS_ERR(amp->reset))
 		return dev_err_probe(&client->dev, PTR_ERR(amp->reset), "reset GPIO unavailable\n");
 	ret = devm_add_action_or_reset(&client->dev, aw88461_reset, amp);
-- 
2.53.0

