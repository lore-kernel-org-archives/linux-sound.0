Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=207.46.229.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796180518;
	b=bmAJYPBXGeFxGts/fDV7V+Hw0RFVkvmBy0Zx3X42ww+ENleAC6OCTI4k7AhsosIrZcF3
	 i4Izzun61OibyVEIQDCuQMkRlnuIxbS4zY88Fpiw83KKL/FqENKv5QIhCHbSQbI6xmw4W
	 OJA16XS4HrnL53JI98YfdkMu5v8J1JQQT5PYSUYPZSUBN3Ec7kbhJC70ViPFmaBsiAUzn
	 kqyEIuR3b9NVaiL/yze6AeUbCYBUOjfDpdH742Gg3s9xWSRgg1qkb3YQQAdXCHrvGoSYj
	 GVXRksP2C+lxhZgNz6lpsVHlaltt2LoTB+psny2bd/Vjwiv8rBpS64lEtEBd6V9L7OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796180518;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:
	 References:X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=hyEVziQCmcY1jeDJF0Z0KcuT6N4Eo265qcF/q9nvYWs=;
	b=dr+pNhXJvox7O4DZG7r+l4P5dgS45OHnyrP7UAxzoK/EheAq7hlUIx9+hqJq6+ImlJu1
	 7WXtnhk5jktipBWfQ6smrwz1WDG1GX4VlRcDZ8oWLEasVo8GDQpzTtSW0NFwFEaj0xp9I
	 lkQiDEIP0WB2XtOH0GqjJ4qPM62afeTIIeEZkoYrI2zpE9VccOkvaU+cViZbHkeKegl+R
	 W0nuWQoA8wU20Iw9HGjNKk/ToOzLSurC5DVjBdibWtwJ9Q3CqtbyoNCzJ5ObitfWdrmSV
	 f4N1Ja9LB15CYCFNWgesQICLltQxOr8r6bywTh6/RJO1DwMMk9pZx3so/TVIgJj60Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hust.edu.cn;
	spf=pass smtp.mailfrom=hust.edu.cn;
	arc=none smtp.remote-ip=207.46.229.174
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [207.46.229.174])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8A4E4606A323;
	Wed,  2 Dec 2026 03:01:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A4E4606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hust.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hust.edu.cn
Received: from hust.edu.cn (unknown [172.16.0.52])
	by app1 (Coremail) with UTF8SMTP id IAEQrMAmbs8fig9rYFM4AA--.9603S2;
	Wed, 02 Dec 2026 11:01:51 +0800 (CST)
Received: from [222.20.126.109] (unknown [222.20.126.109])
	by gateway (Coremail) with SMTP id _____wAHnRUYig9rJIg4AA--.32907S3;
	Wed, 02 Dec 2026 11:01:50 +0800 (CST)
From: Hanxiang Xu <xuhx@hust.edu.cn>
To: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH 2/3] ALSA: hda: split the lock_devices pseudo-lock from card->shutdown
Date: Wed, 02 Dec 2026 09:30:00 +0800
Message-ID: <20261202093000.2-1-xuhx@hust.edu.cn>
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
In-Reply-To: <20261202093000.1-1-xuhx@hust.edu.cn>
References: <20261202093000.1-1-xuhx@hust.edu.cn>
X-CM-TRANSID:IAEQrMAmbs8fig9rYFM4AA--.9603S2
Authentication-Results: app1; spf=neutral smtp.mail=xuhx@hust.edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW7KryUurWfWFy8CF4rZrWxtFb_yoW8tF1fpF
	yvgFW3Cr9rur409F1kur12gFy8W393W3W3Gw4Fg348Crs8KryrZw4jkry7ZrWFqws3KFsF
	qryxW34kJ3s8JaUanT9S1TB71UUUUUJqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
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

snd_hda_lock_devices()/snd_hda_unlock_devices() reuse card->shutdown
as a reversible pseudo-lock while a codec reconfiguration detaches the
codec driver.  A PCI unbind entering snd_card_free() inside that
window gets snd_card_disconnect() skipped entirely (the minors stay
registered and snd_cards[] stays populated), and then blocks forever
in snd_card_free()'s wait_for_completion(): the completion is only
fired from snd_card_do_free(), which needs the card reference count to
reach zero, and the outstanding minor references prevent that.

Track the pseudo-lock in a separate card->pseudo_locked flag so that
snd_card_disconnect() keeps performing a real teardown while the
driver is detached; the flag stays protected by card->files_lock.

Cc: <stable@vger.kernel.org>
Signed-off-by: Hanxiang Xu <xuhx@hust.edu.cn>
---
 include/sound/core.h |  1 +
 sound/hda/common/codec.c |  8 +++++---

diff --git a/include/sound/core.h b/include/sound/core.h
index d658496..b3ab6a8 100644
--- a/include/sound/core.h
+++ b/include/sound/core.h
@@ -140,6 +140,7 @@
 								state */
 	spinlock_t files_lock;		/* lock the files for this card */
 	int shutdown;			/* this card is going down */
+	bool pseudo_locked;		/* hda pseudo device lock */
 	struct completion *release_completion;
 	struct device *dev;		/* device assigned to this card */
 	struct device card_dev;		/* cardX object for sysfs */

diff --git a/sound/hda/common/codec.c b/sound/hda/common/codec.c
index e367cc1..d8af9cc 100644
--- a/sound/hda/common/codec.c
+++ b/sound/hda/common/codec.c
@@ -1758,7 +1758,9 @@
 	guard(spinlock)(&card->files_lock);
 	if (card->shutdown)
 		return -EINVAL;
-	card->shutdown = 1;
+	if (card->pseudo_locked)
+		return -EINVAL;
+	card->pseudo_locked = 1;
 	if (!list_empty(&card->ctl_files))
 		goto err_clear;
 
@@ -1775,7 +1777,7 @@
 	return 0;
 
  err_clear:
-	card->shutdown = 0;
+	card->pseudo_locked = 0;
 	return -EINVAL;
 }
 EXPORT_SYMBOL_GPL(snd_hda_lock_devices);
@@ -1789,7 +1791,7 @@
 	struct snd_card *card = bus->card;
 
 	guard(spinlock)(&card->files_lock);
-	card->shutdown = 0;
+	card->pseudo_locked = 0;
 }
 EXPORT_SYMBOL_GPL(snd_hda_unlock_devices);
 

-- 
2.43.0

