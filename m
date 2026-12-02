Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.101.248.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181316;
	b=NoWl1YAGUtgtGSDv8/hbqwPPOMX+s+/vlmRIHbwr1goPxGBaDSj7JEui7uHXKh6tAss7
	 9a67aGhura3/y6fWflUzuuCrCkZu3Vnt2WQpqWeTTE1MQ4gvuRb5V2UV6r7nSBF6Oa239
	 zysSCtA1js02ezRCgd06DiYlwzbMUoDrbynYMbSthM3Ap36CCnnAEHuLp/gtwTWv3q3TT
	 +bddRYfpUJWx8oifE0udxDuzOZo7XNi1RW7Lvc6nphaGs3nEltxDgoZVT1CK6xV54Ur+F
	 07nfYRbZRt8eSSP030NApDOrZMA2aBl5pjiMzgPjEgm2S5AIZmArsAeToyuzf9MsLMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181316;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=lH3YPnhWw5NK3ReTO1jbQFgJXLN3lcQLs6KGFOscH+0=;
	b=Skh2uh24wk36l/Iv41EHbO9Cw7VQ5LT/UbiMgd7alSfBqenZjn3hAt4s8ZtUKwMKX677
	 fWFdGce7Du4ourjInt8kL6KlH8wFLpVQeltL5GS6g4jUJDhpW35PJ8aMAqBQqdIuBJJTM
	 2JxQSoo/kZxSnjSkTkg4KsRONtgps0Dd9WTg+Htc4wwVuDYPBv67Cqs4bJA+fbOcc14yb
	 L1NmlV4hQrj83ur3PQ5r6WJLq9aEkaXfkl7j4SfqB77LF3VcSDF9aywuj7CwpIKL/JHC0
	 EE4GhnrOaOqVGw9aCUKCaOJpS6aOBFYZOhBUDk3p7WcpO+wFPrKMkQ3Ba6SUtNTwbYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hust.edu.cn;
	spf=pass smtp.mailfrom=hust.edu.cn;
	arc=none smtp.remote-ip=46.101.248.176
Received: from zg8tndyumtaxlji0oc4xnzya.icoremail.net (zg8tndyumtaxlji0oc4xnzya.icoremail.net [46.101.248.176])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E642C606A32D;
	Wed,  2 Dec 2026 03:15:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E642C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hust.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hust.edu.cn
Received: from hust.edu.cn (unknown [172.16.0.52])
	by app1 (Coremail) with UTF8SMTP id IAEQrMBGjM07jQ9rTWw4AA--.7676S2;
	Wed, 02 Dec 2026 11:15:07 +0800 (CST)
Received: from [222.20.126.109] (unknown [222.20.126.109])
	by gateway (Coremail) with SMTP id _____wBX_BU3jQ9rGpg4AA--.26695S2;
	Wed, 02 Dec 2026 11:15:04 +0800 (CST)
From: Hanxiang Xu <xuhx@hust.edu.cn>
To: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] ALSA: core: protect card->devices against concurrent disconnect and free
Date: Tue, 2 Dec 2026 10:12:00 +0800
Message-ID: <20261202101200.1-1-xuhx@hust.edu.cn>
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
X-CM-TRANSID:IAEQrMBGjM07jQ9rTWw4AA--.7676S2
Authentication-Results: app1; spf=neutral smtp.mail=xuhx@hust.edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW3Gw47JFykZF15ZFyxtw1kXwb_yoWxGFWDpF
	yDJa43KrWUWr13Cw4fZF42gr43Cws7A3WFgw48J34IkryfAryYyryDAFy5C34rGa93GF4U
	XrW3Xr40k3y3Jw7anT9S1TB71UUUUUJqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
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

Currently the snd_device nodes on card->devices are created, walked,
unlinked and freed with no lock at all.  That is only safe while every
mutation happens inside the single-threaded snd_card_free() sequence;
it breaks once a loadable sub-driver (e.g. snd_emu10k1_synth) is
removed independently (rmmod or unbind) while the card is concurrently
being disconnected by a hot-unplug: snd_emux_free() unlinks and frees
its own snd_device nodes while snd_device_disconnect_all() is iterating
the same list, resulting in use-after-free of struct snd_device and
struct snd_hwdep (dynamically confirmed on v7.4-rc5).

Serialize the list with card->devices_mutex.  snd_device_free() and
snd_device_disconnect_all()/snd_device_free_all() unlink nodes under
the lock and run the dev_disconnect/dev_free callbacks with the lock
dropped, since those callbacks may nest snd_device_free() for sibling
nodes (sub-driver remove cascade).

Cc: <stable@vger.kernel.org>
Signed-off-by: Hanxiang Xu <xuhx@hust.edu.cn>
---

 include/sound/core.h |  1 +
 sound/core/device.c  | 74 +++++++++++++++++++++++++++++++++++++++-------------
 sound/core/init.c    |  1 +
 3 files changed, 58 insertions(+), 18 deletions(-)

diff --git a/include/sound/core.h b/include/sound/core.h
index d658496..d7eb12b 100644
--- a/include/sound/core.h
+++ b/include/sound/core.h
@@ -117,6 +117,7 @@ struct snd_card {
 	void (*private_free) (struct snd_card *card); /* callback for freeing of
 								private data */
 	struct list_head devices;	/* devices */
+	struct mutex devices_mutex;	/* protects the devices list */
 
 	struct device *ctl_dev;		/* control device */
 	unsigned int last_numid;	/* last used numeric ID */
diff --git a/sound/core/device.c b/sound/core/device.c
index 5f2aa47..8aca998 100644
--- a/sound/core/device.c
+++ b/sound/core/device.c
@@ -45,6 +45,7 @@ int snd_device_new(struct snd_card *card, enum snd_device_type type,
 	dev->ops = ops;
 
 	/* insert the entry in an incrementally sorted list */
+	guard(mutex)(&card->devices_mutex);
 	list_for_each_prev(p, &card->devices) {
 		struct snd_device *pdev = list_entry(p, struct snd_device, list);
 		if ((unsigned int)pdev->type <= (unsigned int)type)
@@ -66,11 +67,9 @@ static void __snd_device_disconnect(struct snd_device *dev)
 	}
 }
 
+/* the node must already be unlinked from card->devices */
 static void __snd_device_free(struct snd_device *dev)
 {
-	/* unlink */
-	list_del(&dev->list);
-
 	__snd_device_disconnect(dev);
 	if (dev->ops->dev_free) {
 		if (dev->ops->dev_free(dev))
@@ -109,6 +108,7 @@ void snd_device_disconnect(struct snd_card *card, void *device_data)
 
 	if (snd_BUG_ON(!card || !device_data))
 		return;
+	guard(mutex)(&card->devices_mutex);
 	dev = look_for_dev(card, device_data);
 	if (dev)
 		__snd_device_disconnect(dev);
@@ -133,12 +133,23 @@ void snd_device_free(struct snd_card *card, void *device_data)
 	
 	if (snd_BUG_ON(!card || !device_data))
 		return;
+	mutex_lock(&card->devices_mutex);
 	dev = look_for_dev(card, device_data);
-	if (dev)
-		__snd_device_free(dev);
-	else
+	if (!dev) {
+		mutex_unlock(&card->devices_mutex);
 		dev_dbg(card->dev, "device free %p (from %pS), not found\n",
 			device_data, __builtin_return_address(0));
+		return;
+	}
+	list_del(&dev->list);
+	mutex_unlock(&card->devices_mutex);
+
+	__snd_device_disconnect(dev);
+	if (dev->ops->dev_free) {
+		if (dev->ops->dev_free(dev))
+			dev_err(dev->card->dev, "device free failure\n");
+	}
+	kfree(dev);
 }
 EXPORT_SYMBOL(snd_device_free);
 
@@ -174,6 +185,7 @@ int snd_device_register(struct snd_card *card, void *device_data)
 
 	if (snd_BUG_ON(!card || !device_data))
 		return -ENXIO;
+	guard(mutex)(&card->devices_mutex);
 	dev = look_for_dev(card, device_data);
 	if (dev)
 		return __snd_device_register(dev);
@@ -193,6 +205,7 @@ int snd_device_register_all(struct snd_card *card)
 	
 	if (snd_BUG_ON(!card))
 		return -ENXIO;
+	guard(mutex)(&card->devices_mutex);
 	list_for_each_entry(dev, &card->devices, list) {
 		err = __snd_device_register(dev);
 		if (err < 0)
@@ -211,8 +224,23 @@ void snd_device_disconnect_all(struct snd_card *card)
 
 	if (snd_BUG_ON(!card))
 		return;
-	list_for_each_entry_reverse(dev, &card->devices, list)
+
+	for (;;) {
+		struct snd_device *iter;
+
+		dev = NULL;
+		mutex_lock(&card->devices_mutex);
+		list_for_each_entry_reverse(iter, &card->devices, list) {
+			if (iter->state == SNDRV_DEV_REGISTERED) {
+				dev = iter;
+				break;
+			}
+		}
+		mutex_unlock(&card->devices_mutex);
+		if (!dev)
+			return;
 		__snd_device_disconnect(dev);
+	}
 }
 
 /*
@@ -221,19 +249,29 @@ void snd_device_disconnect_all(struct snd_card *card)
  */
 void snd_device_free_all(struct snd_card *card)
 {
-	struct snd_device *dev, *next;
+	struct snd_device *dev, *iter;
+	int pass;
 
 	if (snd_BUG_ON(!card))
 		return;
-	list_for_each_entry_safe_reverse(dev, next, &card->devices, list) {
-		/* exception: free ctl and lowlevel stuff later */
-		if (dev->type == SNDRV_DEV_CONTROL ||
-		    dev->type == SNDRV_DEV_LOWLEVEL)
-			continue;
-		__snd_device_free(dev);
-	}
 
-	/* free all */
-	list_for_each_entry_safe_reverse(dev, next, &card->devices, list)
-		__snd_device_free(dev);
+	for (pass = 0; pass < 2; pass++) {
+		for (;;) {
+			dev = NULL;
+			mutex_lock(&card->devices_mutex);
+			list_for_each_entry_reverse(iter, &card->devices, list) {
+				if (pass == 0 && (iter->type == SNDRV_DEV_CONTROL ||
+						  iter->type == SNDRV_DEV_LOWLEVEL))
+					continue;
+				dev = iter;
+				break;
+			}
+			if (dev)
+				list_del(&dev->list);
+			mutex_unlock(&card->devices_mutex);
+			if (!dev)
+				break;
+			__snd_device_free(dev);
+		}
+	}
 }
diff --git a/sound/core/init.c b/sound/core/init.c
index d518cb8..04862e5 100644
--- a/sound/core/init.c
+++ b/sound/core/init.c
@@ -309,6 +309,7 @@ static int snd_card_init(struct snd_card *card, struct device *parent,
 	WARN_ON(IS_MODULE(CONFIG_SND) && !module);
 	card->module = module;
 	INIT_LIST_HEAD(&card->devices);
+	mutex_init(&card->devices_mutex);
 	init_rwsem(&card->controls_rwsem);
 	rwlock_init(&card->controls_rwlock);
 	INIT_LIST_HEAD(&card->controls);
-- 
2.43.0

