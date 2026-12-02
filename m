Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=132.226.202.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181085;
	b=YbdHGAo9RcIhEhV+I88AXZ5uLfRcbRIcLGPMQq0SLz7w2HJUJEyRtNVhvA/zgXADgnHe
	 CliPVUeP0vme+Ty3UzDR9xK0MUkEhRgXf8nlTMQLnwhHoxLVWh6+RzHrJQEwFdsrcA9KC
	 OTMlBzvRzp9yi13O4Mi1jJbIrqJsxo+o2Op+wDwb6HLGO4xGRRl6Cy7vk9AwSDoZFSwQ9
	 KCjru/AKSk3seU6K2iE7+B65ImAWwLMklzfMRnL5ukw3ucfbWTKd2NtKPDgPqLDyz7UkB
	 eiCPqymLxCGKz0opaDLoZFLGXcqSDKvbHSSXLzZoe1EmnDVV9IDOfrkD6ANHVoZ23GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181085;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=KWPzk5uvDl+Bb0W1Zp1V0shlfBtFJnPS8g6Nsjo9QIM=;
	b=HobADww6Zf3g9LklVg7B3HVDDcHBltkZJ1BnaXfyd1t1NO8IQbR2fs5V8nFIJ/cm0SFs
	 R6YMf9yqoGYr1vKEN8gO7KIZPPfqfe6Bxdc3keKShGblBmJ80bbIhoyFyiu2uY2h9Pner
	 OI2q5IRn8j1VPYU8kusiBaNcHkllS8MLDWhBYNs3vBr3Oo6YRnAx2CdSNyyz/6pYTWr+j
	 lm/bAyPtj6EPp56YeDTpMqAz8f3/lArSHxJ4y/X6U2UHQnOh381oKNy8kXzz0UIG4kDAU
	 /dwIxxDO6AZX3LHe9NuTAsErzpHNBsZeYxRI+tLljtfqWVHfelwAVRsFPm7dWiGkong==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hust.edu.cn;
	spf=pass smtp.mailfrom=hust.edu.cn;
	arc=none smtp.remote-ip=132.226.202.154
Received: from fraori-sdnproxy-3.icoremail.net (fraori-sdnproxy-3.icoremail.net [132.226.202.154])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B05EB606A31A;
	Wed,  2 Dec 2026 03:11:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B05EB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hust.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hust.edu.cn
Received: from hust.edu.cn (unknown [172.16.0.52])
	by app2 (Coremail) with UTF8SMTP id IQEQrMCGaw5ZjA9rjq4SAA--.2789S2;
	Wed, 02 Dec 2026 11:11:21 +0800 (CST)
Received: from [222.20.126.109] (unknown [222.20.126.109])
	by gateway (Coremail) with SMTP id _____wAnzBX0iw9rvpE4AA--.26958S6;
	Wed, 02 Dec 2026 11:11:16 +0800 (CST)
From: Hanxiang Xu <xuhx@hust.edu.cn>
To: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] ALSA: pcm: do not free a pcm with opened substreams on single-device teardown
Date: Tue, 02 Dec 2026 10:09:05 +0800
Message-ID: <20261202100905.1-1-xuhx@hust.edu.cn>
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
X-CM-TRANSID:IQEQrMCGaw5ZjA9rjq4SAA--.2789S2
Authentication-Results: app2; spf=neutral smtp.mail=xuhx@hust.edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW7KF4rCF4ftr47Ary5Aw17Awb_yoW8GFWxpr
	WrGayrKrZxKF1Igw47X3Z29r48JayxA3Wq9w1UZ34S9r4rWryFgr1UCFyFgF15CFW8Cr1j
	vrZ7C3y3W39xAaDanT9S1TB71UUUUUJqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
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

An independent teardown path (e.g. snd_emu8000_remove() freeing the
pcm it created at probe time) calls snd_device_free(card, pcm), which
runs snd_pcm_dev_disconnect() and then snd_pcm_free(): kfree(substream)
for every substream and kfree(pcm) -- none of which waits for the open
file descriptors on /dev/snd/pcmC*D*.  In-flight and later ioctl/read
operations and the final snd_pcm_release() dereference the freed
substream and pcm.

Refuse the free while either stream has opened substreams:
__snd_device_free() unlinks the snd_device wrapper but leaves the pcm
object tree alive for the open descriptors.  A driver that properly
drains its users before teardown is unaffected, since
substream_opened is zero at that point.

Cc: <stable@vger.kernel.org>
Signed-off-by: Hanxiang Xu <xuhx@hust.edu.cn>
---
 sound/core/pcm.c | 3 +++
 1 file changed, 3 insertions(+), 0 deletions(-)

diff --git a/sound/core/pcm.c b/sound/core/pcm.c
index 6c82744..d5617fe 100644
--- a/sound/core/pcm.c
+++ b/sound/core/pcm.c
@@ -861,6 +861,9 @@ static int snd_pcm_free(struct snd_pcm *pcm)
 {
 	if (!pcm)
 		return 0;
+	if (pcm->streams[SNDRV_PCM_STREAM_PLAYBACK].substream_opened ||
+	    pcm->streams[SNDRV_PCM_STREAM_CAPTURE].substream_opened)
+		return -EBUSY;
 	if (!pcm->internal) {
 		scoped_guard(mutex, &register_mutex)
 			pcm_call_notify(pcm, n_unregister);
-- 
2.43.0

