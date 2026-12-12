Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067756;
	b=G7WkrW2Dhvn8ccEvsgTgjWa9E0GNsoIvfuwThDkAPHwIrcn+feDHsySvO58YMBQy8bf3
	 rcNb3actxOUbcFZlf2PhUsJ+ABDD5dpmITUWweU0ajQ2GQiwRPQAMETwyhyxjHQ8PBnLQ
	 rJ6KhN37zkz3UGkWQ8TpgvSry6qlyQNnItwFw3EInyORqBmYFFQKkE2p2eJayWx+ie92G
	 qVvYK6toFehJ1mEOxNacWMKG1HgwiuO/6B0gFBRewNtEZNMq8bO3/4KOYhrZo0yUc+BCH
	 477aU8KWCidmm9O2Bo49fNWVLbMnZFHX1irS/Td22gZXGp0Y11iZtljGziJQc1an0pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067756;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=w250bFIUzFRtbmIy8e7avzIRpH/h1TSKAECexZdRlXM=;
	b=1DNlFiA/f3n9uuA3mxyX40SjlHWVkkIn+K0Pfc+5dgk+yDlJ/OZ+Z1wMcvUN+SEMcPZg
	 n5Hgi1A+4zQE5sy2Ma/W4CX5dcaW+7pWQ2AKuBi9p+cTeRr2G/VZnJFIAIJ1hRdiN+1Dl
	 kZNzCroI6g9O0sbpUrzigs+tRsJTURtjN/AHzNX0ozIAcX+ejPsjvYf8fxn4GoBKgVkm+
	 ClClo5AM3amwr0TBo+DmEnsc+YNJ+gEnYN5hUjZ5OnkAZSsZUUMloboyswCuyMXGzso5E
	 HBZmp/+VxSIYDG1DdmR3GAA/bb20feycLsDYMjc/HbtGkDezc9cjlBHG0GTKige/yRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=TKHJDREE;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A46C606A31D;
	Sat, 12 Dec 2026 09:29:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A46C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=TKHJDREE
Received: from PKU.. (unknown [223.104.3.225])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ad93dbc;
	Sat, 12 Dec 2026 17:29:12 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Kiseok Jo <kiseok.jo@irondevice.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Hao Jiang <haojiang@stu.pku.edu.cn>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ASoC: sma1307: unregister component in i2c remove
Date: Sat, 12 Dec 2026 17:29:10 +0800
Message-Id: <20261212092910.2753319-1-haojiang@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26995c20103a1kunm3c85deee11112d
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCTk5MVh1MTk9JTh1MH0hNSFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVSktPVUhVSUlOWVdZFhoPEhUdFFlBWU9LSFVKS0hKT0
	hMVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=TKHJDREEJtG/zW9MvypxxDvFyDY/rQ9H4G0smK4xb5IYORpRigaZ9bZrGiaknzS7+Y75Ld+psJBObAch3zhbOqbycMCgX/Pz27X2VEzNCUK7HPmbU7TORtwb/+B2IlTQllJqjc/nbVVKnRd3qOEFwVpRpNjevDXIbIroH7so4ZI=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=w250bFIUzFRtbmIy8e7avzIRpH/h1TSKAECexZdRlXM=;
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
devres group releases sma1307->set.  The devm_component_release() action that
runs later finds no matching component and is a no-op.  The delayed fault
work is cancelled first, as tas5805m does.

Fixes: 576c57e6b4c1 ("ASoC: sma1307: Add driver for Iron Device SMA1307")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa) and on current mainline
(07aa4b02beee) with a fake i2c adapter, a dummy ASoC card and the unmodified
sma1307 module, CONFIG_KASAN=y.  Without the patch the use-after-free
reproduces in 3/3 runs on 7.4-rc6 and in 1/1 run on current mainline; with
the patch applied it does not appear in 1/1 run using the same test loop.
A reproducer is available privately on request.

BUG: KASAN: slab-use-after-free in sma1307_set_binary.isra.0+0xbc/0x250 [snd_soc_sma1307]
Read of size 4 at addr ffff88800c71f8d8 by task reproducer/94
Call Trace:
 sma1307_set_binary.isra.0+0xbc/0x250 [snd_soc_sma1307]
 sma1307_reset+0x3ae/0x860 [snd_soc_sma1307]
 sma1307_reset_put+0x70/0xb0 [snd_soc_sma1307]
 snd_ctl_elem_write+0x16c/0x200
 snd_ctl_ioctl+0x1ca/0xa90
Allocated by task 94:
 devm_kmalloc+0x57/0x140
 sma1307_reset+0x5c7/0x860 [snd_soc_sma1307]
Freed by task 73:
 devres_release_group+0x144/0x1d0
 i2c_device_remove+0x67/0xd0
 unbind_store+0xac/0xb0

 sound/soc/codecs/sma1307.c | 1 +
 1 file changed, 1 insertion(+)
diff --git a/sound/soc/codecs/sma1307.c b/sound/soc/codecs/sma1307.c
index 8b6ba2d3d..effa6d3be 100644
--- a/sound/soc/codecs/sma1307.c
+++ b/sound/soc/codecs/sma1307.c
@@ -2030,6 +2030,7 @@ static void sma1307_i2c_remove(struct i2c_client *client)
 	    (struct sma1307_priv *)i2c_get_clientdata(client);
 
 	cancel_delayed_work_sync(&sma1307->check_fault_work);
+	snd_soc_unregister_component(&client->dev);
 }
 
 static const struct i2c_device_id sma1307_i2c_id[] = {
-- 
2.34.1
