Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797171393;
	b=a66ftUn6cxf6669tYeAYvxI1nCREw1MWAU/S3M1XHwZkH5DaD2xrT1JRkA9FfnzSzGXh
	 m1AUgJPKVhur7GzMJy3Zt0sJvVfVK0Ya/TBcqjJUTEe2+7vmYrMLV+HRsCy6uVsgtBO5c
	 k+matNxg1urHq40bzLGVoenQuerDGzr3tfv70Ra7f1ewSb9+Ij5GDJ9prpNGmb2f+qh7r
	 aKMS3jygjzGBaJ4k4R+BgKz99wJxia3imzd5fZ69oa/R/yFX2RaPNCbhLCmGlPUeoDpq+
	 yIVkbU3/g3jyuppa0U0l0/MNJn3MUnrYiplK5jFvL1z/ARIjrvQjOB8FPC0u/YPNdOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797171393;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=BBVHQxJH+R++WBkT3JxRIxUuRKCUWCRfDWIZYMO++zs=;
	b=XnUYaUrD70Yb7Ax1AYe7wXqju1eYHcO4Y4vi2CEgYfXxvaJBbXFm+wpXp1fcFFWiVwpe
	 sGdX5RTYf1EQFogx7lsEDN9TxhH2LROuMr94UfVNaOedr0mCKjhTteS095MjKhyAKrRmS
	 rwapITOyvd9wPDI3sq07VyI/B3HFTXffF3bfDEOe9lYeu7360zgqn/Yyx1B7N80EZaftm
	 9yk6zD/mpXBK6a3nTJBG9p4gr6USFPoTp2/tnGd85qHhAVh6WoxXD0PKMCRQh1KkoUYv5
	 FNMqqgVvP/zQ1q3MFcm+/S7sS+GXdaicYH7KqtG0IrX+2V0jQX2VT47V29j7X7nr5yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b="HL/cb9Kr";
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D28B3606A329;
	Sun, 13 Dec 2026 14:16:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D28B3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=HL/cb9Kr
Received: from PKU.. (unknown [61.148.245.227])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70bb19f24;
	Sun, 13 Dec 2026 22:16:19 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Kiseok Jo <kiseok.jo@irondevice.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: Hao Jiang <haojiang@stu.pku.edu.cn>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Subject: [PATCH v2] ASoC: sma1307: unregister component in i2c remove
Date: Sun, 13 Dec 2026 22:16:18 +0800
Message-Id: <20261213141618.3543611-1-haojiang@stu.pku.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261212092910.2753319-1-haojiang@stu.pku.edu.cn>
References: <20261212092910.2753319-1-haojiang@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26fc2fcf103a1kunm422f5e5b15c717
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaGE9LVh0eTktKSklNGh0dTVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKT0NVSU9OVUlJTFlXWRYaDxIVHRRZQVlPS0hVSktISk
	9ITFVKS0tVSkJLS1kG
DKIM-Signature: a=rsa-sha256;
	b=HL/cb9Krty7/8312QzAfQiO1hnsTV5hiKC/qBMnsNk4zLHQ7efCZxU1A61e3Got0wJPWoVfBwyCEzqLY2tzPvHOBb6hnizKiQ3Wb2YDibZyz8opPUap7ovaZK5Uw+xjvHHZj7ImpclsP3mH1q2xAfH3X+9OC0F2PeXNrqfPth8c=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=BBVHQxJH+R++WBkT3JxRIxUuRKCUWCRfDWIZYMO++zs=;
	h=date:mime-version:subject:message-id:from;

sma1307_i2c_remove() only cancels the fault work and never unregisters the
ASoC component.  The i2c core releases every devres entry attached to the
client device right after ->remove() returns (devres_release_group() in
i2c_device_remove()), before the component devres action runs.
sma1307_setting_loaded() allocates sma1307->set.header and sma1307->set.def
with devm_kzalloc() on that same device whenever sma1307_reset() reloads the
firmware setting, so a userspace write to the "Reset Switch" ALSA control
that is still in sma1307_set_binary() keeps reading sma1307->set.def after
the devres group has freed it.

The report below was reproduced on Linux 7.4-rc6 (292ac9b693fa) and on
current mainline (07aa4b02beee) with the unmodified sma1307 module.  The
freed object is the devm_kzalloc'ed sma1307->set.def and the freeing task is
the sysfs unbind, while the read is in the ioctl task.

Unregister the component from sma1307_i2c_remove() before
devres_release_group() runs.  snd_soc_unregister_component() drives card
teardown synchronously, including snd_card_disconnect_sync() which waits for
open control files, so an in-flight control callback finishes before the
devres group releases sma1307->set.  Register the component with
snd_soc_register_component() rather than with the devm helper so that
->remove() is the only owner of the unregistration: once ->remove() has
taken the component off the ASoC lists, the helper's devres action must not
unregister it again when the device's devres group is released.  The
delayed fault work is cancelled first, as tas5805m does.

Fixes: 576c57e6b4c1 ("ASoC: sma1307: Add driver for Iron Device SMA1307")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Changes in v2:
- Register the component with snd_soc_register_component() instead of
  devm_snd_soc_register_component(), so that ->remove() is the only owner
  of the unregistration.  The devm helper stores the component and adds a
  devres action that calls snd_soc_component_unregister() when the device's
  devres group is released, i.e. after sma1307_i2c_remove() has already
  taken the component off the ASoC lists.  Reproduced with CONFIG_DEBUG_LIST
  on linux-next 20261211 (b9e6e5246): unbinding the i2c device aborts in
  devm_component_release(), see the trace in the test section.
- Correct the v1 description of that devres action: it is not a no-op.
  That only holds for the lookup-based unregister helper in mainline
  7.4-rc6, not for the component lifetime code this patch is applied on.

Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa; CONFIG_KASAN=y,
CONFIG_DEBUG_LIST=y, CONFIG_BUG_ON_DATA_CORRUPTION=y) and on linux-next
20261211 (b9e6e5246, same debug options) with a fake i2c adapter and the
unmodified sma1307 driver:

- v1 (only the snd_soc_unregister_component() call in ->remove()) on
  linux-next: unbinding the i2c client hits the double unregistration and
  aborts.  On 7.4-rc6 the same test is clean because
  snd_soc_unregister_component_by_driver() looks the component up again and
  the missing entry ends the loop, so the second unregistration is a no-op
  there.
- v2 on linux-next and on 7.4-rc6: the same bind/unbind sequence is clean,
  no list corruption and no KASAN report.
- The "Reset Switch" use-after-free below reproduces with the unmodified
  module on 7.4-rc6 (1/1) and does not reproduce with v2 on the same kernel
  (1/1).

A reproducer is available privately on request.

The helper module that models the fake i2c device and triggers the unbind
adds the kbv_nocard_init frame marked [test_env]; it is not part of the
driver under test.

[    8.618059] list_del corruption, ffff88800c44bc60->next is LIST_POISON1 (dead000000000100)
[    8.618456] kernel BUG at lib/list_debug.c:56!
[    8.618668] Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
[    8.637764] RIP: 0010:__list_del_entry_valid_or_report+0xc3/0x140
[    8.650642] Call Trace:
[    8.651293]  snd_soc_component_unregister_unlocked+0x42/0xb0
[    8.652065]  devm_component_release+0x2a/0x40
[    8.652467]  release_nodes+0x55/0x90
[    8.652809]  devres_release_group+0x144/0x1d0
[    8.654056]  i2c_device_remove+0x67/0xd0
[    8.654422]  device_release_driver_internal+0x21b/0x2e0
[    8.654899]  kbv_nocard_init+0x25e/0xff0 [kbv_nocard_stub]   [test_env]

[    8.809808] BUG: KASAN: slab-use-after-free in sma1307_set_binary.isra.0+0xbc/0x250 [snd_soc_sma1307]
[    8.809844] Read of size 4 at addr ffff88800c70b0d8 by task l353_ctlwrite/94
[    8.810102]  sma1307_set_binary.isra.0+0xbc/0x250 [snd_soc_sma1307]
[    8.810133]  sma1307_reset+0x3ae/0x860 [snd_soc_sma1307]
[    8.810230]  sma1307_reset_put+0x70/0xb0 [snd_soc_sma1307]
[    8.810258]  snd_ctl_elem_write+0x16c/0x200
[    8.810519] Allocated by task 94:
[    8.810576]  devm_kmalloc+0x57/0x140
[    8.810590]  sma1307_reset+0x5c7/0x860 [snd_soc_sma1307]
[    8.810703] Freed by task 73:
[    8.810745]  __kasan_slab_free+0x57/0x80
[    8.810756]  kfree+0x31f/0x500
[    8.810768]  release_nodes+0x6d/0x90
[    8.810780]  devres_release_group+0x144/0x1d0
[    8.810794]  i2c_device_remove+0x67/0xd0
[    8.810823]  unbind_store+0xac/0xb0

 sound/soc/codecs/sma1307.c |    7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)
diff --git a/sound/soc/codecs/sma1307.c b/sound/soc/codecs/sma1307.c
index 8b6ba2d3d..e24d9d19f 100644
--- a/sound/soc/codecs/sma1307.c
+++ b/sound/soc/codecs/sma1307.c
@@ -2010,9 +2010,9 @@ static int sma1307_i2c_probe(struct i2c_client *client)
 
 	i2c_set_clientdata(client, sma1307);
 
-	ret = devm_snd_soc_register_component(&client->dev,
-					      &sma1307_component, sma1307_dai,
-					      1);
+	ret = snd_soc_register_component(&client->dev,
+					 &sma1307_component, sma1307_dai,
+					 1);
 
 	if (ret) {
 		dev_err(&client->dev, "%s: failed to register component\n",
@@ -2030,6 +2030,7 @@ static void sma1307_i2c_remove(struct i2c_client *client)
 	    (struct sma1307_priv *)i2c_get_clientdata(client);
 
 	cancel_delayed_work_sync(&sma1307->check_fault_work);
+	snd_soc_unregister_component(&client->dev);
 }
 
 static const struct i2c_device_id sma1307_i2c_id[] = {
-- 
2.34.1
