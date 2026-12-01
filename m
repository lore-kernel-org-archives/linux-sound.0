Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796179439;
	b=GA9iv+nyLjr2mIqLmGh/FcsfH1oaoeqfKJicd2Qo53kH8xWttZDxos44BDrM3iZhpEP5
	 kp+xO7ayJGSVpH0xIWaWEGjiI5QhJ55hu2eUu5CfUEyKKvvdzGPToORRWPC3Y1LfzhtcV
	 ItMWl9GJHNrVrINDQmsLhi26I1U5snxkz0/o+F4W32PQHTgqeeG8XtMHM1hGzob2lryPt
	 xk5j9NIUVlpd4+/7b4m/htEd4n/tNXc3u7JlbQ0d4iD4q852rVAXkxwmPlr+Rr6WCgsbE
	 NLymFQ0tm2Q3XTp1NOCUy3xhZNkqEnJeFPg44k6mUsjYQlje0qlxg9bzPkqm3IDt/Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796179439;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=kDSHVaNGQCOC8B8OU6Go7ujObpAutEBgXUm+BWsyYPE=;
	b=epf5pcxD0TnxwUjuO1w3S86DWzs/jPyOeAOsf6geWrWo5fXM15e8cTWZvgBEHU3NlZDM
	 XdlyiTt6ln2fRqyFLd7ZQdztGSxB5Vmmq6vPRJNUOcDxJQkYbiZmeDF0OcPlphnxgb3em
	 6G4qPVruyHjgKT2B629vCDTBhV8V7MPwPSFhR3SrJyz5Er7DGAa51hpkAartRCrPyzcfr
	 xsC1LJQutTnhObzR0eIMK0UkCWg4tad8FC7lW4FWI52ln/ILP0H9itPaIj/Bw+Rn4y5Hx
	 h8j/U1C6/ix+vyXFNuDsF5rIHqGiWeGoeMk86xevO7WjyO4yijb5dMBgZ/qTrJNNLsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hust.edu.cn;
	spf=pass smtp.mailfrom=hust.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2A031606A31A;
	Wed,  2 Dec 2026 02:43:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A031606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hust.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hust.edu.cn
Received: from hust.edu.cn (unknown [172.16.0.50])
	by app1 (Coremail) with UTF8SMTP id IAEQrMBGjc7jhQ9rIz04AA--.33937S2;
	Wed, 02 Dec 2026 10:43:47 +0800 (CST)
Received: from [222.20.126.109] (unknown [222.20.126.109])
	by gateway (Coremail) with SMTP id _____wDHsDbLhQ9rC2yMAA--.21218S5;
	Wed, 02 Dec 2026 10:43:43 +0800 (CST)
From: Hanxiang Xu <xuhx@hust.edu.cn>
To: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] ALSA: emu8000: pin the module while an emu8k PCM runtime
  exists
Date: Wed, 02 Dec 2026 02:19:39 +0800
Message-ID: <20261202021939.1-1-xuhx@hust.edu.cn>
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
X-CM-TRANSID:IAEQrMBGjc7jhQ9rIz04AA--.33937S2
Authentication-Results: app1; spf=neutral smtp.mail=xuhx@hust.edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW7Kr18GryDAr47JF4UAF1kKrg_yoW8Zw13pr
	W5XryagrWkXr92q3Z7CF15ZF98Aw47tF4q9rsrCw1Skr13Cr109Fy0yr4I93W2kFyxCFs0
	qFWUJ3s3GrZ8CFUanT9S1TB71UUUUUJqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUHjb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2jI8I6cxK6x804I0_JFv_Gryl8cAvFVAK0II2c7xJM28CjxkF64kEwV
	A0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWDJVCq3wA2z4x0Y4vE2Ix0cI8IcVCY1x02
	67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv6xkF7I
	0E14v26rxl6s0DM2kKe7AKxVWUXVWUAwAS0I0E0xvYzxvE52x082IY62kv0487Mc804VCY
	07AIYIkI8VC2zVCFFI0UMc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VACjcxG62k0Y48FwI
	0_Gr1j6F4UJwAv7VCjz48v1sIEY20_GFW3Jr1UJwAv7VCY1x0262k0Y48FwI0_Gr1j6F4U
	JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7CjxVAaw2AFwI0_JF0_Jw1lc7
	CjxVAKzI0EY4vE52x082I5MxkIecxEwVCm-wCF04k20xvY0x0EwIxGrwCF04k20xvE74AG
	Y7Cv6cx26r4fZr1UJr1l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJV
	WUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAK
	I48JMIIF0xvE2Ix0cI8IcVAFwI0_Xr0_Ar1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F
	4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY
	6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUB038DUUUU
X-CM-SenderInfo: bgsqjkayqyjmo6kx23oohg3hdfq/

snd_emu8000_pcm_new() creates a PCM device on the host sound card
from the snd_emu8000_synth seq driver, and snd_emu8000_remove() frees
it again with snd_device_free(dev->card, hw->pcm) unconditionally.
An fd on /dev/snd/pcmC*D1p only pins the host card module
(try_module_get(pcm->card->module) in snd_pcm_open), so
`rmmod snd_emu8000_synth` runs snd_emu8000_remove() while the fd is
open: snd_pcm_dev_disconnect() stops the streams and unregisters the
device, snd_pcm_free() kfrees every substream and the snd_pcm itself,
and the fd's final close() then walks the freed pcm_file->substream,
substream->pcm and pcm->open_mutex (and calls substream->ops->close,
which points into the unloaded module).

Pin snd-emu8000-synth with try_module_get(THIS_MODULE) in
emu8k_pcm_open() and drop it in emu8k_pcm_close(), so `rmmod` returns
EBUSY instead of running snd_emu8000_remove() under an open fd.

Also reproduced on 7.4.0-rc5: 12 reports (slab-use-after-free in
snd_pcm_release, slab-out-of-bounds in snd_power_ref_and_wait) with a
KASAN kernel; orderly teardown without an open fd is clean.

Cc: <stable@vger.kernel.org>
Signed-off-by: Hanxiang Xu <xuhx@hust.edu.cn>
---

 1 file changed, 6 insertions(+), 0 deletions(-)

diff --git a/sound/isa/sb/emu8000_pcm.c b/sound/isa/sb/emu8000_pcm.c
index d2ca70a..22203b0 100644
--- a/sound/isa/sb/emu8000_pcm.c
+++ b/sound/isa/sb/emu8000_pcm.c
@@ -232,6 +232,11 @@
 	spin_lock_init(&rec->timer_lock);
 	timer_setup(&rec->timer, emu8k_pcm_timer_func, 0);
 
+	if (!try_module_get(THIS_MODULE)) {
+		kfree(rec);
+		return -ENODEV;
+	}
+
 	runtime->hw = emu8k_pcm_hw;
 	runtime->hw.buffer_bytes_max = emu->mem_size - LOOP_BLANK_SIZE * 3;
 	runtime->hw.period_bytes_max = runtime->hw.buffer_bytes_max / 2;
@@ -248,6 +253,7 @@
 	struct snd_emu8k_pcm *rec = subs->runtime->private_data;
 	kfree(rec);
 	subs->runtime->private_data = NULL;
+	module_put(THIS_MODULE);
 	return 0;
 }
 
-- 
2.43.0

