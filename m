Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181324;
	b=XEYAlB8rJD3bQKonvEO4e7O5elfoLVj2plPTsT+bcOyF6JWtCYHaVmzlzxoJ49CWVY4F
	 hXK5BSJdT8iDeM9+cGqkmYS+2cNDt3y+xov3lEwYM7ivst9WAC0PAaF0AkY9Mfk9n46tb
	 V4p2R7MnwZL37gxoFGYzBFQux5pCUn5POLLs/eg00o+Q0kMQaQ1DDCsSMTrMfr0O6yts1
	 SLl26c/TPa1hgL+S0hvBnfik/DzcfwWaR7PSu+7JwLKXqYjEus+b/zFmq9iPvwAW187ml
	 Rtp9ElvpmIBsw+50h7h35H6hSfdJkaXkMDabdbS+5q0x3pkg8GfhmLPJEC9dBRwUdKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181324;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=SBY1uhN7EEYkLd3q+vsDDnRvyDj/ee0fCl2Fgolmh2I=;
	b=f+5Xif8njxFV3L0877xgtBqSHmQOa2c9R9GPRbxDJ3hZBdzewmzm8Cq6BqPZtlp7K37Y
	 ZcuAXZyOokSRfvDS0pnF4498RQO7y7qLm1z1CMFRsxpxBU7YYdkYpOWtU1fAzgMTgiHJw
	 AKfvEgUUeUq4guMEAkgcYPvBKDLunXMAUuM3FAMN4r1f3gSM3rGEK+5rNILk8M42rxU6D
	 DZMuipHFZ5K3wyzRJtsyjFVfpRI9O+rOe/fQlDJbp2Lo3Hw+Kl7QQHW/Bp+z8lGubZgvy
	 s5DPsCk+EpTjvCOXP1QYcR/nuS6EzJztExjs7NyeD3LFnej9pGS4M8FEssBYkmRlvDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hust.edu.cn;
	spf=pass smtp.mailfrom=hust.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4E0F5606A31A;
	Wed,  2 Dec 2026 03:15:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E0F5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hust.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hust.edu.cn
Received: from hust.edu.cn (unknown [172.16.0.52])
	by app1 (Coremail) with UTF8SMTP id IAEQrMAWXc5IjQ9rymw4AA--.7518S2;
	Wed, 02 Dec 2026 11:15:20 +0800 (CST)
Received: from [222.20.126.109] (unknown [222.20.126.109])
	by gateway (Coremail) with SMTP id _____wBX_BU3jQ9rGpg4AA--.26695S4;
	Wed, 02 Dec 2026 11:15:18 +0800 (CST)
From: Hanxiang Xu <xuhx@hust.edu.cn>
To: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] ALSA: emux: expose the hwdep device only after ports are initialized
Date: Tue, 2 Dec 2026 10:13:02 +0800
Message-ID: <20261202101302.1-1-xuhx@hust.edu.cn>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:IAEQrMAWXc5IjQ9rymw4AA--.7518S2
Authentication-Results: app1; spf=neutral smtp.mail=xuhx@hust.edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW7CFWUAw15JFW8uw1DXF4fXwb_yoW8AF1fpr
	1UK3s8u397Jr43Aw4UAF1YgayxCFy8Gay2yw4kZ34jyr98Cr4rX348tr12yF45KrW8Cay8
	WrW8Z3WkGFyfAF7anT9S1TB71UUUUUJqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBlb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1ln4kS14v26r
	1Y6r17M2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx1l5I8C
	rVACY4xI64kE6c02F40Ex7xfMcIj64x0Y40En7xvr7AKxVW8Jr0_Cr1UMcIj6x8ErcxFaV
	Av8VW8uFyUJr1UMcIj6xkF7I0En7xvr7AKxVW8Jr0_Cr1UMcvjeVCFs4IE7xkEbVWUJVW8
	JwACjcxG0xvEwIxGrwCY02Avz4vE-syl42xK82IYc2Ij64vIr41l42xK82IY6x8ErcxFaV
	Av8VW8uFyUJr1UMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4l
	x2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrw
	CI42IY6xIIjxv20xvE14v26F1j6w1UMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWxJVW8Jr1l
	IxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26F4j6r4UJwCI42IY6I
	8E87Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2KfnxnUUI43ZEXa7IUY7WrtUUUUU==
X-CM-SenderInfo: bgsqjkayqyjmo6kx23oohg3hdfq/

snd_emux_register() creates and registers the hwdep device
(snd_emux_init_hwdep() -> snd_card_register()) before
snd_emux_init_seq() fills emu->portptrs[], and ignores the init_seq()
return value.  A SNDRV_EMUX_IOCTL_MISC_MODE ioctl arriving inside that
window walks emu->portptrs[i]->ctrls[] with portptrs[i] == NULL and
causes a near-NULL kernel write (dynamically confirmed on v7.4-rc5);
a failed sequencer setup additionally leaves the already-registered
hwdep behind for the probe error path to free with possibly-open fds.

Initialize the ports (and OSS/virmidi) first and create the hwdep
device last, so the device only becomes visible to userspace after
everything its ioctls touch is initialized, and propagate the
snd_emux_init_seq() error.

Cc: <stable@vger.kernel.org>
Signed-off-by: Hanxiang Xu <xuhx@hust.edu.cn>
---

 sound/synth/emux/emux.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/sound/synth/emux/emux.c b/sound/synth/emux/emux.c
index 4352c57..518019e 100644
--- a/sound/synth/emux/emux.c
+++ b/sound/synth/emux/emux.c
@@ -107,18 +107,19 @@ int snd_emux_register(struct snd_emux *emu, struct snd_card *card, int index, ch
 	if (emu->sflist == NULL)
 		return -ENOMEM;
 
-	err = snd_emux_init_hwdep(emu);
-	if (err < 0)
-		return err;
-
 	snd_emux_init_voices(emu);
 
-	snd_emux_init_seq(emu, card, index);
+	if (snd_emux_init_seq(emu, card, index) < 0)
+		return -ENODEV;
 #if IS_ENABLED(CONFIG_SND_SEQUENCER_OSS)
 	snd_emux_init_seq_oss(emu);
 #endif
 	snd_emux_init_virmidi(emu, card);
 
+	err = snd_emux_init_hwdep(emu);
+	if (err < 0)
+		return err;
+
 	snd_emux_proc_init(emu, card, index);
 	return 0;
 }
-- 
2.43.0

