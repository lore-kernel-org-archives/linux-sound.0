Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=206.189.79.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181012;
	b=ex0eiEwqSmLLahQBFVV6mUe5QCCAKeL2t7vEdrT9qbQs1pYh8iq5b4sNamIWfDBayVSR
	 0s+1/w1cCVnZGfvJsVOR7HPjxX7DhYfKioBgWQOqWPV9zTJOkSo9ZqoTPhj/7dyoweF4g
	 k9CeV0eVUK+xfFd2OFDgbqHUClt0JvyGO84DaZLD4mrLuErwddYaB/aGFrFEfU8dUu0wU
	 4fK65PKMQhwJzjoRBiRV/V2dGWjG8xlqIX/WFRQi9i1N+Gq8hS1ddh94KS20z2jux3EXz
	 E2FR8EKXvlqzS8UvYiOEhDk5/0+5mJkfpgmpq3EYAzYuDMw7iy1ST4cktjdbAgPMghw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181012;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=QjhsAY9PRb3Upy7gwXdEsjdOvrIANp2/i1n8UnR8yCA=;
	b=oAGa9qoghw04FbisRSX6jSPK30gFM2aGFrvBfucYDG1TpUzGjA5o+pG6NT5yonMWJpuA
	 wOddXixwVSyNhNGwHvh9FO7f/3T2QR7M773j9MfIeh6CBWfujnGQ4DfQSqSvkYDw4mhbN
	 J32LnJJOo0qhpLKTEZmuDbkoWJwjiahRc305nuKaHb/MOHu2VtQC+JBcEtpXq7LYW13bK
	 +/YhWJUN9gDvkKk1H+vnbyTDh1G8VGoCfzmP3AWNeJyNnKZvL/RtEmvpwA9hNjcuglBI2
	 Lt/sEBZHVpAXU4OBRhXvwy1Kfl8gtAof3eZASL1Lzc0RZMk+Snra5j4WKhEe7MC0oyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hust.edu.cn;
	spf=pass smtp.mailfrom=hust.edu.cn;
	arc=none smtp.remote-ip=206.189.79.184
Received: from zg8tmja2lje4os43os4xodqa.icoremail.net (zg8tmja2lje4os43os4xodqa.icoremail.net [206.189.79.184])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 60460606A681;
	Wed,  2 Dec 2026 03:10:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60460606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hust.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hust.edu.cn
Received: from hust.edu.cn (unknown [172.16.0.52])
	by app2 (Coremail) with UTF8SMTP id IQEQrMDmzA8SjA9r5K0SAA--.2729S2;
	Wed, 02 Dec 2026 11:10:10 +0800 (CST)
Received: from [222.20.126.109] (unknown [222.20.126.109])
	by gateway (Coremail) with SMTP id _____wAnzBX0iw9rvpE4AA--.26958S3;
	Wed, 02 Dec 2026 11:10:07 +0800 (CST)
From: Hanxiang Xu <xuhx@hust.edu.cn>
To: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] ALSA: core: serialize card->devices operations with a re-entrant devices lock
Date: Tue, 02 Dec 2026 10:06:02 +0800
Message-ID: <20261202100602.1-1-xuhx@hust.edu.cn>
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
X-CM-TRANSID:IQEQrMDmzA8SjA9r5K0SAA--.2729S2
Authentication-Results: app2; spf=neutral smtp.mail=xuhx@hust.edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxKF4xtw1fAr1fuw1kuF1kuFg_yoW7tw4UpF
	WDJa43KFW5Wr1xGw15Zw42gr43Cws2y3ZYqw48Xw1Ikr1xArWayrykAF98Aw1rJay3GF4U
	XrW3tr40y3y3Jw7anT9S1TB71UUUUUJqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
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

The card->devices list is manipulated with no serialization:
snd_device_free() does list_del() and kfree(dev) while
snd_device_disconnect_all() walks the list dereferencing every entry,
so an independently removable sub-driver racing a card disconnect makes
the walker read freed memory or advance through LIST_POISON2 and Oops.

Add a devices_mutex to struct snd_card and take it in
snd_device_new()/snd_device_free()/snd_device_disconnect()/
snd_device_register()/snd_device_register_all()/
snd_device_disconnect_all()/snd_device_free_all().  The lock tracks its
owner so the legitimate re-entrancy keeps working: disconnect callbacks
run under the lock and may themselves call snd_device_free() for
sibling devices (the sequencer sub-driver remove path).

Cc: <stable@vger.kernel.org>
Signed-off-by: Hanxiang Xu <xuhx@hust.edu.cn>
---
 include/sound/core.h | 3 +++
 sound/core/device.c  | 45 ++++++++++++++++++++++++++++++++++++++++++---
 sound/core/init.c    | 1 +
 3 files changed, 46 insertions(+), 3 deletions(-)

diff --git a/include/sound/core.h b/include/sound/core.h
index d658496..50ed297 100644
--- a/include/sound/core.h
+++ b/include/sound/core.h
@@ -117,6 +117,9 @@ struct snd_card {
 	void (*private_free) (struct snd_card *card); /* callback for freeing of
 								private data */
 	struct list_head devices;	/* devices */
+	struct mutex devices_mutex;	/* protects the devices list */
+	struct task_struct *devices_owner;
+	int devices_recursion;
 
 	struct device *ctl_dev;		/* control device */
 	unsigned int last_numid;	/* last used numeric ID */
diff --git a/sound/core/device.c b/sound/core/device.c
index 5f2aa47..421e804 100644
--- a/sound/core/device.c
+++ b/sound/core/device.c
@@ -10,6 +10,25 @@
 #include <linux/errno.h>
 #include <sound/core.h>
 
+static void snd_devices_lock(struct snd_card *card)
+{
+	if (card->devices_owner == current) {
+		card->devices_recursion++;
+		return;
+	}
+	mutex_lock(&card->devices_mutex);
+	card->devices_owner = current;
+	card->devices_recursion = 1;
+}
+
+static void snd_devices_unlock(struct snd_card *card)
+{
+	if (--card->devices_recursion)
+		return;
+	card->devices_owner = NULL;
+	mutex_unlock(&card->devices_mutex);
+}
+
 /**
  * snd_device_new - create an ALSA device component
  * @card: the card instance
@@ -34,9 +53,12 @@ int snd_device_new(struct snd_card *card, enum snd_device_type type,
 
 	if (snd_BUG_ON(!card || !device_data || !ops))
 		return -ENXIO;
+	snd_devices_lock(card);
 	dev = kzalloc_obj(*dev);
-	if (!dev)
+	if (!dev) {
+		snd_devices_unlock(card);
 		return -ENOMEM;
+	}
 	INIT_LIST_HEAD(&dev->list);
 	dev->card = card;
 	dev->type = type;
@@ -52,6 +74,7 @@ int snd_device_new(struct snd_card *card, enum snd_device_type type,
 	}
 
 	list_add(&dev->list, p);
+	snd_devices_unlock(card);
 	return 0;
 }
 EXPORT_SYMBOL(snd_device_new);
@@ -109,12 +132,14 @@ void snd_device_disconnect(struct snd_card *card, void *device_data)
 
 	if (snd_BUG_ON(!card || !device_data))
 		return;
+	snd_devices_lock(card);
 	dev = look_for_dev(card, device_data);
 	if (dev)
 		__snd_device_disconnect(dev);
 	else
 		dev_dbg(card->dev, "device disconnect %p (from %pS), not found\n",
 			device_data, __builtin_return_address(0));
+	snd_devices_unlock(card);
 }
 EXPORT_SYMBOL_GPL(snd_device_disconnect);
 
@@ -133,12 +158,14 @@ void snd_device_free(struct snd_card *card, void *device_data)
 	
 	if (snd_BUG_ON(!card || !device_data))
 		return;
+	snd_devices_lock(card);
 	dev = look_for_dev(card, device_data);
 	if (dev)
 		__snd_device_free(dev);
 	else
 		dev_dbg(card->dev, "device free %p (from %pS), not found\n",
 			device_data, __builtin_return_address(0));
+	snd_devices_unlock(card);
 }
 EXPORT_SYMBOL(snd_device_free);
 
@@ -174,9 +201,13 @@ int snd_device_register(struct snd_card *card, void *device_data)
 
 	if (snd_BUG_ON(!card || !device_data))
 		return -ENXIO;
+	snd_devices_lock(card);
 	dev = look_for_dev(card, device_data);
-	if (dev)
+	if (dev) {
+		snd_devices_unlock(card);
 		return __snd_device_register(dev);
+	}
+	snd_devices_unlock(card);
 	snd_BUG();
 	return -ENXIO;
 }
@@ -193,11 +224,15 @@ int snd_device_register_all(struct snd_card *card)
 	
 	if (snd_BUG_ON(!card))
 		return -ENXIO;
+	snd_devices_lock(card);
 	list_for_each_entry(dev, &card->devices, list) {
 		err = __snd_device_register(dev);
-		if (err < 0)
+		if (err < 0) {
+			snd_devices_unlock(card);
 			return err;
+		}
 	}
+	snd_devices_unlock(card);
 	return 0;
 }
 
@@ -211,8 +246,10 @@ void snd_device_disconnect_all(struct snd_card *card)
 
 	if (snd_BUG_ON(!card))
 		return;
+	snd_devices_lock(card);
 	list_for_each_entry_reverse(dev, &card->devices, list)
 		__snd_device_disconnect(dev);
+	snd_devices_unlock(card);
 }
 
 /*
@@ -225,6 +262,7 @@ void snd_device_free_all(struct snd_card *card)
 
 	if (snd_BUG_ON(!card))
 		return;
+	snd_devices_lock(card);
 	list_for_each_entry_safe_reverse(dev, next, &card->devices, list) {
 		/* exception: free ctl and lowlevel stuff later */
 		if (dev->type == SNDRV_DEV_CONTROL ||
@@ -236,4 +274,5 @@ void snd_device_free_all(struct snd_card *card)
 	/* free all */
 	list_for_each_entry_safe_reverse(dev, next, &card->devices, list)
 		__snd_device_free(dev);
+	snd_devices_unlock(card);
 }
diff --git a/sound/core/init.c b/sound/core/init.c
index d518cb8..5f22ae0 100644
--- a/sound/core/init.c
+++ b/sound/core/init.c
@@ -320,6 +320,7 @@ static int snd_card_init(struct snd_card *card, struct device *parent,
 	spin_lock_init(&card->files_lock);
 	INIT_LIST_HEAD(&card->files_list);
 	mutex_init(&card->memory_mutex);
+	mutex_init(&card->devices_mutex);
 #ifdef CONFIG_PM
 	init_waitqueue_head(&card->power_sleep);
 	snd_refcount_init(&card->power_ref);
-- 
2.43.0

