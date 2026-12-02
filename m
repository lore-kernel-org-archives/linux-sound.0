Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.75.44.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796180544;
	b=vBKYF9EfcxsfyPAaH5nyG0h9nreilQeJXE/4SzAI5FC2ktg2MGZwP+KZnEWsfZbglNSg
	 N9M8lo8I7XcBWUuB5Dd619iVr0nrCzKgUdizeLq8PsfN2xeu9EkG/fqD6CH6yv2qF4341
	 DuLWxI5PtAMM0nE8H7VTL6i9Urw7b5OLhYM5CaJadghuhCKFAQH5sqVqDuPoDclbiACWe
	 hJyZd8i0PcxCUm2WwJb9+8UGZ6gZ/ZCqTI4c8uD+bq2HRDJ2eP9K6oR3QzQLBZKIYfps4
	 /Fd3SWmdJTaysgrotxEaM2FyRs6kxkqwXtW8kLhWiZM9ezRIc9zjToACKZXisGsbAeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796180544;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:
	 References:X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=VQYKvrM25PlMt4ylzDhc7J21TkDATyl1X2XSOAc2hP8=;
	b=EcxGMLBn2jHxNc2GBm4NfyjNlOb6OblVIT+Ic8dkZR8MbPHnkgeosv7Mm6Ws3zhEEanS
	 sTkDyqVPYRWOl/j59W0Vm3FaLJT/orD4ajAQo8ZhJ5XYRZ5eg3luciefZrN5CxZUrRtWL
	 bZXpAFpQYr56XLkMbYhwesq7KMP6vScMHfH8XB40+IITRS0fjKyOZW36WDQdm1j4EYw8u
	 GMHOloRm073VV/Zh/WEN+NlK/G1/P5ujzgf8ccca5PgIHF/CH217o0kq2P0P0XO4CqUmV
	 wXlVpTUUI3OS7goc9mQpI0k3RY460LrKBRYXpoW2X3seF2bVkZJIt73bLPGay3Llp7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hust.edu.cn;
	spf=pass smtp.mailfrom=hust.edu.cn;
	arc=none smtp.remote-ip=13.75.44.102
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.75.44.102])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5E25B606A31A;
	Wed,  2 Dec 2026 03:02:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E25B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hust.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hust.edu.cn
Received: from hust.edu.cn (unknown [172.16.0.52])
	by app2 (Coremail) with UTF8SMTP id IQEQrMCWfhE1ig9rRakSAA--.2735S2;
	Wed, 02 Dec 2026 11:02:13 +0800 (CST)
Received: from [222.20.126.109] (unknown [222.20.126.109])
	by gateway (Coremail) with SMTP id _____wAHnRUYig9rJIg4AA--.32907S6;
	Wed, 02 Dec 2026 11:02:12 +0800 (CST)
From: Hanxiang Xu <xuhx@hust.edu.cn>
To: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] ALSA: hda/intel: serialize controller IRQ setup/teardown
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
In-Reply-To: <20261202093500.1-1-xuhx@hust.edu.cn>
References: <20261202093500.1-1-xuhx@hust.edu.cn>
X-CM-TRANSID:IQEQrMCWfhE1ig9rRakSAA--.2735S2
Authentication-Results: app2; spf=neutral smtp.mail=xuhx@hust.edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxurW5Cr1fJFWxurWxGr48Zwb_yoW5KF4rpF
	4jqrWIkFZxJFsagFsrG3W8uFZ8Wa4rGan8GrWkCw18Gr12kr9Ygws0kFyDuFyxCr1SyF12
	qrWjq3s5C3W5tFJanT9S1TB71UUUUUJqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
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
	CI42IY6xIIjxv20xvE14v26r4j6ryUMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI
	42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Gr0_Cr1lIxAIcVC2z2
	80aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IUY7WrtUUUUU==
X-CM-SenderInfo: bgsqjkayqyjmo6kx23oohg3hdfq/
Message-ID: <20261202013500.8fkUaf9_RZVtrk1XfuugtvvWy0gkxBk7wvyw1XukvdQ@z>

disable_msi_reset_irq() tears down and re-arms the controller IRQ with
no locking, from jackpoll work / DRM audio component notification
contexts, and azx_free() frees the same IRQ without synchronization
and without clearing bus->irq.  The interleavings range from double
free_irq() and torn PCI vector-domain state to request_irq()
completing after the chip memory was freed, leaving a shared-line
handler with a dev_id pointing into freed memory.

Serialize all IRQ (de)registration under chip->irq_mutex, set
hda->freed before the IRQ teardown and refuse fallback work once set,
and fix the bus->irq bookkeeping.

Cc: <stable@vger.kernel.org>
Signed-off-by: Hanxiang Xu <xuhx@hust.edu.cn>
---
 /home/xuhanxiang/project/race/verification/linux-7.4-rc5/sound/hda/common/hda_controller.h |  1 +
 /home/xuhanxiang/project/race/verification/linux-7.4-rc5/sound/hda/controllers/intel.c | 18 +++++++++++++++---

diff --git a//home/xuhanxiang/project/race/verification/linux-7.4-rc5/sound/hda/common/hda_controller.h b//home/xuhanxiang/project/race/verification/linux-7.4-rc5/sound/hda/common/hda_controller.h
index 38227f8..ab56d14 100644
--- a//home/xuhanxiang/project/race/verification/linux-7.4-rc5/sound/hda/common/hda_controller.h
+++ b//home/xuhanxiang/project/race/verification/linux-7.4-rc5/sound/hda/common/hda_controller.h
@@ -119,6 +119,7 @@
 
 	/* locks */
 	struct mutex open_mutex; /* Prevents concurrent open/close operations */
+	struct mutex irq_mutex; /* serializes IRQ setup/teardown */
 
 	/* PCM */
 	struct list_head pcm_list; /* azx_pcm list */

diff --git a//home/xuhanxiang/project/race/verification/linux-7.4-rc5/sound/hda/controllers/intel.c b//home/xuhanxiang/project/race/verification/linux-7.4-rc5/sound/hda/controllers/intel.c
index 5db800f..e5651d7 100644
--- a//home/xuhanxiang/project/race/verification/linux-7.4-rc5/sound/hda/controllers/intel.c
+++ b//home/xuhanxiang/project/race/verification/linux-7.4-rc5/sound/hda/controllers/intel.c
@@ -792,7 +792,12 @@
 static int azx_acquire_irq(struct azx *chip, int do_disconnect)
 {
 	struct hdac_bus *bus = azx_bus(chip);
+	struct hda_intel *hda = container_of(chip, struct hda_intel, chip);
 	int ret;
+
+	guard(mutex)(&chip->irq_mutex);
+	if (hda->freed)
+		return -EIO;
 
 	if (!chip->msi || pci_alloc_irq_vectors(chip->pci, 1, 1, PCI_IRQ_MSI) < 0) {
 		ret = pci_alloc_irq_vectors(chip->pci, 1, 1, PCI_IRQ_INTX);
@@ -1392,8 +1397,11 @@
 		azx_stop_chip(chip);
 	}
 
+	hda->freed = 1;
+	guard(mutex)(&chip->irq_mutex);
 	if (bus->irq >= 0)
-		free_irq(bus->irq, (void*)chip);
+		free_irq(bus->irq, (void *)chip);
+	bus->irq = -1;
 
 	azx_free_stream_pages(chip);
 	azx_free_streams(chip);
@@ -1403,8 +1411,6 @@
 
 	if (chip->driver_caps & AZX_DCAPS_I915_COMPONENT)
 		snd_hdac_i915_exit(bus);
-
-	hda->freed = 1;
 }
 
 static int azx_dev_disconnect(struct snd_device *device)
@@ -1807,6 +1813,7 @@
 
 	chip = &hda->chip;
 	mutex_init(&chip->open_mutex);
+	mutex_init(&chip->irq_mutex);
 	chip->card = card;
 	chip->pci = pci;
 	chip->ops = &pci_hda_ops;
@@ -2093,7 +2100,12 @@
 static int disable_msi_reset_irq(struct azx *chip)
 {
 	struct hdac_bus *bus = azx_bus(chip);
+	struct hda_intel *hda = container_of(chip, struct hda_intel, chip);
 	int err;
+
+	guard(mutex)(&chip->irq_mutex);
+	if (hda->freed)
+		return -EIO;
 
 	free_irq(bus->irq, chip);
 	bus->irq = -1;

-- 
2.43.0

