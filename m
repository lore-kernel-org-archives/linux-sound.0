Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067819;
	b=QkUiAZVm0J4v372Bd23Ce45uoj2skahqPWU5R0S2h2hAVuikq5Nl6vyJAHZbFCsHKYrb
	 xVjB/Bq8JlSl+7UD6yTFwvGUtFpirXus70JW/ScRgMkcMRBOCHSSHfCZ0jqizs/mUrZXg
	 2pvjbn1kQcIkh3hth/+YQf+fFRXBc7I5G2CpXlE/43j3AewrBEKqEYDgcKReJv8/3bgNw
	 WW0nq2z8g+HLMfaBwNDlYDtDa/RyyROhi8iTYV08gCOv9f+wZEz3WLX3ebzufi31hv4uW
	 e5MCv4OZcXG7Pt+7RX/YadpLZXosktUSKd+ph9VIxJ+XXR9ey+G4azs37pfU97ajnMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067819;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=fPen86Nb7U/NVGxDbzy/HaVjr9I9Vbg5izroMgD0MJ0=;
	b=H49gW/IUxr77hJT52IukMpfZKYN0+7pB2Rqt2xZghROQGBRmzH6sZWG8i/IUF+B32IaY
	 hsc0CEbDMWxl2u3X1vVfNcJpqTP6yo2bSitY36noXrl4IgCoLiGblXoM8WEJPmvnhB2XN
	 iGxlWXTJMXWPtwaGLBY/E+a/dCMEcYCKLcV62p5drPG41co0jq2jA5b/x2GlgehNU9MN1
	 c8bVTAkyweet+KVbgv6lrPsllxbDxDHTjwesv39KaI4swP2HuAsR2fyIbUj4byBn9zSPj
	 h4gA53xx6ol0V6FQOyu5Xvmp3wr8or+YvNNbwp0lfqEdFMQUSfb5yMRwcCGGrWWQmjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b="c/N/802L";
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23FA0606A31A;
	Sat, 12 Dec 2026 09:30:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23FA0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=c/N/802L
Received: from PKU.. (unknown [223.104.3.225])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ad95cf1;
	Sat, 12 Dec 2026 17:30:13 +0800 (GMT+08:00)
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
Subject: [PATCH] ASoC: q6routing: unregister component before kfree
Date: Sat, 12 Dec 2026 17:30:12 +0800
Message-Id: <20261212093012.2753865-1-haojiang@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26996b18903a1kunmcae83962111210
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCTR8ZVh0YTBhNHhhDSEpCQlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVSktPVUhVSUlOWVdZFhoPEhUdFFlBWU9LSFVKS0hKT0
	hMVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=c/N/802LWb8UadLmf/dApVwtCB1Aj7frqH5HH2UiaIR+wCk1iuPjSlQiKN+CRQo5LYuDsXCiOOd3B8MRpwSp0bewSOGM7D2ZGLOLlKM8exbwwxXchrK5M2bVTX1n9gHW0O1/4sNaP56zEjDRhHqVg0HLUm1imNndL8K5KRACGAI=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=fPen86Nb7U/NVGxDbzy/HaVjr9I9Vbg5izroMgD0MJ0=;
	h=date:mime-version:subject:message-id:from;

q6pcm_routing_remove() frees routing_data while the ASoC component that
the same driver registered in probe() is still registered.  probe() ends
with dev_set_drvdata(dev, routing_data) and
devm_snd_soc_register_component(), so the component is only removed by
the devres action after remove() returns.  During the window between
kfree(routing_data) and devres_release_all() the component is still part
of the card, so a PCM backed by it can be opened and a hw_params request
is dispatched to routing_hw_params(), which does
mutex_lock(&data->lock) on the freed routing_data.  The drvdata still
points at the freed object, so the lookup succeeds and the mutex is
taken on freed memory.

A KASAN report from that path is included below.  The failure was
reproduced on Linux 7.4-rc6 (292ac9b693fa) with the unmodified q6routing
module on a stub platform device and a minimal ASoC card that lets the
ALSA core dispatch hw_params for the component through
snd_soc_pcm_component_hw_params(); the stack below is that naturally
dispatched path, not a direct call to the callback.  The same report is
produced on current mainline (07aa4b02beee), where q6routing.c is
byte-identical to 7.4-rc6.

Unregister the component before freeing the routing data: call
snd_soc_unregister_component(&pdev->dev) before kfree(routing_data).
That is the in-tree wrapper for
snd_soc_unregister_component_by_driver(dev, NULL); it removes the
component from the card and unbinds it from its rtd, so hw_params can no
longer be dispatched to routing_hw_params().  The devres action
installed by devm_snd_soc_register_component() still runs later, finds
no component for the device and becomes a no-op, so the component is not
unregistered twice.  The probe failure path needs no change because no
component is registered there.

Fixes: 791940779d65 ("ASoC: qdsp6: q6routing: remove component framework related code")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa) with CONFIG_KASAN=y and
CONFIG_DEBUG_SHIRQ=y.  Without this change the KASAN report below appears
in 3 of 3 runs on 7.4-rc6 and in 2 of 2 runs on current mainline
(07aa4b02beee); with this change the same unbind and PCM hw_params
sequence produces no KASAN report in 2 of 2 runs, and the component is
no longer reachable from the card while the window is open.  A
reproducer is available privately on request.

Frames marked [test_env] in the reports below are from the test helper
module that models the missing hardware; they are not part of the driver
under test.

[    8.269679] ==================================================================
[    8.269685] BUG: KASAN: use-after-free in __mutex_lock+0xff/0x1510
[    8.269703] Read of size 8 at addr ffff88800d076438 by task trigger/89
[    8.269760] Call Trace:
[    8.269766]  <TASK>
[    8.269772]  dump_stack_lvl+0x68/0xa0
[    8.269787]  print_report+0xcb/0x5f0
[    8.269846]  kasan_report+0xca/0x100
[    8.269885]  __mutex_lock+0xff/0x1510
[    8.270229]  routing_hw_params+0xb0/0x1f0 [q6routing]
[    8.270349]  snd_soc_pcm_component_hw_params+0x75/0x110
[    8.270370]  __soc_pcm_hw_params+0x5d3/0x600
[    8.270470]  soc_pcm_hw_params+0x46/0x70
[    8.270484]  snd_pcm_hw_params+0x418/0x9c0
[    8.270518]  do_hw_params+0x30f/0x430 [test_env]
[    8.270646]  trigger_fn+0x65/0xc0 [test_env]
[    8.270807]  </TASK>

 sound/soc/qcom/qdsp6/q6routing.c | 1 +
 1 file changed, 1 insertion(+)
diff --git a/sound/soc/qcom/qdsp6/q6routing.c b/sound/soc/qcom/qdsp6/q6routing.c
index ea51120..372d0b9 100644
--- a/sound/soc/qcom/qdsp6/q6routing.c
+++ b/sound/soc/qcom/qdsp6/q6routing.c
@@ -1235,6 +1235,7 @@ static int q6pcm_routing_probe(struct platform_device *pdev)
 
 static void q6pcm_routing_remove(struct platform_device *pdev)
 {
+	snd_soc_unregister_component(&pdev->dev);
 	kfree(routing_data);
 	routing_data = NULL;
 }
-- 
2.34.1
