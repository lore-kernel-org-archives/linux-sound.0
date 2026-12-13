Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797171392;
	b=ity5nPBkKfe3EAWBCR1Me/yOz66p0gZMaQKP1qvXtWToSdPoQ8h3N6NFBA0XOwgd252g
	 8giOvPcSeBY5EzeDCqEcxzX+A7zjq5TstA5KSef+mAPJbm1H42mOGyYH+tEwVQynVl46T
	 NeRkDlW8dBQUQHMKDDpUfnbM1VyvXS9utUWKFeFnxA7YZZmnB39cBXqJeCzdpMz9u/n4O
	 TOQ4eR8dtY+kOmjRt7GehP1TS3eZb15M+BjbsR0ckwFqIPEKiM0KhhpA6wiQkl+VfduE6
	 g+azqRlVEWojsPxi1ezqvyO0PnB3QhGdc8OoLXmF4c3T4nTk21zTx2qSEmlpAW6PgNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797171392;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=mx4w+ISW+edguaWFfN5kNLR3HVsNkMHVcLH+UmYWKrs=;
	b=AoQsxh+CbuC2O192C5Rv5en5SYb+LSbMYJ3VR46f1uO53qJhYr3N96K4nIrv7T6ZxGut
	 V16W5RwAotR05Vcp4bOk0tP4tTNdr6mes9dwR2FBk6YqI9GTqB7cbGOk9yyUNGvN+i0id
	 SVj3pNkpCv+fOXlcgqCsEbeNofTcxnpABM7bQBNtEHjKsDx5EJI3X1PW3Sp1UMm9vQN3U
	 3jzquJGZIcKvRLUMwDRTWILtBIQt+/NlEuvXswvUnmP9KcVS4KCeE/4bQOmmjY4jHIiPq
	 xWan8zWNnokynqpVmD+MSOYvKYHIkftzGUOefqZs/HAmRG1y/KGTWRkeVycloettqug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=U95vnOP2;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04DF2606A32E;
	Sun, 13 Dec 2026 14:16:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04DF2606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=U95vnOP2
Received: from PKU.. (unknown [223.104.3.225])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70bb19fa6;
	Sun, 13 Dec 2026 22:16:25 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: Hao Jiang <haojiang@stu.pku.edu.cn>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Subject: [PATCH v2] ASoC: uda1380: cancel the flush work on remove
Date: Sun, 13 Dec 2026 22:16:24 +0800
Message-Id: <20261213141624.3543623-1-haojiang@stu.pku.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261212092918.2753391-1-haojiang@stu.pku.edu.cn>
References: <20261212092918.2753391-1-haojiang@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26fc3159203a1kunm3238dd9115c72c
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCSUIZVhpCSkkfTUxITx0eQlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVSktPVUhVSUlOWVdZFhoPEhUdFFlBWU9LSFVKS0hKT0
	hMVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=U95vnOP2p/0eAXEs/J7HHkG85kis5cUZgCN3Lv3+g75o+Ujc1S7jDyBvCWW0GHDd/juGnNJvLgzdj8kdMEM/L4JUyQ3nMAYSK1mD2HfK2T0GVfA1Ft0O5cdlFFigai9wuiKNUSqnONayqm+UzACr8yPonnc4wNCsvwXb7vUpQW4=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=mx4w+ISW+edguaWFfN5kNLR3HVsNkMHVcLH+UmYWKrs=;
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

Register the component with snd_soc_register_component() rather than
with the devm helper so that ->remove() is the only owner of the
unregistration: once ->remove() has unregistered the component, the
helper's devres action must not unregister it again when the device's
devres group is released.

Move INIT_WORK() from the component probe callback to the i2c probe
callback.  The i2c device can be removed before any card is bound, in
which case the component probe never ran and cancel_work_sync() would
operate on a work_struct that was never initialized, triggering the
WARN_ON(!work->func) check in __flush_work().  Initializing the work in
the i2c probe makes it valid for the whole time ->remove() can run.

Fixes: ef9e5e5c31cb ("ASoC: UDA1380: change decimator/interpolator register handling")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Changes in v2:
- Register the component with snd_soc_register_component() instead of
  devm_snd_soc_register_component(), so that ->remove() is the only owner
  of the unregistration.  The devm helper stores the component and adds a
  devres action that calls snd_soc_component_unregister() when the device's
  devres group is released, i.e. after uda1380_i2c_remove() has already
  taken the component off the ASoC lists.  Reproduced with CONFIG_DEBUG_LIST
  on linux-next 20261211 (b9e6e5246), see the list_del trace below.
- Move INIT_WORK() to uda1380_i2c_probe() so that cancel_work_sync() in
  ->remove() never runs on an uninitialized work_struct when the i2c
  device is removed before any card is bound.  The v1 code triggers
  WARN_ON(!work->func) in __flush_work() in that case; reproduced on
  7.4-rc6 with CONFIG_DEBUG_LIST=y (kernel/workqueue.c:4609).

Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa; CONFIG_KASAN=y,
CONFIG_DEBUG_LIST=y, CONFIG_BUG_ON_DATA_CORRUPTION=y) and on linux-next
20261211 (b9e6e5246, same debug options) with a fake i2c adapter and the
unmodified uda1380 driver:

- v1 with the i2c device removed before any card is bound: WARN_ON in
  __flush_work() on 7.4-rc6 and on linux-next, followed on linux-next by
  the double unregistration BUG below.
- v2 on both kernels: the same sequence is clean.
- With a card bound and the flush work parked in an i2c transfer while the
  i2c device is removed, the unmodified module reports the KASAN
  use-after-free below (1/1) and v2 is clean (1/1).  With v2 the remove
  waits for the parked work in cancel_work_sync() before the devres group
  is released.

A reproducer is available privately on request.

The helper module that models the fake i2c device and drives the
component/work lifetime adds the frames marked [test_env]; they are not
part of the driver under test.

[    8.165920] WARNING: kernel/workqueue.c:4609 at __flush_work+0x6dc/0x700, CPU#0: insmod/77
[    8.180260] RIP: 0010:__flush_work+0x6dc/0x700
[    8.194913] Call Trace:
[    8.199289]  cancel_work_sync+0x77/0x90
[    8.199699]  i2c_device_remove+0x34/0xd0
[    8.200103]  device_release_driver_internal+0x21b/0x2e0
[    8.200660]  kbv_nocard_init+0x25e/0xff0 [kbv_nocard_stub]   [test_env]

[    8.285056] list_del corruption, ffff88800c6c4c60->next is LIST_POISON1 (dead000000000100)
[    8.285095] kernel BUG at lib/list_debug.c:56!
[    8.285109] Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
[    8.296888] Call Trace:
[    8.297305]  snd_soc_component_unregister_unlocked+0x42/0xb0
[    8.297796]  devm_component_release+0x2a/0x40
[    8.298175]  release_nodes+0x55/0x90
[    8.298491]  devres_release_group+0x144/0x1d0
[    8.298877]  i2c_device_remove+0x67/0xd0
[    8.299664]  device_release_driver_internal+0x21b/0x2e0
[    8.300460]  kbv_nocard_init+0x25e/0xff0 [kbv_nocard_stub]   [test_env]

[    7.825670] BUG: KASAN: slab-use-after-free in uda1380_write+0x1de/0x310 [snd_soc_uda1380]
[    7.825677] Read of size 8 at addr ffff8880094bfe90 by task kworker/0:1/12
[    7.825695] Workqueue: events uda1380_flush_work [snd_soc_uda1380]
[    7.825703] Call Trace:
[    7.825771]  uda1380_write+0x1de/0x310 [snd_soc_uda1380]
[    7.825794]  uda1380_flush_work+0x91/0x110 [snd_soc_uda1380]
[    7.825882] Allocated by task 76:
[    7.825898]  devm_kmalloc+0x57/0x140
[    7.825903]  uda1380_i2c_probe+0x23/0x170 [snd_soc_uda1380]
[    7.825986] Freed by task 76:
[    7.825998]  __kasan_slab_free+0x57/0x80
[    7.826001]  kfree+0x31f/0x500
[    7.826004]  release_nodes+0x6d/0x90
[    7.826008]  devres_release_group+0x144/0x1d0
[    7.826011]  i2c_device_remove+0x67/0xd0

 sound/soc/codecs/uda1380.c |   17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)
diff --git a/sound/soc/codecs/uda1380.c b/sound/soc/codecs/uda1380.c
index d2a64740d..20d4d826e 100644
--- a/sound/soc/codecs/uda1380.c
+++ b/sound/soc/codecs/uda1380.c
@@ -739,8 +739,6 @@ static int uda1380_probe(struct snd_soc_component *component)
 			return ret;
 	}
 
-	INIT_WORK(&uda1380->work, uda1380_flush_work);
-
 	/* set clock input */
 	switch (uda1380->dac_clk) {
 	case UDA1380_DAC_CLK_SYSCLK:
@@ -805,12 +803,22 @@ static int uda1380_i2c_probe(struct i2c_client *i2c)
 
 	i2c_set_clientdata(i2c, uda1380);
 	uda1380->i2c = i2c;
+	INIT_WORK(&uda1380->work, uda1380_flush_work);
 
-	ret = devm_snd_soc_register_component(&i2c->dev,
-			&soc_component_dev_uda1380, uda1380_dai, ARRAY_SIZE(uda1380_dai));
+	ret = snd_soc_register_component(&i2c->dev,
+					 &soc_component_dev_uda1380,
+					 uda1380_dai, ARRAY_SIZE(uda1380_dai));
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
