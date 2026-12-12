Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067798;
	b=PHGsFLMk+9fSLCwKL94/98xEmPraOBNHTM2SHvNdiKdSQa/0gvXz0cWJMD/Dy/z7b/Wa
	 v7hX1agUxxXmnAqGJZ0L/YdmrpuvGYSv3RvJZcwQcenTHeXxLgK8yezfnwo8/NSFlImYi
	 wjUs9zfmGZYk8v8nqti84kTgbMd90KEZugTinAmmMF96VzEXXLaD9yA5Mm2sjb5T92UXi
	 ue7T3W6szUIqECMVPIFz1USVUxXHtkhzkRnsr+uWVYTz3buwSv5lTc1P2Q33AbSCqY26T
	 V6hN89oTBc5w0Cagojc4Wi9clDeIlp8YxrwK7W3r1oMC98TAIa7rUsVGMcTRTjF2mlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067798;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=mKF719BiwwQkFcNnfGdMkn6Im6TDJDN0kVPY89Uok68=;
	b=ot0BIhreU+t/0eCtO5rMchxvymVTV269HEvsUi9WNbtAD/hCQHeRYbjTQTMxAJ0xwCar
	 FJMQGiTT4MlMW9uggPrr6Se5AVUKgRYVldJY91GJbcPkyBWFsOo7vG14A5xk0z7XPiTL2
	 IVI2ed5bA7YWz8MCKevMx/PvVUm+cluv0gmRiBuD8ZdP6gC8q9fDlGtgPNhc8kjR5RwSt
	 zUqka0WGeAcP6vnp9e9HiuoM1aZwlpfp2ZIl27siocbjVObfGSutZ4JGRHZCWMATDkp0A
	 nFRYoatZGvywMZeDyWnv3u0oYfbMAdqfvd210WfJ2Zqg/6aAGDNiq0Mdm+B3SgNhyWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=IRk64+DL;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80AEE606A31A;
	Sat, 12 Dec 2026 09:29:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80AEE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=IRk64+DL
Received: from PKU.. (unknown [61.148.245.227])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ad94ab4;
	Sat, 12 Dec 2026 17:29:53 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Shengjiu Wang <shengjiu.wang@gmail.com>,
	Xiubo Li <Xiubo.Lee@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Nicolin Chen <nicoleotsuka@gmail.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Hao Jiang <haojiang@stu.pku.edu.cn>,
	linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ASoC: imx-pcm-rpmsg: fix workqueue use-after-free on unbind
Date: Sat, 12 Dec 2026 17:29:52 +0800
Message-Id: <20261212092952.2753714-1-haojiang@stu.pku.edu.cn>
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
X-HM-Tid: 0aa2699664a703a1kunme1fa5d291111aa
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGU4aVkIeGB5OQxlIHUtDTFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKT0NVSU9OVUlJTFlXWRYaDxIVHRRZQVlPS0hVSktISk
	9ITFVKS0tVSkJLS1kG
DKIM-Signature: a=rsa-sha256;
	b=IRk64+DLxYRZTbqEt8sCmMnCB9R8a8n57Y+ZLHTjO5pSzyIwCEZy58eA8kNAh0RIiyjBQda8sC9zxg75Vpsu40au8AzU5tzMgmLZ1frMHzr5n9k0H7MBehjszz3z2maw/VKfHPTSYA81aQsFkorxj+TtpVlz0XCJ6J4mj8i32vk=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=mKF719BiwwQkFcNnfGdMkn6Im6TDJDN0kVPY89Uok68=;
	h=date:mime-version:subject:message-id:from;

imx_rpmsg_pcm_remove() destroys the workqueue that probe() allocated while
the ASoC component registered by devm_snd_soc_register_component() is still
registered.  The component is only unregistered by devres after remove()
returns, and that unregistration leads to snd_soc_unbind_card() and then
snd_card_disconnect_sync(), which waits until all open PCM file descriptors
are closed.  If userspace closes the PCM descriptor in that window,
imx_rpmsg_pcm_hw_free() calls flush_workqueue() on the workqueue that
remove() has already destroyed, so the freed workqueue structure is read
again; the flush then continues and dereferences it once more in
flush_workqueue_prep_pwqs().

The problem reproduces on 7.4-rc6 (292ac9b693fa) with CONFIG_KASAN=y: the
report below was printed on 3 of 3 boots while the platform device was
unbound with a PCM descriptor held open.  The allocation stack shows
__alloc_workqueue() called from imx_rpmsg_pcm_probe(), and the object is
freed through the pool_workqueue release worker of destroy_workqueue(),
which is the only destruction path of that workqueue.

Unregister the component before destroying the workqueue.  With
snd_soc_unregister_component(&pdev->dev) the component is removed from the
card while rpmsg_wq is still alive, so any hw_free() that the card teardown
has to wait for flushes a live workqueue, and destroy_workqueue() runs
afterwards.  The devres action installed by
devm_snd_soc_register_component() still runs later, but the component is no
longer found then and the call becomes a no-op, so the component is not
unregistered twice.  The probe failure path needs no change because no
component has been registered there.

Fixes: 3c00eceb2a53 ("ASoC: imx-pcm-rpmsg: Add platform driver for audio base on rpmsg")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Tested in QEMU on 7.4.0-rc6 (CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y,
CONFIG_DEBUG_OBJECTS_WORK=y, CONFIG_LOCKDEP=y).  Without this change the
KASAN report appears in 3/3 boots; with this change the same steps complete
with no KASAN report in 2/2 boots and the guest shuts down normally.
A reproducer is available privately on request.

[   14.930786] BUG: KASAN: slab-use-after-free in touch_wq_lockdep_map+0x1a/0xd0
[   14.930825] Read of size 8 at addr ffff88800c21e170 by task reproducer/91
[   14.930888] Call Trace:
[   14.931016]  touch_wq_lockdep_map+0x1a/0xd0
[   14.931032]  __flush_workqueue+0xdc/0x860
[   14.931158]  imx_rpmsg_pcm_hw_free+0x3a/0x50 [imx_pcm_rpmsg]
[   14.931179]  snd_soc_pcm_component_hw_free+0xd7/0x150
[   14.931217]  soc_pcm_hw_clean+0x186/0x2a0
[   14.931248]  snd_pcm_release_substream.part.0+0x15d/0x180
[   14.931288]  __fput+0x1f1/0x4b0
[   14.931351]  __x64_sys_close+0x50/0x90
[   14.931491] Allocated by task 82:
[   14.931545]  __alloc_workqueue+0x78/0xb40
[   14.931569]  imx_rpmsg_pcm_probe+0x86/0x2d0 [imx_pcm_rpmsg]
[   14.931817] Freed by task 0:
[   14.931868]  kfree+0x31f/0x500
[   14.931879]  rcu_core+0x3f8/0xdc0
[   14.931991]  pwq_release_workfn+0x444/0x610

 sound/soc/fsl/imx-pcm-rpmsg.c | 1 +
 1 file changed, 1 insertion(+)
diff --git a/sound/soc/fsl/imx-pcm-rpmsg.c b/sound/soc/fsl/imx-pcm-rpmsg.c
index 6852f49a1..a852d76ea 100644
--- a/sound/soc/fsl/imx-pcm-rpmsg.c
+++ b/sound/soc/fsl/imx-pcm-rpmsg.c
@@ -759,6 +759,7 @@ static void imx_rpmsg_pcm_remove(struct platform_device *pdev)
 {
 	struct rpmsg_info *info = platform_get_drvdata(pdev);
 
+	snd_soc_unregister_component(&pdev->dev);
 	if (info->rpmsg_wq)
 		destroy_workqueue(info->rpmsg_wq);
 }
-- 
2.34.1
