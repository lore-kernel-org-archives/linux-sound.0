Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796961544;
	b=eDdKFBScBE28P6pHE27pj/ZHIqg0sTGCFlt57BH1P8dkQd04tR/zKJDgb6rOEMPnDhqH
	 Q9OnWdLSfFLSc2ZqA9uXsp+hSZRHv25eGQCvI+14CI2NNCRzeSlhdv2CgNa+ks7r+So4N
	 B1LS/QzS9QV1S97/BaZx9rOYjWVhvsTwvUWkHfv5tlviKZGs7wIo2GshH5nxFRy5TPIy+
	 8gKSVy/7tmPWFyzAdkDgwvtec1UQ2WvQHh0ph+f5a5DTS2I6EdwygrHHfcae5NjG0ReGN
	 zhj2isfTSgne+uu4CjBYMD79Dr4WyVnbE05BcBD4z9BhG5URW8LcNEcR6Ejvx9OHAng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961544;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=IZLkKrqNRrhR+gr7pMbENd1o1fM+fqkqNO00qR1kbk8=;
	b=LPh2Th1lkWGO5KAgWxWofcZor3JwWB+b1Jwbv6X1qIs0ftI/u/XPwrZZWV4tGaBhopJq
	 ktca9UtprF/WJGjZmfATDjO7Ml+mpwHTi5OCineRtOmNkNk/UFy5JSrjgMpxCV1fPDzRi
	 k+f/dYp575ILHN6IevI9tdWIidJQj6Qi8kOE/yx5jg5kJ1v9szQ3vRA0ERKWPlBphVU6N
	 1YOCbilmdeeykiTGDYUYoX9OACUNnffI193VvnKN0pbKaiiHp3scHMzwyNxn6g9dRbL9F
	 EKLD0kDwOLGbdFssJkf3PwTDlqUVtHDRxb+/27oCTeNeT839XTqwccIy2hJAOOjgCqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=gpiCgb8H;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 94325606A31A;
	Fri, 11 Dec 2026 03:59:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94325606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=gpiCgb8H
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:MIME-Version:Content-Transfer-Encoding; bh=IZLkKrqNRr
	hR+gr7pMbENd1o1fM+fqkqNO00qR1kbk8=; b=gpiCgb8HFPddn72R7ct35UVgTZ
	L1i5WwkL7dYLMzBKI8cNM/ZCTdT9SkVxgI/E8GqIegL7EBSAzh9pkEB0UntJZsjx
	BpLj6D9FiL894FXyHWWKngYydd6H/XOzom9atyIFTetsoLfR50HpE0I1V7nTLAAn
	Mn2d94bPLPINe3bLA=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.195.61])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgCH_jLsdBtrN51PAQ--.272S2;
	Fri, 11 Dec 2026 11:58:37 +0800 (CST)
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
Subject: [PATCH 0/10] ASoC: aw88461: fixes and cleanups on top of the applied series
Date: Fri, 11 Dec 2026 11:58:26 +0800
Message-ID: <20261211035836.2233433-1-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgCH_jLsdBtrN51PAQ--.272S2
X-Coremail-Antispam: 1UD129KBjvJXoWxCrW8XrW5uF1rKrW5XFW5ZFb_yoW5Gr4xpF
	sxK3Z0ga1qgas8ZrZxAr48Aa40yrW8t3W5uF1vg34fA34YgFyFkFn0krsIga43Cr4vkF15
	uFWjgr98uF4Yy3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvGb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Ar0_tr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I
	8E87Iv6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI
	64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8Jw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkI
	wI1lc7CjxVAaw2AFwI0_Jw0_GFyl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr
	0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY
	17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcV
	C0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY
	6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa
	73UjIFyTuYvjxUqiFxDUUUU
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiARERB2sbNiQAUgBCs0

Marco reviewed the AW88461 series after Mark had applied it, so this is an
incremental set rather than a v4.  It fixes the two bugs he pointed
out (I2SEN is bit 6 of SYSCTRL, not bit 3 of I2SCTRL1 where 0b1000 is the
48 kHz code of I2SSR; and hw_params()/recover() wrote GENMASK(9, 0) of
I2SCTRL1, clobbering I2SMD), the binding problems (reset-gpios and
firmware-name are not mandatory, awinic,sync-flag is not rejected and the
DVDD supply is allowed), and the mixer ABI (a typed "PCM Playback Volume"
without the profile offset).  The remaining patches are the readability
items that came with the review: register/mask naming, named delays and
poll intervals, a simpler profile loader, dev_err_probe() in probe and
uniform error paths.

Deliberately not in this series: profile get/set and a "Playback Switch"
control (userspace ABI, better reviewed as one small set), and the
functional gaps - full rate/format support, set_tdm_slot(), the 48fs
I2SBCK mapping for 24-bit slots and CCO_MUX.  The target board runs 48 kHz
stereo I2S only, so none of that is exercised here; it will come as one
series that follows AW88261.  Moving the start/stop sequencing off the
trigger work item needs a hardware check (whether the PLL locks before BCK
starts when the amplifier is brought up from DAPM alone), which we have not
done yet, so the code is unchanged.

Qianhui Xu (10):
  ASoC: dt-bindings: awinic,aw88395: drop unneeded AW88461 constraints
  ASoC: codecs: aw88461: fix the I2S enable bit and the I2SCTRL1 writes
  ASoC: codecs: aw88461: support boards without RSTN and a default image
  ASoC: codecs: aw88461: drop the FW_LOADER select
  ASoC: codecs: aw88461: give the volume control a TLV and the usual name
  ASoC: codecs: aw88461: use named delays and poll timeouts
  ASoC: codecs: aw88461: simplify the profile loader
  ASoC: codecs: aw88461: use dev_err_probe() in the probe path
  ASoC: codecs: aw88461: keep the stop error paths uniform
  ASoC: codecs: aw88461: name registers and masks consistently

 .../devicetree/bindings/sound/awinic,aw88395.yaml  |  21 +-
 sound/soc/codecs/Kconfig                           |   1 -
 sound/soc/codecs/aw88461.c                         | 344 ++++++++------
 3 files changed, 196 insertions(+), 171 deletions(-)

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
*** AI-assistance disclosure ***
This series was prepared with the help of an LLM coding assistant.  The
author reviewed every line, checked every quoted claim against the tree,
and ran the gates quoted below; the design decisions and any errors are the
author's.

