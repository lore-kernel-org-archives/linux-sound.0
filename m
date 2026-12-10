Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796889799;
	b=P7vcNNdfTfuxr5HO+DxAnPXsxrud4sZk842YcDJH+9EUBGXYHf0TfntycEHZMt038XHq
	 q8pYB+09NI+UfRVg4AwlE5puEdBj4G6SayNI7WMPnGlfYag8gC4sS5J1P0Nyvr99Q8vAG
	 Yq3QA7Mvz0PXDDxtXfNxyeObvxHGu53WlaaJmM+6K/r8p8cEAudBJZfG+hTrt87PwY+0+
	 8ElTVPWR3bRYRjYenI2rtRzXfxOvzuoB00kUTRcdfA/aMfEp4ZE3sa6aEw4ybU8cqcZHX
	 qX4p5nY0PbYgm88JxT8U6a//rwYC+taB5N2cXAUE0+JCQu3hXo48avgTSTF+HfpznDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889799;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=GAPWHbGchSi1st3mfeC4vP9OkMmO/1tkArOAd6067Ig=;
	b=t5mt3/ua5oxiW7mn5+iOyhe/bZsGOIXjmE9yks2QW3VTCHizajjUraXqYUP8N74X6r97
	 Achv6qYsnLpdLox/xwwtiUQvKx8M7gLsSOm96Sl7VomodYo+Ggt7WRIJj/TeEal6d4suC
	 srfdXNavHALxT8KPbt6b7NtAolnXfN8xUnHQAHoigH0PlzbDqd7Y87wW4LCBNrBK6MD0F
	 P8TmYesi9LrpiUnfG1ihjxF8dQPCSqfcW0GebrKvK2fh0Z425d8XewUOfsME5HsblB/zT
	 2uOElHG8GtBB341EHUdydyIbZ5grZ1YFzdk3/VNhccVgpaA3f966SdS4g/nLAC228UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=Wp1xoaVc;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68B26606A327;
	Thu, 10 Dec 2026 08:03:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68B26606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=Wp1xoaVc
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 706d4aee0;
	Thu, 10 Dec 2026 16:03:15 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: David Rhodes <david.rhodes@cirrus.com>,
	Richard Fitzgerald <rf@opensource.cirrus.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	patches@opensource.cirrus.com
Cc: linux-kernel@vger.kernel.org,
	Charles Keepax <ckeepax@opensource.cirrus.com>
Subject: [PATCH] ASoC: cs42l43: Cancel jack works after the interrupts are freed
Date: Thu, 10 Dec 2026 16:03:12 +0800
Message-ID: <20261210080313.1650-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa25efa5a5d03a1kunm4842c7d483211
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZTUsYVh9PTENJShhLSU9IS1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
	++
DKIM-Signature: a=rsa-sha256;
	b=Wp1xoaVczgrPOG+jAhOK91bw9YUuH3kuuq05FUVJJBBbzvOv0qaTGAq461dGAcDq0fsbvgn3VXHZK/bWIASt7Ze2JZPqg3jSKzoRxCHt9LvKyp4PUmBBOrE7UAQaz4t8sKRQvZMOv7F/8ejIowm/KveKbtg5NY3UOhgCE2fk/Ww=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=GAPWHbGchSi1st3mfeC4vP9OkMmO/1tkArOAd6067Ig=;
	h=date:mime-version:subject:message-id:from;

cs42l43_codec_probe() registers its devm threaded interrupts,
including two handled by cs42l43_tip_sense(), before it registers the
component with devm_snd_soc_register_component(). On unbind the devres
list is released in LIFO order, so cs42l43_component_remove() runs
first, the interrupts are freed afterwards, and priv is freed last.

cs42l43_component_remove() drains the tip sense, bias sense timeout
and hp ilimit clear delayed works with cancel_delayed_work_sync(), but
cancel does not stop later requeueing: cs42l43_tip_sense() does not
check priv->component and unconditionally calls queue_delayed_work()
on priv->tip_sense_work (sound/soc/codecs/cs42l43-jack.c:798). A tip
sense interrupt arriving after cs42l43_component_remove() has returned
re-arms the work on an object that devres is about to free; on
hardware only an interrupt already in flight when remove disables jack
detection can do so. The work stays pending across kfree(priv): its
timer then runs against freed memory and the work body reads freed
memory again when it executes, which triggers KASAN
slab-use-after-free reports. The path is an unbind through
unbind_store -> devres_release_all.

The problem exists since the driver was added; the
cancel_delayed_work_sync() calls later added to
cs42l43_component_remove() narrow the window but cannot stop a
requeue.

Register a devm action, cs42l43_quiesce_works(), with
devm_add_action_or_reset() in cs42l43_codec_probe() before the
interrupts are requested. Devres releases in LIFO order, so the action
runs after every interrupt has been freed and before priv is freed, at
which point no requeue can arrive. Being plain cancels it is not
sticky: after a card unbind and re-register, or a codec re-probe, the
works still queue and run. cs42l43_component_remove() is unchanged.

Fixes: fc918cbe874e ("ASoC: cs42l43: Add support for the cs42l43")
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested on Linux 7.4-rc6 (292ac9b693fa) under QEMU with a debug kernel
(KASAN, lockdep); debug objects are disabled on the command line
(no_debug_objects) and kasan_multi_shot is set. The driver was built
unmodified as a module. As no cs42l43 hardware is present, a stub
module provides a fake MFD parent, regmap, IRQ domain and ASoC card so
that probe and component probe succeed, a software-node property
cirrus,tip-debounce-ms=5000 sets the debounce delay, and the stub
injects tip sense interrupts directly, bypassing the chip's jack
detection gating; a kprobe_widen module delays teardown by 3000 ms
after snd_soc_component_remove() to widen the window. The test unbinds
the codec while those interrupts arrive. Before the patch, 3 of 3 runs
hit KASAN slab-use-after-free in cs42l43_tip_sense_work (one run
excerpted below). With only the patched module swapped in and
everything else unchanged, the same run produces no WARNING, BUG,
ODEBUG or KASAN output and reaches a clean shutdown. A separate run
unregisters and re-registers the card and confirms the tip sense work
still queues and executes after the remove/re-probe cycle. The patched
module builds with no warnings and checkpatch.pl --strict is clean.

A reproducer is available privately on request.

[   13.475610] BUG: KASAN: slab-use-after-free in cs42l43_tip_sense_work+0x8a/0x570 [snd_soc_cs42l43]
[   13.475620] Read of size 8 at addr ffff8880091b3040 by task kworker/u8:3/52
[   13.475628] Workqueue: events_dfl_long cs42l43_tip_sense_work [snd_soc_cs42l43]
[   13.475636] Call Trace:
[   13.475674]  cs42l43_tip_sense_work+0x8a/0x570 [snd_soc_cs42l43]
[   13.475703]  process_one_work+0x5a7/0xcf0
[   13.475723]  worker_thread+0x30f/0x5b0
	...
[   13.475826] Freed by task 114:
[   13.475835]  kfree+0x324/0x510
[   13.475837]  release_nodes+0x72/0x90
[   13.475839]  devres_release_all+0xec/0x140
[   13.475842]  device_unbind_cleanup+0x4d/0x120
[   13.475844]  device_release_driver_internal+0x25a/0x2f0
[   13.475846]  unbind_store+0xb1/0xc0
[   13.475887] The buggy address belongs to the object at ffff8880091b3000
[   13.475887]  which belongs to the cache kmalloc-2k of size 2048
---
 sound/soc/codecs/cs42l43.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/sound/soc/codecs/cs42l43.c b/sound/soc/codecs/cs42l43.c
index 52f9dd4c906d..d1281a42fe7a 100644
--- a/sound/soc/codecs/cs42l43.c
+++ b/sound/soc/codecs/cs42l43.c
@@ -2724,6 +2724,15 @@ static int cs42l43_request_irq(struct cs42l43_codec *priv,
 	return 0;
 }
 
+static void cs42l43_quiesce_works(void *data)
+{
+	struct cs42l43_codec *priv = data;
+
+	cancel_delayed_work_sync(&priv->bias_sense_timeout);
+	cancel_delayed_work_sync(&priv->tip_sense_work);
+	cancel_delayed_work_sync(&priv->hp_ilimit_clear_work);
+}
+
 static void cs42l43_disable_irq(struct cs42l43_codec *priv, unsigned int irq)
 {
 	int ret;
@@ -2822,6 +2831,10 @@ static int cs42l43_codec_probe(struct platform_device *pdev)
 	if (ret)
 		goto err_pm;
 
+	ret = devm_add_action_or_reset(priv->dev, cs42l43_quiesce_works, priv);
+	if (ret)
+		goto err_pm;
+
 	for (i = 0; i < ARRAY_SIZE(cs42l43_irqs); i++) {
 		ret = cs42l43_request_irq(priv, cs42l43_irqs[i].name,
 					  cs42l43_irqs[i].irq,
-- 
2.43.0

