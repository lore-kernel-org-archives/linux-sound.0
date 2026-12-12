Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067805;
	b=kqjmu3GXiwqF7Oqmdvo27kMqCZU2w22sNO3WDsUaz3mR9hTTb40qgAGfPC8JYZXWJ+ko
	 pgxJVSJylEKNLBTykRnHsqLCwGVQfwYGUCpevCmC9JoEkB4/JvPoqZRzVEgOHEcwAd22d
	 BvRL1AxgBFPJcdzhN1V+Q0k5GwaIULd+1UxZLLAH2YcRBBJwAxYbbb75Yg190rdF/4IAj
	 IxQso5zmYazX4BvptzTRjVuSNbXMloSNDoje/5YvIlYccXq2iV1l8R/5LK+scrgi4GIGv
	 WRMqgPOWb9BMTRHS2LXmxc3KaK8RhbEvRj6zG3mk8Ag8wUmTQpdsH9KwN08PvDWPkfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067805;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=baoIfREEdQPqTo4PuTXLdUUNXqfJapSVuBGV9OClaSo=;
	b=ulPdN26kuP900I9ejb3ALjopzIKVTr0F8pwjM0mS5OUnTSzHEaufUrVgKz0TF7WhtRcE
	 Szkmcyie+hWNej00jglqfWpLJDcVrQ+in4EVf56lkJXL1Mi5y9rP1maoOMTqnV7D311Ny
	 gu5WzlOca2aMLOBs/JlcpxhI64Zha2JuHsHBMroDDB7aop013hFeZ/nKcGy4Dn1drq1iz
	 o07/I1dON21DJ1rS21ndtKzwRdELHcKaoNOoAVUwqdiMnHzrHdI0P+yCYO6WEWS0A/NXZ
	 zNE9TzyWKfZGvi6oIMiouk36FpPtQlFtGLDzRJxsWSxMpmISfCkeyZ/K8sA081lz3jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=KlwFuBZs;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D904A606A31A;
	Sat, 12 Dec 2026 09:30:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D904A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=KlwFuBZs
Received: from PKU.. (unknown [223.104.3.225])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ad95641;
	Sat, 12 Dec 2026 17:30:00 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Hao Jiang <haojiang@stu.pku.edu.cn>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH] ASoC: mediatek: mtk-btcvsd: disable the IRQ before unmapping
Date: Sat, 12 Dec 2026 17:29:59 +0800
Message-Id: <20261212092959.2753731-1-haojiang@stu.pku.edu.cn>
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
X-HM-Tid: 0aa269967ed003a1kunm60d035511111da
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCHUtOVkNPSB9KQhhPTh9DSFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVSktPVUhVSUlOWVdZFhoPEhUdFFlBWU9LSFVKS0hKT0
	hMVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=KlwFuBZsDsjVw0NQNp2eDhakv6XipvnE7tHmMK3I8+Ba+rmloXkDrxblXByeXbJomaB7rmX/lB2+f4fC/8gD/XJAhIieAflTWobmrqzpMIz1GEPs1ARdzIGZvgi5sh7WtdJGsCRYmDnLPgjq46tnVvpQ2EFtPxASkwZlD0/KD8M=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=baoIfREEdQPqTo4PuTXLdUUNXqfJapSVuBGV9OClaSo=;
	h=date:mime-version:subject:message-id:from;

mtk_btcvsd_snd_remove() unmaps bt_pkv_base and bt_sram_bank2_base while
the interrupt handler registered by mtk_btcvsd_snd_probe() is still
installed.  The handler is requested with devm_request_irq(), so it is
only released by devres_release_all() after remove() returns.  An
interrupt delivered in that window enters mtk_btcvsd_snd_irq_handler();
on the idle path it jumps to irq_handler_exit and runs
"*bt->bt_reg_ctl &= ~BT_CVSD_CLEAR", where bt_reg_ctl is
bt_pkv_base + cvsd_packet_indicator.  bt_pkv_base has already been
unmapped, so the read-modify-write faults.

The same ordering exists in the probe rollback paths.  Once
devm_request_irq() has succeeded, a later failure jumps to the
unmap_bank2_err or unmap_pkv_err label, which iounmap() the mappings
while the handler is still installed.  Both rollback branches disable
the interrupt before either mapping is dropped: the unmap_bank2_err
branch disables it and then jumps to the common unmap_pkv path, and the
unmap_pkv_err branch disables it before falling through, so the
interrupt is disabled exactly once per path.

The failure was reproduced on Linux 7.4-rc6 (292ac9b693fa) with the
unmodified mtk-btcvsd module, using a stub platform device that
provides the DT, MMIO and IRQ environment, and an injected interrupt
while the window between iounmap() and devres_release_all() was
widened.  The fault address is bt->bt_reg_ctl, i.e. bt_pkv_base plus
the DT-provided cvsd_packet_indicator offset (0x28 in this setup), and
the faulting instruction is the "andl" that implements the
read-modify-write at mtk-btcvsd.c line 629; an excerpt is included
below.  The same failure reproduces on current mainline (07aa4b02beee),
where mtk-btcvsd.c is byte-identical to 7.4-rc6.

Stop the interrupt before unmapping: call disable_irq(btcvsd->irq_id)
at the beginning of mtk_btcvsd_snd_remove(), before the two iounmap()
calls, and in both probe rollback paths before either mapping is
dropped.
btcvsd->irq_id is the value returned by platform_get_irq() for the
devm_request_irq() call in the same probe.  The IRQ keeps being owned by
devm_request_irq() and is released by devres_release_all() after the
driver returns; disable_irq() keeps mtk_btcvsd_snd_irq_handler() from
being invoked in the meantime and waits for a handler that is already
running.  The handler can then no longer touch the unmapped registers,
and no explicit free_irq() is needed.


Fixes: 4bd8597dc36c ("ASoC: mediatek: add btcvsd driver")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa) with CONFIG_KASAN=y,
CONFIG_KASAN_VMALLOC=y and CONFIG_DEBUG_SHIRQ=y. Without the patch the
unmodified module reports the page fault below in 3 of 3 runs; with
disable_irq() in place, the same interrupt delivery in the same iounmap()
window produces no fault, no oops and no handler frame in 1 of 1 run
with this version, while the fake interrupt is still delivered every few
milliseconds inside the window (it is discarded because the IRQ is
disabled).


Note: the probe rollback change is compile-tested and reviewed against
the source only: the stub device always completes probe successfully, so
that path cannot be exercised in the test environment.  The QEMU runs
above cover the remove() window.

Frames marked [test_env] in the reports below are from the test helper
module that models the missing hardware; they are not part of the driver
under test.

[    9.945836] mtk-btcvsd-snd mtk-btcvsd-snd: mtk_btcvsd_snd_irq_handler(), in idle state: rx->state: 0, tx->state: 0
[    9.946082] BUG: unable to handle page fault for address: ffffc90000045028
[    9.968165] #PF: supervisor write access in kernel mode
[    9.968628] #PF: error_code(0x0002) - not-present page
[    9.969082] PGD 10003067 P4D 10003067 PUD 101df067 PMD 101f4067 PTE 0
[    9.969656] Oops: Oops: 0002 [#1] SMP KASAN NOPTI
[    9.972165] RIP: 0010:mtk_btcvsd_snd_irq_handler+0x250/0xbf0 [mtk_btcvsd]
[    9.979158] CR2: ffffc90000045028 CR3: 000000000beee003 CR4: 0000000000370ef0
[    9.979784] Call Trace:
[    9.980694]  ? __pfx_mtk_btcvsd_snd_irq_handler+0x10/0x10 [mtk_btcvsd]
[    9.981269]  __handle_irq_event_percpu+0x110/0x430
[    9.982560]  handle_irq_event+0x54/0xc0
[    9.982908]  handle_simple_irq+0xda/0x100
[    9.983616]  inject_kthread+0x60/0xa0 [test_env]

 sound/soc/mediatek/common/mtk-btcvsd.c |    7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/sound/soc/mediatek/common/mtk-btcvsd.c b/sound/soc/mediatek/common/mtk-btcvsd.c
index 19329dd7c..89114f205 100644
--- a/sound/soc/mediatek/common/mtk-btcvsd.c
+++ b/sound/soc/mediatek/common/mtk-btcvsd.c
@@ -1363,8 +1363,12 @@ static int mtk_btcvsd_snd_probe(struct platform_device *pdev)
 	return 0;
 
 unmap_bank2_err:
+	disable_irq(btcvsd->irq_id);
 	iounmap(btcvsd->bt_sram_bank2_base);
+	goto unmap_pkv;
 unmap_pkv_err:
+	disable_irq(btcvsd->irq_id);
+unmap_pkv:
 	iounmap(btcvsd->bt_pkv_base);
 	return ret;
 }
@@ -1373,6 +1377,9 @@ static void mtk_btcvsd_snd_remove(struct platform_device *pdev)
 {
 	struct mtk_btcvsd_snd *btcvsd = dev_get_drvdata(&pdev->dev);
 
+	if (btcvsd->irq_id > 0)
+		disable_irq(btcvsd->irq_id);
+
 	iounmap(btcvsd->bt_pkv_base);
 	iounmap(btcvsd->bt_sram_bank2_base);
 }

-- 
2.34.1
