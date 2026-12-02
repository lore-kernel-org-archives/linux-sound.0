Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.101.248.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181134;
	b=hgN5Xd8vEeVMtgiSW6UO175D+Grn7TfZqQofeax5T4WovRnFwGLLX2K40NM6y9fdhfvl
	 1ZuLCAjRtr0hFk+C2sasmEhhY0UAMIIexBlLVY7me/zmFbFjK5oEl2zCe+5KGG3gw+68Q
	 v1e5YMSEmwi00X2tTMaBmNmA96gHgy7L+taJwi0rSWUwGxLn+6TRXDNMo6ym7gOT8wsPp
	 ITFdFhvbYlVdBWo9b1j4cP7n5qOTtUs8RIrWTU7tH2COyaVNHJksvdT1Ndt4nfYGL0QUe
	 8ywdWa8HsFn0ZcuNmtSOOVPMD7XwBZF83SIySVVZxWkoJoAT2EWV9UcsYbqu9ByZvTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181134;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=W6uaNwFmZZFsy5CMCCZtIUWzr4pV2c6gvleJIa0gpls=;
	b=bF+HDC4qoZmT54SiyoppNR/XNKhyH4daMdSgnO3XHmbfaBOe2sZo6am5yj/F7CP/0Phn
	 sY4Mzn91ZyAEqAAMzYn+VT6o1aP5DjKiTgf5TyIgYIZAUKg+rsCoPpaOy7ZQLyCiSIYNI
	 B7eDEMGnqI9Slx+dbPaO4txWQEZhNgbNBIhsSUhwtd08TOtR35l9mKJwrmzbBw7pjqZEP
	 EIOHDKZB11qwieFnW0v4rik/15erpTgEeB6ibbPplbmgWrWuZlsWnDpIF6b8o8eayDr0z
	 I0UVMGWvK6HSNdyDG5Lfv2LTWLWD4rMhorcCecKjIGMn+ZkVvYUNcz0mQUEicAsVwUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hust.edu.cn;
	spf=pass smtp.mailfrom=hust.edu.cn;
	arc=none smtp.remote-ip=46.101.248.176
Received: from zg8tndyumtaxlji0oc4xnzya.icoremail.net (zg8tndyumtaxlji0oc4xnzya.icoremail.net [46.101.248.176])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 870C7606A31A;
	Wed,  2 Dec 2026 03:12:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 870C7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hust.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hust.edu.cn
Received: from hust.edu.cn (unknown [172.16.0.52])
	by app2 (Coremail) with UTF8SMTP id IQEQrMB2Ww6JjA9rBK8SAA--.2760S2;
	Wed, 02 Dec 2026 11:12:09 +0800 (CST)
Received: from [222.20.126.109] (unknown [222.20.126.109])
	by gateway (Coremail) with SMTP id _____wAnzBX0iw9rvpE4AA--.26958S8;
	Wed, 02 Dec 2026 11:12:02 +0800 (CST)
From: Hanxiang Xu <xuhx@hust.edu.cn>
To: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] ALSA: sb: wait for the period timer before freeing the pcm private data
Date: Tue, 02 Dec 2026 10:11:07 +0800
Message-ID: <20261202101107.1-1-xuhx@hust.edu.cn>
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
X-CM-TRANSID:IQEQrMB2Ww6JjA9rBK8SAA--.2760S2
Authentication-Results: app2; spf=neutral smtp.mail=xuhx@hust.edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxJrW5XrWUJrW5CFW8KFWrGrg_yoW8GFW8pa
	1rWF1fKryfZryxWFn7Jw1kuFy8Jw4fta4qkw17uw4ayr4rWr10vFyUJr43WF4ak3ykCFnx
	ArW8Jr9rWrZ3CaDanT9S1TB71UUUUUJqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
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

emu8k_pcm_close() kfrees struct snd_emu8k_pcm with no timer
synchronization: stop_voice() uses plain timer_delete(), which does not
wait for a callback instance that is already running, and the callback's
snd_pcm_period_elapsed(rec->substream) runs outside rec->timer_lock.
A close (or a driver removal freeing the substream) that lands while an
instance is in flight reads rec->substream from freed memory; a freed
callback that still re-arms puts a freed timer_list back into the
wheel.

Use timer_shutdown_sync() in emu8k_pcm_close(): it waits for an
in-flight instance and marks the timer so a late mod_timer() from the
callback is ignored.  In the common (already stopped) path it returns
immediately.

Cc: <stable@vger.kernel.org>
Signed-off-by: Hanxiang Xu <xuhx@hust.edu.cn>
---
 sound/isa/sb/emu8000_pcm.c | 1 +
 1 file changed, 1 insertion(+), 0 deletions(-)

diff --git a/sound/isa/sb/emu8000_pcm.c b/sound/isa/sb/emu8000_pcm.c
index d2ca70a..3aeef31 100644
--- a/sound/isa/sb/emu8000_pcm.c
+++ b/sound/isa/sb/emu8000_pcm.c
@@ -246,6 +246,7 @@ static int emu8k_pcm_open(struct snd_pcm_substream *subs)
 static int emu8k_pcm_close(struct snd_pcm_substream *subs)
 {
 	struct snd_emu8k_pcm *rec = subs->runtime->private_data;
+	timer_shutdown_sync(&rec->timer);
 	kfree(rec);
 	subs->runtime->private_data = NULL;
 	return 0;
-- 
2.43.0

