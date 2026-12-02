Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796180525;
	b=YZ0P7bAukuP4TEWrHJApNmXkh/L80PPZQ7TgdITc59tyqzVz7Yrtu1YhxGY8UKQR3xKw
	 DK0CdPtbDFgPdB1yfrv2oHgtxgcfHA9kDDz4sHpVkXx5KOBnPCQTqvZfek+VEp5CCnoNv
	 gR14nPXuVRujlnBf2R8Gb3LZUHo07LYe7RcEK7no2ERMlH93x71R5bY3oXFKtMROoEC1W
	 sUPv3aDSonT8wKpsrbLR7v4JaX6jReSv0kT8wE4lq2zSAkXBz7sZBlHKujLq/3AJHsxqS
	 pFXS6w1lSZljyvhWbCAUs39xH12lG7Np5bzwPhW8nEuSyTQ+mNvIZB9SZDnM55cZlEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796180525;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:
	 References:X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=nrTaa9EBS/HOCWP0dXLC0CNR9xXN4Lj4nlyreFEBzFk=;
	b=MpIYGF02jGjWtAZaDs4/+cJv65MAR17acBrxQ5ysHQDEjXiR4SRXO6gpvJQ1lT90HNzF
	 kgfZvhdXb2SeJSNGSN2/h4AEJzfQGJkP954bVHdvSskhUsjGvp3V3nM1ZR9GQjo6SDUpP
	 7G0LVr7trzyIO6cz+naVUdMDVkOaLi0ERwrV+WwX/mnLuoopzx72NdUong9FMVv8BmMcE
	 4Yb4o8ueVaDhVX4hidW4Uy4ZPRScc3IzW7H6GFJ7sYcK3/9N9pR6PCHVu+ArBjWwzLRTE
	 MK4hp7eG+XbO5i+puzrnhLz9MTQrefYSblQToT11GgXl0ApnjlKJxnh/GaeT7o7lq+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hust.edu.cn;
	spf=pass smtp.mailfrom=hust.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A7537606A323;
	Wed,  2 Dec 2026 03:02:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7537606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hust.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hust.edu.cn
Received: from hust.edu.cn (unknown [172.16.0.52])
	by app1 (Coremail) with UTF8SMTP id IAEQrMB2usspig9ri1M4AA--.7393S2;
	Wed, 02 Dec 2026 11:02:01 +0800 (CST)
Received: from [222.20.126.109] (unknown [222.20.126.109])
	by gateway (Coremail) with SMTP id _____wAHnRUYig9rJIg4AA--.32907S4;
	Wed, 02 Dec 2026 11:01:54 +0800 (CST)
From: Hanxiang Xu <xuhx@hust.edu.cn>
To: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH 3/3] ALSA: hda: quiesce the codec at codec-device disconnect
Date: Wed, 02 Dec 2026 09:30:00 +0800
Message-ID: <20261202093000.3-1-xuhx@hust.edu.cn>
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
In-Reply-To: <20261202093000.2-1-xuhx@hust.edu.cn>
References: <20261202093000.2-1-xuhx@hust.edu.cn>
X-CM-TRANSID:IAEQrMB2usspig9ri1M4AA--.7393S2
Authentication-Results: app1; spf=neutral smtp.mail=xuhx@hust.edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW7AF48CrykJrykZw45WF45Jrb_yoW8XFWfpF
	yrWFyrJFy3WF4I9rn7Xa1Uu3WUCF98u3WrJ34jy3W2kr1DG34rt340y3429a13Cr9akF12
	vrW2q34kGr4rAaUanT9S1TB71UUUUUJqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBqb7Iv0xC_KF4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1ln4kS14v26r
	1Y6r17M2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx1l5I8C
	rVACY4xI64kE6c02F40Ex7xfMcIj64x0Y40En7xvr7AKxVW8Jr0_Cr1UMcIj6x8ErcxFaV
	Av8VW8uFyUJr1UMcIj6xkF7I0En7xvr7AKxVW8Jr0_Cr1UMcvjeVCFs4IE7xkEbVWUJVW8
	JwACjcxG0xvEwIxGrwCY02Avz4vE-syl42xK82IYc2Ij64vIr41l42xK82IY6x8ErcxFaV
	Av8VW8uFyUJr1UMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4l
	x2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrw
	CI42IY6xIIjxv20xvE14v26r1I6r4UMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI
	42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Gr0_Cr1lIxAIcVC2z2
	80aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU0t73PUUUUU==
X-CM-SenderInfo: bgsqjkayqyjmo6kx23oohg3hdfq/

The codec poll work is cancelled and the jack table is released only
when the codec driver detaches, which in the card release phase
happens after snd_device_free_all() already freed the JACK devices -
so an in-flight poll work item or jack callback can touch memory that
was freed earlier in the same pass.

Add a .dev_disconnect callback for the codec snd_device that cancels
the poll work, waits out in-flight PCM users and detaches the codec
driver.  The quiesce now happens in the disconnect phase, while every
other device on the card is still alive.

Cc: <stable@vger.kernel.org>
Signed-off-by: Hanxiang Xu <xuhx@hust.edu.cn>
---
 sound/hda/common/codec.c | 11 +++++++++++

diff --git a/sound/hda/common/codec.c b/sound/hda/common/codec.c
index e367cc1..4c25c82 100644
--- a/sound/hda/common/codec.c
+++ b/sound/hda/common/codec.c
@@ -834,6 +834,16 @@
 	return 0;
 }
 
+static int snd_hda_codec_dev_disconnect(struct snd_device *device)
+{
+	struct hda_codec *codec = device->device_data;
+
+	cancel_delayed_work_sync(&codec->jackpoll_work);
+	snd_refcount_sync(&codec->pcm_ref);
+	device_release_driver(hda_codec_dev(codec));
+	return 0;
+}
+
 /**
  * snd_hda_codec_unregister - Unregister specified codec device
  * @codec: codec device to unregister
@@ -977,6 +987,7 @@
 	int err;
 	static const struct snd_device_ops dev_ops = {
 		.dev_register = snd_hda_codec_dev_register,
+		.dev_disconnect = snd_hda_codec_dev_disconnect,
 		.dev_free = snd_hda_codec_dev_free,
 	};
 

-- 
2.43.0

