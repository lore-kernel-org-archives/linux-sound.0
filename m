Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.75.44.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796180946;
	b=B+6ccozAUHP3DHLJTK/f4bOodqvIfkCzEYRXymm8D3uXY00N2+UMEtuBdBvAD6TIV2sA
	 tUqjitmAoSZkRr6YRTZN/zxxrL2oRXslUtaCQVX8XpA2tig8myw6Bcv8tP/riMti6vvA0
	 0CwbmwFP3yYgaRSECE6RAwIic0hxujlsILpRH2fiRSDkmK0BGPdYthP/EHRTVySzXTZMn
	 De1RFT+kleVSmGe/lm+AUVG1sLyc8G3gjFMkC9QhXT4XKuAr+zvT0fZZvrVPOZxJaVKcE
	 axziwb+VfIH+OlvqCuxGpOBfT7h7kubxfdV6d3uDFzt9tZnWP/Ki9cyEY9d7A7fDgCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796180946;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=d9efCsGdOY7050JpzyMiDuSmR8fgewMruUBPpp7sNj4=;
	b=ADmDRokKqcMHr2EbbU3wAI6NurGa7WjFml9H8bXD6gDEVYXpKzvBN73Lo3beCoYbXSoo
	 7WjRolp4DPIkO0yvjZxGTdyUW44utlUshiiWb+DF4ASJZ2oSnAamjZ3FfmWEN5bu3gxW8
	 S0YRlB79+HQAKZN01jxtKxaY9PPf2ZMtzqy38VwAL9bCiXdmwPqDUOxGBHTzurSbxzOfA
	 8nO/p4tMR94f67xZj8BdnHKvqkgrsqvFL1yr/jQ5cwhbQ6mXuU2z2LG93x7zy5WTzJkbY
	 O3eNwqI8w7P2sHCCuSdgahw8j54SMqG5DNT6EIG7jJ6RcCQTvVO/Hlh7t9OUFuXO3Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hust.edu.cn;
	spf=pass smtp.mailfrom=hust.edu.cn;
	arc=none smtp.remote-ip=13.75.44.102
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.75.44.102])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A3AB2606A322;
	Wed,  2 Dec 2026 03:09:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3AB2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hust.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hust.edu.cn
Received: from hust.edu.cn (unknown [172.16.0.52])
	by app2 (Coremail) with UTF8SMTP id IQEQrMDmzRDOiw9rTa0SAA--.39823S2;
	Wed, 02 Dec 2026 11:09:02 +0800 (CST)
Received: from [222.20.126.109] (unknown [222.20.126.109])
	by gateway (Coremail) with SMTP id _____wA32zwhiw9rhI04AA--.32988S7;
	Wed, 02 Dec 2026 11:08:56 +0800 (CST)
From: Hanxiang Xu <xuhx@hust.edu.cn>
To: Johannes Berg <johannes@sipsolutions.net>, Takashi Iwai <tiwai@suse.com>
Cc: linuxppc-dev@lists.ozlabs.org, linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] ALSA: aoa: i2sbus: serialize codec_list and pcm check-and-free sequences
Date: Tue, 02 Dec 2026 10:35:00 +0800
Message-ID: <20261202103500.6-1-xuhx@hust.edu.cn>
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
X-CM-TRANSID:IQEQrMDmzRDOiw9rTa0SAA--.39823S2
Authentication-Results: app2; spf=neutral smtp.mail=xuhx@hust.edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxuF13JrWfWr1UKry5Ar43ZFb_yoW5XrWrp3
	9Yga45JryDJ3WxZ3Z3XF1Uuan5Wry8J3WUW347G3Z8Kr48CrW8Was0y34jyFn3CrW0ka1q
	va4YqFWxJr45uaDanT9S1TB71UUUUjUqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmKb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1ln4kS14v26r
	1Y6r17M2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx1l5I8C
	rVACY4xI64kE6c02F40Ex7xfMcIj64x0Y40En7xvr7AKxVW8Jr0_Cr1UMcIj6x8ErcxFaV
	Av8VW8uFyUJr1UMcIj6xkF7I0En7xvr7AKxVW8Jr0_Cr1UMcvjeVCFs4IE7xkEbVWUJVW8
	JwACjcxG0xvEwIxGrwCY1x0262kKe7AKxVWUAVWUtwCY02Avz4vE-syl42xK82IYc2Ij64
	vIr41l42xK82IY6x8ErcxFaVAv8VW8uFyUJr1UMxC20s026xCaFVCjc4AY6r1j6r4UMxCI
	bckI1I0E14v26r1Y6r17MI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_Jr
	I_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v2
	6F1j6w1UMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWxJVW8Jr1lIxAIcVCF04k26cxKx2IYs7
	xG6r1j6r1xMIIF0xvEx4A2jsIE14v26F4j6r4UJwCI42IY6I8E87Iv6xkF7I0E14v26r4j
	6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUv3fHDUUUU
X-CM-SenderInfo: bgsqjkayqyjmo6kx23oohg3hdfq/

i2sbus_detach_codec() manipulates dev->codec_list without any lock
and ends in an unlocked check-then-free:
"if (list_empty(&dev->codec_list) && dev->pcm)
snd_device_free(dev->pcm->card, dev->pcm)".  The callers hold device
locks that do not serialize against each other: codec drivers detach
from i2c driver context (each holding its own i2c client lock) while
bus removal runs from soundbus/macio context, and a bus can host two
codecs (MAX_CODECS_PER_BUS).  Two concurrent codec detaches therefore
both pass the dev->pcm check before either clears it and both run
snd_device_free() on the same pcm, double-freeing it (the second call
also walks card->devices while the first is freeing the snd_device
wrapper).

Serialize attach/detach with a mutex and claim dev->pcm before
calling snd_device_free() so a concurrent detach cannot re-enter the
free.

Cc: <stable@vger.kernel.org>
Signed-off-by: Hanxiang Xu <xuhx@hust.edu.cn>
---
 sound/aoa/soundbus/i2sbus/pcm.c | 22 +++++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/sound/aoa/soundbus/i2sbus/pcm.c b/sound/aoa/soundbus/i2sbus/pcm.c
index 63004ece94f9333eaacdeb9ed2fb7298743d2e45..3fbc34a247988d7a0de7edb7dcd16b266880653d 100644
@@ -862,6 +862,8 @@
 	struct i2sbus_dev *i2sdev = soundbus_dev_to_i2sbus_dev(dev);
 	struct codec_info_item *cii;
 
+	guard(mutex)(&i2sbus_pcm_mutex);
+
 	if (!dev->pcmname || dev->pcmid == -1) {
 		printk(KERN_ERR "i2sbus: pcm name and id must be set!\n");
 		return -EINVAL;
@@ -1018,10 +1020,18 @@ static void i2sbus_private_free(struct snd_pcm *pcm)
 	return err;
 }
 
+/*
+ * codec attach/detach (i2c driver context) and bus removal
+ * (soundbus/macio context) hold different device locks; serialize the
+ * codec_list and dev->pcm sequences between them.
+ */
+static DEFINE_MUTEX(i2sbus_pcm_mutex);
+
 void i2sbus_detach_codec(struct soundbus_dev *dev, void *data)
 {
 	struct codec_info_item *cii = NULL, *i;
 
+	guard(mutex)(&i2sbus_pcm_mutex);
 	list_for_each_entry(i, &dev->codec_list, list) {
 		if (i->codec_data == data) {
 			cii = i;
@@ -1035,7 +1045,13 @@ void i2sbus_detach_codec(struct soundbus_dev *dev, void *data)
 	}
 	/* no more codecs, but still a pcm? */
 	if (list_empty(&dev->codec_list) && dev->pcm) {
+		struct snd_pcm *pcm = dev->pcm;
+		struct snd_card *card = pcm->card;
+
+		/* claim before freeing: a concurrent detach_codec() must not
+		 * re-enter snd_device_free() on the same pcm */
+		dev->pcm = NULL;
 		/* the actual cleanup is done by the callback above! */
-		snd_device_free(dev->pcm->card, dev->pcm);
-	}
-}
+		snd_device_free(card, pcm);
+	}
+}
-- 
2.43.0

