Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067763;
	b=L2pHHh9sdLLG+xMSbiK/3d7k60Ml0lQLdVxaxwIO8pkOJ0dxKG08Edn5rzsJSvyDLtdi
	 gYlOdfX+mPvJpbPpF5UN4Uc1wSoh+/8pGmrgvCPcf7m9eTM7xRD6o+erJxsluNtMznjie
	 2GLYVgx/evYzftuGrpVd3SL6kmwuj8LfmYJq2SnCQHd79YyovkZwyTT3aYl3ADbcajzVL
	 2gW5zDopog/re6Bcq+O14sGLR25J+DVPSGawvBnPXlMO/Gne+WTINVeUf7qZXDrWwVAgE
	 YORzkcB3HolWyL9/FrbR5z/3nudp3sbV9Uo0tiDty+VhhGy4xQvF88dTSOjDChJlneQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067763;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=VYS/X2QNnbJYQDL147X5zKLILLpoJMpJIYjHGRYXDds=;
	b=X6vooyMgNUQc57z/9OHyncj2PEupYDkJZC71MsYHG0yqW9gpLSUqgWsHwl4mXCC6vKDw
	 G/pN718gzVlcm7tcga5gZBTQ5dnSkaJ1B9NwsMNJh6x3ACw7jMZ0w7xLf0v++nhw9Z06t
	 yIeQ3yYuOenaAlMMkD7G6kV+MWEhAWRKaS9On+tywq4U0vx3fZiXZWbEL/0H0cXmXFpFR
	 mbCuIvKjRfMs3DlbFTllvJoCBdAMEbQCeM7bGYhbkA0/EKxUJWPEHt2wtBo8CBLAjwKLH
	 o0267XW7E9Ja3nozcsOQRHWGY8d2XFVwTvwxd98T7puttfELklo6nlf4qHYTpTJppwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=Uja++VW1;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5300B606A325;
	Sat, 12 Dec 2026 09:29:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5300B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=Uja++VW1
Received: from PKU.. (unknown [61.148.245.227])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ad93e7f;
	Sat, 12 Dec 2026 17:29:18 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Hao Jiang <haojiang@stu.pku.edu.cn>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ASoC: uda1380: cancel the flush work on remove
Date: Sat, 12 Dec 2026 17:29:18 +0800
Message-Id: <20261212092918.2753391-1-haojiang@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26995dc6a03a1kunm1290d80811113b
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZT00eVh5KT05PQ0JDSx1CQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKT0NVSU9OVUlJTFlXWRYaDxIVHRRZQVlPS0hVSktISk
	9ITFVKS0tVSkJLS1kG
DKIM-Signature: a=rsa-sha256;
	b=Uja++VW1bXZpxIRYRxFOTGVy8OyU2j38GwtPZjmXjvaIKE7uMKqRpB85v9/Wwv6WcpAadcQcDhq9BLKgdBbgKdWdI4cuEwc8bX+bR0MIe3L41OKbknoFuIq16erArKKNm/GQw3gprSZuwfzQZFJy8XYuQcVr2nnmRsoYRJPVRW4=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=VYS/X2QNnbJYQDL147X5zKLILLpoJMpJIYjHGRYXDds=;
	h=date:mime-version:subject:message-id:from;

uda1380_i2c_probe() allocates struct uda1380_priv with devm_kzalloc_flex(),
and uda1380_probe() initializes uda1380->work with INIT_WORK().  The DAI
trigger uda1380_trigger() queues that work with schedule_work() on PCM
start and stop.  The i2c driver has no .remove callback, so nothing
cancels the work before i2c_device_remove() calls devres_release_group()
and frees the uda1380 data.  A work item that is queued but has not run
yet then executes uda1380_flush_work() on the freed data, reads
uda1380->component and uda1380->i2c, and calls uda1380_write(), which
reads the freed uda1380 again and sends i2c transfers for a client that
is already gone.

A KASAN report in uda1380_write() obtained with the unmodified driver on
Linux 7.4-rc6 is included below.

Add uda1380_i2c_remove(): unregister the ASoC component and then cancel
the work synchronously.  i2c_device_remove() runs driver->remove()
before devres_release_group(), so the uda1380 data and the component are
still alive while cancel_work_sync() waits.  Unregistering the component
first takes its DAIs off the global list, so no new trigger can queue the
work once removal has started; cancel_work_sync() then also waits for an
already queued or running instance.  remove() runs in sleepable context.

Fixes: ef9e5e5c31cb ("ASoC: UDA1380: change decimator/interpolator register handling")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Tested in QEMU on Linux 7.4-rc6 (CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y,
CONFIG_DEBUG_LIST=y, CONFIG_PROVE_LOCKING=y; kasan_multi_shot=1 on the
command line) with a test harness that binds the unmodified driver to a
fake i2c adapter and drives the component probe and the DAI trigger.
Without the patch the same sequence reports slab-use-after-free in
uda1380_write() and uda1380_flush_work() (3/3 runs); with the patch
applied the same sequence produces no KASAN report (2/2 runs).
A reproducer is available privately on request.

 [    7.638566] BUG: KASAN: slab-use-after-free in uda1380_write+0x1de/0x310 [snd_soc_uda1380]
 [    7.638574] Read of size 8 at addr ffff88800c1f1290 by task kworker/0:1/12
 [    7.638592] Workqueue: events uda1380_flush_work [snd_soc_uda1380]
 [    7.638601] Call Trace:
 [    7.638654]  uda1380_write+0x1de/0x310 [snd_soc_uda1380]
 [    7.638695]  uda1380_flush_work+0x91/0x110 [snd_soc_uda1380]
 [    7.638702]  process_one_work+0x5a2/0xcf0
 [    7.638782] Allocated by task 77:
 [    7.638798]  devm_kmalloc+0x57/0x140
 [    7.638802]  uda1380_i2c_probe+0x23/0x170 [snd_soc_uda1380]
 [    7.638878] Freed by task 77:
 [    7.638892]  kfree+0x31f/0x500
 [    7.638899]  devres_release_group+0x144/0x1d0
 [    7.638902]  i2c_device_remove+0x67/0xd0
 [    7.638938] Last potentially related work creation:
 [    7.638954]  queue_work_on+0x77/0x80
 [    7.638957]  uda1380_trigger+0x99/0xe0 [snd_soc_uda1380]

 sound/soc/codecs/uda1380.c | 9 +++++++++
 1 file changed, 9 insertions(+)
diff --git a/sound/soc/codecs/uda1380.c b/sound/soc/codecs/uda1380.c
index d2a64740d..0ab95626a 100644
--- a/sound/soc/codecs/uda1380.c
+++ b/sound/soc/codecs/uda1380.c
@@ -811,6 +811,14 @@ static int uda1380_i2c_probe(struct i2c_client *i2c)
 	return ret;
 }
 
+static void uda1380_i2c_remove(struct i2c_client *i2c)
+{
+	struct uda1380_priv *uda1380 = i2c_get_clientdata(i2c);
+
+	snd_soc_unregister_component(&i2c->dev);
+	cancel_work_sync(&uda1380->work);
+}
+
 static const struct i2c_device_id uda1380_i2c_id[] = {
 	{ .name = "uda1380" },
 	{ }
@@ -829,6 +837,7 @@ static struct i2c_driver uda1380_i2c_driver = {
 		.of_match_table = uda1380_of_match,
 	},
 	.probe = uda1380_i2c_probe,
+	.remove = uda1380_i2c_remove,
 	.id_table = uda1380_i2c_id,
 };
 
-- 
2.43.0
