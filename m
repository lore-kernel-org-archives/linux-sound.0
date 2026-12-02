Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796180512;
	b=pd0uQ5wqBSBrTVK0547KNLq91wB7ImAOfkFj9LfohpQWJd26QYzoC7L6F8PTP+aFcuC1
	 PeJKjWEZM/2UsHjR95Sq2Umh/RFPsrqDwSlrsEJoOOPL/39HgEmcgnzmEE0rdfT7t2Pqd
	 pivxK+YTkd4gvm9CyGGfMjwQxifU/PeE8hDbNwy/cJKskGLlmc2ysSQ995VN6yWTacpTc
	 JP5Sc5MUBrjmWwWvyoHSkczSuwPNs7zhstHhRte3YXRBQ92t1FuKKLs6RGlGR3doy5tos
	 CI+PyepA8djDx1uWhMin41g+F7x1Yo7u16st2PJuNNRPuhh08aMk6fLi5nAFut06MgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796180512;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=NXWN5eArJaaZiqkRTLvj6CP8gPE1PgKdK3ZJFx7Jxdw=;
	b=OQA8xOW4LUphqNTpE4meYLQ1VRNSieG4XyQSDGBZPw4SR5yr/RqlbtUq2VQiDJ8+KGgQ
	 CtLFm87IomqO65pGi2CSWRQNLPRwBA1dLYu/H5A6kwCvsSCBIBTEVdv0X1S+HWpO2wcw+
	 cg3GtGQF2c4Z2Paz7AyGNCM6XPSdFElXvaig8H0tPpIvFXTdVlUlta3WxmHqaFuUSfmVD
	 +X8JxB8Zd8E+7k/ZbWcEKXvQI+A6PAyhZXl8ICsCoFxXWgwOAWYX+eE3Q4igHk3QLYkNs
	 +MOAsA6RhIkfZSMeLuZHPrcLEd8h5ZBVXVioUQvn+bjzJEu5xRMhFBBDArK//nhaNLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hust.edu.cn;
	spf=pass smtp.mailfrom=hust.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A858F606A323;
	Wed,  2 Dec 2026 03:01:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A858F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hust.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hust.edu.cn
Received: from hust.edu.cn (unknown [172.16.0.52])
	by app1 (Coremail) with UTF8SMTP id IAEQrMDWGswcig9rSVM4AA--.7540S2;
	Wed, 02 Dec 2026 11:01:48 +0800 (CST)
Received: from [222.20.126.109] (unknown [222.20.126.109])
	by gateway (Coremail) with SMTP id _____wAHnRUYig9rJIg4AA--.32907S2;
	Wed, 02 Dec 2026 11:01:45 +0800 (CST)
From: Hanxiang Xu <xuhx@hust.edu.cn>
To: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH 1/3] ALSA: core: serialize card disconnect against concurrent free
Date: Wed, 02 Dec 2026 09:30:00 +0800
Message-ID: <20261202093000.1-1-xuhx@hust.edu.cn>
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
X-CM-TRANSID:IAEQrMDWGswcig9rSVM4AA--.7540S2
Authentication-Results: app1; spf=neutral smtp.mail=xuhx@hust.edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxAw43KF18KryUXF1rAr1fWFg_yoW5Kw15pF
	9Iq3y3GryxWrsakwn3uF1IgF1UA3s7u3WUW3yrW34UGr1YkrWYvrWDKryUuryrW393Gr45
	Xry5X395KFy5JaUanT9S1TB71UUUUUJqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBqb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1ln4kS14v26r
	1Y6r17M2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx1l5I8C
	rVACY4xI64kE6c02F40Ex7xfMcIj64x0Y40En7xvr7AKxVW8Jr0_Cr1UMcIj6x8ErcxFaV
	Av8VW8uFyUJr1UMcIj6xkF7I0En7xvr7AKxVW8Jr0_Cr1UMcvjeVCFs4IE7xkEbVWUJVW8
	JwACjcxG0xvEwIxGrwCY02Avz4vE-syl42xK82IYc2Ij64vIr41l42xK82IY6x8ErcxFaV
	Av8VW8uFyUJr1UMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4l
	x2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrw
	CI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI
	42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Gr0_Cr1lIxAIcVC2z2
	80aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IUY7WrtUUUUU==
X-CM-SenderInfo: bgsqjkayqyjmo6kx23oohg3hdfq/

snd_card_disconnect() early-returns when card->shutdown is already
set, and otherwise runs its whole teardown body with no serialization
and no reference held on the card.  A concurrent snd_card_free() can
therefore act on a half-disconnected card, and the release phase
(snd_card_do_free() -> snd_device_free_all() -> kfree(card)) can fire
while the disconnect loop is still walking card->devices, because the
last card reference is dropped by a device_del() inside the disconnect
itself.

Add card->disconnect_mutex and hold it for the whole
snd_card_disconnect() body, so a concurrent caller waits for an
in-flight disconnect to finish instead of acting on a half-state, and
pin the card with get_device()/put_device() for the duration of the
teardown.

Cc: <stable@vger.kernel.org>
Signed-off-by: Hanxiang Xu <xuhx@hust.edu.cn>
---
 include/sound/core.h |  1 +
 sound/core/init.c | 47 +++++++++++++++++++++++++++++------------------

diff --git a/include/sound/core.h b/include/sound/core.h
index d658496..3d98cff 100644
--- a/include/sound/core.h
+++ b/include/sound/core.h
@@ -140,6 +140,7 @@
 								state */
 	spinlock_t files_lock;		/* lock the files for this card */
 	int shutdown;			/* this card is going down */
+	struct mutex disconnect_mutex;	/* serializes disconnect/free/register */
 	struct completion *release_completion;
 	struct device *dev;		/* device assigned to this card */
 	struct device card_dev;		/* cardX object for sysfs */

diff --git a/sound/core/init.c b/sound/core/init.c
index d518cb8..df0c759 100644
--- a/sound/core/init.c
+++ b/sound/core/init.c
@@ -318,6 +318,7 @@
 	xa_init(&card->ctl_hash);
 #endif
 	spin_lock_init(&card->files_lock);
+	mutex_init(&card->disconnect_mutex);
 	INIT_LIST_HEAD(&card->files_list);
 	mutex_init(&card->memory_mutex);
 #ifdef CONFIG_PM
@@ -493,24 +494,32 @@
 	if (!card)
 		return;
 
-	scoped_guard(spinlock, &card->files_lock) {
-		if (card->shutdown)
-			return;
-		card->shutdown = 1;
-
-		/* replace file->f_op with special dummy operations */
-		list_for_each_entry(mfile, &card->files_list, list) {
-			/* it's critical part, use endless loop */
-			/* we have no room to fail */
-			mfile->disconnected_f_op = mfile->file->f_op;
-
-			scoped_guard(spinlock, &shutdown_lock)
-				list_add(&mfile->shutdown_list, &shutdown_files);
-
-			mfile->file->f_op = &snd_shutdown_f_ops;
-			fops_get(mfile->file->f_op);
-		}
-	}
+	mutex_lock(&card->disconnect_mutex);
+	get_device(&card->card_dev);
+
+	spin_lock(&card->files_lock);
+	if (card->shutdown) {
+		spin_unlock(&card->files_lock);
+		put_device(&card->card_dev);
+		mutex_unlock(&card->disconnect_mutex);
+		return;
+	}
+	card->shutdown = 1;
+
+	/* replace file->f_op with special dummy operations */
+	list_for_each_entry(mfile, &card->files_list, list) {
+		/* it's critical part, use endless loop */
+		/* we have no room to fail */
+		mfile->disconnected_f_op = mfile->file->f_op;
+
+		spin_lock(&shutdown_lock);
+		list_add(&mfile->shutdown_list, &shutdown_files);
+		spin_unlock(&shutdown_lock);
+
+		mfile->file->f_op = &snd_shutdown_f_ops;
+		fops_get(mfile->file->f_op);
+	}
+	spin_unlock(&card->files_lock);
 
 #ifdef CONFIG_PM
 	/* wake up sleepers here before other callbacks for avoiding potential
@@ -553,6 +562,8 @@
 	/* order card->shutdown store against power_ref read */
 	smp_mb();
 	snd_power_sync_ref(card);
+	put_device(&card->card_dev);
+	mutex_unlock(&card->disconnect_mutex);
 }
 EXPORT_SYMBOL(snd_card_disconnect);
 

-- 
2.43.0

