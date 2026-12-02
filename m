Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796180549;
	b=S1Ic+heKcOpeWZoVJ6MTrVjFXSnZvxDagytDXRx92PqPTC8Jr7LJ2T9jZUmh+imXjHm7
	 MP1Uh3ch89guI2PFz+nTxlV6xmRuYuksvvFrOo7yVLkhrOVQVoLigd26U/jN/1YmOAfW/
	 mX2b4ZxRoYwGvFcVeBWV5iLQzJUTP3rbzCwwPcPykL/PDBqGmIw128bCAIHNGOemYtKxZ
	 9o2jV7LGXLgu3uMX2MBYRUn2+9p0aGuseigMSjzMko88a2+eyDVRrvzfCtUARJYoIjShm
	 6mc5CroHLHA1e5DyaBWZyBHJ0ROMaXuTassGhvIuR0XcG9Wh3BXs1QsT/UE5jcHkzhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796180549;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:
	 References:X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=GWZXrC7cWbdJK8gKqcPC8jcsjfd/9xk/I0gi7YuxPqk=;
	b=4LW1rcRN/Bp25UNVlCqfqjaVJgeZqeySbd1I+qBw61I9sABxmDgES0a9SK7qua4TWAeB
	 lexMBpncfQalTdgaPDS0J8DXv7pQgyuskT2YNUcwLNkVfUrJt2P9TCXfCx7N69umpFWbH
	 Mulb9cJOS5e8KXTAsrmwt77KksPOn94Y7Ifl0o/4PIRIUQiZ0/M7aKzgd5o5foLR1xPaQ
	 35ywfAAKoj2HdkH9zhryARmjUZtRNhO/e50aRA5PWQVfqPAhGsgktsRuuPHFaK2PUN+ed
	 Bk62mzGUQrngRNWJW2VLmxL40/xzrk/w35b3j3fDJQldessMWv3jB3qhGuKVHPC5pJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hust.edu.cn;
	spf=pass smtp.mailfrom=hust.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3ECFE606A323;
	Wed,  2 Dec 2026 03:02:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3ECFE606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hust.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hust.edu.cn
Received: from hust.edu.cn (unknown [172.16.0.52])
	by app2 (Coremail) with UTF8SMTP id IQEQrMB2Ww4@ig9rYakSAA--.2735S2;
	Wed, 02 Dec 2026 11:02:22 +0800 (CST)
Received: from [222.20.126.109] (unknown [222.20.126.109])
	by gateway (Coremail) with SMTP id _____wAHnRUYig9rJIg4AA--.32907S7;
	Wed, 02 Dec 2026 11:02:16 +0800 (CST)
From: Hanxiang Xu <xuhx@hust.edu.cn>
To: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] ALSA: hda/hdmi: take pcm_lock in the unlocked present_sense callers
Date: Wed, 02 Dec 2026 09:35:00 +0800
Message-ID: <20261202093500.1-1-xuhx@hust.edu.cn>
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
In-Reply-To: <20261202093500.1-1-xuhx@hust.edu.cn>
References: <20261202093500.1-1-xuhx@hust.edu.cn>
X-CM-TRANSID:IQEQrMB2Ww4@ig9rYakSAA--.2735S2
Authentication-Results: app2; spf=neutral smtp.mail=xuhx@hust.edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW7uFykJF4UWF1kZw1xtr1DZFb_yoW8Cr48pF
	n0gFZ3AanxJF1kZ393ua4Uu3s0ga4kCa15trs7Cw1rZF1jyr9YgwsFkw1FqF1jyr92yFsF
	qrW5Gay5C3WUAFJanT9S1TB71UUUUUJqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBqb7Iv0xC_tr1lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1ln4kS14v26r
	1Y6r17M2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx1l5I8C
	rVACY4xI64kE6c02F40Ex7xfMcIj64x0Y40En7xvr7AKxVW8Jr0_Cr1UMcIj6x8ErcxFaV
	Av8VW8uFyUJr1UMcIj6xkF7I0En7xvr7AKxVW8Jr0_Cr1UMcvjeVCFs4IE7xkEbVWUJVW8
	JwACjcxG0xvEwIxGrwCY02Avz4vE-syl42xK82IYc2Ij64vIr41l42xK82IY6x8ErcxFaV
	Av8VW8uFyUJr1UMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4l
	x2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrw
	CI42IY6xIIjxv20xvE14v26r4j6ryUMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI
	42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Gr0_Cr1lIxAIcVC2z2
	80aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU0Z0eJUUUUU==
X-CM-SenderInfo: bgsqjkayqyjmo6kx23oohg3hdfq/
Message-ID: <20261202013500.hnkTM3G699jerH7gE3cy17_TpJuwnNh-yXOrvG8DfH8@z>

hdmi_present_sense() parses the display ELD into the single shared
spec->temp_eld scratch buffer; the DRM notify and ELD repoll paths
hold spec->pcm_lock around it, but snd_hda_hdmi_generic_build_controls()
and snd_hda_hdmi_generic_resume() call it with only the per-pin lock.
Two pins parsed concurrently share one buffer while holding different
per-pin mutexes, so one pin's update_eld() copies the other pin's ELD
into its sink_eld and the unlocked slot-attach path races the
pcm_lock-protected PCM open/close state.

Take pcm_lock around the two call sites; the lock order
(pcm_lock -> per_pin->lock) is the one the existing callers already
use.

Cc: <stable@vger.kernel.org>
Signed-off-by: Hanxiang Xu <xuhx@hust.edu.cn>
---
 /home/xuhanxiang/project/race/verification/linux-7.4-rc5/sound/hda/codecs/hdmi/hdmi.c |  6 ++++--

diff --git a//home/xuhanxiang/project/race/verification/linux-7.4-rc5/sound/hda/codecs/hdmi/hdmi.c b//home/xuhanxiang/project/race/verification/linux-7.4-rc5/sound/hda/codecs/hdmi/hdmi.c
index 355fd3e..123672c 100644
--- a//home/xuhanxiang/project/race/verification/linux-7.4-rc5/sound/hda/codecs/hdmi/hdmi.c
+++ b//home/xuhanxiang/project/race/verification/linux-7.4-rc5/sound/hda/codecs/hdmi/hdmi.c
@@ -1958,7 +1958,8 @@
 		}
 
 		pin_eld->eld_valid = false;
-		hdmi_present_sense(per_pin, 0);
+		scoped_guard(mutex, &spec->pcm_lock)
+			hdmi_present_sense(per_pin, 0);
 	}
 
 	/* add channel maps */
@@ -2092,7 +2093,8 @@
 
 	for (pin_idx = 0; pin_idx < spec->num_pins; pin_idx++) {
 		struct hdmi_spec_per_pin *per_pin = get_pin(spec, pin_idx);
-		hdmi_present_sense(per_pin, 1);
+		scoped_guard(mutex, &spec->pcm_lock)
+			hdmi_present_sense(per_pin, 1);
 	}
 	return 0;
 }

-- 
2.43.0

