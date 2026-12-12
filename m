Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067923;
	b=ceUSTTivw2WclxagIVuIYmVzBSLIqMD3ORTwR7MRz2Pe2O7icp556KmDrfUNrx8Nt4k9
	 9MXPHFARQqFBWuaVJiWgwdTnS8sTkwawZ2onKFKUAh2689/WXpDDrlODMEkxjO49RDAvS
	 QkppWj9gohVHNP8a+/TyQHs3uAKf8NIyPXq/FWkYoDsFNaGTVT+SGRfRQSmPtzMWBUjwJ
	 fNaChvGKcmDRkVfNXa1sfWdOeyV6W/kE7urF/mNx271qi/PrkauqgsBBYOXytU9HJnLl2
	 JXBUnr00VlE5OMPq+HkQnfcH/ZFrdDnpF5MBs7x9QP+JSUmDSv3t5qizohik1/7acow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067923;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=5/l3YH2rDUYQNfW3S8H2jD5lqCPeqq9pUuSLpjHvh7E=;
	b=feHjvykoltBwL9SBxv4IWofGt4wrKaiFvdxUQJCaHLIBOIHTU80TmgSZSDNR706D1xDq
	 ONd6SFaTR6FhlMnXC7RTlcnMeL/EcNfM5F/6JwXKMnGQc7MnGWi6DPpljB4u2Jkj7dN6l
	 Ztg7DfK7Z6b7LhzTFEytNpPER6+/fZir5xtqivaOcpQn4b2NJWQLnzNOaVkPg8hGImB3I
	 V3jGGzrkp+krzO08BNEqBnhHStQYXChHgiBY/WVXR2M7fZpf4eL7OdfCrujxa+Vs7XlzZ
	 gqMuUZks8Agol/u8sdM3GkuKOWeL7cuvOBGoUiBFTbBzCj2zpm5lP3n5qzGjA9NTUmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=TGG0Rjq9;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED044606A329;
	Sat, 12 Dec 2026 09:32:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED044606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=TGG0Rjq9
Received: from PKU.. (unknown [61.148.245.227])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ad9a93d;
	Sat, 12 Dec 2026 17:31:58 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Srinivas Kandagatla <srini@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Hao Jiang <haojiang@stu.pku.edu.cn>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ASoC: wcd-mbhc-v2: cancel button work before freeing MBHC data
Date: Sat, 12 Dec 2026 17:31:57 +0800
Message-Id: <20261212093157.2754847-1-haojiang@stu.pku.edu.cn>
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
X-HM-Tid: 0aa269984c1903a1kunm5835927811139a
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCT01LVkgfSk9NGkoaHR1OGFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKT0NVSU9OVUlJTFlXWRYaDxIVHRRZQVlPS0hVSktISk
	9ITFVKS0tVSkJLS1kG
DKIM-Signature: a=rsa-sha256;
	b=TGG0Rjq9P1EOPzXlImDcdl5ArasuteDvDFXVTQsu/TD51d99YLXYLQxsxGTXMK18Ij9ZPINrCIYWsS9Fd6u1SQKrWlwk4jVN7gM51A5F7wiWvaKInNE87ko7giOFMmdqDVgm14nBlQ5qldwV9tX/lMFQIh5qtyXGznPrhphz3sg=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=5/l3YH2rDUYQNfW3S8H2jD5lqCPeqq9pUuSLpjHvh7E=;
	h=date:mime-version:subject:message-id:from;

wcd_mbhc_deinit() frees the MBHC data but does not cancel
mbhc_btn_dwork.  The delayed work is queued by
wcd_mbhc_btn_press_handler() with a 400 ms delay when a headset
button is pressed.  If the codec is removed or its component is
unbound while the button is still held, wcd_mbhc_deinit() frees the
struct wcd_mbhc while that work is still pending.  When the timer
expires, wcd_btn_long_press_fn() runs on the freed object and reads
mbhc->current_plug, mbhc->buttons_pressed and mbhc->jack.

The window is deterministic rather than a narrow race: the work is
armed 400 ms before it runs, and nothing in wcd_mbhc_deinit()
cancels it.  The accesses are inside the driver, so this is a
use-after-free of the driver's own object.  A kernel with
CONFIG_DEBUG_OBJECTS enabled can hide the problem: timer_fixup_free()
deletes the pending timer while kfree() checks the object, so only
the "ODEBUG: free active" hint is printed.  The KASAN report below
was obtained with debugobjects disabled, as on production kernels.

Cancel the delayed work before freeing the MBHC data.  free_irq()
for mbhc_btn_press_intr already runs earlier in wcd_mbhc_deinit(),
so the threaded handler cannot queue the work again after that
point, and cancel_delayed_work_sync() then removes a pending timer
and waits for a running instance to finish.  The cancel is
unconditional, so it covers every codec that tears down through
this helper, and it does not change any lock ordering.

Fixes: a5475829adcc ("ASoC: codecs: wcd-mbhc-v2: fix resource leaks on component remove")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Tested in QEMU on Linux 7.4-rc6 (CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y,
CONFIG_DEBUG_OBJECTS=y; booted with no_debug_objects because
debugobjects would otherwise cancel the pending timer and hide the
use-after-free, while KASAN, lockdep and the other checks stay
enabled).  The window was opened by unbinding the codec through the
driver core; a fake codec provider calls wcd_mbhc_init() and
wcd_mbhc_start() from probe and wcd_mbhc_deinit() from remove, the
same calls wcd938x makes, so the freed object is the driver's own
struct wcd_mbhc.  Without the patch the signature appears in
wcd_btn_long_press_fn() (4/4 runs, including an unbind issued
immediately after the button interrupt); with the patch the same
sequence produces no KASAN report and no ODEBUG hint (2/2 runs).
A reproducer is available privately on request.

 [   13.078484] BUG: KASAN: slab-use-after-free in wcd_btn_long_press_fn+0x15/0x50 [snd_soc_wcd_mbhc]
 [   13.078491] Read of size 1 at addr ffff88800b9e3a00 by task kworker/0:1/12
 [   13.078504] Workqueue: events wcd_btn_long_press_fn [snd_soc_wcd_mbhc]
 [   13.078550]  wcd_btn_long_press_fn+0x15/0x50 [snd_soc_wcd_mbhc]
 [   13.078557]  process_one_work+0x5a2/0xcf0
 [   13.078625] Allocated by task 77:
 [   13.078639]  wcd_mbhc_init+0x97/0x630 [snd_soc_wcd_mbhc]
 [   13.078704] Freed by task 72:
 [   13.078718]  kfree+0x31f/0x500
 [   13.078749] Last potentially related work creation:
 [   13.078760]  __queue_work+0x743/0xaa0
 [   13.078764]  call_timer_fn+0x120/0x3a0
 [   13.078767]  __run_timers+0x30f/0x560
 [   13.078830] The buggy address belongs to the object at ffff88800b9e3800
 [   13.078830]  which belongs to the cache kmalloc-1k of size 1024

 sound/soc/codecs/wcd-mbhc-v2.c |    1 +
 1 file changed, 1 insertion(+)
diff --git a/sound/soc/codecs/wcd-mbhc-v2.c b/sound/soc/codecs/wcd-mbhc-v2.c
--- a/sound/soc/codecs/wcd-mbhc-v2.c
+++ b/sound/soc/codecs/wcd-mbhc-v2.c
@@ -1626,6 +1626,7 @@
 	wcd_cancel_hs_detect_plug(mbhc,	&mbhc->correct_plug_swch);
 	cancel_work_sync(&mbhc->mbhc_plug_detect_work);
 	mutex_unlock(&mbhc->lock);
+	cancel_delayed_work_sync(&mbhc->mbhc_btn_dwork);
 
 	kfree(mbhc);
 }

-- 
2.43.0
