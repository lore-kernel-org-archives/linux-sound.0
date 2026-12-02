Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.101.248.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181106;
	b=ksxjPCRFOy4Qazb6Tx8Y4solncLsI+u6ZLnoPaEEYoZFfV2v4Kl/oAe5dlaHux7qsn4C
	 jA5heCIv5m6Fxvj+82Vxvi1bZXZ4u/YpqWJue49diyhvH4QL68M+ckNcF1k3g3iTkMWHi
	 2OExPrgW1hP8Odfbqnim8NkefIYiPViSOpWh+mVsNG/lNWAAnqogFlwcrgIVfYp7tmHjm
	 00ACEVVIvWXCUbxBXeCDm1NQwzhw0Hs7t3ELdfaU1dCNM4qd7jLla8fsacsztHRhntI42
	 UvfzRAidvxfHRVIjzpZYDVVqdXiOHY2iSl70O78+bkj1HuoZ4vy/3NzZsV5LvTEEXqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181106;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=h7OUO4nOGBTbfXOcigue5MG9JiUaomKpUQAY3q7U0O8=;
	b=cunpe7aUCRqt4D7cZLXj8qN2Jv3bJ/JL+gznmnzYAikGhY8Q24h/BU1/+5wMR3cCpLwh
	 RQ6obiNSBpqvHNsVeh1/ggsK1HEFEZEgHx3WNiypB5dYOr+B5bkuVXeVSAApvLPQc+uG6
	 +P279iIx9AyFY8yzNevL0B3L+Yp15NDxcvuQXkcwMrFKeZjJcX3u7H066E+8kNo0sI9lq
	 g9qZoGDBh2O+SI46to2ZIBPGp2gA8ETjEpOhHiKM6xfK5KVTXqnDZh+fq/+JapkCUjGla
	 9bnJzDpeasoQRp3d+KdzDzzrjk03L1JlD8zOfUvz1LcTowdjoS7UP5kSsszeMm+MkmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hust.edu.cn;
	spf=pass smtp.mailfrom=hust.edu.cn;
	arc=none smtp.remote-ip=46.101.248.176
Received: from zg8tndyumtaxlji0oc4xnzya.icoremail.net (zg8tndyumtaxlji0oc4xnzya.icoremail.net [46.101.248.176])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9A31F606A31A;
	Wed,  2 Dec 2026 03:11:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A31F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hust.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hust.edu.cn
Received: from hust.edu.cn (unknown [172.16.0.52])
	by app1 (Coremail) with UTF8SMTP id IAEQrMDWHtBujA9remY4AA--.20668S2;
	Wed, 02 Dec 2026 11:11:42 +0800 (CST)
Received: from [222.20.126.109] (unknown [222.20.126.109])
	by gateway (Coremail) with SMTP id _____wAnzBX0iw9rvpE4AA--.26958S7;
	Wed, 02 Dec 2026 11:11:40 +0800 (CST)
From: Hanxiang Xu <xuhx@hust.edu.cn>
To: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] ALSA: vx: serialize pipe lifecycle against the threaded IRQ pipe walker
Date: Tue, 02 Dec 2026 10:10:06 +0800
Message-ID: <20261202101006.1-1-xuhx@hust.edu.cn>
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
X-CM-TRANSID:IAEQrMDWHtBujA9remY4AA--.20668S2
Authentication-Results: app1; spf=neutral smtp.mail=xuhx@hust.edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxAFy8Aw4kZr48ZFWDCF4rZrb_yoWrWFWxpF
	WDu3yUZrWxA3WIyrnrtwn5ZF13Aw1xKFWrKa1jk3WYvwnxK34YvayUAF1YvFWSkrW8CFyS
	vrZ3X34rG3s8AF7anT9S1TB71UUUUUJqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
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

vx_pcm_playback_close()/vx_pcm_capture_close() unpublish their pipes
from chip->playback_pipes[]/chip->capture_pipes[] and kfree them, while
vx_pcm_update_intr() -- running from the threaded IRQ handler -- walks
the same arrays unlocked and dereferences the pipes
(pipe->substream, pipe->prepared, pipe->running, and the DMA path via
vx_pseudo_dma_write/read).  pipe->prepared is set in vx_pcm_prepare()
and never cleared anywhere, so a merely prepared stream keeps the
transfer loop running across the close: the close side serializes with
the IRQ thread on chip->lock exactly at a chunk boundary, kfrees the
pipe there, and the next loop iteration reads the freed pipe.

Add a pcm_lock to struct vx_core and take it where pipes are
published, unpublished, freed, walked, and refcounted, with a uniform
pcm_lock -> chip->lock ordering (chip->lock is taken inside the held
pcm_lock by vx_send_msg() and the DMA transactions; nothing takes them
in the reverse order).  Also clear pipe->prepared on trigger STOP so a
stopped stream no longer enters the transfer loop.

Cc: <stable@vger.kernel.org>
Signed-off-by: Hanxiang Xu <xuhx@hust.edu.cn>
---
 include/sound/vx_core.h    | 1 +
 sound/drivers/vx/vx_core.c | 1 +
 sound/drivers/vx/vx_pcm.c  | 11 ++++++++++-
 3 files changed, 12 insertions(+), 1 deletion(-)

diff --git a/include/sound/vx_core.h b/include/sound/vx_core.h
index ca87fa6..f6abe53 100644
--- a/include/sound/vx_core.h
+++ b/include/sound/vx_core.h
@@ -151,6 +151,7 @@ struct vx_core {
 	const struct snd_vx_ops *ops;
 
 	struct mutex lock;
+	struct mutex pcm_lock;
 
 	unsigned int chip_status;
 	unsigned int pcm_running;
diff --git a/sound/drivers/vx/vx_core.c b/sound/drivers/vx/vx_core.c
index 52b9340..8f34267 100644
--- a/sound/drivers/vx/vx_core.c
+++ b/sound/drivers/vx/vx_core.c
@@ -789,6 +789,7 @@ struct vx_core *snd_vx_create(struct snd_card *card,
 	if (!chip)
 		return NULL;
 	mutex_init(&chip->lock);
+	mutex_init(&chip->pcm_lock);
 	chip->irq = -1;
 	chip->hw = hw;
 	chip->type = hw->type;
diff --git a/sound/drivers/vx/vx_pcm.c b/sound/drivers/vx/vx_pcm.c
index d9b9458..8d4fdf6 100644
--- a/sound/drivers/vx/vx_pcm.c
+++ b/sound/drivers/vx/vx_pcm.c
@@ -525,7 +525,8 @@ static int vx_pcm_playback_open(struct snd_pcm_substream *subs)
 	audio = subs->pcm->device * 2;
 	if (snd_BUG_ON(audio >= chip->audio_outs))
 		return -EINVAL;
-	
+
+	guard(mutex)(&chip->pcm_lock);
 	/* playback pipe may have been already allocated for monitoring */
 	pipe = chip->playback_pipes[audio];
 	if (! pipe) {
@@ -564,6 +565,7 @@ static int vx_pcm_playback_close(struct snd_pcm_substream *subs)
 
 	pipe = subs->runtime->private_data;
 
+	guard(mutex)(&chip->pcm_lock);
 	if (--pipe->references == 0) {
 		chip->playback_pipes[pipe->number] = NULL;
 		vx_free_pipe(chip, pipe);
@@ -749,6 +751,7 @@ static int vx_pcm_trigger(struct snd_pcm_substream *subs, int cmd)
 		vx_stop_pipe(chip, pipe);
 		vx_stop_stream(chip, pipe);
 		chip->pcm_running--;
+		pipe->prepared = 0;
 		pipe->running = 0;
 		break;
 	case SNDRV_PCM_TRIGGER_PAUSE_PUSH:
@@ -901,6 +904,8 @@ static int vx_pcm_capture_open(struct snd_pcm_substream *subs)
 	audio = subs->pcm->device * 2;
 	if (snd_BUG_ON(audio >= chip->audio_ins))
 		return -EINVAL;
+
+	guard(mutex)(&chip->pcm_lock);
 	err = vx_alloc_pipe(chip, 1, audio, 2, &pipe);
 	if (err < 0)
 		return err;
@@ -954,6 +959,8 @@ static int vx_pcm_capture_close(struct snd_pcm_substream *subs)
 	if (! subs->runtime->private_data)
 		return -EINVAL;
 	pipe = subs->runtime->private_data;
+
+	guard(mutex)(&chip->pcm_lock);
 	chip->capture_pipes[pipe->number] = NULL;
 
 	pipe_out_monitoring = pipe->monitoring_pipe;
@@ -1084,6 +1091,8 @@ void vx_pcm_update_intr(struct vx_core *chip, unsigned int events)
 	unsigned int i;
 	struct vx_pipe *pipe;
 
+	guard(mutex)(&chip->pcm_lock);
+
 #define EVENT_MASK	(END_OF_BUFFER_EVENTS_PENDING|ASYNC_EVENTS_PENDING)
 
 	if (events & EVENT_MASK) {
-- 
2.43.0

