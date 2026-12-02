Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.187.6.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181039;
	b=bwaGLsmykxxbLiDlTo5aJ73q/rjGLa0WWCmIbF++af5qsgfm21em3bJLjLlqCUv+asY8
	 Pdbn4YhK8u4jMXlt/t8AJ839wTU2Zay54pPJWMg3hK3DycL7B4VkuVmE8bzQS/+OofeBx
	 iaFjABllhI+5735Yh8sm6hr6H5WL6Ns33b83ttMFH5OFcdH0kS7ncpEJX6uT9ei8D8Bg+
	 KV8Lx9qEL/BPm1DBbYPIDEd4IUXeVtu1CgDuROp/7o/2Zh8py7TJK/Mc0xB+VxuohjPuW
	 p9QoRSALX3gmS1x8o58YGqEH4gsl0Sl3jf+G3+Kz5TriZA5QKt/FfQZmFM663exSJSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181039;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=QkELUZNBzyE6pY7Mc4V9wUEt0tBd/gg8qSX5MHDtxc0=;
	b=08LPYdaDmzx40qUE60j726ceFRGM5w6rWJMFzi/z9t5Phr7zchrMNixrtrAMbIjJyCbG
	 R8Jx3uOBQH9RISLXE2QeaemN5KnFDgo9C00QvgR1+ywE+lS2AGsYbeEISBP2D4yFiTnIm
	 g6dFjx3DH5731avtwRuH/6WP9ok8a6OSfmSexTSeQz/FQ7lg7CLvVJfLtWF6OnwO1h+UA
	 lByc0zyY8fpHSunH+f2/KKAs0mcNBV6ORw2HvG7VF2/3XoZu5nTJpGIV+leDLnmyKr0Xt
	 wze47HxHsxsTB1B0Vvnv+AHce/DFl6b1s+0qtWkKYZ/m3VLUphNYb3ETExpq+xnDyJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hust.edu.cn;
	spf=pass smtp.mailfrom=hust.edu.cn;
	arc=none smtp.remote-ip=52.187.6.220
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [52.187.6.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2D8C7606A322;
	Wed,  2 Dec 2026 03:10:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D8C7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hust.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hust.edu.cn
Received: from hust.edu.cn (unknown [172.16.0.52])
	by app1 (Coremail) with UTF8SMTP id IAEQrMDmK80rjA9rJmQ4AA--.7629S2;
	Wed, 02 Dec 2026 11:10:35 +0800 (CST)
Received: from [222.20.126.109] (unknown [222.20.126.109])
	by gateway (Coremail) with SMTP id _____wAnzBX0iw9rvpE4AA--.26958S4;
	Wed, 02 Dec 2026 11:10:30 +0800 (CST)
From: Hanxiang Xu <xuhx@hust.edu.cn>
To: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] ALSA: hwdep: do not free a still-open hwdep on single-device teardown
Date: Tue, 02 Dec 2026 10:07:03 +0800
Message-ID: <20261202100703.1-1-xuhx@hust.edu.cn>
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
X-CM-TRANSID:IAEQrMDmK80rjA9rJmQ4AA--.7629S2
Authentication-Results: app1; spf=neutral smtp.mail=xuhx@hust.edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW7tw43Xw4UKw4kGw4kXw43Jrb_yoW8AryDpF
	s8GayYkFWUGr18C3W5XFs7XFyUKF4Iya4ruw45Ww1akr15Zr95KF1jkry293WUGrW8GF1U
	urWUuayrJrW3AF7anT9S1TB71UUUUUJqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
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

An independent teardown path calls snd_device_free(card, hwdep),
which runs snd_hwdep_free(): it kfrees the struct snd_hwdep without
waiting for hwdep->used to drop.  Open descriptors keep
file->private_data pointing at the freed object with the real hwdep
f_ops, and their in-flight or later operations (ioctl/read/poll and
the final close) are use-after-frees.  The card-wide path swaps
file->f_op for stub operations, but a single-device teardown never
runs it.

Refuse the free while hwdep->used is non-zero: __snd_device_free()
still unlinks the snd_device wrapper, so the card never revisits the
device, and the object stays valid for the open descriptors.

Cc: <stable@vger.kernel.org>
Signed-off-by: Hanxiang Xu <xuhx@hust.edu.cn>
---
 sound/core/hwdep.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/sound/core/hwdep.c b/sound/core/hwdep.c
index fb90348..0d22c30 100644
--- a/sound/core/hwdep.c
+++ b/sound/core/hwdep.c
@@ -337,14 +337,17 @@ static const struct file_operations snd_hwdep_f_ops = {
 	.mmap		=	snd_hwdep_mmap,
 };
 
-static void snd_hwdep_free(struct snd_hwdep *hwdep)
+static int snd_hwdep_free(struct snd_hwdep *hwdep)
 {
 	if (!hwdep)
-		return;
+		return 0;
+	if (hwdep->used)
+		return -EBUSY;
 	if (hwdep->private_free)
 		hwdep->private_free(hwdep);
 	put_device(hwdep->dev);
 	kfree(hwdep);
+	return 0;
 }
 
 /**
@@ -412,8 +415,7 @@ EXPORT_SYMBOL(snd_hwdep_new);
 
 static int snd_hwdep_dev_free(struct snd_device *device)
 {
-	snd_hwdep_free(device->device_data);
-	return 0;
+	return snd_hwdep_free(device->device_data);
 }
 
 static int snd_hwdep_dev_register(struct snd_device *device)
-- 
2.43.0

