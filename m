Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798087314;
	b=FYPHFkSvGMDWRmhRwG83bJ6MLENdT2Mk82RFlVMimQVXjq7Eyccm0nf1HJf9JQFib+pQ
	 zwsJcQT42cbSrjUnitHGaXhLDUzmypDtFnvjoKUgzjHCXIpxLUs+oqehDDEiLqttNdt3f
	 GFbshuEFNWNIE2yyrBwjKHnqnGfQLpFDkuPaxA1JSlpRP0p6vBwOzHPp1f68Ec7bt0b8Y
	 PpIR/DglrT/YDYOQazVhD2u4ApTEpnYaPnuo9DnyVcfhFohbDpVLRgSaqTj4cA/hIyMQ1
	 MMiVZP1L4rDl5zEjPPMG0v2bwPkk8W4phhno3i924Z7IRR2rJ4O3Q87o8QgnbTXvLyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798087314;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=a8pKWlE8JCYQ3U/+gXm6acYEAsTxBaI9CJwB2EvLDy8=;
	b=1A6Kv6pS/HNl/IKkA4ujWa4+V3phCbtWS+NqXQ5bZgPT9kicAjIUcRVuMnTRgGBvACLa
	 9DrnaPbxSG9cP9etx94biGGYAtE+QOc33rmO+oDq7v76JGZteo7WOnPVlYzIwGxX4X8i5
	 5nGKXHt6+jYScH98lLVgw31Sjtd0WWX83F3c28W4M51z0c6act5b6h3yp3C9+d5ih0kX/
	 uLXPY+nL8XNhEc6LF03ldsIdnljry/wNeQA2LlBap/ZKbDVhRCvyZWLTaS9LGMl+g+0LJ
	 egmupJvhxDF9TKF0tp9vdTc1G0j7CItFOCYxYHWje6InAwPD6yRGhDyjejhxFsWBpDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=r10nf8bA;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1FECD606A31A;
	Thu, 24 Dec 2026 04:41:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FECD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=r10nf8bA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:MIME-Version:Content-Transfer-Encoding; bh=a8pKWlE8JC
	YQ3U/+gXm6acYEAsTxBaI9CJwB2EvLDy8=; b=r10nf8bAoPR0OyOqTP6Ep3MWMA
	xhGlxfCaGsw+UCpsicNR7cwxDecmWobYkV8Hjle0DGBochOIkk8VsB3ORf2KcIPQ
	hhL7m7+7uIy2aFK6rrk8aB0KQ9ovRHGxZYgKOm8cSBSewaVJyT7hoWiiBPRS4Vy4
	Iwm9LpZbOv4mJ3uM4=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.189.190])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgDHU0h5oixrIOmUAQ--.2356S2;
	Thu, 24 Dec 2026 12:41:30 +0800 (CST)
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
Subject: [PATCH] ASoC: codecs: aw88461: power down when recovery replay fails
Date: Thu, 24 Dec 2026 12:41:29 +0800
Message-ID: <20261224044129.2437022-1-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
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
X-CM-TRANSID:3pYKCgDHU0h5oixrIOmUAQ--.2356S2
X-Coremail-Antispam: 1UD129KBjvJXoW7CFyUAr4rGF4UuF4kCry8Xwb_yoW8Wryfpr
	s5KFWqga4DKFyjyry5tr18Jay09ay7GFZag3WDJw1UAw18Xr109FZrGa17Way3CFZrKr1a
	vrW7JrWrAF45CFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9vb7Iv0xC_Zr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I
	8E87Iv6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI
	64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8Jw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkI
	wI1lc7CjxVAaw2AFwI0_Jw0_GFylc2xSY4AK67AK6r45MxAIw28IcxkI7VAKI48JMxC20s
	026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_
	JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14
	v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xva
	j40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JV
	W8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU8ED73UUUUU==
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREKB2srCCZrEwBfsU

When the profile replay in aw88461_recover() fails, the function returns
-EIO right after clearing amp->powered.  The amplifier can be left
un-muted and powered, and a later stop returns early because the driver
already marked it off.

Call aw88461_down(amp, -EIO) on that path so the amplifier is muted, the
transmitter is disabled, the volume is returned to mute, and the amplifier
is powered down before the error is reported.

Fixes: c3638c80c06f ("ASoC: codecs: aw88461: support boards without an RSTN line")
Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---

Applies on top of the aw88461 series merged into broonie/sound.git
for-7.5; the affected code is in commit c3638c80c06f.

*** AI-assistance disclosure ***
This patch was prepared with the help of an LLM coding assistant.  The
author reviewed every line and verified every quoted claim against the
tree; the design decisions and any errors are the author's.

 sound/soc/codecs/aw88461.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/codecs/aw88461.c b/sound/soc/codecs/aw88461.c
index c695ac221e25..4aef2cb455c1 100644
--- a/sound/soc/codecs/aw88461.c
+++ b/sound/soc/codecs/aw88461.c
@@ -204,7 +204,7 @@ static int aw88461_recover(struct aw88461 *amp, unsigned int status)
 	aw88461_hw_reset(amp);
 	amp->powered = false;
 	if (aw88461_apply_seq(amp))
-		return -EIO;
+		return aw88461_down(amp, -EIO);
 	if (amp->i2sctrl1)
 		regmap_update_bits(amp->aw_dev.regmap, AW88461_I2SCTRL1_REG,
 				   AW88461_I2SCTRL1_MASK, amp->i2sctrl1);
-- 
2.53.0

