Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.76.78.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796180539;
	b=KOpZzF6pb4t3TD4gGXDmI1lPTpS0GshATsDqD1JA520nVLX2NTyOtSP0o+mpVIJXkB5c
	 3Kyunjm0l3DsQ8PJfl1QJJu48Dp0PEwLaOb/p+CLONI4xITJfJxLWEJxRCR6ui/Lx0U4K
	 NsRxALqTo83mvZbwmTnnvaNOcN8FOTkm+3Aq/2x6vKN1i6pNBWWsDylXeXfMjkdEduXdM
	 Geu25LTAN1+lXre5bH9Vvl/dNGNgwOCbgQE5//UqKjwJwP2GbTxJDptpCRXclYyt2FN12
	 DMYiUvJzHPI7jgJTrFeI1aMip/FVk3vGu0Tca18rcJOnuz1TzSvC+Kc+B7SmQx8joxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796180539;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:
	 References:X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=QGRCOf/VG3BzvBXqBm4oki/UhNS2o+RsBwwAfIkQku0=;
	b=AbF0ccukBsU5OWhtYXQlgYXrYqKj5vASLTk14xp74Pp1HkUB4pejslvuORx3iov2RVqL
	 QOD2qbGEdLRpfHuc11jSgasPq4LLU0RXVbsaxH6qepfdT2gwc5jHkAEBZ+DCWoH7o4hVe
	 fF1TEpOQ7IA2OyaofE4Wkhnmf7oXEiZSzxbpDoGCoNis/xmchbOzEZ+hdh3llTQwhFqdN
	 e4KivMSchHq0zGJ1Fb2QAMNDBtu1UIwIlypy1575WLVK1YXrOsQ6XgLmMqhguymZrs/v1
	 hGSOUQRMuWIIZOdpFO4Fm+pIvg7fD36nqEEhOBaheYQ5jXSRAGVsonuBDw/52X6IH8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hust.edu.cn;
	spf=pass smtp.mailfrom=hust.edu.cn;
	arc=none smtp.remote-ip=13.76.78.106
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.76.78.106])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DB4F4606A31A;
	Wed,  2 Dec 2026 03:02:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB4F4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hust.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hust.edu.cn
Received: from hust.edu.cn (unknown [172.16.0.52])
	by app2 (Coremail) with UTF8SMTP id IQEQrMDGrA8xig9rQKkSAA--.2797S2;
	Wed, 02 Dec 2026 11:02:09 +0800 (CST)
Received: from [222.20.126.109] (unknown [222.20.126.109])
	by gateway (Coremail) with SMTP id _____wAHnRUYig9rJIg4AA--.32907S5;
	Wed, 02 Dec 2026 11:02:04 +0800 (CST)
From: Hanxiang Xu <xuhx@hust.edu.cn>
To: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] ALSA: core: serialize snd_card_register() against card teardown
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
In-Reply-To: <20261202093000.3-1-xuhx@hust.edu.cn>
References: <20261202093000.3-1-xuhx@hust.edu.cn>
X-CM-TRANSID:IQEQrMDGrA8xig9rQKkSAA--.2797S2
Authentication-Results: app2; spf=neutral smtp.mail=xuhx@hust.edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxArWkJw1fWr1xAF1kZF4Dtwb_yoWrWF48pF
	n0q39akrW7Wrs3Zrs3XF12gF98W3WxCa1Yqw48Ca4UCr1rCryFvrWqkFyDuryFgr9xAFWj
	qry5Xws0ka45t3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9lb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1le2I262IYc4
	CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8C
	rVC2j2WlYx0EF7xvrVAajcxG14v26r4UJVWxJr1lYx0E74AGY7Cv6cx26r4fZr1UJr1lYx
	0Ec7CjxVAajcxG14v26r4UJVWxJr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48J
	MxkIecxEwVCm-wCF04k20xvY0x0EwIxGrwCF04k20xvE74AGY7Cv6cx26r4fZr1UJr1l4I
	8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AK
	xVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcV
	AFwI0_JFI_Gr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8I
	cIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E14v26r
	4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUkylkDUUUU
X-CM-SenderInfo: bgsqjkayqyjmo6kx23oohg3hdfq/

snd_card_register() can be re-entered on an online card (HDA reconfig
path and hda_codec_driver_probe()) and walks card->devices, re-reads
card->registered, re-inserts snd_cards[] and registers info entries
with no serialization against a concurrent snd_card_disconnect()/
snd_card_free().  The release fires as soon as the last card reference
drops, so the release-phase list_del() + kfree() of the snd_devices
races the register-side traversal.  This was observed as a
wild-pointer read of a LIST_POISON-derived address in
snd_device_register_all(), escalating to a general protection fault.

Pin the card and serialize snd_card_register() with a
card->disconnect_mutex, bailing out when card->shutdown is set.

Cc: <stable@vger.kernel.org>
Signed-off-by: Hanxiang Xu <xuhx@hust.edu.cn>
---
 /home/xuhanxiang/project/race/verification/linux-7.4-rc5/include/sound/core.h |  1 +
 /home/xuhanxiang/project/race/verification/linux-7.4-rc5/sound/core/init.c | 32 ++++++++++++++++++++++++++++----

diff --git a//home/xuhanxiang/project/race/verification/linux-7.4-rc5/include/sound/core.h b//home/xuhanxiang/project/race/verification/linux-7.4-rc5/include/sound/core.h
index d658496..3d98cff 100644
--- a//home/xuhanxiang/project/race/verification/linux-7.4-rc5/include/sound/core.h
+++ b//home/xuhanxiang/project/race/verification/linux-7.4-rc5/include/sound/core.h
@@ -140,6 +140,7 @@
 								state */
 	spinlock_t files_lock;		/* lock the files for this card */
 	int shutdown;			/* this card is going down */
+	struct mutex disconnect_mutex;	/* serializes disconnect/free/register */
 	struct completion *release_completion;
 	struct device *dev;		/* device assigned to this card */
 	struct device card_dev;		/* cardX object for sysfs */

diff --git a//home/xuhanxiang/project/race/verification/linux-7.4-rc5/sound/core/init.c b//home/xuhanxiang/project/race/verification/linux-7.4-rc5/sound/core/init.c
index d518cb8..6d99f14 100644
--- a//home/xuhanxiang/project/race/verification/linux-7.4-rc5/sound/core/init.c
+++ b//home/xuhanxiang/project/race/verification/linux-7.4-rc5/sound/core/init.c
@@ -318,6 +318,7 @@
 	xa_init(&card->ctl_hash);
 #endif
 	spin_lock_init(&card->files_lock);
+	mutex_init(&card->disconnect_mutex);
 	INIT_LIST_HEAD(&card->files_list);
 	mutex_init(&card->memory_mutex);
 #ifdef CONFIG_PM
@@ -881,10 +882,22 @@
 	if (snd_BUG_ON(!card))
 		return -EINVAL;
 
+	get_device(&card->card_dev);
+	mutex_lock(&card->disconnect_mutex);
+
+	if (card->shutdown) {
+		put_device(&card->card_dev);
+		mutex_unlock(&card->disconnect_mutex);
+		return -ENODEV;
+	}
+
 	if (!card->registered) {
 		err = device_add(&card->card_dev);
-		if (err < 0)
+		if (err < 0) {
+			put_device(&card->card_dev);
+			mutex_unlock(&card->disconnect_mutex);
 			return err;
+		}
 		card->registered = true;
 	} else {
 		if (card->managed)
@@ -893,17 +906,26 @@
 
 	if (card->managed) {
 		err = devm_add_action(card->dev, trigger_card_free, card);
-		if (err < 0)
+		if (err < 0) {
+			put_device(&card->card_dev);
+			mutex_unlock(&card->disconnect_mutex);
 			return err;
+		}
 	}
 
 	err = snd_device_register_all(card);
-	if (err < 0)
+	if (err < 0) {
+		put_device(&card->card_dev);
+		mutex_unlock(&card->disconnect_mutex);
 		return err;
+	}
 	scoped_guard(mutex, &snd_card_mutex) {
 		if (snd_cards[card->number]) {
 			/* already registered */
-			return snd_info_card_register(card); /* register pending info */
+			err = snd_info_card_register(card); /* register pending info */
+			put_device(&card->card_dev);
+			mutex_unlock(&card->disconnect_mutex);
+			return err < 0 ? err : 0;
 		}
 		if (*card->id) {
 			/* make a unique id name from the given string */
@@ -922,6 +944,8 @@
 		snd_cards[card->number] = card;
 	}
 	err = snd_info_card_register(card);
+	put_device(&card->card_dev);
+	mutex_unlock(&card->disconnect_mutex);
 	if (err < 0)
 		return err;
 

-- 
2.43.0

