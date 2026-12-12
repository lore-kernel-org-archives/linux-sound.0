Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067748;
	b=XZRBMYRPauovUhSEPvBb5NVDTAHm/fFafTlLQutT8lSDEpqj7jtesN7DblGwBebDcJgi
	 oyFq+D9XRn/RW/fA0Khsh8w/fRH08y/Fy2b38JbSsP/qvYOvrt94aCD4Bcj5h09qf25U3
	 kVeXwwTiJOXTuv+iLPaqjiaq1qtpH58v8g1+G3W079SoghgMr7jLE67uLPPSUdyo/kH8W
	 pBvhFtOBfco5ZEr8IrFOlm30hkjHfkNjKaLWH0cOdoaV8MRqdBEi+7m/UsxhYfyScDvSE
	 y9vi5sqPMI/ohk60FBFXoacNWX8dRGLrXBPklRbzGgs2O+iTQ9fAP87wS16Tc9lXjcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067748;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=KLqvUdSKp3b639f46zJIGpjLivM3uLMT7H9jbR/oP9M=;
	b=WQDCU8aPjynILxOS4ZUGy6gbzLRB8DOGznZ9rKWlhrUIiyMLkkPpPj9JUzA3PH5DDzTp
	 CVEXjBcpxFp0rJtSuS7iwmXevzmKiafYM1oFGcGiQYepLdSe9CMtdsBu+5wpOQ01UsN56
	 3ilYJb1vwfyh592YCUcvwhw5kNfBqb04xkdARifmfrm/mpUzl8otDKC80rx7WAHVF0Nd3
	 0PIGkxwL0j+82LKfhCNGXB/GwehLz4NDqlrhlCWmmpA6vcF8nQ4SA4pyqlxff9LV6pQU0
	 clYN9drxsIfJZ7Xv+7jwVTKPY9PbKlFKSh0y/CwzZ/4ZM6/edObJPNyayOlnTZ8sSZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=hZkSLNgM;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7811D606A32F;
	Sat, 12 Dec 2026 09:29:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7811D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=hZkSLNgM
Received: from PKU.. (unknown [61.148.245.227])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ad916a7;
	Sat, 12 Dec 2026 17:29:03 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Oder Chiou <oder_chiou@realtek.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Hao Jiang <haojiang@stu.pku.edu.cn>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ASoC: rt5663: cancel the jack detect work on remove
Date: Sat, 12 Dec 2026 17:29:02 +0800
Message-Id: <20261212092902.2753302-1-haojiang@stu.pku.edu.cn>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa26995a21c03a1kunm7803b7ee111114
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDTx1OVh4dQxoaHUseSEpCQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKT0NVSU9OVUlJTFlXWRYaDxIVHRRZQVlPS0hVSktISk
	9ITFVKS0tVSkJLS1kG
DKIM-Signature: a=rsa-sha256;
	b=hZkSLNgMHzG34Cg/G/iiD/NO+k/tkkHg6srV1wQNcnJHkVEN1DvBRyIuEV3U7xb5iYsWjvCqDNXztnuJoxg/kg8sFbqJkJn1GcgLKhIVexSmzzJw7mwzoqk6hBRERkY5zg8/EXKxsIa95J9DjQSdbgArraAzmoWr7TK+wid6IC8=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=KLqvUdSKp3b639f46zJIGpjLivM3uLMT7H9jbR/oP9M=;
	h=date:mime-version:subject:message-id:from;

rt5663_i2c_remove() frees the IRQ and disables the regulators but does not
cancel rt5663->jack_detect_work.  rt5663_irq() queues that delayed work with
a 250 ms delay, and rt5663_set_jack_detect() queues the same work through
rt5663_irq(0, rt5663).  If the work is queued before the driver is removed,
its timer expires after the i2c core has released the device resources:
i2c_device_remove() calls driver->remove() and then devres_release_group(),
which frees the rt5663 data allocated in rt5663_i2c_probe().  The work then
runs rt5663_jack_detect_work() on the freed object, first reading
rt5663->component, and the timer and workqueue code also touch the freed
memory while running the work.  rt5663_suspend() already cancels both
delayed works; remove() does not.

A KASAN report in rt5663_jack_detect_work() is included below.

Cancel the work after free_irq() and before regulator_bulk_disable().
free_irq() first makes sure no new interrupt can queue the work, and
cancel_delayed_work_sync() then removes a pending timer and waits for a
running instance to finish, so nothing can touch the object after
regulator_bulk_disable() and devres_release_group().  remove() runs in
sleepable context, the work is initialized unconditionally before the IRQ is
requested, and the cancel is unconditional as well, which also covers the
rt5663_set_jack_detect() queueing path.

Fixes: df7c52168ee1 ("ASoC: add rt5663 codec driver")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Tested in QEMU on Linux 7.4-rc6 (CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y,
CONFIG_DEBUG_OBJECTS_TIMERS=y; booted with no_debug_objects because
debugobjects would otherwise cancel the pending timer and hide the
use-after-free, while KASAN, lockdep and the other checks stay enabled).
Without the patch the signature appears in the timer expiry path and in
rt5663_jack_detect_work() (3/3 runs); with the patch the same sequence
produces no KASAN report (2/2 runs).
A reproducer is available privately on request.

 [    8.808311] BUG: KASAN: slab-use-after-free in rt5663_jack_detect_work+0x77/0x1330 [snd_soc_rt5663]
 [    8.808319] Read of size 8 at addr ffff88800c0ff038 by task kworker/u8:3/50
 [    8.808332] Workqueue: events_unbound rt5663_jack_detect_work [snd_soc_rt5663]
 [    8.808339] Call Trace:
 [    8.808369]  kasan_report+0xca/0x100
 [    8.808385]  rt5663_jack_detect_work+0x77/0x1330 [snd_soc_rt5663]
 [    8.808417]  process_one_work+0x5a2/0xcf0
 [    8.808480] Allocated by task 78:
 [    8.808495]  devm_kmalloc+0x57/0x140
 [    8.808498]  rt5663_i2c_probe+0x9f/0x14e0 [snd_soc_rt5663]
 [    8.808567] Freed by task 32:
 [    8.808581]  kfree+0x31f/0x500
 [    8.808588]  devres_release_group+0x144/0x1d0
 [    8.808592]  i2c_device_remove+0x67/0xd0

 sound/soc/codecs/rt5663.c | 1 +
 1 file changed, 1 insertion(+)
diff --git a/sound/soc/codecs/rt5663.c b/sound/soc/codecs/rt5663.c
--- a/sound/soc/codecs/rt5663.c
+++ b/sound/soc/codecs/rt5663.c
@@ -3737,6 +3737,7 @@
 	if (i2c->irq)
 		free_irq(i2c->irq, rt5663);
 
+	cancel_delayed_work_sync(&rt5663->jack_detect_work);
 	regulator_bulk_disable(ARRAY_SIZE(rt5663->supplies), rt5663->supplies);
 }
 
-- 
2.43.0
