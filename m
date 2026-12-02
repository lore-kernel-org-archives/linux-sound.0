Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.76.78.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796180993;
	b=drmEnA59SWXXdOazLhAI+DUFCHRaSPxQNBr+n7nskwW2hy3seSnkI8b+VO44jC/B0J6Y
	 NpAU3EnB87xtnhBeii40mCJPVhxLCPj7H3pxT5q6IuEYtLcMva89R0AecF8DHFJsKmfDS
	 yh0PmN6nIeOEZ2xEyKo0uQHXMNncpFXxHXVd1whwH+9Wk4Mw30r+d1bOTuyCxMcxxiZsE
	 qV0M6aoxchp/0dIVwJaMIZfkZqkGL/jGqWI8RTvaRjNvWmOUQurivU4ffZ7p96LmgFZ8A
	 pVZGGfjHcxfH221yE2jMNslet5Hl3ghvNX2syVHv21PScO6Z6Ac7VIi5FVMrx75Fx/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796180993;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=CccT5TGws068BKuwuEkIrI7f7CbnzUT4DhzZCZhypVo=;
	b=QAxzamYGtkAIpsk6nlI6mpCKte7R5R22Y7VTPYDSLIDekBfXffpooTBORTl10vXLCmZo
	 S4kMAvmpv84sX2fBjlwvzcZ5hm8T/cD9kCAVaUWdYMok/E52Ha+IDQm7sQdtTB6IuuzP0
	 95ktH7J6FnQPcVAG/GputM9e7JRx2DRd/2phTBUImXYGJw+MVFkIyuVLNbclSvkWQvDHL
	 iwxiZGC8trQ0JzD9yfmtvHq0U3H7/vojQEIB0rE8M+Q6r5kOHlH5z3Ty38f9ULSUQ90BD
	 XwVccjDC806hIqKxj/eGQJtX9jh6Vr8br0x08NWYSKhCcCIi8f2M1rI2BrUDfW6i/ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hust.edu.cn;
	spf=pass smtp.mailfrom=hust.edu.cn;
	arc=none smtp.remote-ip=13.76.78.106
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.76.78.106])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DE474606A331;
	Wed,  2 Dec 2026 03:09:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE474606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hust.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hust.edu.cn
Received: from hust.edu.cn (unknown [172.16.0.52])
	by app1 (Coremail) with UTF8SMTP id IAEQrMD2PM77iw9r3WI4AA--.7640S2;
	Wed, 02 Dec 2026 11:09:47 +0800 (CST)
Received: from [222.20.126.109] (unknown [222.20.126.109])
	by gateway (Coremail) with SMTP id _____wAnzBX0iw9rvpE4AA--.26958S2;
	Wed, 02 Dec 2026 11:09:41 +0800 (CST)
From: Hanxiang Xu <xuhx@hust.edu.cn>
To: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] ALSA: opl3: serialize patch_table access with opl3->voice_lock
Date: Tue, 02 Dec 2026 10:05:01 +0800
Message-ID: <20261202100501.1-1-xuhx@hust.edu.cn>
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
X-CM-TRANSID:IAEQrMD2PM77iw9r3WI4AA--.7640S2
Authentication-Results: app1; spf=neutral smtp.mail=xuhx@hust.edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxGw18Zw17Ary3AFWktFWfGrg_yoW5Gw48pF
	48GF1YkF4jqF1UXFnxW3WrZFn3Xw4rWFZrGryUJ3sYy3W5X3yFvF10k343Cr42grnxKrnx
	XrW8Ja40krs0q3JanT9S1TB71UUUUUJqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBmb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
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
	8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUv1rWDUUUU
X-CM-SenderInfo: bgsqjkayqyjmo6kx23oohg3hdfq/

The OPL3 patch table is manipulated with no serialization:
snd_opl3_clear_patches() kfrees every struct fm_patch and only clears
the bucket heads afterwards, and snd_opl3_load_patch() inserts into and
fills the same objects via snd_opl3_find_patch(create=1), while
snd_opl3_note_on() walks them under opl3->voice_lock.  Two
SNDRV_DM_FM_IOCTL_CLEAR_PATCHES ioctls sharing one hwdep fd double-free
the same nodes, and a concurrent write() writes through freed memory
(patch->type/inst/name), leaving the hash chain corrupted for later
lookups.

Hold opl3->voice_lock across the lookup and the fill in
snd_opl3_load_patch(), and unlink the whole table under the lock in
snd_opl3_clear_patches(), freeing the detached chain after the unlock.
The sequencer reader already holds the same lock, so the three contexts
are now pairwise serialized.

Cc: <stable@vger.kernel.org>
Signed-off-by: Hanxiang Xu <xuhx@hust.edu.cn>
---
 sound/drivers/opl3/opl3_synth.c | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/sound/drivers/opl3/opl3_synth.c b/sound/drivers/opl3/opl3_synth.c
index 47a2486..311c638 100644
--- a/sound/drivers/opl3/opl3_synth.c
+++ b/sound/drivers/opl3/opl3_synth.c
@@ -244,10 +244,14 @@ int snd_opl3_load_patch(struct snd_opl3 *opl3,
 {
 	struct fm_patch *patch;
 	int i;
+	unsigned long flags;
 
+	spin_lock_irqsave(&opl3->voice_lock, flags);
 	patch = snd_opl3_find_patch(opl3, prog, bank, 1);
-	if (!patch)
+	if (!patch) {
+		spin_unlock_irqrestore(&opl3->voice_lock, flags);
 		return -ENOMEM;
+	}
 
 	patch->type = type;
 
@@ -290,6 +294,7 @@ int snd_opl3_load_patch(struct snd_opl3 *opl3,
 	if (name)
 		strscpy(patch->name, name, sizeof(patch->name));
 
+	spin_unlock_irqrestore(&opl3->voice_lock, flags);
 	return 0;
 }
 EXPORT_SYMBOL(snd_opl3_load_patch);
@@ -330,14 +335,24 @@ EXPORT_SYMBOL(snd_opl3_find_patch);
 void snd_opl3_clear_patches(struct snd_opl3 *opl3)
 {
 	int i;
+	struct fm_patch *patch, *next, *free_list = NULL;
+	unsigned long flags;
+
+	spin_lock_irqsave(&opl3->voice_lock, flags);
 	for (i = 0; i <  OPL3_PATCH_HASH_SIZE; i++) {
-		struct fm_patch *patch, *next;
 		for (patch = opl3->patch_table[i]; patch; patch = next) {
 			next = patch->next;
-			kfree(patch);
+			patch->next = free_list;
+			free_list = patch;
 		}
 	}
 	memset(opl3->patch_table, 0, sizeof(opl3->patch_table));
+	spin_unlock_irqrestore(&opl3->voice_lock, flags);
+
+	for (patch = free_list; patch; patch = next) {
+		next = patch->next;
+		kfree(patch);
+	}
 }
 #endif /* OPL3_SUPPORT_SYNTH */
 
-- 
2.43.0

