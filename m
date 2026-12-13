Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797201992;
	b=2uGRSYb/gC0iVJuuCvKMcF7s0Vbv2Xu8cWc7RxiDVK9DK1VdC65Y60jIIdu5Gd4DZe8L
	 RB6JNpaMVqogN6/L70f4FIimqRhPhhO09ezM6jCuEZWOGiABLZCurH2ncVSG8gitOSREw
	 XqFmv33xAGdbgpgGllGsQKgPg9NdXBU0qJQkasQHiJ1JzKZ/C3JFbdRL+PwAc3RwCLFiY
	 5fCS+V7R16CW4LQqBlxw1BWkU5J0VLzEJcWG1hubmb5fVNBzXek9l0u6rpPO2bjV3iYwG
	 vcrjfh/ySoW4e1NUjrwdoQpTL7wIMVVXLWVteYSSz3Fy0ofTJPVOG8YwEJXrCdBhkTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797201992;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=j6FsgnmUrW9inl4ueStwAGnJkHQq3Jyoy9Yecp8wVoo=;
	b=XM5UVMzw0Unt1MpYlSB04RRHzb/d8YLP5RBECwpMBCC/Cq1kPPtFSEyQfPyvR+6Syi6O
	 /+lbNs+PWHhw5tr8zaREbP2c8DbE2qV4gT9ejpKHWr9hZb8UxwICM+BsPch5Si+AmjmrS
	 L6cgX+sD3m3KZCanFqXdE1on+DQrZ3JkuRXMC4Bh+SWjEHaLj+V1YkD5HL907RNpsvmIZ
	 RGVSVStouTKYtbz37phfspcRydXQGo939GAGHPxb7q2LG5WTdKKbPwlf2Uq95c7En42Tq
	 R/CwTHzkM+W3ylly5tJzZVq1wh3UbD4HW6zXPQm0fE//8xQamihGVv7zYfNNkQ4/KiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=n7MggrWg;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38576606A331;
	Sun, 13 Dec 2026 22:46:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38576606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=n7MggrWg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=j6
	FsgnmUrW9inl4ueStwAGnJkHQq3Jyoy9Yecp8wVoo=; b=n7MggrWgnKmJHSXqNu
	ZzCBdHFinr5SM7HcFGa2tqR5mb/CDsMJb0exS2/Ns0hIf7V8jKRHYV/aSijj3q25
	wXlUILGxaBnpVqIMYfUVQ6dkZADO2dTU2p7uqwraLMUmYCE31Js98SsRf3VzSGeH
	js3uF6831q1YT40p3DhLDttOU=
Received: from localhost (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3H1gsIB9rK57WPQ--.31484S4;
	Mon, 14 Dec 2026 06:46:06 +0800 (CST)
From: Yong Zhang <zy349931@163.com>
To: andersson@kernel.org,
	broonie@kernel.org,
	srini@kernel.org
Cc: lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-arm-msm@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yong Zhang <zy349931@163.com>
Subject: [PATCH v4 2/2] ASoC: qcom: q6apm: install the callback once the driver data is ready
Date: Mon, 14 Dec 2026 06:46:03 +0800
Message-ID: <20261213224603.25387-3-zy349931@163.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213224603.25387-1-zy349931@163.com>
References: <20261213224603.25387-1-zy349931@163.com>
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
X-CM-TRANSID:_____wD3H1gsIB9rK57WPQ--.31484S4
X-Coremail-Antispam: 1Uf129KBjvJXoW7Ary8ur43KryfJr1kKFWruFg_yoW8Gw4fpr
	ZrWFsIgryDZFWxZ347Gr48Ca4Sk395AFZxGr1kC34Fk3W3Gr48Jr97Aw12kFWavFW8GF9r
	Zw1Utr98Kr4DGaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0z_ksgnUUUUU=
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6Q61umsfIC4p6AAA3T

q6apm sends APM_CMD_GET_SPF_STATE from its probe and waits for the reply.
Install the service callback right after publishing the driver data, so
that the reply is handled instead of being dropped.

The callback is published with release semantics through
gpr_set_callback(), which pairs with the acquire load in the GPR receive
path, so everything initialised before this point is visible to it.

Signed-off-by: Yong Zhang <zy349931@163.com>
---
 sound/soc/qcom/qdsp6/q6apm.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/sound/soc/qcom/qdsp6/q6apm.c b/sound/soc/qcom/qdsp6/q6apm.c
index 4cb597d73..6eaedd797 100644
--- a/sound/soc/qcom/qdsp6/q6apm.c
+++ b/sound/soc/qcom/qdsp6/q6apm.c
@@ -29,6 +29,8 @@ struct apm_graph_mgmt_cmd {
 
 static struct q6apm *g_apm;
 
+static int apm_callback(const struct gpr_resp_pkt *data, void *priv, int op);
+
 int q6apm_send_cmd_sync(struct q6apm *apm, struct gpr_pkt *pkt,
 			uint32_t rsp_opcode)
 {
@@ -906,6 +908,14 @@ static int apm_probe(gpr_device_t *gdev)
 	dev_set_drvdata(dev, apm);
 	g_apm = apm;
 
+	/*
+	 * Install the callback once the driver data is in place: the state
+	 * query below is answered asynchronously and the reply is handled by
+	 * apm_callback().
+	 */
+	gpr_set_callback(gdev, apm_callback);
+	g_apm = apm;
+
 	q6apm_get_apm_state(apm);
 
 	ret = snd_soc_register_component(dev, &q6apm_audio_component, NULL, 0);
-- 
2.56.1

