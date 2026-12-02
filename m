Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.76.78.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796180663;
	b=JeujxBjKZLrmMp985fdoJvPkCZuf84Rqc6YqgZ6qpnowjLdE0U2FcDdmn9f7Y4ktx6sk
	 mezohgxo/F5LLs08dmmnhlhCf9aLrMdKprAWRhtip3/FOmGltXl1srcXS5c2C4mkG2UfI
	 AZ6rWH8foIbAS1JX/Cu3wfdHlijVRbSOHcWb5cRUK3q0iy72k4IUdSR7WxQcJJFnk8GWQ
	 6yc43tuFGJLHmF6JfYKWRx9JetM4SlSnnceBl6O8SDFxO+mTS4oHo7DdOTWl38YXXoJaB
	 FKWtMFmrvfuhOIPUBW+dH4Kifm9sfpaJ6jcFu8bD1sxzwTS5mvp5CtSYiXry1MUATMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796180663;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=6IuLs7gX3cpcPh82EyNYDKCRy7jELZvS4v2t+yLk4hk=;
	b=WOF9mztDcnLO3FpxWdwuNlP5r7cUDOVIv8ZkAYSwEDwv5r74wL4+2bZCUpJkDM3BIb48
	 eOhVnCGpqIKzEJlQsjuNsb4Fwu2RuFDwflBYBsKT/rXIftKqODDGk9reelFGlhVjbu1mM
	 7CjeFtfjjspVQNNmgxd0wdcTVMy1uwWbuaxi6MkbfLnLzzyeT5YbIzJf7TvUYPwNJx8nD
	 gnHpVRJGcheW2ntZPA9c8QxRDCSNQmNpg+b7u9zXzDQ80qNOBg6LbOVuWiYGZaI4WAId4
	 7vSsX8zX0DTpt5QYzAgjjPnisQj6tDpAWgnWB++Cp978OErNizSkEkfmGrAT3LG1mjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hust.edu.cn;
	spf=pass smtp.mailfrom=hust.edu.cn;
	arc=none smtp.remote-ip=13.76.78.106
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.76.78.106])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3F2A9606A323;
	Wed,  2 Dec 2026 03:04:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F2A9606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hust.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hust.edu.cn
Received: from hust.edu.cn (unknown [172.16.0.52])
	by app1 (Coremail) with UTF8SMTP id IAEQrMBmq8y0ig9rolg4AA--.7499S2;
	Wed, 02 Dec 2026 11:04:20 +0800 (CST)
Received: from [222.20.126.109] (unknown [222.20.126.109])
	by gateway (Coremail) with SMTP id _____wA32zyxig9rNos4AA--.32980S2;
	Wed, 02 Dec 2026 11:04:17 +0800 (CST)
From: Hanxiang Xu <xuhx@hust.edu.cn>
To: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] ALSA: hwdep: keep struct snd_hwdep alive until the last open file is closed
Date: Tue, 02 Dec 2026 10:30:00 +0800
Message-ID: <20261202103000.1-1-xuhx@hust.edu.cn>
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
X-CM-TRANSID:IAEQrMBmq8y0ig9rolg4AA--.7499S2
Authentication-Results: app1; spf=neutral smtp.mail=xuhx@hust.edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxGr13JF4fAr17GFWktFyUAwb_yoW5Jw4xpF
	s8Gay5KFWUGr18J3ZxJFZ7WF1ayF4xtayrur1fX3W2kFyrZryFyFW8ZryUuFW5Zry8ua1U
	ur47ua48Kr47JFJanT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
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
	AFwI0_Gr0_Xr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8I
	cIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E14v26r
	4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUkylkDUUUU
X-CM-SenderInfo: bgsqjkayqyjmo6kx23oohg3hdfq/

When a sub-driver removes its hwdep device from a live card with
snd_device_free(), snd_hwdep_dev_disconnect() does not wait for open
files and snd_hwdep_free() immediately kfree()s struct snd_hwdep.
Open files keep file->private_data pointing at the freed object, so
an in-flight ioctl dereferences hw->ops and the delayed close() runs
snd_hwdep_release() on the freed memory (hw->card->module,
hw->open_mutex, hw->used).

Anchor the lifetime of struct snd_hwdep on its embedded device: the
release callback now performs the kfree(), opening the device takes a
reference and every close/error path drops it again.  snd_hwdep_free()
only releases the registry reference.

Cc: <stable@vger.kernel.org>
Signed-off-by: Hanxiang Xu <xuhx@hust.edu.cn>
---
 sound/core/hwdep.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/sound/core/hwdep.c b/sound/core/hwdep.c
index fb9034897c561b2df01c655728afad550f010c85..bddd74ee1014e7117c51c7592d6960cc3b5729b0 100644
@@ -84,8 +84,10 @@
 		return -ENXIO;
 	if (hw == NULL)
 		return -ENODEV;
+	get_device(hw->dev);
 
 	if (!try_module_get(hw->card->module)) {
+		put_device(hw->dev);
 		snd_card_unref(hw->card);
 		return -ENODEV;
 	}
@@ -137,8 +139,10 @@ static int snd_hwdep_open(struct inode *inode, struct file * file)
 		}
 	}
 	mutex_unlock(&hw->open_mutex);
-	if (err < 0)
+	if (err < 0) {
 		module_put(hw->card->module);
+		put_device(hw->dev);
+	}
 	snd_card_unref(hw->card);
 	return err;
 }
@@ -159,6 +163,7 @@ static int snd_hwdep_release(struct inode *inode, struct file * file)
 
 	snd_card_file_remove(hw->card, file);
 	module_put(mod);
+	put_device(hw->dev);
 	return err;
 }
 
@@ -337,6 +342,13 @@ static int snd_hwdep_mmap(struct file * file, struct vm_area_struc...
 	.mmap		=	snd_hwdep_mmap,
 };
 
+static void snd_hwdep_dev_release(struct device *dev)
+{
+	struct snd_hwdep *hwdep = container_of(dev, struct snd_hwdep, dev);
+
+	kfree(hwdep);
+}
+
 static void snd_hwdep_free(struct snd_hwdep *hwdep)
 {
 	if (!hwdep)
@@ -344,7 +356,6 @@ static void snd_hwdep_free(struct snd_hwdep *hwdep)
 	if (hwdep->private_free)
 		hwdep->private_free(hwdep);
 	put_device(hwdep->dev);
-	kfree(hwdep);
 }
 
 /**
@@ -392,6 +403,7 @@ static void snd_hwdep_free(struct snd_hwdep *hwdep)
 		snd_hwdep_free(hwdep);
 		return err;
 	}
+	hwdep->dev->release = snd_hwdep_dev_release;
 
 	dev_set_name(hwdep->dev, "hwC%iD%i", card->number, device);
 #ifdef CONFIG_SND_OSSEMUL
-- 
2.43.0

